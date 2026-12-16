Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7A56606A32D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 15:50:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MRiT02TD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0B099112A3C;
	Wed, 16 Dec 2026 15:50:51 +0000 (UTC)
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com
 [209.85.167.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0F988112A43
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 15:50:39 +0000 (UTC)
Received: by mail-lf1-f44.google.com with SMTP id
 2adb3069b0e04-5be3cff0f6cso1851825e87.0
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 07:50:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797436237; x=1798041037; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RasVRzt5BSAwU9nANSyfsH3MNXe+l8Z8yVQSBiyQGz8=;
 b=MRiT02TDREDB+iWIA4cFBmstxQXyqgp99dgwONAOqj2HS8IWAUD39aQnxMgxh7td8p
 BC3IDumgnDLkNP+bpBN1py81wSdarYUI2FJkHdG0foPf0jVFnkZblnGPVZxD1rT13ETS
 tu+cdirIGa8E/YTGyKbzpo9AbHAX69rX5mhl+Nc/H2SJ7mPXIjJ6RpLMBcs7dJbjqtYo
 DdGv6MFMmHDwuMVEYcf/xo70kpF/6F4IXF3QsGkObuL10PERQ9eMH32Zw5pYDG8GTxDo
 GQqkxl0qHSfgAyZIJP/EfpZKS/yJpiO7YtcYovqNd0JCgeMxW2J1lZgdeHrIsF8kZWFW
 EmOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797436237; x=1798041037;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=RasVRzt5BSAwU9nANSyfsH3MNXe+l8Z8yVQSBiyQGz8=;
 b=n8SWNcHyVBIpFk3dAljojbU9hEHdt6z7ewCUis8jvHoLAIqNj9qWjZrwru7siZO5Hs
 L7mLiVe11xWEgffJrsxRJZX3EsIG6tTNAGiMSTGbKfa64OrN/CBpMYcZaoZ1PTuCgpA5
 I/TE9NHAxDhWw8GoQPlQ6r/Jy7KqPA+GfvB8zRDQ65HhZODRiEoCchLtjeV/u/CRlk1k
 iH+jWkXvsWMD9w2IdBis5Uu4Mf0rLQq5cuMFxDZka8hGdYidKyF33T7tfGsbwA+sFAzU
 QluvS3RMNyOPZN6VeMrZKR5qaLpEokVbrVoOyQ0Z387n6ApLloxkPRBy83dDuACwU9w4
 MLrw==
X-Gm-Message-State: AB4q+uGNwQ4ihqGZysHz7cC2ykIIOCxQOauBjuyW12Z0oRGhrzOX6FGG
 2hhpx8VqFBHQwUu3xpsTQpJ5cwxBv3pT72GIaA1FLGuVWkW9bDRhpplL
X-Gm-Gg: AZFdTZeRcWXtoZMgaqA6rfXkfTYy5xfo9sfL/7/xEeo0WDsaYd98quH2bM1jvPkc1EM
 yS2bY0JO2dVaVMjHDYmRomszVrmWJfppQrL6XNqqWpmZiW5WXuIU7rxrA7fCdPkjcUjQ9wwSZwj
 uu2sglWwKqyCcv9MdpYaf2sZr0ZZg5Fbehz4TAFh/iO0QgHNDa/S5MwUV7avQQPh+7KGogwGgDT
 SmYH32gp1k1c4xb10Q9vP5Oz2alIBZ+31DlPUz17A4fh/dEYjuRFZCxMqjWbZMkm2Cc0pooVqnK
 dqG/dR7Es6/1vIY3xbN+Qw8ZOXC95beE1gNlkVNnXQqnlD3Uxz+/KL9GiqIop8kcNMdEJ4megPU
 bssXt1UGOClzf08vO5Ku1T+0JEDC/R6m8YlpABJua0xoTX41HILz6glJxY+OISJYS8ieUBnEx1s
 0LdG8DeERHZ8hv4aFqPlwvRR0bdArXacXhaolBOJ9HFhbnmOVckvomKTjp+siumAttWDQuYukkg
 JL5t9HHqcFPiIVz9fJYJF0kG0XFpbnHVb3M10TqEMBbsYwGxKNHsewTSdB1po1zRWM9SHRN1E3C
 IZUemfgt/rLg6UdzYa6mfIEeDnCO6x0M2yUN/2FWHoVJAOT6dO9wGzWAnqFqIO5XMJZtGUCVd/J
 bheN7iST9dOiAI4dTK19cJd3lQxXTSOM=
X-Received: by 2002:ac2:4f09:0:b0:5c1:513b:5729 with SMTP id
 2adb3069b0e04-5c54dd38c97mr810413e87.51.1797436232566; 
 Wed, 16 Dec 2026 07:50:32 -0800 (PST)
Received: from xeon ([188.163.112.69]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c555607d5asm75285e87.73.2026.12.16.07.50.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 07:50:31 -0800 (PST)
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
Subject: [PATCH v11 07/13] dt-bindings: display: tegra: Document Tegra20 DSI
 port
Date: Wed, 16 Dec 2026 17:49:50 +0200
Message-ID: <20261216154956.405944-8-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216154956.405944-1-clamor95@gmail.com>
References: <20261216154956.405944-1-clamor95@gmail.com>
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

