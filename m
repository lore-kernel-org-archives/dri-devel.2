Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0899606A320
	for <dri-devel@archiver.kernel.org>; Sat, 26 Dec 2026 17:33:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FrcKB1Lx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 96DDB10E5B5;
	Sat, 26 Dec 2026 17:33:13 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3023A10E5B5
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 17:33:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 12C0B43D4F;
 Sat, 26 Dec 2026 17:33:07 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798306387;
 b=cjcQkZ5iyjfmCULmyPmJtwlBjx6s31i+Gk5yBv/yDhjhpK4oLJnG9wygNAI2lkBXFw5y
 BOPIPkEbdXa2dA3EVWhpxX98yYr39z337TU/fnkHGmSt2kLa4BaJLcK/R9n2H5fiT9m4k
 tEWBSCcCv5ioKOaia0cj9FQ9WikvK16ZQ00U4iBy3lJtx535QXS7btOs7WDKTkPk4Tw2o
 RM1VFGsoiHYGI+hXoa0qCvcKOAp74IrER6bZ+UbeyYr+KPq7i5KSduzHh7pGyYgbaocgZ
 oevoVJy15IyRkyQApkSSFfAMu2l++fpnLFmNYziqjlOaj8qcgbHbZlWjo6msQBZmr8w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798306387;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=ws6oAx0V/5jQU7pNKUQcYoSPtk7zMXDuFU1VqOTQ4pM=;
 b=TTR8GiC7VcI0l7ezhoQlmNpEvWg4HRprokRp//k+osEbozBN6a0wn7cRqG8M7C7kGOZ4
 n10/gidujEFwG8RXJX8c9LH3rZbXjFBnMexIeQQ+xnrPjnfrhWSSUrxtoWJjL9tgVesWK
 LZl3WiRr8jcSHvDTVhtOVLzJTB/bzgViFTXUpQD7cfOaKts1H7NCz60c0NdZglkeXUBGG
 4hpv0BKIGXpbh24zh9q7KYefjyOCT9ngdYEYXnWAUHZOkH0ie2wcC+Os8zDy9MYIDtDkW
 bceH9rThZ/I19b29z3uw2sOH8kNDDEcpmDOo6MVnlbrAKegQj2vK8PkzTMI/Dkqppqw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 180F51F000DD;
 Sat, 26 Dec 2026 17:33:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798306386;
 bh=ws6oAx0V/5jQU7pNKUQcYoSPtk7zMXDuFU1VqOTQ4pM=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=FrcKB1LxHGXvIDs/LXZPUdCorFUcelmjo8r6U61NAaS+7cieFIZPcFonjP9F7wRWK
 HbbcOf+6UpQ0d5Uy0Yful793WEi9l/7IWBQBDe1Uv3wmxBmJ41SLjUYhBMeZQmGndH
 tcu32E2FFaIS5xATNDp3i2A7S+mGjjaHaY8w7SfjLRaIX7iu9F/CToLOBfIPB02SsZ
 zI5NN401hk5LU1wsZM9OUy+4buTAPTRAWM3eebok5ZBm7PI6zi9zKMFOYsHQ97FCM6
 1EY2bSW+4gkDaLPIHUKUTYUYY6kPCsklc6WYPCsZWCz84kGj2nnqrcaL714B/H8XWx
 pOjjKbU5T5R7g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 9915057DA3;
 Sat, 26 Dec 2026 17:33:05 +0000 (UTC)
From: Chris Jean via B4 Relay <devnull+gaarai.gaarai.com@kernel.org>
Date: Sat, 26 Dec 2026 11:33:07 -0600
Subject: [PATCH 3/3] drm/panel: st7703: Add Aislpc R36Max panel
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261226-r36max-st7703-v1-3-cf923fe4b369@gaarai.com>
References: <20261226-r36max-st7703-v1-0-cf923fe4b369@gaarai.com>
In-Reply-To: <20261226-r36max-st7703-v1-0-cf923fe4b369@gaarai.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 =?utf-8?q?Guido_G=C3=BCnther?= <agx@sigxcpu.org>, 
 Purism Kernel Team <kernel@puri.sm>, Ondrej Jirman <megi@xff.cz>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 Chris Jean <gaarai@gaarai.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798306384; l=7596;
 i=gaarai@gaarai.com; s=20261226; h=from:subject:message-id;
 bh=28AYFYEsYcL0Vs+thKVF9MIwEdNEfgxVvE0r9yYqZiI=;
 b=OBbnpPCUwIoR+PtI+n+NU+S0u4vFi4J9yhjtwtYoZFaX/QRe0VgeJGur8vKifcg/TekLi1w1E
 2R/8EKg+KfnASLD3Nbh+AUXnFyeKeCN/FQU9bO7FXeABjuL/E0LLfVR
X-Developer-Key: i=gaarai@gaarai.com; a=ed25519;
 pk=Jlsngc10KV90nc06Nn2tgbDIar86dSCWeODyZ3qZxGw=
X-Endpoint-Received: by B4 Relay for gaarai@gaarai.com/20261226 with
 auth_id=2001
