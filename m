Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DD4B606A329
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 10:09:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mu3BHdkg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g2GDRtNS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5D77C112EED;
	Thu, 17 Dec 2026 10:09:48 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 63CC1112EDC
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 10:09:26 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BH7cD0Y2395795
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 10:09:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 DP6+9As3KF7H0/ZTyyJvvgDUg+UxVgjQXQgXEgOXukM=; b=mu3BHdkgaeO6sxWY
 AhS4qQiDJwapY1FDWijN5ok7h14KrNQtNB2RlY7Cm3p/NTRpXth8iPeTMAXx0X9O
 TA6av59XfBCPVx/AaWaaZRCG4SY6es+y2JeFp/XZb7gPdYYwEeg++Nn5ZbIdXyS4
 WbG0th7jbS5MsqzZ7iTVisxBzxH2duSfGm6eL0a1hZLpKjILvG6fcvtAhw1fFotV
 sJg/hASgWOIND4a3n5aQV83k+RkBMN8dx1aGXfoVFXBIYKKLNLFfgFzRRPnEs1yS
 MxJpDVDzCd84JD6PVEHYKKRqv7iA5xDFRW63GaeSEsfrzTEkp3r3nX+e+md1iPxM
 ZUM4Kg==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxkrc6-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 10:09:25 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-923d5f78210so9597186d6.2
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 02:09:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797502165; x=1798106965;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DP6+9As3KF7H0/ZTyyJvvgDUg+UxVgjQXQgXEgOXukM=;
 b=g2GDRtNS+xCXhmZo7UyKrxDP6pjZYFdh3nzLlHXcIc1PI79yd3x67osSMYNVvjRCaj
 NoGC2HwUBxlC5yf6qHJ4Jk+jg4p2lq76IlrKp9m/UE1vXQa96GZndFWeh7D57QEJrYgW
 57nat+lVC61CZ7CyRjFpXMnhuUCAK8y4Gkr2Bdg5i9t4sMZhTByp1sguYedM5PRZ2YLj
 vICk/59ExJOQxnmzzlH41+NtPedYDY8S0pnLEBI1U01ZIl0qWksoCnedHQyS0i+X9o47
 ULPIm+a2ivS8w03MBA/QruQ6S6928W9JImrrRap2m1gG8tt/P65p0Eb+8SNAbohHcrv/
 aicQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797502165; x=1798106965;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=DP6+9As3KF7H0/ZTyyJvvgDUg+UxVgjQXQgXEgOXukM=;
 b=Kk9/iJwYnoMlWFMZ1Re7qgSB91S3BwGJ3d2FPTDp7O/j4sQuz9jyaM4WNK8EKReKmd
 pks51rXXokD41dYzpLRxrOMkeJLAcKqDabVMLUgsg2h0PSAHHMAX5zzQ0YIesJqCKu8g
 cyIG468OSZpymIG6wPsS/rS8qF1aRWaOIBFg+fEKXn5AfAHAYsKLWiAclgnG0uW4OdD7
 17gjDVXhqPIymp9Puokr/o1LDPMTMANRNcLjFoaoQNLBDEvLxn4vqd00PVZpqLIXg6Ib
 FJX6DLXA2JCsPzRHCeq55UcsooqTDqoex5iTkSDYMfJui5dzK/tn7jsK2Kf2td3EwivQ
 6ozA==
X-Forwarded-Encrypted: i=1;
 AL+hErH4sHE4l+G3JpN7k95Fdahb9RbnPxN6IqiDprZnYOX2JoODEzlMgHV9zW7ssa9htGmwi5cpso7TljI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE5Tmb677Skg2yJbwyCmt3cIAr0gUpasTc7ZwER16VVRQaHMLWw
 gCHWOZstdXkijwHTOYfQsRciK6SBbRIlDR9xCW+nnww/otM6KmpSngZb93b8Vex6TtRAS6Pd+gD
 /pPb2RzoAeebXc8DrNTP42v4SafufXd7+0ZYl9pIdTldPpD3pSfBdC037x6xylXGCii0/nMg=
