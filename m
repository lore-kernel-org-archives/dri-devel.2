Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A93E560A2609
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:07:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V7Zuemiu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZacI0LO1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A7D9110F299;
	Fri, 18 Dec 2026 23:07:28 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A70EB10F289
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:06:50 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIJRBit106889
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:06:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 nnVaxJyIXd1MjEaiBR1Kt52rPK6ghDNp9O/00NuZk4Y=; b=V7ZuemiurZUeRmhh
 c2VRHzMKxX5GIbR41Gj+FxjOtAsqbJdXvc2ZxI9JNGhLRZi4JZK99/ZsrNJxWia/
 x3YpYFFwRCL3UaNd+RBlUD4hNCMAW0MHrTJqEmOTVCMx367ZwtHFowmYGbeFKPPa
 AFPjChhNbQCC74u8EwqQLm1XhlZjSLq0nrqdGDGVPKbcs7+fmRAVwY0b3V6zMD2k
 oP7lpU8IfX0Rlwg9BXr6xMCy/xHbcV+nhNSBKl3q5z8PBNgJz/UPQr8fdhaN+wvC
 Wf95Q3Prk9DRUJdyqYpieV/AfFtyx6ym7RiJfxTm3/JsvarhhCyQI6cSmvD7+3L9
 V6ghoQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn2ryjury-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:06:49 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-94b075c37d7so584183285a.2
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 15:06:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797635209; x=1798240009;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nnVaxJyIXd1MjEaiBR1Kt52rPK6ghDNp9O/00NuZk4Y=;
 b=ZacI0LO11gQjx75vEFVoov/MBvgoU1cPD+MVoDfgjARm4rtasLfOZ3fNvdNBS2vtP3
 1qMR6oOKFNCNG9GiUc+RoRkEri71r32IkxoiizZmnRCFdRtw/O7qVMdYBv/6b1lzcNf/
 6FnWUqS/MXNMAwFk3Xp7e6DECa2mFPyy//K7bSPE1fmPNgx8SG240C18BcoFRNoSAymG
 6mLsmCQApz1jVwPZND8og8FMHW5SrZTvsSLecyQ5crw4hQLrtjv9cjex8ZJsqbWQBQyl
 6zjv75NFPZw5vnh7NvfmbKWCz/bzNU7dl5ojRERRZNBZ7jtmxbsxjlnzxZM3s+GJoj/d
 COkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797635209; x=1798240009;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nnVaxJyIXd1MjEaiBR1Kt52rPK6ghDNp9O/00NuZk4Y=;
 b=Y0k2K8mgvLTKuV2nAKL9sjuSBCJnOS/Cgs8q8Z26Rxk2PwWTVbTndheeBFTSP1Ux/6
 CixFUgsh/XwjO5+7HC9fB2nTVuaGlDOfvtPsK2f3PuTzrKWIwWt67yHd2DG0xMh3Yndl
 qLVnKSMROLunDrH1rM1FesNWsr2PcWMmMQRZvXD1dznBfxSAMlTDIkX3u9ujjkV+lLqk
 sikLSJXd/gBFGt/s88IEeoKO9CZRvTOGWnxKPTUrBMsThWmGF4YZl5bqCUSrSyw4CcMG
 p1X6+dMzBJldJyfFHi0I8PIDLh/7/WlgI7lWSuR+o6L543R3Ghr2R0EjjrFqitniHunl
 NV/Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFupOj52sEe+3cwjY+x86zghrSlvYxUnqgcQ0G6X25yMObkixoTo97emBZiH5f8vjR8WuFSF7ybsb4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHccw56XqxGEPR1KfcmEC6GAMTbR2MVkmBXBBs2qgDtmuNqt5ha
 mwFvu7o4/McI8NaI30i43pQVFFiHYlStb7MqihfiPhvgDVX8xzdkCu4FGxyDXt9vfFJIsWCcB3O
 YNmMYOiJrfgRBC3cvylbBx5UJqXi5IxwcerEbY4Z92QQHWJnoSVT5/zt8TaXOjmyMbPAQhHM=
