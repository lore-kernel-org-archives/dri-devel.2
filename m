Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C08CD606A331
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:14:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ChT2n0EK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 87149113B5D;
	Fri, 18 Dec 2026 23:14:02 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 074F7113AFC;
 Fri, 18 Dec 2026 23:12:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B6CD9460D3;
 Fri, 18 Dec 2026 23:12:52 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797635572;
 b=a61uVmsCt4Ea0IgSefGux5whTV71fieeYPlIMQMgLL0xKCiT4syuWmn7TJGjGT6cGMfy
 5cPQPybF5F3rVZkV3iwif14LMF5cK/rinGva2ppONQysbJ6kVm65qQK2AwgO4owRFvu0X
 xnDjQluHdHI2nE/PfPxLUcNJsi/FxYKh2Co+JPrlSf6awWzv9mIalF0jx3i8Xtn+uoDci
 e7821Lw1dbzKke8a7HlRKO4S3WuQV67jgLzvKxKtqR0c4KYCn4mWF+iMHlAVN91DJ5Tw9
 qxUs56Xt7k71S2mz+f632OGGe9Oi7eY+Wkhsv6nqbNP4FNDPQ7Ag6v9U22Jdb1Yxvzw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797635572;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=b471I/TGUW1G9GRUHdbL25tw3LBmcnuOhA03ISeXOao=;
 b=DHNES9W9brUcxJXR8jICHeuJaRbL0AaAZ1C6dFgCy4exFoJtNVTI59cHSP7peXfFQTTA
 zj+C9zG6XKkdCq5+JV36ljk8ekWEAcgGI9LuGFdI1PWMoNAULGIrlVsU69n77yN4hapbV
 Yub8JPJ/Klnurlfqcv1Q3zm73IXRlH00x8XIACiOenFK/xH4EkOFsP+wQKny8dqCp0Tiz
 Mp3RCRiuowLmqrexwryzBU/SppoBuD7T4cUSTQv2rqtXTIlz0tPznH1w9HQJeK2w1/6Xa
 90ECZBQlSYhWy6c6Y9JXdls8+56twNQOvUjBEy5iS3JSraiTr7tOSRtiAPMHTRvIYDw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 5F46F1F01544;
 Fri, 18 Dec 2026 23:12:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797635572;
 bh=b471I/TGUW1G9GRUHdbL25tw3LBmcnuOhA03ISeXOao=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=ChT2n0EKTv4wSiHPP0CknaLDSgBusxreujb9T/KKltVCciZUIUraygnGKXNgyO0w8
 UgUt8+/4l9d8m1E6YvC2/2wuQO3BjGD3geOGAhDBKN1dWsDoftMo+x0OsR/KoTHHn0
 VNqfLSiMxkVytFU7L/2SSpDFA4iDWMEKi7nAQMZPCwOTAFq/GViuLC+ntEudJwHtzu
 nYsN5oL0QwBaJ30yvu5TeFNX3J5+FV6n9b8GdhnrWKki0ejYBGuwgfJI0N/v6A4qD4
 s/sjob8L8umev0rJ90LW0dpD846w9vPJMG3cCrDdRmIv0Wx53UbVwPRuoUjauItcPK
 6GJwWY4tEoXig==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 335AD555E6;
 Fri, 18 Dec 2026 23:12:25 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay
 <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 19 Dec 2026 01:12:13 +0200
Subject: [PATCH v16 47/70] dt-bindings: cpufreq: Add MSM8998 and
 SDM630/SDM660 CPUFREQ HW
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-cpr3-gfx-v16-47-34de6f321794@oss.qualcomm.com>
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
 linux-clk@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5898;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=9XCHt3ZMT6Ykocl8VMXWnQh2NQqj1hBuC9UDdf5uoB8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJb289RcrEE2D82D9IcJNx1YHsScORsQYZbQH/
 MUCFIjtCRGJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW9vAAKCRCLPIo+Aiko
 1QE2B/9b0jvB1v2s0rB+5OOZa14ZcFcIh/uCrQGCr9sqqQdVtk4gHu+ovjJTEu+bx5zBV8B56v6
 zg4JjaCuo7px0DfXOMH/vfq2TqWfVt4Ub8cL2VAzLCx27vOcnCfdRxchaedAjWZ8QA3AGsagOOB
 4vB89cwotcufiVEj8jbmW87u3hpo7DeysRxpxwVCkFFQkFo7FfeePcW9E5nLV1gjBvfkt2O/g8/
 ailEhvsKX9vDdaqYqFJLTs4N+GAR7/9Zb0XLjZjS9O8eQJZprTocJ6bj6PSpzQRVOTQ0jce2qg2
 Q1zrPu8eb/ughDkw9JEHqdx3J5HZBPrK1MIom1z7o5SdqOAr
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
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

From: Konrad Dybcio <konrad.dybcio@linaro.org>

MSM8998, SDM630 and SDM660 carry the first iteration of the CPUFREQ HW
engine. Unlike the later ones, its Operating State Manager is not
programmed by the firmware, so the operating system has to program it
before requesting any performance state. That needs the OSM register
regions in addition to the frequency domains, a clock source for the
lowest lookup table entry, and the speed bin of the part.

The OSM also has to run from a 200 MHz clock for its timers to be
right, and the RCG feeding it is a register pair in the APCS that
nothing else describes, so it is listed as a register region as well.
Only MSM8998 has the ACD, so its regions come last and are required
there alone.

