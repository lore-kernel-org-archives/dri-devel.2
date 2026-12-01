Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99DE2606A32E
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:31:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=BYP3+KDv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B56F110FFD9;
	Wed,  2 Dec 2026 09:30:48 +0000 (UTC)
Received: from mailout2.samsung.com (mailout2.samsung.com [203.254.224.25])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AAF6A10E2FC
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 16:54:49 +0000 (UTC)
Received: from epcas5p1.samsung.com (unknown [182.195.41.39])
 by mailout2.samsung.com (KnoxPortal) with ESMTP id
 20261201165447epoutp02fee8dfe23d38ddfcf1139b74964ebafc~tL4gBP5JG1544415444epoutp02d;
 Tue,  1 Dec 2026 16:54:47 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.samsung.com
 20261201165447epoutp02fee8dfe23d38ddfcf1139b74964ebafc~tL4gBP5JG1544415444epoutp02d
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
 s=mail20170921; t=1796144087;
 bh=cdWAM1kafEbVpYBSrRr1pNV0DlBt89KNOwT0QnJtlxU=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=BYP3+KDvnIDcwU8AyNUtrHZwNd7tp6fbOJCvrvW6M7cSgZ1dWN0/QkvNDWFFuynpz
 l9Ba1pYRP8ocS4tgcnZrHt6VCYly6owI18h+ar6tBjIrPQxua9lzrixefCN7HVB8ri
 5sSu+uW7XMe8M1StxmRwNZQfacPkk5jGa9TnOs4E=
Received: from epsnrtp04.localdomain (unknown [182.195.42.156]) by
 epcas5p2.samsung.com (KnoxPortal) with ESMTPS id
 20261201165446epcas5p2be8d7a11fa68d31090a096257fea8824~tL4fXOVON0579505795epcas5p2d;
 Tue,  1 Dec 2026 16:54:46 +0000 (GMT)
Received: from epcas5p3.samsung.com (unknown [182.195.38.92]) by
 epsnrtp04.localdomain (Postfix) with ESMTP id 4jf6SP6K0Kz6B9m5; Tue,  1 Dec
 2026 16:54:45 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
 epcas5p2.samsung.com (KnoxPortal) with ESMTPA id
 20261201160233epcas5p2f58676a3cb79b8219253942b5c2bf0ef~tLK44nUsw0510105101epcas5p2G;
 Tue,  1 Dec 2026 16:02:33 +0000 (GMT)
Received: from green245.samsungds.net (unknown [107.99.41.245]) by
 epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
 20261201160228epsmtip1e9cf5a114064d36436478f045c9f92e8~tLK0zY34Y1078510785epsmtip1d;
 Tue,  1 Dec 2026 16:02:28 +0000 (GMT)
From: Nitesh Shetty <nj.shetty@samsung.com>
To: Christian Brauner <brauner@kernel.org>, "Darrick J. Wong"
 <djwong@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan
 <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, Jens
 Axboe <axboe@kernel.dk>, Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>, Alexander
 Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, Dan Williams
 <djbw@kernel.org>, Matthew Wilcox <willy@infradead.org>, "Theodore Ts'o"
 <tytso@mit.edu>, Andreas Dilger <adilger.kernel@dilger.ca>, Baokun Li
 <libaokun@linux.alibaba.com>, Ojaswin Mujoo <ojaswin@linux.ibm.com>, "Ritesh
 Harjani (IBM)" <ritesh.list@gmail.com>, Zhang Yi <yi.zhang@huawei.com>,
 Carlos Maiolino <cem@kernel.org>, Pavel Begunkov <asml.silence@gmail.com>
Cc: gost.dev@samsung.com, nitheshshetty@gmail.com, Nitesh Shetty
 <nj.shetty@samsung.com>, Anuj Gupta <anuj20.g@samsung.com>,
 linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-block@vger.kernel.org, linux-media@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org,
 nvdimm@lists.linux.dev, linux-ext4@vger.kernel.org, io-uring@vger.kernel.org