X-Original-From: Chris Jean <gaarai@gaarai.com>
Content-Transfer-Encoding: 7bit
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
Reply-To: gaarai@gaarai.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Jean <gaarai@gaarai.com>

Add the 4.0" 720x720 ST7703 based panel of the Aislpc R36Max handheld
game console (Rockchip RK3326). The init sequence and the timings come
from the vendor device tree.

Unlike the other ST7703 panels, this one shows no video unless:

- sleep out and display on are also sent from prepare, right after the
  init sequence and before the video stream starts, as the vendor
  kernel does. Sent from enable, once video runs, the commands are
  accepted but the panel keeps showing a stale frame. Add a
  display_on_in_prepare flag to the panel description for this; enable
  then has nothing left to do for this panel.
- the DSI clock is non-continuous. With a continuous clock the panel
  answers commands but shows no video.

Tested on an R36Max: picture on a cold power-on, on a warm restart and
after resume from suspend to RAM.

This patch was prepared with an AI coding assistant (Claude Code,
Claude Opus 5.5); see the cover letter.

Signed-off-by: Chris Jean <gaarai@gaarai.com>
---
 drivers/gpu/drm/panel/panel-sitronix-st7703.c | 92 +++++++++++++++++++++++++++
 1 file changed, 92 insertions(+)

diff --git a/drivers/gpu/drm/panel/panel-sitronix-st7703.c b/drivers/gpu/drm/panel/panel-sitronix-st7703.c
index 57b964e939fb..ad836cd18027 100644
--- a/drivers/gpu/drm/panel/panel-sitronix-st7703.c
+++ b/drivers/gpu/drm/panel/panel-sitronix-st7703.c
@@ -71,6 +71,11 @@ struct st7703_panel_desc {
 	unsigned long mode_flags;
 	enum mipi_dsi_pixel_format format;
 	void (*init_sequence)(struct mipi_dsi_multi_context *dsi_ctx);
+	/*
+	 * Also send sleep out and display on from prepare, before the video
+	 * stream starts: some panels stay dark when they come from enable.
+	 */
+	bool display_on_in_prepare;
 };
 
 static inline struct st7703 *panel_to_st7703(struct drm_panel *panel)
@@ -592,6 +597,82 @@ static const struct st7703_panel_desc rgb10max3_panel_desc = {
 	.init_sequence = rgb10max3_panel_init_sequence,
 };
 
