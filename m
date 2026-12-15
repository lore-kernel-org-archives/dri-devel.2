Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9298D606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:34:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=huQVeUsB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E5H0sjO1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EADCE10FF0E;
	Tue, 15 Dec 2026 13:34:06 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4650110FF09
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:33:55 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFD1a7g867021
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:33:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 vGEyhegJEoZEMurV2EI087u5aw/+R0fQWRCoH35akrQ=; b=huQVeUsBALPmME0F
 TEtjwPSE67XvACgbZVKLDo4E+sHy8m0F0swCdLTeiNM6Yz8RIVmX6+hZafQoPO6c
 GeGYMPeR+HjMSw8Eage51/1t8EOGCBAk5c2oIWTnYaX6oJ+dQtnOU4Ih27sJDL/1
 RWKoMwuh/7gQnE8luWDG1bd9hsVOS36aGlkIOW4OrSZQ4WnTYsKRZT3HZxgURZ6v
 yoxu6yIY333UBXqUvd+nsJAsw7qPR7gd7ZGykXvZDhsMArx/mZoafsDEoz9z4NfV
 zi4+ONGkgfjrg6PRU4niDdwyx48vX3h5QkPEMf3Q8RW5GZKHJO+aMCe2FMun3pE6
 PcZRYw==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com
 [209.85.210.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0a2px-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:33:54 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id
 d2e1a72fcca58-8e3cce972adso1102985b3a.0
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 05:33:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797341634; x=1797946434;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vGEyhegJEoZEMurV2EI087u5aw/+R0fQWRCoH35akrQ=;
 b=E5H0sjO1yXwHBRxjdVsSmglLajLKDWVNoZk2P5Fx4mmpAOJf13Wf1JoHwzZrCi8OKk
 /DkfkeN+HqPmRNBUsLUnD3dHGcthAHIFBE1sUtqH8vU36zkFyoprUTbPFZ9qMCIgTbRL
 dUFXAFDZSVpdCyDHdomi4ExA4uWIVTEgwA/hILgS1Iy0WCkngKN2+R8g7yavO6JQX4Rk
 XPcWlTDJnPI3B7B/ZgMWxp/+JQC54ub8dWfio+Q4kZjBT+U1TIWB3CfzR+7D8xzX25Bq
 sW6wpNOGB0JgNe7+UN8h3a5NJYJqh0XkQNi21XRK4tbxU4MRbCe2LqpaKov85zGJzdY2
 WV6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797341634; x=1797946434;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vGEyhegJEoZEMurV2EI087u5aw/+R0fQWRCoH35akrQ=;
 b=RLYJAIJ5rfWP+4AYcJl9+GWtysrtkfXcsnMxhsme/xnKOzc+VZFlZ9ymyCtkHn34iD
 HcOrJyh6CKnh7HzKhBG3HjfEVLoIVonBSCcyB2AHrGfSxeT9rDYV1Zpx0bpd86ZNIr8M
 hESLRYZsnHeDoubc19lpCaEY9tqpE/vmmMMEcAjopvmKNI544NOSb+9qxA+c1SHrpXAx
 S5ZBiRR4G3FLstVIG3SSZzdLBLRMs73WwWKas4Nyh1D5IFEczmcH5+BOA7/HX31RHZQH
 yVueQII9bFSr2xU6AwNrqsu6mR7RgI1Xfbk5XhK7ctQH0rHgJhxJhq4AEgYkLTLVCvUQ
 jL0g==
X-Forwarded-Encrypted: i=1;
 AL+hErHa7WLZueYfUPFcwSZsmCD5j5fJbiJsDuffnE95jkHNmrCBxccVYQjaG0z4oYtyEE4kdKUFsUIvOmU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE+RovqIR/+PHAFznXYkaL0nmRt0TorjbHdmFSnGjwKJ/kTrl/I
 47azj3gRPs1J+bW9Vj0TxEqLkD0hyryhzPmZlauFY03zG6UWd+bW28p4jBDUp6hkrMTaBADDUxA
 hRE9pPKCOBjylat4AzwA7g+IJxRg7CHHuaQ+IW2UQu1SmaDDEby/U2rY3+DupE9REUPg2BJw=
X-Gm-Gg: AZFdTZdfre6bWVLAGMn7HfJnFBwseFWJo3ELIFrfzJX9kIeSiSsRLu9Bo+CRmIWciDo
 TK/rOrN/0eVV6F60GG/AN14FofTlQwyyAEbGnEgB/81hBmE9DatSNeLhmLPZX8WxGMoXUiaX5Lv
 h94OIGCvcpg3wDZgFz8wqqswVKZaZLUiszaRQB4Bl4H6X07Yo57IUDw1DKPdEa3UsLomcz5f/gq
 5WNWdT+7tSC4FmCl5dFGszeSAkv0qpcH80P1ao9MHl8+LbPJa2P6aKlQX0lYazTkkQJ0tORlGw6
 HpfsIv0du9jMTOertMLb46p6ek7PSn5ZlToi1VFEsR6Kt6WsuC+53A9yCYOyVVpQjgygkYNI56p
 8w9lZzbTOxzys3RfXOkoDPjdqFaLMHu1LbBWtbA+dIfiHJ7RYhjEmvKoWvokjx9ydi0qCx2O3Rg
 ==
X-Received: by 2002:a05:6a00:1301:b0:8e9:3df2:d542 with SMTP id
 d2e1a72fcca58-8e9e9fe7a60mr8360373b3a.14.1797341634059; 
 Tue, 15 Dec 2026 05:33:54 -0800 (PST)
X-Received: by 2002:a05:6a00:1301:b0:8e9:3df2:d542 with SMTP id
 d2e1a72fcca58-8e9e9fe7a60mr8360333b3a.14.1797341633524; 
 Tue, 15 Dec 2026 05:33:53 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.33.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 05:33:53 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:00:34 +0530
Subject: [PATCH v2 09/17] dt-bindings: display/msm: Document A850 GPU and GMU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-hawi-gpu-v2-9-25da554ab8bb@oss.qualcomm.com>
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
 Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=3722;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=Lr7xCrAgusSvbjbdxz3GsvSFDzwFCnxQ98vUCjHXhPU=;
 b=eBYCirgtqrcveKSIQ5JE+Dee8NimawkjF3fdv9SwJyI1XzTWxWd9JD4KTSWJTOTiQdrDQVipd
 Kx112A8PBNSBNIxw92DKaSmIfky3Ax8UE7AR6pYg7T/74c7j5rz/wEg
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfXylS2IkKgey6k
 IaPWu2ANYVCJJAd1yQL0ZCg4R9pLOoqxpmy/+lWR8AWr1oyEBW1i1ksYavUA5vFmdmzYm+9Kvoo
 Wr/Gw0g7TFIaD1F4eTJV4sI4dJKCHrJfZ4GTnaV9TaJ8yOKQs66io9ETZg9m7I5jaYIPMRjRxQq
 mMZ3sfXmCvtRjhNOQ+6Pv03Cvf0SLpYW9CIWY1Zyy1GQXf7dO/gNbqsByuFpD3CuxRufvMZ2YwA
 EoUVTmps8AluuNzYhFeIEjje/9B2JT+VoKKOc9rz0gKm9yIoVL9bhahYimZhH5+e4O1osBAs1JR
 iRDLmWZY7xe++gfTNCF/FcpXirRpgZWXRvbfhxfjbqNsw7mNzH7AAYXqnsrKXw3VDr2M4GhHlre
 dLgylU3SeOGyG19bX2BDep2F/0hunl5IfC4jAS9Cbs29bPiuQRdUCUSJdFvrSPTBiu+W4jxGodo
 f8BshXm8cDll37OmPaQ==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b2141c2 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=Q1FVK0DD5nmWnbWbGa0A:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX3TOZvSNT1sr4
 puRk9ihARCsnpuvZe5EPZutrC9SrjuUkyp8g7mRREg9f/ZN13QgY8O+NqB4OuOrfVyVYeEwxTYD
 7XXk+GOAcUXX6EchY+LpL8X6EM5G9+8=
X-Proofpoint-ORIG-GUID: PLLx3jWYpZX0lJ0YQ3Dallq82OLVR9qb
X-Proofpoint-GUID: PLLx3jWYpZX0lJ0YQ3Dallq82OLVR9qb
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

Adreno A850 GPU found in Hawi SoC belongs to the A8x family and is
the successor to A840. Like A840, its clocks are described in the GMU
node and it has the following power related updates:
  1. GMU is now powered via a dedicated GDSC connected to MxG rail
  2. An additional power rail called Bx
  3. New MALU GDSC which is managed by firmware, except in case of GPU
  recovery

Describe this GPU/GMU along with the new compatible strings along with
the new MALU and MXG power domains. Bx rail is completely managed by GMU,
so it is not exposed to Linux.

Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 .../devicetree/bindings/display/msm/gmu.yaml       | 54 ++++++++++++++++++++++
 .../devicetree/bindings/display/msm/gpu.yaml       |  2 +
 2 files changed, 56 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/msm/gmu.yaml b/Documentation/devicetree/bindings/display/msm/gmu.yaml
index 8e040e654876..12d9e959bb7d 100644
--- a/Documentation/devicetree/bindings/display/msm/gmu.yaml
+++ b/Documentation/devicetree/bindings/display/msm/gmu.yaml
@@ -55,14 +55,20 @@ properties:
       - const: gmu
 
   power-domains:
+    minItems: 2
     items:
       - description: CX power domain
       - description: GX power domain
+      - description: MXG power domain
+      - description: MALU power domain
 
   power-domain-names:
+    minItems: 2
     items:
       - const: cx
       - const: gx
+      - const: mxg
+      - const: malu
 
   iommus:
     maxItems: 1
@@ -396,6 +402,54 @@ allOf:
             - const: memnoc
             - const: hub
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,adreno-gmu-850.1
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
+          minItems: 4
+        power-domain-names:
+          minItems: 4
+
+  - if:
+      not:
+        properties:
+          compatible:
+            contains:
+              enum:
+                - qcom,adreno-gmu-850.1
+    then:
+      properties:
+        power-domains:
+          maxItems: 2
+        power-domain-names:
+          maxItems: 2
+
   - if:
       properties:
         compatible:
diff --git a/Documentation/devicetree/bindings/display/msm/gpu.yaml b/Documentation/devicetree/bindings/display/msm/gpu.yaml
index 3c90a09febe7..b6651ac84897 100644
--- a/Documentation/devicetree/bindings/display/msm/gpu.yaml
+++ b/Documentation/devicetree/bindings/display/msm/gpu.yaml
@@ -416,6 +416,7 @@ allOf:
               - qcom,adreno-44010000
               - qcom,adreno-44050001
               - qcom,adreno-44050a01
+              - qcom,adreno-44051401
               - qcom,adreno-44070001
     then:
       properties:
@@ -455,6 +456,7 @@ allOf:
               - qcom,adreno-44010000
               - qcom,adreno-44050001
               - qcom,adreno-44050a01
+              - qcom,adreno-44051401
               - qcom,adreno-44060000
               - qcom,adreno-44070001
 

-- 
2.55.0

