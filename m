Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C00C606A69D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:26:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ooCn6w9q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 85498113874;
	Fri, 18 Dec 2026 16:26:12 +0000 (UTC)
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com
 [209.85.167.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6078211385A
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 16:25:55 +0000 (UTC)
Received: by mail-lf1-f42.google.com with SMTP id
 2adb3069b0e04-5c39f13dde3so1490456e87.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 08:25:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797611153; x=1798215953; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RasVRzt5BSAwU9nANSyfsH3MNXe+l8Z8yVQSBiyQGz8=;
 b=ooCn6w9qbuBgwjRo+9UdOeRcNA/UCAjNuV2fytUC9UcXUucvqduzCI9KQofnu+Q7hX
 u3UD07BXLP3F7OxlWqMGP1PcaNMR4CzVK4BzaF2Ldn0mGC1gULL8E29pYnGUK3e+RN/x
 GpzHPKz4LnEcF9HzZG/vJoM1CDaabJzUxLhEkEnoC/T/ej/J1DZpFy5epRiV3NHK4nLE
 WqxkvMswCuIB3rIdP2pzMF+oSNFYn9BPTo4BACiE7NLiUrP6X3A9Wk9Rldabex++4AcI
 Vgpbw8sHLmiNUS9w+5PuyqeE+eqe8DcKb8bZONXFtUqM+QkN9Zgpvo+a+q5ZpPh3RqSl
 Cljw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797611153; x=1798215953;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=RasVRzt5BSAwU9nANSyfsH3MNXe+l8Z8yVQSBiyQGz8=;
 b=NEospXrBifsLqEdsvTNsDxtwsRGAj0qvLQvCQ30o6wsa4WMybFrlekIF0BOLHYyhZf
 LUXtC02M1ow8hgmMWFteC3XMe22S3RC/pANzrKhBOBuBrvz45kXNemAtrEdsZJIeKiud
 JR9LU50pGY7j1nJZ26Lt6qKxF+8ZBhBIYwmhi97lF6VFAu38ywkCK3zfgiPcUzeDRexR
 Awi4kIeSHRPznc4AiSOUfYhk4NzoaiCtTzMefGL6Z+rfuwDocNEIBm/I+5Yh+ZoqMb1V
 CkBnNeB/feqfevZsPKTewT6kVIrYf8uzVvfCV5beLBEGzf1dsQZ5AkIN76IC7R4VNiqE
 JWag==
X-Gm-Message-State: AB4q+uF8/6vXZ3DUXSp7Rh7tm77NuBOJjYD2+I4bH0uOTVgUxLpyawWz
 DdPdYMFgM8xpvAN+Saojmy6KjlCCRZOTU2LjwakrnfFaXB6ITdkECst5gSzUhQ==
X-Gm-Gg: AZFdTZcajusHOxs4iXrx5lho+Hidl1cXVW8Zpsfc1uiv/5zTvqxKcF8roEXFyhVZAn+
 IcphE4s5LHR6hmhk3DpZIheF5kpOMD//DuoTXDde9wZEuaCOc8NlzTQkwUJR1QXZeyh4bzYwfcq
 C0vYgagYy7V7EZBVe9m/tRCTBk5dxi92qcQYvfN1X1Sjdk7iVwFMokFS32qcY0bW7ZD884bz9BI
 H0BWbKQOvqTMMhSvvPDRQElAQGev4WIdYa11/ThNhuw22GpGq0gbTsu0/jlwFKnIpY4GzUbWjef
 Ualv/svs2ufeo2citI3dz+Ba1BTDLjEhFHj7JOvHR0Ich/HNH3AJ1tYVqs5O5YEkqDgDTlLKE+g
 fzFwGTOaA8mmzshOpHhotihe1quHOyj0Edlkx3KS2K7BgPWiDmnVtqUjzBZpuHvigrDbLujE2gD
 NX9DItBYrSQUuxdiPHp7qw0v8xJcOD2CMgFB/tVbmGb2RYsO4Lt3/P/DDFg2aeVU3i2lIOhYn4A
 7fDjhOZTEH89eNGvF0PIC9pxRvsDeQO5185YVzz2SqNFXfwG0yv0w8NA8BfPg4ZrZloGN6+uj2F
 SxUZjOsUMu4StGe+bVUrc1J3uULbzjxPKHpQT07+HpbYwD+7HhyGt8J4YkNOJWDYvQgYJQKyKSq
 XihAPkTUOrEgj//5kv51y3ruS+jIWGVo=
X-Received: by 2002:ac2:4e05:0:b0:5c3:3aba:ef1f with SMTP id
 2adb3069b0e04-5c56cdd94acmr735838e87.48.1797611153391; 
 Fri, 18 Dec 2026 08:25:53 -0800 (PST)
Received: from xeon ([188.163.112.69]) by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3bb82c1183bsm12371331fa.24.2026.12.18.08.25.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:25:51 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Thierry Reding <thierry.reding@kernel.org>,
 Jonathan Hunter <jonathanh@nvidia.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Mikko Perttunen <mperttunen@nvidia.com>,
 Svyatoslav Ryhel <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v12 07/13] dt-bindings: display: tegra: Document Tegra20 DSI
 port
Date: Fri, 18 Dec 2026 18:25:01 +0200
Message-ID: <20261218162507.144870-8-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218162507.144870-1-clamor95@gmail.com>
References: <20261218162507.144870-1-clamor95@gmail.com>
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document the optional port node, which is required for correctly modeling
a dual-mode panel.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../bindings/display/tegra/nvidia,tegra20-dsi.yaml          | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dsi.yaml b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dsi.yaml
index 59e1dc0813e73..0f4837648d179 100644
--- a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dsi.yaml
+++ b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dsi.yaml
@@ -83,6 +83,12 @@ properties:
       gang up with in order to support up to 8 data lanes
     $ref: /schemas/types.yaml#/definitions/phandle
 
+  port:
+    description: specifies the connection port for the dual-mode panel
+      and is required only when the panel is operating in dual-mode
+      configuration.
+    $ref: /schemas/graph.yaml#/properties/port
+
 allOf:
   - $ref: ../dsi-controller.yaml#
   - if:
-- 
2.53.0

