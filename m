Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1465E606A32F
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 03:21:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w7Swmugb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0DF5710E211;
	Sat,  5 Dec 2026 03:20:56 +0000 (UTC)
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com
 [209.85.218.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AE66F10E65F
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 03:20:49 +0000 (UTC)
Received: by mail-ej1-f44.google.com with SMTP id
 a640c23a62f3a-c5198302d38so269947866b.0
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 19:20:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796440848; x=1797045648; darn=lists.freedesktop.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=AMwe5tXnFbjmFle6+5eB241sIUkAm+TsoLJtJifeyvs=;
 b=w7Swmugb75STDU+sazB7nT1VkDnHywsyMZZO+IpqnzPnCL2FjmAsxGDt0Cb9JimRHT
 cX8tkupfsZa99D0TWoCXry6nQiEK3AFODaj7jAx2ZisUxBOgx0gO6IN2G+W+o76rGK7q
 d9kAMF53fZUnLAihW+c3l8mjNEBk3P/dqsISLa5zN06xSVVH4+2uSr1qy38pTVlc0Rbn
 8bX5e58g+9961S7vATFmdniIlbZdU355RTUk55hipjhOY76d135PUaCqamMAlUHV7ndM
 HO9d8qmklC6mcECn270Zny6qHDnSzaHDiaGLK5lL8Iqa2H625g8R3OpbcVe4rxMr+IVZ
 EvAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796440848; x=1797045648;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=AMwe5tXnFbjmFle6+5eB241sIUkAm+TsoLJtJifeyvs=;
 b=NTW7l2kZj5ztgOY7rolZ7H+AohsYZyB0MZKDdF6yinVtKUqyGEz1Lk0NKvLA2TNTEI
 ZvdX05m3P9zH87E69g0bVQZ49lwssArsEqITt+wIlee/5zTIRAGEah/iKFeybsTV+okb
 yRT/UFf+ZaySNbDf+je1UwqExy7tibALHGykbyRkZymH/Wi2DD6945LeF9MS/bKSQNUY
 kztfz9dUsoMCHwe7ET0GEg61TKitAMlDNxWrlXlZb0h9VwlfkDO3nB9G24V9jD6Ou51E
 2lDiM1APVmNs4+2obUIgXSUocRYmo0RNOicDN/+Wii0AGsz7+6unJZ/Ixpg1qEH4WRlw
 jjoA==
X-Forwarded-Encrypted: i=1;
 AL+hErHLs+G0RVn0HO4KJc16SwVyvYGF+SAv2ZC2NvjyrI+hG8w1/JsL9dbfj/MNNJhbVZ8bix6buubHFQw=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/IVgAeepkUSVsUPWJTbW9Ri1N6DiRL/LM9IxdZsWCoQGveVIqo
 V5poA/mw+Ae28q1pNmljO/9Qv/clMkssCkTCL2+rr72MxDibKBRrotn3
X-Gm-Gg: AZFdTZePUzdhJvcNU/iwholYqJpId3aftMDK6t51p/MxzX88zm+yE/nPDXSN2+GMDcr
 Hgi1hgxknVaAz+SppODwNLR2Ho9rmYbFFiE2mPYBXD/R6HHiVkw9/2Gv0Zjxh7BHzBf+bXBXKGT
 wHT9RVcOqx+l601/oWJXKrJf36IkoTEYhtdv2cU4goPIg5QuzxVlQLetVE7CMn02fLfhipAxS+T
 18UZTswFKaiXWoOlCyDTGBHZfhokjB10zcgCNCBXyEfh2b35UD5GlRYcjG+0U8r05MrcckBAFS+
 t3bBCUj2+4GZI9s1kkQEnPCRz7RpJm/kfcSGYzbpD/WGRQ0kGo0c27VIYKSqXQwzS0HtCndM6V6
 wxFZ+pL0n0MTMTLi+I2z7hKenSSMSbavySb6qFAhCTWEjW3DGcSMgxporBbgTwPOXN2Exh8Yo+T
 kqfTZa/fbfZ29bVJfD0p8DwoXTV+rTc9OxK7bWylzIsy/JF9XXm6fAOHK/J4SpQajeNd3UywbvX
 5akWYoS2dZ47Fj34JPiprRMP37WGaGqgMAmvw6/TStCBYN6IZl7qXkFdpvxnICE7sNWa9xZ95Ie
 ugket8bCjrmKw9nzvW70j58DzFkGUXLYZQ==
X-Received: by 2002:a17:907:e8f:b0:c31:8cfe:9a25 with SMTP id
 a640c23a62f3a-c52624e5516mr277071066b.9.1796440847895; 
 Fri, 04 Dec 2026 19:20:47 -0800 (PST)
Received: from [127.0.1.1] ([195.155.168.196])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c525b3b71c2sm201581466b.41.2026.12.04.19.20.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 19:20:45 -0800 (PST)
From: =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
Subject: [PATCH v5 0/2] drm/panel: Add Novatek NT36525 (Samsung Galaxy XCover5)
Date: Sat, 05 Dec 2026 06:20:42 +0300
Message-Id: <20261205-nt36525-v5-0-8c3f07ee3311@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/02Oyw6CMBBFf4XM2pJOKc+V/2FcFBhgDBTTFmNC+
 HeLblye5NyTu4Mnx+ShSXZw9GLPq42QXxLoJmNHEtxHBiVVgahqYUNW5CoXWmNWtiVW0rQQ7ae
 jgd/f0u3+Y7+1D+rCOT+Nwa2LCJMj81+UiBqlTOuyQl0JFMH0PE+bj2+u42J4Trt1geP4APYvx
 W6rAAAA
X-Change-ID: 20261129-nt36525-44137b7180ab
To: Sumit Semwal <sumit.semwal@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 Michael McAllister <me@michaelmcallister.org>, phone-devel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
X-Mailer: b4 0.16.0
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a driver for DSI panels built around the Novatek NT36525 display
controller, and describe the first such panel in the bindings: the
720x1480 video mode panel of the Samsung Galaxy XCover5 (SM-G525F,
Exynos850), made by CSOT. The board DTS of this phone is not in mainline
yet.

Three points need a maintainer's decision. I will rename or move
whatever you prefer:

- Compatible "samsung,xcover5-csot-nt36525" with the fallback
  "novatek,nt36525". I do not know the CSOT part number: Samsung's kernel
  only has the vendor "CSO" and the model "CSO_5_31_inch". I read "CSO"
  as CSOT.
  The module label was not read (that needs disassembly of the phone),
  and no part number is available from Samsung's kernel (only "CSO" /
  "CSO_5_31_inch"), the vendor firmware, or market listings, so the
  compatible keeps samsung,xcover5-csot-nt36525.
  The name follows xiaomi,elish-csot-nt36523 in novatek,nt36523.yaml.
