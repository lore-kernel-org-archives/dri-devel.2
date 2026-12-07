Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F35A606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 05:01:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lR6iHcKg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YKXrBMRs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5D7E410EFC2;
	Mon,  7 Dec 2026 05:00:50 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C0BCF10EA12
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 05:00:38 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B746Uro671576
 for <dri-devel@lists.freedesktop.org>; Mon, 7 Dec 2026 05:00:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 mJY6ink+p1pSxqTSRAx1Qi2wJUFYniouoe3tU3BVz2c=; b=lR6iHcKgun9U/pQm
 NX0/a2eDppQ3bT+t0VFXrud6dQy5rqvSyO+1BDO8DSzJgHaUPRXEkw+zi+qsv5Ag
 OT1dzjMrj4cUosLyrumsvQSyhaKPLprDskvQtEfQ3R0aAv5K5c5UHYQ/PavZngeC
 lG4Mca6EBYuo215FAA1FKsZgUaMdtrfxkWkpwcbuAc55MNpTGx05VpZLhQI3b0PO
 7glVN77FNd4NkRWKv8nJf9JQyrUEB1JnFK970cyQTr5sz2JvyDLTMBTVKG+SsUvx
 F8Z/4i37c0xF4/G+wjifvMs78OcubLsSuBhlxtKJAILahfaH+rxDshqmeW4Hfpfw
 G0I9vQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbshnjdc-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 05:00:37 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3b5a5c05993so2539054a91.3
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 21:00:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796619636; x=1797224436;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mJY6ink+p1pSxqTSRAx1Qi2wJUFYniouoe3tU3BVz2c=;
 b=YKXrBMRsKnfc17Tl+fM08R5aeC7B+x8kJdF/HhJpWI4hfTX++Qa/FjqYznn03EMpI5
 kUFcOA0wipvNHyYWpdZa7CuocawrdmmkLaGUFqaPbX1KD/k4Fr+XuB89/ev4sXzb2Mq7
 YizjrJm3luwaK1do3OAnD7Vt+A94v3oCCxu/ixCC99GTP52Qsi6/4iYHLCsdG6Mh10OS
 6ma1IrPUou2EZtY78bvi2BlbGhODmkxqKVV+Lb4F/6rdnRqy7ZZPW226gc17EZWyhOI9
 HtrmTmu2y9OKfFHSU9XwYrHGaTGvi7C6xawDQREzvkxukL/tGZwtvfRJ9HHdQRLsuQtE
 z+iA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796619636; x=1797224436;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=mJY6ink+p1pSxqTSRAx1Qi2wJUFYniouoe3tU3BVz2c=;
 b=FnCwexTd52JayGx7JN/8wvftlwi3XPajOZGBnFWgk/A0o5wqeF+6gpy15YXMmTFyNT
 GQtIVuSbz8AB5vGZXNEIFehZ/fbKUHI9RbabW7Jm+MkKgcPFW4Q/jnXPkLHE++7BHbDW
 P1ECD7dkOV8lV9U8U1SJFwW/15ybJ07iUVlbZYi1VI2uQ+1ao7euAT3OuF8wpLFafEyL
 az2KZ1lpt1PVVJLnQFbsU0VekTs2d0CgtKr9X+HAeDM26g8PwO8sKlIZGFRPqN3pvqZe
 Cgri2dtTWh9O24bY1fSKJN1EznIMKTzJBkRCYHwJNl6AOnA0YG0rKX3s2CRbdiJpkN1s
 byYA==
X-Forwarded-Encrypted: i=1;
 AL+hErHAlTCfzcUirk4QSFn1xvEA+phCxFoVoJRb96Ghmvun01nZiPKXSKPF3z0C8Sv01zwJQtuhiu4h438=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEDhz4QtfUFlRHNa7F/t5/iBU1N59kFSFbtMYevfoOGlIZczVlT
 7CX50QRlnOTH885AqBkse3M8u9MZ7GmXvgjqcMZkThYkJ0UCCUgOc/fPeXyJInretSzvElk8VxH
 /drVNt1a7b/1SMyuRinX039i97E+Pfb8+TNiP6cowVXecWJkbGsEj9nAXoZT47PwW/VlwewY=
X-Gm-Gg: AZFdTZedk4H/LyhoWCXha19eFfGB5o6GEc2XgF9wQ2jS/xUFdouWhaAYZ/YCji9R8VO
 p0c0FFjSNDoNBzxLM4oDWQOYIciHQmlv3Xqhetr+6W4NHdcROjQmiydJRteY1coCNXDuy3qQzys
 qyHDIkVaV4QQ1w2EmaFVOB5tg3/DmvZzpnGiUQJ5DXquTY8YJRxXTXemnZHGBfdxEBFid2zUjf4
 7Vq0wO6Uy7DwiJvAp8MNPhUF7ZKinrQMgph4SF+Q0S62BrFIGqVO1w56g2NPuB6efP+kugW+ukC
 cieL6CC9NUj3EzZKqNWKKIP/GHl+GdMceygEpq76hAHMyi4BwzZuDkamxEyY8GP0vn4e9UnloC4
 GGCgWX7zYnh6m3hj0Q8f3uT+US46B1qNGkKDw2ldnvLqSFE3mBWNjsipRZ+8cIzNGylkzReQUjy
 bXhR1nxv7AgmLLYhn7hWv/G3sCFqvv
