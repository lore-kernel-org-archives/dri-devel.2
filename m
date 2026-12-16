Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2388606A33E
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:12:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oa4FJymQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 72AC01124C4;
	Wed, 16 Dec 2026 08:12:03 +0000 (UTC)
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com
 [209.85.128.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7C87410FC8E
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:11:57 +0000 (UTC)
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bba5e17cbeso14198005e9.1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 00:11:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797408716; x=1798013516; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OHD3vQbzeDoRuv25P1sUA4S5Qa0HMFXXtLcClTfytJM=;
 b=Oa4FJymQomC/nZaUHd1/qAKwYOK8jgy1l7mFdYB0N7eD+OTsWCYeyfcLj53r1hS1L6
 byVPCc3Ny5CVtjrVSfh8bRkBWkuLIuW0qyA3T0suuy08FEwdjng/SNRk2dj0heMpMXTY
 jTv85PRBX5lJJbSd2u5RyTQjFB36jBuZAnaz4/hag7594snDQ4zr+Iy2i0BgiMYZq2le
 WIroUt3fYFui4olFz9ULjq1uwXIb8478NqX7cjSCmeGEOh5rSZCA//eCLGdNiLo6AIlD
 T+UIW8cR6u11vz9lfQ8LnbIwCGK7Ymsf0OvICGcR5pdgW3Kpd3TD6BdsSoThcy8zZEgN
 nzRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797408716; x=1798013516;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=OHD3vQbzeDoRuv25P1sUA4S5Qa0HMFXXtLcClTfytJM=;
 b=eSGRp/WwJB1xPr0i9kKPZLMuga5i72OeywfSqu/ZfO1dYsBtSQ14DQEfO8HDtEnGSy
 huAvU7YVKhYnsUNQa9I5W1fFbGGMeSt3PaVPFJPZxgSWunEeyBSQ1mzbQNrgFGVq96wD
 0jTy2fzkdn/uKYpiG1i3eNGK0W/FGSCTbYxPG7k9WsvqDx7ns+b/SUxUJOQ/KzBKR1bI
 pn0THuYsvwA/cJKAKYDNcAQV0K6c6AtezSG2S1T+iZXxZGTC+6ywJzj8fHBeImaRe1Tv
 vXxMBBiYfGbcGRiPG0r1Iu0onbeHLThjqfB4/I0WQtCGgRWPdEeW+nyuS5eq+3B6cBGm
 kgWg==
X-Forwarded-Encrypted: i=1;
 AL+hErEuUAFqHpC5tbVdmPXwZvKJzJ0qAGC++UR2pOciEihidHE/oTzOSCFwo0mwBaxWWQTyrnnGcaZpujo=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFpXqsAvbxdO9778xE7GPWkO3b/J8vjWCQm1m9hK78DtKtBQGIP
 WlpvxHgaCiFsuPdH1PZ3g63MUIOV0TQ1PbjqAJ+7yeTvUCnMfqhcHlcu
X-Gm-Gg: AZFdTZePIypMF4NQeFr1JTooBQSw4Z+kcBUFvAeC0qG0LawwdF8DFUr4wIOc64mVQZH
 bgctabhOVMAPDBUyZf6NqJUeDn7zHCOAv2doUZ5RE5ULfYonRwd6qb8ZlJD1EUueziVx73FsNCr
 5cOPBAdh+MDRwr0gTaQFH0uDJj2mGeoBV+zqUKkdThhMOvzcMvQme+8EbRsRSejN1pVKwRhukip
 lBmw7kJr3xb8Dc9rieWfWE/QL2VUu15Tw3jNjXPx14RAr3EzGdyf8w9354M++Jd7bxbYtf1N+Zm
 YaxBR3XfgyJB9ctY3komrjMqWkdxaF/GVsl95COEweLc1I+JkN1rAnEpZxh0lqyhuYI1TW7BFbF
 acGSdOTVYkl3VQbA0ByKUQn40cICkgNIQ7S8Lfaxjn7y5SSBMhitqlbmwcuZiBMsRoZdUT7rokK
 31BR/czmskVOmvEx50B0czdhhKIaA0LWMcev47iAKkjMeGNCn7psfo+MrOzFKYIMh/v/pKahHXK
 iHspVKinSCowX8DGPMjSqn1/ewMa2PsvqAXVvdQb5mwHQrmp8H8fhG47Q6P+BIDoTCKXfDFhslK
 EKcZO+L9oNJ8Si3z5rJybTj3Z94RwsUhCR2v01GF63t1IQLqYQVD7xMG3Ej5EJfTsI0k8resNzI
 TpcSHIHUWeUnATfA3iDvR
X-Received: by 2002:a05:600c:8b08:b0:4a8:cb23:f71b with SMTP id
 5b1f17b1804b1-4bd92d1b9b3mr34950115e9.18.1797408715845; 
 Wed, 16 Dec 2026 00:11:55 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 00:11:55 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net, heiko@sntech.de, ogabbay@kernel.org,
 joro@8bytes.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 chaoyi.chen@rock-chips.com, xxm@rock-chips.com, gahing@gahingwoo.com,
 Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 13/13] iommu: rockchip: Keep RK3568 v2 IOMMU page tables below
 4 GiB
