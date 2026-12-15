Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D97D5606A337
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:34:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MA3HNgEr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FZgqGBIL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4608C10FF0A;
	Tue, 15 Dec 2026 13:34:15 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8DCFD10FF06
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:34:04 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFD1WH3866891
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:34:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 RzZi+eocWh/5sxmPfEeOGu5WFgo1YsSshTnO7yPTvbA=; b=MA3HNgErsAoOs4Tw
 84x5S/ZCHRlpvPx+r8pigJjUO45PwDjtxcN/X9NTQtS9NfDrTfbc9RuBZslQIMMC
 MqKajXEwq4S0ye5qFp9usLalo94BEy9ggMFnZSqV9de73aYAeCYFiCZ+3eNFoRsa
 MW5ZUpey6odnXw5qJ25Ywgsu2PW5egs4bojlp6H7vTvJ4Yy6b7r8JcQf4BdjtPNV
 vIOu+wLkoK7M1yGn/u+ipwTRICQWpS783mdRSEortR+GooqepMZdVOEtgdwhlkKe
 /Xck/5a0AiFMMJo2FPoRhj0uXSTdAuQ/rXS7Fq66xbpqkFQ4bGr8n9A3yc8C30py
 +nnfBg==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com
 [209.85.210.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0a2qj-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:34:03 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id
 d2e1a72fcca58-8dfc23cde93so670030b3a.0
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 05:34:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797341643; x=1797946443;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RzZi+eocWh/5sxmPfEeOGu5WFgo1YsSshTnO7yPTvbA=;
 b=FZgqGBILWm+Yj8GwMfFIKGSxFeUJ3tRe8F6pV5PctX/Uxpkx4Cy8Kcf+U/2OL/x7tS
 cFRnxaiH312t8MqMcgxXHXmQGma2jbp9Hnn4xyFFBQ0yltTt5Aek5GfyWtmOsl0fDSCc
 f04I5L769RrqbucuftEPOPBWCG6cZl96tJbRBtipDCYa9bGcACWgk9O29jZfNAk+Gs5P
 46DnHctpbp1iCC4vLTORf4oTJ3Bbg0myg7hZviGoS2evbes19s8oziLcooNcJpegsMXJ
 juLulwb+FlVouAZaiGbHK/xmav2FZSzGUVUfT3nnSVKkSFJ6Yc2OPXQh4mB89VDHskxD
 vApA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797341643; x=1797946443;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=RzZi+eocWh/5sxmPfEeOGu5WFgo1YsSshTnO7yPTvbA=;
 b=y+5EyRKKShIYzhHgbXcVVH9WX3jThgH1G9nbdlCfyOsNjOZX6DwNr5AVxZxjb4p62g
 iuBk6lD2ubJ+f930NEJqP2gx0GZ+YPt32+/lCV42R9S7VacjOVy4nZRoJOnv8sWl0nWK
 mq5cSZaI9FEVFVRgRkOBTbDuuDhpbdLNl7jWHffY0tCejC54YRhrlaffayuMX6kt8YG4
 yUtaZjwBMsmDXdMIoRU4hUAVCQus2mKT7jNl7Qik40bL4eY/x7TGMBqfKp+sk9pmVfm2
 bHPYHlxoEslXDcqoFwqelszw6wR5EoFnTALG946VOydbeMJ5q/p0i8oBrxHtGexyeD++
 Vsig==
X-Forwarded-Encrypted: i=1;
 AL+hErGDQBQz6BkWhOLGLsO3DppJuin9mqtzEzbdSOZ59/GsFsD+HUKJuINEAwzK5bBhFcroEParUoPpElE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFLDVdE2H4qJKCotmfO8XtgnbY7kLD5UXthQaRuriFULZ5gKpxQ
 wTpUu0Y39W+Z3irJXCvWg0hNeuxFMYbPh3Yt5K/KVhVOQ1dqGb6ZZemsWf0ybVtiBrUZI2U8pGn
 GNxv1x6/FwBTJLn7fo9IAfInTvpCvDy3hRfE2bHLlAEy53ruHWfiKzxo4bnGMUTNv33EvvUQ=
X-Gm-Gg: AZFdTZdS1BnKbK4r4m16HC1GlALGo81/CemQwQ2QBc5z1a/o4Zwa3BE7imPOI7wus4o
 X5VuJXGDtl+az387hO8dWGvFJUtSY5DVeNyKip1ABWmUYYdmpStFF8xo0A7bvUgk9wUzQ5kvj6u
 SmWfYenWos7NCH9MEaFPiHtYJnZURjuSic6fJAWr+wAu5uGiA5tbSFk6lKLi4QoB0tsQqu4AqfH
 zvu1eVbN5z57iCWo2g9jzHsP38CvUN4t1XcKDNIZGxzbToPv56DQsfk5ZayMvI2WqlX6aCuD9R+
 HMxpdDi0QI258MTWU+RdE3iGa3TiGgExNEPUUMOT0AYSd79U/n9OroXh8KHjEiAm7Ait2MAxalY
 6WTqfLoXi8IvxnqKmHmY+2L0Raso5KujxbM4307SPAO+l+RVVS7qqLAimpCYiKFsPdwgi3hRtKA
 ==
X-Received: by 2002:a05:6a00:340c:b0:8e4:7dfe:b533 with SMTP id
 d2e1a72fcca58-8e9ec05cd84mr7849247b3a.58.1797341643173; 
 Tue, 15 Dec 2026 05:34:03 -0800 (PST)
X-Received: by 2002:a05:6a00:340c:b0:8e4:7dfe:b533 with SMTP id
 d2e1a72fcca58-8e9ec05cd84mr7849191b3a.58.1797341642648; 
 Tue, 15 Dec 2026 05:34:02 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.33.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 05:34:02 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:00:35 +0530
Subject: [PATCH v2 10/17] dt-bindings: display/msm: Document A845 GPU and GMU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-hawi-gpu-v2-10-25da554ab8bb@oss.qualcomm.com>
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
 Bhaskar Reddy Valluru <bvalluru@qti.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=3018;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=gBiszdhARCZbyjRfNXLBljcupGb2eHpzcNWvkvvVr8I=;
 b=yuz+517HUZ7nBdrvv+2rtfCHt5NVPf8ZPHuDBroci1sddwg/mmc/W1c2SfuGSMxTpF13K7ZZ4
 y1eX60eQRYQAgXfdEarpaaGD2kkhNNeoIDw0LSZQS2hNvPs1f/zDKXg
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfXzzS6FNxc8PPZ
 k0JNStmiTvyFC8igACYZ9F57cNatsdoIKfzj+RiNAlg8Fb8vRGceM7ELNq2UBzQyrb0wkpkTumd
 ZQTrxJPS4mC2WCDQh3BzEPAjeVHwxJV6VXK142p/9LrZWv3YTrpWFNRRJBAM2VGhK3UMvENydKE
 RMjnPBdXSuvWqKTamWaOf/dg2gCQu5mYJVHrKV5+qOoO4L0lN77nGb/ya4Nh/9BGKHct0nVfUsD
 K5sE8T9Uy+067jk/7CKUsMGv4IKHW1tBovfedzeGZVbpr0rYRRPpfMC9vFlxl+wwUVNsQi7jvx6
 4tHBWeQFQtzMx2TkUuvB2hYdCF48EwlS+tYrCoQGwN/QO+8OXUD9tykE8mbr6qIBl4HMYT99hL2
 2QtZH5CbljR36ZpH1ZAEJR3Q1yEX+mboTD7g+zTtq74nBb6mkxW+iUV8aPSSLO+U3Am4H+IHt8m
 sb50tvTDydQv2qATncQ==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b2141cb cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=a9CL6ynMyDAoyjswVbAA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX6xan6Fhsa51w
 N/Jz4t8rl0qB/bwvqKYYfv9kOhAGl3demDjnHHOZZAyw3AfDqvGJlSR4B+iOMFp+DK/DdeCDKyf
 g5rnhUoXPXEHui1QmSelVc+iu6mDGD8=
X-Proofpoint-ORIG-GUID: rYmGnNeYRHH0MgE3z5izGY2Pj3XRsXmf
X-Proofpoint-GUID: rYmGnNeYRHH0MgE3z5izGY2Pj3XRsXmf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150053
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

From: Bhaskar Reddy Valluru <bvalluru@qti.qualcomm.com>

Adreno 845 GPU is present in the Maili SoC which is very similar to the
A850 GPU, except the MALU block. So it has the same GMU clock list as
A850, but doesn't have the MALU power domain. Document this GPU and its
GMU.

Signed-off-by: Bhaskar Reddy Valluru <bvalluru@qti.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 .../devicetree/bindings/display/msm/gmu.yaml       | 37 ++++++++++++++++++++++
 .../devicetree/bindings/display/msm/gpu.yaml       |  2 ++
 2 files changed, 39 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/msm/gmu.yaml b/Documentation/devicetree/bindings/display/msm/gmu.yaml
index 12d9e959bb7d..b0f188dc7c5b 100644
--- a/Documentation/devicetree/bindings/display/msm/gmu.yaml
+++ b/Documentation/devicetree/bindings/display/msm/gmu.yaml
@@ -402,6 +402,42 @@ allOf:
             - const: memnoc
             - const: hub
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,adreno-gmu-845.0
+    then:
+      properties:
+        reg:
+          items:
+            - description: Core GMU registers
+        reg-names:
+          items:
+            - const: gmu
+        clocks:
+          items:
+            - description: GPU AHB clock
+            - description: GMU clock
+            - description: GPU CX clock
+            - description: GMU HUB clock
+            - description: GPU SMMU vote clock
+            - description: GPU MXG AHB clock
+        clock-names:
+          items:
+            - const: ahb
+            - const: gmu
+            - const: cxo
+            - const: hub
+            - const: smmu_vote
+            - const: mxg_ahb
+        power-domains:
+          minItems: 3
+          maxItems: 3
+        power-domain-names:
+          minItems: 3
+          maxItems: 3
+
   - if:
       properties:
         compatible:
@@ -442,6 +478,7 @@ allOf:
           compatible:
             contains:
               enum:
+                - qcom,adreno-gmu-845.0
                 - qcom,adreno-gmu-850.1
     then:
       properties:
diff --git a/Documentation/devicetree/bindings/display/msm/gpu.yaml b/Documentation/devicetree/bindings/display/msm/gpu.yaml
index b6651ac84897..d5ac2774da24 100644
--- a/Documentation/devicetree/bindings/display/msm/gpu.yaml
+++ b/Documentation/devicetree/bindings/display/msm/gpu.yaml
@@ -414,6 +414,7 @@ allOf:
           contains:
             enum:
               - qcom,adreno-44010000
+              - qcom,adreno-44041400
               - qcom,adreno-44050001
               - qcom,adreno-44050a01
               - qcom,adreno-44051401
@@ -454,6 +455,7 @@ allOf:
               - qcom,adreno-43051401
               - qcom,adreno-43051701
               - qcom,adreno-44010000
+              - qcom,adreno-44041400
               - qcom,adreno-44050001
               - qcom,adreno-44050a01
               - qcom,adreno-44051401

-- 
2.55.0

