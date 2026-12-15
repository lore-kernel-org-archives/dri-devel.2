Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9079606A331
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:34:37 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 07BA8112539;
	Wed, 16 Dec 2026 08:34:37 +0000 (UTC)
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com
 [209.85.128.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 43E1C10FD5A
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 10:36:17 +0000 (UTC)
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bd882d75dcso5376225e9.0
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 02:36:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797330976; x=1797935776;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=CZQUhN9TkjkUit1aIVub8JdXJn7w1FAWqYuRj9r/ZU8=;
 b=xyvKbHmWRQyIptjp0JnQQsZCy6HdPN125U5eY9gDHijRhM+dBQ/uqDXMaxHmFniK6z
 SgVJkaCLMDIZfXD1+fkbP01vbz2d2XxoFcXH7iniOIXkFfeYNQO/m5h+85FySgNE1uhP
 5HKKjGPTIdXL7aBC1tfG7z3gV4qdC8SQFanpSQdYUCNT9eqwv4aIR4UqtHlK+2XoHToy
 DN6IMtpQgvA6UKaiVc0KaRLIn9dJp6yOTGc6GMaDK//Ju3s+3mgZVl8W6jTDnVRspAmn
 8Zc+uGVxiCjQABgJul/Q+ZzqH+8VRiPP0F1FEbrQYOfnLoqW5hJ/EPEk1m3UxpoGMgSj
 Enog==
X-Forwarded-Encrypted: i=1;
 AL+hErEThm31qwIpY4dc5wdeZjcxgjuVB21pY3ewEUWafA6aX8ed+ghZCpS5Wi3Zcs2nm6MrPKpNUMO734c=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/X870kkIx9UpKcwLZTWXzjY2Tp3a8LKyVLyFMFz66onaNxod0+
 xtA/6een44vf5xazkU1NvQBZGj803dBNn+4EyRo3qvBm4EhCmaYlNONn
X-Gm-Gg: AZFdTZfQzcHxWAMc76gBOP/ONN+ZD3BeztUHst3X+1+hiEFGURfWntjWgV1Ppl2hMsk
 w0dnapxg7FhKSWTektAcHwsICxekJPv8TIdBpTZzd5PeEJUBTLqE63uzMbpb7XM9Eu++TvqtqNl
 TPqcH8Xx6RxGX9WtFbGp2+dCPuew6rHYac1013cGwOQ59ZWrXT1wltEANlXbgLxZTFF8+ag7LNW
 +Rj/5b1/s1tjHMbQp1QxMbOpWY5V1YSUAHMzI4Ro+oTa9kOy6mu6OsRvtFhc1HF0RdbbCc0+g8R
 vfPwtMEDp4QobGwuamnWpTcltVm6Wpsn8mM0waelVYxEWzhD9vvYeUhHv/zjNBQ4wHj28W8t8W6
 htpCg+r3XVejAgTRU19PYstQDNiyAg5Ox7DJOLz9QY3AaXRlnDSSb4v451wzwLxFTN/DCprs0wG
 ycJ5fAcy/RgQ1l+m/Xi+wRoHQUZouKHsg/iGe/UPqqywOxY5Qq4q6PuU2/m5DuayZDrevDxdKyL
 GEDWZFhuIUY8HO6fITA7B03w8XZKLvMsU9hEx0aJHgRPDqg9VUmiQ+mUGJvlq8mWwBgUyEH8sor
 F714gGAulO3yBEH5hBdMEnM8xS/EZSkvoNR582XUYSTIe1D/3WQ9C7t+2w6pusMV0CxpaG9cPgX
 2kJp0+KR8WtkXlt5besMcSqu6
X-Received: by 2002:a05:600c:8b34:b0:4bd:7f88:421f with SMTP id
 5b1f17b1804b1-4bd8b933cebmr36516855e9.1.1797330975555; 
 Tue, 15 Dec 2026 02:36:15 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e977cf782asm2611452f8f.6.2026.12.15.02.36.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 02:36:15 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Boris Brezillon <boris.brezillon@collabora.com>,
 Steven Price <steven.price@arm.com>,
 =?UTF-8?q?Adri=C3=A1n=20Larumbe?= <adrian.larumbe@collabora.com>,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org
Subject: [PATCH 1/3] dt-bindings: gpu: mali-bifrost: add the Amlogic T7
 compatible
Date: Tue, 15 Dec 2026 10:36:09 +0000
Message-ID: <20261215103611.49320-2-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215103611.49320-1-tanure@linux.com>
References: <20261215103611.49320-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 16 Dec 2026 08:34:36 +0000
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

The T7 has a Mali-G52 GPU, like the G12A, and needs the same Amlogic
power-up sequence in the driver, so it falls back to the G12A
compatible. A T7 compatible first in the list lets the driver handle
a T7 difference later without a device tree change.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 Documentation/devicetree/bindings/gpu/arm,mali-bifrost.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/gpu/arm,mali-bifrost.yaml b/Documentation/devicetree/bindings/gpu/arm,mali-bifrost.yaml
index ece2b637cd41..dc26e2a9871f 100644
--- a/Documentation/devicetree/bindings/gpu/arm,mali-bifrost.yaml
+++ b/Documentation/devicetree/bindings/gpu/arm,mali-bifrost.yaml
@@ -36,6 +36,10 @@ properties:
               - rockchip,rk3576-mali
               - samsung,exynos850-mali
           - const: arm,mali-bifrost # Mali Bifrost GPU model/revision is fully discoverable
+      - items:
+          - const: amlogic,t7-mali
+          - const: amlogic,meson-g12a-mali
+          - const: arm,mali-bifrost # Mali Bifrost GPU model/revision is fully discoverable
       - items:
           - enum:
               - mediatek,mt8195-mali
-- 
2.56.1

