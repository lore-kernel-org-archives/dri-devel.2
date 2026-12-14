Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B5CE606A68E
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 14:38:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MEgYlsi7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RKxP02FX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6BF7D10F6C7;
	Mon, 14 Dec 2026 14:38:36 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6F10B10F6C7
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 14:38:24 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEDk46j963794
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 14:38:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Yn5/M3uUzsRo3E0M+nwiTD6b30BjenHOYvd0cq2I53w=; b=MEgYlsi7hhd29pem
 F+5VklKOClqxJwA/3gj2wnSCXOZRWjnWZaD9p5E/5an/EAEHvr5E3UQkuTpnrE+B
 3YuHDikjwep2zpl4I8VfodZFP5onw6hD/c6hv7egmiL0MiuUZuI9Hs+xfGT3siN5
 L8wbxg8J6aaNHl6hRMh5sn/BApWUL8ON6TPOfzTYb2X28YYkg56VaXNlQ7p8+vi6
 2Uorq/2/472Sgj4X3ChIwS05iDpfC3Q3M+BseECth6UMp+jGUNILzVGWb8PLXcM/
 Ru5FKM3wNatsFeFJSSL4EGHQr7IsEzWkbvB/xOrgqbm7rhsoFlJqt2DiVYThMAyO
 gakYuw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vsjn5r-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 14:38:23 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3b8dd476c78so283606a91.1
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 06:38:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797259102; x=1797863902;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Yn5/M3uUzsRo3E0M+nwiTD6b30BjenHOYvd0cq2I53w=;
 b=RKxP02FXhhz2m760Bs+EiAYguANcIEvBml4dFOj7f17UkaW4L1a6OKNDCOvMfdYsOF
 esWrhuuXCJbp1OfSD/+se3YKctXLHlr8x2VkN1b6Uj2RBOkk6JJIhjG9s58HmZdxzsmO
 1DfefOgal8cu02RrItNVT1nAnnq5eELQQ3B/mJZjbnt9mgq4ob2xt/8154JEe0T+NEgp
 o6YCZKZ5U48QX01Zivq1HmHnBsBZeGbPnYQIuo13aiUu5WSJHfnzZOugkUK5uKSn2L4T
 hPxXr8OM3bQLoMYhHjejU06Uzyz/3xgrcGPBp15s1lGXdIUuYImKSJc6eDl5Pm/ZbvGn
 w77w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797259102; x=1797863902;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Yn5/M3uUzsRo3E0M+nwiTD6b30BjenHOYvd0cq2I53w=;
 b=EpuEg6/KLcKDHMqkhOgHageRhGYWJL3VXg6+pz4qoT93/5MoXQDziuoX1skM2vrt1x
 fga685shnrxRA6RECwqJNNslKOvq+zcIZ4ALAC7AQKMhb9p74FV1H7CkXvbM8luGiOAa
 dr4gokDHgcl2qYX4lr2njOTknpCO0uTJRXodMh0COaXsIncIelbb8UR5Um+GMXPsfNqU
 goHd3gDCvmKJwhNCUvfozEZSjj8+aHHGzOGShpIUOTKex0FADYwutMlCMCBA6QfwhEbX
 rnm2gw95wCtHa0Ca6QeM70cW77x66/iirTw63TcyfaXmgkwd30PBcyqcDZjVCle+BjVp
 6PQg==
X-Forwarded-Encrypted: i=1;
 AL+hErFq13jylwWE4IJ+hCbsz9JztWwNWBgNFW6lHE/WXN6nL0tkbv2fnF82g77l5iAltwoRmJ8TsQAyGUY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGg2DXfoS6YCiSp2ICgh6BBqYsoD++78tI4iL2r2e4akhQcmukV
 /lnZUdSGi+1XvTIMtTtmOvrZ5aDxYgGBScDqw2bNN+KQzMxG9ONm2FiZSjxrQGRyHJ9tPQHIcRj
 rEVe/YYf2T/KQBTeE9HEybnEcSa6+LZfrmSPAgRvcPasPM/lNX5AVas6TAbZLFdLqNRsKvsI=
X-Gm-Gg: AZFdTZenfjVCOgtFfSAxDx4v0RKXmMTBNiS1L69U6SyxAti2iwMUAq6FWCVSgjuCVRL
 au3Yv1NJR7Oy++5/feZY/y7ja4MAj6W34Y80bRAAFyRM6yH4pJ+GM7NN48rjFe+kkrvKvkwN6GE
 yczIHmDNKK5lYPoMJHTbRjwzENgJ68N7CDDHUSMKcC7b5DBkY297bK7UF5N+JU8qa7M6ym6V852
 KIRti4G40NEf1fF8F2+F5cMG8UTwgGnXQxVXaTRQgj+F/4L1zYb9QFcHs3MdqgattgeYFKAfK5W
 g4me6Cyq5nUBs8pV33QxyzL4eh+aWaY5nklMSN3DN4cSyLkgWw69++SEGKYeqkgNrW30rzZdh2U
 YGGVYs7hHD6LWAENKGJeTV6n1BLhHX61E4SLpyujkkGBSxg88n2HbhCFCXcu1Jm5Gsl6nN9MB
