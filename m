Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC096606A320
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 11:43:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nJdt5aav
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E6ECA10EEFA;
	Mon, 30 Nov 2026 11:42:53 +0000 (UTC)
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com
 [209.85.218.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AF87E10EEF8
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 11:42:28 +0000 (UTC)
Received: by mail-ej1-f42.google.com with SMTP id
 a640c23a62f3a-c516a192844so1174847366b.1
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 03:42:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796038947; x=1796643747; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RasVRzt5BSAwU9nANSyfsH3MNXe+l8Z8yVQSBiyQGz8=;
 b=nJdt5aavWbufYkcja5rWIZp+F0yX8+NuxjmXNHH0i7GFVScWVsovDgc2uGteSRjfgl
 Gs34/v4z9KI6WccBvXe7uLEx4VJeUdbBwXfn42ZbdXXXd2w8XzKKz+Smdk+YXFh9H++L
 DSZvLhczlQ4Zd2C/ScSd3tKr0Jnn7wsRNo6naoQeaexas/S8SrMjMNZ6vk4NPQf8Myz3
 ZBXuq/lRTEX9gFkVAuGpyA6RNORq6MxlpMEJO1Qe1havGKY9HC+esGiXdY5vh/BmUB5m
 FIrQZWBylEFCXr2c53CIKF8G7JsfuCab63TymwMhvQFBZHPIgJwxQnRpMAqzGIEFP6hY
 ORRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796038947; x=1796643747;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=RasVRzt5BSAwU9nANSyfsH3MNXe+l8Z8yVQSBiyQGz8=;
 b=DZshz2pUOPkmJj262YZizS3h5lX2iK0sI2kJz+Z81x7Zo0dwhx0J5+rDMaJcsp6Auw
 ndaerdDungtQYK/7lW/JQidmSAEZ5BUC5ciSqjnUFq3FEovKMkEhYf2y9NZCYCmWDRrD
 54o/2aIvPT1ww05HWLe7KTq4byPm1JJB88G2maB/X7/4zdHqs52Cb8EO11aE0PtRMBUj
 +2jXWTn1zu1s0hTCgbcX/Ma4znHK1r/zQ7Ewkma4x756hJ1fdv0kFngUe1Rciq11B0pK
 i2GassBXwDqwDUxyWA4zbq/jKhkwzA9cf/CLbg0KCa5Kq/ja5jvW6dfEZxYo1F/2BOe2
 HRZg==
X-Gm-Message-State: APuU4Z+zysePIMJPgbg8/+bYCd87xwn45NSaufcj2Fu42AXwZsFrpiI2
 WOtHVLChGiZPrq7v80YYvMvylcgN9Z3uWDEOuuab+TqwntlIYXc6ttp1
X-Gm-Gg: AZFdTZe6Haiy0M3RcDRqvNyboqT5xznAX81HqBmFnZC6Rh5LlOf+1jNQe9opxJ/r0g/
 OUUuAqpZPVfoP4SLvxlEnfdtKt8/axGR1khdiwhwKO/YI636ae/0YDTkDZlgpa1d8L6Sky++jMN
 apYIxEjUXrStLj5ukgwC2m0PvFs8/FwmPaNxOlcQbxwkY7YBjRymQ71C6NCVNDeKhfrVMwpu4ou
 G/xhrL2h7S758ij1g0jvA643Fvf8BOoQpoMGYots42R72qxd/3GRNfgSVazYKb8bp4XX0Hcv8UT
 mNf/bI3tLgchmw6RFZrdBaNnzxloVmgClxKZw/QvhLAAGEqBPPvDd3i15XLKael5tCeBQp68jhC
 IOBGMs1DLofgd46Ce7K7TPsztRSF8MEud/7txW9h1cvZtPllDP6vpJmXBjTX1iXQDIc0gogr7xY
 Twg7D0t6jwIpmEoTG1SQYlW8SB4gDrgCz3eICYntsAk+JJQYX0j4H1UdI63uR4EpCHDrQ51pIU+
 ke8HUSv278r50OzYT9Nu3ZkiUmzqRko7+hK8ztrwlv331ha3mXMQ3VnfSgoSsRpsujCFwksBwG0
 NOdAG3mEttnCVIq7IS+4qPxkDt8Lgw0gVnpZgEjYzImjulmPzGPWbV2HIHIR1AQs9/DTq5MJWqk
 7JeejM1p/gFU=
X-Received: by 2002:a17:907:da0c:b0:c50:5545:b66f with SMTP id
 a640c23a62f3a-c513a803353mr2451759066b.23.1796038946976; 
 Mon, 30 Nov 2026 03:42:26 -0800 (PST)
Received: from xeon ([188.163.112.54]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c513afc73d3sm1139733466b.64.2026.11.30.03.42.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 03:42:26 -0800 (PST)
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
Subject: [PATCH v9 07/13] dt-bindings: display: tegra: Document Tegra20 DSI
 port
Date: Mon, 30 Nov 2026 13:41:48 +0200
Message-ID: <20261130114155.72920-8-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130114155.72920-1-clamor95@gmail.com>
References: <20261130114155.72920-1-clamor95@gmail.com>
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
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

