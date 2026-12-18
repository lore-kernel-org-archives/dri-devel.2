Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDFEB60A2610
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:07:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RhWg2NMT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Su1VQZaA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1DED410F29C;
	Fri, 18 Dec 2026 23:07:18 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4627B10F284
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:06:52 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIJQkZf2144357
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:06:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 6ERSwS0ygOhlN/8CU+PQ+w9fBv6oWGOKJnC7iyVrqyI=; b=RhWg2NMTLYtBB4RU
 lRgQhvWC66OidDjV0AK7RLB+OHEcucyODVIANWxirBHSoSwxX45eCztmeLnWM91T
 Qx8R5jkP64uvCkkZqzkYa2WC8XND9LJXk7mYKXh4D7U2idkiAKSYP9+z5/MNytYh
 ikDamqYAM5SaCBxttyk6DtMZ5Xh91d+hXkdBp6fwSbZ4dRw1FDhva1Ye6b0Xwkoy
 APHXRlJfSfeuUgy17+zfK1DHbjPiXGYVCDCaGra/qJyHdA+6ypFJJk4+ofS3HkLU
 NQ8w6Lkwt88B5HwCWmvhA5CHP4agV+QH5o7hfqHgH1GH0I1qS00L7dwL3LxttD93
 7/IJCg==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn7ve1esd-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:06:51 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id
 6a1803df08f44-923e8c7d8ebso30258276d6.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 15:06:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797635211; x=1798240011;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6ERSwS0ygOhlN/8CU+PQ+w9fBv6oWGOKJnC7iyVrqyI=;
 b=Su1VQZaAIjsA+Tkv49JJmS//U7xfHVR3D6ZiXQkCp4v83OMh7ToIdNVLrcEtWDepvj
 zq6cURY2wCjpBMRd2mDMwdrqlqKL1KtZfefTsot7WfZNGaSI86zEtVLrvocNZrAXVfqZ
 ZF//fJCnCApF+1ZAKNZusGXLWPaJKxLY54Q42+qoXo9pO9S9EUiPpOlG87iBGRlZoreJ
 1EUb0RDA/+IUx9S46rreRwSrbchno+HTVLRSdovmTKypBIJWWVsfbELl0ehKI0wwUA05
 KWmk1uZ2JkRM2oGQrpo9olVSUCHLSpG2PuShkIXrwhT2z8Q8iqyBWY3CwKvGBwslMLOk
 Fgug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797635211; x=1798240011;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=6ERSwS0ygOhlN/8CU+PQ+w9fBv6oWGOKJnC7iyVrqyI=;
 b=X+zDgj5wDbQKY6iAdEY2f+tZaMP6rHS23csHHoI1G/02AU9QB4L5O0Y5ZRjcSayASx
 OMaHcJjZgOj2W4ZqSjvgOsm08DqFW43NXmu2MD3z9LQbHz5jWJvwMicS8danQm4jYSPJ
 M+LDP+3+mVra8iobhd7wKNfHN6wybKdzIcZp+XcuKCd1ddepPy8eHmlfyDznvN5wzq7o
 E7A/ZGrMlDjGQBxNF6eAxkYIB8eTx0o7UfQWEKh/hBEGmNe6wnqP1P6Uu7TOi9WNJ8yD
 F+WxoIWaxFSHDvkkb7Yyzt0v3uwOtXL2ElGH+xhgFrhwJZZoiYZsCixYCfRZMY39+Sr6
 QATQ==
X-Forwarded-Encrypted: i=1;
 AL+hErH/rsbVWmvW+Z5RfXwkWGvrB2YbOMkpu8awQ+EUQ4FzOFjOIgnaOmPaasmP1/C5OibQ61jsh54EeIg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF/rgnJ1VTrgHLZQGTRDveJyFBGZxiDc/AEPoGIk/nhmby1MWfT
 oGE+hY4tpQIJ24FQ8KoQmvtztRLYg7wf7z2MWFKHurDHvedcfNMozmj0yIWL5dySaZc4Fn7PaPx
 UXY8ny0fHjcP+UxDBGAAVaq1SE0vYXfrQi5N2crFbWshKFZrpB8aTJug4iGjkkRcfpi4SBRI=
