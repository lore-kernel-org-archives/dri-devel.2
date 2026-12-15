Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52075606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:35:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ohFRxZUY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g9BvKOYI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B5E8D10FF1D;
	Tue, 15 Dec 2026 13:35:15 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3E34110FF1D
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:35:04 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFD1GPZ1238507
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:35:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 ysQfUeenYrOsGk4+mjMlsCcwILDaYRhV1M2QFtDaU6I=; b=ohFRxZUYyTisCIMg
 0x3r2iaB6rduL1IoQ6u4juIKjH8hRKKSXAZnM7LrVvdc27ZaYxXn5Dnqj+7IRjLM
 lfVZD9l424PSDzarZ2UIgAGnJhW7atmo/ijjuYKxLbwUaz/Nksv8AC+/RPyAOLiS
 xYQv3XGtD9zIC+8ksLgXu2yhSHZYTpPakspimWN9qDwu2vV7ogov5XLYE8QjdBC0
 Cf3afzrgZzYzuzszMtfi1xYyUaDjMzTPjp4SNzkwvsB3odR9E1iYX20h0AUR5fSm
 +WxsMyPAo5jhXo7nus1E+vdvWphccYXocVsmbmFr4vf3DUxGLewgUgDch/q6Yuml
 Oc1p/Q==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mj59d-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:35:03 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3b92ffca1d0so839548a91.1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 05:35:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797341702; x=1797946502;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ysQfUeenYrOsGk4+mjMlsCcwILDaYRhV1M2QFtDaU6I=;
 b=g9BvKOYIobnGCfuVODl2JilTUH1K3m9QTXY4gk0xIS/TQBq1BFJuIvIjlFRBELMlRs
 wtNEESdc/SIncDz88TEW9CBOw0LwaZRF/WJkMrKBijcngCmW97W8Ullukk5CuawCgZa2
 DyWhljCDLuP5f46adtr+vrPlZ880jyUaMm23c8QPrhMhfmZpPrj2YpROPauBvOq6CO9J
 udpaWcV3u2+HJVwSGsIbfzW0FhvV+7ZYEkQGQc9hhw2o3F6GnBPXjZFEhnKoEbo8tvtO
 hZxBMzwoZR0A56A+kvPCZDxcMF0ceWsvto+V4m1RPCYlg20dgZ6FU9bKVyaOhhm9ppXh
 yS/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797341702; x=1797946502;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ysQfUeenYrOsGk4+mjMlsCcwILDaYRhV1M2QFtDaU6I=;
 b=e0yRO9z3fuejIE1TrezHKTbZHP1sse/dLHL5Nc9KNntexkBXibIyQXvDwe9NI7FkPE
 MWbIQFydaomJEQNtOtK9PDITcFbP20nIdMK9Rz4c4UjXVv5rtYBh2O/t9ahqo+iBRXvg
 wcC/BSiHo0NI+IDQLjDZZpVYQGKunRf/iMIDYfgx7W2NnV2dmHa4UReAY6KTeqskJ73D
 uymUILPNk82lAelSlbts9y5CSsUlxaRWUw3hP82wPGrI1XdXQgl/7EEcc6iLnSGbsWF2
 1EbsquOo4He32EypNete8c8Iy5QESs3Cw4mG/tjIQI1zHM1zOh5clMguhRr9q+VoUpEA
 HgOw==
X-Forwarded-Encrypted: i=1;
 AL+hErG+5JIN1d5vvyVABrar3rj59kJlIdqw/1Fyfiug9Lh9T18tY4Sy0ZR2CMKQ3wjE0qSjrLmN9yv67uA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFeJG+ETGYJbpheHVYdtBDZWmLaJi9+vYoDiwfzUH9aNHgXXFgh
 uufgP4ULjO5EJVa+BMzmQ2Ux82xF8nFUQBe0dSLkKCg2FVP0bnuu4YdY6tYxfnW2a5eT0OZNKhg
 QXIkKDBdPuvVOki+J+Y9bKNPA5D80x5PEJvi0HoeuXktszuqtCA4IxtzZs6bJ/f0wHM0v2GY=
