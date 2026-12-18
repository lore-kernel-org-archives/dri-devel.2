Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A06EA606A32F
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:14:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FNeQgpC5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 32EE9113B78;
	Fri, 18 Dec 2026 23:14:11 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9DB0B113AE3;
 Fri, 18 Dec 2026 23:12:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 957CA46036;
 Fri, 18 Dec 2026 23:12:36 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797635556;
 b=tOzAG1fbdwaerXAMEJ/+a9m50xMt3Bl18G3mU079cDZfSSr2g5JlJa1BHp4tDTl1H+uW
 Qvx+BfJPn9zm18WmAP8vI90dmzGSliyz4zUWnUEPO8n+OUGL4FFAnKSaVZR88Snnzc/Og
 SoVjPZ9aUOyidM8wmkJ8el0PqBa2Ru4AXNRNHq6e1H3Vq2aanCxXe0xjPSRzruHEMLq/q
 2M0+yAtAMbcTCxV1dgv4NnlmHJvU5TLCLEXATMAI1608rsnMpXo0JY9DYDmhhGBV2GdCx
 coNu/5mplHStLHiZTqVdSsLd9qQIY9Dgru4OtpbyXF/CYn/Zdt2bvvIsJOwi3HV4dog==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797635556;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=6Hr5GZZwyD6ofAhnn5++7WiPtlipqhAyhIle01gc8ZE=;
 b=OXI+9DIRcFJNPW8+jg5HBRCSWhgAPyo0c3MywyQokkNjASTDn3f5Yq02zqZCYXjZ4KPf
 21x/kPY0/mQWtvwQRb69iYV4fEJxt8M5VGyYXvDMutOt0qiNUxAeg0gI1oNli4BApp6n7
 Zm++dVzipJMBJndwnsJ6kAMjoWnfGqguYm2du1CZ/GPr/ZjOeuRkAwjQWB4rQEUPm8Nnq
 +Z5dAuuuyTABuCIQFjy4f+Z/89cuzEtid7lV+SQVWxAb2meArmz7U+aClzHH5fy7diG1k
 PwNmyhuz666I9+yRlZtVjdSRpiOEUuwxOmQ/uej6kypcWJNF0uN76qoVB/cFQqJ30DQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 11D981F00AEA;
 Fri, 18 Dec 2026 23:12:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797635556;
 bh=6Hr5GZZwyD6ofAhnn5++7WiPtlipqhAyhIle01gc8ZE=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=FNeQgpC5AuYTj/sfghQwNUE9FTXvUHO0VCICFd3A5/aIGGxdgobq+HDaIYASblZrz
 m+gYtV8pEFLyZq8ey3VURIzerLdzY0+eChDP9OaEWF5FyucYjQjQNsI7U7VjhbDew6
 g9cSL7Ab1utC0EtrhGGeGJrRuJcUlUT6SIjjMHkpTXFCJ0GfdJ/BU7Mal4LIdntv+V
 ejMWm7XIZ4EvVMubiz+IILcoA4ZfVRPE4l5VECFMiQ+rdo/AhsdAaWazFtmWjIT73o
 084ISNH/smYz4rWBLJbyynh1qr/az4cEzVnhu2APObvlyPMwz4KB8OfWY2QhrU/7qv
 lNnqk2myOYYTw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 2200655574;
 Fri, 18 Dec 2026 23:12:18 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay
 <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 19 Dec 2026 01:11:43 +0200
Subject: [PATCH v16 17/70] dt-bindings: soc: qcom: cpr3: add the MSM8996
 CPU CPR3 controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-cpr3-gfx-v16-17-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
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
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
 Mark Brown <broonie@kernel.org>, Oleksij Rempel <o.rempel@pengutronix.de>, 
 Jon Hunter <jonathanh@nvidia.com>, 
 Romain Gantois <romain.gantois@bootlin.com>, 
 Robert Marko <robimarko@gmail.com>, Bjorn Andersson <andersson@kernel.org>, 
 Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Ulf Hansson <ulfh@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>, 
 Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>, 
 Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org, mfd@lists.linux.dev, 
 linux-clk@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=8217;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=jvZ+yQ4ZAOKRwoi7kztlSzBAK9MMP93IeLrgMc7hiao=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJb2s0iK5st9o6VJ5UZxgLb90UDisV6UbGdcZK
 7SrgjApCN+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW9rAAKCRCLPIo+Aiko
 1YT4B/9bRHYaglvPfdidveqOqGFASvlpVoVA0cNxixUV+Y5t0ZwHu9BurcuwSQ+A1Rha5Qw+Ywj
 O07ZOTIy3mAetax94yYgbPftTJCrn9apLs5H26TpDL8zJNUFLSia/UASEChe4wbJ//m+79NDvjg
 RekdTH1LSSr8Tw2rJUFNoEk+kNl3DLi10/KInGki6iLUeotbUbBEnwHMxPaZOjrURB0ab8H0Mja
 1C5FS2RghL1LX8YgcvtH4SoqI8Dppma/vIaeEPmfiygf4neKrsYgE3/bAZJJh3WvIL8pWOODROT
 3ml7HPJjloejvzO4eo9vXXkzICwySOgKT0Q61tSAyk1CITid
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Content-Transfer-Encoding: 7bit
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
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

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