X-Gm-Gg: AZFdTZfd7RZMppVTxhCjSe2ETP0sueqOiy6CPP/zD20afOUOHR+Wib/bqK2kk6KYM9p
 3tB82ab6MgunnUVm9dOHejLN6SeceVR+UA+Rp+uHhwk3/JrOtL/tBKP2LT3fsU+Wce54e4eoloX
 z7ASK2X1nyqIyJBbK023lw3pWkIRjN4HWOyZkbgLXIUR0t+O+MiIGzkvfgvUVUkMNCJdC+Pizlc
 yA8Q/znCYeCai+OM03zwjjHzeEZCO6dAFJphfRyApIC6YeUpt4yJp3ldu9IYlMK19jl46eUAzdB
 1m+2WuKYeMD2afe121xPVS5rQpntTK9ORptQQnT4Au5s9yCyKNwLm112BQiV5FK78RKX39ixDr0
 hpAin5WhyrHycxCDDN0u3QhqFcxJuK0LhDmTjtes2J3o0MqTkMzjYnCT1Gs3HhW0S8mpFIPLR/T
 4cmZ9Z5BV1Bqc/qa3adqi7lDWmc7uLgxyTCnTp6lXIeuBTEjZ2KWoqEiFTXj2oOynKbcwZ0MkJ
X-Received: by 2002:a05:620a:1995:b0:94c:96de:9e64 with SMTP id
 af79cd13be357-951dc634259mr11935085a.22.1797635210332; 
 Fri, 18 Dec 2026 15:06:50 -0800 (PST)
X-Received: by 2002:a05:620a:1995:b0:94c:96de:9e64 with SMTP id
 af79cd13be357-951dc634259mr11927685a.22.1797635209796; 
 Fri, 18 Dec 2026 15:06:49 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.06.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 15:06:48 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:01 +0200
Subject: [PATCH v16 17/70] dt-bindings: soc: qcom: cpr3: add the MSM8996
 CPU CPR3 controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-cpr3-gfx-v16-17-1c47a84870e3@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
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
 Conor Dooley <conor+dt@kernel.org>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Oleksij Rempel <o.rempel@pengutronix.de>,
 Jon Hunter <jonathanh@nvidia.com>,
 Romain Gantois <romain.gantois@bootlin.com>,
 Robert Marko <robimarko@gmail.com>, Bjorn Andersson <andersson@kernel.org>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
 Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
 Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
 mfd@lists.linux.dev, linux-clk@vger.kernel.org,
 Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=8217;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=jvZ+yQ4ZAOKRwoi7kztlSzBAK9MMP93IeLrgMc7hiao=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwmK5Q/aHSIVYVMmy8SngkL6MnMEWT1Ycd5j
 BggmILmDQaJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8JgAKCRCLPIo+Aiko
 1ezTCACNeiwgjdsDsr4AgqFpP5jZRemMOHHKJuEY80HBPMpju8MPKZadL1eFLvdWpQNlXMwr3Ef
 ZaQYUaRvGj8Y1udHf8CJkNNmtAsRreiIIeIVWAHWJ0jPFMaZ5B/evAB4y6uHsN6qzYV79NwId/c
 3KQeHZdevpJmb3BsRh//mn6NPQs56q8KqhIL81BD17ME2QgeZeQSWVDimKf3K5Y76ay3XsZ1oUn
 cwjoXtIx4N842bHazXFzUTUEEYefD1e0xJ0ebN43lq8gFNysWsXnW878W634+nko0OaW1IRAZ78
 BBkUQmfa5hWrfFHbjL7hJaULRab9lRdSCDQ8SxIOmnYTgmDx
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=GoHXaU1C c=1 sm=1 tr=0 ts=6b25bc8b cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=nQaLDQB76sZDYK3c7YUA:9 a=QEXdDO2ut3YA:10 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-GUID: 6_rQHM7T0LU-sZI4ILghx7ykYSFckDQn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXyUGPXulpYgkZ
 9ogexBXRY52SSyRTAPrp6sYtt/+fMoZTHb6kOLpXsEbOLGeff3Ll1K3JT+xSp2Tj+s1g0ZPV1H0
 WtCmw0ke4YL8Nhb945+LH+OUyB0ayG8lfJUyDa6S17hxySFu0eZ2lxNtjF2HW0I4CrgS0pT2zms
 b0cgDN9lNkRg7lBSQzchm3JsMZpXNVB+gm4ekMBDudCZHlk5CN8eB6c/aGqZSGW+cxbFREtw207
 rcWEDs/Z4oJN4Es4hxss5x+fyj2ZhHLciVsUTTBT/5kGMt78b7YwcNZ6t9XoABSGQJbIg+kjvSL
 q7NNPhTADkHByRFiwHikRgxu9zsCDosqzRqu8c0j74gmC47OWOxDDhmMSvpu4BpAI0qdf20WNHU
 2uuwJud8E/GKDtWm4PKnOT/JEyBIzbw4HUtZXi4EjGJFqTcEk6zZFcf8gY1HizSp2M7ayZGhV2P
 xra15pkJDDW8IBxrplw==
