Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 834DF606A685
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 15:48:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U6YTbcnC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ACC8B112A32;
	Wed, 16 Dec 2026 15:48:53 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5F200112A2D;
 Wed, 16 Dec 2026 15:48:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7011B629DD;
 Wed, 16 Dec 2026 15:48:46 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797436126;
 b=IZZG7TN/tzN01IuNH3rP4rKosq0vSxLZexr3/fRyM83Q85ePXHY9IferkLSMXTWStH2o
 1mCBWXegKIubXPgBFL/uqCQhWay0YHsg+17LOyxwrpbkfnvbRVl34PMTiUulUekCm5Zla
 QTlczmbFzhUsg3BwwsBNlP4ySOteHKtfe9sEvJKu5i00ETFo83Q4jsI/W7vMwaFpZ0jdU
 Cx4D6NFy9tV2JtDTAuTB8oz40c7FVwKS6jVHMl8V482orJEbItQLjN/TgVdEwN5UGtPOg
 c0zvuiRY32Q9k8TLuTIRHIH0MuWb27qmfPGrNR2SvwXRJzGsqdWa19bC0+GXhz6SbIA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797436126;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=6u8BNffnLcCdq7m4/sbc4dh6OB0OmRGG7s4zwssqSVU=;
 b=jU2N7R8JoZeiIldOQsJixeJi8dV/WvseBoygRnp2aSfgm1+SYRuk4upvbajBPJk46eRi
 WPXr4VLF1nkkZJ7BlioECz6/54Ysvv/O3HgyranwYzZ171MC9O86Pu/TyAcutQns+h3gu
 J8sdseohoPlD6sR/YrmXa11tD3ySfA8+hfq/c/nIsnX4huDy8lnjUKtlGyiX3+M8drjuz
 hURJERyqaWtJltmCLFsUJuDssVlkBoTRiEBOGHMtDVhiTj22IiKG7Q8570pM1sSc9KewC
 ws8/4qrDx1PAk3jxRISAWZuHTd3K4DWit3mWmkgc0RGKdoFl9RAEg4s/prfEcrw3Ffw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 60AAD1F0156C;
 Wed, 16 Dec 2026 15:48:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797436126;
 bh=6u8BNffnLcCdq7m4/sbc4dh6OB0OmRGG7s4zwssqSVU=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=U6YTbcnCGOM9OOdEIj4lf1681YxM9KgtioTI9KGd2uyUYoZSTiIQUrBCCxJc1Qpe8
 4J11kJZPsqjl0MeGVc3hEFQz7qQeLaOuEWSIsUHYH54YLkrEqstZnc2dje2dZWE5zg
 4beu7qbpI80T5ucJeKa7pNG8MxguqsuYQairmdaOoQa/wtC+umhukd8NAnfjYplv3g
 XCvSK6euNSoJwu4zZov7DH8PvEJPC7wfFJ/2jvMsVqo0WUEmz6bjvaKn6uW0t/VpBg
 2+W5PQGPVzFT9s+WwNaf3+Ow03RnAPdRnwSajBZn6/p4/kD4+BFxZk81u2my71y8ei
 Xr/Mi1Q7Q2wxw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id E0A9C547A7;
 Wed, 16 Dec 2026 15:48:44 +0000 (UTC)
From: Ishu Brar via B4 Relay <devnull+patches.brar.si@kernel.org>
Date: Wed, 16 Dec 2026 21:18:42 +0530
Subject: [PATCH v5 2/5] drm/msm/a6xx: Read the PDC resource addresses from
 cmd-db
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261216-adreno-a620-v5-2-7c05c2aee974@brar.si>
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
 linux-kernel@vger.kernel.org, Ishu Brar <patches@brar.si>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797436122; l=3918;
 i=patches@brar.si; h=from:subject:message-id;
 bh=gJV7/lKCsFIRlQwgLNIM7X9T/9t3b3BMCaVYA8EbPt8=;
 b=uYp7ymunW0t8ycQ3lBCYxyIYoxB9X5/q2WR75ULRcZTCHxKZaRstwaL2COfCoLxjQzNThQ23s
 rnHCrNSYVwwDUTJtChTZv3gZRWKl8aKSs9MufTzYHxEVWbryYu2eh6n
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