Subject: [RFC PATCH v3 06/13] dma-buf-io: require O_DIRECT and a tag in
 dma_buf_io_ctx_create()
Date: Tue,  1 Dec 2026 21:29:26 +0530
Message-Id: <20261201155938.3028275-7-nj.shetty@samsung.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261201155938.3028275-1-nj.shetty@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261201160233epcas5p2f58676a3cb79b8219253942b5c2bf0ef
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261201160233epcas5p2f58676a3cb79b8219253942b5c2bf0ef
References: <20261201155938.3028275-1-nj.shetty@samsung.com>
 <CGME20261201160233epcas5p2f58676a3cb79b8219253942b5c2bf0ef@epcas5p2.samsung.com>
X-Mailman-Approved-At: Wed, 02 Dec 2026 09:30:25 +0000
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Move the O_DIRECT check from blkdev_init_dma_buf_io_ctx() into
dma_buf_io_ctx_create(), so it covers every file type.
Also refuse files without a tag, as the context could not be used
with them.

Signed-off-by: Anuj Gupta <anuj20.g@samsung.com>
Signed-off-by: Nitesh Shetty <nj.shetty@samsung.com>
---
 block/fops.c                 |  2 --
 drivers/dma-buf/dma-buf-io.c | 16 +++++++++++++---
 2 files changed, 13 insertions(+), 5 deletions(-)

diff --git a/block/fops.c b/block/fops.c
index f723220194a4..5c38db558f2d 100644
--- a/block/fops.c
+++ b/block/fops.c
@@ -1004,8 +1004,6 @@ static int blkdev_mmap_prepare(struct vm_area_desc *desc)
 static int blkdev_init_dma_buf_io_ctx(struct file *file,
 				      struct dma_buf_io_ctx *ctx)
 {
-	if (!(file->f_flags & O_DIRECT))
-		return -EINVAL;
 	return bdev_init_dma_buf_io_ctx(file_bdev(file), ctx);
 }
 
diff --git a/drivers/dma-buf/dma-buf-io.c b/drivers/dma-buf/dma-buf-io.c
index 8440151de860..020a998e305f 100644
--- a/drivers/dma-buf/dma-buf-io.c
+++ b/drivers/dma-buf/dma-buf-io.c
@@ -152,9 +152,9 @@ static void dma_buf_io_ctx_shutdown(struct dma_buf_io_ctx *ctx)
  * @out_ctx:	[out]	resulting ctx
  *
  * Create a new I/O context from the given DMA buffer for the given file.
- * It only works with files implementing ->init_dma_buf_io_ctx and fails
- * with -EOPNOTSUPP otherwise. Once created, the user can create a map
- * and use it to issue I/O, such as read/write requests, to @file.
+ * The file must be opened with O_DIRECT and have a non-zero dma-buf I/O
+ * tag. Once created, the user can create a map and use it to issue I/O to
+ * any file with the same tag.
  */
 int dma_buf_io_ctx_create(struct file *file,
 			   struct dma_buf *dmabuf,
@@ -166,6 +166,10 @@ int dma_buf_io_ctx_create(struct file *file,
 
 	if (!file->f_op->init_dma_buf_io_ctx)
 		return -EOPNOTSUPP;
+	if (!(file->f_flags & O_DIRECT))
+		return -EINVAL;
+	if (!dma_buf_io_file_tag(file))
+		return -EOPNOTSUPP;
 
 	ctx = kzalloc_obj(*ctx);
 	if (!ctx)
@@ -186,6 +190,12 @@ int dma_buf_io_ctx_create(struct file *file,
 			 !ctx->dev_ops->unmap ||
 			 !ctx->dev_ops->release))
 		return -EINVAL;
+	if (WARN_ON_ONCE(!ctx->importer_tag)) {
+		ctx->dev_ops->release(ctx);
+		dma_buf_put(dmabuf);
+		kfree(ctx);
+		return -EINVAL;
+	}
 
 	*out_ctx = ctx;
 	return 0;
-- 
2.47.3

