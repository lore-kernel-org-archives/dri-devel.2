Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 648D4606A697
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 07:21:34 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0DEAC10E796;
	Tue, 22 Dec 2026 07:21:31 +0000 (UTC)
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3CC3D10E407
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 07:21:25 +0000 (UTC)
X-UUID: 4761646afdd811f19a56ed5b684f684d-20261222
X-CID-CACHE: Type:Local,Time:202612221457+08,HitQuantity:1
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19, REQID:1ab395eb-4264-4cf1-ad9a-08230a8c7181, IP:0,
 U
 RL:0,TC:0,Content:0,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
 :release,TS:25
X-CID-META: VersionHash:7db8b62, CLOUDID:afd47e9ae93133833d4f3881e8c6c757,
 BulkI
 D:nil,BulkQuantity:0,SF:81|82|102|850|865|898,TC:nil,Content:0|15|50|99,ED
 M:5,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0
 ,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 4761646afdd811f19a56ed5b684f684d-20261222
X-User: yanglinlin@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
 (envelope-from <yanglinlin@kylinos.cn>)
 (Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
 with ESMTP id 833178290; Tue, 22 Dec 2026 15:21:17 +0800
From: Linlin Yang <yanglinlin@kylinos.cn>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Simona Vetter <simona@ffwll.ch>,
 David Airlie <airlied@gmail.com>, Jessica Zhang <jesszhan0024@gmail.com>,
 Douglas Anderson <dianders@chromium.org>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Linlin Yang <yanglinlin@kylinos.cn>
Subject: [PATCH v2 2/4] drm/panel: boe-himax8279d: Use mipi_dsi_*_multi()
 functions
Date: Tue, 22 Dec 2026 15:21:05 +0800
Message-Id: <20261222072107.436570-3-yanglinlin@kylinos.cn>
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
mipi_dsi_dcs_exit_sleep_mode() and mipi_dsi_dcs_set_display_on()
calls with their _multi variants, as suggested in
Documentation/gpu/todo.rst.

The send_mipi_cmds() helper now takes a mipi_dsi_multi_context and
issues the init commands through it. In prepare(), the first failed
command stops subsequent transfers and its error is propagated
through the existing poweroff path.

In unprepare(), clear accum_err between commands so that
ENTER_SLEEP_MODE is still attempted if SET_DISPLAY_OFF fails,
preserving the original error handling behavior. The GPIO power-off
still always runs and unprepare() continues to return 0.

The _multi helpers log command failures, so the per-call dev_err()
messages are removed.

Signed-off-by: Linlin Yang <yanglinlin@kylinos.cn>
---
 drivers/gpu/drm/panel/panel-boe-himax8279d.c | 80 +++++++-------------
 1 file changed, 28 insertions(+), 52 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-boe-himax8279d.c b/drivers/gpu/drm/panel/panel-boe-himax8279d.c
index 4a8560b4b899..a161f2faa3e9 100644
--- a/drivers/gpu/drm/panel/panel-boe-himax8279d.c
+++ b/drivers/gpu/drm/panel/panel-boe-himax8279d.c
@@ -61,49 +61,38 @@ static void disable_gpios(struct panel_info *pinfo)
 	gpiod_set_value(pinfo->pp18_gpio, 0);
 }
 
