Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32747606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:30:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=nm4j1cN5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 667E710FFE9;
	Wed,  2 Dec 2026 09:30:33 +0000 (UTC)
Received: from mailout1.samsung.com (mailout1.samsung.com [203.254.224.24])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2DF7510E517
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 16:55:07 +0000 (UTC)
Received: from epcas5p1.samsung.com (unknown [182.195.41.39])
 by mailout1.samsung.com (KnoxPortal) with ESMTP id
 20261201165505epoutp018c8bb611c743528cd8dc831cdbd07614~tL4w2CVgi1657516575epoutp01k;
 Tue,  1 Dec 2026 16:55:05 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.samsung.com
 20261201165505epoutp018c8bb611c743528cd8dc831cdbd07614~tL4w2CVgi1657516575epoutp01k
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
 s=mail20170921; t=1796144105;
 bh=AFM0OGMuKzzujsVV5M6pzW/zsxSBUMTUb9/Vc39LRb8=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=nm4j1cN5eKduWtK4cenWNyDs1bkWOS2R6ukZaGFbo3tkg3ZsPPgJepWZ8EvwUXita
 pQOBHJ4bovJ0GPuBSmgutX23Hdnt9jbjNmb4/e6WdvB6SiJt6APo8KyZTJKNqmW0Yi
 qtbTjmSlToe9659ridpbMEIg5YcYFWGdID7JClHk=
Received: from epsnrtp01.localdomain (unknown [182.195.42.153]) by
 epcas5p3.samsung.com (KnoxPortal) with ESMTPS id
 20261201165505epcas5p39748d791b447957a53bcf8c9f5a5bb34~tL4wfZyQV1151611516epcas5p39;
 Tue,  1 Dec 2026 16:55:05 +0000 (GMT)
Received: from epcas5p2.samsung.com (unknown [182.195.38.94]) by
 epsnrtp01.localdomain (Postfix) with ESMTP id 4jf6Sm3pXmz6B9m7; Tue,  1 Dec
 2026 16:55:04 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
 epcas5p4.samsung.com (KnoxPortal) with ESMTPA id
 20261201160314epcas5p4054c6414c8de7ab704dd338fe40205ca~tLLfT6f7m0789607896epcas5p4c;
 Tue,  1 Dec 2026 16:03:14 +0000 (GMT)
Received: from green245.samsungds.net (unknown [107.99.41.245]) by
 epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
 20261201160309epsmtip1b258e27939803745fba563f90b8a866d~tLLbBkJNQ0876108761epsmtip1A;
 Tue,  1 Dec 2026 16:03:09 +0000 (GMT)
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
Cc: gost.dev@samsung.com, nitheshshetty@gmail.com, Mengmeng Zhao
 <zhaomengmeng@kylinos.cn>, Li Wang <liwang@kylinos.cn>, Anuj Gupta
 <anuj20.g@samsung.com>, Nitesh Shetty <nj.shetty@samsung.com>,
 linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-block@vger.kernel.org, linux-media@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org,
 nvdimm@lists.linux.dev, linux-ext4@vger.kernel.org, io-uring@vger.kernel.org
Subject: [RFC PATCH v3 10/13] blk-crypto: refuse dma-buf bios in the
 fallback path
Date: Tue,  1 Dec 2026 21:29:30 +0530
Message-Id: <20261201155938.3028275-11-nj.shetty@samsung.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261201155938.3028275-1-nj.shetty@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261201160314epcas5p4054c6414c8de7ab704dd338fe40205ca
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261201160314epcas5p4054c6414c8de7ab704dd338fe40205ca
References: <20261201155938.3028275-1-nj.shetty@samsung.com>
 <CGME20261201160314epcas5p4054c6414c8de7ab704dd338fe40205ca@epcas5p4.samsung.com>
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

From: Mengmeng Zhao <zhaomengmeng@kylinos.cn>

Without native inline encryption, blk-crypto encrypts through the
bio's data pages.
A dma-buf bio has none, so fail it before the fallback runs.
Devices with native support are not affected.
The check can't wait for blk_mq_submit_bio(), as submitters reach the
fallback before the bio is queued.
No in-tree user submits such a bio today.

Signed-off-by: Mengmeng Zhao <zhaomengmeng@kylinos.cn>
Signed-off-by: Li Wang <liwang@kylinos.cn>
Signed-off-by: Anuj Gupta <anuj20.g@samsung.com>
Signed-off-by: Nitesh Shetty <nj.shetty@samsung.com>
---
 block/blk-crypto.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/block/blk-crypto.c b/block/blk-crypto.c
index bc3a9f59574b..01b8d26040dc 100644
--- a/block/blk-crypto.c
+++ b/block/blk-crypto.c
@@ -271,6 +271,14 @@ bool __blk_crypto_submit_bio(struct bio *bio)
 			bio_endio_status(bio, BLK_STS_NOTSUPP);
 			return false;
 		}
+		/*
+		 * The fallback encrypts from the data pages, which a dma-buf
+		 * bio does not have.
+		 */
+		if (op_is_dmabuf(bio->bi_opf)) {
+			bio_endio_status(bio, BLK_STS_NOTSUPP);
+			return false;
+		}
 		return blk_crypto_fallback_bio_prep(bio);
 	}
 
-- 
2.47.3

