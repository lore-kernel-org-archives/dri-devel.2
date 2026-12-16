Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12487606A321
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 15:49:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aoWDif7Q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4989D10EC49;
	Wed, 16 Dec 2026 15:48:58 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F248C112A33;
 Wed, 16 Dec 2026 15:48:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D422045A8B;
 Wed, 16 Dec 2026 15:48:46 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797436126;
 b=N4PPulqrXnKa8Eb7yjwxSeVp5/J32VfZrHWg2o/AvkLXNBSD7XIeAcFEcS9CcZwzI7iV
 3o0VYrUFtzfghypxsa7axBNAG2H6oiMt9SrDEpikT7mqwxQuVxdUmY+aZUvUyhhQlRwJr
 HUbvf7G5O/CJD3HYPrMewSsX2yvUBmgFhWJKZ5xv+ZY+BBH43PAAERzxbyUp1mxNkmLUq
 rzl3PIy8DiAlfofh+14bHsFPCxwkRIQamt8WOINZ6NxEpXTJ1g2a8BsPKwHZuL96O0vTY
 TOfkLFEZiPUJU4dP72TI+I2CHtuEMDOUwVl7JxjW/a+q7yyyYUkc7u6LFTlasndLcnA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797436126;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=iDSM/L4QOihv2oyuJ23TtUnfEWnq8pM8r0f2TNVrmFc=;
 b=ytyyy6oK9kSKA9Kh+lcFcv2EGp0uhsB/BIXiBMgYU7RP2r3xrYe6vU1GLDySXXS+40nK
 xHopaNMHdCJYGdJbcwwf7GNHHGtnyTY0CFl22Ksg+lQc4v0lOsmjayaeDpZP+avLFSjYr
 t0oN7SkcRziJKiwRBfRAOo84Yk7kjaVMqXc2UKy9At635RHP/yqHnoiCuED1lgnXKg1iX
 08Et73aHwZ9lGc+M9bcAqQXyfZPLDHYIFlzyr22rqB8efZn/RPRMsl1lxRMQyDGcqGAPU
 4N7bJqds/CSfw4wlgNW8+ZhYoWnLGB7bZkBQx49qZhsgVvGeWSrQj6KdELVO3hD3N9g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 05B691F01566;
 Wed, 16 Dec 2026 15:48:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797436126;
 bh=iDSM/L4QOihv2oyuJ23TtUnfEWnq8pM8r0f2TNVrmFc=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=aoWDif7QcC1nKNwT3d7Uu0pOLNxut6KHkRVRv0GHEhiBeBCBCfbqfOcO3iHUU0G8O
 8olCSa3ZGCOS784JZGUSgV0UZ6MqGNdKdl4mXbXl/UjqJAea7lmrIWfiPWn0CGSc9y
 uf8YzDRRYtF6zl1zXVbxgYcODyTOmXYR6kdz2z93Gr+p5xU2rch2nJFgNotrui7UdD
 cvGNNDv5+pfAIGzKtVTpOZ5VwsAJZreoT7X7LYqeYAff0rXU97jHj1vGNdvYb3Yo7U
 Zv72++wYZ9FgG2wTg1P8TABRTREsjb8D4YYqF7JzJKFTNGvr9Ap9noY5Wh369KLRo6
 mJZUp+vvfAsNw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 89A56547B3;
 Wed, 16 Dec 2026 15:48:45 +0000 (UTC)
From: Ishu Brar via B4 Relay <devnull+patches.brar.si@kernel.org>
Date: Wed, 16 Dec 2026 21:18:45 +0530
Subject: [PATCH v5 5/5] drm/msm/adreno: Add Adreno 620
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261216-adreno-a620-v5-5-7c05c2aee974@brar.si>
References: <20261216-adreno-a620-v5-0-7c05c2aee974@brar.si>
In-Reply-To: <20261216-adreno-a620-v5-0-7c05c2aee974@brar.si>
To: Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
 Akhil P Oommen <akhilpo@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Ishu Brar <patches@brar.si>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797436122; l=2106;
 i=patches@brar.si; h=from:subject:message-id;
 bh=gsOxCrHWOI18fz+QOMI96/wtG/wUmBe+7ekbQ+vqAEI=;
 b=LkU8BXqg9v9pd10jTC4ktzpDgjBoTTlaaH/lt6a+3M7kGPC0lN8IrCksWiVVgq5N5dTcNlLNR
 LlmjzWSk7tDDLKki81jq6Gr+qX4haM61/0EXKriUQsR1VtoXnC0GhH6
X-Developer-Key: i=patches@brar.si; a=ed25519;
 pk=Ds+E23E3ntzjPzuBDyVRkOouclcNI5k75R+N42yJtCk=
X-Endpoint-Received: by B4 Relay for patches@brar.si/default with auth_id=1189
X-Original-From: Ishu Brar <patches@brar.si>
Content-Transfer-Encoding: 7bit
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
Reply-To: patches@brar.si
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ishu Brar <patches@brar.si>

Add the catalog entry for the Adreno 620 (chip ids 0x06020000 and
0x06020001, the latter on v2 silicon) found in the Snapdragon
765/765G/768G (SM7250). It is an A650 derivative and
uses its SQE and GMU firmware and protect table, together with the A620
zap shader.

The speed-bin fuse values map to the OPP bins as in the downstream
"lito" devicetree: fuse 0 is the default bin and fuse 132 and 115 are
the two alternate ones.

The GMU clock gating mode is 0x00020202, which is what the downstream
driver programs on every A6xx except the A612 and A615 family. Use the
shared list of Bus Clock Managers so that the GMU bandwidth table is
generated from the bandwidth levels of the GPU OPP table.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Ishu Brar <patches@brar.si>
---
 drivers/gpu/drm/msm/adreno/a6xx_catalog.c | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_catalog.c b/drivers/gpu/drm/msm/adreno/a6xx_catalog.c
index 62b4a55f05b3..f1757da6266f 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_catalog.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_catalog.c
@@ -955,6 +955,32 @@ static const struct adreno_info a6xx_gpus[] = {
 			{ 169, 2 },
 			{ 180, 1 },
 		),
+	}, {
+		.chip_ids = ADRENO_CHIP_IDS(0x06020000, 0x06020001),
+		.family = ADRENO_6XX_GEN3,
+		.fw = {
+			[ADRENO_FW_SQE] = "a650_sqe.fw",
+			[ADRENO_FW_GMU] = "a650_gmu.bin",
+		},
+		.gmem = SZ_512K,
+		.inactive_period = DRM_MSM_INACTIVE_PERIOD,
+		.quirks = ADRENO_QUIRK_HAS_CACHED_COHERENT |
+			  ADRENO_QUIRK_HAS_HW_APRIV,
+		.funcs = &a6xx_gpu_funcs,
+		.zapfw = "a620_zap.mbn",
+		.a6xx = &(const struct a6xx_info) {
+			.hwcg = a620_hwcg,
+			.protect = &a650_protect,
+			.gbif_cx = a640_gbif,
+			.gmu_cgc_mode = 0x00020202,
+			.prim_fifo_threshold = 0x00010000,
+			.bcms = a6xx_bcms,
+		},
+		.speedbins = ADRENO_SPEEDBINS(
+			{ 0,   0 },
+			{ 132, 1 },
+			{ 115, 3 },
+		),
 	}, {
 		.chip_ids = ADRENO_CHIP_IDS(0x06020100),
 		.family = ADRENO_6XX_GEN3,

-- 
2.56.1