-static int send_mipi_cmds(struct drm_panel *panel, const struct panel_cmd *cmds)
+static void send_mipi_cmds(struct mipi_dsi_multi_context *ctx,
+			   struct panel_info *pinfo)
 {
-	struct panel_info *pinfo = to_panel_info(panel);
-	unsigned int i = 0;
-	int err;
+	const struct panel_cmd *cmds = pinfo->desc->on_cmds;
+	unsigned int i;
 
-	for (i = 0; i < pinfo->desc->on_cmds_num; i++) {
-		err = mipi_dsi_dcs_write_buffer(pinfo->link, &cmds[i],
+	for (i = 0; i < pinfo->desc->on_cmds_num; i++)
+		mipi_dsi_dcs_write_buffer_multi(ctx, &cmds[i],
 						sizeof(struct panel_cmd));
-
-		if (err < 0)
-			return err;
-	}
-
-	return 0;
 }
 
 static int boe_panel_disable(struct drm_panel *panel)
 {
 	struct panel_info *pinfo = to_panel_info(panel);
-	int err;
+	struct mipi_dsi_multi_context dsi_ctx = { .dsi = pinfo->link };
 
-	err = mipi_dsi_dcs_set_display_off(pinfo->link);
-	if (err < 0) {
-		dev_err(panel->dev, "failed to set display off: %d\n", err);
-		return err;
-	}
+	mipi_dsi_dcs_set_display_off_multi(&dsi_ctx);
 
-	return 0;
+	return dsi_ctx.accum_err;
 }
 
 static int boe_panel_unprepare(struct drm_panel *panel)
 {
 	struct panel_info *pinfo = to_panel_info(panel);
-	int err;
+	struct mipi_dsi_multi_context dsi_ctx = { .dsi = pinfo->link };
 
-	err = mipi_dsi_dcs_set_display_off(pinfo->link);
-	if (err < 0)
-		dev_err(panel->dev, "failed to set display off: %d\n", err);
+	mipi_dsi_dcs_set_display_off_multi(&dsi_ctx);
 
-	err = mipi_dsi_dcs_enter_sleep_mode(pinfo->link);
-	if (err < 0)
-		dev_err(panel->dev, "failed to enter sleep mode: %d\n", err);
+	/* ENTER_SLEEP_MODE is still attempted if SET_DISPLAY_OFF fails. */
+	dsi_ctx.accum_err = 0;
+
+	mipi_dsi_dcs_enter_sleep_mode_multi(&dsi_ctx);
 
 	/* sleep_mode_delay: 1ms - 2ms */
 	usleep_range(1000, 2000);
@@ -116,7 +105,7 @@ static int boe_panel_unprepare(struct drm_panel *panel)
 static int boe_panel_prepare(struct drm_panel *panel)
 {
 	struct panel_info *pinfo = to_panel_info(panel);
-	int err;
+	struct mipi_dsi_multi_context dsi_ctx = { .dsi = pinfo->link };
 
 	gpiod_set_value(pinfo->pp18_gpio, 1);
 	/* T1: 5ms - 6ms */
@@ -140,51 +129,38 @@ static int boe_panel_prepare(struct drm_panel *panel)
 	usleep_range(5000, 6000);
 
 	/* send init code */
-	err = send_mipi_cmds(panel, pinfo->desc->on_cmds);
-	if (err < 0) {
-		dev_err(panel->dev, "failed to send DCS Init Code: %d\n", err);
-		goto poweroff;
-	}
+	send_mipi_cmds(&dsi_ctx, pinfo);
 
-	err = mipi_dsi_dcs_exit_sleep_mode(pinfo->link);
-	if (err < 0) {
-		dev_err(panel->dev, "failed to exit sleep mode: %d\n", err);
-		goto poweroff;
-	}
+	mipi_dsi_dcs_exit_sleep_mode_multi(&dsi_ctx);
 
 	/* T6: 120ms - 121ms */
-	usleep_range(120000, 121000);
+	mipi_dsi_usleep_range(&dsi_ctx, 120000, 121000);
 
-	err = mipi_dsi_dcs_set_display_on(pinfo->link);
-	if (err < 0) {
-		dev_err(panel->dev, "failed to set display on: %d\n", err);
-		goto poweroff;
-	}
+	mipi_dsi_dcs_set_display_on_multi(&dsi_ctx);
 
 	/* T7: 20ms - 21ms */
-	usleep_range(20000, 21000);
+	mipi_dsi_usleep_range(&dsi_ctx, 20000, 21000);
+
+	if (dsi_ctx.accum_err)
+		goto poweroff;
 
 	return 0;
 
 poweroff:
 	disable_gpios(pinfo);
-	return err;
+	return dsi_ctx.accum_err;
 }
 
 static int boe_panel_enable(struct drm_panel *panel)
 {
 	struct panel_info *pinfo = to_panel_info(panel);
-	int ret;
+	struct mipi_dsi_multi_context dsi_ctx = { .dsi = pinfo->link };
 
 	usleep_range(120000, 121000);
 
-	ret = mipi_dsi_dcs_set_display_on(pinfo->link);
-	if (ret < 0) {
-		dev_err(panel->dev, "failed to set display on: %d\n", ret);
-		return ret;
-	}
+	mipi_dsi_dcs_set_display_on_multi(&dsi_ctx);
 
-	return 0;
+	return dsi_ctx.accum_err;
 }
 
 static int boe_panel_get_modes(struct drm_panel *panel,
-- 
2.25.1

