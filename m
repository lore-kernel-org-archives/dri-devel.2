Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94E3B606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 07:13:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n7kYr0/2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ba0n5fQb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C3FEF10F896;
	Tue, 15 Dec 2026 07:13:47 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8B8C210F896
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 07:13:35 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF3GS4i1867621
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 07:13:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 BlirIxSZf6bmxGq7YpyQGQCf/+GhsuDBl3EyEkecXdk=; b=n7kYr0/2Tb/pS9nO
 P4mSWSCFjSw801b6hx00sBmXn8RD6aLWhPPsg/kClJ3W/Kk3Pff2P4lSzqWBGaxK
 kaPyAlAevw4dEOcFgOp782EGM0vG1VNa40TjjFTh4klDCm8q1uSPs3egjFp6LYWT
 v349L++TdWN7k5tZqEQLff/c87VCb5dKQUC7UUDOsOL/THh/2Tcw7Tkimd3nY6CC
 T7HtWyC9T9cWk5ue87V9PqWFIUK8eNund1NaTs+8pv6jstVapW/YjXBj4t9YYd2N
 AAXQYGkYTbb0/Dj/O8GG97o21KwxryVLm6FYjIkkL/z8TOT3Q/t8GHiZ/GpP47GV
 ngzoNg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegcmdse-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 07:13:34 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3b5dd3ea77eso469561a91.0
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 23:13:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797318814; x=1797923614;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BlirIxSZf6bmxGq7YpyQGQCf/+GhsuDBl3EyEkecXdk=;
 b=ba0n5fQb93zrgZYiaMcqfeageZWTf6+Yikjk0Kp48T8VIut0eCbSAxqAk7r90v2Cdv
 yU0so2JwaToDqVwQsUOk4913AXteZaGfzP/YAWhw213TtEyEDZ0JK4U0+qL9fpWm3IPZ
 Dog1S3DEL5BRKKl2yb5wRSR2UXBbV0aWKqxpZ2Vk7ZKtFuu9tEBG9ZVcUZiTP8ObTLNn
 64n6JbA0l7jjy/abNEHg/bKtO8vVU3VE/2ofz8sQJoYgC7wt4EvgyxS7Xy1JDjI0HB/u
 BzPAfvm5nfvD1I77N1BrxXyIi50yBz7+Is3LEBcbIBitzNn9FmlFXoH2beQ0EY1AV00H
 JY9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797318814; x=1797923614;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=BlirIxSZf6bmxGq7YpyQGQCf/+GhsuDBl3EyEkecXdk=;
 b=ecYwUGx7RSrFcGuEc6vb8oMloRJbvuoC4/Q/Q16Xw4owRvEsRrYqB4Dh3Vhv9Xtxaz
 SUsjiIIxNJq4ZS9dcaHWTOfixLGWKzU9X83aFZkndqQyEF9BzF93jVb4sVwxoljAQdMV
 F+jfl0Y4NArcS9CX8yHsT9WzOyArBgNHFEcf5Livc4TQQ0sRM/DT/grUMZWej2WHgBsv
 eRTX83wQSItubz8J5dE5r8B0kdPPnjZIRJ7VgaHsnQiF5KJn2jj7bnFuayv9kH2jW+Wi
 9tPdP9VjT3YA0UK9WRiUENWygYfkreSxM/XY9HJxrPW2VX5MYhgQp0wgzFWrWDy7rd5I
 vUUQ==
X-Gm-Message-State: AB4q+uFjgfmHGJS8kdXkaxtQyDFUc4P9VKDS06AycQkjeJR2+PeCAx8q
 bJOaDpbhlfS4TKX5YzmGfGs5U6/vouQ7gVZTi/bU/JDD69OMqlbJnRDNO5/zMX6WhJoZEroIbel
 uuo3Mm5k5TbxSok9Dy697kss9OCQsZc5HoGuvYeC4cL8SGhaMN7qTa+f+Hk7Y4va/Ow56G0s=
X-Gm-Gg: AZFdTZeJrslF9dc6Z9two19azziXVC4xQAZOv+V970j2Vb6409KESTW8lkHKGHTTmmV
 w7EETqjAwM/FE491252gcCC6l/PEsPOpF/34Dg0q6UgAhpatLH+fOnzl6wFvg2+ht0HDZ+0BCQg
 z+rB0kEgqV6Uq7KI7XXg3+CpA7wfyvddfGjYFwyq5ly0xirgILF8wo2CYnF/StJmLMtRGBVSxz6
 6TznF+y9uSs7dm/2KFbaBTTeLBEkyleI/6Dx1MnTZktaALEcTpe0dKG5SONp2oOkEh8kHC93Zhh
 e0gLYQazl/SB8bOxyVLQcnFbrMoj4UPVaZP7I7usJISwufb9oufnv31bUo4W0cX/abPk3b5x+gG
 3/+w4Zxms8u1knT1xfg/yPtV7A/1nlcr5kGF7v27O/mGz+Bp67Mu3LjfV7zSPdanLYzGUgKVo0m
 tL
