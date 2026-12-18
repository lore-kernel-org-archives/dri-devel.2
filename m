Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E343606A681
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:13:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zk13Hs+I
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A2A58113B41;
	Fri, 18 Dec 2026 23:13:50 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 61317113AE3;
 Fri, 18 Dec 2026 23:12:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5691341E90;
 Fri, 18 Dec 2026 23:12:56 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797635576;
 b=l3QrMGJmjK4I20vb3uZYILrYwDi/9+i8mx0UhePruT6HK1jPkrHLK2r59/LUYoXVLSbN
 kvREIk3ViaCVJE9TLvetwrbxBK4YnIg6LRN/rdVjzb8fXsR/rsNFokOxTSE0vaSsYtw1j
 TwnFJ/p+b2SaMhW3iMieN0dBFX3IP8jv8zVkyUHL5lHgoPL8saiMuf+ywNESPW47tERVt
 rantD8dcaAn8rcdzCpNZDz0wx1jOyCImj9JrvgTrAzet9WWlt652avVzY2JJzOyi2OqgW
 mIbynT0qdem3zPL1ulF7ycBtpXAGfMXSxoxEk9xlT3Neh1V7w5UrCWic5RZtiiZ5XaA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797635576;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=IIVYWyQbLxmniiO9EHpgHSAIMdP4lHIcWI2YNJVpDq0=;
 b=opphvdDxcXBCnCD9E46+MgrBZ68Cg4fipwZUlV8jcuB3PAIlLyJnscQZbwZkG6nbcLnD
 hnGCvXWb8v94MQm/rSWgwCBJRmu6iiCLXVF7GKFqrt/+zqTc50bv9kwGtJOOUWca33Onq
 2847VJeKAAq1dUvvUmkzCvWFTdJ3eQEAR/PeEa/Ifg+vBULQFD2HgeKaQGE4WZ54gFkUs
 y+5OqYa1RSN0llyM7DUEmsZJQZ/0UIJcgmF+UhYQ9379gmLazbQjr1YucS52YR1W/9/i2
 LroiI4E05SFasMvsZf7RoCeT//40EGw5XAoMYgU869v6nTCKwSi4MY4I4ziyKnJWwDw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 0174D1F011CC;
 Fri, 18 Dec 2026 23:12:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797635576;
 bh=IIVYWyQbLxmniiO9EHpgHSAIMdP4lHIcWI2YNJVpDq0=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=Zk13Hs+IzAftIwlRWdFnnYk77ZQ2kLtLlQCTKrLkJr1M0gb2vOzy8Y/QLpqx7AqsF
 UiQwT02riZKb7WDtk+ghnGRRVOKx92Y9gXvh0dyiNNIP/gLLCDI3TZxtom36cx6MO4
 c8SXy2PC5rwtgWaKj6AIkWc0c84I+XqRAiJKDVckkNZUmHwPJ2fe+3n36k5VZoXUZF
 Sng9lTwPc28HTnarP0YsdTSn1Ptk6Ukfju15kd3E/hcGS9pg11uhguGayGtqkbjMtI
 gbbNHwLvHwHcrg6vr+R5cVGuaYFmYB1yiGMOXHzhFgE/2zU1Dg+jMwAv7dyrmxntJd
 czzWfzPUUsgGQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 1254D55627;
 Fri, 18 Dec 2026 23:12:29 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay
 <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 19 Dec 2026 01:12:30 +0200
Subject: [PATCH v16 64/70] arm64: dts: qcom: msm8998: Configure SAWs and
 cpufreq_hw
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-cpr3-gfx-v16-64-34de6f321794@oss.qualcomm.com>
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
 linux-clk@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>, 
 Konrad Dybcio <konradybcio@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4489;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=3NsXrKqW1bAntl5kdHwl6SF/7DjbpYQDREPBiyt0E8c=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7bq3qMVR8z8ExnXLJ/hLukwN3m/cZCbtJPyV1vXvllNq
 u9evAnqZDRmYWDkYpAVU2TxKWiZGrMpOezDjqn1MINYmUCmMHBxCsBEjvxn/2cxw8fE9d6zZ3NO
 z7/O0dxbdCpR+4GXhTgHa2nM2+b/ZYpbLRvi7p7kOvZQ7HTdxiS3nR0cG75y5lbKsguZOspPnqY
 0sXvN/weTuEJeXArXWTKrpccu7HzyyUiXCUe6Ovo1tI+dzJYRznhunKa8Vuz2nBD3xp/rpj9jcf
 dXK2gTevjR3OGxvWPC65DP+rLb/B+lbXR6tP/twZV1v1z5+cNzp8kE5NzS79SISUwQSS7wuF/Ex
 88h1tbW0bLp7Tpb+YnszzVL+ET+njdy9jT0YhVvYtLa9UG7NueaRFUX/wmZuD5Oa7mH68o/sOYf
 UH19Qt/ixlfVSUuOdL9VknScNiPl6/zlGQa7wv9KN6wGAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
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

From: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>

Add the L2 SAW nodes of both clusters and the CPUFREQ HW node, and point
the CPUs at their frequency domains, so that the OSM can be programmed
and CPU frequency scaling becomes available.

