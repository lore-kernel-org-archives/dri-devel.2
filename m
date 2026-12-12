Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2261B606A331
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 09:32:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=OZwCZ48v
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DEFA210EAFA;
	Sat, 12 Dec 2026 09:32:09 +0000 (UTC)
X-Greylist: delayed 3640 seconds by postgrey-1.36 at gabe;
 Sat, 12 Dec 2026 07:46:31 UTC
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C25D810E4D1
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 07:46:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=th
 M9L8iKHhwvYytn4WsJIdBidWpd+FQij8DzfN1PhE4=; b=OZwCZ48vz3ypcF7Wwf
 nxBkm/b97jV30yyPp9t2f6Z0WS9sowOuT/js+TQ6fVmrSIj6VG+gfKnVIbJTBRhB
 ardDRiFKA0AaEPGdhC0cXtCQ+CaGqsf8Rxxye7AMbkOJv4BIO5EXWjkde1N6t4g9
 2cuC1kM4XHzBKBr2KxWedPRhw=
Received: from DESKTOP-0QKAPUH.localdomain (unknown [])
 by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id
 _____wDnj9Gw+xxr0i0KPQ--.12254S3; 
 Sat, 12 Dec 2026 15:46:16 +0800 (CST)
From: ZiYue Luo <yyymoon3@163.com>
To: mamin506@gmail.com,
	lizhi.hou@amd.com,
	ogabbay@kernel.org
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Ziyue Luo <yyymoon3@163.com>, stable@vger.kernel.org
Subject: [PATCH 1/2] accel/amdxdna: Use unlocked dma-buf vmap in
 amdxdna_cbuf_clear()
Date: Sat, 12 Dec 2026 15:45:47 +0800
Message-ID: <20261212074548.176094-2-yyymoon3@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212074548.176094-1-yyymoon3@163.com>
References: <20261212074548.176094-1-yyymoon3@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wDnj9Gw+xxr0i0KPQ--.12254S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7tr1DWF1xGr4rCrWDGFW3Jrb_yoW8Zry3pF
 ZI9rZxCr45tw18uayqkF4q9rZ0ya93G3y8Kr4Dt3y3AFn8ZFnrXFy3AF9a9rWDKw4xCr4S
 vrW7t3Z8Xr12yF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pt2Nu_UUUUU=
X-CM-SenderInfo: 5111z0trqtqiywtou0bp/xtbC1AgTNWsc+8it8QAA3i
X-Mailman-Approved-At: Sat, 12 Dec 2026 09:31:55 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ziyue Luo <yyymoon3@163.com>

amdxdna_get_cbuf() exports a carveout dma-buf via dma_buf_export() and
immediately calls amdxdna_cbuf_clear(dbuf) without locking dbuf->resv.
Inside amdxdna_cbuf_clear(), dma_buf_vmap() and dma_buf_vunmap() are
called directly, both of which require the caller to hold dbuf->resv and
enforce it via dma_resv_assert_held().

This triggers lockdep assertion warnings whenever a carveout buffer is
allocated with lockdep enabled.

Use dma_buf_vmap_unlocked() and dma_buf_vunmap_unlocked() instead so
dbuf->resv is properly acquired and released around the vmap/vunmap
operations.

Fixes: 3cc5d7a59519 ("accel/amdxdna: Add carveout memory support for non-IOMMU systems")
Cc: stable@vger.kernel.org
Signed-off-by: Ziyue Luo <yyymoon3@163.com>
---
Note: This issue was identified during an AI-assisted static code audit.
The full call chain and preconditions (including dma_buf_vmap() and
dma_buf_vunmap() asserting dma_resv_assert_held(dmabuf->resv)) were
manually traced and verified against drm-misc-fixes and torvalds/linux.
Compile-tested on x86_64 with W=1 and checked with Sparse (C=2); no
hardware runtime testing was performed.

 drivers/accel/amdxdna/amdxdna_cbuf.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/amdxdna/amdxdna_cbuf.c b/drivers/accel/amdxdna/amdxdna_cbuf.c
index a504560aa..b82646594 100644
--- a/drivers/accel/amdxdna/amdxdna_cbuf.c
+++ b/drivers/accel/amdxdna/amdxdna_cbuf.c
@@ -222,12 +222,12 @@ static int amdxdna_cbuf_clear(struct dma_buf *dbuf)
 {
 	struct iosys_map vmap = IOSYS_MAP_INIT_VADDR(NULL);
 
-	dma_buf_vmap(dbuf, &vmap);
+	dma_buf_vmap_unlocked(dbuf, &vmap);
 	if (!vmap.vaddr)
 		return -EFAULT;
 
 	memset(vmap.vaddr, 0, dbuf->size);
-	dma_buf_vunmap(dbuf, &vmap);
+	dma_buf_vunmap_unlocked(dbuf, &vmap);
 
 	return 0;
 }
-- 
2.53.0