X-Received: by 2002:a17:90b:3fcc:b0:3b4:7cf:5e5b with SMTP id
 98e67ed59e1d1-3b8e0680c5cmr5346137a91.31.1797259102058; 
 Mon, 14 Dec 2026 06:38:22 -0800 (PST)
X-Received: by 2002:a17:90b:3fcc:b0:3b4:7cf:5e5b with SMTP id
 98e67ed59e1d1-3b8e0680c5cmr5346098a91.31.1797259101514; 
 Mon, 14 Dec 2026 06:38:21 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b92b61f468sm199630a91.11.2026.12.14.06.38.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 06:38:21 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 20:07:23 +0530
Subject: [PATCH 3/3] arm64: dts: qcom: mahua: Extend GPU SKUs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-kalambo-gpu-v1-3-9a526e4d34fc@oss.qualcomm.com>
References: <20261214-kalambo-gpu-v1-0-9a526e4d34fc@oss.qualcomm.com>
In-Reply-To: <20261214-kalambo-gpu-v1-0-9a526e4d34fc@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Jie Zhang <jie.zhang@oss.qualcomm.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259075; l=4381;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=9XS5YKAaUVWDYMxQa7IAZkOLNV1QLhb1hfFNt9XsSTo=;
 b=VwfzDzr3i4Cx1oC+gow43tDh1xufnl1bqPIB0It+4pz+E6cwHcujumAmAKb/fQJ1bKtx/cN6o
 eN6aDfkJDcFB/B9DUxLbvKD5j7pgeFdRQ7kVUKjyhEEj5HFPv0RGnx9
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfX4ortqGQwlR6H
 DnpuWRXLfY97Lq0J2yuuv45o/vgC9a2S8USClWowuqQWWA/fuZEGCd1dtxEEb6yGt1gFzJV6CQG
 kM9WvmUca6E7F73E03tTk5Pc68wu+PY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfX4sYj7pJmdVTc
 ep5PPBz7+8c9EillttI+qYRQFHLbzqoUA0V4FnSHNwjH4DD2OEqGDh57C8XOavuXyIJXpRTjFbX
 IdkTX7xUpmgUzhNCmPZh3V63WXMrFRmhaTDiSZIUFdi9GgHJPdLD0uXQAoi3Gncm3WK78AJm8L9
 efK4L6Tu/WmIFLpGNUbr4IfEDFBznR8/rGWdNFnEmsJnyYcjsXBuhFLOOshwBcr4SCCw95fF3ha
 R36i43TwB0bdouWgtxqf9Xo1MXotalGlJD8ZEvU3BLzOOLl6kav892PrqcgXPM2zWZoeK5g1wBJ
 OBIGKt9eQwJtYV30w2RFvBK7Dc6RcLJU8lGYVAZcs4SBL16fD7jAewmfahARRzK3Ujl7zYQkNAe
 BHWm3z+DctkZ0xmP2oRwqtAWwtf58l6iebRWJODiNLjzwCI808DflJezGhFof7B6gjKJrsXBrN3
 OJXskhZ9JLCKr9/0ftQ==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b1fff5f cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=bGiV2Qji107hfS1AHBYA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: pH_q0aiNJ81qEYwlBrvdTUmzmjd-JhJ8
X-Proofpoint-GUID: pH_q0aiNJ81qEYwlBrvdTUmzmjd-JhJ8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140058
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

From: Jie Zhang <jie.zhang@oss.qualcomm.com>

Extend GPU OPP table of Mahua with additional SKUs to support Kalambo
variants.

Signed-off-by: Jie Zhang <jie.zhang@oss.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/mahua.dtsi | 62 +++++++++++++++++++++++++++++--------
 1 file changed, 49 insertions(+), 13 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/mahua.dtsi b/arch/arm64/boot/dts/qcom/mahua.dtsi
index 9826ee77f12d..279919e78897 100644
--- a/arch/arm64/boot/dts/qcom/mahua.dtsi
+++ b/arch/arm64/boot/dts/qcom/mahua.dtsi
@@ -154,7 +154,7 @@ opp-310000000 {
 			opp-hz = /bits/ 64 <310000000>;
 			opp-level = <RPMH_REGULATOR_LEVEL_LOW_SVS_D1>;
 			opp-peak-kBps = <2136719>;
-			opp-supported-hw = <0xf>;
+			opp-supported-hw = <0x1ff>;
 			/* ACD is disabled */
 		};
 
@@ -162,7 +162,7 @@ opp-410000000 {
 			opp-hz = /bits/ 64 <410000000>;
 			opp-level = <RPMH_REGULATOR_LEVEL_LOW_SVS>;
 			opp-peak-kBps = <5285156>;
-			opp-supported-hw = <0xf>;
+			opp-supported-hw = <0x1ff>;
 			/* ACD is disabled */
 		};
 
