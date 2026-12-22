Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D103606A6B2
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 07:21:35 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 090BE10E815;
	Tue, 22 Dec 2026 07:21:32 +0000 (UTC)
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C0B1710E5AE
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 07:21:28 +0000 (UTC)
X-UUID: 4935931afdd811f19a56ed5b684f684d-20261222
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19, REQID:bcf8c288-ca35-4f8f-af54-135fa3263a4e, IP:0,
 U
 RL:0,TC:0,Content:0,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
 :release,TS:25
X-CID-META: VersionHash:7db8b62, CLOUDID:10ccfa8710a615e79bdbdd5779804202,
 BulkI
 D:nil,BulkQuantity:0,SF:81|82|102|850|865|898,TC:nil,Content:0|15|50|99,ED
 M:5,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0
 ,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 4935931afdd811f19a56ed5b684f684d-20261222
X-User: yanglinlin@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
 (envelope-from <yanglinlin@kylinos.cn>)
 (Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
 with ESMTP id 1552877885; Tue, 22 Dec 2026 15:21:20 +0800
From: Linlin Yang <yanglinlin@kylinos.cn>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Simona Vetter <simona@ffwll.ch>,
 David Airlie <airlied@gmail.com>, Jessica Zhang <jesszhan0024@gmail.com>,
 Douglas Anderson <dianders@chromium.org>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Linlin Yang <yanglinlin@kylinos.cn>
Subject: [PATCH v2 4/4] drm/panel: samsung-s6e63j0x03: Use mipi_dsi_*_multi()
 functions
Date: Tue, 22 Dec 2026 15:21:07 +0800
Message-Id: <20261222072107.436570-5-yanglinlin@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261222072107.436570-1-yanglinlin@kylinos.cn>
References: <20261222072107.436570-1-yanglinlin@kylinos.cn>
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated mipi_dsi_dcs_write_buffer(),
mipi_dsi_dcs_set_display_off(), mipi_dsi_dcs_enter_sleep_mode(),
mipi_dsi_dcs_set_column_address(), mipi_dsi_dcs_set_page_address(),
mipi_dsi_dcs_exit_sleep_mode(), mipi_dsi_dcs_set_display_brightness(),
mipi_dsi_dcs_set_tear_on() and mipi_dsi_dcs_set_display_on() calls
with their _multi variants, as suggested in Documentation/gpu/todo.rst.

Drop the local s6e63j0x03_dcs_write_seq() wrapper and its
s6e63j0x03_dcs_write_seq_static() macro in favour of the core
mipi_dsi_dcs_write_buffer_multi() and mipi_dsi_dcs_write_seq_multi()
helpers. The level-2 key command now goes through
samsung_dsi_test_key_on_lvl2() from panel-samsung-dsi.h, which is
byte-identical to the former local helper and is already shared by
the other Samsung panel drivers. The gamma table update in the
backlight path uses the same conversion and keeps skipping the
brightness update when a command fails.

In prepare(), initialization errors stop subsequent transfers and
are propagated through the existing power-off cleanup path. In
disable() and enable(), the backlight power state changes are still
skipped when a command fails, matching the previous behavior.

The _multi helpers log command failures, so the per-call error
checks are removed.

Signed-off-by: Linlin Yang <yanglinlin@kylinos.cn>
---
Changes in v2:
- Drop the s6e63j0x03_dcs_write_seq(),
  s6e63j0x03_dcs_write_seq_static() and
  s6e63j0x03_enable_lv2_command() wrappers in favour of
  mipi_dsi_dcs_write_buffer_multi(),
  mipi_dsi_dcs_write_seq_multi() and samsung_dsi_test_key_on_lvl2()
  from panel-samsung-dsi.h, as suggested in review feedback on v1.
---
 .../gpu/drm/panel/panel-samsung-s6e63j0x03.c  | 200 ++++++------------
 1 file changed, 67 insertions(+), 133 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-samsung-s6e63j0x03.c b/drivers/gpu/drm/panel/panel-samsung-s6e63j0x03.c
index 1f825d995686..54cc90b3cac8 100644
--- a/drivers/gpu/drm/panel/panel-samsung-s6e63j0x03.c
+++ b/drivers/gpu/drm/panel/panel-samsung-s6e63j0x03.c
@@ -20,7 +20,8 @@
 #include <drm/drm_modes.h>
 #include <drm/drm_panel.h>
 
-#define MCS_LEVEL2_KEY		0xf0
+#include "panel-samsung-dsi.h"
+
 #define MCS_MTP_KEY		0xf1
 #define MCS_MTP_SET3		0xd4
 
@@ -116,32 +117,14 @@ static inline struct s6e63j0x03 *panel_to_s6e63j0x03(struct drm_panel *panel)
 	return container_of(panel, struct s6e63j0x03, panel);
 }
 
