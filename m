Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93348606A339
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 14:04:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gWoJf+Vk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UoEdW/wl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F0EF610F67C;
	Mon, 21 Dec 2026 14:04:44 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C1F1F10F681
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 14:04:02 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLBV5eM3247630
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 14:04:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 mJY6ink+p1pSxqTSRAx1Qi2wJUFYniouoe3tU3BVz2c=; b=gWoJf+VkLJe7140M
 8KSJf0Tw6CKd4+/ajsln+5qqEm8Wqn3OITjnpEmjd+1YevQZwCOT416Do0R2f9Vs
 zs61WJmeTCG0Zkat7xte2w6d7r6ooimg5DMhlaANSAzQajbiVWr//wsUfJGFHKcT
 cRQXK0FRwEyNyMWRNc+juqbjsfA6kHWXUX9Kz3UBpVIijIFY4fv5FtsjKfKvi6cC
 Ln2EQV9o1s17koNiO0wM/LRSyk31QTR1rRMNQVNclfs/ZmVqBA0TSku+/a3V0ZRh
 gIpeZQv2fcEGxmxewUY88zCLkXd/sBDK3u0Ti8yzSPM5ywExS98lUkToIQojhtt+
 tvKXdg==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com
 [209.85.217.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy189ftv-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 14:04:01 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id
 ada2fe7eead31-7dd8e051bcaso147171137.0
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 06:04:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797861840; x=1798466640;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mJY6ink+p1pSxqTSRAx1Qi2wJUFYniouoe3tU3BVz2c=;
 b=UoEdW/wlghzDN+phdYviAol1RyhlOkXpbUE6xeluFlheYvlZtEUo2UNsyv1alDMNHo
 Op3mMkUyi1Ls+iYL+6iJY7ZHSLPcyEnd/gfY8Y09S3EDa6i4JHB5GRuvpm+TuxStbiZo
 TMFDgjMKDW6zys5/mz+ZWLmvi5/ppJbsv4/OBkdPUVbbD6Px7GnILrIio4JDNJGfI2wU
 Xg10neY8iPm1rEUddD6HHzQPgO4h5EqC8r4fuyOZVLNy/dqm2Ah/4A9jWo/g66NGDgAf
 ERVTQBH6tScKvPEpeiVtBFKYGqLAoVE0Vu5st2WxVxPtafvesaJJrFc3XcKHKR0J/MFD
 eHHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797861840; x=1798466640;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=mJY6ink+p1pSxqTSRAx1Qi2wJUFYniouoe3tU3BVz2c=;
 b=JSK640XA3ifn71O7W4vvkrgpHGSN3pvta97e3Xy3lZsGEbVUjsOp01NIA9PBKi4K6m
 c4OteXGfGiMo7Y5vNQezH3wWmcL9qmL701h/d3Xml+a43hepHrMxe36o2ATW//J8VLkS
 Od9dMOcZI8md1JpIAdcfIjFkGBBYM24SNuHBidaL7JUIBqGU2NHph+Xhjcv7GoLAQy6k
 UJDdaulzhnd1VjZeNGy8PZ/QBhu9gcWmeF9YXcEfEOu2LlbCqbUipfYNdI3e763xhDuH
 yz4ivBAGV2ZjvRXaFt+aBsUrVi1alQSA5RTUIvbj+Q3z1ADxZf8sjGgPCda0LUG6mr1p
 Hl+g==
X-Forwarded-Encrypted: i=1;
 AL+hErGEkMRJG3tPtuuH33DHKhgw9sp6AWhIkKCqzUw30NwVPheZmVZqhW6I88vH3u5YQeh9yIdLW2L5rLk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHXIy2hz4wjjfbAesP6cfEWuc0HkSu/THpHItavhzogOgyH1JHG
 V30XbF0godZpqQ+sqNz7JUhUVsx/CVQnBbZALaXAttwDkaS+GtrJ6Oq+dXqAZAfB8Y7eCXLWBAD
 FoAA1NeHSW26hYu6SI8Qa7XDkUSqwpYQmwcMhvHk3fzWPoxzkACrkKw8Vr2wkXMRfWL19Z+s=
X-Gm-Gg: AZFdTZf+9NfvuJ2Vq9x/vS5Zt/YL5arzdmao0GCLlochcVefrRWKgToBXeae+0r+0Fe
 Dp/kN2zdY235rQ/QGa6cC6dF9NJNeT1w65BsxqgJUeXowbf2JY0Ymr0bE6my3DGsa12VqKFpwsY
 Lkj64wLb6QVlaP3cBzsW3c9zXS3ofIZwNk/JowxxTQzrl25Xh+bjZbKsUIe7aUIFZtmYDtCmVrr
 WUQGMGA5MdbQzI5taFsFeCuPhXnQ0wkX5EqsK7tZVv/ZmLevQS6WkOfTMIL4sehsqjJUXX9imS+
 oi1rImBCya7yO/O6stLU3Hy2yf08Hb0JrBTQN0pUvOhKrjOljFutOpc9hPlBNfzBB81gOaLBK3I
 MqFjksLc4E0jKwKRGi8WWhiSMsm5BG+3M5SdDE0aFDPttUsLwsIlyzVuu3v0PbRmTLMyCvK8n3K
 1tSj53SA==
X-Received: by 2002:a05:6102:918:b0:7db:21f1:67bf with SMTP id
 ada2fe7eead31-7dd90891b50mr1806057137.17.1797861840172; 
 Mon, 21 Dec 2026 06:04:00 -0800 (PST)
X-Received: by 2002:a05:6102:918:b0:7db:21f1:67bf with SMTP id
 ada2fe7eead31-7dd90891b50mr1805989137.17.1797861839691; 
 Mon, 21 Dec 2026 06:03:59 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:de8f:de25:7769:b324])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6d077ef6f15sm939444a12.26.2026.12.21.06.03.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 06:03:51 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 15:03:34 +0100