+static void r36max_init_sequence(struct mipi_dsi_multi_context *dsi_ctx)
+{
+	/* Init sequence from the vendor device tree (panel-init-sequence). */
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, ST7703_CMD_SETEXTC, 0xf1, 0x12, 0x83);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, ST7703_CMD_SETAPID, 0x00, 0x00, 0x00, 0xda, 0x80);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, ST7703_CMD_SETDISP, 0x3c, 0x12, 0x30);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, ST7703_CMD_SETRGBIF, 0x10, 0x10, 0x28, 0x28, 0x03,
+				     0xff, 0x00, 0x00, 0x00, 0x00);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, ST7703_CMD_SETCYC, 0x80);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, ST7703_CMD_SETBGP, 0x0a, 0x0a);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, ST7703_CMD_SETVCOM, 0x97, 0x97);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, ST7703_CMD_SETPOWER_EXT, 0x26, 0x22, 0xf0, 0x13);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, ST7703_CMD_SETMIPI, 0x33, 0x81, 0x05, 0xf9, 0x0e,
+				     0x0e, 0x20, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x44,
+				     0x25, 0x00, 0x90, 0x0a, 0x00, 0x00, 0x01, 0x4f, 0x01, 0x00,
+				     0x00, 0x37);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, ST7703_CMD_SETVDC, 0x47);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, ST7703_CMD_UNKNOWN_BF, 0x02, 0x11, 0x00);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, ST7703_CMD_SETSCR, 0x73, 0x73, 0x50, 0x50, 0x00,
+				     0x00, 0x12, 0x70, 0x00);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, ST7703_CMD_SETPOWER, 0x25, 0x00, 0x32, 0x32, 0x77,
+				     0xe4, 0xff, 0xff, 0xcc, 0xcc, 0x77, 0x77);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, ST7703_CMD_SETECO, 0x82, 0x00, 0xbf, 0xff, 0x00,
+				     0xff);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, ST7703_CMD_SETIO, 0xb8, 0x00, 0x0a, 0x00, 0x00, 0x00);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, ST7703_CMD_SETCABC, 0x10, 0x40, 0x1e, 0x02);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, ST7703_CMD_SETPANEL, 0x0b);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, ST7703_CMD_SETGAMMA, 0x00, 0x0b, 0x10, 0x2c, 0x3d,
+				     0x3f, 0x42, 0x3a, 0x07, 0x0d, 0x0f, 0x13, 0x15, 0x13, 0x14,
+				     0x0f, 0x16, 0x00, 0x0b, 0x10, 0x2c, 0x3d, 0x3f, 0x42, 0x3a,
+				     0x07, 0x0d, 0x0f, 0x13, 0x15, 0x13, 0x14, 0x0f, 0x16);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, ST7703_CMD_SETEQ, 0x07, 0x07, 0x0b, 0x0b, 0x0b, 0x0b,
+				     0x00, 0x00, 0x00, 0x00, 0xff, 0x00, 0xc0, 0x10);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, ST7703_CMD_SETGIP1, 0xc8, 0x10, 0x0a, 0x00, 0x00,
+				     0x80, 0x81, 0x12, 0x31, 0x23, 0x4f, 0x86, 0xa0, 0x00, 0x47,
+				     0x08, 0x00, 0x00, 0x0c, 0x00, 0x00, 0x00, 0x00, 0x00, 0x0c,
+				     0x00, 0x00, 0x00, 0x98, 0x02, 0x8b, 0xaf, 0x46, 0x02, 0x88,
+				     0x88, 0x88, 0x88, 0x88, 0x98, 0x13, 0x8b, 0xaf, 0x57, 0x13,
+				     0x88, 0x88, 0x88, 0x88, 0x88, 0x00, 0x00, 0x00, 0x00, 0x00,
+				     0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, ST7703_CMD_SETGIP2, 0x97, 0x0c, 0x09, 0x09, 0x09,
+				     0x78, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x9f, 0x31, 0x8b,
+				     0xa8, 0x31, 0x75, 0x88, 0x88, 0x88, 0x88, 0x88, 0x9f, 0x20,
+				     0x8b, 0xa8, 0x20, 0x64, 0x88, 0x88, 0x88, 0x88, 0x88, 0x23,
+				     0x00, 0x00, 0x02, 0x71, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
+				     0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x40,
+				     0x80, 0x81, 0x00, 0x00, 0x00, 0x00);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, ST7703_CMD_UNKNOWN_EF, 0xff, 0xff, 0x01);
+}
+
+static const struct drm_display_mode r36max_mode = {
+	.hdisplay	= 720,
+	.hsync_start	= 720 + 140,
+	.hsync_end	= 720 + 140 + 80,
+	.htotal		= 720 + 140 + 80 + 140,
+	.vdisplay	= 720,
+	.vsync_start	= 720 + 20,
+	.vsync_end	= 720 + 20 + 4,
+	.vtotal		= 720 + 20 + 4 + 20,
+	.clock		= 50000,
+	.flags		= DRM_MODE_FLAG_NHSYNC | DRM_MODE_FLAG_NVSYNC,
+	.width_mm	= 72,
+	.height_mm	= 72,
+};
+
+static const struct st7703_panel_desc r36max_desc = {
+	.mode = &r36max_mode,
+	.lanes = 4,
+	.mode_flags = MIPI_DSI_MODE_VIDEO | MIPI_DSI_MODE_VIDEO_BURST |
+		      MIPI_DSI_MODE_NO_EOT_PACKET | MIPI_DSI_MODE_LPM |
+		      MIPI_DSI_CLOCK_NON_CONTINUOUS,
+	.format = MIPI_DSI_FMT_RGB888,
+	.init_sequence = r36max_init_sequence,
+	.display_on_in_prepare = true,
+};
+
 static void gameforcechi_init_sequence(struct mipi_dsi_multi_context *dsi_ctx)
 {
 	/*
@@ -870,6 +951,9 @@ static int st7703_enable(struct drm_panel *panel)
 	struct mipi_dsi_device *dsi = to_mipi_dsi_device(ctx->dev);
 	struct mipi_dsi_multi_context dsi_ctx = {.dsi = dsi};
 
+	if (ctx->desc->display_on_in_prepare)
+		return 0;
+
 	mipi_dsi_dcs_exit_sleep_mode_multi(&dsi_ctx);
 
 	/* It takes the controller 120 msec to wake up after sleep. */
@@ -941,6 +1025,13 @@ static int st7703_prepare(struct drm_panel *panel)
 
 	ctx->desc->init_sequence(&dsi_ctx);
 
+	if (ctx->desc->display_on_in_prepare) {
+		mipi_dsi_dcs_exit_sleep_mode_multi(&dsi_ctx);
+		/* It takes the controller 120 msec to wake up after sleep. */
+		mipi_dsi_msleep(&dsi_ctx, 120);
+		mipi_dsi_dcs_set_display_on_multi(&dsi_ctx);
+	}
+
 	if (dsi_ctx.accum_err) {
 		gpiod_set_value_cansleep(ctx->reset_gpio, 1);
 		regulator_disable(ctx->iovcc);
@@ -1114,6 +1205,7 @@ static void st7703_remove(struct mipi_dsi_device *dsi)
 }
 
 static const struct of_device_id st7703_of_match[] = {
+	{ .compatible = "aislpc,r36max-panel", .data = &r36max_desc },
 	{ .compatible = "anbernic,rg353v-panel-v2", .data = &rg353v2_desc },
 	{ .compatible = "ayaneo,pocket-ds-lower-panel", .data = &ayaneo_pocket_ds_lower_desc },
 	{ .compatible = "dcltek,dt300248", .data = &dcltek_dt300248_desc },

-- 
2.53.0


