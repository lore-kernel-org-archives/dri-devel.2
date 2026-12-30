Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 619B0606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:17:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LJEjqVGs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SACVBEG2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 915DE10E3EF;
	Wed, 30 Dec 2026 06:17:38 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1D29610E3EF
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:17:27 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BU4rfUm737171
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:17:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 kOvdMhQdjW6iLr8XO+vPlkK8uAeMqm1mZa4RwTfQCY0=; b=LJEjqVGs9GctZwDZ
 VNrUef7g2oqW2WFEEofaF2Qp1FCwoJxb5hREqGSzoO7iV03QfZxSHbhiopAbXADT
 AZF1oKnh5pDEea/r1/QRvRsM7W+2x9nbfwc3oiTSouqB0fygqMvWiL0s2mzpcaGK
 1+5lsJ1Bm6fihGss2STD4WGW7EH9LnTpSCzXq6n6fso11/dEzQWd8JZoMFEXnNc2
 bvrGVVv1XEUUNYa2hnHrZBb3zGBT51J38EOWTGGtqkHAhPJTiTQralcrt7HD8OLI
 jK9k2Ec7SG4XfPyQBA6UKYNK7nCsk0pESFzJJmkuzPxricDpMFSrvF7vutqAUQ44
 hUgzsQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvuayr84r-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:17:26 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3bc1569e8fbso4328174a91.2
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 22:17:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798611446; x=1799216246;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kOvdMhQdjW6iLr8XO+vPlkK8uAeMqm1mZa4RwTfQCY0=;
 b=SACVBEG2WocAdFuJ4vWMwADnoBsmxkXFe+rWi0/Cx1t1qT7dvk7DbLuOB+1vwSRWjW
 Z2KkEC6YAT5nB1zO24V9Ow1SlrJvo6Ei7L4cHoMccWoUjkNNUIFf9ytv2pmupUwMVbct
 xsKIcbvT0VrKcwMq97naA9ClH31DCCcKC8QidtqOZEcwX41fq6WERyitgKQOaNw3LiME
 ZPYWbt2lnK3u4L00Nj06e5PFjk64IXU9Em6TKHJGDrKwoTjo4ngna/eVAws3IzySHqcT
 4xPPm4/wp266AeV7k6GEAvG8WHC0ofcXsbL4hK9LwPldorHs6/airpI5umyhXXUD1yQ/
 7+dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798611446; x=1799216246;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=kOvdMhQdjW6iLr8XO+vPlkK8uAeMqm1mZa4RwTfQCY0=;
 b=Pwdq10/s3laiu+si+1jFoFgbwkowqAwwsWfRX9FGhvSKVynpqO+3RpdUJ+r5ywzWHN
 JLW+QwOAYHu1+bWSAuVsxL8nAmrfX6pR5yRMz433BXoX9wtwTUT9nH2WpJRbKcPzzzLS
 xpLyNYl2SUBUVrfjZy+EUwZo6ycz8N3Fmfabake/S8K0Y7sJ2o04xgdUWn0WLWv4xMg+
 UQQ4wCLPMNc3jTEUsy+S6zYYuMhIdw85wUzijkVYqSFAMfzUr1vS5SSPNRi6NxIKUyDg
 4v25Sed9XMWOoImGo7w5WUDJciGx0NhYHWyPNzYd3CIZHD+hSQ48+nX1oSBVYZ7YqfaC
 Hz+Q==
X-Forwarded-Encrypted: i=1;
 AL+hErHfk7WA/Yfjz2DHfFvPOWypBqFrrQrnyaBBl/44hK8ozpMVgXh1OJQsBYh0kQB1c6NXxcuOxFsxUI0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHOIdrlesQh9jf8hPOM3VnX2tXEGQibFo5O6TN8bRo0Kq0dWa9D
 tDvxYLEY11kWhdQ8W8P9S9tNoeAmlf5dEXDA145c9VsttgdLm5r4Nydw2GP2imWRLLY6jddEi/X
 8JQXI4A8gXViqnJ0FbbtGvyIURP2YQWFUonfshj1eA+XeZVE7kH66dWZtZKeZFeWB/UOnYdc=
