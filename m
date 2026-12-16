Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE919606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 09:54:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m+7OuyKT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CCDEB11269A;
	Wed, 16 Dec 2026 09:54:26 +0000 (UTC)
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com
 [209.85.128.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 537CE11268E
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 09:53:54 +0000 (UTC)
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so15679295e9.2
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 01:53:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797414833; x=1798019633; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=0DR6u+MByDIWOuev9dLMgN4yAJ1nqrqSO1vSkbzN5kA=;
 b=m+7OuyKTy5G11evMOuCAM0WSvrsIkaZuxkJUG/pVmJQdBMGwSwkCndZ7KgM29oZGje
 dXosZ+TQZNr2IGOA0KTmI6+qjmupUZVrO+l3vGXZr/cSszQdkJ30ewRCNniiBSzQIsUJ
 skVjn4gJH/7b6EtmCwlm0YQXWrU/8yRmnbNS+gqoDTbfy/NYTJzndTXqZCXmTCvZP/WR
 OuVGuh2aBaEPHA/P+6zLHug3YInopd/4nqA7KNExMnfUZTLmnYXiuzogrjh3d5gZR9BW
 xq7rUHGf2J+14XnUOObdI2OuoZECwnx10hi1ZLJNapPF/7tILi0AoR/+x7L3lwqcofp1
 d6Jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797414833; x=1798019633;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0DR6u+MByDIWOuev9dLMgN4yAJ1nqrqSO1vSkbzN5kA=;
 b=gnnpYi6NkV9cu+CE5UhigI8KNJpYW09HA4C1prtAI7Xu6Km9cox2SbJNrLwy/FGWiM
 crV1uweA+yENIkgd/fImbxeDIqd5EGKGp15uaoKY56SWe7EZXe+5C1xa0hc44zF1rgm/
 DU3v26sI9P9Tw6x7Knkv0eGMnM/orJGF0d7Y6PuNEFzz6vpKqG7Vr9CvTJYpnYL9Pz0c
 gmQjbsogKTugufz8ncbD14gDZ0hqYy2bNB3XJvi9Mf3XGkDeog67C2A+LEOSm0acFzqa
 12hEUTdkg0i2nB8cpuLtXQECu+QOj8automp4SA1Yst/lA7fFzJqnLLPWPJ3e/P2XCWg
 XX5Q==
X-Forwarded-Encrypted: i=1;
 AL+hErEVmbQKMS7DkMte4tjJRN1Sy3NYF4JzLsoTIui4ea7D6/VKLKVxHjOQDM2Ee3ndJO7fosN8AkiierY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGgThdUmNnC5x03H0NDWzxithCJC/+0KhwVV4et2KtICMA8R8/v
 /gQ79n/dzl+OyZRXgJjlWD68MD46zGeGEvG8Lb1s2r98eEGUDKwhTQyL
X-Gm-Gg: AZFdTZeTEWpl5KVmqj6rQAl71MbTq3aJzplsCHQ8WdJrJDv8taWwBxdqx7Cnn2gSihQ
 dTYckk09rB99emg6f0Ez6jgqr/I9N+sxvwPAwxRq4gjSSBVVWqrQS6eVun5K4PapLwwQWnY020h
 KVS+mNW5vXB7lTsUVtXAQMR9QApp901PGIzz/rt/C33KdnN3w0Mt4/Nzps7sFpDWPN7AZHd44TC
 6V8i3qpRgKBnMrwUm96IVBOW4bZygGxvoSoyd4AJS9DZCIWizAdIh9lELfqC6lrjWHc6v6rBKhE
 5CfhT+gU3AeKrnidfkJd/3Tg2HBxoGsXIWXITtqKlnwHuWwNbmMbUNcdoZtKdopoFGsG1o3OzpB
 ISB1WVtLBubg8GrkAtZ+PcbgFEofzAzvrrjEjUVniZ22yOjIkMuyDQxRtYgmbLWab0n7WLoxykj
 zo7AbFswX1W6p2QMXH/4OO5R6oWRFVShdrkI4cjg5GcTrMHX2jlvcEo81UntfmByz3o+OMMPZCZ
 Md1XA3C4swS4dhvaWkxDMPLfuJKnLdUF7Vr5Y3lpgBo/msICmTI8aELB6mcDkSlVJZ5N9jEx+Qh
 /42YIlVv/DS1kJykj/5AzpBEjECHnM5B+nfUlhsCZj84IiXuXbUaDoJtoCFTkoRymBNAMtiahzw
 O8b6EMEGV6cbgbTmF/Jek
X-Received: by 2002:a05:600d:8402:b0:4bd:9417:dc50 with SMTP id
 5b1f17b1804b1-4bd9417dd9amr19977255e9.15.1797414832655; 
 Wed, 16 Dec 2026 01:53:52 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd93488252sm38005115e9.3.2026.12.16.01.53.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 01:53:52 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Heiko Stuebner <heiko@sntech.de>,
 Oded Gabbay <ogabbay@kernel.org>, Joerg Roedel <joro@8bytes.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, Simon Xue <xxm@rock-chips.com>,
 Jiaxing Hu <gahing@gahingwoo.com>, Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 13/13] iommu: rockchip: Keep RK3568 v2 IOMMU page tables below
 4 GiB
