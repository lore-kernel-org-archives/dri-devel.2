Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E519606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 08:36:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=tuxtab.com header.i=@tuxtab.com header.a=rsa-sha256 header.s=2016050301 header.b=JAplvmoW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C395110EEDE;
	Mon, 21 Dec 2026 08:36:45 +0000 (UTC)
Received: from mx.pscan.uk (mx.pscan.uk [51.195.150.36])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9AC1D10E10B
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 23:18:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=tuxtab.com; 
 s=2016050301;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To
 :Message-Id:Date:Subject:Cc:To:From:Content-Type;
 bh=Uywk/Arl3R7xa41ua4hb6gLn0147SPU/Nks1xnlefJs=; b=JAplvmoWPdzsZcObpJo8qYHRS8
 w9l7Yl3andI8hSgD1OnncVHcrpVYN5ZbjkevkySMqx0a0pB7V6HQeMdFpO7ko7NxfplMkvX5Tf8R/
 svb3+NSHqgPr3G45OmnI9/Z/4spydvsb/nquv0W6WDYG91RgpPYY3GAuV2c699Lm22Xc=;
Received: from [2a00:23c8:5aa4:901::1f6] (helo=desktop.lan)
 by mx.pscan.uk with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (Exim 4.100.3 (FreeBSD)) (envelope-from <dieselnutjob@tuxtab.com>)
 id 1xfPXE-000000008ed-0CN6; Sun, 20 Dec 2026 22:37:44 +0000
From: Philip <dieselnutjob@tuxtab.com>
To: Andy Shevchenko <andy@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 David Airlie <airlied@gmail.com>, David Lechner <dlechner@baylibre.com>,
 Heiko Stuebner <heiko@sntech.de>, Jagan Teki <jagan@edgeble.ai>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Jonathan Cameron <jic23@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 =?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
 Rob Herring <robh@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 Thomas Zimmermann <tzimmermann@suse.de>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-arm-kernel@lists.infradead.org, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-rockchip@lists.infradead.org
Subject: [PATCH RESEND 5/7] dt-bindings: iio: accel: Add MEMSIC MXC4005 and
 MXC6655
Date: Sun, 20 Dec 2026 22:37:18 +0000
Message-Id: <20261220223720.483103-6-dieselnutjob@tuxtab.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261220223720.483103-1-dieselnutjob@tuxtab.com>
References: <20261220223720.483103-1-dieselnutjob@tuxtab.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 21 Dec 2026 08:36:09 +0000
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

The MXC4005 and MXC6655 are listed as trivial devices, which rules out
the mount-matrix property that the mxc4005 driver already reads and that
boards need to describe how the sensor is mounted. Move them to a
binding of their own that allows it, together with the optional
data-ready interrupt and the supply.

Both parts have a single supply pin, VDD; the I2C bus level (VIO) is
set externally by the pull-ups. The supply is optional so that existing
device trees without it stay valid.

Written with the help of an AI assistant (Claude); reviewed and tested
on the hardware by the submitter.

Signed-off-by: Philip <dieselnutjob@tuxtab.com>
---
 .../bindings/iio/accel/memsic,mxc4005.yaml    | 56 +++++++++++++++++++
 .../devicetree/bindings/trivial-devices.yaml  |  4 --
 2 files changed, 56 insertions(+), 4 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/iio/accel/memsic,mxc4005.yaml

diff --git a/Documentation/devicetree/bindings/iio/accel/memsic,mxc4005.yaml b/Documentation/devicetree/bindings/iio/accel/memsic,mxc4005.yaml
new file mode 100644
index 000000000..d652fa534
--- /dev/null
+++ b/Documentation/devicetree/bindings/iio/accel/memsic,mxc4005.yaml
@@ -0,0 +1,56 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/iio/accel/memsic,mxc4005.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: MEMSIC MXC4005 and MXC6655 3-axis accelerometers
+
+maintainers:
+  - Philip <dieselnutjob@tuxtab.com>
+
+description:
+  3-axis I2C accelerometers with selectable +-2G, +-4G and +-8G ranges and
+  an optional data-ready interrupt.
+
+properties:
+  compatible:
+    enum:
+      - memsic,mxc4005
+      - memsic,mxc6655
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  vdd-supply: true
+
+  mount-matrix:
+    description: an optional 3x3 mounting rotation matrix.
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        accelerometer@15 {
+            compatible = "memsic,mxc6655";
+            reg = <0x15>;
+            interrupts = <12 IRQ_TYPE_EDGE_FALLING>;
+            mount-matrix = "-1", "0", "0",
+                           "0", "1", "0",
+                           "0", "0", "1";
+        };
+    };
+...
diff --git a/Documentation/devicetree/bindings/trivial-devices.yaml b/Documentation/devicetree/bindings/trivial-devices.yaml
index a8b2b9dea..49de805f5 100644
--- a/Documentation/devicetree/bindings/trivial-devices.yaml
+++ b/Documentation/devicetree/bindings/trivial-devices.yaml
@@ -265,14 +265,10 @@ properties:
           - memsic,mmc5603
             # MEMSIC 3-axis magnetometer (Support I3C HDR)
           - memsic,mmc5633
-            # MEMSIC 3-axis accelerometer
-          - memsic,mxc4005
             # MEMSIC 2-axis 8-bit digital accelerometer
           - memsic,mxc6225
             # MEMSIC 2-axis 8-bit digital accelerometer
           - memsic,mxc6255
-            # MEMSIC 3-axis accelerometer
-          - memsic,mxc6655
             # Menlo on-board CPLD trivial SPI device
           - menlo,m53cpld
             # Microchip differential I2C ADC, 1 Channel, 18 bit
-- 
2.25.1

