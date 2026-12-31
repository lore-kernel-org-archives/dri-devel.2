Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B073606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 04:58:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cZO07J9K;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N+MvZRuQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C167A10EDB5;
	Thu, 31 Dec 2026 04:57:49 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9874010E89C
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 04:57:38 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BV26O4e2347238
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 04:57:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 5tlqIP/s5ig7O4CdvlkGlHTcILy/t/SQJktTdSGD6nc=; b=cZO07J9Koxg6AWpD
 dZtZ02953R2FI1wLGr/bjOBFpm0VRKT4+aLv+uZQvyaL07NoLVj1HdQ05EBcqIqn
 t3/pF/xaPoeGT9tJX3hxU3Mr8BzZnVV72zYHicBTzgsFOfTEVcnZAGjiRR4K6daY
 YmQKyO+HBXSF/S43PG/uNcD4px1bF4UmmleHBPO378RseAbpnzTsiSurdH2LGSsP
 jJaCbtl+VbsU5DQf+mWi80RCSrWaal9K3x62+jexX8g9gzAujujTfT6IUScCOpy6
 U04nCOg/5YdIvlRZZlD+lVnmdhnumVKtUYsmZ3NJlRJQE+WkrJ/jKuOc78BzGeY5
 RGHJxw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvmawmfja-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 04:57:37 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3bbdf41fc50so7941357a91.3
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 20:57:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798693057; x=1799297857;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5tlqIP/s5ig7O4CdvlkGlHTcILy/t/SQJktTdSGD6nc=;
 b=N+MvZRuQNAHxJfYzGI7L6ugTmi8a5o+a51XgtCHRhTHwX8KCE/IzTXCyJQxnujZlGc
 9EbsrXliQcbIjm+RNBdRDwm7zNaYaQ4obeM3adycS1u3unintsE537MZY6mkTJJsEv7N
 OMOl9EfmsAfHLMWU1m++WOWS30iMBQFHppSGmmiHXI4bqOOhGGnMxEzx8x64tbpJS0rr
 Ym1s+ah3SDN6HcJGeturA28vRlM/chCSIPh5AYMBdhFnq9x3GTJuXWRMgWR+z/QXRWEZ
 RUd3oLqbmHbjr61R5dwXPTuo9Qk5A1bJcQ4XVgaqJqlR2tQjtDm5gFRNf/hNYZXXdRlI
 s81g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798693057; x=1799297857;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5tlqIP/s5ig7O4CdvlkGlHTcILy/t/SQJktTdSGD6nc=;
 b=VlvufcKhLgRzL/T7xF4NUhVuEcicqbfZcdzp3ohVb/LXi4cIuAlMw2EIwNr2OS5VoH
 EjsxMJshrTFSnBfhu/vhsZS938w8lAZdx/ybR5XN2bGZAp6EoYQxZXTWbX+xuYQ3J0Qh
 +3QIfNqDyuvMrf57tullIZWh/AKa3+Sy3egOkOS5tVl4oSN3T+XPXR0cd+QeFFtK06JF
 9+slldbY/ewVn2YbzK6kmayslKQcKf/VremrGXG4UONCt6h5n83LvAvDf6LD7dMjhhE9
 O37y2XYzcHh4Mah501rTxVZfUcF31D1jZZNw03f/czyumlCTrLH55caaJZqvwKEVpaf2
 boLA==
X-Forwarded-Encrypted: i=1;
 AL+hErF505g/kfcXiX1JiGHaRGzU0Mx4TD1ExVO9LvQEsy1t96sBMu/wS9lo9d0tPIU1Pf6MbY4lgpMeWnA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE/uj6NEAi3MVL1OlGHMRBz/IfJ/8ar4bnigxSf+7LVJMm44WnZ
 /zp8GQC7jItYSIAKWxFwOprFUz5wr3DOsCfXMcu+1jP8wni1WyctelmkyXhVqj8aiVV1QLi9XNJ
 H4wvR1pa5eaazjzK7QKL/bYoDGqdU0X6+pfZV8UvKkAUXZmobLTxKJBhkl8u8XOJGSbhQDL4=
