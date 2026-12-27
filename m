Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B814606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 07:16:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bpV8T5kl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3CCC610E47E;
	Sun, 27 Dec 2026 07:16:04 +0000 (UTC)
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com
 [209.85.221.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F377510E3F9
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 07:15:50 +0000 (UTC)
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-4f1540b4945so822010f8f.1
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 23:15:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798355749; x=1798960549; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vUUVUgB/HSgaayzJT/LF592re9RofY3vymiaeHicwNs=;
 b=bpV8T5klG2SnFoHZjSKm1w68wxxVPxKNIsNlpx9+ErIMyPB3rNRd6BphvCn0oOHID5
 92mYxF1Wu9ivaNHDgSu5pBEn6sFPIkLIShgRJO1PaJXnL9/X3lyaKorxUj0zKDyJEP3q
 tDFxd8K2kDR8Jh999+gcIFyd44P8KB4qJJuOvK5sbbOrxqI6/8uJwqjuVyODh3FmZy3p
 IZ51rth2ZS72mtklh16MFJbFOiSLVEvikVJkjRPaRuXLJmRZntU+9UzG6ZC1WQK8bKFx
 7ZEuB/dMFpxvATtFHr14dDIPAKRCO0NBiFTF2EtDkXlVaDNWETYNSgSfvsUMBtJSAQyy
 vhTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798355749; x=1798960549;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=vUUVUgB/HSgaayzJT/LF592re9RofY3vymiaeHicwNs=;
 b=XR8giAzRWGLSazWex697PvKrZNw7xoOKbrqv4ag3GX5KrU9zpvnYBGvky8YBNLGowO
 5B0NRSwYF1IQzR1RcewgMX9V4N6WAWkq+/Yz29niajYIbsglDWi5BH9mEw5pLD8nfAzB
 lSnWRBz6y6udN6ZknHprpjoHzWJw0qJEhevH/JT9INWYz8N1uUH3hb1+JeZY1y2tnchK
 b00Pg6X82QCjbgYgqCM6KPHMkzZs8A1ULQAfq+8C1eErCQcw87d6La0QnYnu9Wdm8v+O
 tx3KRAei3NcOYT2NKKATwn5frECxEbBSWgw/VWGiA9UGCOxW239E+KSdjWt4yv4HP3/F
 Xdhw==
X-Forwarded-Encrypted: i=1;
 AL+hErH0r0ni56fvg7S1QiUmFceUg1ZOVhNQ7PQBQgIxwwSVnBhYUMHj2YKKJDYiXcj4m/xrToOEEOSAhMA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE/OI5zQSXbrLzGznObwxXMwBcDpkkPlrNrMHz5AhahSrkEGLYF
 hY+bv0vrUG0nvYPaxzPT/OMgO6fxEH4dyC3Ne5QfA0J5t965tqG8v9rp
X-Gm-Gg: AZFdTZdYvn6vm1AwW27rEKfKEy2k9QyRNQS+4mQIzuBbBFHcHhz+NJpnETcQK3kb5UH
 x6YRoRoRRm+GuSp89ju64lfjhVIM09XnHNPt5/DJC+PB6rti5V280l2IqwkZ/4fmMF7sG8bhARQ
 72MPwBK/zaFY/xsj0UxiTY9nVv8ulkQyBVrcSduVZtFJKlrlRDYi75lXdowA4Nn2oQwzmaisKsN
 NCFk6BnqgoCtiHLkxnfJtkD/G+g04f0DoKPaY863sUizOxTkQO+zLmJQwKWrag3H7qTt5WpUmKE
 vZSuzv9g5ho1kBeoHaNl7dwI35cAGj04xE2K3o+uyZEZgsKuDUpSoUZ61srjvpKJOdgENt+H/N6
 avjH0WJuag3SotdxcMIaNiXwMERx1q3Nn87ukmAc0C/7NxptxBwBrI6c8QBecYa/wauOu4U69rB
 Nn7nYCer95UeUiigJiYq7cZeDRX+VuyZum1xj3r/IOVdznQRnQLdKs3rYIzBbvLtiV3pZPq76zU
 +jJ6OuV/NOeUg3MV00wOMgvQZJBBTk4R8OSq3VTSKA5rmYMJvP2g95B/WqnChKmHcjGgKEcGDxB
 SUcmnbH7/k0hAHzetfmDF9RJjDmW3/xD3ZwSkF8qt5ZMFcTmG7uETkOiO+jlIPLYyahEPpXmxQ7
 T/5ig1rRjHT2S6oveYHuYcrtEukJL7iegPRkwOo/wdqE9
X-Received: by 2002:a05:600c:4747:b0:4bd:8348:62ab with SMTP id
 5b1f17b1804b1-4bdcf8c089emr267157965e9.34.1798355749130; 
 Sat, 26 Dec 2026 23:15:49 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (85-67-246-30.pool.digikabel.hu.
 [85.67.246.30]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdccbcc642sm346374725e9.0.2026.12.26.23.15.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 23:15:48 -0800 (PST)
From: Abdur Rofik <rofikcoga@gmail.com>
To: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org, linux-input@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>,
 Abdur Rofik <rofikcoga@gmail.com>
Subject: [PATCH v10 2/7] dt-bindings: display: panel: add LG SW43103
Date: Sun, 27 Dec 2026 08:15:39 +0100
Message-Id: <20261227071544.11513-3-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261227071544.11513-1-rofikcoga@gmail.com>
References: <20261227071544.11513-1-rofikcoga@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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

Document the SW43103 FHD+ AMOLED panel used by the LG V60. The panel
uses DSI command mode with DSC and DCS backlight control.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
---
 .../bindings/display/panel/lg,sw43103.yaml    | 67 +++++++++++++++++++
 MAINTAINERS                                   |  5 ++
 2 files changed, 72 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/panel/lg,sw43103.yaml

diff --git a/Documentation/devicetree/bindings/display/panel/lg,sw43103.yaml b/Documentation/devicetree/bindings/display/panel/lg,sw43103.yaml
new file mode 100644
index 0000000000000..971547c48bd6f
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/panel/lg,sw43103.yaml
@@ -0,0 +1,67 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/panel/lg,sw43103.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: LG SW43103 1080x2460 DSI cmd mode panel
+
+maintainers:
+  - Abdur Rofik <rofikcoga@gmail.com>
+
+description:
+  The SW43103 is a 1080x2460 command-mode AMOLED panel used by LG V60 (timelm).
+  It uses Display Stream Compression (DSC) over a 4-lane MIPI DSI interface.
+
+allOf:
+  - $ref: panel-common.yaml#
+
+properties:
+  compatible:
+    const: lg,sw43103
+
+  reg:
+    maxItems: 1
+
+  port: true
+  vddi-supply: true
+  vpnl-supply: true
+  reset-gpios: true
+  enable-gpios: true
+
+required:
+  - compatible
+  - reg
+  - vddi-supply
+  - vpnl-supply
+  - reset-gpios
+  - port
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    dsi {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        panel@0 {
+            compatible = "lg,sw43103";
+            reg = <0>;
+
+            vddi-supply = <&vreg_l14a_1p8>;
+            vpnl-supply = <&vreg_l11c_3p0>;
+
+            reset-gpios = <&tlmm 75 GPIO_ACTIVE_LOW>;
+            enable-gpios = <&pm8150l_gpios 4 GPIO_ACTIVE_HIGH>;
+
+            port {
+                endpoint {
+                    remote-endpoint = <&mdss_dsi0_out>;
+                };
+            };
+        };
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa26..3b8ba73aa2bca 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -15209,6 +15209,11 @@ F:	Documentation/ABI/testing/sysfs-platform-lg-laptop
 F:	Documentation/admin-guide/laptops/lg-laptop.rst
 F:	drivers/platform/x86/lg-laptop.c
 
+LG SW43103 PANEL DRIVER
+M:	Abdur Rofik <rofikcoga@gmail.com>
+S:	Maintained
+F:	Documentation/devicetree/bindings/display/panel/lg,sw43103.yaml
+
 LG2160 MEDIA DRIVER
 M:	Michael Krufky <mkrufky@linuxtv.org>
 L:	linux-media@vger.kernel.org
-- 
2.39.5

