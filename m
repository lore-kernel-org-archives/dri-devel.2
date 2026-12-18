Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 465AC606A686
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:13:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BKo0QeLz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 98164113ADC;
	Fri, 18 Dec 2026 23:13:13 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 40389113AE3;
 Fri, 18 Dec 2026 23:12:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BCCC2460FA;
 Fri, 18 Dec 2026 23:12:49 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797635569;
 b=Rr935OLkZml4OXOBy3uMZAipDlzKoFiztCq7umakL+q9/KnuM/fYtaTPtPn3z+wbyqka
 knME3zYocP1N7AU5sNLn3IA+W2AipZfjmjb1aW9PAgq39vVlyRDuJwIwBpElgfIXqyzWl
 zjldAirvoaJitYsHJ5fY5ifKo7AGJMdocqITpkXpbTpp3o/IY464dTLycuyZl6KIr5eKq
 pG++lokEoxYuvrqQDyfWjd0LgKEVRkREEC71MRbj/VRoG9kFVvoa4rbLb5MZGUv0S7Oop
 oQppDIACnG8R1NSwPPTI0BBvUuv7JPvTkY3FncAREij6RZBrOzxrFHUZ5ZlD/LymgHQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797635569;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=xQXsuHcdam4+zGm6WpX3HJIjvtneJBIc2fIq0/yKDAA=;
 b=jL80AWxfLzaq8BmGA3/grJ1hES+KMtZmFUjZ6zBl0VZFKB1oTr5zu7GjSSzk9LS7XdSk
 ZbmlzWCD0Cgzw84tt8KwpzpDeACmf6HyOB/OPS/v6xlzmo9Sl18Qxx9x6nuQQRzIFQGIj
 wRKHypo6RmKHbk8exKpMufKj90G8jrZCqkSDi6yd1y/bOrwP1SP0nAMpCmj5WBi+MdRPP
 Uj2TXVTpETteKGT2uXblf0dcrTESUMzfUvKqJ5tbX1YxLhAqonTKypFBdepePGdtG0wQe
 eiR+STtO9aJhnXNkDDebTgivoLwLuuInIvJz+MCs7CYeAU6QlTizKjDB0elPRiO6lDg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 77FAB1F00AF3;
 Fri, 18 Dec 2026 23:12:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797635569;
 bh=xQXsuHcdam4+zGm6WpX3HJIjvtneJBIc2fIq0/yKDAA=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=BKo0QeLzFL9/z493ST03ewZYM7b+ZsghY7Ven73JkNB6b5IAwxDzj9vIhInIMjkEa
 Weq3oQJhc1bRUdb5+D+c7F7bQy1t2PyZvvcMoWeuX87v4CmeSUvdKD2Hrdl/1wkF6o
 LAPodgybXSXr15wFXEw1aoJTbkMdtKd7xPIJtJ2SXDP50F+KDUAnKrzyn76iyRFt+a
 CFw+m7UH0WHFZTsBMTMWJQrioXjjU01lXIlWFBtCwDDXNwamxKBvcSOgNXaoGQSmTr
 1K6vXQBV/AoEvuqZlXzOWmZTE4ACfT52U4kqzlIFT51ZxzZ3BbuklOJ8quF5eg+/Er
 HP+NI+7VqZPdQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 8583A555FD;
 Fri, 18 Dec 2026 23:12:26 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay
 <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 19 Dec 2026 01:12:19 +0200
Subject: [PATCH v16 53/70] dt-bindings: arm: qcom: move the OnePlus 3T to
 the MSM8996 Pro list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-cpr3-gfx-v16-53-34de6f321794@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1163;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=nH0NymkwrF65KdTcuxBDl5yoJ0Wqd37YlIlJHEAt3pw=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJb3AImIhVJ+66OoqXJJ09FxpkVoJywJXxgf+r
 1UE5HmcLEWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW9wAAKCRCLPIo+Aiko
 1a4xB/9etNgaOwx8Sf/oVN/uPl1Z/QS1tQubZj+O6WUpU1S5DIXYYWYVEssYqRGb1GE+MF9jkZe
 yDshDAzj/bBRbGyKReM0TH23Ig/GIYmtM/lGZJbznseR8LEO+2MVOW4PqxsYOtKgFNiMNMlkn/W
 JIeuW/NSesKD8xW3KxYIzvmUyYcflc7FMiKoEMsud0D9iOFC8UfRsUUDVQJ/BuJ1UMvmKHDAjAg
 2Sm0xn/4weuGcIRmLD+8zXMnyKfjzmZX6oQy18jsy0R/NDgHv92L5ed4VyekWw+gQxRkLlAeFNK
 eM7ca/g3oDsa4an95384L5RIAqfaDXSBqSPn1fva/ljlhjJP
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

The OnePlus 3T is built on the Snapdragon 821, which is MSM8996 Pro
(MSM8996SG) silicon, but its compatible is listed with the plain
MSM8996 boards, so it cannot carry the qcom,msm8996pro fallback.

List it with the other MSM8996 Pro devices.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index d659fb000036..0026812d8678 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -429,7 +429,6 @@ properties:
       - items:
           - enum:
               - oneplus,oneplus3
-              - oneplus,oneplus3t
               - qcom,msm8996-mtp
               - sony,dora-row
               - sony,kagura-row
@@ -439,6 +438,7 @@ properties:
 
       - items:
           - enum:
+              - oneplus,oneplus3t
               - xiaomi,natrium
               - xiaomi,scorpio
           - const: qcom,msm8996pro

-- 
2.47.3