Date: Wed, 16 Dec 2026 10:53:43 +0100
Message-Id: <20261216095343.2504526-14-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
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

On RK3568 the v2 IOMMU page walkers fetch the DTE/PT through a 32-bit
bus, so the page tables themselves must live below 4 GiB; with the
generic v2 ops (no GFP_DMA32) they are allocated above 4 GiB on boards
with more than 4 GiB of RAM and the first translation faults (BUS_ERROR).
The PTEs can still carry a 40-bit PA (per Simon Xue), so only the table
allocation and the DMA mask need constraining.

Select the ops through the match table instead of overriding them in
probe: the RK3576 and RK3588 DT nodes list "rockchip,rk3568-iommu" as a
fallback compatible, so an of_device_is_compatible() check in probe
would downgrade those SoCs to the RK3568 ops as well. List
"rockchip,rk3576-iommu" and "rockchip,rk3588-iommu" explicitly (plain
v2 ops) ahead of "rockchip,rk3568-iommu" (RK3568 variant: GFP_DMA32 and
a 32-bit DMA mask); of_match_device() picks the first table entry
matching any compatible, so each SoC gets the right ops. Matching on
the IOMMU node's own compatible also covers RK3566 boards, which share
the rk356x device tree nodes.

Fixes: 2a7e6400f72b ("iommu: rockchip: Allocate tables from all available memory for IOMMU v2")
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/iommu/rockchip-iommu.c | 32 +++++++++++++++++++++++++++++++-
 1 file changed, 31 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iommu.c
index 1fa3110b1..020efe642 100644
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
@@ -1233,6 +1236,7 @@ static int rk_iommu_probe(struct platform_device *pdev)
 	iommu->num_mmu = 0;
 
 	iommu->rk_ops = of_device_get_match_data(dev);
+
 	if (!iommu->rk_ops)
 		return -ENOENT;
 
@@ -1370,13 +1374,39 @@ static struct rk_iommu_ops iommu_data_ops_v2 = {
 	.gfp_flags = 0,
 };
 
+/*
+ * RK3568 variant: the page walkers fetch the DTE/PT through a 32-bit
+ * bus, so the page tables must live below 4 GiB (GFP_DMA32) and the DMA
+ * mask is kept at 32 bits for the same reason.  The PTEs themselves can
+ * still carry a 40-bit PA (see rk_mk_pte_v2).
+ */
+static struct rk_iommu_ops iommu_data_ops_v2_rk3568 = {
+	.pt_address = &rk_dte_pt_address_v2,
+	.mk_dtentries = &rk_mk_dte_v2,
+	.mk_ptentries = &rk_mk_pte_v2,
+	.dma_bit_mask = DMA_BIT_MASK(32),
+	.gfp_flags = GFP_DMA32,
+};
+
 static const struct of_device_id rk_iommu_dt_ids[] = {
 	{	.compatible = "rockchip,iommu",
 		.data = &iommu_data_ops_v1,
 	},
-	{	.compatible = "rockchip,rk3568-iommu",
+	/*
+	 * The RK3576/RK3588 nodes list "rockchip,rk3568-iommu" as a fallback
+	 * compatible, and of_match_device() picks the first table entry
+	 * matching any compatible, so list them explicitly to keep them on
+	 * the plain v2 ops.
+	 */
+	{	.compatible = "rockchip,rk3576-iommu",
 		.data = &iommu_data_ops_v2,
 	},
+	{	.compatible = "rockchip,rk3588-iommu",
+		.data = &iommu_data_ops_v2,
+	},
+	{	.compatible = "rockchip,rk3568-iommu",
+		.data = &iommu_data_ops_v2_rk3568,
+	},
 	{ /* sentinel */ }
 };
 
-- 
2.39.5

