Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 428FE606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:23:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bMPtbYxD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5421310F869;
	Mon, 14 Dec 2026 17:23:41 +0000 (UTC)
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com
 [209.85.128.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 46E4410EAEA
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 22:50:20 +0000 (UTC)
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4bc2532ec42so17276365e9.1
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 14:50:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797115819; x=1797720619; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Jy/xv68Aou7wPOPqgFF+Vn78RFNbXXNAmRyyUkn/ZdY=;
 b=bMPtbYxD3i/f7fwdEafI4pDnlYE6kmC0rF6TOQbWMPvGPSaPi+llObkrRgSA+Ov11k
 a3N4PMhsLVK3LdL5Koo5jKG3tz3tFcaoCza4ZGtxNM/2aKaSc7HP/JE8P5ASW0ER8oTt
 Qh9Ih/JGv+1TfWO9IAD1uoPb5udcr32YbKEQM/BZCp37zDPgLQJLX2zuULfd+AxQFvjw
 DgO94d8t0HgZbZ6GcolmnwBPYLLfVhEx8Fkn3j+itY5VYRKEqn54Afrxg8Mk6pP++pwW
 BeGaIjs42HFNhIL9bFwjTm1u4sCrofwQkFnCkJWkrgBppZ/J6OVwcVEOdK3l0+ayOlHb
 Z+yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797115819; x=1797720619;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Jy/xv68Aou7wPOPqgFF+Vn78RFNbXXNAmRyyUkn/ZdY=;
 b=BAmnJU2to3Wetp7/PQSt5Ezsp0ZAXb2hzUJQqM9JRdaT9sjx5FRfKC8RJ5yc+fxNYF
 yRydtLC2rXdMf1SXaH9n2el4OKN9HFlhAvEpoeLdgmLtuQp685lyUh6k8INLvbRI6jY5
 vCCCp3URz1iOAQdw/nEbjy59MCfy2R/Ti+FfRJvNUi6pYxgqTVqXui6N11iYWTp09F1p
 TpbsGkwOta2kQFtPI4dpIo7bvyNXy/zRPMtAo/775lqNDjyugNZvVlWdLPEHqaK/xnfO
 2dlcLfhKkelP9JqykqkDzeRnZ71b/SW5jMdpErSZjDeLUnI9ZmoKpAuiMmfPRRO5Jjab
 UwSg==
X-Forwarded-Encrypted: i=1;
 AL+hErGxA4fdGAbPirFG23N0B8SSLtpqO2nxxulouxLMZF455yr6BpYuBJU9DgHIXCSP7SW8lk/EioZKA4M=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+IdOvfallYaINJ7i58DMgD8Ez/BNOjCT8kEY+TpQhQU8w3UyfT
 KAoezDnAZ7hbq44FDpFqBCHY5wM7mTYIAgiw1e2nLUifhEjUhD1BxW71
X-Gm-Gg: AZFdTZe8LLz1pR67MWZKLH7zgr2vZd80JUT4VCy5t1mlHD/+iZIRnw+2SoF+CqrATZe
 07Ba4yVpzvsAd7xJkKz6g4hEKL8+YcdX2FaIaepfw4VQoSZT8SUHKD0wNTlqqMQLuInxu8Cfvsz
 3O0bAU2XADzuisimIurQQZxXAZ9ZgTHMM4zDmjm6cVqEQADHtNcIKsxj4Y6WzQy5++g73wp96lL
 G18iC9jrrj6NqmUHgXFqgbgF9Nls9NC3g9+hX8lUEMb59gIl59HU+n9xZHt9BChZ9KaaP6ramOZ
 ZYCCA+2xPKGxvZvq28BsGjNthI187N7ZC3xqR4osDmfh3Or2GrPxASpI16ZkeaQxVR4Xzufn2As
 rfWTJZv1j/nm3pDEikXCqBkMyILMCMKBJs9T+MfOZX7j07ByrME4f+PMCIlZhvs/rCpXZ6o9Tkt
 TqtiNiBRrMVxjun7FGW3GM1/zlccw04yQIVa1AO5WnA0SKjPXbHNo48PIc8V9Lh8tnI4SuzTitb
 c0nLPQOxqYDjVoVPmOZ6yhnYVW8kGp5pu19ekh1548QeROqOhHKPWMw/HxbOZNAesqi0bwIhrQN
 Zy6NRkF1VO96PfvMQ4WIuOaR5PouUTxs1BvpqpslMyNWHrLoGtGSlcM=
X-Received: by 2002:a05:600c:b8d:b0:4bc:2bf9:ed2c with SMTP id
 5b1f17b1804b1-4bc36816e5emr39632925e9.4.1797115818686; 
 Sat, 12 Dec 2026 14:50:18 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c092:400::5:7cd8])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a7ba3e4sm164040165e9.15.2026.12.12.14.50.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 14:50:18 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org
