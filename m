Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F016606A32F
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:47:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=mD18RW0N
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8A44F10FC5E;
	Tue,  8 Dec 2026 15:44:53 +0000 (UTC)
Received: from mailout2.samsung.com (mailout2.samsung.com [203.254.224.25])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3C1BF10E441
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 12:38:42 +0000 (UTC)
Received: from epcas5p2.samsung.com (unknown [182.195.41.40])
 by mailout2.samsung.com (KnoxPortal) with ESMTP id
 20261208123840epoutp02e8fdb299b2dcb1b0ea5d17cdebb62603~vR54DH9PB1026710267epoutp02V
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 12:38:40 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.samsung.com
 20261208123840epoutp02e8fdb299b2dcb1b0ea5d17cdebb62603~vR54DH9PB1026710267epoutp02V
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
 s=mail20170921; t=1796733520;
 bh=jsKwp/oTyDRN4++Z9p/9XZNthDUB7NOs9Oj1E3Wp6LE=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
 b=mD18RW0NDknFjDytzQ2zBu3Ln9sXvixLgHQQ3jgFj0g7rIEPtBbJ8WWol9Xo2Ts+X
 Ab2uPEEZ3KEuGOxUaA4KJkvjm1aFA1/UUDTNA9kpWgGRlcmh1vUfsc5+05lDztZ7wT
 7oufmyiEfWAcjbuKuo1hte7z5Jsl2AMOCPDnflN4=
Received: from epsnrtp03.localdomain (unknown [182.195.42.155]) by
 epcas5p4.samsung.com (KnoxPortal) with ESMTPS id
 20261208123839epcas5p43ae895815cc76923564257e642b0f824~vR53THdV_3017730177epcas5p4J;
 Tue,  8 Dec 2026 12:38:39 +0000 (GMT)
Received: from epcas5p4.samsung.com (unknown [182.195.38.94]) by
 epsnrtp03.localdomain (Postfix) with ESMTP id 4jkJRf5Kf3z3hhT4; Tue,  8 Dec
 2026 12:38:38 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
 epcas5p2.samsung.com (KnoxPortal) with ESMTPA id
 20261208112923epcas5p29cbeab6287d174a29f15b98a5125b1ec~vQ9ZKUuha0531905319epcas5p2J;
 Tue,  8 Dec 2026 11:29:23 +0000 (GMT)
Received: from green245.gost (unknown [107.99.41.245]) by
 epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
 20261208112922epsmtip1bfbc09fc6f8ab901e7f885d8192e9f3e~vQ9XyVrI62890028900epsmtip1h;
 Tue,  8 Dec 2026 11:29:22 +0000 (GMT)
Date: Tue, 8 Dec 2026 16:58:28 +0530
From: Nitesh Shetty <nj.shetty@samsung.com>
To: Mengmeng Zhao <mengmeng.zhao@linux.dev>
Cc: sashiko-bot@kernel.org, dri-devel@lists.freedesktop.org,
 linux-ext4@vger.kernel.org, media-ci@linuxtv.org, nvdimm@lists.linux.dev,
 sashiko-reviews@lists.linux.dev, tytso@mit.edu
Subject: Re: [RFC PATCH v4 09/13] iomap: don't fallback to buffered io for
 dma-buf iterator
Message-ID: <20261208112828.b4ntg6aih75avks6@green245.gost>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261207093012.186688-1-mengmeng.zhao@linux.dev>
X-CMS-MailID: 20261208112923epcas5p29cbeab6287d174a29f15b98a5125b1ec
X-Msg-Generator: CA
Content-Type: multipart/mixed;
 boundary="----XOHaVF2fY75ZEmZSxiDOhm95rMBiyj1s7ID1mFghMngnJcef=_3bc82_"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261208112923epcas5p29cbeab6287d174a29f15b98a5125b1ec
References: <sashiko-outbox-243800@kernel.org>
 <20261207093012.186688-1-mengmeng.zhao@linux.dev>
 <CGME20261208112923epcas5p29cbeab6287d174a29f15b98a5125b1ec@epcas5p2.samsung.com>
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

------XOHaVF2fY75ZEmZSxiDOhm95rMBiyj1s7ID1mFghMngnJcef=_3bc82_
Content-Type: text/plain; charset="utf-8"; format="flowed"
Content-Disposition: inline

On 07/12/26 05:30PM, Mengmeng Zhao wrote:
>From: Mengmeng Zhao <zhaomengmeng@kylinos.cn>
>
>-ENOTBLK tells the file system to retry the write as buffered I/O.
>A dma-buf iterator has no pages, so it can't fallback. Return the
>real error instead.
>
>-ENOTBLK from the file system's iomap_iter_next_fn callback becomes
>-EOPNOTSUPP if nothing was transferred, while a partial transfer still
>returns its progress.
>
>Only files with a dma-buf I/O tag reach these branches.
>XFS and ext4 add the tag in the last two patches.
>
>V2: remove mapping -EBUSY to -EAGAIN under dma-buf, which will trigger
>ASSERT failure and an infinite loop in xfs_file_dio_write_unaligned.
>(sashiko review)
>
>Signed-off-by: Mengmeng Zhao <zhaomengmeng@kylinos.cn>
>Reviewed-by: Li Wang <liwang@kylinos.cn>

Thanks, I will carry this in v4 of the series.
I will drop the Reviewed-by from Li, as I dont see review on the list.
Li Wang, feel free to send your Reviewed-by on the list. I will add it
the next version.
I also shortened the comments and documentation text a bit.

--
Nitesh

------XOHaVF2fY75ZEmZSxiDOhm95rMBiyj1s7ID1mFghMngnJcef=_3bc82_
Content-Type: text/plain; charset="utf-8"


------XOHaVF2fY75ZEmZSxiDOhm95rMBiyj1s7ID1mFghMngnJcef=_3bc82_--
