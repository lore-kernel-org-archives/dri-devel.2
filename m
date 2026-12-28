Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AD39606A687
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 17:29:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G/U7Bj8J
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C88B110F082;
	Mon, 28 Dec 2026 17:29:44 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 077FB10F07A
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 17:29:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E4F9943D78;
 Mon, 28 Dec 2026 17:29:37 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798478977;
 b=D7kA3Sh83AYj6Kampv39NFbw/Bm/Ua+75FV+rFgnKfYmXStwk47zQAI0CH79jolmLqyz
 w0lu+2+BdJqULXvz8vqAzsRdHUfm7JlV+bMrhmzio7xTFYaZSzjWluDvJ/rIrYTACUe0z
 q/nilgbGowRDGNij2boRD4Yaqg0ChQBNcLEfs77/C1rd6B89OBJQJX6HoW2wjQJBnDet8
 DOLaWve5YhotqeL4icJ8KA1A6EYiP09Qq3AhZrW3maPW2tUMy/HgCDCm7vFiltuPV3/nW
 MyZBLDuKgGfBih+XcjoDh0eysVUB4xUNGmQMDWBz2RmV3ACWuAvXS0GjbPjusg8ve4w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798478977;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=TxYv31oo08RszXU/QrSQ4FV2xms7w+vYEqCs4Gwm7+Q=;
 b=W+Y9tYvGt0x2n4vavZNRwn5jrd/98R1eVsugX34LvYNzB4/V0gOXGLBHvwGUiCTmNFB1
 iiBFWZ7IiZtUsaPgKOOod/qRjVJhoE84odFDbelM6GcHjM+65rRRAqsrxO+UfhQWeHCZ4
 dHlXp3pRfAttelC111kGO3gwPNQvpm2xk7Xao0JIzfE9vWUdI+hbyCamlF8LrFcW0czVJ
 qVqfLgxYr8DbQdq/OgukKWopPH8ePeIwK7hL1dmsMGusuZ3f5AO6+KKjH+zb2Cb9GM0ic
 TJ2Y0sZJYkxjfixcG8v8lgy1zCGUyBOAEsZxFeNj4vvkrWlfL95G4f58MC/Ij4CAP8Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id CAED31F000DD;
 Mon, 28 Dec 2026 17:29:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798478977;
 bh=TxYv31oo08RszXU/QrSQ4FV2xms7w+vYEqCs4Gwm7+Q=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=G/U7Bj8JFc3mH09zNr35c5/z+mjBVKumJxKaM888BOQzFUKdq8DY2pr5V/pkR53gQ
 YKXKQsOYkmiZUsIjLFGgEUic4RBzzLB7fS3bQtXKIBhgkjUTvFEQhmrlH9eJ0g2EZj
 PJfXMdP2+S1dfib2PwRSSjK5rD9wVH3TgtDs0VsHxzpezlv3avVdsMkUKlZZsAMlG/
 vjBw4E0tpIXZt2wsEgPxAHHJwbI0ij37W55i8R8XgnmwsPOOqK6cOiFlR9C3HTPn6Z
 8p2zEGRh24qpXZpNSxNe/gOaB/uHMXu6Q5nsZznWv/6FNZZhYDm8n6t6JjDLRzUAAk
 QeafUNry6E+1Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 540965841E;
 Mon, 28 Dec 2026 17:29:36 +0000 (UTC)
From: Ronald Claveau via B4 Relay
 <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Mon, 28 Dec 2026 18:28:40 +0100
Subject: [PATCH v7 03/11] dt-bindings: soc: amlogic: meson-gx-hhi-sysctrl:
 Add hdmi-phy child node
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261228-meson-drm-create-hdmitx-phy-v7-3-69cab331c28c@aliel.fr>
References: <20261228-meson-drm-create-hdmitx-phy-v7-0-69cab331c28c@aliel.fr>
In-Reply-To: <20261228-meson-drm-create-hdmitx-phy-v7-0-69cab331c28c@aliel.fr>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-phy@lists.infradead.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 Ronald Claveau <linux-kernel-dev@aliel.fr>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2447;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=Xa98Q2v0P9AbVWzKTqoVWLxaSWVf5k0GTfK0VLATfs4=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7bRnPKfmX3FB4MKBPUUVO5cmM/rnF2gey6DMa73gvb1a
 6zW/5Z2lLIwiHExyIopsvTPtTzx7vLRM1/3qKfAzGFlAhnCwMUpABN5MpHhf6nsu9CcWdI+5soX
 36WJzFvUkNHDs3he+oajCa3G7Xsiqhn++xzT9vGwkZfJUtLOaBe35pRMzVHpebl24SLbattkO1Z
 eAA==
X-Developer-Key: i=linux-kernel-dev@aliel.fr; a=openpgp;
 fpr=DFD863F61375BF917F0012173953305EF1D0EC3E
X-Endpoint-Received: by B4 Relay for linux-kernel-dev@aliel.fr/default with
 auth_id=744
X-Original-From: Ronald Claveau <linux-kernel-dev@aliel.fr>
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
Reply-To: linux-kernel-dev@aliel.fr
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

The HDMI TX PHY found on Amlogic Meson SoCs is a child of the HHI
system controller.

Add an optional "hdmi-phy" child node referencing the
amlogic,meson-hdmi-tx-phy binding, and add it to the example.

Also add "#address-cells" and "#size-cells" properties needed to
describe its "reg" property.

The node is forbidden for the other system controller variants.

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 .../soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml  | 23 ++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml b/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
index 285edac4c082..137d3b6aad9f 100644
--- a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
+++ b/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
@@ -36,6 +36,17 @@ properties:
   phy:
     type: object
 
+  "#address-cells":
+    const: 1
+
+  "#size-cells":
+    const: 1
+
+patternProperties:
+  "^hdmi-phy@[0-9a-f]+$":
+    type: object
+    $ref: /schemas/phy/amlogic,meson-hdmi-tx-phy.yaml
+
 allOf:
   - if:
       properties:
@@ -80,6 +91,8 @@ allOf:
 
         power-controller: false
         phy: false
+      patternProperties:
+        "^hdmi-phy@[0-9a-f]+$": false
 
   - if:
       properties:
@@ -104,6 +117,8 @@ allOf:
           oneOf:
             - $ref: /schemas/phy/amlogic,g12a-mipi-dphy-analog.yaml
             - $ref: /schemas/phy/amlogic,meson-axg-mipi-pcie-analog.yaml
+      patternProperties:
+        "^hdmi-phy@[0-9a-f]+$": false
 
 required:
   - compatible
@@ -124,6 +139,8 @@ examples:
         sysctrl: system-controller@0 {
             compatible = "amlogic,meson-gx-hhi-sysctrl", "simple-mfd", "syscon";
             reg = <0 0x400>;
+            #address-cells = <1>;
+            #size-cells = <1>;
 
             clock-controller {
                 compatible = "amlogic,gxbb-clkc";
@@ -155,6 +172,12 @@ examples:
                 clocks = <&clk_vpu>, <&clk_vapb>;
                 clock-names = "vpu", "vapb";
             };
+
+            hdmi-phy@3a0 {
+                compatible = "amlogic,meson-g12a-hdmi-tx-phy";
+                reg = <0x3a0 0x1c>;
+                #phy-cells = <0>;
+            };
         };
     };
 

-- 
2.56.1


