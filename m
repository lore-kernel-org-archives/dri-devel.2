Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80180606A68D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 15:49:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L/UhXsHR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 03CB2112A33;
	Wed, 16 Dec 2026 15:48:54 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 52534112A2A;
 Wed, 16 Dec 2026 15:48:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 335C445E24;
 Wed, 16 Dec 2026 15:48:47 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797436127;
 b=hM9PrgD/prEN5kv1EHdDS4QNt2eBC9N7hl3LCThT2G2iTwdovrtEPlxAYnTnStXzTwcR
 N0EwrX56DCuMF0VeH7SGThVJDhikqugTtLYVtREgpfL5qBiGYAwj4xXEtl8uTBMF4vs1b
 WhdWmkmgaOH9RqTv4sDtm7L3soRcnWfy6XsAu+rdN756KJzow2O2jnIwGuLKCQZn16IKm
 TFHSrLPMdTeFUMFX7KTlyWcSTgPVKMN9Ts5hEeev7get/p+fthZZf2+2MLWC4tpCpg5yz
 DECtd1Wy8t/YQZp8UxzSSDpacZnN6cFk+eYA3ahJnwuS2mAKK7aGmUJyiaC2rFeGoFQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797436127;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=jaseaNTJ6ANinPcL0p9zG6W7/sg3BnUrVS21vuxkPZY=;
 b=2tHjeCHIY43SJTN47eEv1ERAIisgkboQGp7VT8WL5TBYPFJ3YJGH1Rqs9Bq6sULne/xq
 /fwSCh4el7Thz1Rc8w3/uitIjUwcldZTEEP3XkDj/7+PHZAJOpUP+Tru2lBidKAuk11K/
 GwgOrcUNdNAXNoM64+XZhX8uIaFhVdkKGzcLM/kXMMB87YJImMtfqpEXwt/UJU4Srng2p
 r3DOrjXOvn5NmavfhqHlZQSkcPfJN1AoUR9Iq+frg46lfk+TyBEnMtMc8RO5NQcpObOG0
 kKzaaK58wIcxzgrWzGGG32wS//MJEmkCWHZRC9So3tQZpsOElvlXxj2YGi0A+UTejFw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id CB9861F01572;
 Wed, 16 Dec 2026 15:48:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797436127;
 bh=jaseaNTJ6ANinPcL0p9zG6W7/sg3BnUrVS21vuxkPZY=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=L/UhXsHRS0onmqWkA2JjMdhr+vzeSs5W0pO82L1AVnbpPriaQOtAByAM7rJgxm2xL
 FYNFBdhzKJV6uhxe098PxxQmx1Q0HTA3wxpa6Kfs/Rve+ik8MoT5r0JdnDDO7o6WsW
 VSwyrfKW4a/m2r/pPv2JQfPL+GC9CwtZJleRAbMlpm6CngvQYP5Viy5NN8G1vlmWNA
 DYmaSn2ugRsv2RqkNefii/P0CqRWBQ+S3OjdZNK0EIHA+8kkf0a/ilj/yJ22LtS0Uj
 Xu2Y/ERWtlH32w/wiKsuMxNrSLY7hpCxu2MippEoWUwDCITgSg7UdftfzitoStR5S9
 9W9aEQjS5yrsg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 555EA547AF;
 Wed, 16 Dec 2026 15:48:45 +0000 (UTC)
From: Ishu Brar via B4 Relay <devnull+patches.brar.si@kernel.org>
Date: Wed, 16 Dec 2026 21:18:44 +0530
Subject: [PATCH v5 4/5] drm/msm/a6xx: Factor out the common BCM list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261216-adreno-a620-v5-4-7c05c2aee974@brar.si>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797436122; l=1585;
 i=patches@brar.si; h=from:subject:message-id;
 bh=7NYkTo5tvhHXoD0UnVspE85UYUR9We2YyU7qItPWS4w=;
 b=bJrRnCh+giIan9z5BmTBnBGCHy7SUJBRFRar07aICsHJ5KrGFvZTFo5zRJR3oHiA4oWmlgrj4
 D4f4DFar+WKDPAhP7Fytjdftr/dwjK3hs5ibbYjdVJICxy1cqr+wQHZ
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

The A623 entry carries a list of the Bus Clock Managers it votes for
(SH0, MC0 and ACV) which is the same for other A6xx GPUs. Move it to a
shared array so that more entries can refer to it instead of repeating
it.

No functional change.

Signed-off-by: Ishu Brar <patches@brar.si>
---
 drivers/gpu/drm/msm/adreno/a6xx_catalog.c | 22 ++++++++++++----------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_catalog.c b/drivers/gpu/drm/msm/adreno/a6xx_catalog.c
index 04a9e4ca408b..62b4a55f05b3 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_catalog.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_catalog.c
@@ -737,6 +737,17 @@ static const struct adreno_reglist a702_hwcg[] = {
 	{}
 };
 
+static const struct a6xx_bcm a6xx_bcms[] = {
+	{ .name = "SH0", .buswidth = 16 },
+	{ .name = "MC0", .buswidth = 4 },
+	{
+		.name = "ACV",
+		.fixed = true,
+		.perfmode = BIT(3),
+	},
+	{ /* sentinel */ },
+};
+
 static const struct adreno_info a6xx_gpus[] = {
 	{
 		.chip_ids = ADRENO_CHIP_IDS(0x06010000),
@@ -986,16 +997,7 @@ static const struct adreno_info a6xx_gpus[] = {
 			.gbif_cx = a640_gbif,
 			.gmu_cgc_mode = 0x00020200,
 			.prim_fifo_threshold = 0x00010000,
-			.bcms = (const struct a6xx_bcm[]) {
-				{ .name = "SH0", .buswidth = 16 },
-				{ .name = "MC0", .buswidth = 4 },
-				{
-					.name = "ACV",
-					.fixed = true,
-					.perfmode = BIT(3),
-				},
-				{ /* sentinel */ },
-			},
+			.bcms = a6xx_bcms,
 		},
 		.speedbins = ADRENO_SPEEDBINS(
 			{ 0,   0 },

-- 
2.56.1