X-Gm-Gg: AZFdTZfj8rsn3evd+4xM67ggil2kZtqRC7NWGgXmUIuzgVmgOalzQjLrE+kJUQSWkL5
 +2ysvBcfGzRT9JhGVXRC4Fup7ItgzCafL3SXmHp+9ql+8HCaevl/ubeTiRYJ/WR5LAA5T/vmFUv
 5cgNY09K4vISpY9cQTeRwTPopxhiYcWbXhc3wWJ3YcQbJe2Xi7XydAlNH7RzXjxvlEEwHvlNX7m
 5p6EnLu12rwQOb9x/wPXKUtUzpSjYi2F+6ImiG5y4/NwrZqtRN4Xfq2NJYp4GsIRUjUCUl5torG
 EMW+C8P0cokyqHTdYzHOCKb0IJtp4+NrEjtk9CkSdK4nYBZ6nicvcIRUydRP6P0qCii5vUBNUGt
 JS/kRxK2utCbTUzdngHCh6uYamlFRJkXIvLqnLYisI6ul4RUBaIoa9QLWn2o8v/8qIpm6kKpyks
 m2FUZyKlv7MYiL1MYSdiW+b8XuSy5u2wUhsschSbhKB4SlhApxY0hNw4ZubivcAz7qrHbXPDjt
X-Received: by 2002:a05:620a:c44:b0:94d:81c9:82c4 with SMTP id
 af79cd13be357-951dc91a320mr10241785a.26.1797635208581; 
 Fri, 18 Dec 2026 15:06:48 -0800 (PST)
X-Received: by 2002:a05:620a:c44:b0:94d:81c9:82c4 with SMTP id
 af79cd13be357-951dc91a320mr10235485a.26.1797635208040; 
 Fri, 18 Dec 2026 15:06:48 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.06.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 15:06:39 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:00 +0200
Subject: [PATCH v16 16/70] dt-bindings: soc: qcom: cpr3: add the GFX CPR
 controllers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-cpr3-gfx-v16-16-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=7586;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=wnzGcBrEIk5sqR0fJSIIjL5+Sk2/N5q9sY2ZTCZ7RXg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwmKikmvDQc2S7Zv/lAdBsfWh8E4Yd2ugEzq
 tG/SgYqCVKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8JgAKCRCLPIo+Aiko
 1Wc0CACF1DG+Q7kpvOw7b3Il1yuwfjIeGYwmPNxG9nm9MExeTN5aA+zILtdYMFxXY3TkjAv9A3e
 fzF0SQ+3Wx4/oaBXGVg1fEny0IxWx3+rFmTs2DzmFZlfLYxDY0tUc8N4r/pSh5QEXWffmtgZ3Cw
 641sfXZD/nxA3sahVyXlSPl8KIz+/zu7fnjDF8w3iwD6Svg28Y/Ige5mACVBAl8/pj0X6DOj4IE
 83/x782sl/bzpYosELE3ia1osyd0kCKcKlFpYJ8TNvfhc+26vXpOoic03Og7W32F2u7bF5CBPIC
 YDn7JctkZp+dXzHHjbHCH4GwNqby2ZDu+Q8EZRiQjZMICCrp
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: EVHx-Lt5U2ZjewCPteZ8PdpAa_lmnwim
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXwE4G1NPmfvDv
 /E/6yXe58cvIA41pA2WC0aU1hRoLSsywwBUUjkukvNtGsR3PFIuALLK2pj26DxwVb9TB5q+odbJ
 n4aGiz0LMNItkDeT4raODWwnqmnmqRRi4bRoKS/QwX7BbJDt/4hT3rsShTmXQuEpVhlZDgMECqV
 M+mvTtrYwt/MBcnds9bVqctrU4mH1GPIMEHXrjTuoqBH++esaCwqtWkfz/QIgcL6JN06u2ukUCs
 MUahEzJuZIoD4fDuhyAtPOumWykdOK8z7mRKucBlzAkSsB0hhJF3ID1tIYX7FCzgTqpNFtIRCQQ
 HA5OLRxqOgWeypbgTciUZyWhG+Gqut60xNzU018BjXIarTQre8zn3jyNK+GavHtqQz5VwTHX7bY
 RAoSl1D4siRo9xKMe33HLmRRU5xAGr5rASvbE2DXXipe36fASlkQinQIPLPcZ3OHP/iIBuiODYX
 Vx8JCUd1nA4ZJWQmfNw==
