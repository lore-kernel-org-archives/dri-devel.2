Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FB9E606A322
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:30:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=XLCML00G
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 360B510FFCD;
	Wed,  2 Dec 2026 09:30:27 +0000 (UTC)
Received: from mailout2.samsung.com (mailout2.samsung.com [203.254.224.25])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F3AB710FB15
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 16:55:16 +0000 (UTC)
Received: from epcas5p1.samsung.com (unknown [182.195.41.39])
 by mailout2.samsung.com (KnoxPortal) with ESMTP id
 20261201165515epoutp02e4e9adc63b27dea7c8719836b30776ff~tL46CLQ0j2023420234epoutp02c;
 Tue,  1 Dec 2026 16:55:15 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.samsung.com
 20261201165515epoutp02e4e9adc63b27dea7c8719836b30776ff~tL46CLQ0j2023420234epoutp02c
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
 s=mail20170921; t=1796144115;
 bh=ZjHToz9a09Md7ZuG+UAgAlhkVhqv31b759o08RfswwI=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=XLCML00GksMop1JayS62sNl32DxalZZXla/qJJHqaYJDQQCpmxRSBOe+/LUvFyVEk
 1MTegz43/am1q8tqws2+bBlGHAo0BvBJclQfIcC27UIE74qM6ViIX/SK65cnRwGeUS
 t1pyj7ywRByd2P5NIdNu3Z+k3CrlVBftH2p1xKbs=
Received: from epsnrtp03.localdomain (unknown [182.195.42.155]) by
 epcas5p2.samsung.com (KnoxPortal) with ESMTPS id
 20261201165514epcas5p20003f74f042167924c704259a364ee11~tL45AVZJb0579505795epcas5p2_;
 Tue,  1 Dec 2026 16:55:14 +0000 (GMT)
Received: from epcas5p1.samsung.com (unknown [182.195.38.91]) by
 epsnrtp03.localdomain (Postfix) with ESMTP id 4jf6Sx4yH3z3hhT4; Tue,  1 Dec
 2026 16:55:13 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
 epcas5p4.samsung.com (KnoxPortal) with ESMTPA id
 20261201160335epcas5p4d6a68bcbd6ac6b948793dbe0b4dfd7b1~tLLyewzwV1015210152epcas5p4q;
 Tue,  1 Dec 2026 16:03:35 +0000 (GMT)
Received: from green245.samsungds.net (unknown [107.99.41.245]) by
 epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
 20261201160330epsmtip19c79b01d5681841f945faaa40cc945ce~tLLuYXmCh0808208082epsmtip13;
 Tue,  1 Dec 2026 16:03:30 +0000 (GMT)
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
Subject: [RFC PATCH v3 12/13] xfs: support dma-buf registered buffers for
 direct I/O
Date: Tue,  1 Dec 2026 21:29:32 +0530
Message-Id: <20261201155938.3028275-13-nj.shetty@samsung.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261201155938.3028275-1-nj.shetty@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261201160335epcas5p4d6a68bcbd6ac6b948793dbe0b4dfd7b1
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261201160335epcas5p4d6a68bcbd6ac6b948793dbe0b4dfd7b1
References: <20261201155938.3028275-1-nj.shetty@samsung.com>
 <CGME20261201160335epcas5p4d6a68bcbd6ac6b948793dbe0b4dfd7b1@epcas5p4.samsung.com>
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

Implement init_dma_buf_io_ctx and dma_buf_io_tag for XFS, using the
inode's data or realtime device.
DAX inodes get no tag, nor do devices needing stable pages, as their
direct writes bounce through the CPU.
Zoned inodes are not supported yet.

Refuse dma-buf iterators in the buffered and DAX paths.

Signed-off-by: Anuj Gupta <anuj20.g@samsung.com>
Signed-off-by: Nitesh Shetty <nj.shetty@samsung.com>
---
 fs/xfs/xfs_file.c | 40 ++++++++++++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/fs/xfs/xfs_file.c b/fs/xfs/xfs_file.c
index ad1ce4f99ad8..a8440663d5e9 100644
--- a/fs/xfs/xfs_file.c
+++ b/fs/xfs/xfs_file.c
@@ -252,6 +252,9 @@ xfs_file_buffered_read(
 	struct xfs_inode	*ip = XFS_I(file_inode(iocb->ki_filp));
 	ssize_t			ret;
 
+	if (iov_iter_is_dmabuf_map(to))
+		return -EOPNOTSUPP;
+
 	trace_xfs_file_buffered_read(iocb, to);
 
 	ret = xfs_ilock_iocb(iocb, XFS_IOLOCK_SHARED);
@@ -964,6 +967,9 @@ xfs_file_dax_write(
 	ssize_t			ret, error = 0;
 	loff_t			pos;
 
+	if (iov_iter_is_dmabuf_map(from))
+		return -EOPNOTSUPP;
+
 	ret = xfs_ilock_iocb(iocb, iolock);
 	if (ret)
 		return ret;
@@ -1005,6 +1011,9 @@ xfs_file_buffered_write(
 	bool			cleared_space = false;
 	unsigned int		iolock;
 
+	if (iov_iter_is_dmabuf_map(from))
+		return -EOPNOTSUPP;
+
 write_retry:
 	iolock = XFS_IOLOCK_EXCL;
 	ret = xfs_ilock_iocb(iocb, iolock);
@@ -1071,6 +1080,9 @@ xfs_file_buffered_write_zoned(
 	struct xfs_zone_alloc_ctx ac = { };
 	ssize_t			ret;
 
+	if (iov_iter_is_dmabuf_map(from))
+		return -EOPNOTSUPP;
+
 	ret = xfs_zoned_write_space_reserve(mp, iocb, from, XFS_ZR_GREEDY, &ac);
 	if (ret < 0)
 		return ret;
@@ -2187,10 +2199,38 @@ xfs_file_mmap_prepare(
 	return 0;
 }
 
+/*
+ * Direct I/O to devices that need stable pages bounces through the CPU,
+ * so they can't do dma-buf I/O. Zoned inodes are not supported yet.
+ */
+static u64
+xfs_file_dma_buf_io_tag(
+	struct file		*file)
+{
+	struct xfs_inode	*ip = XFS_I(file_inode(file));
+
+	if (IS_DAX(VFS_I(ip)) || xfs_is_zoned_inode(ip) ||
+	    mapping_stable_writes(file->f_mapping))
+		return 0;
+	return bdev_dma_buf_io_tag(xfs_inode_buftarg(ip)->bt_bdev);
+}
+
+static int
+xfs_file_init_dma_buf_io_ctx(
+	struct file		*file,
+	struct dma_buf_io_ctx	*ctx)
+{
+	struct xfs_inode	*ip = XFS_I(file_inode(file));
+
+	return bdev_init_dma_buf_io_ctx(xfs_inode_buftarg(ip)->bt_bdev, ctx);
+}
+
 const struct file_operations xfs_file_operations = {
 	.llseek		= xfs_file_llseek,
 	.read_iter	= xfs_file_read_iter,
 	.write_iter	= xfs_file_write_iter,
+	.init_dma_buf_io_ctx = xfs_file_init_dma_buf_io_ctx,
+	.dma_buf_io_tag	= xfs_file_dma_buf_io_tag,
 	.splice_read	= xfs_file_splice_read,
 	.splice_write	= iter_file_splice_write,
 	.iopoll		= iocb_bio_iopoll,
-- 
2.47.3

