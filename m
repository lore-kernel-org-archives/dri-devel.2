Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BB04606C181
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:13:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jelji0+F
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6AF04113B07;
	Fri, 18 Dec 2026 23:13:18 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 94740113B07;
 Fri, 18 Dec 2026 23:13:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 155F460D76;
 Fri, 18 Dec 2026 23:13:04 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797635583;
 b=YUQnrpD350U8utpWSkOAcmujj7ljF3arQyzL25Y8SZdQY15kApfhdECvTfR5XCT7dujT
 YS4AsSy15gjMXSJu4s01VaPAK0mqwMTjIzvwTqa+kb+qkqXtM0FhZmSRacPT2MpF92HMs
 cNkx/Uk8mBoD7Ls1i87S05SAipJRAneqOpHbBvON6q+L+UWe0FqqsmcJmKV9GH6J79lUp
 pNsR113v7EsIoawjVLMLQjj1+NroziuM39x9TJuFFBBcruZ3jkb6vf6dWoM1ayx35Vw0a
 ZNXN5IFwtkokuQrjLcYSyJqgbTwuNNnuSfOVxhKjN+jHeW8tCgUwPeV2XhnBah55IIA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797635583;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=tkYRRwcq3k/o0lqP83vL6+AbcbG4tN4Pqr16LfVBYis=;
 b=AX+rOV1x9GYLbScViqkcb1DFn+MJj74fwYb21oyPmWL7l/MdoP3zhq80w2ZhmP56YsEB
 MiPRNtv4XPI0u7I70vGUyMKvZjTd7W/OY2MRH/+O9DdaIEHrfO8csbnjr24UGGu0q8xcg
 JTOewHzFPMr8NeivB+yjruQBqldgOYfJ93TVjhL4Dk1smpXfsOZ0OmnY9NuWhM2J2aSGh
 LBpB4s1mGz4GzAOuArzVHXGO3BVDaqDIPubBpYeKcfTeucoOkVVQFgVNhsF5UpIf4CmHl
 A+6WBG8gc6pIwOrAEQn8KwVrHafZCtwLYWpiyCOK6Et5FRReJydcIZCfVfRBHXBHSwA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id F29851F0154D;
 Fri, 18 Dec 2026 23:12:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797635583;
 bh=tkYRRwcq3k/o0lqP83vL6+AbcbG4tN4Pqr16LfVBYis=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=Jelji0+FznLDZbCvqnUg4x8CQWag2L9rKG078oDQsL2UWz8oDZ0hZ9Q0n3VjzNzAe
 hQF2TU0r/WMcri8+woks+UELdghSCiUSPUQL9d5yX5ofzdmrHC3ccagL7iJLtyvkG3
 sZoniZROY/T50O4W4lgtY87LsFlVsv0qf4EbJfunPeEfx6ZFXkcUIEUValuWGPGga2
 HoFoKqJa36BXElMq8wwjZsaa5u4KUWEWITHE64D/YSVl+bbCHHmdMhiCqLbHVOqkkJ
 P64OYW7VHFORJpT/yQCj4PubEvAbykfLln5jICOfYCzm/14DuwabDPhRP0Xzgi+ZUZ
 mHr7NmFOCf3uA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id C531D55631;
 Fri, 18 Dec 2026 23:12:29 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay
 <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 19 Dec 2026 01:12:33 +0200
Subject: [PATCH v16 67/70] arm64: dts: qcom: sdm630: add the L2 SAWs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-cpr3-gfx-v16-67-34de6f321794@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1199;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=MwIMLF7uMitT4nbRdt2OKffKF3T8/Mm4jvA45HizNSM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJb3Hy57+nONRzF5QOg7k5CCJDwnjJUjPspvmh
 MPtb6KkbQOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW9xwAKCRCLPIo+Aiko
 1Uz/B/4hVd+G80kI+pnzc6aokNAWyyMgCR243se8eiGNS71TPwnMhBQEW+l9zGrneyroiYnWw2e
 e7cSVIzvgZPIsZ5EuZXP+rUKRXNkqOzyU3ESh4wHh+UkumOf/NpZzSLBDg4NkchyoaGq6TYIWqs
 8QbQpfoDMG6n6SIkW5Nn68Exh7ZgRXsHz7m73HqayB0o1BMkYoClh9hBVTDz+yF8xxqbZmwZN05
 SM2qnr9JPLmt+S9bG+9OroSxYuuOUbh1mFAccrAEePb794T4WqeCCwxKynGRr3p4EDfLmsv0XQL
 d+I86jdU8WeMKq0+s9ORyXMVq3W+fpQTnpavuvKfsK0OsELa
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

The OSM drives the cluster voltage through the L2 SAWs, which have to be
configured for AVS. Without them programmed, the clusters never leave
300 MHz once the OSM is enabled.

Add both L2 SAW nodes.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sdm630.dtsi | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sdm630.dtsi b/arch/arm64/boot/dts/qcom/sdm630.dtsi
index 327a8049f707..b16316b5cdf9 100644
--- a/arch/arm64/boot/dts/qcom/sdm630.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm630.dtsi
@@ -2509,6 +2509,11 @@ compute-cb@9 {
 			};
 		};
 
+		power-manager@17812000 {
+			compatible = "qcom,sdm660-gold-saw2-v4.1-l2", "qcom,saw2";
+			reg = <0x17812000 0x1000>;
+		};
+
 		gnoc: interconnect@17900000 {
 			compatible = "qcom,sdm660-gnoc";
 			reg = <0x17900000 0xe000>;
@@ -2523,6 +2528,11 @@ apcs_glb: mailbox@17911000 {
 			#mbox-cells = <1>;
 		};
 
+		power-manager@17912000 {
+			compatible = "qcom,sdm660-silver-saw2-v4.1-l2", "qcom,saw2";
+			reg = <0x17912000 0x1000>;
+		};
+
 		timer@17920000 {
 			#address-cells = <1>;
 			#size-cells = <1>;

-- 
2.47.3


