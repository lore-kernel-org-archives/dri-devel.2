Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30BF7606A333
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 07:52:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cMdrdg4o
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BDBD610E299;
	Wed, 23 Dec 2026 07:52:45 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A990410E299
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 07:52:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2CFDA601C0;
 Wed, 23 Dec 2026 07:52:33 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798012352;
 b=SHAoDIFKRxlLgLZS+6os73JkpWtjzXRC/Po7i5Z4jteR39VuSB4SsAjTMv+mUbt2GKak
 qwWv7t/wNM5xjAllZbJCD2yHahnciIXOkLAyigEpDHz/BBNm8hwGxzYduM2ZSJqZ62wKG
 UL8841Y1VXhrM+VK8kCYlce6Q/ca+4R9fV5p07ZeHQWJ9oFMQIQxyWkfcqp3AwajbcFrL
 EAAKNK/TfCywJshsoDoY5G7+FMTRxObP6XiTG2fK6SHFVfds6aJ9xbSLWmKcW5E/Uep1H
 mg3InDz7qdr7pFiGixODm0kuejipsLOvaqhcnL4M27Nos8p3ZkuZw2C/kGuCFUktySA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798012352;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=EPeI6JqjxT5hLJHLagSks9EOPYwBbVpk8/+h6fkBqhE=;
 b=WCbii+9SvNxvjQoRTyiqAvzFsPukOz30+PtcsUqrA9zXEFUUhi0901zdtXjgAYhaRgDN
 YM6/+cb5pIoe00JO6z+qbwfhpVPPs4WrpCp8aLzRtXfkmoP564DnA4enBf2/vb0gOFovA
 WoFojV3IgfqxK6QPOv1befo7m2IEDwtOntzSd9ztxp4J0YxVAy4FvJEc4vnQ2lXnzlZbF
 v4+Tu2g7q8wHZ0UrpwvGDpujZuKOknYhiC74GyZiO7oMifeQ/INBQ5fT9C0seQXQOh8T5
 AOEezvxp/3/MR+PFl1r2lFHuiOdyx7yA8W2FfqIZurQMLrORGlWCqHnUFg6AwbycJJQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 141E91F000DD;
 Wed, 23 Dec 2026 07:52:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798012352;
 bh=EPeI6JqjxT5hLJHLagSks9EOPYwBbVpk8/+h6fkBqhE=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=cMdrdg4ocVTMmpGNcyg4QLZ1SDyiplv8TO6VOMGiuA5L0Azh5nTj3sdc1T8LhRu7y
 g5VjAxvqfLuhCypIhOASLlaDwnCYgp9Up5ZGEVQLavphMb6WDl3Pvcknnn8DL61Fff
 XZB+K7Fki4GYUcDtSNVrIhydwvh59ClNgbOvwmfaiw0RqQY8ZTrldUl7GsyvQ70lbA
 DNs5u9lcKZtj22gbC6Gv0Y4bmsahBnB+ETtiV9xp8yidHeDtqv1PjQRdQ4jFmCxMw5
 iAqmq7UON0PQnu7211nEwi5Ljw8XEG6h7bZxJ7PbtX1WklQ2qQav4nvIY65e2w6tf8
 Ltfa+kYnncgOQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 8E02656E7F;
 Wed, 23 Dec 2026 07:52:31 +0000 (UTC)
From: Wenjie Qiao via B4 Relay <devnull+wenjie.qiao.amlogic.com@kernel.org>
Date: Wed, 23 Dec 2026 07:52:26 +0000
Subject: [PATCH 3/3] dt-bindings: display: add Amlogic IVCS HDMI TX [3/3]
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261223-ivcs-bridge-v1-3-fafd18e39de8@amlogic.com>
References: <20261223-ivcs-bridge-v1-0-fafd18e39de8@amlogic.com>
In-Reply-To: <20261223-ivcs-bridge-v1-0-fafd18e39de8@amlogic.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org, Wenjie Qiao <wenjie.qiao@amlogic.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798012348; l=3594;
 i=wenjie.qiao@amlogic.com; s=20261223; h=from:subject:message-id;
 bh=Yv8ppRKXd1VqO8ga5M05gnXwcalLGRUV+rMykl5SUsY=;
 b=/Vn7zyd9azZZg3UHHpOGv7v9SORNN+B5GrDU7wdCt2CsTHQuo4NBdWivVO56xziXyso48ghEf
 TEIJKwM+X7PBhRqAjJrfk2cbPYdPDt8uVZdQaKLqKNfrC4fdMhtBknv