X-Gm-Gg: AZFdTZeABdLHRuyX1JpyKr7r9C/PF18xDLBCucjKLwPfRoAiYDrRO9fy+LRHI6FzGeF
 3Zc28Ru3q5erYTdQKBLwodbGL2VHhnWMqkU09fpMVDaOpXilyUN1aQq3nUI6i/aEbo/W+DVu+RS
 R0O+9/KN5DtRA5ks/pFkSrNbln0SS0sRu6jHbu+P6gyjz1bonVGdDAUWn5pv/xuQagD4ToR/g55
 87/y+lgYMXqOHz5Nqb/YJU6UJ7gpvC/Ftl0/KgNtnnbr9FTnT/A8KI0B8VpxsFje7klPOM3YHsx
 v6kJzi291TMiOFNEyate6rDBqLldK8CR6+2smc+XI2nuW7Vh/Vp31UI/NyUxCZ/dfKFdVC/8d4g
 uxpxNXnf5QBD5P6yUmFTjb3ngJNxnjuNQML8qStp6YGORfQ4iTAUBXKP16RHkTafAYylufEdYaM
 /7L3XadGG7+3Grlgi4WlBJGlxicviikmejwH95yEAdbCznyq5N0cqaqpX76zmWXrGdNVzhx92f
X-Received: by 2002:a05:620a:294d:b0:94c:b159:dd37 with SMTP id
 af79cd13be357-94f0e97920amr192241685a.11.1797502164795; 
 Thu, 17 Dec 2026 02:09:24 -0800 (PST)
X-Received: by 2002:a05:620a:294d:b0:94c:b159:dd37 with SMTP id
 af79cd13be357-94f0e97920amr192236885a.11.1797502164159; 
 Thu, 17 Dec 2026 02:09:24 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3b9de3a15e7sm11926671fa.14.2026.12.17.02.09.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 02:09:22 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:09:03 +0200
Subject: [PATCH v3 7/7] arm64: dts: qcom: sm8150-hdk: add display card overlay
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-sm8150-display-card-v3-7-19c16f1f2afe@oss.qualcomm.com>
References: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
In-Reply-To: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
 Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
 Kiran Gunda <quic_kgunda@quicinc.com>,
 Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, mfd@lists.linux.dev,
 Abel Vesa <abel.vesa@oss.qualcomm.com>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3993;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=muyrWJ44XGp7lNJ8sCDHllkxvGFgAU5l8SziSTODqKE=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI7TEKAnFNo5IIOnqxrp2+xCBWPIx5iZS33LzO
 hk4GN1FE+GJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayO0xAAKCRCLPIo+Aiko
 1RJvB/46l7j/nBh7Y3VioOb2nWhyCCW6PDBOdcg41Ob8RUCZ4DZVdk4EbhcoGtrtxEopW4Z9jND
 Di9MYNCG+WcuU9t5x2GgWqY9LCIcs66uAjFfvv1T8IfOf3ZzE+yCLUwMVrBEl2o3IQinJ/niUFK
 ni/SN/ZQgw/JMMIvs9v4Nz1ja822Eu76OdAaeNAMip1sUikjgtw4axatlXIxFqwPnL1VVdx49wu
 B3hCGwD4hPHO4YLoZow2i9YWZ7hooAqpOLgkpyhxhMVOd8xHFnQR41T3vU7Cpyztj+SmHOT3zLD
 jLxReloVhvMNKKr5fKmB3KXakPwkn6L7H8m0kUscbOmPzMik
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: 9GNxC22D6Atr01nok9iikG9cnD7Jx_DR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX95GQsexuwMYR
 GQOJcWRuxf06JDViqiCl7M3pca8MLwOMBN1WtlTWnkYc+AGdfjtp4ICvqZQYve3SLJh4e+L/hBA
 xBTF5t+p0aBdnAKGhwsJZ5wxMzSZ4hg=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b23b4d5 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=k5xu95HCNwnmwRhsQXIA:9 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX8ahOCmquTXQe
 lHKTHdMsUE6Z5Sf5E8ATVa9vzQoLnS1PGJ8D6iFImiuuhNom98pkrLRLOCF9iuUuyd4SoGSh1Pa
 K62VUKTniOn5rokP/qLa8QSua3qyCZbW4rKLKhFyThjhl9rd5JzKZZF+jEiEPJRGHsF4eYtiedq
 vGgDVO2hHCtQkgy9Xk7FK2YGoHxa1T22liAJrQzLQGpUyelerA8TLCXpAX+KLewpArp/hE6Rcxi
 UIEycCOG+OGnpk4YiUBlROzw9i3HelIDx/CnUVRRdsE3fDcxgZ1aYkZCqsywhFUPCPfBlgx45Sc
 JmXcAGkJ+dMox2KaOS9wezm8nOtblnGLmC2vZ/18Ljojzfn7pZrYKuzemiXYgcJ8UBM16OmHdvs
 uu7JgpnvQI45jzFyqQaC4GXyHb76jvzWQ4Ob4Fc7Fw9OSUemdCfqFhTx2mh+dtCRteJrYGsxeWT
 V8sgFjXk5FwH0XvPTAA==
