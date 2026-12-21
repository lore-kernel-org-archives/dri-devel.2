Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF546606A333
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 14:05:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QTtrvyQJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 42BBC10F680;
	Mon, 21 Dec 2026 14:05:05 +0000 (UTC)
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com
 [209.85.128.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8227210F683
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 14:04:56 +0000 (UTC)
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4bdb24bdafbso12162625e9.0
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 06:04:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797861895; x=1798466695; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7pTU5jkIlxNwGAy3y7f2sTwxktZTakjcu2NjOi8v/30=;
 b=QTtrvyQJORMIjyB6HtZYmGYGn9+VCIYbgyR6ytERyEQv6bfdbpaFUGF8yTu3Dzy5iA
 jDOnLpzlxDC5TEACzHsnSCrGHmOkOSdodv/YaZs0zF3YmPC++hoaEj0QpfapdWGlNIEB
 exBGLqdMEy6BdqdpWlrQoO37m7MMp2OSjm/cpt/AIqY6B3F3Y+0Gg54hWf6NzYP8MKpv
 W+4i1zc3FAFo8w4Pm1U3vz09d/njQ2BlERR7hZvNAglS3jnDLAzKehmlq2melNkGJToH
 i274LhweLOp5MXi7ii+NeL6Mmdxz71HJD9jXS71v8y9innYPZpmICOz5sl06Y9b0qI06
 HE8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797861895; x=1798466695;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=7pTU5jkIlxNwGAy3y7f2sTwxktZTakjcu2NjOi8v/30=;
 b=D7jlvVeQM28Iovc+PLsmKFl72guOkCDFdhci83/pe8ObRC7UEXlgRusbX2LehAqTXL
 /TRZV086AH9Z1UQOm4opq7Nyrlc/v4ApXudiP3bVf3hdyMVd8SRZA9N3QjCQi9TWOmK7
 jLSai8ToPC4zuMMhhFq7gNwTftTV4XNptds3+ma4ZFsPBGNIe6/HrjZqYn4xwZXVcmA/
 1CbFVfAjNuR9H9NczcvhiUEHT8tssJTBVTo6kyJEE3VgzzZiyIdLr5NlCT7sYHTlzN9d
 63H4gN3rNYWD+XUhoU0BmOXd8ZnZzyMmeKbnBZPMEARD/Lgb+sL9uxcQC2I4qACoZTFO
 jywA==
X-Forwarded-Encrypted: i=1;
 AL+hErGxyk8fc1ArUWk/lEtrqAVDeIYc/dfceUob12J6eca0TwN0s3F917zVNmpb+MY7a9zCGT0QOnmsFEA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHYzvsM9MWrlfasiRQzuXiWxY74Z0ZvvHKBrNX202bk41Vxj5F3
 EAIk6/RYay8VDlojKmVJzHKbpuF7EjwrKkPzffdX+Ntg2nYS9FbqE2oz
X-Gm-Gg: AZFdTZdnIWzAQGwI40yp2DKd9xgE1GyjQZkP8uuz4q1yZjOWQY8UdjIGk67OPRIVV0H
 jPmJb0yQI5kRZN1tv2sz/XaCIb4yoBDAp7SaSmU4AiP+VRNS6teY2XRT0QJjI1uyLAZ1dsxhDqT
 ngKsWoglZl05KKZIwDi4NtFDDYxshp4ygS1BUkD89yFuCPFV12JLw8uiw9aG+sFz5ZDnEowsnEr
 EQszotu9T/KcutJb0OGkFqPTM/Gve/uOLDKQtmwQ5CMJhLZIKQHbzTF389pERtS0RegXgXcMjh4
 yrchmRCFQ03qJx0v9uMFalpA2XafrhfEqArJb+WwcDm7CM4CNbl/QBlyCwgggo17xYo9kg86B8K
 x7YOHm3SMffThjGHiraiy3oWpI8cHvl6YsEVish8QT79U0dMjYD0u+9b0o35N/MtIG3+F2sjqAV
 60noc/layJaJ6Fkr16fInEG7AkO/3BAU2AVYde2Hb1Pe6VT8BOSsQOyXZPW3r1+nPMeB3j84j2H
 4/2TqieDS4n0FlUBHIws2PUOjHBeQeb5FIMRvhNHWf2smh+zTdOvIBPDBSiDwt+wgDp+xC664oW
 UUTg06ZiUDjTkEOzOdVT06UUqFi8/bI/m35fBWcgBDy8/P+tfgJuHsVISxA27NrgBi1KncGjPzm
 Ds4nSSrbE1w==
X-Received: by 2002:a05:600c:3b20:b0:4bd:c1d2:ef1c with SMTP id
 5b1f17b1804b1-4bdc1d2f0d9mr63875355e9.32.1797861894602; 
 Mon, 21 Dec 2026 06:04:54 -0800 (PST)
Received: from michalis-linux (adsl-75.176.58.251.tellas.gr. [176.58.251.75])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4f74adsm217501895e9.14.2026.12.21.06.04.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 06:04:53 -0800 (PST)
From: Michail Tatas <michail.tatas@gmail.com>
To: Icenowy Zheng <icenowy@aosc.io>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>
Cc: Michail Tatas <michail.tatas@gmail.com>,
 Douglas Anderson <dianders@chromium.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH 2/3] drm/panel: feixin-k101-im2ba02: Use _multi variants
