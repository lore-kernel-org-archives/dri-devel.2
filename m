Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1147B606A6A9
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 07:21:33 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0736510E60E;
	Tue, 22 Dec 2026 07:21:31 +0000 (UTC)
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6519610E407
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 07:21:23 +0000 (UTC)
X-UUID: 469d2a3cfdd811f19a56ed5b684f684d-20261222
X-CID-CACHE: Type:Local,Time:202612221457+08,HitQuantity:1
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19, REQID:b8cfcdf1-a6a8-4ad5-b24a-bb04cd3598f4, IP:0,
 U
 RL:0,TC:0,Content:0,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
 :release,TS:25
X-CID-META: VersionHash:7db8b62, CLOUDID:90f11f1f30750e54be3adbbc6e84f45a,
 BulkI
 D:nil,BulkQuantity:0,SF:81|82|102|850|865|898,TC:nil,Content:0|15|50|99,ED
 M:5,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0
 ,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 469d2a3cfdd811f19a56ed5b684f684d-20261222
X-User: yanglinlin@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
 (envelope-from <yanglinlin@kylinos.cn>)
 (Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
 with ESMTP id 875563238; Tue, 22 Dec 2026 15:21:16 +0800
From: Linlin Yang <yanglinlin@kylinos.cn>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Simona Vetter <simona@ffwll.ch>,
 David Airlie <airlied@gmail.com>, Jessica Zhang <jesszhan0024@gmail.com>,
 Douglas Anderson <dianders@chromium.org>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Linlin Yang <yanglinlin@kylinos.cn>
Subject: [PATCH v2 1/4] drm/panel: innolux-p079zca: Use mipi_dsi_*_multi()
 functions
Date: Tue, 22 Dec 2026 15:21:04 +0800
Message-Id: <20261222072107.436570-2-yanglinlin@kylinos.cn>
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

Replace the deprecated mipi_dsi_dcs_set_display_off(),
mipi_dsi_dcs_enter_sleep_mode(), mipi_dsi_dcs_exit_sleep_mode() and
mipi_dsi_dcs_set_display_on() calls with their _multi variants, as
suggested in Documentation/gpu/todo.rst.

In prepare(), the first failed DCS command prevents subsequent
transfers and its error is propagated through the existing poweroff
path.

In unprepare(), clear accum_err between commands so that
ENTER_SLEEP_MODE is still attempted if SET_DISPLAY_OFF fails,
preserving the original error handling behavior. The power-off
sequence (GPIO and regulators) now always runs to completion: it
previously returned early when ENTER_SLEEP_MODE failed, which left
the panel powered because drm_panel_unprepare() does not clear
panel->prepared when the callback returns an error.

The _multi helpers log command failures, so the per-call dev_err()
messages are removed.

Signed-off-by: Linlin Yang <yanglinlin@kylinos.cn>
---
 drivers/gpu/drm/panel/panel-innolux-p079zca.c | 36 ++++++++-----------
 1 file changed, 15 insertions(+), 21 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-innolux-p079zca.c b/drivers/gpu/drm/panel/panel-innolux-p079zca.c
index a061d548ff0d..355910f1feb7 100644
--- a/drivers/gpu/drm/panel/panel-innolux-p079zca.c
+++ b/drivers/gpu/drm/panel/panel-innolux-p079zca.c
@@ -54,17 +54,15 @@ static inline struct innolux_panel *to_innolux_panel(struct drm_panel *panel)
 static int innolux_panel_unprepare(struct drm_panel *panel)
 {
 	struct innolux_panel *innolux = to_innolux_panel(panel);
+	struct mipi_dsi_multi_context dsi_ctx = { .dsi = innolux->link };
 	int err;
 
-	err = mipi_dsi_dcs_set_display_off(innolux->link);
-	if (err < 0)
-		dev_err(panel->dev, "failed to set display off: %d\n", err);
+	mipi_dsi_dcs_set_display_off_multi(&dsi_ctx);
 
-	err = mipi_dsi_dcs_enter_sleep_mode(innolux->link);
-	if (err < 0) {
-		dev_err(panel->dev, "failed to enter sleep mode: %d\n", err);
-		return err;
-	}
+	/* ENTER_SLEEP_MODE is still attempted if SET_DISPLAY_OFF fails. */
+	dsi_ctx.accum_err = 0;
+
+	mipi_dsi_dcs_enter_sleep_mode_multi(&dsi_ctx);
 
 	if (innolux->desc->sleep_mode_delay)
 		msleep(innolux->desc->sleep_mode_delay);
@@ -85,6 +83,7 @@ static int innolux_panel_unprepare(struct drm_panel *panel)
 static int innolux_panel_prepare(struct drm_panel *panel)
 {
 	struct innolux_panel *innolux = to_innolux_panel(panel);
+	struct mipi_dsi_multi_context dsi_ctx = { .dsi = innolux->link };
 	int err;
 
 	gpiod_set_value_cansleep(innolux->enable_gpio, 0);
@@ -108,23 +107,18 @@ static int innolux_panel_prepare(struct drm_panel *panel)
 			goto poweroff;
 	}
 
-	err = mipi_dsi_dcs_exit_sleep_mode(innolux->link);
-	if (err < 0) {
-		dev_err(panel->dev, "failed to exit sleep mode: %d\n", err);
-		goto poweroff;
-	}
+	mipi_dsi_dcs_exit_sleep_mode_multi(&dsi_ctx);
 
 	/* T6: 120ms - 1000ms*/
-	msleep(120);
+	mipi_dsi_msleep(&dsi_ctx, 120);
 
-	err = mipi_dsi_dcs_set_display_on(innolux->link);
-	if (err < 0) {
-		dev_err(panel->dev, "failed to set display on: %d\n", err);
-		goto poweroff;
-	}
+	mipi_dsi_dcs_set_display_on_multi(&dsi_ctx);
 
 	/* T7: 5ms */
-	usleep_range(5000, 6000);
+	mipi_dsi_usleep_range(&dsi_ctx, 5000, 6000);
+
+	if (dsi_ctx.accum_err)
+		goto poweroff;
 
 	return 0;
 
@@ -132,7 +126,7 @@ static int innolux_panel_prepare(struct drm_panel *panel)
 	gpiod_set_value_cansleep(innolux->enable_gpio, 0);
 	regulator_bulk_disable(innolux->desc->num_supplies, innolux->supplies);
 
-	return err;
+	return err < 0 ? err : dsi_ctx.accum_err;
 }
 
 static const char * const innolux_p079zca_supply_names[] = {
-- 
2.25.1