X-Gm-Gg: AZFdTZeTGM/nWz6caIFN7p4IHdIvNLtHAk4DxO9AprcGeERQXyj+z7kHJKD8XvUbEI9
 aH3f563Gv+0DC0BcE7ThuRBedlf/cfZORyuCnevTRqHBZ/3mNjrYe7n0DoM9BuUmGBxYBRHfBBb
 76q2hmqDOweLgVC1vTUUS5eZ0iDrYVRoClwIBpoDrfSBnCiNpBh2Mtsz3/FmI74biRFXmHYNUR6
 26qmpQuJ9Yg395AtU/NjvdKHcMX6CFjR8Iz+OENT4xIVXoSjrOjiS8kV9bKZe9H3djWe3NVwKg7
 D1YOjfVKuNJQ4iB1CHEDrkR8MycqRFYLal5Dx3cgOLiMdWSlecc3/UdjUwSqC7NUSEjGdLEJ8px
 Z08PKZvF9belaNPcuTAsvCh3+bj195hLicLtrBCzXjx9uYL5rHEwhMtyS97fDyTZ3b7V8ktGptN
 J+5dddQl6r
X-Received: by 2002:a17:90b:4d83:b0:3b9:4b13:8714 with SMTP id
 98e67ed59e1d1-3bbbb7b44c3mr20910971a91.37.1798693056547; 
 Wed, 30 Dec 2026 20:57:36 -0800 (PST)
X-Received: by 2002:a17:90b:4d83:b0:3b9:4b13:8714 with SMTP id
 98e67ed59e1d1-3bbbb7b44c3mr20910939a91.37.1798693056043; 
 Wed, 30 Dec 2026 20:57:36 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bc28525b77sm15942909a91.2.2026.12.30.20.57.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 20:57:35 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 10:26:30 +0530
Subject: [PATCH 08/10] arm64: dts: qcom: nord: Add Adreno a735 GPU cooling
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261231-nord-gpu-2-v1-8-e21650131973@oss.qualcomm.com>
References: <20261231-nord-gpu-2-v1-0-e21650131973@oss.qualcomm.com>
In-Reply-To: <20261231-nord-gpu-2-v1-0-e21650131973@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Haritha S K <haritha.k@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798692990; l=3158;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=U54Rw8QLU5ggJCjxqM7YXJU+1Cd9YPG77fAAIBP79w4=;
 b=4qSVCf89y09/69k+MHLPdvDSPbDaO2RLaLFjsWvWYjpoYpVCGOjSP2zPTgM7oXoeloyqhxgWa
 lZQljmQ/0prDViD42uLyOquOcKg9kFGMdPFJear+pCw52Y2gxr44LUp
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-GUID: RZVDCzNrQNHyLrFJJEqAObmPxIsW5In6
X-Proofpoint-ORIG-GUID: RZVDCzNrQNHyLrFJJEqAObmPxIsW5In6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfX0gNLbfGGnPgr
 lIiqesA9BKI+bOfFwiKt42ahZcc2uZlh1CRTzM756NrR4xdGKJeGANDVnTTzrTJa6xvN1mnIvQy
 +vhVnpfnZ02vdmQHEB9U1FfnrXRt6zA=