-static inline ssize_t s6e63j0x03_dcs_write_seq(struct s6e63j0x03 *ctx,
-					const void *seq, size_t len)
-{
-	struct mipi_dsi_device *dsi = to_mipi_dsi_device(ctx->dev);
-
-	return mipi_dsi_dcs_write_buffer(dsi, seq, len);
-}
-
-#define s6e63j0x03_dcs_write_seq_static(ctx, seq...)			\
-	({								\
-		static const u8 d[] = { seq };				\
-		s6e63j0x03_dcs_write_seq(ctx, d, ARRAY_SIZE(d));	\
-	})
-
-static inline int s6e63j0x03_enable_lv2_command(struct s6e63j0x03 *ctx)
-{
-	return s6e63j0x03_dcs_write_seq_static(ctx, MCS_LEVEL2_KEY, 0x5a, 0x5a);
-}
-
-static inline int s6e63j0x03_apply_mtp_key(struct s6e63j0x03 *ctx, bool on)
+static inline void s6e63j0x03_apply_mtp_key(struct mipi_dsi_multi_context *dsi_ctx,
+					    bool on)
 {
 	if (on)
-		return s6e63j0x03_dcs_write_seq_static(ctx,
+		mipi_dsi_dcs_write_seq_multi(dsi_ctx,
 				MCS_MTP_KEY, 0x5a, 0x5a);
-
-	return s6e63j0x03_dcs_write_seq_static(ctx, MCS_MTP_KEY, 0xa5, 0xa5);
+	else
+		mipi_dsi_dcs_write_seq_multi(dsi_ctx, MCS_MTP_KEY, 0xa5, 0xa5);
 }
 
 static int s6e63j0x03_power_on(struct s6e63j0x03 *ctx)
@@ -183,20 +166,17 @@ static int s6e63j0x03_update_gamma(struct s6e63j0x03 *ctx,
 					unsigned int brightness)
 {
 	struct backlight_device *bl_dev = ctx->bl_dev;
+	struct mipi_dsi_multi_context dsi_ctx = {
+		.dsi = to_mipi_dsi_device(ctx->dev),
+	};
 	unsigned int index = s6e63j0x03_get_brightness_index(brightness);
-	int ret;
 
-	ret = s6e63j0x03_apply_mtp_key(ctx, true);
-	if (ret < 0)
-		return ret;
-
-	ret = s6e63j0x03_dcs_write_seq(ctx, gamma_tbl[index], GAMMA_CMD_CNT);
-	if (ret < 0)
-		return ret;
+	s6e63j0x03_apply_mtp_key(&dsi_ctx, true);
+	mipi_dsi_dcs_write_buffer_multi(&dsi_ctx, gamma_tbl[index], GAMMA_CMD_CNT);
+	s6e63j0x03_apply_mtp_key(&dsi_ctx, false);
 
-	ret = s6e63j0x03_apply_mtp_key(ctx, false);
-	if (ret < 0)
-		return ret;
+	if (dsi_ctx.accum_err)
+		return dsi_ctx.accum_err;
 
 	bl_dev->props.brightness = brightness;
 
@@ -218,22 +198,21 @@ static const struct backlight_ops s6e63j0x03_bl_ops = {
 static int s6e63j0x03_disable(struct drm_panel *panel)
 {
 	struct s6e63j0x03 *ctx = panel_to_s6e63j0x03(panel);
-	struct mipi_dsi_device *dsi = to_mipi_dsi_device(ctx->dev);
-	int ret;
+	struct mipi_dsi_multi_context dsi_ctx = {
+		.dsi = to_mipi_dsi_device(ctx->dev),
+	};
 
-	ret = mipi_dsi_dcs_set_display_off(dsi);
-	if (ret < 0)
-		return ret;
+	mipi_dsi_dcs_set_display_off_multi(&dsi_ctx);
+	if (dsi_ctx.accum_err)
+		return dsi_ctx.accum_err;
 
 	ctx->bl_dev->props.power = BACKLIGHT_POWER_REDUCED;
 
-	ret = mipi_dsi_dcs_enter_sleep_mode(dsi);
-	if (ret < 0)
-		return ret;
+	mipi_dsi_dcs_enter_sleep_mode_multi(&dsi_ctx);
 
-	msleep(120);
+	mipi_dsi_msleep(&dsi_ctx, 120);
 
-	return 0;
+	return dsi_ctx.accum_err;
 }
 
 static int s6e63j0x03_unprepare(struct drm_panel *panel)
@@ -250,148 +229,103 @@ static int s6e63j0x03_unprepare(struct drm_panel *panel)
 	return 0;
 }
 
-static int s6e63j0x03_panel_init(struct s6e63j0x03 *ctx)
+static void s6e63j0x03_panel_init(struct mipi_dsi_multi_context *dsi_ctx)
 {
-	struct mipi_dsi_device *dsi = to_mipi_dsi_device(ctx->dev);
-	int ret;
-
-	ret = s6e63j0x03_enable_lv2_command(ctx);
-	if (ret < 0)
-		return ret;
-
-	ret = s6e63j0x03_apply_mtp_key(ctx, true);
-	if (ret < 0)
-		return ret;
+	samsung_dsi_test_key_on_lvl2(dsi_ctx);
+	s6e63j0x03_apply_mtp_key(dsi_ctx, true);
 
 	/* set porch adjustment */
-	ret = s6e63j0x03_dcs_write_seq_static(ctx, 0xf2, 0x1c, 0x28);
-	if (ret < 0)
-		return ret;
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xf2, 0x1c, 0x28);
 
 	/* set frame freq */
-	ret = s6e63j0x03_dcs_write_seq_static(ctx, 0xb5, 0x00, 0x02, 0x00);
-	if (ret < 0)
-		return ret;
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xb5, 0x00, 0x02, 0x00);
 
 	/* set caset, paset */
-	ret = mipi_dsi_dcs_set_column_address(dsi, FIRST_COLUMN,
-		default_mode.hdisplay - 1 + FIRST_COLUMN);
-	if (ret < 0)
-		return ret;
-
-	ret = mipi_dsi_dcs_set_page_address(dsi, 0, default_mode.vdisplay - 1);
-	if (ret < 0)
-		return ret;
+	mipi_dsi_dcs_set_column_address_multi(dsi_ctx, FIRST_COLUMN,
+			default_mode.hdisplay - 1 + FIRST_COLUMN);
+	mipi_dsi_dcs_set_page_address_multi(dsi_ctx, 0, default_mode.vdisplay - 1);
 
 	/* set ltps timming 0, 1 */
-	ret = s6e63j0x03_dcs_write_seq_static(ctx, 0xf8, 0x08, 0x08, 0x08, 0x17,
-		0x00, 0x2a, 0x02, 0x26, 0x00, 0x00, 0x02, 0x00, 0x00);
-	if (ret < 0)
-		return ret;
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xf8, 0x08, 0x08, 0x08, 0x17,
+			0x00, 0x2a, 0x02, 0x26, 0x00, 0x00, 0x02, 0x00, 0x00);
 
