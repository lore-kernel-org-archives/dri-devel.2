Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75327606A332
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 11:13:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LO1Vp1JI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gH1KIMu9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 64EA210EB6B;
	Sat, 19 Dec 2026 11:13:33 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 64DA610EB6B
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 11:13:22 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BJ6udIM2075663
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 11:13:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 DP6+9As3KF7H0/ZTyyJvvgDUg+UxVgjQXQgXEgOXukM=; b=LO1Vp1JIhaC4ho5r
 ql9euh8k3/h5lSAeQpJi/A7VD7QNIYOXwEy0nUs6vpdqDgGchZD1tc4JHcs+mSLS
 esrFPU5f99E0+QvXuExO6sQuKJUIp9luk48uIuhl+mbOgqaTMHHdqWmu+RpZ/AY6
 ayEOuNgWFdLKFk97qes76fOJbe9xrby6ZFJtZnJvlLN7fzdxy0X6sCE16uAvJ8/k
 XxX9bf5AgnJSoTGfZ4WFejfEPYfm49ud/RSOiARira7bIfpZ8zJQ//4y6gBki/1H
 18kj7evGabnfXceWeLwb/4ER2bphcP4VBt7xOR0hT6DpsJRF1ewwIP1J+1ih41t5
 28CPdw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk3k0mha-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 11:13:21 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-9525571f5ccso40911585a.3
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 03:13:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797678801; x=1798283601;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DP6+9As3KF7H0/ZTyyJvvgDUg+UxVgjQXQgXEgOXukM=;
 b=gH1KIMu9sXZA9n0qlQWACcg7saeo7tW6Vkca07ASsqyCsCPM8PCxj8Vc/LVEKhBQ11
 gaIq81KEDnXmL7gP3Rlsb4nvR2xC/OY30EL5f3+eZ8s06zANEFEWjkzGdl2dYmwQIH71
 LOhp8zOt/S30B+SsaMLT16qDRsXoT4j6LnjZaS4kQ7AmNnjOJhFJ2Xe8SrPqPV9ILffH
 Q9PFlwpqfDPNxhGmF3FZX0178E3xWJrk0Z6zwp8pkYXbcG8QKL73zJ6L53CjfpzXB5+C
 siETgHFKCkY1y1Tax10GSm5R6Vp6TqG2k//80MwTfzBbx4ivZtdiZ878pyUrvyKmgKdC
 NDKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797678801; x=1798283601;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=DP6+9As3KF7H0/ZTyyJvvgDUg+UxVgjQXQgXEgOXukM=;
 b=nl85Dq2SB0/X5v5Kdw7JuHPXyPNB7je1JKiYlLZNsO54XjjyG0SK3PTe/7oFtpKzSM
 4A1QLEJ5KFBgSzBJUZSN6+J//maBj7mhKxQAsRpxIy33cTMi8hO4YgDH5zOSrvUBXFXj
 yhmcfPB2txqhNJKHgZ9upp7miggzFhtJ12Dr9v1pcRx1/nBN7QCtxWV8rJy7qftpnuEw
 f98gYKno7ZkaV/Zuo/vigUwr5/oE/d1hWcXbhrT/lpVrcqXv+3aBSUKmrvdNkqTNJIIa
 Z8gzxlFsulbRoPQ1ZluAce1tMnwa6B5iyzRaphd6T6PQbCp8S1xzI8LBO+Uy3oNeeGnN
 ka6g==
X-Forwarded-Encrypted: i=1;
 AL+hErEDOEtKWuqBz5zPtMLsEj5Yj7W8I7AvkI8cARe7NltPNhant8tgKz0jvPj/uFfpC9RGWefRV+NT/4c=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGDUNqSdJKXa9AC2kQNeed1AguTaGSnXf5/RgORgiqf23jq9SzR
 YDotgutRRkl1uCF04ke97jzI2YxUzHhTIq+sBAbyC2Z8nLNu2iAN4Pch1JkybynMH/vkNeYRdwe
 cAHbu1i39iEmeaablbjxTRvbmXMPg/Vg269XU/WhtC10DZFS4bE0XIPtGdXlm+3qboOAAEk4=
X-Gm-Gg: AZFdTZeVZdzx3dNkzpl82WldlikZXVcaSd6FMr5B1+iUam4ZTGn+n94jvuovP7aQ4B9
 6SUZ7rfYxGJWPYX0RmgrH5VVFZ/DHq2kxHPbLqHjk6eWtJjxISc+AsBUcAZ2XttZagJsQB8AiCY
 4kVGJp85m/crpXsR9d6H3jq5vFm1cTb5zLCnIIdNn7e0wNrxXm4VRKPkd/ZjbZG5FackxBYslni
 UZtMKzDxIoevByXHr88RDoDtDIehvCNYKftvJWSr0GwpSha4mGOM9ScRX2ADwycqO1O2xxrCLBN
 DQd4vM9GlaaavjodlXSpg9m6qgtbROKdio6gHYXrXpQd4uyvzd4dMkce0WmbbiD1Fj0ZmT0XjmE
 Ta5MIAf1OTto2ehYL7D5TFkSFqyLI1AfA5+JIhgGCoe3/5VLrm2Ks0kDhlOpdNPAM1IW2l6mgNN
 pd3dga2BdmQaKAP5KOd+gtt5m/PDiVYmfG45TRfax4A3M1Ak8blshAjOCp2yMkZODj6KMRz598