Cc: javierm@redhat.com, devarsht@ti.com, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH 2/3] dt-bindings: display: Add Solomon SSD2677
Date: Sat, 12 Dec 2026 22:48:14 +0000
Message-ID: <20261212224815.548589-3-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212224815.548589-1-pmazzini@gmail.com>
References: <20261212224815.548589-1-pmazzini@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 14 Dec 2026 17:23:40 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The SSD2677 is an e-paper display controller with an SPI interface. Add
it with the Good Display GDEH0576T81, a 5.76" 920x680 panel as found on
the Veidoo E7 e-book reader.

Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
---
 .../bindings/display/solomon,ssd2677.yaml     | 73 +++++++++++++++++++
 1 file changed, 73 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/solomon,ssd2677.yaml

diff --git a/Documentation/devicetree/bindings/display/solomon,ssd2677.yaml b/Documentation/devicetree/bindings/display/solomon,ssd2677.yaml
new file mode 100644
index 000000000000..3c550a96f73a
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/solomon,ssd2677.yaml
@@ -0,0 +1,73 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/solomon,ssd2677.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Solomon SSD2677 based e-paper display panels
+
+maintainers:
+  - Pablo Mazzini <pmazzini@gmail.com>
+
+description:
+  The SSD2677 drives e-paper panels of up to 960 sources and 680 gates, with
+  2 bits per pixel. It sits on the panel glass and is connected through its
+  4-wire serial interface (SPI with a data/command line), plus reset and busy
+  lines. The waveforms are stored in the controller, so the panel model
+  defines how it is driven.
+
+allOf:
+  - $ref: /schemas/spi/spi-peripheral-props.yaml#
+  - $ref: panel/panel-common.yaml#
+
+properties:
+  compatible:
+    items:
+      - enum:
+          # Good Display 5.76" 920x680 panel
+          - gooddisplay,gdeh0576t81
+      - const: solomon,ssd2677
+
+  reg:
+    maxItems: 1
+
+  busy-gpios:
+    maxItems: 1
+    description: BUSY_N, low while the controller is busy
+
+  dc-gpios:
+    maxItems: 1
+    description: D/C#, high for data and low for commands
+
+  reset-gpios:
+    maxItems: 1
+
+  rotation: true
+
+required:
+  - compatible
+  - reg
+  - busy-gpios
+  - dc-gpios
+  - reset-gpios
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    spi {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        display@0 {
+            compatible = "gooddisplay,gdeh0576t81", "solomon,ssd2677";
+            reg = <0>;
+            spi-max-frequency = <12000000>;
+            busy-gpios = <&gpio2 15 GPIO_ACTIVE_LOW>;
+            dc-gpios = <&gpio1 10 GPIO_ACTIVE_HIGH>;
+            reset-gpios = <&gpio2 16 GPIO_ACTIVE_LOW>;
+            rotation = <270>;
+        };
+    };
-- 
2.53.1