X-Gm-Gg: AZFdTZfcclJdhvq3skKBTJn1qT/CYAMQTIDpOnnGa9OTUqY58guB1m/sb3NwTc9BKWe
 pKVstXZrwdB8PMOqBML8bAVQ/DNFVCMMhAswM0o6EgZe71VkgJ0L0ssbJrUVGZg3T8jJjCPOYCn
 8LhqwPm09Oewin/Su/Rp3vNwgHQtlvioogbaRc/jzzZp+KAJGdXOpWWWcGEpTQngGu6JRPzVu4t
 387sM30D/2p48d+bZmI7g6qw5g7BgHHPudMkdWYjoMF9YyaMmFCDHpoBgO2kDujPq+WjWZvdFnv
 IMmX9xGUxc9HmUvVdM9VjCM9lDvpyGOCRGrmihw1kWiQsIbK4SSnWvirbAlpxc2OH+WQsIRReFb
 T932Veb9Hao4BzRA9kzKMBzCrXrKH3SnoRUfvDdhsw6UndcrEnw+GpSsYutcji1qeD4CdSWinhI
 O9/n+jaivUA50iDK0Sn7k=
X-Received: by 2002:a17:90b:3811:b0:3bb:72b1:2444 with SMTP id
 98e67ed59e1d1-3bbbbbce227mr17324746a91.62.1798611445488; 
 Tue, 29 Dec 2026 22:17:25 -0800 (PST)
X-Received: by 2002:a17:90b:3811:b0:3bb:72b1:2444 with SMTP id
 98e67ed59e1d1-3bbbbbce227mr17324699a91.62.1798611444913; 
 Tue, 29 Dec 2026 22:17:24 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.17.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 22:17:24 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:59 +0530
Subject: [PATCH v5 25/25] arm64: dts: qcom: hawi: Add DCP support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-jshekhar-dcp-v4-v5-25-a036104d5bbf@oss.qualcomm.com>
References: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
In-Reply-To: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
To: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Jean-Philippe Brucker <jpb@kernel.org>,
 Sumit Semwal <sumits@kernel.org>,
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>,
 Saravana Kannan <saravanak@kernel.org>,
 Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>,
 virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
 iommu@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=5296;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=bxX2LyCkrju7hO2kEXAi/KJWjdup1kEpeBq4i4b9yNU=;
 b=98IwEEnNAS8LTxoA6ykmJ2Y5A+eNP1vgN1gIwVNtShN4DtnCQR4DjgYtf8aNf20XDjgCuQPbq
 piHATAz2PmIA/fsB4RoNcQCb1aZBhIM55bKc17ha8IarOZAWnvy53MO
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfXyYLkZWtJxHva
 2R2VM0jmf8A0D1a403jIRFTAI0Kt+KnauZTSuoumWS0U3R5ELI8T7SqHUECMgNY7NOut1WnjpMW
 jYjzgsJhwNRt2pu8YAjF1n7Ry0bmnE8=