X-Gm-Gg: AZFdTZeQAmo03LuPlOnJr1jXQnOkovz66wO8fW6IfQdvz3fuYHhjU0Wi/likJNgR7wB
 JWBELstJO8HYHwEy+MA1DEx53GltfJ55zaCdJfh9jWlKh/nvFIMbPdxwyMpsYuUDnXxdlSMuTT8
 c2X5oHJwoSJhwzNx6zasVuUNFHkv6G+ixJZBKaDBV7+P5Cw8M6m0FBjG2kyeZGPqq6OJbkPVfZp
 TIRocHfDSsd2FuYDrqC2kNRcQkwcP0dvVtN+gjlH6F88oi97+yhK1H75kY7Ph25wksyG54c3IJp
 zZYRY1Kg6YDRgYhJHpkXqhTgr9oNdqlEwWXbCLdiF4OsvKzCInnCY3ZfWIZpG+iW6coB27lita7
 EGGQ4dOzUQeRDD9FaU0WxPNUZbWwecITEk4+tw9hamnWTYuy3cWxxxiGpEp35z0vycbWaBh5usA
 ==
X-Received: by 2002:a17:90b:17d1:b0:3b1:b66a:c05 with SMTP id
 98e67ed59e1d1-3b931af3602mr1811550a91.14.1797341702077; 
 Tue, 15 Dec 2026 05:35:02 -0800 (PST)
X-Received: by 2002:a17:90b:17d1:b0:3b1:b66a:c05 with SMTP id
 98e67ed59e1d1-3b931af3602mr1811336a91.14.1797341696936; 
 Tue, 15 Dec 2026 05:34:56 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.34.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 05:34:56 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:00:41 +0530
Subject: [PATCH v2 16/17] arm64: dts: qcom: maili: Add GPU cooling
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-hawi-gpu-v2-16-25da554ab8bb@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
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
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Taniya Das <taniya.das@oss.qualcomm.com>,
 Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
 Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
 Haritha S K <haritha.k@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=7409;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=QQ9KHVAGfXnNfcM1u3abYws3jtO+tAi3MZguVKEFpvU=;
 b=Fv+Tp9eeIx9PQwx0tqr3Ht8p4gXloizcGqUad+Ukx0D1F6jVmNOx7d6fYbzkjt3nPvlalSt4L
 /VTTJgPOSWSBNG217VAo4DNEF8yHSLtr9+sJsEGCpeZSgGzdKwaN3g0
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-GUID: kX7fK3PK0jd1lg_hCwwhcryOrhoN8vhT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX5y8e2Z3q9sbT
 SoVqGHuDZQESccFSt0gSVn1Gw2HDNBI2pBSE7aeS3TpeuxdZvgTRm+4OQAiHahOWdGcDU2L6RF6
 o1eKbKNIOxHtKqi9Vv8MIC+5LTjdtwz4TEvXrgSZdFNtOacMqFU5VBiCSPEIkKTEV45lTAyHXKc
 bHukmzXXgQQLA5GQE/ZzyDyzfHweIV4brqXmKjvN44/WDhx1R2aaOEGVbOitOZ2HuAlMgfs1vkp
 REavFSnPzecIWBFzkffWWi3Kv7qVpkr8q4eIC7iP1uxOoHzXkPCX7gjF93M/+C8sjkB/1x5Slud
 2RnI3/DIY/qY9igl9mC906H0YFb5gaIhR0qlZFOnjxfyl6msgR2g6JWzKmLK8OC6PZ8cZmZR8Kw
 pHkw3mRCkqt9xjpjmG7Qtr4fuJRWr4wMMWQZOAIJWNrvHbOaeFaGNc8OQFNaxNsuee3sfZi4iMh
 bChPxJIZ3Pq2M6MefIQ==
X-Proofpoint-ORIG-GUID: kX7fK3PK0jd1lg_hCwwhcryOrhoN8vhT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX+xfTWHsNflPf
 adr6KK+uhpHxXb5QICdxlj6hAV8/LTJOuXgkmcUbNV6EVZATUvuXk3xh9eBCbYuOdoyeqaT1n2P
 5WLHGnJ/DgrzSpVC77h94OKi47q3kIE=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b214207 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=XUNVTBDge4UIHmuBCOsA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150053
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

From: Haritha S K <haritha.k@oss.qualcomm.com>

Unlike the CPU, the GPU does not throttle its speed
automatically when it reaches high temperatures.

Set up GPU cooling by throttling the GPU speed
when reaching 105°C.

