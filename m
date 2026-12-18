Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76374606DCF5
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:12:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hwJ+b9o2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4BAEE113AF0;
	Fri, 18 Dec 2026 23:12:40 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C9DD5113AC8;
 Fri, 18 Dec 2026 23:12:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C1A9743C00;
 Fri, 18 Dec 2026 23:12:27 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797635547;
 b=L2RNaAebAh488aDFKNgRTwhikp1554+lpOT9YqyYFzsAEyqAFBEf0r1z8nnT3OG1agM4
 7xupqPVAvau6Iofh1Gj8AUox8F0wNAhq3zZ0S4eG7mihPbH8C8kEw+Dsjs54z785Zb2ga
 ZFLIi/BuTQzvMbk0OZ81mjHSNBQX/Kh8iwOUvTUEEpXMjI7uVT32VRgyG8CMPYfzFxATM
 8Ldq+5x09iXHKIoluhy/JHfdksd2+H43ln9ZVuQ20hVoj3U84qoyA0776cAX1WZZnI/yd
 jBzNJNZ6XsrJULg2qVzRMYsAe9TxbYkkCSpnpYTV+JaT7AgFfk2YA415YutFPhwlW6g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797635547;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=jL36QcDFhycNanz7qiKDGmXN7t6TLomNWgMfICsibPE=;
 b=1jvgZ1MTaopSreng3HN+8kYEJPkgVotHjIEnXOAt3d3AXj2Fn8j5v2khjxhSWRPVMw1J
 XCWxGp8cA3nk3P/hREpalnEUClzh+LIjzavGmcqw2FmsMmT2a3dLZiZLcC1aK/yf/SjfI
 79ix8LH6WP7eUKrdEbnRz7exSG20UscQjsTGmhT5Q7rvf1wVyjtemtEQ9CjvXmCBebrTA
 +PlhHPhlGDoCUStHo85I97KjPjxZwb3/S+yoY73SjvqIMpZuuLt4k7O/T5TFIB7aLFK6u
 u4jiGzQCiBxqyD4mwOd59EOU8+6k5RBCboV9jqukWr5iJH9MuxwGR7SQ3QSSyCkGHMw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 253E71F00AE7;
 Fri, 18 Dec 2026 23:12:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797635547;
 bh=jL36QcDFhycNanz7qiKDGmXN7t6TLomNWgMfICsibPE=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=hwJ+b9o24KRJemW2aZvPWEM2GofBuUYaaYKwfhUpOsHwxlYRQKTosKoJz2EQAhPBd
 NeLOEjU8JXFvby7xqYHNw4MhGPF0JB/XfD0kVHaWlPv+k941fyOlNZ8210PgYZItK+
 lPS3ZUKYC1+Cm6vXmYdlonjhdF8GAMNRb+vrV+ykhUbLtn7ZW40fLhKqyC1E4R22ld
 X8yu5wiUe4zClo34f8UzBu2W0rO/lKRC3ggpPrQ5Bnp2yeK1lXDHaBYt0PVBuDuh6p
 HDeevx5PGB4UAXZutYMyZ0jDbkkq0fhLITZb9G3gzHIIf14Q8e92UdYIuCdHTsq9Yf
 naWzhOtzl252A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 5EE8855578;
 Fri, 18 Dec 2026 23:12:18 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay
 <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 19 Dec 2026 01:11:44 +0200
Subject: [PATCH v16 18/70] pmdomain: qcom: cpr: Constify the ACC register
 sequences
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-cpr3-gfx-v16-18-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jordan Crouse <jordan@cosmicpenguin.net>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
 Mark Brown <broonie@kernel.org>, Oleksij Rempel <o.rempel@pengutronix.de>, 
 Jon Hunter <jonathanh@nvidia.com>, 
 Romain Gantois <romain.gantois@bootlin.com>, 
 Robert Marko <robimarko@gmail.com>, Bjorn Andersson <andersson@kernel.org>, 
 Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Ulf Hansson <ulfh@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>, 
 Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>, 
 Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org, mfd@lists.linux.dev, 
 linux-clk@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1304;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=AUt2UEoNEQix6oYFzZtdhejVmuV5kTRhY8/GSO8ziPQ=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJb2t3Xk7/SgLGgn0QmrFfcgNp47Grix/dJiLW
 uqzRUvT0NqJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW9rQAKCRCLPIo+Aiko
 1Xs/CACZ5z2J1ZUTL/97GW415YD2pJm3hLToRrhMj5Y/BOaU4qbOUUnzxP2QE7bvAIN/oHHpqvC
 bRR/mrCO83TUpOI4qGZskE/Dfvs6I1Okaj/QBufwHkjoyAmEcGHdQSVw69BVXyaMm3l34cij3mJ
 OOXUrJzdFHWrgbCZEtt0rn6tZ6cj/zWkoZPBX3XxYseqeoIAAESALbzHyfu4r//xPw38+JqTa/E
 TV83AmVh1DGTejQTiNzkHUlT6lyvPDq5s+eLxrKMpqUwyooEEr7YGILXMZZOGVm3fjkLyyU8ffc
 2qdTyuDSGqHNxsPP7H7Pj3ye2507guht1Z8oDE++mu4o1rNw
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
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
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The ACC settings are static configuration tables that are only ever
passed to regmap_multi_reg_write(); make them const.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/pmdomain/qcom/cpr.c b/drivers/pmdomain/qcom/cpr.c
index 7a2559db2c7b..d49bb286d7c2 100644
--- a/drivers/pmdomain/qcom/cpr.c
+++ b/drivers/pmdomain/qcom/cpr.c
@@ -188,8 +188,8 @@ struct acc_desc {
 	unsigned int	enable_reg;
 	u32		enable_mask;
 
-	struct reg_sequence	*config;
-	struct reg_sequence	*settings;
+	const struct reg_sequence	*config;
+	const struct reg_sequence	*settings;
 	int			num_regs_per_fuse;
 };
 
@@ -1393,7 +1393,7 @@ static const struct cpr_desc qcs404_cpr_desc = {
 };
 
 static const struct acc_desc qcs404_acc_desc = {
-	.settings = (struct reg_sequence[]){
+	.settings = (const struct reg_sequence[]){
 		{ 0xb120, 0x1041040 },
 		{ 0xb124, 0x41 },
 		{ 0xb120, 0x0 },
@@ -1401,7 +1401,7 @@ static const struct acc_desc qcs404_acc_desc = {
 		{ 0xb120, 0x0 },
 		{ 0xb124, 0x0 },
 	},
-	.config = (struct reg_sequence[]){
+	.config = (const struct reg_sequence[]){
 		{ 0xb138, 0xff },
 		{ 0xb130, 0x5555 },
 	},

-- 
2.47.3