X-Authority-Analysis: v=2.4 cv=cMx1IVeN c=1 sm=1 tr=0 ts=6b34a1f6 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=cp69EZODLtjo7xmYzNYA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: Z8pLCmWT4RUH6b8GdZVfLYOWc2R1_jqp
X-Proofpoint-ORIG-GUID: Z8pLCmWT4RUH6b8GdZVfLYOWc2R1_jqp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX/fIYxsKWxlX8
 D/8/4qOnOIKdznvS7gzsH+TrqzlSkJwGRTBIaqIuo28TqypnY6tI+DMp++rwEr6v1/dOX3Ls8np
 qGPKPQYiT7h1qiAFmc2z7p6e0NkvtvEhzC8f+1Qk6st2kKTX7Hwww0+SoC7q1FmHK6OKMGMVe4b
 OIb21zOEMkVs7EKqst3kleQOjJNUoL+5CvDecUbrESAxCXgKyOEAAgxbieVjn2DqUYh0aYJhDRr
 F8dWaRtayJABKOpOTPBFpzpamRSFNNn1w8K8xA/UH0tyuVJmlfVja2aRqPL3bUd2enjvqZv4LVl
 iDAWI4F3RcDU0NsV6XuM+Z9NOvCsqOfHoevqX8SHmqhjhq/owqx7fbgFKNKJJxU0YCwt1PaLvDL
 /TzJkEfFTOCsDiKR1VpFOCboMuN/CCH8cLSBY3i/2LTLgiVnUjHc/wO66hdwuGEgc660LpoEsXe
 /vosOOUZSwDENxxOUTw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300024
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hawi display hardware is owned by DCP firmware, so the platform device tree
must describe the Qualcomm transport wrapper, firmware display subsystem,
power-notify channel, IOMMU contexts, and display graph used by the MSM DRM
driver.

Describe the Qualcomm DCP transport and its VirtIO-MMIO child,
the IPCC power-notify channel, IOMMU assignments, firmware-visible IOVA
range, and DSI display endpoints on Hawi. Enable the DCP display device on
the Hawi MTP platform.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hawi-mtp.dts | 108 ++++++++++++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/hawi.dtsi    |  52 ++++++++++++++++
 2 files changed, 160 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hawi-mtp.dts b/arch/arm64/boot/dts/qcom/hawi-mtp.dts
index c38e5fab7a2c..50484d006db6 100644
--- a/arch/arm64/boot/dts/qcom/hawi-mtp.dts
+++ b/arch/arm64/boot/dts/qcom/hawi-mtp.dts
@@ -34,6 +34,18 @@ chosen {
 		stdout-path = "serial0:115200n8";
 	};
 
