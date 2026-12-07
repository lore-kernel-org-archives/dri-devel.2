Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E278606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:44:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=t3O5fu8Y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AFE9E10FBD1;
	Tue,  8 Dec 2026 15:43:43 +0000 (UTC)
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com
 [209.85.128.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D8A3310E321
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 09:28:15 +0000 (UTC)
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4bb6adaf0f1so23707755e9.0
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 01:28:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=bytesatwork-ch.20260707.gappssmtp.com; s=20260707; t=1796635694; x=1797240494;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XNR9HVoY4qzcFaE45CIJcnpnMlj13vSafXQNupvMS8c=;
 b=t3O5fu8YAXj6W9jrUubvpPrfoDGGDMotDYwXkmLr3l8zaGFlTkqyiQSpVQ6kWLdGSb
 nEz/W2IFsymHHOs9flRh4D8Y0Nbpt571gSK2uGPEUlEsWQIpyYVJVFSd+7uvSckTCEYN
 W/MzByV4Jq5ZtcKQ4TBoUOi/TH9UlXAOrUdlXEFPYTMIabcONjabx5WjuYct7RI6mZ9U
 CgDzq9Z/XOo3h9K7lB69YeZPkgVAPSpXOZ5A/nhhjvrK6REboUOrmGPZPFyvrXqL7G2f
 JYlU1lRUEock2QaafRbjBzAHj6/gAoAQlVlF3wvLAXcG4AbXG99U6ErZ4YIr0C8x1/lq
 XMig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796635694; x=1797240494;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=XNR9HVoY4qzcFaE45CIJcnpnMlj13vSafXQNupvMS8c=;
 b=jHFo6vtDbjhgV2mn2haaak35TjQgaLGQaI48xopIcm+S/zGmurtXdrlKiDFl+rogtH
 aE6si34cdN4w6AmlHGnx2k0ckkxfoS0EcC2scj92kkIEvXfin3jJKYhEouZwKdpJVT6G
 AYAVV4PnReAh0WhcJby1GAG5GKoQdYZjNPt99rYoQOpJIoZ1asXcPr7sRPCmq3X25LyW
 oooIGpdUII0DLr4UswN8UG6qkly9x7dw9jVGjUdcTKYAZOMEk2lqzg6HTjqYAQm6K9yc
 +touXhb9QZVjBe+FbPcybqpv2aG0RzSO6t7P+0Nr3FpUv8psCea6sXCy/B8g4Qrbj9wn
 iqlA==
X-Gm-Message-State: APuU4Z8redVtsD7W0OMv9lmP1VAyLudavZSUWtNE6Ik88QbfY1Jv9K5e
 K8rjQukd+6qUxJW9solK723CtSV4VtpXlmH5RaoIFBaOYF5IkL5elSZHkMwe5Yx7fww=
X-Gm-Gg: AZFdTZdsMxRHrnvqXl9YjCGsMki5TectZCr3xIkYyQWRQ21BuTm3ZKco/MZt6sBT1Sh
 Ag18rIRCWtZ65Pl2Hepg7jGqrP0YA5+ccW9dYG19YwlbmlHsp/UcCfUxsrBZrCFMyP2l7FgObmP
 ulxsAJ3vZlJbqo+ypQap/cX1VxcNuE0KVPnRZAmqXRD5aLw31wIJh6wQgK9Iu4LIlFe0YbyN0AQ
 2D8mOtvy0B5y7g/U2QA3P5tRRntnfCdGqXbw8hdWJaIoyUObk3P+ClTsvy75S7fw18O9+w8v1g4
 KApgEGVc0TK+1ZIDpxZAj2ixMLDZDIyye0MQkhlDoUQayPBiKsqD7ZmfcN5WoonecJyjOVy7GdC
 EgdM9/nhA17ygN20GqeCVoq0L4s0yRWXofYq3KQ5zjKFk3UJiLU/J4+C3DG+w95ZDTsmW6VYPC0
 tN64kEsbgSv8i3B8C/0s81u52W9J2rskNiaBvQUca/x3vtWctg0nsPWVS9Df7wweu7WRfzwmf6n
 vPUDMUuUR81W9pg89GBucMsQl5wX/lRsjBOLgb/WNAbtJXRKzWmKDTW49xXtR0GfQZT2o8QTUKr
 3wHP3QckDEl3ksCiSSeSQhOQVgzM5+ltpgtUVtPSmKNOK2hhN5ET3LVQMG4YcpfSZvl9JtkUvFJ
 zTXM8yi3mXyEmIbNynPrFFkumpP1o3KI=
X-Received: by 2002:a05:600c:3ba6:b0:4bb:7bee:5496 with SMTP id
 5b1f17b1804b1-4bbeb8997ffmr242823345e9.13.1796635693797; 
 Mon, 07 Dec 2026 01:28:13 -0800 (PST)
Received: from frobdeb.bytesatwork.ch (162.40.150.83.ftth.as8758.net.
 [83.150.40.162]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d172e41e27sm21632310f8f.21.2026.12.07.01.28.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 01:28:13 -0800 (PST)
From: Frank Obergfell <frank.obergfell@bytesatwork.ch>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 Frank Obergfell <frank.obergfell@bytesatwork.ch>
Subject: [PATCH v2 1/2] dt-bindings: display: panel: Add youritech ET050WV05
 5" LVDS Panel
Date: Mon,  7 Dec 2026 10:27:55 +0100
Message-ID: <20261207092756.415080-2-frank.obergfell@bytesatwork.ch>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207092756.415080-1-frank.obergfell@bytesatwork.ch>
References: <Message-ID-deines-v1-0/2-Cover-Letters>
 <20261207092756.415080-1-frank.obergfell@bytesatwork.ch>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:14 +0000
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the compatible string for the Youritech ET050WV05 5" WVGA (800x480) LVDS TFT LCD panel.

Signed-off-by: Frank Obergfell <frank.obergfell@bytesatwork.ch>
---
 .../devicetree/bindings/display/panel/panel-simple.yaml         | 2 ++
 Documentation/devicetree/bindings/vendor-prefixes.yaml          | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/panel/panel-simple.yaml b/Documentation/devicetree/bindings/display/panel/panel-simple.yaml
index 11d4a8275ecd..c3ba098486c5 100644
--- a/Documentation/devicetree/bindings/display/panel/panel-simple.yaml
+++ b/Documentation/devicetree/bindings/display/panel/panel-simple.yaml
@@ -389,6 +389,8 @@ properties:
       - winstar,wf35ltiacd
         # Yes Optoelectronics YTC700TLAG-05-201C 7" TFT LCD panel
       - yes-optoelectronics,ytc700tlag-05-201c
+        # Youritech ET050WV05 5" WVGA (800x480) LVDS TFT LCD panel
+      - youritech,et050wv05
 
 if:
   not:
diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index a75a0130c4c7..d241b4d4e3bc 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -2007,6 +2007,8 @@ patternProperties:
     description: YSH & ATIL
   "^yones-toptech,.*":
     description: Yones Toptech Co., Ltd.
+  "^youritech,.*":
+    description: Shenzhen Youritech Co., Ltd.
   "^youyeetoo,.*":
     description: Hong Kong Cybodev Tech Limited (youyeetoo)
   "^ys,.*":
-- 
2.47.3

