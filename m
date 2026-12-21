Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1863606A339
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:35:34 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A3C3D10F7DA;
	Tue, 22 Dec 2026 08:35:27 +0000 (UTC)
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com
 [209.85.128.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 401AF10F95C
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 17:50:03 +0000 (UTC)
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bd999df950so120435e9.3
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:50:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797875402; x=1798480202;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=kblomGqPN7IplR/lCG/Mc7o4El31S+MMHEFB3xO8Jjg=;
 b=tgGuLkdlAV+KnqBUE0a0MzEmYwH7LDZzgU3UvSjfJfJ+eTRZLlvAEiPBMPqtc3wYLn
 /QhqllsOeFgk2CC33+wCNx6DUZGFj5i884/bVaIOm9wF5L72Jx6FXGwjZFl3aiHQQafT
 qqDheW1zb7mSLLFVDkzGaux0fXv157nH4B+TAJtq53dCU9gUrFsyOC8MG4dU3R0Q6OId
 w1dKIzy8h4u0SL4fs3wglOKoM0z7RJ2fKNSTwCZjjsONuubcN27iJFwl+eCOdlZwiDOd
 2vB8QdQ7gWRhVUZ7mke8TAICgD3cTlXs25WDKPqXmhBTnWRXiB3OZA6NkYSKywDIwkN8
 WZMw==
X-Forwarded-Encrypted: i=1;
 AL+hErEuN44jMZ2RFWTvbVmO4236e5QOuhPF9XT6fQmwqoweDQ/HL2ziiwBe8J2jyWWiU7vRf1i6NQmw16A=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEs5CRu+aXDiHSIqy1LZQy/91SdQo/0rpsFJnCAbNXqR7/SbTou
 nsEQ98Xqdll7gDtiF0zhgj1OKxr2bG3bCmEaTowTQEgOF/oU4KsRnHxw
X-Gm-Gg: AZFdTZcJOYpKxnmY3yD3kpoU4f255nzJlRlF4zOY9W1wa5OtQHlHaYYFkaekNh0oKEY
 EoZJOTovX90Oeu7Da7qx+7k+3ESldzp1Vy3CCDKqrbn3knKa8bZs6bAkbiAuyh45HhDRN3YRAbc
 eHy9gULEpgLOZRBUXReozdfVz3T3N+iLy8XFUM2lrRnlw286mB6+gK6tiUhSeE94uaIKI71rmVT
 kb8lfibZQNfPa5XZr/HDiNmBhnbdzVdUXg+tkueJXX8lxtHYcwCIEdpGMJxM4WTssh5hiINpUEk
 8B7tXSvVx1JDNIBrGp/1lTKTrvk8/GtwSelLREmacQYv+bpeCdf05hj3ygtJk9bS0Gv8HNVQYbg
 zjo4dt83tBhlDDITgVwtpI0AVQDYr50cmp2KXSppXn5ArxKYVncscJ9JUXrntB2MJZW0i2D+aT+
 2DQ3RFR1mh23cufAp5riTWDDSYd+9fPctIqLHUwfCzlugoA/okOZNgK9YUOmMXf1vv8Z617j48c
 e+x0+k8asnYxW94Zthzk3eGpJ9XH5uKWctQax0WjpSN45Pe58c/QplSNrT0botKQlcy5uw43mmc
 kql3HuawZ71zsy/nPJVbI9fwa+3+yamoFCHK5+CF9XjjtCU6+lIAHkUCjpr/K0pGm9fdXPgJdrq
 F+j7lq0zA69rMJqlTrpdd37nF3YUYtLbNpy1XaxBb418zHg==
X-Received: by 2002:a05:600c:e54d:20b0:4bd:ca55:7194 with SMTP id
 5b1f17b1804b1-4bdca557424mr26984695e9.33.1797875401509; 
 Mon, 21 Dec 2026 09:50:01 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef9d2c7288sm13643536f8f.58.2026.12.21.09.50.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 09:50:01 -0800 (PST)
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
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org,
 Chuan Liu <chuan.liu@amlogic.com>,
 Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v2 1/3] dt-bindings: gpu: mali-bifrost: add the Amlogic T7
 compatible
Date: Mon, 21 Dec 2026 17:49:56 +0000
Message-ID: <20261221174958.478862-2-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221174958.478862-1-tanure@linux.com>
References: <20261221174958.478862-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 22 Dec 2026 08:34:16 +0000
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

Acked-by: Conor Dooley <conor.dooley@microchip.com>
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

