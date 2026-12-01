Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1212606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:30:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=jXXVA5gu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EF62310FFF5;
	Wed,  2 Dec 2026 09:30:42 +0000 (UTC)
Received: from mailout1.samsung.com (mailout1.samsung.com [203.254.224.24])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9283B10FADA
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 16:54:58 +0000 (UTC)
Received: from epcas5p2.samsung.com (unknown [182.195.41.40])
 by mailout1.samsung.com (KnoxPortal) with ESMTP id
 20261201165457epoutp0141f4cee55a3f3f4602fc3878a1f72926~tL4o2LDdM1657516575epoutp01j;
 Tue,  1 Dec 2026 16:54:57 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.samsung.com
 20261201165457epoutp0141f4cee55a3f3f4602fc3878a1f72926~tL4o2LDdM1657516575epoutp01j
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
 s=mail20170921; t=1796144097;
 bh=Li/8w1X6w/lE5c9/d1iKAfxabAkCXKw3891pxiZ1zsw=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=jXXVA5guV40EbYqpadGEovUnIjwspvnF6CtM2plRHV+gxtAN/mI1UTn8d363qwtql
 fmavNZ2gUggk2cCsGl4cCckvpfM/oceeqH42R1B6aEHe2qzf83HKzk3V+13usbHWlm
 DjADB869JWZwqM6ot121iJrxAGDxUTq4bMbUBdag=
Received: from epsnrtp02.localdomain (unknown [182.195.42.154]) by
 epcas5p3.samsung.com (KnoxPortal) with ESMTPS id
 20261201165455epcas5p3256e3495b8c560ebdc5cdb7deeee82e0~tL4nz_EYA0251802518epcas5p38;
 Tue,  1 Dec 2026 16:54:55 +0000 (GMT)
Received: from epcas5p3.samsung.com (unknown [182.195.38.90]) by
 epsnrtp02.localdomain (Postfix) with ESMTP id 4jf6Sb1R8lz2SSKX; Tue,  1 Dec
 2026 16:54:55 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
 epcas5p4.samsung.com (KnoxPortal) with ESMTPA id
 20261201160253epcas5p4e48091d3ae983bc83b38bf90aa2a8c65~tLLMKW2fJ1015210152epcas5p44;
 Tue,  1 Dec 2026 16:02:53 +0000 (GMT)
Received: from green245.samsungds.net (unknown [107.99.41.245]) by
 epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
 20261201160249epsmtip16dd77904c2bad40e3e510f2b01ff984d~tLLHwXR6-0808208082epsmtip1q;
 Tue,  1 Dec 2026 16:02:49 +0000 (GMT)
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
 <nj.shetty@samsung.com>, Mengmeng Zhao <zhaomengmeng@kylinos.cn>, Li Wang
 <liwang@kylinos.cn>, Yun Wang <arsenova@a7snv.com>, Anuj Gupta
 <anuj20.g@samsung.com>, linux-xfs@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-block@vger.kernel.org,
 linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linaro-mm-sig@lists.linaro.org, nvdimm@lists.linux.dev,
 linux-ext4@vger.kernel.org, io-uring@vger.kernel.org
Subject: [RFC PATCH v3 08/13] iomap: add dma-buf direct I/O guards
Date: Tue,  1 Dec 2026 21:29:28 +0530
Message-Id: <20261201155938.3028275-9-nj.shetty@samsung.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261201155938.3028275-1-nj.shetty@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261201160253epcas5p4e48091d3ae983bc83b38bf90aa2a8c65
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261201160253epcas5p4e48091d3ae983bc83b38bf90aa2a8c65
References: <20261201155938.3028275-1-nj.shetty@samsung.com>
 <CGME20261201160253epcas5p4e48091d3ae983bc83b38bf90aa2a8c65@epcas5p4.samsung.com>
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

Direct I/O copies data from the CPU in four places, namely zero-filling
holes, inline data, bounce pages and integrity metadata.
A dma-buf iterator has no pages, so refuse it there.