X-Received: by 2002:a17:90b:4aca:b0:3b5:728d:2d22 with SMTP id
 98e67ed59e1d1-3b931499134mr1202230a91.31.1797318813955; 
 Mon, 14 Dec 2026 23:13:33 -0800 (PST)
X-Received: by 2002:a17:90b:4aca:b0:3b5:728d:2d22 with SMTP id
 98e67ed59e1d1-3b931499134mr1202206a91.31.1797318813441; 
 Mon, 14 Dec 2026 23:13:33 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b934dbbe5esm1995588a91.16.2026.12.14.23.13.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 23:13:33 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 12:42:46 +0530
Subject: [PATCH v3 4/4] arm64: dts: qcom: glymur-crd: Enable HDMI output
 via PS195
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-mahua-hdmi-v3-4-be6111fdcc8e@oss.qualcomm.com>
References: <20261215-mahua-hdmi-v3-0-be6111fdcc8e@oss.qualcomm.com>
In-Reply-To: <20261215-mahua-hdmi-v3-0-be6111fdcc8e@oss.qualcomm.com>
To: Mahadevan P <mahadevan.p@oss.qualcomm.com>,
 Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 Nabige Aala <nabige.aala@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797318777; l=5462;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=37UsKuIwaKWHcFBVzJZRBAMRKKeqrpomz2ljS87crks=;
 b=s5x4/sEVXBwCqtIMqmzzdBhwvVnpH+j/LxoeoLTObXCyTYABVQ0BvuggDRRDGUsFVO6rB22Kt
 eM9WCXF1tjbAnTRCDJ9FlJMod/4TVEqaqbH5r62F18dnUGwUioeytNK
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-GUID: 3PrGpk6tOQIFWEcZub2XrRYe7tmiIh6I
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyOCBTYWx0ZWRfX5pMrClRvUi53
 fVu6Pm5hvZU60hBNcaLR6lWrJpRqwd1Sduj3a5Xg6n5FlM0fvCR5OyXaL64yUBEUveFaJVKHATe
 fhNwlU315wZ0VCM7wET+d4vidqy1fSlevbEsPrj65tJO9CRj9tmekMTFUWqadkCkkHIJKQjT4gM
 /M/2I6+3NJkYtNVlpZY+IyXl7uC3ZZulsObDiI5GVCQkb4pTp4JTxTgdZRDxASl4d8bcScxZx22
 TPtkJ0xwF6ALfOafed4Pz/2z+lE+LdENKEFfkVCc/cjwrQ3VTDQ3inf+pCp169QqrZxDptlYNR4
 szhOpHnk7H5KY7fZM83GfYUtsdOBdPX8sPR6yEmbQxMMgmLViEgjm+2osadxty30tzb6Ls7FLX6
 icJZZMZ3lwKSs7hfMNTMx1wSvsG/Px+akfECc5DuCrBEs94CpPxqxWE3onuZqKykCVX98mw9xOt
 OCR0zMCH2xEyIeqxPZQ==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b20e89e cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=4OHBDxuNJHQT2aTpCosA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: 3PrGpk6tOQIFWEcZub2XrRYe7tmiIh6I
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyOCBTYWx0ZWRfX2RsKXdU4YKt0
 ryUxCG1U8C5szzjUpbpqTLbNS/qedXsK0Zth2DvzfGXFZm3fsjk65sCwWtYMCsR/L10pOmS3bwG
 TGk9Q1ACgLsh0Z9KdUwjOg6YxJhB350=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150028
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

From: Mahadevan P <mahadevan.p@oss.qualcomm.com>

Enable HDMI output on Glymur CoB/SiP, Mahua and Kalambo CRDs through
their shared glymur-crd.dtsi.

Describe the PS195 on i2c13 (qup1_se5, GPIO52=SDA GPIO53=SCL). The
PS195 GPIO11 is pulled high on this board, selecting I2C slave address
0x48. Add the three HDMI power supplies with their regulator-enable
GPIOs and pinctrl states.

Connect the four-lane DP2 path through the USB2 QMP combo PHY to the
PS195 DisplayPort input, and wire the PS195 HDMI output to the HDMI
connector. Add the GPIO126 HPD pinctrl state to glymur.dtsi.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur-crd.dtsi | 147 +++++++++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/glymur.dtsi     |   6 ++
 2 files changed, 153 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
index 5960980a67dc..1b3f36a050b4 100644
--- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
@@ -63,6 +63,17 @@ switch-lid {
 		};
 	};
 
