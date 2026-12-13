Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26D94606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:24:52 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 029D910F8AD;
	Mon, 14 Dec 2026 17:24:51 +0000 (UTC)
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com
 [209.85.128.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 76A2F10E2E6
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 10:04:30 +0000 (UTC)
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4bc39f8eb98so3828475e9.3
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 02:04:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797156269; x=1797761069;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ld2EVjszuDjAL0CXULv2izihqkE2nbLNmLBM9QPIIgM=;
 b=Gczeui3wPgJUCNnG8c4cnDys5HG8oF8tq/n9s84/Jhd34LKS1IcDpBUSwwp+KWlRbA
 7yjG4NIW3BAVUy0FOqjsl5eJxqrWFW/kGQebKGLnHrW6VyoVbBC+/4YguVh+LYBhWu8d
 sktzPVaPcXRr4gSDxeYxQaN/7IHHQ7+Bzg3Ez9glznoldJkGqZM/xqjDwCdhm/DgJQb2
 P7gOQxDP/ZaVkhlOPVPAf9Nx/SL9rBJ7Kho29qh3GypEiiCXhjHJW+2j8R+Of1ir3OjJ
 6fHBgrOh9/RjVolqOKQjv50l8ujXpJM0wPRgwyz5E0s57w0x6QjrwYFllOvy8gJ6e7ab
 MNcw==
X-Forwarded-Encrypted: i=1;
 AL+hErGqQ/iLGKocH7yzwaqMHg+0XEv5i18Tv0ivN9xCdazCj2JRvEvs5ryq9QFWm8JSRm+GO9Z1vhjFk9Y=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/WXq8UK2EwCNA1zAl1gJDrZ5/fMFdC3luRdBLhQqKnelVw834R
 RcOHhC2YhbpWM9m9M/CcgpgeUNia5YxO2nIah+Pofo5bIXZdwYQ/bliW
X-Gm-Gg: AZFdTZePuG0tX02y6qdMIdtMnHuAHlSQeycsCllincxF1BHi0NhDqCzgwBBwkhujPZG
 pH/QGy3liN6DobUIhJGNxSxu9PrWseiD06WJoooBGtYlZFQTJ+GAeY1YOOynNcfSWFA29gsp2nX
 oqvfxW8OKWwbf22+L83BVGpefmKXluRydWwBsGI/s2AbU9d7vyhkLszKTN+BfbGnGcEamIWDQAb
 4MbE0hUx6HOPSTT2+8HX73Pghgga81wbYAdKhHBrVYhnmnkY5t6huq/Kv2ezCcpIeQVjfiY/rau
 I+WSr2mrTak2YyUR7GeZetNyr6hTAaWfCKv4MjmYhkj+UtL71H94pUjtt3FxV0TzRuJ8aPS37t2
 47bxx6IV1AxbmipQbsKoK0Ou03sZDF0oRScPZzJTBuczKM5MZf04rjYWXCIdxQiROTfdJBxdbcG
 tmSlGbGalxi2Sp1FEOVCWg52Q49s6nd4k5Tju2288su02wqbojXlQNPQhEtzRenZIUkGra6XCgo
 wXtzSkMPlPYkFr9ydDUxycDaULELrw/D85WXHofEpoHTnKJJxZUvyAg7fpBAYPTrGw1l+1c9uRh
 VLTfOAZQfTPCQwZLlEOkZCU9dri222dWO76Yn22SOGciirrEB156uIosLgNqrU4oJyO/Kg7sXxe
 B0brmVDUNe5WqAO1OHObyqNXq
X-Received: by 2002:a05:600c:8887:b0:4bc:39e5:cdd1 with SMTP id
 5b1f17b1804b1-4bc39e5d217mr28081225e9.5.1797156268790; 
 Sun, 13 Dec 2026 02:04:28 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 02:04:28 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Lee Jones <lee@kernel.org>,
 Kevin Hilman <khilman@baylibre.com>, Vinod Koul <vkoul@kernel.org>,
 Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Manivannan Sadhasivam <mani@kernel.org>,
 Xianwei Zhao <xianwei.zhao@amlogic.com>, Jian Hu <jian.hu@amlogic.com>,
 Jianxin Pan <jianxin.pan@amlogic.com>, linux-amlogic@lists.infradead.org,
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org, mfd@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-phy@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org
Subject: [RFC PATCH 03/22] dt-bindings: power: amlogic,
 meson-sec-pwrc: add the T7 power controller phandle
Date: Sun, 13 Dec 2026 10:04:02 +0000
Message-ID: <20261213100421.907799-4-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On the T7, the secure firmware switches the power domains on and off,
but it does not touch the memory power-down bits of the domains. These
bits are in the power controller registers. While they stay set, the
memories of the HDMI transmitter are off, and the transmitter does not
work even with its power domain on.

Add an optional phandle to the power controller, so that the power
domain driver can switch these bits. Only the T7 accepts it.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../bindings/power/amlogic,meson-sec-pwrc.yaml | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/Documentation/devicetree/bindings/power/amlogic,meson-sec-pwrc.yaml b/Documentation/devicetree/bindings/power/amlogic,meson-sec-pwrc.yaml
index e608a0c75961..a28455910532 100644
--- a/Documentation/devicetree/bindings/power/amlogic,meson-sec-pwrc.yaml
+++ b/Documentation/devicetree/bindings/power/amlogic,meson-sec-pwrc.yaml
@@ -32,10 +32,28 @@ properties:
   "#power-domain-cells":
     const: 1
 
+  amlogic,pwrctrl:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      Power controller registers that hold the memory power-down bits of
+      the domains. The secure firmware switches the domains, but leaves
+      these bits to the kernel.
+
 required:
   - compatible
   - "#power-domain-cells"
 
+allOf:
+  - if:
+      not:
+        properties:
+          compatible:
+            contains:
+              const: amlogic,t7-pwrc
+    then:
+      properties:
+        amlogic,pwrctrl: false
+
 additionalProperties: false
 
 examples:
-- 
2.56.1