Date: Wed, 16 Dec 2026 09:11:43 +0100
Message-Id: <20261216081143.2332759-15-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216081143.2332759-1-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Midgy BALON <midgy971@gmail.com>

On RK3568 the v2 IOMMU page walkers fetch the DTE/PT through a 32-bit
bus, so the page tables themselves must live below 4 GiB; with the
generic v2 ops (no GFP_DMA32) they are allocated above 4 GiB on boards
with more than 4 GiB of RAM and the first translation faults (BUS_ERROR).
The DTE address field is 32-bit but the PTEs can still carry a 40-bit
PA (per Simon Xue), so only the table allocation needs constraining:
keep the 40-bit DMA mask and add GFP_DMA32 to the table allocations
for IOMMUs whose DT node uses "rockchip,rk3568-iommu".  RK3576/RK3588
keep the plain v2 ops.

Matching on the IOMMU node's own compatible instead of the machine
compatible also covers RK3566 boards, which share the rk356x device
tree nodes.

Fixes: 2a7e6400f72b ("iommu: rockchip: Allocate tables from all available memory for IOMMU v2")
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/iommu/rockchip-iommu.c | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iommu.c
index 1fa3110b1..67a65dc5b 100644
--- a/drivers/iommu/rockchip-iommu.c
+++ b/drivers/iommu/rockchip-iommu.c
@@ -1214,6 +1214,9 @@ static const struct iommu_ops rk_iommu_ops = {
 	}
 };
 
+static struct rk_iommu_ops iommu_data_ops_v2;
+static struct rk_iommu_ops iommu_data_ops_v2_rk3568;
+
 static int rk_iommu_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -1233,6 +1236,16 @@ static int rk_iommu_probe(struct platform_device *pdev)
 	iommu->num_mmu = 0;
 
 	iommu->rk_ops = of_device_get_match_data(dev);
+
+	/*
+	 * RK3568: keep the page tables below 4 GiB for the 32-bit walker.
+	 * Match on the IOMMU node's own compatible (not the machine) so
+	 * RK3566 boards, which share the rk356x DT nodes, are covered too.
+	 */
+	if (iommu->rk_ops == &iommu_data_ops_v2 &&
+	    of_device_is_compatible(dev->of_node, "rockchip,rk3568-iommu"))
+		iommu->rk_ops = &iommu_data_ops_v2_rk3568;
+
 	if (!iommu->rk_ops)
 		return -ENOENT;
 
@@ -1370,6 +1383,19 @@ static struct rk_iommu_ops iommu_data_ops_v2 = {
 	.gfp_flags = 0,
 };
 
+/*
+ * RK3568 variant: the page walkers fetch the DTE/PT through a 32-bit
+ * bus, so the page tables must live below 4 GiB (GFP_DMA32).  The PTEs
+ * can still carry a 40-bit PA, so the DMA mask stays at 40 bits.
+ */
+static struct rk_iommu_ops iommu_data_ops_v2_rk3568 = {
+	.pt_address = &rk_dte_pt_address_v2,
+	.mk_dtentries = &rk_mk_dte_v2,
+	.mk_ptentries = &rk_mk_pte_v2,
+	.dma_bit_mask = DMA_BIT_MASK(40),
+	.gfp_flags = GFP_DMA32,
+};
+
 static const struct of_device_id rk_iommu_dt_ids[] = {
 	{	.compatible = "rockchip,iommu",
 		.data = &iommu_data_ops_v1,
-- 
2.39.5