Introduce a passive polling delay to ensure more than one "passive"
thermal point is considered when throttling the GPU thermal zones.

Signed-off-by: Haritha S K <haritha.k@oss.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/maili.dtsi | 166 ++++++++++++++++++++++++++++++++++++
 1 file changed, 166 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/maili.dtsi b/arch/arm64/boot/dts/qcom/maili.dtsi
index 2305ca2753de..535146abd4cd 100644
--- a/arch/arm64/boot/dts/qcom/maili.dtsi
+++ b/arch/arm64/boot/dts/qcom/maili.dtsi
@@ -19,6 +19,7 @@
 #include <dt-bindings/phy/phy-qcom-qmp.h>
 #include <dt-bindings/power/qcom-rpmpd.h>
 #include <dt-bindings/soc/qcom,rpmh-rsc.h>
+#include <dt-bindings/thermal/thermal.h>
 
 #include "maili-ipcc.h"
 
@@ -6575,9 +6576,17 @@ ddr-critical {
 		};
 
 		gpu-0-0-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 0>;
 
 			trips {
+				gpu_0_0_alert0: gpu-0-0-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				gpu-0-0-hot {
 					temperature = <120000>;
 					hysteresis = <5000>;
@@ -6590,12 +6599,27 @@ gpu-0-0-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_0_0_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpu-0-1-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 1>;
 
 			trips {
+				gpu_0_1_alert0: gpu-0-1-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				gpu-0-1-hot {
 					temperature = <120000>;
 					hysteresis = <5000>;
@@ -6608,12 +6632,27 @@ gpu-0-1-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_0_1_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpu-0-2-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 2>;
 
 			trips {
+				gpu_0_2_alert0: gpu-0-2-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				gpu-0-2-hot {
 					temperature = <120000>;
 					hysteresis = <5000>;
@@ -6626,12 +6665,27 @@ gpu-0-2-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_0_2_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpu-1-0-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 3>;
 
 			trips {
+				gpu_1_0_alert0: gpu-1-0-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				gpu-1-0-hot {
 					temperature = <120000>;
 					hysteresis = <5000>;
@@ -6644,12 +6698,27 @@ gpu-1-0-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_1_0_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpu-1-1-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 4>;
 
 			trips {
+				gpu_1_1_alert0: gpu-1-1-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				gpu-1-1-hot {
 					temperature = <120000>;
 					hysteresis = <5000>;
@@ -6662,12 +6731,27 @@ gpu-1-1-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_1_1_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpu-1-2-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 5>;
 
 			trips {
+				gpu_1_2_alert0: gpu-1-2-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				gpu-1-2-hot {
 					temperature = <120000>;
 					hysteresis = <5000>;
@@ -6680,12 +6764,27 @@ gpu-1-2-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_1_2_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpu-2-0-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 6>;
 
 			trips {
+				gpu_2_0_alert0: gpu-2-0-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				gpu-2-0-hot {
 					temperature = <120000>;
 					hysteresis = <5000>;
@@ -6698,12 +6797,27 @@ gpu-2-0-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_2_0_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpu-2-1-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 7>;
 
 			trips {
+				gpu_2_1_alert0: gpu-2-1-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				gpu-2-1-hot {
 					temperature = <120000>;
 					hysteresis = <5000>;
@@ -6716,12 +6830,27 @@ gpu-2-1-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_2_1_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpu-2-2-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 8>;
 
 			trips {
+				gpu_2_2_alert0: gpu-2-2-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				gpu-2-2-hot {
 					temperature = <120000>;
 					hysteresis = <5000>;
@@ -6734,12 +6863,27 @@ gpu-2-2-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_2_2_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpuss-0-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 9>;
 
 			trips {
+				gpuss_0_alert0: gpuss-0-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				gpuss-0-hot {
 					temperature = <120000>;
 					hysteresis = <5000>;
@@ -6752,12 +6896,27 @@ gpuss-0-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpuss_0_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpuss-1-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 10>;
 
 			trips {
+				gpuss_1_alert0: gpuss-1-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				gpuss-1-hot {
 					temperature = <120000>;
 					hysteresis = <5000>;
@@ -6770,6 +6929,13 @@ gpuss-1-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpuss_1_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		mdmss-0-thermal {

-- 
2.55.0

