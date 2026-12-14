Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CD9B606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 07:18:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gypKznVJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f1w5nXSP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C518110EBD5;
	Mon, 14 Dec 2026 07:18:44 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B3DA910EBD5
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 07:18:33 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BE3f2Bn3799034
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 07:18:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 ppuFRcNCCZ9oaN3WmhMbNO1TgzkF3w6V6upZaKydOnk=; b=gypKznVJi3P0f8u9
 GR4o9NmIG03G2rfXv9bYtQnzEy6tyP6OdsTyTNcUjDOVsTjpHcQFU25xzbh+qBwZ
 aSs6Fu+LeQ8U5cMGk9NOgQ9gvQnlQxE8Lx6fKAreF5cn1w89ob8TMoNxnkrWmifv
 Wj72MSuVpmwl7IbeiapNFkq8vtTlCtlfHAgeULpoAeFOcW1UWUkNlOdTuETZ4z6O
 6tx1oyvo1Bi46eYiwOUr5Jxn+VbMui3uv+CErlP3K039CHGJyb0EIMsGAYhgesN6
 YxTn6mxmnjNKU2XuilFA7kVnqqW/39h06RXRzabx82efNtTHNjnkuBaAUGQyPiO3
 Io5Rkg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vsh1b8-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 07:18:32 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-33c35f5ca6cso5177166eec.1
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 23:18:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797232712; x=1797837512;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ppuFRcNCCZ9oaN3WmhMbNO1TgzkF3w6V6upZaKydOnk=;
 b=f1w5nXSPmcTfA2SOzc7O/E6OG1EjwrDojRcQSgDkzYDvspZuVrx5j39bCS0RfxW2im
 0J36ay9MEzPHsfYZuEkEFfYQ7H7Vbj5iSO9xn0SRi8KhTetp7001Y9ky/ECSEcWsmJbA
 rACO0L0IxjsXxpQY3qSc1sddy3eik0MeyNZs2T5AsYy7+f7WpkSvssq1F9CvNM4sg7na
 TKGKgmzIqyYIeIVdOzN74+yhzS/utvpIoGPgfqQi10uA+A9R7DwzW7pWjy8tb0WVnL6+
 wTNE9VxNhBJ2KPkwSL/gcvPAAT8tFZCjWHQ0gpkR1ePd5YuxEsXN6Irjmai1EnPNN8xt
 L9Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797232712; x=1797837512;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ppuFRcNCCZ9oaN3WmhMbNO1TgzkF3w6V6upZaKydOnk=;
 b=mTmq8ev5hLXfd+eayGP6QEEbBm2SAlHeSl/Wjoa80ZSMGnX555l8b9kgTHn5Lgdr4G
 lV4pzLgAtrMtPspvcsQb2PEoikczW+3b3kSqgO0Mn6WlkQ01rfm8M7PwtUNckfKCFpuX
 ek80MYOp9NDxyJi3Zr5JcLKFl5It/AKR3yLnfNkqeHG/kepxbAiXNP7pyYH4yjWxbl3+
 PZ8jNJA+kid0pb2JzmGm+D581hT4+doTvmTdaBC8yrliI1GxnFmtjK2W8O9ocBp9/BWG
 lWXs330SajMhZ2j+bAXDg575jyVqYQaHs71rNxwTR/Hds1mWy8TVdH8/2+FCurrXYb5z
 b5UA==
X-Gm-Message-State: APuU4Z9SDSeApH29zCMPygMVqit/meMLLAZq3yj5WBsY9d7CAEdiw0iG
 XlSjOEUZeNAnwGkHrDgLvgKSvkiyKO17MNYJ96Sl/WMp08Ylm6lh6dF26pv/JkuJK3ElQU0265c
 97PmYu5tdBr2VTY1dB4eGGj5cTZzCFxrMc+0RMQMXd40IAQg2H2pU98D6jQMhlpnbJ9StLKA=
