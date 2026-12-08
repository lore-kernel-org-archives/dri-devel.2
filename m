Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F110606A33F
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:23:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=MbESjgdZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1045C10E751;
	Tue,  8 Dec 2026 15:23:10 +0000 (UTC)
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 87C9C10E751
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 15:23:03 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 173961A19CF;
 Tue,  8 Dec 2026 15:23:02 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id DE90560259;
 Tue,  8 Dec 2026 15:23:01 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 7E50711EA0CBE; Tue, 08 Dec 2026 16:22:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796743379; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=7DPv7zPC+e++hx0TAfYCG1411e63Jl4upuUjODXaQJo=;
 b=MbESjgdZuC9UIgkX5sibxJHzSlK6ff/ozrVDWJhm35hNxD1PUx0J+NlyNGqIoeJDMaDZlC
 gJiLSBcFbus5VTr1C1NW/Ygc6CyfN1IHKGfkQ74L1GWpQBJGF8pbxapPzKeM5XSDVO/+Y2
 llsxp6GdSt05ENf8aBcjSPVgtlFDI7c/7vuEwEv7F97R9v+pQAZCayUd5qkVmdpxwcb3Ta
 Jstp2jgohBNaijhOgBLyw+qEwB9c68xGRN4h0v8hWdcpraYjdy/Z0vna2bqYpRxo5sa8Dd
 QhHFU+jdESGUodfdmV2UIu1NmlyUM6nINuK+zFYyp0xl35V0RIBZoFB35v+udw==
From: Kory Maincent <kory.maincent@bootlin.com>
Date: Tue, 08 Dec 2026 16:22:40 +0100
Subject: [PATCH v4 1/3] dt-bindings: ili9881c: Add Saef SFTO340XC support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-feature_sfto340xc-v4-1-f1d2d843788f@bootlin.com>
References: <20261208-feature_sfto340xc-v4-0-f1d2d843788f@bootlin.com>
In-Reply-To: <20261208-feature_sfto340xc-v4-0-f1d2d843788f@bootlin.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Kory Maincent <kory.maincent@bootlin.com>, luca.ceresoli@bootlin.com, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.16.1-dev-17221
X-Last-TLS-Session-Version: TLSv1.3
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document the compatible value for Saef SFTO340XC panels.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Kory Maincent <kory.maincent@bootlin.com>
---
 Documentation/devicetree/bindings/display/panel/ilitek,ili9881c.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/display/panel/ilitek,ili9881c.yaml b/Documentation/devicetree/bindings/display/panel/ilitek,ili9881c.yaml
index 616cf988efa1d..b28a990a4cb88 100644
--- a/Documentation/devicetree/bindings/display/panel/ilitek,ili9881c.yaml
+++ b/Documentation/devicetree/bindings/display/panel/ilitek,ili9881c.yaml
@@ -24,6 +24,7 @@ properties:
           - mingjun,mj070bi30ia2
           - raspberrypi,dsi-5inch
           - raspberrypi,dsi-7inch
+          - saef,sfto340xc
           - startek,kd050hdfia020
           - tdo,tl050hdv35
           - waveshare,7.0-dsi-touch-a

-- 
2.43.0

