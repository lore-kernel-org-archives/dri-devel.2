Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BD37606A31D
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 21:21:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FzUvQsdf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A6C9310F285;
	Sun, 13 Dec 2026 21:21:02 +0000 (UTC)
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com
 [209.85.208.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2D40910F27E
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 21:20:53 +0000 (UTC)
Received: by mail-ed1-f41.google.com with SMTP id
 4fb4d7f45d1cf-6b47c1a3c74so3234681a12.3
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 13:20:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797196851; x=1797801651; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+JqfJyWY56UyRmWH+ki9D6Lx40nxUgAeKbFDPOlECmI=;
 b=FzUvQsdfKfOHm7q+Pvfm7y8/Bc8a17MriyK9P37P8HMx4BgQkzQwdCz0nXS3tekhRK
 kxjQp3Cm3Bx8GqhXN+X/nkvAzq72CFLvA93kCV6rtHZjDrYt0DFrzv1RLjpQ8mYKGWZa
 TErsIl+l1CGRl6oskEHx3YOAWm4NhGgtzfixaMatq+jWjyXGkQ/+adbS8sQGmwKWwL/J
 VcV+Zaa5sOlyIlWY69kvl1hk3A0pfAxlcZFRQXbVNLPvW0J5MNJ5jIMYu2CydCp7yHiF
 gJwyz5OlVgsuU2NCobjm2gEB5Lx4DoJDLjIUDMWIelzJodem7m28Fi2djDnidnbYiMSm
 03Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797196851; x=1797801651;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+JqfJyWY56UyRmWH+ki9D6Lx40nxUgAeKbFDPOlECmI=;
 b=yND2dwq4+qAgHViqvd49h/0kmWEEvmT+/v8l34SUlNvtjQnyyWvW95jDolEjf24aiD
 57nwRAZWM52YpOLI38S1Bne0IY6rCVn8TBDR/Q07baA4HTKDODbSxuSMhNVxZMTRWDwZ
 jYgUSUHBx2TfpfF5SaNjHd/JOICmHriWvVOMw8M9uSMTI91CQpL9WY6HUSPkNYaSLAV5
 4MGhpFRqWnYR+6F8WcQGx4gWqEPPE1YMNmsxRBU0mwkpcAe/ic7aK3qOYqedF5WuFBoC
 w6CPHyJHs6xH+494PhWxUh35Roc5uURvL7RrqjYY5FfO39kjfRF92SsNg+8YclGJikw5
 NbMw==
X-Forwarded-Encrypted: i=1;
 AL+hErHOOeuyOvj/cuOOf9cyjHUizNkr1YX6UlRowN5cnL7lHA6TcbY8ZNOKCXTHHMEwefor1yWbDX8ykIQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uETUw1sik/JLaMwwnvRfdQ+cUOsFSLTU3OxjFYEZssO/lYwxW8P
 0SqUUGXsQstG2vDisZhlePrcRA4hiQFZjO4kFXf9Dgo2FIAGnOK1rxpP
X-Gm-Gg: AZFdTZcDicuY2BxQB+PAbTFFUO+c/a1d97mxV9UxiXAFu77zWcbVrEbg3ytIzt5/4Wo
 wKhS82ZzbPNP5DbMIlqrSEiYtNSxTGmjBCS1pVC1MNWDFQBW0YgpLNXYEGL0Kd9Zr/RrG4lE2yE
 hWMTxu4cFBWd+mSi+N1HirYGyL7uVjd4JYhDieuazVBosFw9bH9g3dnVYMTMmvHRDQR4rOGDb4R
 Qm+2LJ3LXuvxvfEx9dtcnwRklVGJ7zpAoUUemrMKnP3ptmEJ3tdxeyMIkjyMaGn+sXC52k+0o7v
 ptkOnyq+ypMRMDiZNwcnKtEh+41Jv6Poh23taRdzkXWffPXXLGLRw1JowtHQ8D8uq8Y93LWWl/+
 Ty2F/NqqPs0bQeUGUiv60liDJudatALdfALhgHTizH/Zy4ZwcnybTkfNG4AgofLZTJfI/q8yO5z
 6Ehkjey5zdjDv80OX3kEI2fTooWdLZnqbgtAcNDrGxaCPW8+M5O5xZwIgl7Z80PcCJsDOxfYYQn
 WFyDYypzoinrDLeCIa8VbDdrmf53yh/D58uExiy4GUb/9eeSBf0zgP0D2S24g2MWGDw0fAsEUWo
 sGWQ6FDsUvfzjvubj8JYmmxwpUXSh8O/cw==
X-Received: by 2002:a17:907:3d8c:b0:c55:7261:595f with SMTP id
 a640c23a62f3a-c55eddff49fmr309369666b.41.1797196851293; 
 Sun, 13 Dec 2026 13:20:51 -0800 (PST)
Received: from [127.0.1.1] ([195.155.168.196])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c56017a5a71sm99071066b.47.2026.12.13.13.20.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 13:20:49 -0800 (PST)
From: =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
Date: Mon, 14 Dec 2026 00:20:40 +0300
Subject: [PATCH v6 2/2] drm/panel: Add Novatek NT36525 panel driver
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261214-nt36525-v6-2-3f77e955d590@gmail.com>
References: <20261214-nt36525-v6-0-3f77e955d590@gmail.com>
In-Reply-To: <20261214-nt36525-v6-0-3f77e955d590@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a driver for DSI video mode panels built around the Novatek NT36525
display controller. The first supported panel is the 720x1480 CSOT panel
of the Samsung Galaxy XCover5 (SM-G525F): three data lanes, RGB888, an
active low reset line and three supplies (I/O, positive and negative
bias) that are switched on one after the other. Its mode and init
sequence are taken from the Samsung GPL kernel release for this phone.

The driver is built around per-panel data (mode, lane count, pixel
format, mode flags and init sequence) selected by the compatible, so
other NT36525 panels can be added as further entries. The backlight of
this panel has its own driver IC and is taken from the "backlight"
property.

Signed-off-by: Adil Hüsrev Tepe <tadilhusrev@gmail.com>
---
Changes in v5:
- per-panel descriptor selected with of_device_get_match_data(), with the
  XCover5 CSOT panel as the only entry; the bytes and delays of the init
  sequence are unchanged
- match samsung,xcover5-csot-nt36525 (was novatek,nt36525-xcover5)
- supplies renamed to vddio, vddpos, vddneg to follow the binding
- use devm_drm_panel_add() and devm_mipi_dsi_attach(), drop remove()
- include <linux/of.h>, drop the unused <video/mipi_display.h>
- generic Kconfig text, drop "depends on GPIOLIB"
- shorter comments
- add a MAINTAINERS entry
- commit message without the test log
---
 MAINTAINERS                                   |   7 +
 drivers/gpu/drm/panel/Kconfig                 |  13 +
 drivers/gpu/drm/panel/Makefile                |   1 +
 drivers/gpu/drm/panel/panel-novatek-nt36525.c | 514 ++++++++++++++++++++++++++
 4 files changed, 535 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index ccbcdc0799b..3dfe91e41c0 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -8534,6 +8534,13 @@ T:	git https://gitlab.freedesktop.org/drm/misc/kernel.git
 F:	Documentation/devicetree/bindings/display/panel/novatek,nt36523.yaml
 F:	drivers/gpu/drm/panel/panel-novatek-nt36523.c
 
+DRM DRIVER FOR NOVATEK NT36525 PANELS
+M:	Adil Hüsrev Tepe <tadilhusrev@gmail.com>
+S:	Maintained
+T:	git https://gitlab.freedesktop.org/drm/misc/kernel.git
+F:	Documentation/devicetree/bindings/display/panel/novatek,nt36672a.yaml
+F:	drivers/gpu/drm/panel/panel-novatek-nt36525.c
+
 DRM DRIVER FOR NOVATEK NT36532 PANELS
 M:	Junjie Cao <junjie.cao@linux.dev>
 S:	Maintained
diff --git a/drivers/gpu/drm/panel/Kconfig b/drivers/gpu/drm/panel/Kconfig
index 7a520b4d60f..b61284bd513 100644
--- a/drivers/gpu/drm/panel/Kconfig
+++ b/drivers/gpu/drm/panel/Kconfig
@@ -676,6 +676,19 @@ config DRM_PANEL_NOVATEK_NT36523
 	  around the Novatek NT36523 display controller, such as some
 	  Boe panels used in Xiaomi Mi Pad 5 and 5 Pro tablets.
 
+config DRM_PANEL_NOVATEK_NT36525
+	tristate "Novatek NT36525-based MIPI-DSI panels"
+	depends on OF
+	depends on DRM_MIPI_DSI
+	depends on BACKLIGHT_CLASS_DEVICE
+	help
+	  Say Y here if you want to enable support for the panels built
+	  around the Novatek NT36525 display controller, such as the CSOT
+	  panel used in the Samsung Galaxy XCover5 phone.
+
+	  To compile this driver as a module, choose M here: the module
+	  will be called panel-novatek-nt36525.
+
 config DRM_PANEL_NOVATEK_NT36532
 	tristate "Novatek NT36532-based MIPI-DSI panels"
 	depends on OF
diff --git a/drivers/gpu/drm/panel/Makefile b/drivers/gpu/drm/panel/Makefile
index da5175909d5..46de72db71d 100644
--- a/drivers/gpu/drm/panel/Makefile
+++ b/drivers/gpu/drm/panel/Makefile
@@ -65,6 +65,7 @@ obj-$(CONFIG_DRM_PANEL_NOVATEK_NT35532) += panel-novatek-nt35532.o
 obj-$(CONFIG_DRM_PANEL_NOVATEK_NT35560) += panel-novatek-nt35560.o
 obj-$(CONFIG_DRM_PANEL_NOVATEK_NT35950) += panel-novatek-nt35950.o
 obj-$(CONFIG_DRM_PANEL_NOVATEK_NT36523) += panel-novatek-nt36523.o
+obj-$(CONFIG_DRM_PANEL_NOVATEK_NT36525) += panel-novatek-nt36525.o
 obj-$(CONFIG_DRM_PANEL_NOVATEK_NT36532) += panel-novatek-nt36532.o
 obj-$(CONFIG_DRM_PANEL_NOVATEK_NT36536) += panel-novatek-nt36536.o
 obj-$(CONFIG_DRM_PANEL_NOVATEK_NT36672A) += panel-novatek-nt36672a.o
diff --git a/drivers/gpu/drm/panel/panel-novatek-nt36525.c b/drivers/gpu/drm/panel/panel-novatek-nt36525.c
new file mode 100644
index 00000000000..33374eee975
--- /dev/null
+++ b/drivers/gpu/drm/panel/panel-novatek-nt36525.c
@@ -0,0 +1,514 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Novatek NT36525 DriverIC panels driver
+ *
+ * The mode and the init sequence of the Samsung Galaxy XCover5 panel are
+ * taken from the Samsung GPL kernel release for the SM-G525F
+ * (drivers/video/fbdev/exynos/panel/nt36525/nt36525_xcover5_panel.h).
+ */
+
+#include <linux/delay.h>
+#include <linux/gpio/consumer.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/regulator/consumer.h>
+
+#include <drm/drm_mipi_dsi.h>
+#include <drm/drm_modes.h>
+#include <drm/drm_panel.h>
+#include <drm/drm_probe_helper.h>
+
+struct nt36525_panel_desc {
+	struct drm_display_mode mode;
+	unsigned int lanes;
+	enum mipi_dsi_pixel_format format;
+	unsigned long mode_flags;
+
+	int (*init_sequence)(struct mipi_dsi_multi_context *dsi_ctx);
+};
+
+struct nt36525 {
+	struct drm_panel panel;
+	struct mipi_dsi_device *dsi;
+	const struct nt36525_panel_desc *desc;
+	struct regulator *vddio;
+	struct regulator *vddpos;
+	struct regulator *vddneg;
+	struct gpio_desc *reset_gpio;
+};
+
+static inline struct nt36525 *to_nt36525(struct drm_panel *panel)
+{
+	return container_of(panel, struct nt36525, panel);
+}
+
+static int samsung_xcover5_csot_init_seq(struct mipi_dsi_multi_context *dsi_ctx)
+{
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xff, 0x20);
+	mipi_dsi_usleep_range(dsi_ctx, 1000, 1500);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xfb, 0x01);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x00, 0x01);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x01, 0x55);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x03, 0x55);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x05, 0xa9);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x07, 0x73);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x08, 0xc1);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x0e, 0x91);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x0f, 0x5f);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x1f, 0x00);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x69, 0xa9);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x94, 0x00);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x95, 0xeb);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x96, 0xeb);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xff, 0x24);
+	mipi_dsi_usleep_range(dsi_ctx, 1000, 1500);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xfb, 0x01);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x00, 0x00);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x04, 0x21);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x06, 0x22);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x07, 0x20);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x08, 0x1d);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x0a, 0x0c);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x0b, 0x0d);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x0c, 0x0e);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x0d, 0x0f);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x0f, 0x04);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x10, 0x05);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x12, 0x1e);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x13, 0x1e);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x14, 0x1e);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x16, 0x00);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x1a, 0x21);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x1c, 0x22);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x1d, 0x20);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x1e, 0x1d);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x20, 0x0c);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x21, 0x0d);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x22, 0x0e);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x23, 0x0f);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x25, 0x04);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x26, 0x05);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x28, 0x1e);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x29, 0x1e);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x2a, 0x1e);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x2f, 0x09);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x30, 0x07);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x33, 0x07);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x34, 0x09);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x37, 0x33);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x39, 0x00);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x3a, 0x05);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x3b, 0x94);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x3d, 0x92);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x4d, 0x12);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x4e, 0x34);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x51, 0x43);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x52, 0x21);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x55, 0x86);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x56, 0x34);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x5a, 0x05);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x5b, 0x94);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x5c, 0xc0);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x5d, 0x06);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x5e, 0x0c);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x5f, 0x00);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x60, 0x80);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x61, 0x72);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x64, 0x11);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x82, 0x0a);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x83, 0x0c);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x85, 0x00);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x86, 0x51);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x92, 0xba);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x93, 0x12);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x94, 0x0a);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xab, 0x00);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xac, 0x00);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xad, 0x00);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xaf, 0x04);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xb0, 0x05);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xb1, 0xb5);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xff, 0x25);
+	mipi_dsi_usleep_range(dsi_ctx, 1000, 1500);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xfb, 0x01);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x0a, 0x82);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x0b, 0x50);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x0c, 0x01);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x17, 0x82);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x18, 0x06);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x19, 0x0f);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x58, 0x00);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x59, 0x00);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x5a, 0x40);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x5b, 0x80);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x5c, 0x00);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x5d, 0x05);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x5e, 0x94);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x5f, 0x05);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x60, 0x94);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x61, 0x05);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x62, 0x94);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x65, 0x05);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x66, 0xb5);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xc0, 0x03);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xca, 0x1c);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xcc, 0x1c);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xd3, 0x11);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xd4, 0xc8);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xd5, 0x11);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xd6, 0x1c);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xd7, 0x11);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xff, 0x26);
+	mipi_dsi_usleep_range(dsi_ctx, 1000, 1500);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xfb, 0x01);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x00, 0xa0);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xff, 0x27);
+	mipi_dsi_usleep_range(dsi_ctx, 1000, 1500);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xfb, 0x01);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x13, 0x00);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x15, 0xb4);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x1f, 0x55);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x26, 0x0f);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xc0, 0x18);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xc1, 0xe0);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xc2, 0x00);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xc3, 0x00);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xc4, 0xe0);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xc5, 0x00);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xc6, 0x00);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xc7, 0x03);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xff, 0x23);
+	mipi_dsi_usleep_range(dsi_ctx, 1000, 1500);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xfb, 0x01);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x07, 0x20);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x08, 0x10);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x12, 0xa6);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x15, 0xfc);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x16, 0x0b);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x04, 0x00);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x19, 0x00);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x1a, 0x00);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x1b, 0x08);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x1c, 0x0a);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x1d, 0x0c);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x1e, 0x12);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x1f, 0x16);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x20, 0x1a);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x21, 0x1c);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x22, 0x20);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x23, 0x24);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x24, 0x28);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x25, 0x2c);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x26, 0x30);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x27, 0x38);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x28, 0x3c);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x29, 0x10);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x30, 0xff);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x31, 0xff);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x32, 0xfe);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x33, 0xfd);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x34, 0xfd);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x35, 0xfc);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x36, 0xfb);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x37, 0xf9);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x38, 0xf7);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x39, 0xf3);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x3a, 0xea);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x3b, 0xe6);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x3d, 0xe0);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x3f, 0xdd);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x40, 0xdb);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x41, 0xd9);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xff, 0x20);
+	mipi_dsi_usleep_range(dsi_ctx, 1000, 1500);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xfb, 0x01);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xb0,
+				     0x00, 0x08, 0x00, 0x18, 0x00, 0x34, 0x00, 0x4c,
+				     0x00, 0x61, 0x00, 0x74, 0x00, 0x86, 0x00, 0x96);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xb1,
+				     0x00, 0xa5, 0x00, 0xdb, 0x01, 0x02, 0x01, 0x43,
+				     0x01, 0x71, 0x01, 0xbd, 0x01, 0xf7, 0x01, 0xfa);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xb2,
+				     0x02, 0x34, 0x02, 0x6f, 0x02, 0x98, 0x02, 0xcc,
+				     0x02, 0xf1, 0x03, 0x1d, 0x03, 0x2d, 0x03, 0x3b);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xb3,
+				     0x03, 0x4d, 0x03, 0x60, 0x03, 0x7a, 0x03, 0x94,
+				     0x03, 0xa6, 0x03, 0xa7);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xb4,
+				     0x00, 0x08, 0x00, 0x18, 0x00, 0x34, 0x00, 0x4c,
+				     0x00, 0x61, 0x00, 0x74, 0x00, 0x86, 0x00, 0x96);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xb5,
+				     0x00, 0xa5, 0x00, 0xdb, 0x01, 0x02, 0x01, 0x43,
+				     0x01, 0x71, 0x01, 0xbd, 0x01, 0xf7, 0x01, 0xfa);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xb6,
+				     0x02, 0x34, 0x02, 0x6f, 0x02, 0x98, 0x02, 0xcc,
+				     0x02, 0xf1, 0x03, 0x1d, 0x03, 0x2d, 0x03, 0x3b);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xb7,
+				     0x03, 0x4d, 0x03, 0x60, 0x03, 0x7a, 0x03, 0x94,
+				     0x03, 0xa6, 0x03, 0xa7);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xb8,
+				     0x00, 0x08, 0x00, 0x18, 0x00, 0x34, 0x00, 0x4c,
+				     0x00, 0x61, 0x00, 0x74, 0x00, 0x86, 0x00, 0x96);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xb9,
+				     0x00, 0xa5, 0x00, 0xdb, 0x01, 0x02, 0x01, 0x43,
+				     0x01, 0x71, 0x01, 0xbd, 0x01, 0xf7, 0x01, 0xfa);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xba,
+				     0x02, 0x34, 0x02, 0x6f, 0x02, 0x98, 0x02, 0xcc,
+				     0x02, 0xf1, 0x03, 0x1d, 0x03, 0x2d, 0x03, 0x3b);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xbb,
+				     0x03, 0x4d, 0x03, 0x60, 0x03, 0x7a, 0x03, 0x94,
+				     0x03, 0xa6, 0x03, 0xa7);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xff, 0x21);
+	mipi_dsi_usleep_range(dsi_ctx, 1000, 1500);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xfb, 0x01);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xb0,
+				     0x00, 0x00, 0x00, 0x10, 0x00, 0x2c, 0x00, 0x44,
+				     0x00, 0x59, 0x00, 0x6c, 0x00, 0x7e, 0x00, 0x8e);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xb1,
+				     0x00, 0x9d, 0x00, 0xd3, 0x00, 0xfa, 0x01, 0x3b,
+				     0x01, 0x69, 0x01, 0xb5, 0x01, 0xef, 0x01, 0xf2);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xb2,
+				     0x02, 0x2c, 0x02, 0x79, 0x02, 0xaa, 0x02, 0xe6,
+				     0x03, 0x0f, 0x03, 0x3f, 0x03, 0x4f, 0x03, 0x5f);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xb3,
+				     0x03, 0x71, 0x03, 0x86, 0x03, 0xa0, 0x03, 0xbc,
+				     0x03, 0xce, 0x03, 0xd9);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xb4,
+				     0x00, 0x00, 0x00, 0x10, 0x00, 0x2c, 0x00, 0x44,
+				     0x00, 0x59, 0x00, 0x6c, 0x00, 0x7e, 0x00, 0x8e);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xb5,
+				     0x00, 0x9d, 0x00, 0xd3, 0x00, 0xfa, 0x01, 0x3b,
+				     0x01, 0x69, 0x01, 0xb5, 0x01, 0xef, 0x01, 0xf2);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xb6,
+				     0x02, 0x2c, 0x02, 0x79, 0x02, 0xaa, 0x02, 0xe6,
+				     0x03, 0x0f, 0x03, 0x3f, 0x03, 0x4f, 0x03, 0x5f);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xb7,
+				     0x03, 0x71, 0x03, 0x86, 0x03, 0xa0, 0x03, 0xbc,
+				     0x03, 0xce, 0x03, 0xd9);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xb8,
+				     0x00, 0x00, 0x00, 0x10, 0x00, 0x2c, 0x00, 0x44,
+				     0x00, 0x59, 0x00, 0x6c, 0x00, 0x7e, 0x00, 0x8e);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xb9,
+				     0x00, 0x9d, 0x00, 0xd3, 0x00, 0xfa, 0x01, 0x3b,
+				     0x01, 0x69, 0x01, 0xb5, 0x01, 0xef, 0x01, 0xf2);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xba,
+				     0x02, 0x2c, 0x02, 0x79, 0x02, 0xaa, 0x02, 0xe6,
+				     0x03, 0x0f, 0x03, 0x3f, 0x03, 0x4f, 0x03, 0x5f);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xbb,
+				     0x03, 0x71, 0x03, 0x86, 0x03, 0xa0, 0x03, 0xbc,
+				     0x03, 0xce, 0x03, 0xd9);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xff, 0xd0);
+	mipi_dsi_usleep_range(dsi_ctx, 1000, 1500);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xfb, 0x01);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x25, 0xa9);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xff, 0x10);
+	mipi_dsi_usleep_range(dsi_ctx, 1000, 1500);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xfb, 0x01);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xba, 0x02);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x55, 0x01);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x53, 0x2c);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x51, 0x0f, 0xff);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x68, 0x00, 0x01);
+	mipi_dsi_dcs_exit_sleep_mode_multi(dsi_ctx);
+	mipi_dsi_msleep(dsi_ctx, 100);
+	mipi_dsi_dcs_set_display_on_multi(dsi_ctx);
+
+	return dsi_ctx->accum_err;
+}
+
+static int nt36525_prepare(struct drm_panel *panel)
+{
+	struct nt36525 *ctx = to_nt36525(panel);
+	struct mipi_dsi_multi_context dsi_ctx = { .dsi = ctx->dsi };
+	int ret;
+
+	/* Enable the rails one by one, in the order the vendor kernel uses */
+	ret = regulator_enable(ctx->vddio);
+	if (ret)
+		return ret;
+	usleep_range(1000, 1500);
+	ret = regulator_enable(ctx->vddpos);
+	if (ret)
+		goto disable_vddio;
+	usleep_range(1000, 1500);
+	ret = regulator_enable(ctx->vddneg);
+	if (ret)
+		goto disable_vddpos;
+	usleep_range(1000, 1500);
+
+	/* Reset pulse: RESX released, asserted, released */
+	usleep_range(10000, 11000);
+	gpiod_set_value_cansleep(ctx->reset_gpio, 0);
+	usleep_range(1000, 1500);
+	gpiod_set_value_cansleep(ctx->reset_gpio, 1);
+	usleep_range(3500, 4000);
+	gpiod_set_value_cansleep(ctx->reset_gpio, 0);
+	usleep_range(10000, 11000);
+
+	ret = ctx->desc->init_sequence(&dsi_ctx);
+	if (ret)
+		goto disable_vddneg;
+
+	return 0;
+
+disable_vddneg:
+	regulator_disable(ctx->vddneg);
+	usleep_range(1000, 1500);
+disable_vddpos:
+	regulator_disable(ctx->vddpos);
+	usleep_range(5000, 5500);
+disable_vddio:
+	/* Assert reset before cutting the I/O rail that drives the pin. */
+	gpiod_set_value_cansleep(ctx->reset_gpio, 1);
+	regulator_disable(ctx->vddio);
+	return ret;
+}
+
+static int nt36525_unprepare(struct drm_panel *panel)
+{
+	struct nt36525 *ctx = to_nt36525(panel);
+	struct mipi_dsi_multi_context dsi_ctx = { .dsi = ctx->dsi };
+
+	mipi_dsi_dcs_set_display_off_multi(&dsi_ctx);
+	mipi_dsi_msleep(&dsi_ctx, 20);
+	mipi_dsi_dcs_enter_sleep_mode_multi(&dsi_ctx);
+	mipi_dsi_msleep(&dsi_ctx, 60);
+
+	usleep_range(3000, 3500);
+	regulator_disable(ctx->vddneg);
+	usleep_range(1000, 1500);
+	regulator_disable(ctx->vddpos);
+	usleep_range(5000, 5500);
+	/* Assert reset before cutting the I/O rail that drives the pin. */
+	gpiod_set_value_cansleep(ctx->reset_gpio, 1);
+	regulator_disable(ctx->vddio);
+
+	return 0;
+}
+
+static int nt36525_get_modes(struct drm_panel *panel,
+			     struct drm_connector *connector)
+{
+	struct nt36525 *ctx = to_nt36525(panel);
+
+	return drm_connector_helper_get_modes_fixed(connector,
+						    &ctx->desc->mode);
+}
+
+static const struct drm_panel_funcs nt36525_panel_funcs = {
+	.prepare = nt36525_prepare,
+	.unprepare = nt36525_unprepare,
+	.get_modes = nt36525_get_modes,
+};
+
+static int nt36525_probe(struct mipi_dsi_device *dsi)
+{
+	struct device *dev = &dsi->dev;
+	const struct nt36525_panel_desc *desc;
+	struct nt36525 *ctx;
+	int ret;
+
+	desc = of_device_get_match_data(dev);
+	if (!desc)
+		return -ENODEV;
+
+	ctx = devm_drm_panel_alloc(dev, struct nt36525, panel,
+				   &nt36525_panel_funcs,
+				   DRM_MODE_CONNECTOR_DSI);
+	if (IS_ERR(ctx))
+		return PTR_ERR(ctx);
+
+	ctx->dsi = dsi;
+	ctx->desc = desc;
+
+	ret = drm_panel_of_backlight(&ctx->panel);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to get backlight\n");
+
+	ctx->vddio = devm_regulator_get(dev, "vddio");
+	if (IS_ERR(ctx->vddio))
+		return dev_err_probe(dev, PTR_ERR(ctx->vddio),
+				     "Failed to get vddio supply\n");
+
+	ctx->vddpos = devm_regulator_get(dev, "vddpos");
+	if (IS_ERR(ctx->vddpos))
+		return dev_err_probe(dev, PTR_ERR(ctx->vddpos),
+				     "Failed to get vddpos supply\n");
+
+	ctx->vddneg = devm_regulator_get(dev, "vddneg");
+	if (IS_ERR(ctx->vddneg))
+		return dev_err_probe(dev, PTR_ERR(ctx->vddneg),
+				     "Failed to get vddneg supply\n");
+
+	/*
+	 * Keep RESX released here, the bootloader may have left the panel
+	 * running. prepare() does the full reset pulse.
+	 */
+	ctx->reset_gpio = devm_gpiod_get(dev, "reset", GPIOD_OUT_LOW);
+	if (IS_ERR(ctx->reset_gpio))
+		return dev_err_probe(dev, PTR_ERR(ctx->reset_gpio),
+				     "Failed to get reset-gpios\n");
+
+	dsi->lanes = desc->lanes;
+	dsi->format = desc->format;
+	dsi->mode_flags = desc->mode_flags;
+
+	ctx->panel.prepare_prev_first = true;
+
+	ret = devm_drm_panel_add(dev, &ctx->panel);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to add panel\n");
+
+	ret = devm_mipi_dsi_attach(dev, dsi);
+	if (ret)
+		return dev_err_probe(dev, ret,
+				     "Failed to attach to DSI host\n");
+
+	return 0;
+}
+
+/* CSOT 5.3 inch panel of the Samsung Galaxy XCover5 (SM-G525F) */
+static const struct nt36525_panel_desc samsung_xcover5_csot_desc = {
+	.mode = {
+		.clock = (720 + 128 + 20 + 130) *
+			 (1480 + 18 + 2 + 232) * 60 / 1000,
+		.hdisplay = 720,
+		.hsync_start = 720 + 128,
+		.hsync_end = 720 + 128 + 20,
+		.htotal = 720 + 128 + 20 + 130,
+		.vdisplay = 1480,
+		.vsync_start = 1480 + 18,
+		.vsync_end = 1480 + 18 + 2,
+		.vtotal = 1480 + 18 + 2 + 232,
+		.width_mm = 59,
+		.height_mm = 121,
+		.type = DRM_MODE_TYPE_DRIVER | DRM_MODE_TYPE_PREFERRED,
+	},
+	.lanes = 3,
+	.format = MIPI_DSI_FMT_RGB888,
+	.mode_flags = MIPI_DSI_MODE_VIDEO | MIPI_DSI_MODE_VIDEO_SYNC_PULSE |
+		      MIPI_DSI_MODE_LPM | MIPI_DSI_CLOCK_NON_CONTINUOUS,
+	.init_sequence = samsung_xcover5_csot_init_seq,
+};
+
+static const struct of_device_id nt36525_of_match[] = {
+	{
+		.compatible = "samsung,xcover5-csot-nt36525",
+		.data = &samsung_xcover5_csot_desc,
+	},
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, nt36525_of_match);
+
+static struct mipi_dsi_driver nt36525_driver = {
+	.probe = nt36525_probe,
+	.driver = {
+		.name = "panel-novatek-nt36525",
+		.of_match_table = nt36525_of_match,
+	},
+};
+module_mipi_dsi_driver(nt36525_driver);
+
+MODULE_AUTHOR("Adil Hüsrev Tepe <tadilhusrev@gmail.com>");
+MODULE_DESCRIPTION("DRM driver for Novatek NT36525 based MIPI DSI panels");
+MODULE_LICENSE("GPL");

-- 
2.53.0