X-Gm-Gg: AZFdTZcK2oPfpvf5wEGlNrf6jXDjq8B6EyI1RegxsNucMsQR6ASq1U3NWYJ3W8Rmveu
 eSUpiNEzdi8QPAkfOZyI7lerEf923jigI39q5GK5OGjviBRy1Kw2fXL/HZ1bfMFBqBb9bh1wRU0
 vFEH7SEU4GsDuAtQ2ayyVR3CjNV+bCj8Im0GJ/zTvl10LOJjHKsyPZ5dhcElXJqJrryf07I4ME4
 x1P+5Nd/VrEmqsqSNVZn4uQbxCETlUJkoux0MB2Oj6FwmHZ02tDwdn0Yw0vvYg3wLUz4MWZXFcL
 uz8bE0vrVW24oD6AHfSc8Kd4aFKZCUFo4e8AiYBZevap6tWX0sn425D3owWQRb9/uE33OlyvAwX
 djHfhja58N5EBsQGRfYba+aAMpzhdKddruULcXXQFGSSnI21Mx4eL+mQLdmOTvO6u1l2m2r2zj4
 hUx7s37BHYOXlFBWIEMaCINwBD0hNn7KQmOOtE
X-Received: by 2002:a05:7300:1485:b0:374:ba43:ae2e with SMTP id
 5a478bee46e88-389f63c2acemr7218233eec.14.1797232711792; 
 Sun, 13 Dec 2026 23:18:31 -0800 (PST)
X-Received: by 2002:a05:7300:1485:b0:374:ba43:ae2e with SMTP id
 5a478bee46e88-389f63c2acemr7218200eec.14.1797232711217; 
 Sun, 13 Dec 2026 23:18:31 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com.
 [199.106.103.254]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f758ec66sm23461674eec.8.2026.12.13.23.18.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 23:18:30 -0800 (PST)
From: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
To: dianders@chromium.org, neil.armstrong@linaro.org, jesszhan0024@gmail.com, 
 maarten.lankhorst@linux.intel.com, mripard@kernel.org,
 tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch,
 andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 yuanjie.yang@oss.qualcomm.com, tingwei.zhang@oss.qualcomm.com
Subject: [PATCH 2/2] arm64: dts: qcom: hamoa-advantech-som-db5830: Enable eDP
Date: Mon, 14 Dec 2026 15:17:07 +0800
Message-ID: <20261214-hamoa_come_edp-v1-2-a1e60279ce19@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214-hamoa_come_edp-v1-0-a1e60279ce19@oss.qualcomm.com>
References: <20261214-hamoa_come_edp-v1-0-a1e60279ce19@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyOCBTYWx0ZWRfXwvxvO/CVgdju
 nkhXh4BHd1YLt6p7DCqmJff86PaO9/MVHdaKX0jTrz0PK5Ym/01rWXxeTvyDQKEooulHTJPMWx/
 +VdHzolx6vttSu8aYKKGpEW92Mm9w/k=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyOCBTYWx0ZWRfX1spYBZ8H3j1A
 n/6JUp9lLj5znw0hmQpyJvNtYyVsu+NYPoT0uw/CVeDmuafyQzXmol82aj1Hu/i1qLM/JhwW9XF
 t/Irir0LmcnOKJHY7PBLv1pDHa2IwHvSubrfBWdlBO3o/HXz2eTGYTjV0PXzzDn9srd3yuaS5x2
 Nyw3SMkC4j32mJE/VzwIsYEv1K4QsH/U1h8MfOfZ7G9wQMDx2qiyJ/rccqxJnYpX4czRLgx2n2V
 CwTGPmjtAJTbfpmJYjNA0WI0TzUuoquChiO3fy9SK5r1Cd0pbTdQ+jr1tR3klweDu0Tlu6PnmHW
 tDJAhfAbf9oEY3yyZRw2l/WGqKhJKbmnP9uN7uEL8TZDwonItojqKA2qSe8JbxTlRAJ7t//lySv
 F5st57uguT5elaoWQmfyg15mYKZMemgYbbeAvFPiQLNlfLPXUaoeYHp2xo6D7wR+SOlD9NoIJ8P
 tfHrcdrn5RyOglp4nzA==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b1f9848 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=8fCLvRzxrTBRzoNViqoA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: ehfmZGzla0xtI9aiK6AYEwwfdWnU6TsG
X-Proofpoint-GUID: ehfmZGzla0xtI9aiK6AYEwwfdWnU6TsG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140028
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Advantech SOM-6820 routes eDP0 (EDP0_TX0/TX1 only) to a Chrontel
CH7513 eDP-to-LVDS bridge, which feeds the LVDS port of the COMe
connector on the SOM-DB5830 carrier board. The bridge is not described
as a bridge node, since it is controlled over the AUX channel like an
eDP panel and is handled by the generic edp-panel driver.

