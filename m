Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C04E606A684
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 04:57:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TP+DY0pf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T5WQKTJN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A989110EB56;
	Thu, 31 Dec 2026 04:57:41 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 281EA10E89C
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 04:57:24 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BV26fYS4012970
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 04:57:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 YEZLZVZI3QLWse1BZI0ycq4r1ZCSE/hjY+qCq+OlKQ8=; b=TP+DY0pfLyqoCinA
 oHuqUI/YY1VxmQvpddhwQjhZrtuppM8xSuYy6Gr9Dh9m91OZjujaMI7d+qB6Xh1e
 xJww5EXQ2ImFirjikGEquriFpwhgHI2NkU64pOGIboS6cpE5gh7kUBfVHlpSqVMN
 c3AvlHhfW9W+jjha8jvZhsvkwh81gamoj74+NE0C2RO/qobBjdWsyKw7QXN5gCcl
 /TEKSJgXzN6+iHhMeSiCA4QKKnJ+3iKjHoJLw99umjjmQK27acwYr+cqdAtC4wnW
 JNeP+rnpeP2iVN/yRlngrdRUw5veY5PCUArA6wncYFPe6vQZ6wScB0nxiVN9ooWG
 cnj9BA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvsa43rsa-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 04:57:23 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id
 98e67ed59e1d1-3bc7656575bso4183338a91.1
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 20:57:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798693042; x=1799297842;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YEZLZVZI3QLWse1BZI0ycq4r1ZCSE/hjY+qCq+OlKQ8=;
 b=T5WQKTJNIvMl2lRro6hAhRuQZzsB1Q8sasrB4iuZjMS3abb2bxqug5n2rtdkIkAXE5
 UTN+FelDbzZfB2rxoR2AYFjNwtkpRgbL8Q25E7qsEiZzUvH4rQT0HCmeU/7SN5adE128
 T0REpC/fW+YBzrGoujz02pX9MvGH4cFOuns85NNtYrksGouNi98a6mYtlxvFv1ImpYCy
 5qnOkbbB4dX9eyPOFHG+vMaVgoFqerwRBVGx/QZ5Zpg53Jt+E/mIst49h5QG6+daAEAe
 DeJ8YQz9fgNZgJ3RdvAlbFKa5Y0t3JWICXQmrpFksqBDhJJ1O8OzFCKZoBEb9hKCj14Y
 xo1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798693042; x=1799297842;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=YEZLZVZI3QLWse1BZI0ycq4r1ZCSE/hjY+qCq+OlKQ8=;
 b=iMqM0Q/R4NmdRCPAtoNoSHYZIOu0GukLyvdYTbKSR8eBSAN3F21cXqP55YOlnqC85O
 TToNb8LMMoHOowJyJONzS2tcRwz1swtdmP/k18BWNtzjecrJL9toWw7Y+Zayf6kK3u6X
 eiTedx6pAqld8i+py+moSBMlAq7xVVXMZTflV95aWrw1J06g4EZuN9Rodd3KZATcIU+y
 m14BcgEFcbFrYbTCjB3DcTRjW+OpeCyVOWFTZYMeXF0nQWKRfHHfJa7ADCyAB6Bt/y80
 PkkRTiuEr8bN3NahF6kbkQa6XkIpwKOYekT/XRzheFBeoYIGuGTSDMXOj4b8Vey2eHgs
 NScA==
X-Forwarded-Encrypted: i=1;
 AL+hErGR5QICm6h+d8eiORAqMi+ox1v0My8BumSJ1g/dgtTm69crjn3cas+O274qxHMHtF/zH3cocfJqNRo=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFs47l5C/XCAd8N1YyhQglN5R/QQvEc0Qsu4TSfpaTCwbGL9ndO
 IBZuOseTJCDtggQiWK9VXYs3vP0Ahp8Iu/V8ywWMhY+8qm4oZhcf5cYjYWHJJd9YDKDhtaqj5he
 tJAPMtvb2vFE2ZCCn7vzo5tg6HkQWPb7ZMlUW23myTV1TqwSB7zkTKHGZ98nydoY40itlKIM=
X-Gm-Gg: AZFdTZd1rgMIA8coYWsN8b5owqK3HqvRqY/2trg6ePi/gz15w/O1t+Jlfdms5QaLudq
 eK6DIdcmwfQyoOBEg+zKmrtWyeMkh+cTKZLtjifTD1F8zEpAchN+zBUceALG9zzd7hLRwZirwUK
 NEO4BGJRepMs3g/W5X4Mash78/UaGG8zXtz/TytippkSE3YS75vRtArAYMBT3H0A7HqcLRqlb6y
 XPBvWnd7gI26j3fNvbgy/1JxIQUGmF9q3mgOCSLQAYZC7BLDQ48rLoyRt9Ey+X6lj0GmjHrPI62
 l6h+LWSRCrW1sEWLZ+DS02qS8zXC1KSZtJziYRU+c9VvlsBf1O6xyky37ffQZtIsmDgNcuu+2c/
 64/FnYPAPHg4b3H4YeGSXaqKLurau7WR1liSafkyhmqgye2/cYkPKfrE+Etm5wiT4h4+gg7Ay40
 yyJVLL3sme