X-Proofpoint-ORIG-GUID: 6_rQHM7T0LU-sZI4ILghx7ykYSFckDQn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX/ulvjxvGOwZr
 NDNfAihGfJocT8TnfhtOKHxb/PYDHKsfd3h6J9WLxH//yR3olGc9S8l/55Bxqm+rYRTYw33TZGq
 iK2wc5b03YwQvvREGzuSdmp+tsbc5MM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 spamscore=0 clxscore=1015 adultscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092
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

On MSM8996 a two-thread CPR3 controller measures both CPU clusters and
the CPU bus fabric, which share one rail, VDD_APCC, in a software closed
loop. It switches the array power mux and the memory accelerator in the
APCC global block, and each cluster can run from its own LDO instead of
from the rail. Each thread fuses the ring oscillators, initial voltages,
target quotients and quotient offsets of five fuse corners, which some
parts carry at a redundant location, and the initial difference of the
aging sensor is fused too.

MSM8996Pro has the same controller with its own corner tables, and also
fuses voltage offsets for the CPU bus fabric, split over several fuse
rows, so it gets its own compatible and more cells.

Describe both. The LDO supplies are optional, as a cluster can always
stay on the rail.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../devicetree/bindings/soc/qcom/qcom,cpr3.yaml    | 166 ++++++++++++++++++++-
 1 file changed, 164 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml
index 0c5462898a12..d678c3f6a313 100644
--- a/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml
@@ -23,6 +23,8 @@ properties:
       - enum:
           - qcom,msm8996-cpr3-gfx
           - qcom,msm8996pro-cpr3-gfx
+          - qcom,msm8996-cpr3-cpu
+          - qcom,msm8996pro-cpr3-cpu
           - qcom,msm8998-cpr4-gfx
           - qcom,sdm630-cpr4-gfx
           - qcom,msm8998-cprh
@@ -59,14 +61,21 @@ properties:
     $ref: /schemas/types.yaml#/definitions/phandle
     description: phandle to syscon for writing ACC settings
 
+  pwrcl-ldo-supply:
+    description: LDO which can supply the power CPU cluster from the CPU rail
+
+  perfcl-ldo-supply:
+    description:
+      LDO which can supply the performance CPU cluster from the CPU rail
+
   nvmem-cells:
     description: Cells containing the fuse corners and revision data
     minItems: 6
-    maxItems: 40
+    maxItems: 88
 
   nvmem-cell-names:
     minItems: 6
-    maxItems: 40
+    maxItems: 88
 
   operating-points-v2: true
 
@@ -106,6 +115,18 @@ allOf:
       properties:
         '#power-domain-cells':
           const: 1
+  - if:
+      not:
+        properties:
+          compatible:
+            contains:
+              enum:
+                - qcom,msm8996-cpr3-cpu
+                - qcom,msm8996pro-cpr3-cpu
+    then:
+      properties:
+        pwrcl-ldo-supply: false
+        perfcl-ldo-supply: false
   - if:
       properties:
         compatible:
@@ -113,6 +134,8 @@ allOf:
             enum:
               - qcom,msm8996-cpr3-gfx
               - qcom,msm8996pro-cpr3-gfx
+              - qcom,msm8996-cpr3-cpu
+              - qcom,msm8996pro-cpr3-cpu
               - qcom,msm8998-cpr4-gfx
               - qcom,sdm630-cpr4-gfx
     then:
@@ -161,6 +184,145 @@ allOf:
         - interrupts
         - vdd-supply
         - acc-syscon
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,msm8996-cpr3-cpu
+              - qcom,msm8996pro-cpr3-cpu
+    then:
+      properties:
+        clocks:
+          items:
+            - description: CPR core reference clock
+        clock-names:
+          items:
+            - const: core
+        acc-syscon:
+          description:
+            the APCC global block holding the memory accelerator and the
+            array power mux selectors
+        nvmem-cell-names:
+          minItems: 78
+          items:
+            - const: cpr_speed_bin
+            - const: cpr_fuse_revision
+            - const: cpr_limitation
+            - const: cpr_partial_binning
+            - const: cpr_redundant
+            - const: cpr0_quotient1
+            - const: cpr0_quotient2
+            - const: cpr0_quotient3
+            - const: cpr0_quotient4
+            - const: cpr0_quotient5
+            - const: cpr0_quotient_offset3
+            - const: cpr0_quotient_offset4
+            - const: cpr0_quotient_offset5
+            - const: cpr0_init_voltage1
+            - const: cpr0_init_voltage2
+            - const: cpr0_init_voltage3
+            - const: cpr0_init_voltage4
+            - const: cpr0_init_voltage5
+            - const: cpr0_ring_osc1
+            - const: cpr0_ring_osc2
+            - const: cpr0_ring_osc3
+            - const: cpr0_ring_osc4
+            - const: cpr0_ring_osc5
+            - const: cpr1_quotient1
+            - const: cpr1_quotient2
+            - const: cpr1_quotient3
+            - const: cpr1_quotient4
+            - const: cpr1_quotient5
+            - const: cpr1_quotient_offset3
+            - const: cpr1_quotient_offset4
+            - const: cpr1_quotient_offset5
+            - const: cpr1_init_voltage1
+            - const: cpr1_init_voltage2
+            - const: cpr1_init_voltage3
+            - const: cpr1_init_voltage4
+            - const: cpr1_init_voltage5
+            - const: cpr1_ring_osc1
+            - const: cpr1_ring_osc2
+            - const: cpr1_ring_osc3
+            - const: cpr1_ring_osc4
+            - const: cpr1_ring_osc5
+            - const: cpr0_quotient1_redun
+            - const: cpr0_quotient2_redun
+            - const: cpr0_quotient3_redun
+            - const: cpr0_quotient4_redun
+            - const: cpr0_quotient5_redun
+            - const: cpr0_quotient_offset3_redun
+            - const: cpr0_quotient_offset4_redun
+            - const: cpr0_quotient_offset5_redun
+            - const: cpr0_init_voltage1_redun
+            - const: cpr0_init_voltage2_redun
+            - const: cpr0_init_voltage3_redun
+            - const: cpr0_init_voltage4_redun
+            - const: cpr0_init_voltage5_redun
+            - const: cpr0_ring_osc1_redun
+            - const: cpr0_ring_osc2_redun
+            - const: cpr0_ring_osc3_redun
+            - const: cpr0_ring_osc4_redun
+            - const: cpr0_ring_osc5_redun
+            - const: cpr1_quotient1_redun
+            - const: cpr1_quotient2_redun
+            - const: cpr1_quotient3_redun
+            - const: cpr1_quotient4_redun
+            - const: cpr1_quotient5_redun
+            - const: cpr1_quotient_offset3_redun
+            - const: cpr1_quotient_offset4_redun
+            - const: cpr1_quotient_offset5_redun
+            - const: cpr1_init_voltage1_redun
+            - const: cpr1_init_voltage2_redun
+            - const: cpr1_init_voltage3_redun
+            - const: cpr1_init_voltage4_redun
+            - const: cpr1_init_voltage5_redun
+            - const: cpr1_ring_osc1_redun
+            - const: cpr1_ring_osc2_redun
+            - const: cpr1_ring_osc3_redun
+            - const: cpr1_ring_osc4_redun
+            - const: cpr1_ring_osc5_redun
+            - const: cpr_aging_quot_diff
+            - const: cpr_voltage_offset1_0
+            - const: cpr_voltage_offset1_1
+            - const: cpr_voltage_offset2_0
+            - const: cpr_voltage_offset2_1
+            - const: cpr_voltage_offset2_2
+            - const: cpr_voltage_offset3_0
+            - const: cpr_voltage_offset3_1
+            - const: cpr_voltage_offset4_0
+            - const: cpr_voltage_offset4_1
+            - const: cpr_voltage_offset5_0
+      required:
+        - interrupts
+        - vdd-supply
+        - acc-syscon
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,msm8996-cpr3-cpu
+    then:
+      properties:
+        nvmem-cells:
+          maxItems: 78
+        nvmem-cell-names:
+          maxItems: 78
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,msm8996pro-cpr3-cpu
+    then:
+      properties:
+        nvmem-cells:
+          minItems: 88
+        nvmem-cell-names:
+          minItems: 88
+
   - if:
       properties:
         compatible:

-- 
2.47.3