-	ret = s6e63j0x03_dcs_write_seq_static(ctx, 0xf7, 0x02);
-	if (ret < 0)
-		return ret;
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xf7, 0x02);
 
 	/* set param pos te_edge */
-	ret = s6e63j0x03_dcs_write_seq_static(ctx, 0xb0, 0x01);
-	if (ret < 0)
-		return ret;
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xb0, 0x01);
 
 	/* set te rising edge */
-	ret = s6e63j0x03_dcs_write_seq_static(ctx, 0xe2, 0x0f);
-	if (ret < 0)
-		return ret;
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xe2, 0x0f);
 
 	/* set param pos default */
-	ret = s6e63j0x03_dcs_write_seq_static(ctx, 0xb0, 0x00);
-	if (ret < 0)
-		return ret;
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xb0, 0x00);
 
-	ret = mipi_dsi_dcs_exit_sleep_mode(dsi);
-	if (ret < 0)
-		return ret;
-
-	ret = s6e63j0x03_apply_mtp_key(ctx, false);
-	if (ret < 0)
-		return ret;
+	mipi_dsi_dcs_exit_sleep_mode_multi(dsi_ctx);
 
-	return 0;
+	s6e63j0x03_apply_mtp_key(dsi_ctx, false);
 }
 
 static int s6e63j0x03_prepare(struct drm_panel *panel)
 {
 	struct s6e63j0x03 *ctx = panel_to_s6e63j0x03(panel);
+	struct mipi_dsi_multi_context dsi_ctx = {
+		.dsi = to_mipi_dsi_device(ctx->dev),
+	};
 	int ret;
 
 	ret = s6e63j0x03_power_on(ctx);
 	if (ret < 0)
 		return ret;
 
-	ret = s6e63j0x03_panel_init(ctx);
-	if (ret < 0)
-		goto err;
+	s6e63j0x03_panel_init(&dsi_ctx);
+
+	if (dsi_ctx.accum_err) {
+		s6e63j0x03_power_off(ctx);
+		return dsi_ctx.accum_err;
+	}
 
 	ctx->bl_dev->props.power = BACKLIGHT_POWER_REDUCED;
 
 	return 0;
-
-err:
-	s6e63j0x03_power_off(ctx);
-	return ret;
 }
 
 static int s6e63j0x03_enable(struct drm_panel *panel)
 {
 	struct s6e63j0x03 *ctx = panel_to_s6e63j0x03(panel);
-	struct mipi_dsi_device *dsi = to_mipi_dsi_device(ctx->dev);
-	int ret;
+	struct mipi_dsi_multi_context dsi_ctx = {
+		.dsi = to_mipi_dsi_device(ctx->dev),
+	};
 
 	msleep(120);
 
-	ret = s6e63j0x03_apply_mtp_key(ctx, true);
-	if (ret < 0)
-		return ret;
+	s6e63j0x03_apply_mtp_key(&dsi_ctx, true);
 
 	/* set elvss_cond */
-	ret = s6e63j0x03_dcs_write_seq_static(ctx, 0xb1, 0x00, 0x09);
-	if (ret < 0)
-		return ret;
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xb1, 0x00, 0x09);
 
 	/* set pos */