X-Proofpoint-ORIG-GUID: EVHx-Lt5U2ZjewCPteZ8PdpAa_lmnwim
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX+IO7ySbzYfeD
 KAqLOE7PAmQEW/NXy5/KsQW7pqPH0KaZ170Sf5aGB4ti3M92WTjrsKeKOCw1MPD6HSgViZjVTKI
 ywa24VAouMKdBDIw1BciNPj1IlchMts=
X-Authority-Analysis: v=2.4 cv=B+EsQ+tM c=1 sm=1 tr=0 ts=6b25bc89 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=ejYalVLd6710kaiIS14A:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 impostorscore=0
 spamscore=0 clxscore=1015 priorityscore=1501 adultscore=0 bulkscore=0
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

Besides the CPU CPRh, MSM8996, MSM8996Pro, MSM8998, SDM630 and SDM660
have a CPR controller for the GPU, which the binding cannot describe:
it has a single register region and its own clocks and fuse layout.

- MSM8996 and MSM8996Pro use a CPR3 controller with core, iface and
  bus clocks. They fuse the speed bin, the fusing revision, four
  initial voltages, the initial aging sensor difference and closed-loop
  offsets for the SVS and Turbo fuse corners.
- MSM8998 uses a CPR4 controller with a single clock. It has no speed
  bin, but fuses a limitation, a force-highest-corner flag and
  closed-loop offsets for every fuse corner.
- On SDM630 and SDM660 the GPU has no rail of its own and runs from
  VDD_CX through a head switch. The controller is described with CX as
  its power domain and no vdd supply, plus the TCSR holding the GFX
  memory accelerator selector. It fuses six fuse corners, offsets for
  the top three, and per-corner LDO enable and LDO closed-loop enable
  bits, since the vendor kernel closes the loop only while the GPU runs
  from its LDO. The SDM660 controller is the SDM630 one.

The MSM8996, MSM8996Pro and MSM8998 controllers set the GFX rail
voltage and run the closed loop, so they require the vdd supply and
the interrupt, as well as the memory accelerator selector.

Each GFX controller provides a single power domain, so it takes no
power domain specifier.

The TCSR holding the GFX memory accelerator selector is referenced
as acc-syscon, as in qcom,cpr.yaml.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../devicetree/bindings/soc/qcom/qcom,cpr3.yaml    | 171 ++++++++++++++++++++-
 1 file changed, 164 insertions(+), 7 deletions(-)

diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml
index cc26bddd0b01..0c5462898a12 100644
--- a/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml
@@ -19,12 +19,21 @@ maintainers:
 
 properties:
   compatible:
-    enum:
-      - qcom,msm8998-cprh
-      - qcom,sdm630-cprh
-      - qcom,sdm660-cprh
+    oneOf:
+      - enum:
+          - qcom,msm8996-cpr3-gfx
+          - qcom,msm8996pro-cpr3-gfx
+          - qcom,msm8998-cpr4-gfx
+          - qcom,sdm630-cpr4-gfx
+          - qcom,msm8998-cprh
+          - qcom,sdm630-cprh
+          - qcom,sdm660-cprh
+      - items:
+          - const: qcom,sdm660-cpr4-gfx
+          - const: qcom,sdm630-cpr4-gfx
 
   reg:
+    minItems: 1
     items:
       - description: Register space of the CPR controller0
       - description: Register space of the CPR controller1
@@ -33,14 +42,22 @@ properties:
     maxItems: 1
 
   clocks:
-    items:
-      - description: CPR reference clock
+    minItems: 1
+    maxItems: 3
+
+  clock-names:
+    minItems: 1
+    maxItems: 3
 
   vdd-supply:
     description: Autonomous Phase Control (APC) or other power supply
 
   '#power-domain-cells':
-    const: 1
+    enum: [0, 1]
+
+  acc-syscon:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description: phandle to syscon for writing ACC settings
 
   nvmem-cells:
     description: Cells containing the fuse corners and revision data
@@ -72,6 +89,146 @@ required:
 additionalProperties: false
 
 allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,msm8996-cpr3-gfx
+              - qcom,msm8996pro-cpr3-gfx
+              - qcom,msm8998-cpr4-gfx
+              - qcom,sdm630-cpr4-gfx
+    then:
+      properties:
+        '#power-domain-cells':
+          const: 0
+    else:
+      properties:
+        '#power-domain-cells':
+          const: 1
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,msm8996-cpr3-gfx
+              - qcom,msm8996pro-cpr3-gfx
+              - qcom,msm8998-cpr4-gfx
+              - qcom,sdm630-cpr4-gfx
+    then:
+      properties:
+        reg:
+          maxItems: 1
+    else:
+      properties:
+        reg:
+          minItems: 2
+        clocks:
+          maxItems: 1
+        clock-names: false
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,msm8996-cpr3-gfx
+              - qcom,msm8996pro-cpr3-gfx
+    then:
+      properties:
+        clocks:
+          items:
+            - description: CPR core reference clock
+            - description: interface clock
+            - description: bus clock
+        clock-names:
+          items:
+            - const: core
+            - const: iface
+            - const: bus
+        nvmem-cell-names:
+          items:
+            - const: cpr_speed_bin
+            - const: cpr_fuse_revision
+            - const: cpr_limitation
+            - const: cpr_init_voltage1
+            - const: cpr_init_voltage2
+            - const: cpr_init_voltage3
+            - const: cpr_init_voltage4
+            - const: cpr_aging_quot_diff
+            - const: cpr_offset_voltage2
+            - const: cpr_offset_voltage4
+      required:
+        - interrupts
+        - vdd-supply
+        - acc-syscon
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,msm8998-cpr4-gfx
+    then:
+      properties:
+        clocks:
+          items:
+            - description: CPR core reference clock
+        clock-names:
+          items:
+            - const: core
+        nvmem-cell-names:
+          items:
+            - const: cpr_fuse_revision
+            - const: cpr_limitation
+            - const: cpr_force_highest_corner
+            - const: cpr_init_voltage1
+            - const: cpr_init_voltage2
+            - const: cpr_init_voltage3
+            - const: cpr_init_voltage4
+            - const: cpr_offset_voltage1
+            - const: cpr_offset_voltage2
+            - const: cpr_offset_voltage3
+            - const: cpr_offset_voltage4
+      required:
+        - interrupts
+        - vdd-supply
+        - acc-syscon
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,sdm630-cpr4-gfx
+    then:
+      properties:
+        clocks:
+          items:
+            - description: CPR core reference clock
+        clock-names:
+          items:
+            - const: core
+        vdd-supply: false
+        power-domains:
+          description: VDD_CX, which supplies the GPU through a head switch
+        nvmem-cell-names:
+          items:
+            - const: cpr_fuse_revision
+            - const: cpr_ldo_closed_loop_enable
+            - const: cpr_init_voltage1
+            - const: cpr_init_voltage2
+            - const: cpr_init_voltage3
+            - const: cpr_init_voltage4
+            - const: cpr_init_voltage5
+            - const: cpr_init_voltage6
+            - const: cpr_offset_voltage4
+            - const: cpr_offset_voltage5
+            - const: cpr_offset_voltage6
+            - const: cpr_ldo_enable1
+            - const: cpr_ldo_enable2
+            - const: cpr_ldo_enable3
+            - const: cpr_ldo_enable4
+            - const: cpr_ldo_enable5
+            - const: cpr_ldo_enable6
+      required:
+        - acc-syscon
+        - power-domains
   - if:
       properties:
         compatible:

-- 
2.47.3

