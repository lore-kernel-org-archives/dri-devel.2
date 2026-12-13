Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E798606A31D
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 21:20:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MCjjPNyR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 03BD910E122;
	Sun, 13 Dec 2026 21:20:53 +0000 (UTC)
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com
 [209.85.218.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4483610E122
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 21:20:46 +0000 (UTC)
Received: by mail-ej1-f46.google.com with SMTP id
 a640c23a62f3a-c5336a723adso334705466b.2
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 13:20:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797196844; x=1797801644; darn=lists.freedesktop.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=yyeT7SNQENiqKKSVMWeTGsRtxNwWNrb8HDrd6CWmqAA=;
 b=MCjjPNyRnUJyULIQlukeYLXEzzVweCyDNkP6TlFrEkDIXrmVpAr19kyVMYSZBupMzy
 2Q+CVdKQ8rFUObVdC9OR8j7M8GKuZ5IhoNSXslRLknv01JkOxmDTdco9kpZ+6KsM4PjN
 Yqx1EKhukXpJTt6TWq0LlJh1tuBV74kv34Mf4Qnf2D3dhklzwUcSwuP86Te0BH4sjT9H
 kdhgFvZOzAbigZUHBugjPKyIwuhqYO2YtUNzqKSOv6A8X4UKRIVbRVgKMb+UYEcoQ3T7
 B13EOynpo143FK8cB64sqDvoYO9LUb3EL6+kHr6PdUxuMUSmBAz6b/jSBZd6Rqw0X98U
 zq1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797196845; x=1797801645;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=yyeT7SNQENiqKKSVMWeTGsRtxNwWNrb8HDrd6CWmqAA=;
 b=EBmh84YyTpVF8LSi3d+w3sMOEGE8fZDrh2I91abTC3JChYPk9LDCYumaKPyeQH7SKA
 hHYTEXbfnocL3mH+/0oohvGSyyF3Q9sMa+qpBaBs77VpH77sEMeKEUCF3UnfKPXyxsht
 svl3ds2n/FHTJSuAUcOs4eCI7VKmGpDQ1H8nU41yCd2UFozq4FWDVih0ElSWs6Kiw6Zq
 jgbXxqEiO/f3ctVux36QTZJuWrwQqDuTaCuwgvhY6X12Rrk4aixGpbI8hOQnYc6Ib9tL
 SQ3sGr4bGhtHvm4tQbP0TFgiStnVP9nDZo+JmusmamGBnf0oj3cPUgc6lulmOsBbuast
 to8A==
X-Forwarded-Encrypted: i=1;
 AL+hErFLbG0lenUMSG83Ro/8f4c0+PCd5PKZsLdnI9VmWYXZPo1OU43iwH8MqNnvKXo4R3InJDA8d/HwOc4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGNuvrWzApkvo1p3TwjO/oawYq5Vj1l6i046itQkljm6TWC+St3
 kyFTEuGNFzeobABWE+Opb5tjVuBpH30UpVFe9FR8pn4OjTy5DbJLlUwP
X-Gm-Gg: AZFdTZe3LQSThOtYGUzAEqFS+zW7WNap/AZwHLy+MDOJcbIdkGavByeaFssnhL/oDMo
 yStimY/Cjbs5GiLzgYQPGBzGMtgFimjEwqJnIdoKLVtZ8vRicpJEYht/ZsQ02CSxs3OBEgOFsiN
 VRBPGhyQJgozkWeOOj37UPvjJYYscVPRMlUwBPygnUJ5viMTDIvPpud51s5LfsjP36wtGHp1p5i
 w3dyjOnrSP8fm0XAlkK1gHYXPwy4Mq84T0gloUHMi4YnXHDr3Npw0By97ww8Lrrl4jXoxqKNX0Y
 qLQI0K1TjVhWU0dPkeakZptt47AeyV4/4b2RIAowggUp3jZ1TitMLu8sXZZPF9zQ/b/uxeAU5HC
 OEafMhRuuyEJFpBwsYrhALmB97DVrB5BQ4ykmqhxS0CVtON7KaWJbOBR8pJFySYH8XZn4fNtl29
 QoelHa6D+k6sRrjsBoGEzBHw/cU4BJmgfhVIaJQGuw0Ekm3FiC659VdHPqF2whIQJI9LfozPEhn
 7lbN9P2ir2R12rddyGw0j+084DfYDkEdtiDo5qvBaXgYY8+DUUA4EF4gPYHPmcHSn3OYPxIRweY
 teJRGBeni4ZfDTmGvcFuXp5Su2rmMYNC3Q==
X-Received: by 2002:a17:907:1611:b0:c55:8df1:4045 with SMTP id
 a640c23a62f3a-c55eddfd289mr285507866b.39.1797196844338; 
 Sun, 13 Dec 2026 13:20:44 -0800 (PST)
Received: from [127.0.1.1] ([195.155.168.196])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c56017a5a71sm99071066b.47.2026.12.13.13.20.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 13:20:42 -0800 (PST)
From: =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
Subject: [PATCH v6 0/2] drm/panel: Add Novatek NT36525 (Samsung Galaxy XCover5)
Date: Mon, 14 Dec 2026 00:20:38 +0300
Message-Id: <20261214-nt36525-v6-0-3f77e955d590@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/02Oyw6DIBREf8WwLoYLothV/6NxgXoVGh8NoGlj/
 Pf6SBqXJ5k5Mwvx6Cx6co8W4nC23o7DBuktIpXRQ4vU1hsTzngKwHM6BJFKLmmSgMjKDBTTJdn
 Sb4eN/RymZ3Gyn8oXVmGv74nGjT0NxqG+GhlAAozFeaYgURRo0LXtzOS3N4+217aLq7Hf+8b6M
 LrvcXWW+87p4Ez+X82SMqoq0bAMUQiAi6JY1/UH/SoFD/AAAAA=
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
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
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

v6 is sent with b4 as a new thread, as asked.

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

Changes in v6:
- driver: on the power-off and prepare() error paths, assert reset before
  disabling vddio (previously vddio could be dropped up to 30 ms before
  reset was asserted)
- driver: use mipi_dsi_usleep_range() for the short 1 ms init delays
  instead of mipi_dsi_msleep(1)
- binding: unchanged from v5, carries Krzysztof Kozlowski's Reviewed-by
- Link to v5: https://patch.msgid.link/20261205-nt36525-v5-0-8c3f07ee3311@gmail.com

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
 drivers/gpu/drm/panel/panel-novatek-nt36525.c      | 514 +++++++++++++++++++++
 5 files changed, 587 insertions(+), 18 deletions(-)
---
base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
change-id: 20261129-nt36525-44137b7180ab

Best regards,
--  
Adil Hüsrev Tepe <tadilhusrev@gmail.com>