None of that fits the frequency-domain-only register layout the existing
schema describes, and merging the two would mean relaxing the register
constraints for every SoC only to tighten them again for all but these.
Describe them in a schema of their own instead.

Signed-off-by: Konrad Dybcio <konrad.dybcio@linaro.org>
[db: split into a separate schema, add the required speed bin nvmem
 cell, the OSM clock RCG and the SDM630/SDM660 compatibles, maintainers]
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../bindings/cpufreq/qcom,msm8998-cpufreq-hw.yaml  | 149 +++++++++++++++++++++
 1 file changed, 149 insertions(+)

diff --git a/Documentation/devicetree/bindings/cpufreq/qcom,msm8998-cpufreq-hw.yaml b/Documentation/devicetree/bindings/cpufreq/qcom,msm8998-cpufreq-hw.yaml
new file mode 100644
index 000000000000..118d00e1b183
--- /dev/null
+++ b/Documentation/devicetree/bindings/cpufreq/qcom,msm8998-cpufreq-hw.yaml
@@ -0,0 +1,149 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/cpufreq/qcom,msm8998-cpufreq-hw.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Technologies, Inc. MSM8998 and SDM630/SDM660 CPUFREQ HW
+
+maintainers:
+  - Konrad Dybcio <konradybcio@kernel.org>
+  - Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
+
+description: |
+  CPUFREQ HW is a hardware engine used by some Qualcomm Technologies, Inc.
+  (QTI) SoCs to manage frequency in hardware.
+
+  MSM8998, SDM630 and SDM660 carry the first iteration of the engine. Unlike
+  the later ones, its Operating State Manager (OSM) is not programmed by the
+  firmware, so the operating system has to program it before any performance
+  state can be requested. That needs the OSM register regions and the OSM
+  clock RCG (plus the ACD regions on MSM8998) in addition to the frequency
+  domains, a clock source for the lowest lookup table entry, and the speed bin
+  of the part, which selects the operating points it supports.
+
+properties:
+  compatible:
+    enum:
+      - qcom,msm8998-cpufreq-hw
+      - qcom,sdm630-cpufreq-hw
+      - qcom,sdm660-cpufreq-hw
+
+  reg:
+    minItems: 5
+    items:
+      - description: Frequency domain 0 register region
+      - description: Frequency domain 1 register region
+      - description: OSM domain 0 register region
+      - description: OSM domain 1 register region
+      - description: OSM core clock RCG
+      - description: OSM ACD 0 register region
+      - description: OSM ACD 1 register region
+
+  reg-names:
+    minItems: 5
+    items:
+      - const: freq-domain0
+      - const: freq-domain1
+      - const: osm-domain0
+      - const: osm-domain1
+      - const: osm-rcg
+      - const: osm-acd0
+      - const: osm-acd1
+
+  clocks:
+    items:
+      - description: XO Clock
+      - description: GPLL0 Clock
+
+  clock-names:
+    items:
+      - const: xo
+      - const: alternate
+
+  assigned-clocks:
+    items:
+      - description: 300MHz LUT[0] entry clock source (CPU SMUX clock)
+
+  assigned-clock-rates:
+    items:
+      - const: 300000000
+
+  nvmem-cells:
+    items:
+      - description: CPU speed bin fuse, selects the supported operating points
+
+  nvmem-cell-names:
+    items:
+      - const: speed_bin
+
+  '#freq-domain-cells':
+    const: 1
+
+  '#clock-cells':
+    const: 1
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - clocks
+  - clock-names
+  - assigned-clocks
+  - assigned-clock-rates
+  - nvmem-cells
+  - nvmem-cell-names
+  - '#freq-domain-cells'
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,msm8998-cpufreq-hw
+    then:
+      properties:
+        reg:
+          minItems: 7
+        reg-names:
+          minItems: 7
+    else:
+      properties:
+        reg:
+          maxItems: 5
+        reg-names:
+          maxItems: 5
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/qcom,gcc-msm8998.h>
+    #include <dt-bindings/clock/qcom,rpmcc.h>
+
+    soc {
+        #address-cells = <1>;
+        #size-cells = <1>;
+
+        cpufreq@179c1000 {
+            compatible = "qcom,msm8998-cpufreq-hw";
+            reg = <0x179c1000 0x1000>, <0x179c3000 0x1000>,
+                  <0x179c0000 0x1000>, <0x179c2000 0x1000>,
+                  <0x179d112c 0x8>,
+                  <0x17914800 0x100>, <0x17814800 0x100>;
+            reg-names = "freq-domain0", "freq-domain1",
+                        "osm-domain0", "osm-domain1",
+                        "osm-rcg", "osm-acd0", "osm-acd1";
+
+            clocks = <&rpmcc RPM_SMD_XO_A_CLK_SRC>, <&gcc HMSS_GPLL0_CLK_SRC>;
+            clock-names = "xo", "alternate";
+
+            assigned-clocks = <&gcc HMSS_GPLL0_CLK_SRC>;
+            assigned-clock-rates = <300000000>;
+
+            nvmem-cells = <&cpr_efuse_speedbin>;
+            nvmem-cell-names = "speed_bin";
+
+            #freq-domain-cells = <1>;
+        };
+    };

-- 
2.47.3


