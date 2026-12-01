Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DAF6606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:30:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=htLZ/ffE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2D11E10FFEC;
	Wed,  2 Dec 2026 09:30:37 +0000 (UTC)
Received: from mailout4.samsung.com (mailout4.samsung.com [203.254.224.34])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5167910E9EA
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 16:53:54 +0000 (UTC)
Received: from epcas5p1.samsung.com (unknown [182.195.41.39])
 by mailout4.samsung.com (KnoxPortal) with ESMTP id
 20261201165351epoutp04c74a823f14cb1350cf38ed9f9f7efd0b~tL3sC8J332520125201epoutp04K;
 Tue,  1 Dec 2026 16:53:51 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout4.samsung.com
 20261201165351epoutp04c74a823f14cb1350cf38ed9f9f7efd0b~tL3sC8J332520125201epoutp04K
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
 s=mail20170921; t=1796144031;
 bh=oyhhSpZmJz7wVQVYLorLUka4dm3swAvBNM6pIQUwD8I=;
 h=From:To:Cc:Subject:Date:References:From;
 b=htLZ/ffElFMDXHfiDUo8m3TCuyxx1H1bAtAW0Ksy68nL2Slc3ejVSX+xnRdX8yOR4
 eJTF6ti5Fvz4a1wNSEbmLIJZVeOwYBdo2K19cxJVcJ/vyc2HNTxjWkmwJmONR5IzIB
 x+jOwHycBsrYFgZ0lsjoPqaKF6CCZt88LSgEs464=
Received: from epsnrtp04.localdomain (unknown [182.195.42.156]) by
 epcas5p3.samsung.com (KnoxPortal) with ESMTPS id
 20261201165350epcas5p3d6da7dfba381a1b889e1198c2e11cfb6~tL3q9SIQQ2010620106epcas5p3f;
 Tue,  1 Dec 2026 16:53:50 +0000 (GMT)
Received: from epcas5p4.samsung.com (unknown [182.195.38.94]) by
 epsnrtp04.localdomain (Postfix) with ESMTP id 4jf6RK66pKz6B9m5; Tue,  1 Dec
 2026 16:53:49 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
 epcas5p2.samsung.com (KnoxPortal) with ESMTPA id
 20261201160117epcas5p2ec8720e93d2041c09b70d41eed40efd1~tLJyIklpg0902409024epcas5p2E;
 Tue,  1 Dec 2026 16:01:17 +0000 (GMT)
Received: from green245.samsungds.net (unknown [107.99.41.245]) by
 epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
 20261201160112epsmtip17358ed1035e877bc7b340b9a380cb16a~tLJuKPjkx0935309353epsmtip17;
 Tue,  1 Dec 2026 16:01:12 +0000 (GMT)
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
 <nj.shetty@samsung.com>, linux-xfs@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-block@vger.kernel.org,
 linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linaro-mm-sig@lists.linaro.org, nvdimm@lists.linux.dev,
 linux-ext4@vger.kernel.org, io-uring@vger.kernel.org
Subject: [RFC PATCH v3 00/13] fs: dma-buf direct I/O for XFS and ext4
Date: Tue,  1 Dec 2026 21:29:20 +0530
Message-Id: <20261201155938.3028275-1-nj.shetty@samsung.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261201160117epcas5p2ec8720e93d2041c09b70d41eed40efd1
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261201160117epcas5p2ec8720e93d2041c09b70d41eed40efd1
References: <CGME20261201160117epcas5p2ec8720e93d2041c09b70d41eed40efd1@epcas5p2.samsung.com>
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series extends io_uring dma-buf registered buffers from block
devices to direct I/O on XFS and ext4 files.
It combines the XFS [1] and ext4 [3] series and builds on Pavel's work
to share a registration across files [2].

A new dma_buf_io_tag() file operation returns a tag for the device a
file does I/O to, or 0 if it can't do dma-buf I/O.
One registration serves all files with the same tag.
Block devices use the disk sequence number.
ext4 and XFS use the tag of the device holding the file's data, namely
s_bdev for ext4, and the data or realtime device for XFS.

Paths that copy data through the CPU refuse dma-buf iterators, namely
buffered fallbacks, DAX, holes inside the file, inline data, bounce
buffers, the blk-crypto fallback and integrity metadata.

Changes since [1], [2] and [3]:
- Merge the XFS and ext4 series.
- Replace the struct file field of [2] and FMODE_CAN_DMABUF_IO of [3]
  with a dma_buf_io_tag() file operation.
- Refuse I/O to another device with the tag, instead of one context
  per device.
- Use the disk sequence number as the block device tag instead of the
  gendisk pointer.
- Step over holes past EOF in iomap (Yun Wang).

[1] https://lore.kernel.org/linux-xfs/20261016091919.971295-1-anuj1072538@gmail.com/
[2] https://lore.kernel.org/all/7165ab453cc680276b88f47f9ae89bc4967543cd.1793751001.git.asml.silence@gmail.com/
[3] https://lore.kernel.org/all/20261113070621.273953-1-mengmeng.zhao@linux.dev/

Mengmeng Zhao (4):
  iomap: don't ask for a buffered fallback for dma-buf iterators
  blk-crypto: refuse dma-buf bios in the fallback path
  dax: refuse dma-buf iterators in dax_iomap_rw()
  ext4: support dma-buf registered buffers for direct I/O

Nitesh Shetty (6):
  block: factor out bdev_init_dma_buf_io_ctx()
  dma-buf-io: add tags to share a context between files
  block: set dma-buf-io tag for block files
  dma-buf-io: require O_DIRECT and a tag in dma_buf_io_ctx_create()
  iomap: add dma-buf direct I/O guards
  xfs: support dma-buf registered buffers for direct I/O

Pavel Begunkov (3):
  io_uring: add data to dma-buf conversion helpers
  io_uring/dma-buf: switch to tag file filtering
  io_uring/dma-buf: get rid of struct io_buf_dma

 .../filesystems/iomap/operations.rst          |  3 ++
 block/bdev.c                                  | 28 +++++++++++
 block/blk-crypto.c                            |  8 +++
 block/fops.c                                  | 16 +++---
 drivers/dma-buf/dma-buf-io.c                  | 16 ++++--
 fs/dax.c                                      |  4 ++
 fs/ext4/ext4.h                                | 10 ++++
 fs/ext4/file.c                                | 45 +++++++++++++++--
 fs/iomap/direct-io.c                          | 49 +++++++++++++++++--
 fs/xfs/xfs_file.c                             | 40 +++++++++++++++
 include/linux/blkdev.h                        | 18 +++++++
 include/linux/dma-buf-io.h                    | 19 +++++++
 include/linux/fs.h                            |  1 +
 io_uring/dma-buf.c                            | 19 ++-----
 io_uring/dma-buf.h                            | 24 +++++----
 15 files changed, 257 insertions(+), 43 deletions(-)


base-commit: 71da94f340e4edf35a3995f38d47bc754aeb6819
-- 
2.47.3