X-Developer-Key: i=wenjie.qiao@amlogic.com; a=ed25519;
 pk=cuwaEIAXbeUkQh9w+f/oJ9ZCei1JcBeA854qs492Ab0=
X-Endpoint-Received: by B4 Relay for wenjie.qiao@amlogic.com/20261223 with
 auth_id=1974
X-Original-From: Wenjie Qiao <wenjie.qiao@amlogic.com>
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
Reply-To: wenjie.qiao@amlogic.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wenjie Qiao <wenjie.qiao@amlogic.com>

Add the DT binding schema for the Amlogic IVCS HDMI transmitter found on
the T7C, S7D and A9 SoCs.

The transmitter is composed of a TOP control block that handles interrupts
and the HPD signal, and a CORE block that generates the TMDS output.
Pixel data arrives from the VENC block in 4:4:4 format, and the TMDS
signal is driven by an external HDMI PHY.

The HPD and DDC pins are muxed through a pinctrl state named "default".

Signed-off-by: Wenjie Qiao <wenjie.qiao@amlogic.com>
---
 .../bindings/display/amlogic,ivcs-hdmi-tx.yaml     | 98 ++++++++++++++++++++++
 1 file changed, 98 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/amlogic,ivcs-hdmi-tx.yaml b/Documentation/devicetree/bindings/display/amlogic,ivcs-hdmi-tx.yaml
new file mode 100644
index 000000000000..70b3906f5f86
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/amlogic,ivcs-hdmi-tx.yaml
@@ -0,0 +1,98 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+# Copyright 2026 Amlogic, Inc.
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/amlogic,ivcs-hdmi-tx.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Amlogic IVCS HDMI TX Controller
+
+maintainers:
+  - Wenjie Qiao <wenjie.qiao@amlogic.com>
+
+description: |
+  The Amlogic IVCS HDMI transmitter is the HDMI 2.x TX encoder embedded in
+  the Amlogic T7C, S7D and A9 SoCs. It is composed of
+  - A TOP control block handling the interrupts and the HPD signal
+  - The HDMI controller CORE block generating the TMDS signal
+
+   ___________________________________
+  |            HDMI TOP               |<= HPD
+  |___________________________________|
+  |                  |                |
+  |    HDMI TX Core  | VPU interface  |<= VENC pixel stream
+  |                  |________________|
+  |___________________________________|<=> DDC
+                    |
+             External HDMI PHY  => TMDS
+
+  Pixel data arrives in "4:4:4" format from the VENC block and the VPU
+  interface block feeds it to the HDMI TX core. The TMDS output is driven
+  by the external HDMI PHY connected through the "hdmi" PHY.
+
+  The HPD and DDC pins are muxed with a pinctrl state named
+  "default".
+
+  The HDMI audio output is exposed as a sound DAI connected through the
+  port@2 graph port to the SoC audio controller.
+
+properties:
+  compatible:
+    enum:
+      - amlogic,a9-hdmi-tx
+
+  reg:
+    maxItems: 2
+
+  reg-names:
+    items:
+      - const: top
+      - const: core
+
+  interrupts:
+    maxItems: 1
+
+  pinctrl-names:
+    const: default
+
+  pinctrl-0:
+    minItems: 1
+    maxItems: 2
+    description:
+      HPD and DDC pin groups for the HDMI transmitter
+
+  "#address-cells":
+    const: 1
+
+  "#size-cells":
+    const: 0
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - interrupts
+  - "#address-cells"
+  - "#size-cells"
+  - pinctrl-names
+  - pinctrl-0
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    hdmi_tx: hdmi-tx@fe300000 {
+        compatible = "amlogic,a9-hdmi-tx";
+        reg = <0x0 0xfe300000 0x0 0x10000>,
+              <0x0 0xfe310000 0x0 0x10000>;
+        reg-names = "top",
+                    "core";
+        interrupts = <GIC_SPI 204 IRQ_TYPE_LEVEL_HIGH>;
+        #address-cells = <1>;
+        #size-cells = <0>;
+        pinctrl-names = "default";
+        pinctrl-0 = <&hdmitx_hpd_pins>, <&hdmitx_ddc_pins>;
+
+    };

-- 
2.53.0


