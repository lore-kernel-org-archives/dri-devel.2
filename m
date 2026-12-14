Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DBC6606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 12:21:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aBWb4kSJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 087D210F570;
	Mon, 14 Dec 2026 12:21:39 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A406010E759
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 12:21:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 583D843CBD;
 Mon, 14 Dec 2026 12:21:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49C391F00936;
 Mon, 14 Dec 2026 12:21:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797250892;
 bh=ZsjUor/faHgI2fGKlxDSc3cV8vFKjqnJcqNzXt3HTnM=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=aBWb4kSJuuHtIEIsfkQxSk3ES5KmQ5p+kNvNn9B9MidMI19pV2DhShMMHpNQdqPEU
 KjoxB2ED0Jh2aK3ys4aJw27ds44BHG0hS0mjV0a10YSRs8Cry7+3cG3dn83ouA7Z3O
 J31Yb5hjTZaJRy5fKEt1ADm4Pryv5B/Ry/ecuNPsTq6P9ZBO8DvdQDkb61voVOFFwC
 A2ElbE64CMZlQxLKM4OF29SPUzjd9Ru9Um8+CheTsY+cov2KLOO7rJcRZ8xdNUX0Be
 r1V8PmQSpdT/coc7+ovR6aofDcB/eMulOU5Zc5/4sTUFKIytlLLGxZDhcSrrl2DLW0
 w6HwZs8g0iCkA==
From: Christian Brauner <brauner@kernel.org>
To: Christoph Hellwig <hch@lst.de>, Nitesh Shetty <nj.shetty@samsung.com>,
 "Darrick J. Wong" <djwong@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Jens Axboe <axboe@kernel.dk>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>,
 Dan Williams <djbw@kernel.org>, Matthew Wilcox <willy@infradead.org>,
 Theodore Ts'o <tytso@mit.edu>, Andreas Dilger <adilger.kernel@dilger.ca>,
 Baokun Li <libaokun@linux.alibaba.com>,
 Ojaswin Mujoo <ojaswin@linux.ibm.com>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Zhang Yi <yi.zhang@huawei.com>, Carlos Maiolino <cem@kernel.org>,
 Pavel Begunkov <asml.silence@gmail.com>
Cc: Christian Brauner <brauner@kernel.org>, gost.dev@samsung.com,
 nitheshshetty@gmail.com, linux-xfs@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-block@vger.kernel.org,
 linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linaro-mm-sig@lists.linaro.org, nvdimm@lists.linux.dev,
 linux-ext4@vger.kernel.org, io-uring@vger.kernel.org
Subject: Re: [RFC PATCH v3 00/13] fs: dma-buf direct I/O for XFS and ext4
Date: Mon, 14 Dec 2026 13:21:16 +0100
Message-ID: <20261214-nannte-abhielt-tierreich-cb6f632111a3@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201155938.3028275-1-nj.shetty@samsung.com>
References: <CGME20261201160117epcas5p2ec8720e93d2041c09b70d41eed40efd1@epcas5p2.samsung.com>
 <20261201155938.3028275-1-nj.shetty@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1777; i=brauner@kernel.org;
 h=from:subject:message-id; bh=JFq/46Yu3rYZUjpMVqSJjY/UJJVdnhyTwnyMP6b7uxo=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrH9891YE6wcFnURSdmcYAEieS+D/4lGy3Rbrp5
 0oLgUPeLg+JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCax/fPQAKCRCOsFbVPuyx
 LfcKD/9VJlPKbBANiWVETvK3ijhBFTQfWmG65wQ3RFCRpxooZioPhC9QSsH5PWUm4Bn5fo0Vac3
 ZhH1BW/n4nqXof462plaoaY8lmFb1qR/FPiUZ3rmz+QoI6Lkzmn72Uv337eO7KIWN5N4sOdfJsZ
 2j2k6dzOwSpDhtNtt9AOnJmspKjaG+L5ch+CYzbqXtkWV6dG52Q6n+td6oq2ycNOtf0mXqZg3X/
 Bk5g4TyTpi8LurjrvheeYvZGRlXMqbJvmIEkyD9MlUXHe39oNIExMo+D/NOUvFEej3Yex049/ak
 0IFQyQtF3fk65++mMzh3bXAR7nqSHsIo/bcaqCAub+F3k1snzaxzoWDmLPHf3mYZ8jVbHxehABn
 vGJ08btXmPNGABpMfVg9Rs91bF6cx74R4fnKtUrruS1pDVL5KzdO89QXw8gb+uBqbtitTOhD8hv
 HW+mj+5DUhtoF7z7I1epJQrxI6+DWoAIGJvChfR9tNNmgae7cmK18k8RZZvjhqcwCUuu/pdtYgh
 /+aZUnyxCpLuThgx7ZW0ShU6KrQzmVx5aNUPPECdHCzYdOARIcWlFecTGqlsAhWNQKZWLgnSa3E
 yQQmCN98J3cniNHK803teYd57MLZNsUWGZwCbwkNaRrfi6cwoKWpjm8c8KG5R4oK2fEp6Rc12KQ
 xELScRlum+ vCcMA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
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
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 09:29:20PM +0530, Nitesh Shetty wrote:
> A new dma_buf_io_tag() file operation returns a tag for the device a
> file does I/O to, or 0 if it can't do dma-buf I/O.
> One registration serves all files with the same tag.

No, please stop piling on ever more file operations just for dmabuf. I
granted one which seemingly also got merged last cycle without an
explicit ack from any VFS people. This is annoying enough already and
next time I'll revert this.

Now you keep piling on. First taking a rare FMODE_* bit and that got
dropped thankfully. Now a second file operation. What's up for next
cycle? Three more file operations and a couple more FMODE_* bits?

You already have ->init_dma_buf_io_ctx(). The tag only exists to answer
whether the file's data is still on the device the buffer was registered
for.

But that can be answered where the bio is built? iomap knows the device
for each extent and the block layer can simply refuse a dma-buf bio for
a disk the buffer wasn't registered on.

That was even part of the first XFS RFC. Then a registration can be
used with any file whose I/O ends up on that disk and you don't need a
tag at all. Why is that not a design that's acceptable?

And whether a file can do dma-buf I/O at all is answered by it
implementing ->init_dma_buf_io_ctx().

So ->init_dma_buf_io_ctx() stays the one and only method. No second
method, no FMODE bit and nothing in struct file unless there are
convincing arguments why this doesn't work.

And even then, at least have the decency to do something like:

int (*dma_buf_io)(struct file *file, struct dma_buf_io_ctx *ctx,
                  enum dma_flags_t);  /* DMA_BUF_IO_INIT, DMA_BUF_IO_CHECK */

and stop bloating file operations.