The CPUFREQ HW node also describes the RCG clocking the OSM, which the
driver has to set to 200 MHz for the OSM timers to be right, and takes
the speed bin fuse, as it selects which of the operating points the
part supports.

Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
Signed-off-by: Konrad Dybcio <konrad.dybcio@linaro.org>
[db: add the speed bin nvmem cell, describe the OSM clock RCG, drop
 qcom,pll-div]
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/msm8998.dtsi | 42 +++++++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/msm8998.dtsi b/arch/arm64/boot/dts/qcom/msm8998.dtsi
index 42be63704f19..d6fc30182682 100644
--- a/arch/arm64/boot/dts/qcom/msm8998.dtsi
+++ b/arch/arm64/boot/dts/qcom/msm8998.dtsi
@@ -148,6 +148,7 @@ cpu0: cpu@0 {
 			operating-points-v2 = <&cpu0_opp_table>;
 			power-domains = <&apc_cprh 0>;
 			power-domain-names = "perf";
+			qcom,freq-domain = <&cpufreq_hw 0>;
 
 			l2_0: l2-cache {
 				compatible = "cache";
@@ -167,6 +168,7 @@ cpu1: cpu@1 {
 			operating-points-v2 = <&cpu0_opp_table>;
 			power-domains = <&apc_cprh 0>;
 			power-domain-names = "perf";
+			qcom,freq-domain = <&cpufreq_hw 0>;
 		};
 
 		cpu2: cpu@2 {
@@ -180,6 +182,7 @@ cpu2: cpu@2 {
 			operating-points-v2 = <&cpu0_opp_table>;
 			power-domains = <&apc_cprh 0>;
 			power-domain-names = "perf";
+			qcom,freq-domain = <&cpufreq_hw 0>;
 		};
 
 		cpu3: cpu@3 {
@@ -193,6 +196,7 @@ cpu3: cpu@3 {
 			operating-points-v2 = <&cpu0_opp_table>;
 			power-domains = <&apc_cprh 0>;
 			power-domain-names = "perf";
+			qcom,freq-domain = <&cpufreq_hw 0>;
 		};
 
 		cpu4: cpu@100 {
@@ -206,6 +210,7 @@ cpu4: cpu@100 {
 			operating-points-v2 = <&cpu4_opp_table>;
 			power-domains = <&apc_cprh 1>;
 			power-domain-names = "perf";
+			qcom,freq-domain = <&cpufreq_hw 1>;
 
 			l2_1: l2-cache {
 				compatible = "cache";
@@ -225,6 +230,7 @@ cpu5: cpu@101 {
 			operating-points-v2 = <&cpu4_opp_table>;
 			power-domains = <&apc_cprh 1>;
 			power-domain-names = "perf";
+			qcom,freq-domain = <&cpufreq_hw 1>;
 		};
 
 		cpu6: cpu@102 {
@@ -238,6 +244,7 @@ cpu6: cpu@102 {
 			operating-points-v2 = <&cpu4_opp_table>;
 			power-domains = <&apc_cprh 1>;
 			power-domain-names = "perf";
+			qcom,freq-domain = <&cpufreq_hw 1>;
 		};
 
 		cpu7: cpu@103 {
@@ -251,6 +258,7 @@ cpu7: cpu@103 {
 			operating-points-v2 = <&cpu4_opp_table>;
 			power-domains = <&apc_cprh 1>;
 			power-domain-names = "perf";
+			qcom,freq-domain = <&cpufreq_hw 1>;
 		};
 
 		cpu-map {
@@ -3979,6 +3987,11 @@ glink-edge {
 			};
 		};
 
+		power-manager@17812000 {
+			compatible = "qcom,msm8998-gold-saw2-v4.1-l2", "qcom,saw2";
+			reg = <0x17812000 0x1000>;
+		};
+
 		apcs_glb: mailbox@17911000 {
 			compatible = "qcom,msm8998-apcs-hmss-global",
 				     "qcom,msm8994-apcs-kpss-global";
@@ -3987,6 +4000,11 @@ apcs_glb: mailbox@17911000 {
 			#mbox-cells = <1>;
 		};
 
+		power-manager@17912000 {
+			compatible = "qcom,msm8998-silver-saw2-v4.1-l2", "qcom,saw2";
+			reg = <0x17912000 0x1000>;
+		};
+
 		timer@17920000 {
 			#address-cells = <1>;
 			#size-cells = <1>;
@@ -4045,6 +4063,30 @@ frame@17928000 {
 			};
 		};
 
+		cpufreq_hw: cpufreq@179c1000 {
+			compatible = "qcom,msm8998-cpufreq-hw";
+			reg = <0x179c1000 0x1000>, <0x179c3000 0x1000>,
+			      <0x179c0000 0x1000>, <0x179c2000 0x1000>,
+			      <0x179d112c 0x8>,
+			      <0x17914800 0x100>, <0x17814800 0x100>;
+			reg-names = "freq-domain0", "freq-domain1",
+				    "osm-domain0", "osm-domain1",
+				    "osm-rcg", "osm-acd0", "osm-acd1";
+
+			clocks = <&rpmcc RPM_SMD_XO_A_CLK_SRC>,
+				 <&gcc HMSS_GPLL0_CLK_SRC>;
+			clock-names = "xo", "alternate";
+
+			/* The SMUX *must* be at 300 MHz for LUT[0] entry */
+			assigned-clocks = <&gcc HMSS_GPLL0_CLK_SRC>;
+			assigned-clock-rates = <300000000>;
+
+			nvmem-cells = <&cpr_efuse_speedbin>;
+			nvmem-cell-names = "speed_bin";
+
+			#freq-domain-cells = <1>;
+		};
+
 		apc_cprh: power-controller@179c8000 {
 			compatible = "qcom,msm8998-cprh";
 			reg = <0x179c8000 0x4000>,

-- 
2.47.3