-	ret = s6e63j0x03_dcs_write_seq_static(ctx,
-		MIPI_DCS_SET_ADDRESS_MODE, 0x40);
-	if (ret < 0)
-		return ret;
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx,
+			MIPI_DCS_SET_ADDRESS_MODE, 0x40);
 
 	/* set default white brightness */
-	ret = mipi_dsi_dcs_set_display_brightness(dsi, 0x00ff);
-	if (ret < 0)
-		return ret;
+	mipi_dsi_dcs_set_display_brightness_multi(&dsi_ctx, 0x00ff);
 
 	/* set white ctrl */
-	ret = s6e63j0x03_dcs_write_seq_static(ctx,
-		MIPI_DCS_WRITE_CONTROL_DISPLAY, 0x20);
-	if (ret < 0)
-		return ret;
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx,
+			MIPI_DCS_WRITE_CONTROL_DISPLAY, 0x20);
 
 	/* set acl off */
-	ret = s6e63j0x03_dcs_write_seq_static(ctx,
-		MIPI_DCS_WRITE_POWER_SAVE, 0x00);
-	if (ret < 0)
-		return ret;
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx,
+			MIPI_DCS_WRITE_POWER_SAVE, 0x00);
 
-	ret = mipi_dsi_dcs_set_tear_on(dsi, MIPI_DSI_DCS_TEAR_MODE_VBLANK);
-	if (ret < 0)
-		return ret;
+	mipi_dsi_dcs_set_tear_on_multi(&dsi_ctx, MIPI_DSI_DCS_TEAR_MODE_VBLANK);
 
-	ret = s6e63j0x03_apply_mtp_key(ctx, false);
-	if (ret < 0)
-		return ret;
+	s6e63j0x03_apply_mtp_key(&dsi_ctx, false);
 
-	ret = mipi_dsi_dcs_set_display_on(dsi);
-	if (ret < 0)
-		return ret;
+	mipi_dsi_dcs_set_display_on_multi(&dsi_ctx);
+
+	if (dsi_ctx.accum_err)
+		return dsi_ctx.accum_err;
 
 	ctx->bl_dev->props.power = BACKLIGHT_POWER_ON;
 
-- 
2.25.1