X-Received: by 2002:a17:90b:52cc:b0:3bb:74d4:63fe with SMTP id
 98e67ed59e1d1-3bbbbad09b3mr23237212a91.62.1798693041993; 
 Wed, 30 Dec 2026 20:57:21 -0800 (PST)
X-Received: by 2002:a17:90b:52cc:b0:3bb:74d4:63fe with SMTP id
 98e67ed59e1d1-3bbbbad09b3mr23237188a91.62.1798693041568; 
 Wed, 30 Dec 2026 20:57:21 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bc28525b77sm15942909a91.2.2026.12.30.20.57.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 20:57:21 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 10:26:28 +0530
Subject: [PATCH 06/10] dt-bindings: display/msm: Document Adreno a735 GPU
 and GMU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-nord-gpu-2-v1-6-e21650131973@oss.qualcomm.com>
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
 Shivam Rawat <shivrawa@qti.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798692990; l=1952;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=/2ydUWxR7N/+g9TpKfyKMW4JLUaQgJwughwfAnq+3TM=;
 b=9sadjJYKiSByUS6BIfPd5send+KZF531iAkBHSo1EVrIS+YP2AVz6O5ReFI3GxN3SnQPatLV3
 C4hnZmOdrA0AhTpsae41DYusZ+oHSY/IaAfunQYDBBD07zJjMb/dsmr
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfX2b9VF2/30Rhs
 mDaw+Tark+5LW36JLrs+bZTTgcN7EI8Vd1k8Y3jQlL/jAGitSmWAQvAqlzQ8aUpj9W1pRLGNywf
 A+K0yl2Ipzo8goiPwdkVC8M3cUMSflNBYpf7MyvA9XEPPdlBNd0yrTtzMwlx9ltXy6o5rmXJqXU
 frH58l8Pw0/lut4BpPz4Skng/8byjeMKXmZ2AFk+XppZvdaD5sByhyTs6Ox7Z6x/51GtjZuf251
 RCcOVmDLZQkkdTMNKNYKK7gZYMGAhWDtjZzSCRUnX1jDub+sHqsxBMS8DoB6dlG29zXdjPiuQFX
 gsILPZ4OpJsdSLOGbBd8oVwjurLatviGaAhHrs3WOgif7fdZVUJCRpOHRYpZMN6+iXLHG5YuYuC
 +ComxLDyPTDIz45+MxH6vbQ43HqzR4AsR2H3JIMT7Q83HWjh6wsE7OLGGw6+x4kpTnnmtcQOlRR
 PKBor2K5j4GHtF4fh8w==
X-Proofpoint-ORIG-GUID: nB5xA7r9UmirD13Y4MNA2Fh7yKVpgHo1
X-Authority-Analysis: v=2.4 cv=GN2dgeNK c=1 sm=1 tr=0 ts=6b35e0b3 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=RKY47XI1zMLZdt3AztIA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfX7aVMo6L42Wpx
 RTQSYuEbO0T0X2A/dlSZyjfx0nok3B9UpD1z5tp6wTA+74V0HWDm42SVQ3f60KS8nua0Xv9SlyK
 rmdgGG+9C3l0W/ajwGia48kw7AFbiBo=
X-Proofpoint-GUID: nB5xA7r9UmirD13Y4MNA2Fh7yKVpgHo1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 clxscore=1015 spamscore=0 phishscore=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310019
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

From: Shivam Rawat <shivrawa@qti.qualcomm.com>

Adreno 735 is the second GPU in the Qualcomm Nord SoC and belongs to the
A7xx Gen2 family. Its GMU has the same registers and clocks as the
Adreno 753 one.

Document the qcom,adreno-43030e01 GPU compatible and extend the
qcom,adreno-gmu-753.1 constraint block to also cover
qcom,adreno-gmu-735.1.

Signed-off-by: Shivam Rawat <shivrawa@qti.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/display/msm/gmu.yaml | 5 ++++-
 Documentation/devicetree/bindings/display/msm/gpu.yaml | 1 +
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/display/msm/gmu.yaml b/Documentation/devicetree/bindings/display/msm/gmu.yaml
index 8e040e654876..9f5423fe3381 100644
--- a/Documentation/devicetree/bindings/display/msm/gmu.yaml
+++ b/Documentation/devicetree/bindings/display/msm/gmu.yaml
@@ -305,7 +305,9 @@ allOf:
       properties:
         compatible:
           contains:
-            const: qcom,adreno-gmu-753.1
+            enum:
+              - qcom,adreno-gmu-735.1
+              - qcom,adreno-gmu-753.1
     then:
       properties:
         reg:
@@ -334,6 +336,7 @@ allOf:
             - const: axi
             - const: memnoc
             - const: hub
+
   - if:
       properties:
         compatible:
diff --git a/Documentation/devicetree/bindings/display/msm/gpu.yaml b/Documentation/devicetree/bindings/display/msm/gpu.yaml
index 3c90a09febe7..b75d8df2bf34 100644
--- a/Documentation/devicetree/bindings/display/msm/gpu.yaml
+++ b/Documentation/devicetree/bindings/display/msm/gpu.yaml
@@ -448,6 +448,7 @@ allOf:
               - qcom,adreno-730.1
               - qcom,adreno-43020100
               - qcom,adreno-43030c00
+              - qcom,adreno-43030e01
               - qcom,adreno-43050a01
               - qcom,adreno-43050c01
               - qcom,adreno-43051401

-- 
2.55.0