+	hdmi-connector {
+		compatible = "hdmi-connector";
+		type = "a";
+
+		port {
+			hdmi_con: endpoint {
+				remote-endpoint = <&hdmi_bridge_out>;
+			};
+		};
+	};
+
 	pmic-glink {
 		compatible = "qcom,glymur-pmic-glink",
 			     "qcom,pmic-glink";
@@ -142,6 +153,53 @@ vreg_edp_3p3: regulator-edp-3p3 {
 		regulator-boot-on;
 	};
 
+	vreg_hdmi_0p95: regulator-hdmi-0p95 {
+		compatible = "regulator-fixed";
+
+		regulator-name = "VREG_HDMI_0P95";
+		regulator-min-microvolt = <950000>;
+		regulator-max-microvolt = <950000>;
+
+		gpio = <&tlmm 55 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		startup-delay-us = <1000>;
+
+		pinctrl-0 = <&hdmi_0p95_reg_en>;
+		pinctrl-names = "default";
+	};
+
+	vreg_hdmi_1p2: regulator-hdmi-1p2 {
+		compatible = "regulator-fixed";
+
+		regulator-name = "VREG_HDMI_1P2";
+		regulator-min-microvolt = <1200000>;
+		regulator-max-microvolt = <1200000>;
+
+		vin-supply = <&vreg_l18b0>;
+
+		gpio = <&tlmm 54 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		startup-delay-us = <2000>;
+
+		pinctrl-0 = <&hdmi_1p2_reg_en>;
+		pinctrl-names = "default";
+	};
+
+	vreg_hdmi_3p3: regulator-hdmi-3p3 {
+		compatible = "regulator-fixed";
+
+		regulator-name = "VREG_HDMI_3P3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+
+		gpio = <&tlmm 170 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		startup-delay-us = <2000>;
+
+		pinctrl-0 = <&hdmi_3p3_reg_en>;
+		pinctrl-names = "default";
+	};
+
 	vreg_misc_3p3: regulator-misc-3p3 {
 		compatible = "regulator-fixed";
 
@@ -558,6 +616,40 @@ touchscreen@38 {
 	};
 };
 
+&i2c13 {
+	status = "okay";
+
+	hdmi-bridge@48 {
+		compatible = "parade,ps195";
+		reg = <0x48>;
+
+		vdd09-supply = <&vreg_hdmi_0p95>;
+		vdd12-supply = <&vreg_hdmi_1p2>;
+		vdd33-supply = <&vreg_hdmi_3p3>;
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+
+				hdmi_bridge_in: endpoint {
+					remote-endpoint = <&usb_2_qmpphy_out_dp>;
+				};
+			};
+
+			port@1 {
+				reg = <1>;
+
+				hdmi_bridge_out: endpoint {
+					remote-endpoint = <&hdmi_con>;
+				};
+			};
+		};
+	};
+};
+
 &lpass_vamacro {
 	pinctrl-0 = <&dmic01_default>, <&dmic23_default>, <&dmic45_default>;
 	pinctrl-names = "default";
@@ -584,6 +676,17 @@ &mdss_dp1_out {
 	link-frequencies = /bits/ 64 <1620000000 2700000000 5400000000 8100000000>;
 };
 
+&mdss_dp2 {
+	pinctrl-0 = <&usb2_dp_hot_plug_detect>;
+	pinctrl-names = "default";
+
+	status = "okay";
+};
+
+&mdss_dp2_out {
+	link-frequencies = /bits/ 64 <1620000000 2700000000 5400000000 8100000000>;
+};
+
 &mdss_dp3 {
 	/delete-property/ #sound-dai-cells;
 
@@ -895,6 +998,27 @@ ec_int_n_default: ec-int-n-state {
 		bias-disable;
 	};
 
+	hdmi_0p95_reg_en: hdmi-0p95-reg-en-state {
+		pins = "gpio55";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
+	hdmi_1p2_reg_en: hdmi-1p2-reg-en-state {
+		pins = "gpio54";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
+	hdmi_3p3_reg_en: hdmi-3p3-reg-en-state {
+		pins = "gpio170";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
 	kybd_default: kybd-default-state {
 		pins = "gpio67";
 		function = "gpio";
@@ -1105,6 +1229,29 @@ &usb_1_qmpphy_out {
 	remote-endpoint = <&pmic_glink_ss_in1>;
 };
 
+&usb_2_qmpphy {
+	/delete-property/ mode-switch;
+	/delete-property/ orientation-switch;
+
+	status = "okay";
+
+	ports {
+		port@0 {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			/delete-node/ endpoint;
+
+			usb_2_qmpphy_out_dp: endpoint@0 {
+				reg = <0>;
+
+				data-lanes = <3 2 1 0>;
+				remote-endpoint = <&hdmi_bridge_in>;
+			};
+		};
+	};
+};
+
 &usb_hs {
 	dr_mode = "host";
 
diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
index 2e347c7e8f43..76c48d939ba7 100644
--- a/arch/arm64/boot/dts/qcom/glymur.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
@@ -7012,6 +7012,12 @@ data-pins {
 					bias-pull-up;
 				};
 			};
+
+			usb2_dp_hot_plug_detect: usb2-dp-hot-plug-detect-state {
+				pins = "gpio126";
+				function = "usb2_dp";
+				bias-disable;
+			};
 		};
 
 		ctcu@10001000 {

-- 
2.34.1