- The panel is added to novatek,nt36672a.yaml and not to
  novatek,nt36536.yaml, which I named in my reply to the v4 review.
  nt36536.yaml uses panel-common-dual.yaml, which requires port or ports.
  nt36672a.yaml is single link and has the same three supplies.
- port is not required for this panel: it has no OF graph connection, it
  is only a child node of the DSI host. I read "Drop port" as "do not
  require it"; the property is still allowed through panel-common.yaml.
  port stays required for the existing NT36672A panel so that its schema
  does not change. If you meant to drop the requirement for both panels,
  I will remove the if.

Michael, the driver is now built around per-panel data, so the Moto G10
DJN NT36525B panel can be a second entry. DCS backlight and your reset
timing are left to your patch because I cannot test them here.

v5 is sent with b4 as a new thread, as asked.

Tested on one Samsung Galaxy XCover5 (SM-G525F, Exynos850) with this exact
code: the driver probes and the DSI panel is brought up. The vddio, vddpos
and vddneg supplies resolve to the board's regulators (1.8 V, and the
+/-5.9 V LCD bias) with no dummy-regulator fallback and are enabled on
power-on, the DSI connector reports connected, a backlight device
registers, and the display pipeline enables and scans out without error.
The Moto G10 NT36525B path is untested (no hardware).

An AI coding assistant (Claude Code) helped convert the vendor init
sequence and draft these patches.
I reviewed and tested them on the device.

Changes in v5:
- binding: no new file, the panel is added to novatek,nt36672a.yaml
- binding: compatible renamed to samsung,xcover5-csot-nt36525
- binding: supplies are vddio, vddpos, vddneg; port is not required
- driver: per-panel data selected by the compatible
- driver: devm_drm_panel_add() and devm_mipi_dsi_attach(), no remove()
- driver: include <linux/of.h>, drop <video/mipi_display.h>
- driver: generic Kconfig text and comments, MAINTAINERS entry
- shorter commit messages
- Link to v4: https://patch.msgid.link/20261120114100.978148-1-tadilhusrev@gmail.com

---
Adil Hüsrev Tepe (2):
      dt-bindings: display: panel: novatek,nt36672a: Add NT36525 CSOT panel
      drm/panel: Add Novatek NT36525 panel driver

 .../bindings/display/panel/novatek,nt36672a.yaml   |  70 ++-
 MAINTAINERS                                        |   7 +
 drivers/gpu/drm/panel/Kconfig                      |  13 +
 drivers/gpu/drm/panel/Makefile                     |   1 +
 drivers/gpu/drm/panel/panel-novatek-nt36525.c      | 513 +++++++++++++++++++++
 5 files changed, 586 insertions(+), 18 deletions(-)
---
base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
change-id: 20261129-nt36525-44137b7180ab

Best regards,
--  
Adil Hüsrev Tepe <tadilhusrev@gmail.com>