X-Proofpoint-ORIG-GUID: 9GNxC22D6Atr01nok9iikG9cnD7Jx_DR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170040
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The SM8150 HDK can be fitted with a display card carrying a Truly
NT36850 WQHD dual-DSI panel. It uses the PM8150L WLED for the backlight
and LCDB for the bias rails, and it is mutually exclusive with the
on-board LT9611 HDMI bridge.

Only two of the three WLED strings are connected on the card: the
backlight stays dark and the boost runs into the overvoltage limit if
only the third string is driven.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/Makefile                  |   4 +
 .../boot/dts/qcom/sm8150-hdk-display-card.dtso     | 113 +++++++++++++++++++++
 2 files changed, 117 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 61659615615e..c7cd71b526dc 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -465,6 +465,10 @@ dtb-$(CONFIG_ARCH_QCOM)	+= sm7325-nothing-spacewar.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sm7325-xiaomi-lisa.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sm7325-xiaomi-taoyao.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sm8150-hdk.dtb
+
+sm8150-hdk-display-card-dtbs	:= sm8150-hdk.dtb sm8150-hdk-display-card.dtbo
+
+dtb-$(CONFIG_ARCH_QCOM)	+= sm8150-hdk-display-card.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sm8150-microsoft-surface-duo.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sm8150-mtp.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sm8150-sony-xperia-kumano-bahamut.dtb
diff --git a/arch/arm64/boot/dts/qcom/sm8150-hdk-display-card.dtso b/arch/arm64/boot/dts/qcom/sm8150-hdk-display-card.dtso
new file mode 100644
index 000000000000..bd57459f9c86
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/sm8150-hdk-display-card.dtso
@@ -0,0 +1,113 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/*
+ * Display Card kit overlay.
+ */
+
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/interrupt-controller/irq.h>
+
+/dts-v1/;
+/plugin/;
+
+/* Disable HDMI bridge related nodes (mutually exclusive with the display card) */
+&lt9611_codec {
+	status = "disabled";
+};
+
+&mdss_dsi0 {
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	panel@0 {
+		compatible = "truly,wqhd60-nt36850";
+		reg = <0>;
+
+		reset-gpios = <&tlmm 6 GPIO_ACTIVE_LOW>;
+
+		vddio-supply = <&vreg_l14a_1p8>;
+		avdd-supply = <&pm8150l_lcdb_ldo>;
+		avee-supply = <&pm8150l_lcdb_ncp>;
+
+		backlight = <&pm8150l_wled>;
+
+		pinctrl-0 = <&disp0_reset_n_active>, <&mdp_vsync>;
+		pinctrl-1 = <&disp0_reset_n_suspend>, <&mdp_vsync>;
+		pinctrl-names = "default", "sleep";
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+
+				panel0_in: endpoint {
+					remote-endpoint = <&mdss_dsi0_out>;
+				};
+			};
+
+			port@1 {
+				reg = <1>;
+
+				panel1_in: endpoint {
+					remote-endpoint = <&mdss_dsi1_out>;
+				};
+			};
+		};
+	};
+};
+
+&mdss_dsi0_out {
+	remote-endpoint = <&panel0_in>;
+};
+
+&mdss_dsi1_out {
+	remote-endpoint = <&panel1_in>;
+};
+
+&pm8150l_lcdb {
+	status = "okay";
+};
+
+&pm8150l_lcdb_ldo {
+	regulator-min-microvolt = <5500000>;
+	regulator-max-microvolt = <5500000>;
+};
+
+&pm8150l_lcdb_ncp {
+	regulator-min-microvolt = <5500000>;
+	regulator-max-microvolt = <5500000>;
+};
+
+&pm8150l_wled {
+	qcom,num-strings = <2>;
+
+	status = "okay";
+};
+
+&tlmm {
+	disp0_reset_n_active: disp0-reset-n-active-state {
+		pins = "gpio6";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
+	};
+
+	disp0_reset_n_suspend: disp0-reset-n-suspend-state {
+		pins = "gpio6";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-pull-down;
+	};
+
+	mdp_vsync: mdp-vsync-state {
+		pins = "gpio8";
+		function = "mdp_vsync";
+		drive-strength = <2>;
+		bias-pull-down;
+	};
+};

-- 
2.47.3