A read that hits a hole or unwritten extent before i_size fails with
-EOPNOTSUPP, even if I/O for an earlier extent was already submitted.

Holes at or beyond i_size are skipped, as reads are truncated to i_size
on completion.

Signed-off-by: Mengmeng Zhao <zhaomengmeng@kylinos.cn>
Signed-off-by: Li Wang <liwang@kylinos.cn>
Co-developed-by: Yun Wang <arsenova@a7snv.com>
Signed-off-by: Yun Wang <arsenova@a7snv.com>
Signed-off-by: Anuj Gupta <anuj20.g@samsung.com>
Signed-off-by: Nitesh Shetty <nj.shetty@samsung.com>
---
 fs/iomap/direct-io.c | 33 ++++++++++++++++++++++++++++++++-
 1 file changed, 32 insertions(+), 1 deletion(-)

diff --git a/fs/iomap/direct-io.c b/fs/iomap/direct-io.c
index f00b0841fdd0..1cd907204501 100644
--- a/fs/iomap/direct-io.c
+++ b/fs/iomap/direct-io.c
@@ -425,6 +425,11 @@ static int iomap_dio_bio_iter(struct iomap_iter *iter, struct iomap_dio *dio)
 	unsigned int alignment;
 	ssize_t ret = 0;
 
+	/* integrity metadata is generated from the data pages */
+	if (iov_iter_is_dmabuf_map(dio->submit.iter) &&
+	    (iomap->flags & IOMAP_F_INTEGRITY))
+		return -EOPNOTSUPP;
+
 	/*
 	 * File systems that write out of place and always allocate new blocks
 	 * need each bio to be block aligned as that's the unit of allocation.
@@ -589,7 +594,25 @@ static int iomap_dio_bio_iter(struct iomap_iter *iter, struct iomap_dio *dio)
 
 static int iomap_dio_hole_iter(struct iomap_iter *iter, struct iomap_dio *dio)
 {
-	loff_t copied = iov_iter_zero(iomap_length(iter), dio->submit.iter);
+	loff_t copied;
+
+	if (iov_iter_is_dmabuf_map(dio->submit.iter)) {
+		u64 length = iomap_length(iter);
+
+		/* zero-filling walks the data pages */
+		if (iter->pos < dio->i_size)
+			return -EOPNOTSUPP;
+		/*
+		 * Past EOF there is nothing to zero.
+		 * The read is truncated to i_size before it is reported, so
+		 * step over the hole.
+		 */
+		iov_iter_advance(dio->submit.iter, length);
+		dio->size += length;
+		return iomap_iter_advance(iter, length);
+	}
+
+	copied = iov_iter_zero(iomap_length(iter), dio->submit.iter);
 
 	if (dio->flags & IOMAP_DIO_FSBLOCK_ALIGNED) {
 		loff_t aligned_copied = round_down(copied,
@@ -619,6 +642,10 @@ static int iomap_dio_inline_iter(struct iomap_iter *iomi, struct iomap_dio *dio)
 	loff_t pos = iomi->pos;
 	u64 copied;
 
+	/* inline data is copied from the CPU */
+	if (iov_iter_is_dmabuf_map(iter))
+		return -EOPNOTSUPP;
+
 	if (WARN_ON_ONCE(!inline_data))
 		return -EIO;
 
@@ -717,6 +744,10 @@ __iomap_dio_rw(struct kiocb *iocb, struct iov_iter *iter,
 	if (!iomi.len)
 		return NULL;
 
+	/* bouncing copies the data from the CPU */
+	if (iov_iter_is_dmabuf_map(iter) && (dio_flags & IOMAP_DIO_BOUNCE))
+		return ERR_PTR(-EOPNOTSUPP);
+
 	dio = kmalloc_obj(*dio);
 	if (!dio)
 		return ERR_PTR(-ENOMEM);
-- 
2.47.3