Enable the eDP0 controller and PHY, describe the panel limited to two
lanes at up to HBR, and add the supply regulator and the PWM backlight
used for the LVDS panel.

Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 .../boot/dts/qcom/hamoa-advantech-som-db5830.dts   | 89 ++++++++++++++++++++++
 1 file changed, 89 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hamoa-advantech-som-db5830.dts b/arch/arm64/boot/dts/qcom/hamoa-advantech-som-db5830.dts
index e2c2a162c999..28c3dcafd89e 100644
--- a/arch/arm64/boot/dts/qcom/hamoa-advantech-som-db5830.dts
+++ b/arch/arm64/boot/dts/qcom/hamoa-advantech-som-db5830.dts
@@ -20,6 +20,15 @@ aliases {
 		serial0 = &uart21;
 	};
 
+	backlight: backlight {
+		compatible = "pwm-backlight";
+		pwms = <&pmk8550_pwm 0 5000000>;
+		enable-gpios = <&pmc8380_3_gpios 4 GPIO_ACTIVE_HIGH>;
+
+		pinctrl-0 = <&edp_bl_en>, <&edp_bl_pwm>;
+		pinctrl-names = "default";
+	};
+
 	chosen {
 		stdout-path = "serial0:115200n8";
 	};
@@ -53,6 +62,20 @@ dp1_connector_in: endpoint {
 			};
 		};
 	};
+
+	vreg_lvds_panel: regulator-lvds-panel {
+		compatible = "regulator-fixed";
+
+		regulator-name = "VLVDS_PANEL_PWR";
+
+		gpio = <&tlmm 70 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+
+		pinctrl-0 = <&edp_reg_en>;
+		pinctrl-names = "default";
+
+		regulator-boot-on;
+	};
 };
 
 &mdss {
@@ -75,6 +98,44 @@ &mdss_dp1_out {
 	link-frequencies = /bits/ 64 <1620000000 2700000000 5400000000 8100000000>;
 };
 
+&mdss_dp3 {
+	/delete-property/ #sound-dai-cells;
+
+	pinctrl-0 = <&edp0_hpd_default>;
+	pinctrl-names = "default";
+
+	status = "okay";
+
+	aux-bus {
+		panel {
+			compatible = "edp-panel";
+
+			backlight = <&backlight>;
+			power-supply = <&vreg_lvds_panel>;
+
+			port {
+				edp_panel_in: endpoint {
+					remote-endpoint = <&mdss_dp3_out>;
+				};
+			};
+		};
+	};
+};
+
+&mdss_dp3_out {
+	data-lanes = <0 1>;
+	link-frequencies = /bits/ 64 <1620000000 2700000000>;
+
+	remote-endpoint = <&edp_panel_in>;
+};
+
+&mdss_dp3_phy {
+	vdda-phy-supply = <&vreg_l3j_0p8>;
+	vdda-pll-supply = <&vreg_l2j_1p2>;
+
+	status = "okay";
+};
+
 &pcie3_port0 {
 	reset-gpios = <&tlmm 143 GPIO_ACTIVE_LOW>;
 	wake-gpios = <&tlmm 145 GPIO_ACTIVE_LOW>;
@@ -95,6 +156,27 @@ &pcie6a_port0 {
 	wake-gpios = <&tlmm 154 GPIO_ACTIVE_LOW>;
 };
 
+&pmc8380_3_gpios {
+	edp_bl_en: edp-bl-en-state {
+		pins = "gpio4";
+		function = "normal";
+		power-source = <1>;
+		input-disable;
+		output-enable;
+	};
+};
+
+&pmk8550_gpios {
+	edp_bl_pwm: edp-bl-pwm-state {
+		pins = "gpio5";
+		function = "func3";
+	};
+};
+
+&pmk8550_pwm {
+	status = "okay";
+};
+
 &thermal_zones {
 	gpuss-0-thermal {
 		trips {
@@ -162,6 +244,13 @@ trip-point0 {
 };
 
 &tlmm {
+	edp_reg_en: edp-reg-en-state {
+		pins = "gpio70";
+		function = "gpio";
+		drive-strength = <16>;
+		bias-disable;
+	};
+
 	usb0_dp_hpd_default: usb0-dp-hpd-default-state {
 		pins = "gpio122";
 		function = "usb0_dp";

-- 
2.43.0