Subject: [PATCH v3 9/9] arm64: dts: qcom: eliza-evk: Add native HDMI
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-drm-msm-hdmi-eliza-v3-9-cc003c7f5175@oss.qualcomm.com>
References: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
In-Reply-To: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 devicetree@vger.kernel.org,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
 linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3266;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=toSudAqPceXP/FrLYK9rMDL/o7I8z9+YmJ8HrDCGs0I=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrKTHFNjUyh4ZizAj5UnbijbEZbEmXWM3XB7bDV
 u3zyAO+2BiJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaykxxQAKCRDBN2bmhouD
 17WzD/9jCNbAsjuajuA8LAZ/y49Z1ffMmW/Fr0DU9X/z6N2AE04RwEcvbSWBs6KI41xpaf0KtBS
 Qq+oLHo9rcIrkx09Jr1hVrRcWZGUa2BJS+9tVhZRbr80fL+mHncQzIIBm1ydCC8zDL4TMaq79R3
 zoSqlcpvDhRshQWql+SZsvCQ7Bpy+Yzli1VGbaSXqtPojC9rKynALXZ05wzCxBL7W7E3QX6KVfS
 vbiXd81s2RS0exRAG4x+NeOF2gb3YiGZezqrbPkMpgBcA0XMut2Y66vDDZF5++WsOLA1JMNMcK/
 W6Lm+7guHTsg4kgNncdEh5YwfOqkf5FuJ/gGIwfSoD8xyup4cUMyq91Eh+YuZo7q+opBHgv366L
 eYunSP3WR28sFnX3d9qFmmw6O/19GGNIiK0xZkO9fLSXKaBqCjHxpoaOT6fMVrTYVCTbKqPQtGu
 tF46taWOgjf/T1UZelSZ/dyKQsqwgrhYmeCy295/qE1+/uBF9uMARAtWrN9UXs645CHxyXbZbwT
 /hj0chElydCcakgFY8Zi75N6dK2IvvZCPXgiQ/AEMe6J9VjvVVz1bag1BggQffZL1H93wjqjDHj
 53wuupuYiAroZiuIMrx2xTX47l61IDBW1PYgIfP67S85kDRdPQ0AvQswOCvoiUF0tF5Sr+HFcnA
 RlydXyONIpXuuyQ==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-GUID: YOwhLxZ5DnOZP0S4guE81AF7rPCDEk5N
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX1Sw265UxJcFc
 r0C48hN/GqHDgW5uJZddtTyiQqUoOihFW5uexzAeuppFzxJccHpcqDjPTh5IIby+YQOGGtzomxj
 pqFcvr5FinmhYPPwnAzUdmeW9pQcFLc=
X-Authority-Analysis: v=2.4 cv=CK6/zhrD c=1 sm=1 tr=0 ts=6b2931d1 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=zC-t_P1c5xh5SWU2YfsA:9 a=QEXdDO2ut3YA:10 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-ORIG-GUID: YOwhLxZ5DnOZP0S4guE81AF7rPCDEk5N
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX1sa4daAme67M
 TndbunuLZrncKHWJr7iumunLc56kk4Ka0k36+rEZdfQZOjb+/qNs+kwDryUNRE14xH3MsIJUF+F
 JtOC/ZD1NcGNJPn7QxyCHUe8ojfAyso5/sDoD8xHaJtu6uVababw7vH6DfIDpOp2DI4IXzsmAzO
 KvYJa9IX11+K1+XKJN4CPxNC1ZO4oZHZa0kmCrNSojyQtKhUlz+FskpUFkVaxL7I4tnSQYxww/8
 M9WBaZ6oPIOfK/wX5RxPhH5Yarpz+x2WTZld36L1oYYgKWzPsiichQ/Zncq1dUTgtxY06/1lQzC
 aGzAa+izuPecHwtCnQPW/kkp8LiOFh5P75rqd0WJh5daK6e9cFDOODk/QNwvVwsP20SLqsKUrIm
 7TYaW7mD2EK/6l/iPTQmDHQFyyeSU+h+HcbaCtaN72nuseuXa/tS4VLvAU3mfRwn7vLKorJOWIs
 gQbv91J4mz8VGKnlBFg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210033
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