X-Received: by 2002:a17:90b:4404:b0:3b4:192c:a4d8 with SMTP id
 98e67ed59e1d1-3b5e0680dfamr8753344a91.32.1796619636384; 
 Sun, 06 Dec 2026 21:00:36 -0800 (PST)
X-Received: by 2002:a17:90b:4404:b0:3b4:192c:a4d8 with SMTP id
 98e67ed59e1d1-3b5e0680dfamr8753281a91.32.1796619635696; 
 Sun, 06 Dec 2026 21:00:35 -0800 (PST)
Received: from localhost (mx-ll-171.5.52-41.dynamic.3bb.co.th. [171.5.52.41])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8de128c254asm5099509b3a.23.2026.12.06.21.00.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 21:00:34 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 06:00:25 +0100
Subject: [PATCH v2 8/8] arm64: dts: qcom: eliza-evk: Add native HDMI
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-drm-msm-hdmi-eliza-v2-8-844fad3d958d@oss.qualcomm.com>
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
In-Reply-To: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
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
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrFj1vrnTTtfgUMV6zz2BaXUHQcFIyctVF5cUDK
 H/6g9MRQDmJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaxY9bwAKCRDBN2bmhouD
 167gEACJc5JMmWGOlf9619aPlIaBZWGF9RMFvZMLP9A3w/zFod4PHbPBXrvls0bEadpGNrTAeMW
 /ogVv0S/Ch0du36wFl9TY/nZGxVoLo/J2r2ciOhINgWbt8p4y3I1XrNi5a8+vtywYrTxIzYTQhQ
 9FDT7x+hcpmbzozH8f97BYJ0dSorcgTD4SXOehbTwdo4vzWoZ/836z7cCIv5DIhY4F9CdBcO3RC
 3udZOE/6j2Uim3auSXre1co9ED74MDJlA4+VU27J6P0K1mgzjyLadYM43H//tr8CScaG7dEhu57
 ae8SNAbIRo4YMDeG50cBTihUwEa2cjRz6n9+t4TXMhISrOIX+LHOlepyUYLNaLapiSN1Bno0Alr
 g5zfUAmIUPYmnY0w/3x53OQ2nnGWTXmHdvxsiHZoZud0ae/KNUN5dPl42j9k9dxGv1svrzrHExa
 AYsd6+Ij2FerYr6xDDSH/cwYKrEnAorNrBpWrbMEHXTHe/OgqiRcaiBqxAPE4VtQU1OcB4c8Jo7
 lL1UIqwYw57Z7GiJOm6TsixoD538MV0cWwtejyJyr81wAoekcJ8tl/so50L0AOGqd19UqmBf4Ep
 3Th5Ol8BrtHn42vqTTCyCoOUPdxIV5JCBDvSvO/jWt2urlebhFuSbViQ3NZiYFJFYp4W68vYi+9
 vBEkMjF3ev1kNew==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfX5tUkPGC6gtZJ
 2bOhVyPJzITyMNrwxUdqZWkVMpaMCTMg/iw7e7soLrETJgQeX7Z+ETMZfpG2+S/itjxUalkjWJn
 pEZAHYtQ/A6LIiG8wfB3lN5cpkhndRE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfX1z7O46kaMAgK
 8oQbe+Y4t3ThmxA6u7fNUB6uYAR9obk5JFOxwSHCU9YNOLkGRtTOiyEgl6qLteuPuXAmaI4mCpo
 rmvJdGbtERO3pgjhATUe1yY1P8pvjLprGKs8BNCnNWdBvXcmnCBdcbKxj4A4UeQN3EZJS2MmTCn
 lg5SOMcnw7Zlhcd+amnpTKu1L4hE4p6RZbPslYnfFKt2udyjYYu2DqX3EpEp5Us5KYRB0SDHGEQ
 53PXoDWqm99XamDl0xn3AL2fyGJIVnRdnmzqJwxppbQSpIhVOkaePkbZkNA3P7E4vKgp5Y2PVX2
 nKFYz3t7V58kkMZuETvEVHfYmlEx1PWH0Es93U/uSoHbwLVJfzy2U7S9yz2/pYO4HeNzHE4+npX
 wQugGE1j3jGZP0vhmJGETnVy1xkRdy/HH2tCwY7EEb/jF0TIg+n30Pa6wv6MkvggYVcGp4htFTb
 DfAwW7lwJSHpHd/AjXg==
X-Authority-Analysis: v=2.4 cv=ONiyTiaB c=1 sm=1 tr=0 ts=6b163d75 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=xlTNmU7augWXnt7T9n0q3A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=zC-t_P1c5xh5SWU2YfsA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: OngybSsw-0R9yxFXmSszxw8oT-5NnKXP
X-Proofpoint-GUID: OngybSsw-0R9yxFXmSszxw8oT-5NnKXP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 impostorscore=0 adultscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070011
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