X-Received: by 2002:a05:620a:489a:b0:93e:7944:b869 with SMTP id
 af79cd13be357-9520b2f074emr160001885a.42.1797678800726; 
 Sat, 19 Dec 2026 03:13:20 -0800 (PST)
X-Received: by 2002:a05:620a:489a:b0:93e:7944:b869 with SMTP id
 af79cd13be357-9520b2f074emr159998085a.42.1797678800243; 
 Sat, 19 Dec 2026 03:13:20 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3be4b27d11bsm4625791fa.20.2026.12.19.03.13.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 03:13:19 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:13:02 +0200
Subject: [PATCH v4 6/6] arm64: dts: qcom: sm8150-hdk: add display card overlay
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-sm8150-display-card-v4-6-693ea967f968@oss.qualcomm.com>
References: <20261219-sm8150-display-card-v4-0-693ea967f968@oss.qualcomm.com>
In-Reply-To: <20261219-sm8150-display-card-v4-0-693ea967f968@oss.qualcomm.com>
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
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Abel Vesa <abel.vesa@oss.qualcomm.com>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3993;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=muyrWJ44XGp7lNJ8sCDHllkxvGFgAU5l8SziSTODqKE=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7Za2p6We7UeH+uFLE8xbTx1Z9K/0mRf2Yq8ec3HnzxSe
 NS7okWzk9GYhYGRi0FWTJHFp6Blasym5LAPO6bWwwxiZQKZwsDFKQATya/kYFgoKHRmT0PPpNNe
 611uSn0/N/nx7j+FIlcZPrv4vrLQKnLLaLfV6tV9d+od8+L3wc9duHaoxX06YPChq7j0ne0FU7F
 pXsYSezaezr/4tvjBwcm+dvMjm5bN864rlJDw4+D6LSP0smBlscKC3ReP5Ap7NDJsjn04ozogp3
 7C3K7p8x4IM7IpHG40EIxd7cDi9aBInevQfedFK/rSY/k4zmzgypESNUmzWu1Tp7Wgd3Z8/O/NU
 20ta2I2rLQ7bTXv59IS1qBNB76vchUWkdY992Gq/MmQT0Elu3wM6pm9GQMc2Cac8bwYNbl22l6V
 Jdetg24H5OTwuBncz/f0X915zm1pwXsb+TTNmFqv3x9EAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfXx8DYgYEfNiIN
 xXv3Nod5489Dxgkp/aRDs25jcKzGz9eCd/e3xJmKwMzo6cphI7ndaBEbNos7lvTWp/h2F34dBv2
 sLFouk5u/rAeJE93B+xFinl/OCxShKE=
X-Authority-Analysis: v=2.4 cv=c7Q+0h9l c=1 sm=1 tr=0 ts=6b2666d1 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=k5xu95HCNwnmwRhsQXIA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: x486wz42QQH9WHoXMBlXsYHRNLnZnO3z
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfXystSzaEhZ8/X
 /q5mS7rGzay1gB23W2twlrvLjqW8oIdnxKZKcGJMfEW8+L8DG+T2huNeO+mzVNVh9Ha6Ya3qpaN
 Z1YHBAC/c2N62vm/GmI05qPzb3fMNEGPExMYYQWlI7SFBnY4lF4UZL73iSl4Oob+w3OmarHZYt3
 pzzVCRBtwMdpfXrZf+YnFL0kAw4Yes0uLmDajpWwDByvlHdKlqI4MTdIw3eh4Po5x26cyjdMRNi
 p3XKsyvRg8uGMbOeI5HpG6EQ6DOPRwwZx7XHCnLht12/W06SEyF6jaXTsoszaNVTBWLW+9PeZ0q
 BJjEkwoeJi75NySubq4EjIjgT3Q9k3VJ2lCjEUq2rA6ztvmkd14p3YXwmJ6RAG9LlTFoV9UpFC+
 COL33hc2nbjXNVA8iqhKy2rUNiUnSouSGTJ25z+l2sZnN4eRJyxUWOtkdRpKXDv9q/NCcudACkx
 gAmA2ejZLUxz1KABzQg==
X-Proofpoint-GUID: x486wz42QQH9WHoXMBlXsYHRNLnZnO3z
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190044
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