The GMU PDC sequence is programmed with the RPMh addresses of the xo, mx
and cx resources, which are hardcoded per platform. Read them from
cmd-db by name instead, as the downstream kgsl driver does. The PDC is
not programmed (an error is printed) if cmd-db lacks any of them, and
the GMU bind is deferred until cmd-db is ready.

No functional change is intended: cmd-db holds the same addresses as
the hardcoded values.

Signed-off-by: Ishu Brar <patches@brar.si>
---
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c | 28 +++++++++++++++++-----------
 1 file changed, 17 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
index 48f61b62b58a..3173ab9e77f0 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
@@ -688,7 +688,9 @@ static void a6xx_gmu_rpmh_init(struct a6xx_gmu *gmu)
 	struct platform_device *pdev = to_platform_device(gmu->dev);
 	u32 seqmem0_drv0_reg = REG_A6XX_RSCC_SEQ_MEM_0_DRV0;
 	void __iomem *seqptr = NULL;
-	uint32_t pdc_address_offset;
+	u32 pdc_address_offset = cmd_db_read_addr("xo.lvl");
+	u32 mx_addr = cmd_db_read_addr("mx.lvl");
+	u32 cx_addr = cmd_db_read_addr("cx.lvl");
 	void __iomem *pdcptr;
 	bool pdc_in_aop = false;
 
@@ -703,12 +705,11 @@ static void a6xx_gmu_rpmh_init(struct a6xx_gmu *gmu)
 	if (adreno_is_a650_family(adreno_gpu) ||
 	    adreno_is_a7xx(adreno_gpu))
 		pdc_in_aop = true;
-	else if (adreno_is_a618(adreno_gpu) || adreno_is_a640_family(adreno_gpu))
-		pdc_address_offset = 0x30090;
-	else if (adreno_is_a619(adreno_gpu))
-		pdc_address_offset = 0x300a0;
-	else
-		pdc_address_offset = 0x30080;
+
+	if (!pdc_in_aop && (!pdc_address_offset || !mx_addr || !cx_addr)) {
+		DRM_DEV_ERROR(gmu->dev, "No PDC resource addresses in cmd-db\n");
+		return;
+	}
 
 	if (!pdc_in_aop) {
 		seqptr = devm_platform_ioremap_resource_byname(pdev, "gmu_pdc_seq");
@@ -769,10 +770,10 @@ static void a6xx_gmu_rpmh_init(struct a6xx_gmu *gmu)
 	pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS1_CMD_WAIT_FOR_CMPL_BANK, 0);
 	pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS1_CONTROL, 0);
 	pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS1_CMD0_MSGID, 0x10108);
-	pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS1_CMD0_ADDR, 0x30010);
+	pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS1_CMD0_ADDR, mx_addr);
 	pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS1_CMD0_DATA, 1);
 	pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS1_CMD0_MSGID + 4, 0x10108);
-	pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS1_CMD0_ADDR + 4, 0x30000);
+	pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS1_CMD0_ADDR + 4, cx_addr);
 	pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS1_CMD0_DATA + 4, 0x0);
 
 	pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS1_CMD0_MSGID + 8, 0x10108);
@@ -783,11 +784,11 @@ static void a6xx_gmu_rpmh_init(struct a6xx_gmu *gmu)
 	pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS3_CMD_WAIT_FOR_CMPL_BANK, 0);
 	pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS3_CONTROL, 0);
 	pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS3_CMD0_MSGID, 0x10108);
-	pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS3_CMD0_ADDR, 0x30010);
+	pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS3_CMD0_ADDR, mx_addr);
 	pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS3_CMD0_DATA, 2);
 
 	pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS3_CMD0_MSGID + 4, 0x10108);
-	pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS3_CMD0_ADDR + 4, 0x30000);
+	pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS3_CMD0_ADDR + 4, cx_addr);
 	if (adreno_is_a618(adreno_gpu) || adreno_is_a619(adreno_gpu) ||
 			adreno_is_a650_family(adreno_gpu))
 		pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS3_CMD0_DATA + 4, 0x2);
@@ -2337,6 +2338,11 @@ static int a6xx_gmu_pdev_bind(struct a6xx_gpu *a6xx_gpu, struct device *dev)
 	struct resource *res;
 	int ret;
 
+	/* The PDC sequence is programmed with addresses read from cmd-db */
+	ret = cmd_db_ready();
+	if (ret)
+		return ret;
+
 	gmu->dev = dev;
 
 	/* Set GMU idle level */

-- 
2.56.1