@@ -170,7 +170,7 @@ opp-572000000 {
 			opp-hz = /bits/ 64 <572000000>;
 			opp-level = <RPMH_REGULATOR_LEVEL_SVS>;
 			opp-peak-kBps = <6074219>;
-			opp-supported-hw = <0xf>;
+			opp-supported-hw = <0x1ff>;
 			qcom,opp-acd-level = <0xe02d5ffd>;
 		};
 
@@ -178,7 +178,7 @@ opp-760000000 {
 			opp-hz = /bits/ 64 <760000000>;
 			opp-level = <RPMH_REGULATOR_LEVEL_SVS_L1>;
 			opp-peak-kBps = <8171875>;
-			opp-supported-hw = <0xf>;
+			opp-supported-hw = <0x1ff>;
 			qcom,opp-acd-level = <0xc0285ffd>;
 		};
 
@@ -186,31 +186,67 @@ opp-820000000 {
 			opp-hz = /bits/ 64 <820000000>;
 			opp-level = <RPMH_REGULATOR_LEVEL_SVS_L2>;
 			opp-peak-kBps = <8171875>;
-			opp-supported-hw = <0xf>;
+			opp-supported-hw = <0x1ff>;
 			qcom,opp-acd-level = <0xa82e5ffd>;
 		};
 
-		opp-915000000 {
+		opp-915000000-0 {
 			opp-hz = /bits/ 64 <915000000>;
 			opp-level = <RPMH_REGULATOR_LEVEL_NOM>;
 			opp-peak-kBps = <12449219>;
-			opp-supported-hw = <0xf>;
+			opp-supported-hw = <0xff>;
 			qcom,opp-acd-level = <0x882c5ffd>;
 		};
 
-		opp-1070000000 {
+		/* Only applicable for SKUs which has 915MHz as Fmax */
+		opp-915000000-1 {
+			opp-hz = /bits/ 64 <915000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_NOM>;
+			opp-peak-kBps = <18597657>;
+			opp-supported-hw = <0x100>;
+			qcom,opp-acd-level = <0x882c5ffd>;
+		};
+
+		/* Only applicable for SKUs which has 960MHz as Fmax */
+		opp-960000000 {
+			opp-hz = /bits/ 64 <960000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_NOM_L1>;
+			opp-peak-kBps = <18597657>;
+			opp-supported-hw = <0x80>;
+			qcom,opp-acd-level = <0xa82a5ffd>;
+		};
+
+		opp-1070000000-0 {
 			opp-hz = /bits/ 64 <1070000000>;
 			opp-level = <RPMH_REGULATOR_LEVEL_NOM_L1>;
 			opp-peak-kBps = <12449219>;
-			opp-supported-hw = <0xf>;
+			opp-supported-hw = <0x3f>;
 			qcom,opp-acd-level = <0xa82a5ffd>;
 		};
 
-		opp-1185000000 {
+		/* Only applicable for SKUs which has 1070MHz as Fmax */
+		opp-1070000000-1 {
+			opp-hz = /bits/ 64 <1070000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_NOM_L1>;
+			opp-peak-kBps = <18597657>;
+			opp-supported-hw = <0x40>;
+			qcom,opp-acd-level = <0xa82a5ffd>;
+		};
+
+		opp-1185000000-0 {
 			opp-hz = /bits/ 64 <1185000000>;
 			opp-level = <RPMH_REGULATOR_LEVEL_TURBO>;
 			opp-peak-kBps = <14398438>;
-			opp-supported-hw = <0xf>;
+			opp-supported-hw = <0x1f>;
+			qcom,opp-acd-level = <0x882a5ffd>;
+		};
+
+		/* Only applicable for SKUs which has 1185MHz as Fmax */
+		opp-1185000000-1 {
+			opp-hz = /bits/ 64 <1185000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_TURBO>;
+			opp-peak-kBps = <18597657>;
+			opp-supported-hw = <0x20>;
 			qcom,opp-acd-level = <0x882a5ffd>;
 		};
 
@@ -218,7 +254,7 @@ opp-1350000000-0 {
 			opp-hz = /bits/ 64 <1350000000>;
 			opp-level = <RPMH_REGULATOR_LEVEL_TURBO_L1>;
 			opp-peak-kBps = <16500000>;
-			opp-supported-hw = <0x7>;
+			opp-supported-hw = <0x17>;
 			qcom,opp-acd-level = <0x882a5ffd>;
 		};
 
@@ -235,7 +271,7 @@ opp-1550000000 {
 			opp-hz = /bits/ 64 <1550000000>;
 			opp-level = <RPMH_REGULATOR_LEVEL_TURBO_L3>;
 			opp-peak-kBps = <18597657>;
-			opp-supported-hw = <0x7>;
+			opp-supported-hw = <0x17>;
 			qcom,opp-acd-level = <0x88295ffd>;
 		};
 

-- 
2.55.0

