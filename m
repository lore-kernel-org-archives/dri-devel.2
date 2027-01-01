Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35E01606A31F
	for <dri-devel@archiver.kernel.org>; Fri,  1 Jan 2027 14:03:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ravnborg.org header.i=@ravnborg.org header.a=rsa-sha256 header.s=rsa2 header.b=hwL8LJ2K;
	dkim=pass header.d=ravnborg.org header.i=@ravnborg.org header.a=ed25519-sha256 header.s=ed2 header.b=iK2IdROT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A091610E435;
	Fri,  1 Jan 2027 14:02:55 +0000 (UTC)
X-Greylist: delayed 963 seconds by postgrey-1.36 at gabe;
 Fri, 01 Jan 2027 14:02:48 UTC
Received: from mailrelay-egress18.pub.mailoutpod3-cph3.one.com
 (mailrelay-egress18.pub.mailoutpod3-cph3.one.com [46.30.212.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0145410E0E2
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 14:02:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1798811203;
 x=1799416003; d=ravnborg.org; s=rsa2;
 h=content-type:mime-version:message-id:subject:cc:to:from:date:from;
 bh=fwUY74KgqiuXZyPKddTKB/IbZ3nMAhEvpXMyeqo4Pf8=;
 b=hwL8LJ2KTvj7NlbUKTcLm2kLVzIz2NhW8uzO4Se4vWMhgFFIzjRtjS4I195YdTt+280EYNBv7KfWe
 WeTT383RUIQU7Zb2OxeW+JXlbnNTpfgFow1RYsa2pDRNmGaKRKJ4gRRlOR4flCj60gFctbccozORJb
 lqlcdFzBRzX1GnKqHpePww39rhAjMS2gokOVOY6dqU4VDelJUYk46eRIt3Q7rhMsMGK9i5ykuh0DkM
 MX3zQEHI0QihG1KnhdyGXrZLqYJL8ZTircVlNa5FbnbjbLbIW1yP6ne3vjYAojs3tCn5qUuCi/zcCK
 SuVqPavbfQ2GtLxnqTUXsBSiLAsoAjQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1798811203;
 x=1799416003; d=ravnborg.org; s=ed2;
 h=content-type:mime-version:message-id:subject:cc:to:from:date:from;
 bh=fwUY74KgqiuXZyPKddTKB/IbZ3nMAhEvpXMyeqo4Pf8=;
 b=iK2IdROTbi72bf371610wWXe5hLYqjHbKD8LEGGsNRRkQHSsvDx6CdYf/Xtk8HDCLuqxK8Iq+P4J8
 6NYFA4oBQ==
X-HalOne-ID: c61a6a69-05e9-11f2-9750-f7361db3b4a7
Received: from ravnborg.org (unknown [2a00:fd01:81e9:6100:a3f7:4d28:dd8f:5748])
 by mailrelay6.pub.mailoutpod2-cph3.one.com (Halon) with ESMTPSA
 id c61a6a69-05e9-11f2-9750-f7361db3b4a7;
 Fri, 01 Jan 2027 13:46:42 +0000 (UTC)
Date: Fri, 1 Jan 2027 14:46:41 +0100
From: Sam Ravnborg <sam@ravnborg.org>
To: Christian Gmeiner <christian.gmeiner@gmail.com>,
 Lucas Stach <l.stach@pengutronix.de>
Cc: Russell King <linux+etnaviv@armlinux.org.uk>,
 etnaviv@lists.freedesktop.org, dri-devel@lists.freedesktop.org
Subject: [PATCH] drm/etnaviv: flush the texture TLB on MMUv1
Message-ID: <20270101134641.GA383686@ravnborg.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On GC880 r5106 and GC2000 r5108 the texture unit sometimes reads from
pages that are already freed, and shows data of another process. The flush
of the MMU in the command stream fails to reach the TLB of the texture
unit in some cases.

Filling the pages with a pattern when freed verified that the GPU reads
them after the flush.
The flush works most of the time, but not always, and I have no clue
why.

Experiments revealed that re-writing the page table address of the
texture unit made the flush reliable. This was a pure trial-and-error
exercise.
All MMUv1 users will see this change.

A test with short lived processes that draw new textures had wrong
textures in about 0.5% of the draws on GC2000 and 0.15% on GC880. With
this change there are none.

I used an LLM to both identify and fix this.

Fixes: a8c21a5451d8 ("drm/etnaviv: add initial etnaviv DRM driver")
Cc: stable@vger.kernel.org
Cc: Christian Gmeiner <christian.gmeiner@gmail.com>
Cc: Lucas Stach <l.stach@pengutronix.de>
Cc: Russell King <linux+etnaviv@armlinux.org.uk>
Cc: etnaviv@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
Signed-off-by: Sam Ravnborg <sam@ravnborg.org>
---
 drivers/gpu/drm/etnaviv/etnaviv_buffer.c |  1 +
 drivers/gpu/drm/etnaviv/etnaviv_iommu.c  | 12 ++++++++++++
 drivers/gpu/drm/etnaviv/etnaviv_mmu.h    |  1 +
 3 files changed, 14 insertions(+)

diff --git a/drivers/gpu/drm/etnaviv/etnaviv_buffer.c b/drivers/gpu/drm/etnaviv/etnaviv_buffer.c
index 99c91a9eecf1..051a75bc2e78 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_buffer.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_buffer.c
@@ -352,6 +352,7 @@ void etnaviv_buffer_queue(struct etnaviv_gpu *gpu, u32 exec_state,
 					       VIVS_GL_FLUSH_MMU_FLUSH_UNK2 |
 					       VIVS_GL_FLUSH_MMU_FLUSH_PEMMU |
 					       VIVS_GL_FLUSH_MMU_FLUSH_UNK4);
+				etnaviv_iommuv1_flush_tx(gpu);
 			} else {
 				u32 flush = VIVS_MMUv2_CONFIGURATION_MODE_MASK |
 					    VIVS_MMUv2_CONFIGURATION_FLUSH_FLUSH;
diff --git a/drivers/gpu/drm/etnaviv/etnaviv_iommu.c b/drivers/gpu/drm/etnaviv/etnaviv_iommu.c
index 38377b2065b7..fc166a16dd50 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_iommu.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_iommu.c
@@ -113,6 +113,18 @@ static void etnaviv_iommuv1_restore(struct etnaviv_gpu *gpu,
 	gpu_write(gpu, VIVS_MC_MMU_RA_PAGE_TABLE, pgtable);
 }
 
+/*
+ * The MMU flush in the command stream does not always reach the TLB of the
+ * texture unit. Writing the page table address does flush it.
+ * The address stays the same, so this is fine while the GPU is busy with
+ * an earlier job.
+ */
+void etnaviv_iommuv1_flush_tx(struct etnaviv_gpu *gpu)
+{
+	u32 pgtable = (u32)to_v1_context(gpu->mmu_context)->pgtable_dma;
+
+	gpu_write(gpu, VIVS_MC_MMU_TX_PAGE_TABLE, pgtable);
+}
 
 const struct etnaviv_iommu_ops etnaviv_iommuv1_ops = {
 	.free = etnaviv_iommuv1_free,
diff --git a/drivers/gpu/drm/etnaviv/etnaviv_mmu.h b/drivers/gpu/drm/etnaviv/etnaviv_mmu.h
index 7f8ac0178547..32d62fe44257 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_mmu.h
+++ b/drivers/gpu/drm/etnaviv/etnaviv_mmu.h
@@ -120,6 +120,7 @@ etnaviv_iommuv1_context_alloc(struct etnaviv_iommu_global *global);
 struct etnaviv_iommu_context *
 etnaviv_iommuv2_context_alloc(struct etnaviv_iommu_global *global);
 
+void etnaviv_iommuv1_flush_tx(struct etnaviv_gpu *gpu);
 u32 etnaviv_iommuv2_get_mtlb_addr(struct etnaviv_iommu_context *context);
 unsigned short etnaviv_iommuv2_get_pta_id(struct etnaviv_iommu_context *context);
 
-- 
2.53.0