X-Authority-Analysis: v=2.4 cv=I+/w19gg c=1 sm=1 tr=0 ts=6b35e0c1 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=CQQ9BW9CTK_Pc6cmB8cA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfXwvMrOfdd3DwF
 nppEHr9hKXzQEwiSkRvuXJPvX4KbFU2+huZ/ttSvR6JeMtixAN4apHwqAIFIZWD8NRUbXI4lt0W
 gGq+GRwCOgDZJ4uU0J9aRcok4TEPn3LxafG9fZCgf1gH+fFBlRy2m5zeUyv8T7c5gzGc4XTcDQs
 gU4kXXGLL04ouZ812J3FNVhl7hua3zQw8qWaBFnayvU52sTWh7Wuy3lieZHiXktBAQ8VD6AramQ
 Q5SL4a5SY+F2+uuXraERQaXCZUyLH6Nr1SXreYSaKED+Wc5pXurnu3v6VPqz4j0/sELXwRc5Y+7
 NF3qUVWIGTnRbWr9Yd+pILnvs88H6cEMxkrwKCaKOFT7y1XoZPWJ7b8Pxcob7s4PxEylx3LIhDQ
 6QRA4rAdZH3uLMB78GmPsUhZ9rE0TKp9CDbXv6LA1ldYCOgbA102hHHwoMYxDq7e6BLMtxPHmrX
 EYTn23AKO7zWMR63LbQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0 phishscore=0
 lowpriorityscore=0 impostorscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310019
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Haritha S K <haritha.k@oss.qualcomm.com>

Unlike the CPU, the GPU does not throttle its speed automatically when
it reaches high temperatures. Set up cooling for the Adreno 735 by
throttling it when it reaches 105°C.

Introduce a passive polling delay to ensure more than one "passive"
thermal point is considered when throttling the GPU thermal zones.

Signed-off-by: Haritha S K <haritha.k@oss.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord.dtsi | 44 +++++++++++++++++++++++++++++++-------
 1 file changed, 36 insertions(+), 8 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
index 4f3b18f78fdc..0693a781fecd 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -5832,12 +5832,12 @@ map0 {
 		};
 
 		gpuss-1-0-thermal {
-			polling-delay-passive = <0>;
+			polling-delay-passive = <10>;
 			polling-delay = <0>;
 			thermal-sensors = <&tsens6 5>;
 
 			trips {
-				trip-point0 {
+				gpuss_1_0_alert0: trip-point0 {
 					temperature = <105000>;
 					hysteresis = <10000>;
 					type = "passive";
@@ -5849,15 +5849,22 @@ trip-point1 {
 					type = "passive";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpuss_1_0_alert0>;
+					cooling-device = <&gpu_1 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpuss-1-1-thermal {
-			polling-delay-passive = <0>;
+			polling-delay-passive = <10>;
 			polling-delay = <0>;
 			thermal-sensors = <&tsens6 6>;
 
 			trips {
-				trip-point0 {
+				gpuss_1_1_alert0: trip-point0 {
 					temperature = <105000>;
 					hysteresis = <10000>;
 					type = "passive";
@@ -5869,6 +5876,13 @@ trip-point1 {
 					type = "passive";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpuss_1_1_alert0>;
+					cooling-device = <&gpu_1 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		cv-0-thermal {
@@ -6208,12 +6222,12 @@ map0 {
 		};
 
 		gpuss-1-2-thermal {
-			polling-delay-passive = <0>;
+			polling-delay-passive = <10>;
 			polling-delay = <0>;
 			thermal-sensors = <&tsens7 5>;
 
 			trips {
-				trip-point0 {
+				gpuss_1_2_alert0: trip-point0 {
 					temperature = <105000>;
 					hysteresis = <10000>;
 					type = "passive";
@@ -6225,15 +6239,22 @@ trip-point1 {
 					type = "passive";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpuss_1_2_alert0>;
+					cooling-device = <&gpu_1 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpu-1-0-thermal {
-			polling-delay-passive = <0>;
+			polling-delay-passive = <10>;
 			polling-delay = <0>;
 			thermal-sensors = <&tsens7 6>;
 
 			trips {
-				trip-point0 {
+				gpu_1_0_alert0: trip-point0 {
 					temperature = <105000>;
 					hysteresis = <10000>;
 					type = "passive";
@@ -6245,6 +6266,13 @@ trip-point1 {
 					type = "passive";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_1_0_alert0>;
+					cooling-device = <&gpu_1 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		cv-1-thermal {

-- 
2.55.0

