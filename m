Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17B2F606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 15:49:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=siemens.com header.i=alessandro.zini@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=S/HaX+ry
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6E768112095;
	Tue, 15 Dec 2026 15:49:51 +0000 (UTC)
X-Greylist: delayed 603 seconds by postgrey-1.36 at gabe;
 Tue, 15 Dec 2026 15:49:00 UTC
Received: from mta-65-226.siemens.flowmailer.net
 (mta-65-226.siemens.flowmailer.net [185.136.65.226])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 523B510ED2E
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 15:49:00 +0000 (UTC)
Received: by mta-65-226.siemens.flowmailer.net with ESMTPSA id
 20261215153855d5ce7c11010002070b
 for <dri-devel@lists.freedesktop.org>;
 Tue, 15 Dec 2026 16:38:55 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=alessandro.zini@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=++5dXt0ugBqxlxEcVqvskQbsfHJ2bc7Qgeqd4q9nZ2s=;
 b=S/HaX+rycmMVLLz7dBCt2AVL2KRgXjbNenVvcu5/YCdiZfI9BwCan36cg1iOFKo3DLYK6l
 f7cD0EP8+9zh9oYxH8Xj7nNPUAHNWAW7S1VaGjDJ57oiIkusAVm0LGG+by1yiSiAiCMwS6I8
 UBtWdmUNgdpPvaijrM953LmFrqoBVFD6MppbVAEWOxj1r076QVZXvewfoRGC75NOkJVenOmc
 DZRBueai44+5cn5+TbZ6CUntSTJVhBES6w+m+FKqOPSmFsHe+tQriethimnlvxrbjyQWVQFn
 L7zyX5zbt3I3Zv/41nDjymH3Vv2ogT7M7M1mxsgXHQnWPkj8NgKvuhKw==;
From: Alessandro Zini <alessandro.zini@siemens.com>
To: neil.armstrong@linaro.org,
	jesszhan0024@gmail.com
Cc: maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, thierry.reding@gmail.com, sam@ravnborg.org,
 victor.liu@nxp.com, miquel.raynal@bootlin.com,
 maudspierings@gocontroll.com, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 Alessandro Zini <alessandro.zini@siemens.com>
Subject: [PATCH 1/2] dt-bindings: display: simple: Mention the reset GPIO
Date: Tue, 15 Dec 2026 16:38:39 +0100
Message-ID: <20261215153840.352578-2-alessandro.zini@siemens.com>
In-Reply-To: <20261215153840.352578-1-alessandro.zini@siemens.com>
References: <20261215153840.352578-1-alessandro.zini@siemens.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1327013:519-21489:flowmailer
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The three panel-simple bindings accept reset-gpios (panel-simple.yaml
and panel-simple-lvds-dual-ports.yaml through panel-common.yaml), and
panel-simple is about to use it, but their descriptions still list only
the backlight and the enable GPIO. Add the reset GPIO there.

Signed-off-by: Alessandro Zini <alessandro.zini@siemens.com>
---
 .../devicetree/bindings/display/panel/panel-simple-dsi.yaml     | 2 +-
 .../bindings/display/panel/panel-simple-lvds-dual-ports.yaml    | 2 +-
 .../devicetree/bindings/display/panel/panel-simple.yaml         | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/display/panel/panel-simple-dsi.yaml b/Documentation/devicetree/bindings/display/panel/panel-simple-dsi.yaml
index e1af3cbddc354..bd293c18a5673 100644
--- a/Documentation/devicetree/bindings/display/panel/panel-simple-dsi.yaml
+++ b/Documentation/devicetree/bindings/display/panel/panel-simple-dsi.yaml
@@ -13,7 +13,7 @@ maintainers:
 description: |
   This binding file is a collection of the DSI panels that
   requires only a single power-supply.
-  There are optionally a backlight and an enable GPIO.
+  There are optionally a backlight, an enable GPIO and a reset GPIO.
   The panel may use an OF graph binding for the association to the display,
   or it may be a direct child node of the display.
 
diff --git a/Documentation/devicetree/bindings/display/panel/panel-simple-lvds-dual-ports.yaml b/Documentation/devicetree/bindings/display/panel/panel-simple-lvds-dual-ports.yaml
index 68beb476fb487..56f1bf9277f27 100644
--- a/Documentation/devicetree/bindings/display/panel/panel-simple-lvds-dual-ports.yaml
+++ b/Documentation/devicetree/bindings/display/panel/panel-simple-lvds-dual-ports.yaml
@@ -15,7 +15,7 @@ description: |
   This binding file is a collection of the LVDS panels that
   has dual LVDS ports and requires only a single power-supply.
   The first port receives odd pixels, and the second port receives even pixels.
-  There are optionally a backlight and an enable GPIO.
+  There are optionally a backlight, an enable GPIO and a reset GPIO.
   The panel may use an OF graph binding for the association to the display,
   or it may be a direct child node of the display.
 
diff --git a/Documentation/devicetree/bindings/display/panel/panel-simple.yaml b/Documentation/devicetree/bindings/display/panel/panel-simple.yaml
index 11d4a8275ecde..95eec3eee143b 100644
--- a/Documentation/devicetree/bindings/display/panel/panel-simple.yaml
+++ b/Documentation/devicetree/bindings/display/panel/panel-simple.yaml
@@ -13,7 +13,7 @@ maintainers:
 description: |
   This binding file is a collection of the simple (dumb) panels that
   requires only a single power-supply.
-  There are optionally a backlight and an enable GPIO.
+  There are optionally a backlight, an enable GPIO and a reset GPIO.
   The panel may use an OF graph binding for the association to the display,
   or it may be a direct child node of the display.
 
-- 
2.56.1

