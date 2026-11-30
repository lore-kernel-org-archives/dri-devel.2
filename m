Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B12B4606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 11:43:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z66IVSXB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 169D210EEFB;
	Mon, 30 Nov 2026 11:43:27 +0000 (UTC)
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com
 [209.85.218.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D984D10EEE7
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 11:42:32 +0000 (UTC)
Received: by mail-ej1-f44.google.com with SMTP id
 a640c23a62f3a-c51d158acc6so467543566b.0
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 03:42:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796038951; x=1796643751; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ylv1Fvx2rAQUe3/62Br5C8TWRRtZnMgoo/McJEAERG4=;
 b=z66IVSXBlSILRN2igSoK5N1Vl6upCbTM5tvhIrbm8rzZ36+FIs9Y7FW/3Hcc+8VBw5
 q6XCqG54jIwTe9mxI00qoEngaUHKJk7x3mwukGB6IYa93e2yIMvKnJAE/NuWZf4yQKkB
 Q3vzayXT1yxoVF2d8b80DtKASqpj4qFx+zM1zyHYm1axjRGh4zve1Oc7+N9PSNreFpm0
 sMUvIDFD2bE214Wa0o04TjMnxNgy83rMY27QRSPNhYHzRZ4f2AcFMjQEsa+3rNd0I1dQ
 UEL071QYqFqi9R7+57TMkK2ZIN5qIZkUNNzan8bMxovoQSlvTFDFJHBdBpUyGq7GzwDp
 Zw+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796038951; x=1796643751;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ylv1Fvx2rAQUe3/62Br5C8TWRRtZnMgoo/McJEAERG4=;
 b=w6X8aOqu8Ksd+rJhq52hKMG4vz66u9xJjqMyehEok3dxKXNUUyIgTGXkwQpSVep+EG
 NCcsqQZJgnflDBhDFARYIrDTiXlAwEtcZHZ9f9rthC/kSkbf5Bf94cocfNJLqyhPoW76
 N7AnnEOeiHgkWdwpeJctgWKAiOi3UH5aZ7t99waPtNttSUc8d8Tv/64tlST3j+L519BJ
 c5v93gM0q54JvMj1f7Vz0VsE6KecudT5Emr84Z2ngkorSzr0sGvLb5WeOcpQFU5pwc3a
 HX25PMXBgQeWDOteCBXuC/0cK3LwryevPkSaD8XxK0eol4sZUjsrlqXmTxB1MR2TJya4
 ESVw==
X-Gm-Message-State: APuU4Z+RJSCPF0qr3YXEtyjeP4C83ZSwYYKx7c0bGrmwgMKdns2qpnfb
 j60rxtx7DUFtB9Sr/c6J1fwl8trUkU8Za6QqoAEvo290S/E+qQPB4pwZ
X-Gm-Gg: AZFdTZfZKn41aaQFFn2Nnq/laDo3TI5hcdFUN9hAsNRxMLPT0cCuykyBKsOTbfMzb7K
 hFS5n/vyD5EGciCaj5oN14dEsMzxphMFPV85Nr3sNJoI+wW3U2UuAc68/0vJt0FkD5tvDELe3aM
 /T7Up8WrpIqwwiMAqUHDzXJDW/rThRQDJHgjhl2AqoEetHgnXuUmvZBJrDtTFJkokVRrbGFQpN1
 uFzZgH/M7f/WRX3hZ5IvvUq/Jc06cEq+TQWbgm5hHYkmua8pvvCK5vJCE6BZbNt7K0nYgFS9RKQ
 yyCmE89C1sDzZNJC7drGUtdc9CXiWs4xGpmzvkqHfzf+sO5dfFYkDZU3kNS/9Uyz+BBlWB91kJc
 3IrbOtGdASI9aVJ+p36Wwvq1IJp0oO9mY5Yikbe6XFac7u7bX8oTkYQci3pS7JK//LvDr8jgFfh
 jzGCmbd6V3kwv0WObFGEZI+UDxDpcmUrBhOcHzyH5B+MwEwm0LzzLlXh1KGrue+rlbYULv1rzbj
 aj7806jrL6WjuIkI6sqcH8PeG1FQVr76y1rAnVJgmVEeSVPM8glhGiOYSplaxuwCZtfMLn8ekUf
 ewegWUHu0Mb5zscei1YapBboXNEsVmjZrJIBGLa5LxfG/27F0B7ICrVPWGKiZJ8/8SVigZy7pU2
 4S7yOyL0PNg==
X-Received: by 2002:a17:906:365a:b0:c46:50c6:f737 with SMTP id
 a640c23a62f3a-c513a88d971mr2121266466b.31.1796038951192; 
 Mon, 30 Nov 2026 03:42:31 -0800 (PST)
Received: from xeon ([188.163.112.54]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c513afc73d3sm1139733466b.64.2026.11.30.03.42.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 03:42:30 -0800 (PST)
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
Subject: [PATCH v9 10/13] dt-bindings: display: tegra: Document nvidia,
 contiguous-rgb-pins property
Date: Mon, 30 Nov 2026 13:41:51 +0200
Message-ID: <20261130114155.72920-11-clamor95@gmail.com>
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
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_INVALID,DKIM_SIGNED,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document nvidia,contiguous-rgb-pins, which describes the type of panel
wiring used for RGB.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../bindings/display/tegra/nvidia,tegra20-dc.yaml    | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml
index 69be95afd5627..4d14fae3d606a 100644
--- a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml
+++ b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml
@@ -127,6 +127,18 @@ allOf:
               $ref: /schemas/types.yaml#/definitions/phandle
               description: phandle of a display panel
 
+            nvidia,contiguous-rgb-pins:
+              type: boolean
+              description: |
+                Type of panel wiring used on the board.
+
+                Default is MSB, which corresponds to:
+                LD[23:0] = {R[1:0], G[1:0], B[1:0],
+                            R[7:2], G[7:2], B[7:2]}
+
+                If the property is set, corresponds to LSB:
+                LD[23:0] = {R[7:0], G[7:0], B[7:0]}
+
   - if:
       properties:
         compatible:
-- 
2.53.0

