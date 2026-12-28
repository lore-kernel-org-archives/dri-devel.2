Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45D2F606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 11:12:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=pj3JeXVF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9668910E355;
	Mon, 28 Dec 2026 11:12:04 +0000 (UTC)
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BB7C510EDD4
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 11:11:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
 Reply-To:Content-ID:Content-Description;
 bh=Dwxy1y1pdufBsQmQihJpOxrE2Ae4QrMdnaR3wIconbg=; t=1798456311; x=1799665911; 
 b=pj3JeXVFtfpne2RqB7mUoOf68a5Zou2bgqpAEcdf99Iv+gSwiI/hA66PkwfAAQLooCXRYOHd3ri
 rzCH+FUG31ufJBWugZ955QFD/KAUc0mnZbUuRD+iqdgIpT+FtgVD6Lj5YzLh7y4foP3xJCSZJ6s7K
 1lGKBaJ1HuapjD00xUhdlOjXS/ajaoNFsHFZhCewhzfWc+yDwuzavJsY2rAF4fNvxLPNJGNS7p0tg
 XY1rqB5dLJAOoWAzldqVy/LrPyxUi1Eirz5E+at5VW1rhQW1Nrd0kXDHdaVuB7sVeaqzG7qfTgTXj
 axMGdh9KOGJ+izsev6ZM7Z94A6MhJUqYuBew==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Mon, 28 Dec 2026 12:09:56 +0100
Subject: [PATCH v2 03/11] dt-bindings: display: bridge: tc358762: Add some
 missing properties
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-b2-panel-via-bridge-v2-3-d33db8c0c0b5@kemnade.info>
References: <20261228-b2-panel-via-bridge-v2-0-d33db8c0c0b5@kemnade.info>
In-Reply-To: <20261228-b2-panel-via-bridge-v2-0-d33db8c0c0b5@kemnade.info>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrzej Hajda <andrzej.hajda@intel.com>, 
 Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Marek Vasut <marex@denx.de>, 
 Aaro Koskinen <aaro.koskinen@iki.fi>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 hns@goldelico.com
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-omap@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, 
 Andreas Kemnade <andreas@kemnade.info>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=1421; i=andreas@kemnade.info; 
 h=from:subject:message-id;
 bh=mm6WGzBpPoCq7wnyizhPhjOayg3LIjayUUIewPLW5nc=; 
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrMkOYU9vzakc0ATxodmoKqYyspSSXzRmviPdot
 LuPgYWzz8eJAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCazJDmAAKCRCEYUX6QCjc
 8WlSD/900IzWyuP+d1A55CxxhJRFE9WhGrmp1bnBEHpd7EZ6VUf6d8W3MYdcfYMmj5V03Ch6010
 Fl2+ScA4WhC/Cjf/FpwTqny8ZeJ0FKnELim/xzfKFX25S+uTchJbBLRbN1/3ahvk/iiVCxMm3qs
 nadK/8xEzWpqqsMX1xhRm4QTzinaOGrGGmSkYfmU/WzI9f2hPkSZeNC6nWHUFrBBayjyQwnfk5d
 3CUNJk01eVOOvPBde7TJx2AqWdqaTQjTne/VU5stkwUkvLPTol/6Z0fSc8BdyVvYt1rLafD2YDM
 LEOHe2O5mLnoun6aUyNziNBDFwR/VK+lz8O94TcjTyPamSR7FD4mvN+aOvurGU6iG44Vk32cyHr
 dZc6V8JTYPhAK6lGJKz6N2UzwCxr1x5S6cZQHG0ByCVfAA5eWRZPe9Jop9VL27KVt1/YIK51b1m
 ZQR5CByROw+3WTlUqbJP38M8QSyOgnZ8znQigRZeT+IG0N3cMsNEglI5FBXFO5ribq9AcuG9jAK
 HckKW5Ro1BfYjMrUqy6X3vkJgUShJM2NHU1Ge1vT61zhT4qWNG+qxMujYXsc0PufXcQm/YhGJ2v
 P1ccQW4dKc9fc4eMEjrIQWZevSNAUlIssRXgqb7pxhaqh/eFnDeeaqy+UnrRh+XHB/a/vl+1UUi
 X729yjNBwLqx85g==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The TC358762 can act as an SPI master with two CS for controlling DPI
slave devices. Add a spi subnode for that.
Add a property to describe number of DSI data lanes. If two lanes
are used, an external clock is required.

There is the LPTXTIMECNT register which needs to be set to a non-standard
value on Epson Moverio BT-200, add a property for it. I know nothing about
it besides the required value.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
 .../bindings/display/bridge/toshiba,tc358762.yaml        | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/bridge/toshiba,tc358762.yaml b/Documentation/devicetree/bindings/display/bridge/toshiba,tc358762.yaml
index 6c1de0b217228..56a54aca00f42 100644
--- a/Documentation/devicetree/bindings/display/bridge/toshiba,tc358762.yaml
+++ b/Documentation/devicetree/bindings/display/bridge/toshiba,tc358762.yaml
@@ -44,6 +44,22 @@ properties:
     required:
       - port@1
 
+  spi:
+    $ref: /schemas/spi/spi-controller.yaml#
+    unevaluatedProperties: false
+
+  dsi-lanes:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    enum: [1, 2]
+
+  toshiba,lptxtimecnt:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    description:
+      Register value for LPTXTIMECNT
+
+  clocks:
+    maxItems: 1
+
 required:
   - compatible
   - reg

-- 
2.47.3