Eliza EVK comes with two HDMI outputs: native eARC and via Lontium
DSI2HDMI converter.  Add the first one, with the 5V power supply.

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/eliza-evk.dtsi | 103 ++++++++++++++++++++++++++++++++
 1 file changed, 103 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/eliza-evk.dtsi b/arch/arm64/boot/dts/qcom/eliza-evk.dtsi
index 02e58a4bc91d..5807402147be 100644
--- a/arch/arm64/boot/dts/qcom/eliza-evk.dtsi
+++ b/arch/arm64/boot/dts/qcom/eliza-evk.dtsi
@@ -27,6 +27,29 @@ key-volume-up {
 		};
 	};
 
+	hdmi_5p0_reg: regulator-hdmi-5v0 {
+		compatible = "regulator-fixed";
+		regulator-name = "hdmi_5p0";
+
+		regulator-min-microvolt = <5000000>;
+		regulator-max-microvolt = <5000000>;
+		gpio = <&tlmm 184 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		pinctrl-0 = <&hdmi_5p0_state>;
+		pinctrl-names = "default";
+	};
+
+	hdmi-0-connector {
+		compatible = "hdmi-connector";
+		type = "a";
+
+		port {
+			hdmi_0_connector_in: endpoint {
+				remote-endpoint = <&mdss_hdmi_out>;
+			};
+		};
+	};
+
 	pmic-glink {
 		compatible = "qcom,eliza-pmic-glink",
 			     "qcom,sm8550-pmic-glink",
@@ -249,6 +272,34 @@ &pon_resin {
 	status = "okay";
 };
 
+&mdss {
+	status = "okay";
+};
+
+&mdss_hdmi {
+	pinctrl-0 = <&hdmi_ddc_default>,
+		    <&hdmi_cec_active>,
+		    <&hdmi_hpd_active>;
+	pinctrl-1 = <&hdmi_ddc_default>,
+		    <&hdmi_cec_sleep>,
+		    <&hdmi_hpd_sleep>;
+	pinctrl-names = "default", "sleep";
+
+	core-vcc-supply = <&vreg_l2b>;
+	core-vdda-supply = <&vreg_l4b>;
+	vddio-supply = <&hdmi_5p0_reg>;
+
+	status = "okay";
+};
+
+&mdss_hdmi_out {
+	remote-endpoint = <&hdmi_0_connector_in>;
+};
+
+&mdss_hdmi_phy {
+	status = "okay";
+};
+
 &pm7550ba_eusb2_repeater {
 	vdd18-supply = <&vreg_l7b>;
 	vdd3-supply = <&vreg_l17b>;
@@ -323,6 +374,50 @@ right_spkr: speaker@0,1 {
 };
 
 &tlmm {
+	hdmi_ddc_default: hdmi-ddc-state {
+		hdmi-ddc-scl-pins {
+			pins = "gpio6";
+			function = "hdmi_ddc_scl";
+			drive-strength = <2>;
+			bias-pull-up;
+		};
+
+		hdmi-ddc-sda-pins {
+			pins = "gpio7";
+			function = "hdmi_ddc_sda";
+			drive-strength = <2>;
+			bias-pull-up;
+		};
+	};
+
+	hdmi_cec_active: hdmi-cec-active-state {
+		pins = "gpio46";
+		function = "hdmi_tx_cec";
+		drive-strength = <16>;
+		bias-pull-up;
+	};
+
+	hdmi_cec_sleep: hdmi-cec-sleep-state {
+		pins = "gpio46";
+		function = "hdmi_tx_cec";
+		drive-strength = <2>;
+		bias-pull-up;
+	};
+
+	hdmi_hpd_active: hdmi-hpd-active-state {
+		pins = "gpio47";
+		function = "hdmi_hot_plug";
+		drive-strength = <16>;
+		bias-pull-down;
+	};
+
+	hdmi_hpd_sleep: hdmi-hpd-sleep-state {
+		pins = "gpio47";
+		function = "hdmi_hot_plug";
+		drive-strength = <2>;
+		bias-pull-down;
+	};
+
 	sd_cd: sd-cd-state {
 		pins = "gpio58";
 		function = "gpio";
@@ -342,6 +437,14 @@ spkr_2_sd_n_active: spkr-2-sd-n-active-state {
 		drive-strength = <16>;
 		bias-disable;
 	};
+
+	hdmi_5p0_state: hdmi-5p0-state {
+		pins = "gpio184";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
+		output-low;
+	};
 };
 
 &pcie1 {

-- 
2.53.0