Date: Mon, 21 Dec 2026 16:04:37 +0200
Message-ID: <20261221140439.916486-3-michail.tatas@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221140439.916486-1-michail.tatas@gmail.com>
References: <20261221140439.916486-1-michail.tatas@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert the mipi_dsi_* calls to their mipi_dsi_*_multi variants, as
listed in the DRM todo. In unprepare, still try to enter sleep mode if
setting the display off fails, as before.

Signed-off-by: Michail Tatas <michail.tatas@gmail.com>
---
 .../gpu/drm/panel/panel-feixin-k101-im2ba02.c | 43 +++++++++----------
 1 file changed, 21 insertions(+), 22 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-feixin-k101-im2ba02.c b/drivers/gpu/drm/panel/panel-feixin-k101-im2ba02.c
index ff92cecf65ed..982e1e391e67 100644
--- a/drivers/gpu/drm/panel/panel-feixin-k101-im2ba02.c
+++ b/drivers/gpu/drm/panel/panel-feixin-k101-im2ba02.c
@@ -304,7 +304,7 @@ static const struct k101_im2ba02_init_cmd timed_cmds[] = {
 static int k101_im2ba02_prepare(struct drm_panel *panel)
 {
 	struct k101_im2ba02 *ctx = panel_to_k101_im2ba02(panel);
-	struct mipi_dsi_device *dsi = ctx->dsi;
+	struct mipi_dsi_multi_context dsi_ctx = { .dsi = ctx->dsi };
 	unsigned int i;
 	int ret;
 
@@ -326,11 +326,12 @@ static int k101_im2ba02_prepare(struct drm_panel *panel)
 	for (i = 0; i < ARRAY_SIZE(k101_im2ba02_init_cmds); i++) {
 		const struct k101_im2ba02_init_cmd *cmd = &k101_im2ba02_init_cmds[i];
 
-		ret = mipi_dsi_dcs_write_buffer(dsi, cmd->data, K101_IM2BA02_INIT_CMD_LEN);
-		if (ret < 0)
-			goto powerdown;
+		mipi_dsi_dcs_write_buffer_multi(&dsi_ctx, cmd->data, K101_IM2BA02_INIT_CMD_LEN);
 	}
 
+	if (dsi_ctx.accum_err)
+		goto powerdown;
+
 	return 0;
 
 powerdown:
@@ -338,45 +339,43 @@ static int k101_im2ba02_prepare(struct drm_panel *panel)
 	msleep(50);
 	regulator_bulk_disable(ARRAY_SIZE(ctx->supplies), ctx->supplies);
 
-	return ret;
+	return dsi_ctx.accum_err;
 }
 
 static int k101_im2ba02_enable(struct drm_panel *panel)
 {
 	struct k101_im2ba02 *ctx = panel_to_k101_im2ba02(panel);
 	const struct k101_im2ba02_init_cmd *cmd = &timed_cmds[1];
-	int ret;
-
-	msleep(150);
+	struct mipi_dsi_multi_context dsi_ctx = { .dsi = ctx->dsi };
 
-	ret = mipi_dsi_dcs_set_display_on(ctx->dsi);
-	if (ret < 0)
-		return ret;
+	mipi_dsi_msleep(&dsi_ctx, 150);
+	mipi_dsi_dcs_set_display_on_multi(&dsi_ctx);
+	mipi_dsi_msleep(&dsi_ctx, 50);
+	mipi_dsi_dcs_write_buffer_multi(&dsi_ctx, cmd->data, K101_IM2BA02_INIT_CMD_LEN);
 
-	msleep(50);
-
-	return mipi_dsi_dcs_write_buffer(ctx->dsi, cmd->data, K101_IM2BA02_INIT_CMD_LEN);
+	return dsi_ctx.accum_err;
 }
 
 static int k101_im2ba02_disable(struct drm_panel *panel)
 {
 	struct k101_im2ba02 *ctx = panel_to_k101_im2ba02(panel);
+	struct mipi_dsi_multi_context dsi_ctx = { .dsi = ctx->dsi };
+
+	mipi_dsi_dcs_set_display_off_multi(&dsi_ctx);
 
-	return mipi_dsi_dcs_set_display_off(ctx->dsi);
+	return dsi_ctx.accum_err;
 }
 
 static int k101_im2ba02_unprepare(struct drm_panel *panel)
 {
 	struct k101_im2ba02 *ctx = panel_to_k101_im2ba02(panel);
-	int ret;
+	struct mipi_dsi_multi_context dsi_ctx = { .dsi = ctx->dsi };
 
-	ret = mipi_dsi_dcs_set_display_off(ctx->dsi);
-	if (ret < 0)
-		dev_err(panel->dev, "failed to set display off: %d\n", ret);
+	mipi_dsi_dcs_set_display_off_multi(&dsi_ctx);
 
-	ret = mipi_dsi_dcs_enter_sleep_mode(ctx->dsi);
-	if (ret < 0)
-		dev_err(panel->dev, "failed to enter sleep mode: %d\n", ret);
+	/* Attempt to enter sleep mode even if display off failed. */
+	dsi_ctx.accum_err = 0;
+	mipi_dsi_dcs_enter_sleep_mode_multi(&dsi_ctx);
 
 	msleep(200);
 
-- 
2.43.0

