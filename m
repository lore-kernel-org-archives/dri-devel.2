Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE4BE606A32F
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 09:30:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EAaFWjRg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 300CB10F11F;
	Mon,  7 Dec 2026 09:30:30 +0000 (UTC)
Received: from mta1.migadu.com (out-47.mta1.migadu.com [95.215.58.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 27B8510E4AD
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 09:30:23 +0000 (UTC)
X-Envelope-To: dri-devel@lists.freedesktop.org
DKIM-Signature: a=rsa-sha256; bh=so/DOnNx0ToX4otxrOtXMpoO0fOoSRQzhdkUcfyKsaA=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796635822; v=1; x=1797240622;
 b=EAaFWjRg+csS1J12HezJ91e41+wUezmJTZ2ogMDj9Nw/gbCP8X8o9e8zMMU91kZrf/ywHoax
 94WO3gp+oYGDBHQAEDdDAnsC3vYfnT09EKeDfalJZD5I8PLNtN6KkD2EByyZjbGZK0pA6jluCpm
 KPTral6Nrw8n3F3Vf+J71Uhw=
X-Envelope-To: dri-devel@lists.freedesktop.org
Received: by smtp.migadu.com with ESMTPS id 34db76eb0ebc4b43;
 Mon, 07 Dec 2026 09:30:21 +0000
X-Mizu-Trace-ID: 34db76eb0ebc4b43
X-Migadu-Flow: FLOW_OUT
From: Mengmeng Zhao <mengmeng.zhao@linux.dev>
To: sashiko-bot@kernel.org
Cc: dri-devel@lists.freedesktop.org, linux-ext4@vger.kernel.org,
 media-ci@linuxtv.org, nj.shetty@samsung.com, nvdimm@lists.linux.dev,
 sashiko-reviews@lists.linux.dev, tytso@mit.edu
Subject: [RFC PATCH v4 09/13] iomap: don't fallback to buffered io for dma-buf
 iterator
Date: Mon,  7 Dec 2026 17:30:12 +0800
Message-ID: <20261207093012.186688-1-mengmeng.zhao@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-243800@kernel.org>
References: <sashiko-outbox-243800@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: dri-devel@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/dri-devel>
List-Post: <mailto:dri-devel@lists.freedesktop.org>
List-Help: <mailto:dri-devel-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/dri-devel>,
 <mailto:dri-devel-request@lists.freedesktop.org?subject=subscribe>
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mengmeng Zhao <zhaomengmeng@kylinos.cn>

-ENOTBLK tells the file system to retry the write as buffered I/O.
A dma-buf iterator has no pages, so it can't fallback. Return the
real error instead.

-ENOTBLK from the file system's iomap_iter_next_fn callback becomes
-EOPNOTSUPP if nothing was transferred, while a partial transfer still
returns its progress.

Only files with a dma-buf I/O tag reach these branches.
XFS and ext4 add the tag in the last two patches.

V2: remove mapping -EBUSY to -EAGAIN under dma-buf, which will trigger
ASSERT failure and an infinite loop in xfs_file_dio_write_unaligned.
(sashiko review)

Signed-off-by: Mengmeng Zhao <zhaomengmeng@kylinos.cn>
Reviewed-by: Li Wang <liwang@kylinos.cn>
Signed-off-by: Anuj Gupta <anuj20.g@samsung.com>
Signed-off-by: Nitesh Shetty <nj.shetty@samsung.com>
---
 Documentation/filesystems/iomap/operations.rst |  4 ++++
 fs/iomap/direct-io.c                           | 12 +++++++++---
 2 files changed, 13 insertions(+), 3 deletions(-)

diff --git a/Documentation/filesystems/iomap/operations.rst b/Documentation/filesystems/iomap/operations.rst
index a5784dee0850..8870ebfcffcb 100644
--- a/Documentation/filesystems/iomap/operations.rst
+++ b/Documentation/filesystems/iomap/operations.rst
@@ -519,6 +519,10 @@ Return Values
    cache before issuing the I/O to storage.
    The ``begin`` or ``end`` functions may also return
    this value.
+   A dma-buf iterator cannot fall back to buffered I/O: a page invalidation
+   failure is returned as is, and ``-ENOTBLK`` from the filesystem's
+   ``iomap_iter_next_fn`` callback becomes ``-EOPNOTSUPP`` when nothing was
+   transferred, or a short I/O if some data was already transferred.
 
  * ``-EIOCBQUEUED``: The asynchronous direct I/O request has been
    queued and will be completed separately.
diff --git a/fs/iomap/direct-io.c b/fs/iomap/direct-io.c
index 1cd907204501..a8848b597081 100644
--- a/fs/iomap/direct-io.c
+++ b/fs/iomap/direct-io.c
@@ -717,8 +717,11 @@ static int iomap_dio_iter(struct iomap_iter *iter, struct iomap_dio *dio)
  * the correct total number of bytes transferred; this is essential for
  * completing partial requests asynchronously.
  *
- * Returns -ENOTBLK In case of a page invalidation invalidation failure for
- * writes.  The callers needs to fall back to buffered I/O in this case.
+ * Returns -ENOTBLK in case of a page invalidation failure for writes, and
+ * the caller needs to fall back to buffered I/O.  A dma-buf iterator cannot
+ * use that fallback: the invalidation error is returned as is, and a
+ * filesystem -ENOTBLK becomes -EOPNOTSUPP if nothing was transferred, or a
+ * short I/O if some data was already transferred.
  */
 struct iomap_dio *
 __iomap_dio_rw(struct kiocb *iocb, struct iov_iter *iter,
@@ -832,7 +835,7 @@ __iomap_dio_rw(struct kiocb *iocb, struct iov_iter *iter,
 					 * the caller tries again.
 					 */
 					ret = -EAGAIN;
-				} else {
+				} else if (!iov_iter_is_dmabuf_map(iter)) {
 					/* fall back to buffered write */
 					ret = -ENOTBLK;
 				}
@@ -879,6 +882,9 @@ __iomap_dio_rw(struct kiocb *iocb, struct iov_iter *iter,
 	if (ret == -ENOTBLK) {
 		wait_for_completion = true;
 		ret = 0;
+		/* a partial transfer is still reported as a short I/O */
+		if (!dio->size && iov_iter_is_dmabuf_map(iter))
+			ret = -EOPNOTSUPP;
 	}
 	if (ret < 0)
 		iomap_dio_set_error(dio, ret);
-- 
2.43.0

