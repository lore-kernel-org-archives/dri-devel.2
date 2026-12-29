Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6043F606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 16:35:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=mGiuMEU2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C2FF910F81E;
	Tue, 29 Dec 2026 16:35:11 +0000 (UTC)
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com
 [209.85.128.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E3E5910F811
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 16:34:44 +0000 (UTC)
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4bd84544573so42588385e9.0
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 08:34:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798562083; x=1799166883;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0Fu4N4Z3B41M+9fUXOR67+m0+zTyUA8PhGkDDjR7ooY=;
 b=mGiuMEU2h2HHhSp4Jzk+quiMsp3Ne2qPs8RoVKcJXY6mnkvp8F6dlZVM3YsIJKTiDb
 Y8datZe+EaE7g82PCMgtAzoUh3CCSQApZi/iPPQKg1uEAmAzNcmbAlmA264J9Dt2PYg4
 /6WHM8NpLZHzT2RnBr/5pYun04xNtvXjpAgz8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798562083; x=1799166883;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=0Fu4N4Z3B41M+9fUXOR67+m0+zTyUA8PhGkDDjR7ooY=;
 b=vbYKKW1/K2FAGb9OEk2H/r/FInDdNp+bXMCmvf47peoQ15qytWVxKdIB6Dz4dYP15T
 8axPsOc6A73hHlg9TdPUNVmPsvP6MkPa+XY/Gqii7dPRdiEwakWly1/wNpSN66k+8qCp
 OxG9xx4rjUbkEJabspyPe0/nWFRnwAaQulHN3TagqMN176KxbehVuzr90mC/R4Bgwzdj
 f5T8NK8XO+uJErpQyTRrgtCNtETHRey7IF+//ULclh/7bqJsBY5YH4bktbJWa1SWnECI
 2RPIeo48R2E+Ta7MFcQwaYkuw16jGR/ga20Mjykhxe7/+eO3ItIZaywVwIJWZCnmYwrP
 LwMQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEQ5I0qTdw19GcDNMDdI9Y/uAE+pdvJWtp02FQji6ctJT3aHHjUEzdAOQ89zb+wzlkwOys//r7hCM8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uESW274VUomjfwWlibtSWGvpqP3dqDPEyuXqjPrKMhxPvF9NBYX
 aYh0q33xggo0FZHs7zSQu5vO2lcohyKARhYbzZ2J6zJ8/7Gb0HHM912W468a9QWYaKk=
X-Gm-Gg: AZFdTZfGMOpVuFSRkEmy4d4fKfQG4EVF+egFodQwm8TboY44ALUb3vKtHO6UuzQIsuO
 f/NQUHWic0CENyU/NgWJ9gafALiUuVntKyF1Npo/7KfBcGV2dWcgbqTTmogotLmwGS1Ql4RpRPh
 45xAv7iO8A4P0P5cMF3hGcGcbCHN459Ag+A0o5i244gc9puORxxJI+iSFwA/066iuUl14Vr/mhC
 JXCgu2JcwsKZDyjU8NogkKYSZsSXhnYlcY0H3SpkYt5SRd4XXgIVlmStoXR+9/ZqCRcwQdvsngD
 fSrCnK7bnE4lP6bc+jpXRFtuQH01kQ6gqVN5uHOfvrYhkzJ7VJEgxTMKTaeexGxafQCCIF3zgD1
 1iFqbhCbIXPxOg0h0yuqEJ449VDSTgP7Epzj90ZpauhuQDSLir5OxSRnw1A35lRJoQfm0vXsTA8
 D0lnortdO5/MZzWlv9RiGBvMqztyOy596CFE+aSgkdVHnHL0Ye2BiRrTUAwBsJ/TyPwGBtfa00p
 2/Yo/nyXT0zwxrvX19BU6rqW4Hg9wjvUTbYYTDB6mkpEQqYuEMG7USzNhG/LnKcQfrfA3dYBB8D
 /fLo29ej+TQBewkQW7RU7npAKcZNpayCFrtd58QNL1CbC5zD7DBckWW22GpXrOUTar8O0wVOLHm
 W5zJf0z3GAnf8JDGlzCMM/NlkoQKyG6IphW3p05x7vvUzzHAN5YaNXYAxCNVzubvFzy+TYJ7FAA
 f9z7lzHg9moqA9hRh2Sz/tnTdJH+vFJOxgJEB0ePnD1tVm
X-Received: by 2002:a05:600c:1390:b0:4bd:d632:42bc with SMTP id
 5b1f17b1804b1-4bdd63245cemr339016035e9.17.1798562083339; 
 Tue, 29 Dec 2026 08:34:43 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4f6307sm851597905e9.13.2026.12.29.08.34.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 08:34:42 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: linux-amarula@amarulasolutions.com, michael@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Andrzej Hajda <andrzej.hajda@intel.com>, David Airlie <airlied@gmail.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>, Jonas Karlman <jonas@kwiboo.se>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Simona Vetter <simona@ffwll.ch>, Thomas Zimmermann <tzimmermann@suse.de>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [RFC PATCH 4/6] drm/bridge: fsl-ldb: Implement hw state readout
Date: Tue, 29 Dec 2026 17:34:11 +0100
Message-ID: <20261229163429.400131-5-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229163429.400131-1-dario.binacchi@amarulasolutions.com>
References: <20261229163429.400131-1-dario.binacchi@amarulasolutions.com>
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Read out the state of the bridge from the hardware, so that the first
modeset can be skipped when the bootloader has already set up the
display.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

 drivers/gpu/drm/bridge/fsl-ldb.c | 69 ++++++++++++++++++++++++++++++++
 1 file changed, 69 insertions(+)

diff --git a/drivers/gpu/drm/bridge/fsl-ldb.c b/drivers/gpu/drm/bridge/fsl-ldb.c
index 3ac9fbc46343..5e37586de988 100644
--- a/drivers/gpu/drm/bridge/fsl-ldb.c
+++ b/drivers/gpu/drm/bridge/fsl-ldb.c
@@ -13,6 +13,8 @@
 #include <linux/regmap.h>
 
 #include <drm/drm_atomic_helper.h>
+#include <drm/drm_atomic_state_readout.h>
+#include <drm/drm_atomic_state_readout_helper.h>
 #include <drm/drm_bridge.h>
 #include <drm/drm_of.h>
 
@@ -254,6 +256,70 @@ static void fsl_ldb_atomic_disable(struct drm_bridge *bridge,
 	clk_disable_unprepare(fsl_ldb->clk);
 }
 
+static int fsl_ldb_readout_state(struct drm_bridge *bridge,
+				 struct drm_atomic_sro_state *state,
+				 struct drm_bridge_state *bridge_state,
+				 struct drm_crtc_state *crtc_state,
+				 struct drm_connector_state *conn_state)
+{
+	struct fsl_ldb *fsl_ldb = to_fsl_ldb(bridge);
+	struct drm_display_info *info = &conn_state->connector->display_info;
+	bool lvds_format_24bpp, lvds_format_jeida;
+	u32 mask, enabled, reg;
+	int ret;
+
+	ret = regmap_read(fsl_ldb->regmap, fsl_ldb->devdata->ldb_ctrl, &reg);
+	if (ret)
+		return ret;
+
+	mask = LDB_CTRL_CH0_ENABLE | LDB_CTRL_CH1_ENABLE | LDB_CTRL_SPLIT_MODE;
+	enabled = (fsl_ldb->ch0_enabled ? LDB_CTRL_CH0_ENABLE : 0) |
+		  (fsl_ldb->ch1_enabled ? LDB_CTRL_CH1_ENABLE : 0) |
+		  (fsl_ldb_is_dual(fsl_ldb) ? LDB_CTRL_SPLIT_MODE : 0);
+
+	/* The pipeline is active but the LVDS channels are not */
+	if ((reg & mask) != enabled)
+		return -EINVAL;
+
+	if (fsl_ldb->ch0_enabled) {
+		lvds_format_24bpp = reg & LDB_CTRL_CH0_DATA_WIDTH;
+		lvds_format_jeida = reg & LDB_CTRL_CH0_BIT_MAPPING;
+	} else {
+		lvds_format_24bpp = reg & LDB_CTRL_CH1_DATA_WIDTH;
+		lvds_format_jeida = reg & LDB_CTRL_CH1_BIT_MAPPING;
+	}
+
+	if (lvds_format_24bpp && lvds_format_jeida)
+		bridge_state->output_bus_cfg.format =
+			MEDIA_BUS_FMT_RGB888_1X7X4_JEIDA;
+	else if (lvds_format_24bpp)
+		bridge_state->output_bus_cfg.format =
+			MEDIA_BUS_FMT_RGB888_1X7X4_SPWG;
+	else if (lvds_format_jeida)
+		bridge_state->output_bus_cfg.format =
+			MEDIA_BUS_FMT_RGB666_1X7X3_SPWG;
+	else
+		return -EINVAL;
+
+	/* Rebuild the rest of the configuration the atomic helpers negotiate */
+	bridge_state->output_bus_cfg.flags = info->bus_flags;
+	bridge_state->input_bus_cfg.format = MEDIA_BUS_FMT_RGB888_1X24;
+	bridge_state->input_bus_cfg.flags = info->bus_flags;
+
+	return 0;
+}
+
+static void fsl_ldb_install_state(struct drm_bridge *bridge,
+				  struct drm_bridge_state *bridge_state,
+				  struct drm_crtc_state *crtc_state,
+				  struct drm_connector_state *conn_state)
+{
+	struct fsl_ldb *fsl_ldb = to_fsl_ldb(bridge);
+
+	/* Take the reference fsl_ldb_atomic_enable() would have taken */
+	clk_prepare_enable(fsl_ldb->clk);
+}
+
 #define MAX_INPUT_SEL_FORMATS 1
 static u32 *
 fsl_ldb_atomic_get_input_bus_fmts(struct drm_bridge *bridge,
@@ -299,6 +365,9 @@ static const struct drm_bridge_funcs funcs = {
 	.atomic_get_input_bus_fmts = fsl_ldb_atomic_get_input_bus_fmts,
 	.atomic_create_state = drm_atomic_helper_bridge_create_state,
 	.mode_valid = fsl_ldb_mode_valid,
+	.atomic_sro_readout_state = fsl_ldb_readout_state,
+	.atomic_sro_install_state = fsl_ldb_install_state,
+	.atomic_sro_compare_state = drm_atomic_helper_bridge_compare_state,
 };
 
 static int fsl_ldb_probe(struct platform_device *pdev)
-- 
2.43.0

