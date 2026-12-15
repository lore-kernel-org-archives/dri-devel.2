Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0065606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:34:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZVSv/+w7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bk9+SlUe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3511910FF18;
	Tue, 15 Dec 2026 13:34:45 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6C84D10FF10
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:34:32 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFD2dne2052271
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:34:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 T6lSdyq76hgh6SK2jKsn6ZfmrmlnYkuQRNvRv0xfxSg=; b=ZVSv/+w7amWNDz/Z
 UngRKWI3DjPpOXrQZ5La+AS74gJNzAEHMe4Vn3v0leZACctW0X40Uiluoc5IEOuz
 Y95I2E58ozcJkc/kbdP8fyE0lFKdhFrPG5/4d/wjdiccHRTTouVKzUJoJImRHr5E
 UzKgIIQJMFOXo4Sh2kq4TZMoT/7J6S3XMexxt4LC6XECel46RYC1zpXDvdwJNn2u
 dYJgFGVgRuhd55AZgWMBHonlA8LQpL3p52ypQ/ptSql3gTMMyL8ff1taUBgp5vwf
 DWtsvuMummxhGYdFxRoNzeGfBeyL8kVKWOka3Dzwj/W4oWG7G1UHLbVw74yZtGFO
 s9JMhQ==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com
 [209.85.210.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuhu018-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:34:31 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id
 d2e1a72fcca58-8e009724a28so938808b3a.0
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 05:34:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797341670; x=1797946470;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=T6lSdyq76hgh6SK2jKsn6ZfmrmlnYkuQRNvRv0xfxSg=;
 b=Bk9+SlUerdRcVmmkbPYhVy7vR3EI54RcM5IzjhPG9q5RJyAn1GfxxXua15eNZg3Uba
 Xv1m3FVd35VZh6cia7/RGpq1de2NJs7Rv1QvElprQXyq4wTvpM9xh2BSwkxhNFfRmb6/
 VGAmbEb+DYlPS41el++F/yLBOXmkUnHvSWgY4FFE53tpmgb1vfyhznj5hR5t5zC2FLOJ
 +YAkNtRBg7HAUIe81ugm1fFRx1dy1KcdB4YgAPmMuolYIpwsbANFsWs7dCnGhU2MMi4G
 9zea82sGkp4hSbPxjpFGbtiUSzom/cGpfszDFCW6aLAyj2EZfYraCEXLufVimBZcGalK
 Wv/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797341670; x=1797946470;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=T6lSdyq76hgh6SK2jKsn6ZfmrmlnYkuQRNvRv0xfxSg=;
 b=TS1LzsXY2jiPLCsiHxUb9gDsV09gjS5EKozAHCf+ifEnO5goUj2aMt2A4BbsQBYSKm
 u2CR/foybB6ev2ZpqYKWtgxmXjgiw3Uw2tW/B8BwfaLGJWUN07W8NVtFBqccMb66w89A
 l0CAInr1T31JyLw6VoywdXzuo5LR+u7wJqu8bG3TqomgxvwUlv9uUKC+lKkaHcn4d9kd
 ugm+4J2y5dzKaOCF6t0W/+UDee8Po7BTGAyM+aBFJtW2KcysLY5ma1affO8ouEBUM8ZR
 pOdHwOM+6BwvDJsOf6IQaz8+pfItjEGXGM96uIi4fWJOfi1FdGyipQU2iT6BxeMzQQ41
 YPtA==
X-Forwarded-Encrypted: i=1;
 AL+hErEcT/Lo+JfQnvlZ2oJ0sL89vKx/2bp3dcL/siQOFg2kJ/T0nyQqH0l7K1bOgbL/p0WB8fawu5rhr3s=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHcOxc0ol/WfoaX1ejGHmdeJGk9nQmmE0Et/wXiX+uClYraX7kf
 5c3KQQHaUq2gwmo0ShS2gMB2wCPtgcvimZtkrMa7TEkZrkS8bqcn2X0eSRK1oGngkW1hgTLGJDR
 pjIbjABWszdDHVXP3K7/D57vcQeHm2IekuhKX1nvshAfjEadozRLKMva6+4rUdtCkP22qKOc=
X-Gm-Gg: AZFdTZctVqz9faZiQr2BCsJyprEgAu0JIxiduyVLNMkXzljbAfRFwWKsYfWhGWT6QUC
 XYWRTIUoTXlLjWD0M3mqaKgSRuPVa7iPV0hyEfc4QA9m9lpIfSfRJZz2PUpgXVYedgC7/zjYRrK
 9d2UM0AsdZtH6HS4yS+yfLD0ZelBACz+PsdU/Z/EiOrjPf5SsNqCGr0kUAgF4fmcH9cIE/0AlwK
 lurNVBlUf3wXTFPH+VMoNz8LeD4JcLNVhDkHkq4yVdc9sCMInytxHUN1mLRI7CKTGGk3NGh1sx+
 Mw7ssaFf69ynEEIHTcQ0thd9PY2LSS0aHJLJWoHL1TDxsZLeVHupv8G8aa2hbQag0qWnJbJwNSq
 ddJUz/nCIbhvoSBa7xHxcIeQZRZtFQ4QjKe0A/kD3qkRdP9vMbvjzo25S1VCg2ZBq2sJ85Q0YEA
 ==
X-Received: by 2002:a05:6a00:4091:b0:8e9:7071:9cc5 with SMTP id
 d2e1a72fcca58-8e9e90470demr7401644b3a.18.1797341670272; 
 Tue, 15 Dec 2026 05:34:30 -0800 (PST)
X-Received: by 2002:a05:6a00:4091:b0:8e9:7071:9cc5 with SMTP id
 d2e1a72fcca58-8e9e90470demr7401606b3a.18.1797341669699; 
 Tue, 15 Dec 2026 05:34:29 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.34.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 05:34:29 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:00:38 +0530
Subject: [PATCH v2 13/17] arm64: dts: qcom: hawi: Add GPU cooling
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-hawi-gpu-v2-13-25da554ab8bb@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=7405;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=JpB2WnARktJ3siWLiTv3F+F0SMalVzvKWUG7WP5wK3M=;
 b=n0ZA/TbGrVjzY80spTlb/rgjWjxE2OaeLbR/xHX4ZoBpU1hY8jfIPP5lBL1hq6WfMaUHCeQ7k
 RQWIZy1HnTqAB3ygdIEdilhd+lggB2iweiVbMf4E3pHnGr17yQ66bQh
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX/E3se2snnsQW
 f5/SPQwjH3UmayCUO7vRCRVHZJpQ1AZpHuugvB3VdJh+fa0mI/WR4f2bMYFGZ86W67M87O6++vu
 VNB2fJlk7AlybiMKUuh96eeQ1laAP8ofXCtZMCZYRDHQaSE413qYkrPWOeXmDeuvBWqYIs5D1nz
 B2IEPzWHCnTvoh5gu2DujOhizWJ1fXlO6+sr0CoPMibN4248uIGzFgmOH6tUX0qqNztYTocenX8
 VPQyTlPWkI29C6zMNOoUdozsQncmxJhv/YyuWV1o6Qk7Vh5IWqz8FhJ7mkHr3z5YysagWuEefTR
 /lntYQ3h5MMh5MNOwfUjHSFN9TKejpJGiQSxQiD/2IDPg76h+tTvlsrCLgCJl750DyCe4ayugBC
 6OQNxJqq6G86AJztU/5mdjlOs316Ugw8dR2n5Jow+pV2EG+HfKKJiUeNUPpDTszZTOzHCGu0x2Z
 osM1/UhPEIbKjx3SIeA==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b2141e7 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=FGf9z4Ax-beoPfFoyYcA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: frHO5WKmDniCzHVOK_AXRxbK3uyCdlJQ
X-Proofpoint-GUID: frHO5WKmDniCzHVOK_AXRxbK3uyCdlJQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfXwPMQ+RNhVmW1
 UKQxOamnSNzsHwuBpBpCVXYHWkoTBDF2YoWpd7tH3NfjLjYInjzuCCQX4P7X5KnsWoHR/bEAs+J
 CjICIqnduUpAJxNlRJD/eUrCead6z94=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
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
 arch/arm64/boot/dts/qcom/hawi.dtsi | 166 +++++++++++++++++++++++++++++++++++++
 1 file changed, 166 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hawi.dtsi b/arch/arm64/boot/dts/qcom/hawi.dtsi
index 91d68be453e1..08450bc718d2 100644
--- a/arch/arm64/boot/dts/qcom/hawi.dtsi
+++ b/arch/arm64/boot/dts/qcom/hawi.dtsi
@@ -21,6 +21,7 @@
 #include <dt-bindings/power/qcom,rpmhpd.h>
 #include <dt-bindings/power/qcom-rpmpd.h>
 #include <dt-bindings/soc/qcom,rpmh-rsc.h>
+#include <dt-bindings/thermal/thermal.h>
 
 #include "hawi-ipcc.h"
 
@@ -6480,9 +6481,17 @@ ddr-critical {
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
 				trip-point0 {
 					temperature = <120000>;
 					hysteresis = <5000>;
@@ -6495,12 +6504,27 @@ gpu-0-0-critical {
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
 				trip-point0 {
 					temperature = <120000>;
 					hysteresis = <5000>;
@@ -6513,12 +6537,27 @@ gpu-0-1-critical {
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
 				trip-point0 {
 					temperature = <120000>;
 					hysteresis = <5000>;
@@ -6531,12 +6570,27 @@ gpu-0-2-critical {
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
 				trip-point0 {
 					temperature = <120000>;
 					hysteresis = <2000>;
@@ -6549,12 +6603,27 @@ gpu-1-0-critical {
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
 				trip-point0 {
 					temperature = <120000>;
 					hysteresis = <2000>;
@@ -6567,12 +6636,27 @@ gpu-1-1-critical {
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
 				trip-point0 {
 					temperature = <120000>;
 					hysteresis = <2000>;
@@ -6585,12 +6669,27 @@ gpu-1-2-critical {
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
 				trip-point0 {
 					temperature = <120000>;
 					hysteresis = <2000>;
@@ -6603,12 +6702,27 @@ gpu-2-0-critical {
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
 				trip-point0 {
 					temperature = <120000>;
 					hysteresis = <2000>;
@@ -6621,12 +6735,27 @@ gpu-2-1-critical {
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
 				trip-point0 {
 					temperature = <120000>;
 					hysteresis = <2000>;
@@ -6639,12 +6768,27 @@ gpu-2-2-critical {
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
 				trip-point0 {
 					temperature = <120000>;
 					hysteresis = <2000>;
@@ -6657,12 +6801,27 @@ gpuss-0-critical {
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
 				trip-point0 {
 					temperature = <120000>;
 					hysteresis = <2000>;
@@ -6675,6 +6834,13 @@ gpuss-1-critical {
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

