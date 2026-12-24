Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC408606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 06:02:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ip2bp/gx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kk1hjF1N
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2976D10E127;
	Thu, 24 Dec 2026 06:02:07 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B527710E599
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 06:01:55 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BO5SOXp2278605
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 06:01:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 aDvMAGsSM6aLeCll/CpU4XyDf9FIQNhmUslwULGvgKI=; b=ip2bp/gxa2df+iNf
 06LSlad3TCQbaVRX0ykPCaAnKf05AEBeUctGQMu1Gpn3BycClMC9AthvJ7VaZv1j
 4qb5FpZZ8LNSkGs2opfiuHNhWTf8xo7uxzF1v3ezpxz2O/PVSID3FvfiXGO4k0fN
 0TtUS1FhbvKz7AMoUQH0rqzheRSpIuuuvqVHI6YtmGHqEd09N0ZYCiIXTg1CCyey
 bOXHvjrg8Qc/WmFKOd+Cl46dNBvm0mVm0YtLG7Y3IKPMQGiOUeHrzAP/OzlyVR2+
 IsjayXF0CcP3FFl+UqYsVFWpM1hdISmOY0iP6REm4ixKSw8TtnRgCengmXEVmxO/
 +bCs9g==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com
 [209.85.210.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrnw717d8-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 06:01:54 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id
 d2e1a72fcca58-8f246e6eeceso2023928b3a.1
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 22:01:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798092114; x=1798696914;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=aDvMAGsSM6aLeCll/CpU4XyDf9FIQNhmUslwULGvgKI=;
 b=kk1hjF1Ndn9vO01YE25wf1d7KTBu3FIyHtNZDZynbwygeMC7629c3ZtDMReRZW0qOl
 WwxonHG+tLo6OXNRywBa+xVkTI4yFvcTlJpaJLoxQwYFCMaI9ioMrBT1v6Q7XQXnXnhT
 r2sL08ynxzjVv5yITBy40dGuTV+OFXVg0goNlPm2e6sHlhZpXBI5Uyv2JXGq/QGvwu1Q
 /eLIbaOF38qwnMScGTmmX4eskC+jUZjQ4MN9nz7xc9dM11gEqum6TplUs4QQlwiZ+EhB
 7DvRmNqNVMNtvUzhFfjioorEew0WmgypXIfMkQM+rF/q0vaCnj4oJdEZzl9c3VQlzval
 N8iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798092114; x=1798696914;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=aDvMAGsSM6aLeCll/CpU4XyDf9FIQNhmUslwULGvgKI=;
 b=P8EZ0cfCRBzTytPj+qCJ0kvouphQHyn8y3f/ukPlgN6QMPTScTWjF/9Ile8dev9p0m
 tgYFjBsF1j/NIAZqfsSnbCTNkP9ptl/VRZallOBBQI1mhKhasxD9ksZtVPIHFfMGSu2p
 PU7FMXpoxgbMSeubbINdtizeVxAT0S0UW10ICZvDUfWi53l/5CZwJz8mlDzmxvc7EHNn
 Z9HnDmuKTFF8hlXADjfYYNwhuk52q+7p9tpRyn/DMUMBVEwQiUYueQHwfz4u9KQP30kg
 pXOt3F4uW5zorItljRYAoNADgSbjae3bcAKw4ZAjwU8+Zc8tGzQYJftp6bb2zYvucrFk
 U43Q==
X-Forwarded-Encrypted: i=1;
 AL+hErH4IYlPcy7Epqu7dQ1aEsq6cnUtWxmSBtpCpXUESukwQE08UTeNjRqsjsH5UKsbBUbcYU+sGmWPFRM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG/DN1cyjIVnHAqw9NR8oOWWGSTD2BpOCJbxu99iUE1LXsRVu+O
 hAhzEw016dRaXc0felvS/POqZGswse8K9MCrbvTiyBogg6UZfdF88GGxrCiHsVavtdLINf7U5CL
 52e9AWGbogNE9CKUyVOFkSly4GaRHVRVtMQkkdpmBd+fKMz1nSRK6t4Y5CkxlSeuBdopqSbM=
X-Gm-Gg: AZFdTZfY2kITFDiKU2vXWgLnRZQnu5cGfboVO7bOh58h0VZkTkjfkMElQvo6/RwmH0n
 V7GoE1ffoaMGVeLHYpItp6KfAzx2mNrgEuQyXE7E1wb3Lnua2km64F+Vd0G2LtiWYEW85laj1QK
 rRs/MyBGP52oHjif+LGOoTgoAbAB3RJFeZRV8JQfHhzDQ9lJogGros71g6yZ/iaffso+O4votkg
 Dvri/fmDMWZEfzhyti4VMX8HTl8fD2ESdck1j4x2vy2exUSnfypIQdMJnfMhMejYBBHXwAtKQxA
 egW8CBybImKk5n6dqu7BfjpaJbD0kjW/fRGdnTtgF8yZKBS6dz/3uvQpRivMGMRjxfhozChD78A
 aJ2UJie2qNwKnFuJugH16uK9i8guTiTkSn/m3TOhyG4PVhOwM66ddYooJMYv3SnXzKv/Bxeev4R
 lQHNT90S5iXYzFAVcIirc=
X-Received: by 2002:a05:6a00:1f0f:b0:8f2:380a:6bec with SMTP id
 d2e1a72fcca58-8f274d98567mr4123383b3a.10.1798092113533; 
 Wed, 23 Dec 2026 22:01:53 -0800 (PST)
X-Received: by 2002:a05:6a00:1f0f:b0:8f2:380a:6bec with SMTP id
 d2e1a72fcca58-8f274d98567mr4123344b3a.10.1798092113010; 
 Wed, 23 Dec 2026 22:01:53 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462525e9sm12490778b3a.21.2026.12.23.22.01.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 22:01:52 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 11:27:25 +0530
Subject: [PATCH v4 25/25] arm64: dts: qcom: hawi: Add DCP support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-jshekhar-dcp-v4-v4-25-cc623f1deaa0@oss.qualcomm.com>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091829; l=5383;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=kpPeEJipB8stotueqFlUJFAVJTNiwO2PhIB7ehuYNYo=;
 b=JPWFOfybB2WXqo3Jz0B7KjtXSGYP7fdttrPa9O+heRCOsrXcTdYMawY9aErCMYSHXzT3AFDlZ
 csoW47gyZ6HAtDtpwQynFrn5aRDTCHdrBv1hEla7Pzjcd9907wNPleM
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-GUID: EpJr4C1jXpPuanLXEMQJ_T3Wo1q09hF0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfXwPd0SAVLpLga
 yZi17h1cv2zfkA2NZ+7i8qsbDKtqYwVI2xEi9rr5Ayq4UaxUhbgID/jXZ6yA/13ig+h7U32hlO5
 lCXqup0W9lOGYUyeyJMniSSAwrNpSBEKg5tv7Z+kHVAxP00g1LMEP6ObGwdkMjmCsS30bp2E6Gr
 fUHx2BAI/Y6WKh2rJB0G4cM4K9zOqXm2nqeObccNR+WtyIUSIbiFdMIB+CBdVg5/CrLntXz3ajh
 mVcIxMZ/ASl6YJXm4cu/7FPwGPVohrmUubDP6e4cb7uwRl1OP0FEnm4TMwVgFSnI9vg/gC/dwDP
 ATK+awBNJWd0HUNdtp5J2OJeQqDLtnMX9KiH/gthH93eFvsRMjFrntbu7gQnyq/bwoA73EXlDtC
 4c3Gl5rfJ2NSIM/zjZrBucG9ASI9pD+DtACWQkYUakvJ9afCmMj9XjQ9tD9czFvlPV4+QNDESDZ
 TLHHUwXqCa4baQhkvng==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX8iU6Xs5Nferg
 +tws4BFvaapBGi1F5spgvaB7fVtOIJEw4X0fN+GrYrGfILUV43M4dLBkAJIaparwVhFk4Cq1p/Q
 tnGllv0VyXj3vcCihalj6o7dPuDeUO8=
X-Proofpoint-ORIG-GUID: EpJr4C1jXpPuanLXEMQJ_T3Wo1q09hF0
X-Authority-Analysis: v=2.4 cv=dNQzC+Zb c=1 sm=1 tr=0 ts=6b2cb552 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=cp69EZODLtjo7xmYzNYA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240023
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
 arch/arm64/boot/dts/qcom/hawi.dtsi    |  54 +++++++++++++++++
 2 files changed, 162 insertions(+)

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
index 77d704fa6cf7..ca4effff845c 100644
--- a/arch/arm64/boot/dts/qcom/hawi.dtsi
+++ b/arch/arm64/boot/dts/qcom/hawi.dtsi
@@ -6854,4 +6854,58 @@ timer {
 			     <GIC_PPI 11 IRQ_TYPE_LEVEL_LOW>,
 			     <GIC_PPI 10 IRQ_TYPE_LEVEL_LOW>;
 	};
+
+	dcp: dcp-power {
+		compatible = "qcom,dcp-power";
+		#power-domain-cells = <0>;
+		#address-cells = <2>;
+		#size-cells = <2>;
+		ranges;
+
+		mboxes = <&ipcc 13 5>;
+		mbox-names = "dcp-power-tx";
+		interrupts-extended = <&ipcc 13 5 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "dcp-power-rx";
+
+		dcp_virtio: virtio@9be8000 {
+			compatible = "virtio,mmio";
+			reg = <0x0 0x09be8000 0x0 0x1000>;
+			interrupts = <GIC_ESPI 956 IRQ_TYPE_LEVEL_HIGH>;
+			power-domains = <&dcp>;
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