+	display_panel_vdd: regulator-display-panel-vdd {
+		compatible = "regulator-fixed";
+		regulator-name = "display-panel-vdd";
+		regulator-min-microvolt = <1100000>;
+		regulator-max-microvolt = <1100000>;
+		gpio = <&pmd8028_e1_gpios 2 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		regulator-boot-on;
+		pinctrl-0 = <&sde_disp0_vdd_active>;
+		pinctrl-names = "default";
+	};
+
 	clocks {
 		bi_tcxo_ao_div2: bi-tcxo-ao-div2-clk {
 			compatible = "fixed-factor-clock";
@@ -995,3 +1007,99 @@ &usb_dp_qmpphy {
 &usb_dp_qmpphy_out {
 	remote-endpoint = <&pmic_glink_ss_in>;
 };
+
+&dcp_dsi0 {
+	panel@0 {
+		compatible = "novatek,nt37801";
+		reg = <0>;
+
+		pinctrl-0 = <&sde_te_active &sde_esync0_suspend
+			     &sde_mdp_vsync_p_1p2_active &sde_mdp_vsync_p_1p8_active
+			     &sde_disp0_rst_1p2_active &sde_disp0_rst_1p8_active>;
+		pinctrl-1 = <&sde_te_active &sde_esync0_suspend
+			     &sde_mdp_vsync_p_1p2_active &sde_mdp_vsync_p_1p8_active
+			     &sde_disp0_rst_1p2_active &sde_disp0_rst_1p8_active>;
+		pinctrl-names = "default", "sleep";
+
+		vddio-supply = <&vreg_l12b_1p8>;
+		vci-supply = <&vreg_l13b_3p0>;
+		vdd-supply = <&display_panel_vdd>;
+
+		reset-gpios = <&tlmm 210 GPIO_ACTIVE_LOW>;
+
+		port {
+			panel_dcp_in: endpoint {
+				remote-endpoint = <&dcp_intf1_out>;
+			};
+		};
+	};
+};
+
+&dcp_intf1_out {
+	remote-endpoint = <&panel_dcp_in>;
+};
+
+&pmd8028_e1_gpios {
+	sde_disp0_vdd_active: sde_disp0_vdd_active {
+		pins = "gpio2";
+		function = "normal";
+		input-disable;
+		output-enable;
+		bias-disable;
+		power-source = <2>;
+		qcom,drive-strength = <2>;
+	};
+};
+
+&pmh0110_d_e0_gpios {
+	sde_mdp_vsync_p_1p2_active: sde-mdp-vsync-p-1p2-active-state {
+		pins = "gpio9";
+		function = "paired";
+		input-disable;
+		output-enable;
+		power-source = <2>; /* 1.2v */
+	};
+
+	sde_mdp_vsync_p_1p8_active: sde-mdp-vsync-p-1p8-active-state {
+		pins = "gpio10";
+		function = "paired";
+		input-enable;
+		output-disable;
+		power-source = <1>; /* 1.8v */
+	};
+};
+
+&pmh0110_f_e0_gpios {
+	sde_disp0_rst_1p2_active: sde-disp0-rst-1p2-active-state {
+		pins = "gpio9";
+		function = "paired";
+		input-enable;
+		output-disable;
+		power-source = <2>; /* 1.2v */
+	};
+
+	sde_disp0_rst_1p8_active: sde-disp0-rst-1p8-active-state {
+		pins = "gpio10";
+		function = "paired";
+		input-disable;
+		output-enable;
+		power-source = <1>; /* 1.8v */
+	};
+};
+
+&tlmm {
+	sde_te_active: sde-te-active-state {
+		pins = "gpio86";
+		function = "mdp_vsync";
+		drive-strength = <2>;
+		bias-pull-down;
+	};
+
+	sde_esync0_suspend: sde-esync0-suspend-state {
+		pins = "gpio88";
+		function = "mdp_esync0";
+		drive-strength = <2>;
+		bias-pull-down;
+	};
+
+};
diff --git a/arch/arm64/boot/dts/qcom/hawi.dtsi b/arch/arm64/boot/dts/qcom/hawi.dtsi
index 77d704fa6cf7..523355c60546 100644
--- a/arch/arm64/boot/dts/qcom/hawi.dtsi
+++ b/arch/arm64/boot/dts/qcom/hawi.dtsi
@@ -6854,4 +6854,56 @@ timer {
 			     <GIC_PPI 11 IRQ_TYPE_LEVEL_LOW>,
 			     <GIC_PPI 10 IRQ_TYPE_LEVEL_LOW>;
 	};
+
+	dcp-power {
+		compatible = "qcom,dcp-power";
+		#address-cells = <2>;
+		#size-cells = <2>;
+		ranges;
+
+		mboxes = <&ipcc 13 5>;
+		interrupt-parent = <&ipcc>;
+		interrupts = <13 5 IRQ_TYPE_EDGE_RISING>;
+
+		dcp_virtio: virtio@9be8000 {
+			compatible = "virtio,mmio";
+			reg = <0x0 0x09be8000 0x0 0x1000>;
+			interrupt-parent = <&intc>;
+			interrupts = <GIC_ESPI 956 IRQ_TYPE_LEVEL_HIGH>;
+			iommus = <&apps_smmu 0x15a3 0x0>;
+			iommu-ranges = <0x0 0x84000000 0x0 0x04000000>;
+			dma-coherent;
+
+			display-subsystem {
+				compatible = "virtio,device34";
+				iommus = <&apps_smmu 0x400 0x2>;
+
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				ports {
+					#address-cells = <1>;
+					#size-cells = <0>;
+
+					port@1 {
+						reg = <1>;
+						dcp_intf1_out: endpoint {
+						};
+					};
+				};
+
+				interface@1 {
+					reg = <1>;
+					#address-cells = <1>;
+					#size-cells = <0>;
+
+					dcp_dsi0: dsi@0 {
+						reg = <0>;
+						#address-cells = <1>;
+						#size-cells = <0>;
+					};
+				};
+			};
+		};
+	};
 };

-- 
2.43.0

