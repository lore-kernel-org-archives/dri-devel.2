Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46329606A688
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:13:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cPpemcU1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6495E113B24;
	Fri, 18 Dec 2026 23:13:29 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B552E113B08;
 Fri, 18 Dec 2026 23:12:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2979C625D6;
 Fri, 18 Dec 2026 23:12:59 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797635578;
 b=HBIJ31nz05vHY4OTnM6l0Ll16DZik3LrBVfv08nc6VM1mZrOm6nKTpvYzdd46PEllYVe
 yWDI3lYF//ZYBbud7GHRgGwule1dgZywM58dqDXW1pDPEqVlnr7P2dY0lVTC1XNUhAAhk
 7PiuakKNXjJDVygq9Pw+CzIBSL405AnqPKHGr/d7KRjmfwodTL/2Wg1gF7vHAfUfZ6CNn
 D6w4t03zMtqwXl/hDKAj4KxboX0Fku+UaSzgSXb8n6ppDtuhWnbPpT7zFy6qwFeVkSlzC
 UzPQVPuz7U2N4zSBFTMBbfeaiKFn5cw4c4tiJYZhO9LBVPtPCKDziYHZb6Fbr2MIVvA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797635578;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=+Rv8EgQAjs5oVA73+nXPUQVT7qVfZJWUQr0hExZ/AYQ=;
 b=zhUChkJGRvDQAfX2nNasfEhNDjx6yMr02FCisZSDOBSvuutkhyt5iDZPIf3EqkXPiuBu
 mXA8RY928m5xGMjPkiG30/KdIASUL6ggYUBzttn4SSmGxeYwDTNCnaRvsEnt0WwhAWvA0
 /KgFZ+2/nEKFEzpurt++Z3DQpla0DdkFSpu7dHC2IBswMLpRVB5AM21NXDgHvN/+4ulFu
 W57s7yofbR2EkT7bjh1pE5+slnHhfQtLbDS7KsTLLScqON6FtJ2hqUfjhrXMM0RasebMn
 f2Lx4QtcYU70evWnwEM8Rasc71dL3Qr0J6hnP5lLp4MsjzssCuk1cK/62Y1RsUpeJlA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 132FC1F011E2;
 Fri, 18 Dec 2026 23:12:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797635578;
 bh=+Rv8EgQAjs5oVA73+nXPUQVT7qVfZJWUQr0hExZ/AYQ=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=cPpemcU1AYSwkcp0DWhOdQvwUAE09zBAS8tG1zqhRn5mzE0Q3oZdlfTTNfx+wQ693
 GefKrycrOGV6MQBbfYfGUsXgMDqAlZ9aOtmCGtI1oBGGY1VfcQDe2X6fXvCUeDjxLS
 3yGX1Pj7e12lbrDef+Z7/GfZojBO6EDi0eZrZ1wxtmzTkOjS7yjGUjPtEIbBCg63MR
 YcwlZCkxutI85YPYch4Pt0qGgBqsyg1GBzlGKLhaTv33mCmNWP8tv2JekgeXwFoZqu
 xg/DW2ngdZcV/Hf/+LbRxT2A9G4FRtnLOP7dsQz4gfpI/dsh8rMvwZnw6at6bEmaUr
 sm58nFS4taQag==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id F408355605;
 Fri, 18 Dec 2026 23:12:26 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay
 <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 19 Dec 2026 01:12:21 +0200
Subject: [PATCH v16 55/70] arm64: dts: qcom: msm8996pro: read the GPU speed
 bin from its own fuse
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-cpr3-gfx-v16-55-34de6f321794@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1876;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=jNWBLk2xii4lzZc+5s0Q4aMvHX/rPlPYzqQdwSLfSyM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJb3Bn2xGk1VZpeuG6blAymLqVLheFVhr42M/x
 I/gTYcS4/SJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW9wQAKCRCLPIo+Aiko
 1TJaB/oC1FbicKL17zXixSC0kCsfG4ZYX59eO9laZOI9TceP4M5d1vLFEVCIMIUS4yv1/UzZiQh
 y6VEcs8oeYDaa7A3JyYP6zzhxGAdYRUN378M3BbFsCABmuBWF6yZAZBxMtxELx5+RfGycpACsUB
 woXyIbVDly1DPHd4viuhGE7nJ4R7M96j3qkkcRehZYMOuroxgPlp6szMPslx3Qh5JxcRDlgI7kB
 4GDs1t6ItrPHmPKpgyo0mOQ0YUILob+kBPuiMYkqajEKi1GaSQTVmZtfqMz9wHOpn8bhMOhmi/t
 4Zo6JQGxoTHSlM/5DUtwFZA+Q/zEnch6YsVhhoWoZdLmrPqR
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

The MSM8996 Pro GPU OPP table is filtered by the speed bin read from
the MSM8996 GPU fuse at 0x133, but MSM8996 Pro fuses the GPU speed bin
separately, in bits 4 and 5 of 0x13f, which is where the vendor kernel
reads it from. The value at 0x133 is the CPU speed bin, so a part whose
CPU and GPU bins differ gets the wrong set of GPU frequencies.

Describe the MSM8996 Pro GPU speed bin fuse and use it for the GPU.

Fixes: 1ae55caf9e93 ("arm64: dts: qcom: msm8996pro: expand Adreno OPP table")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/msm8996.dtsi    |  2 +-
 arch/arm64/boot/dts/qcom/msm8996pro.dtsi | 11 +++++++++++
 2 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/msm8996.dtsi b/arch/arm64/boot/dts/qcom/msm8996.dtsi
index a75347a2d4f8..fb31882d9a4c 100644
--- a/arch/arm64/boot/dts/qcom/msm8996.dtsi
+++ b/arch/arm64/boot/dts/qcom/msm8996.dtsi
@@ -751,7 +751,7 @@ rpm_msg_ram: sram@68000 {
 			reg = <0x00068000 0x6000>;
 		};
 
-		qfprom@74000 {
+		qfprom: qfprom@74000 {
 			compatible = "qcom,msm8996-qfprom", "qcom,qfprom";
 			reg = <0x00074000 0x8ff>;
 			#address-cells = <1>;
diff --git a/arch/arm64/boot/dts/qcom/msm8996pro.dtsi b/arch/arm64/boot/dts/qcom/msm8996pro.dtsi
index 60e2d4270f08..a2c6a263878f 100644
--- a/arch/arm64/boot/dts/qcom/msm8996pro.dtsi
+++ b/arch/arm64/boot/dts/qcom/msm8996pro.dtsi
@@ -312,6 +312,10 @@ opp-2342400000 {
 	};
 };
 
+&gpu {
+	nvmem-cells = <&gpu_speed_bin>;
+};
+
 &gpu_opp_table {
 	/*
 	 * Unlike CPU opp tables, the GPU driver does not shift speed bins.
@@ -344,3 +348,10 @@ &cbf {
 &kryocc {
 	compatible = "qcom,msm8996pro-apcc", "qcom,msm8996-apcc";
 };
+
+&qfprom {
+	gpu_speed_bin: gpu-speed-bin@13f {
+		reg = <0x13f 0x1>;
+		bits = <4 2>;
+	};
+};

-- 
2.47.3


