Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68B39606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:16:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UHHSf7ZV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BE8D210F1A2;
	Mon, 30 Nov 2026 15:16:38 +0000 (UTC)
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com
 [209.85.221.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 31CB410EBDE
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 13:00:42 +0000 (UTC)
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-4a68190a2a7so8182664f8f.1
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 05:00:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795957240; x=1796562040; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/I3gbhDNSEvY5ogEezEX/8IQFGND5YNp/2ByanVuv34=;
 b=UHHSf7ZVP7ZZTURfFcQO6jwXu+Z09qB/QFT5WCiItYOuUlDOTTSXBgjtjyNmF+L303
 zRjO1pZ9FpHhLI5grnuNZPpufzsM1xL39IaBYYJXDmHPDjZJVDuYzNQfhEdDVNG6BWFH
 5/h0DUgr7WmxJ4fRciXk1BnU37/cdRcMf2fEzZynzNXgHaeEMNaBYSbtthK7BfjKBkRt
 3+LAAP86Z0o8FANHkLFpWN3RB/Q3sqm+JEMJrcwwxmJwOSFcIr7BxjweA37N1cyGGEG8
 tnaQWnykjG6LLhkDDwUjRxMzWPpjzhg3nN/MnXeFMcMhGnXFajuWE3GYBCK6wGySyuB8
 v68g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795957240; x=1796562040;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=/I3gbhDNSEvY5ogEezEX/8IQFGND5YNp/2ByanVuv34=;
 b=aEes15C7uTvRK+dEnh4POd56474tULyLyCI2q0AKcNjnb1xQ2rmADtmzVG/7A2U3qC
 6IwbGeGgntwmvZCn5SDgeMYLRCkLtHq6gYxYhGi6QmAENhiZvIR8sY0P+BGdO/A35yJb
 csaageuXd9sF5nCWPjaNEMe1ha/l1RoBr29mYBQRhwzHQgpOTE3h8IMG1+Al3oZ5xgJM
 jzHy1zILznrfBUfOOz4bkXM7LZR4Ra6zweRqQk0Pihaini3JQzA1ixfpcjrB67OArU5h
 dbaxNE9eVftsV/DKqWZaOLd3d6/d54xkqd2yvzowNYHUON/eU2oPTTxapPkD2PK/oY9E
 ggsA==
X-Forwarded-Encrypted: i=1;
 AL+hErFj1CE0kgmvKxrLFwp64NWmo+7Xef6s4dK+lidVKnA1YX8TlroFFalcl/uBKMqpjN0TGCapiFtbR3A=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+uafyzmPx4f4B49rauneXuZ9TixQZ3KD1n3+2HfQ/SSltKFyBm
 z27VlC6cA9WVSYEjT5a3ulmfnVJnKJ9rLBDX9VwFYU08wqZ6RvuhinG4yyzvS3R07bCChw==
X-Gm-Gg: AZFdTZdJ16KFm766KI3ZB7dRonwnzXGfD/Z63KKx1bxAGOZhCKl41S1bWXB/C3VyG1v
 JRe+kfgwghxYQQoAHUrSSJMZ4/DzWuKED4O8LG3bJ7h5dBLwiTif12DgWJ5noe3tx3wtAUdY+0H
 ZNiDsqtYD8weUlkwvLlyxz2E5J/et8JcLRGtiz7VnNlaaVhgvf2yQUao9VkA9OdspEVE8+Fje0j
 l1wV/B3QiuuiT6dttVCB+4kFFWzVFwx4RvnWaHDDD5obJ+ZO6jppLn+5JLMQ5cxhygoP4e9kbuD
 kmpqbSWrRyC8+G5uvnR6CeGBg0PS2YiEXqEx8S1k3x26SuSORfO2UBUde7MVhoq83fO6HLozhuc
 mwiYAcy0MVssYr/NdUKF22VnVxr/EiXIRAL5/a1zJDrZP1DbDklFEGv5sUlhFjGHyqUUBPivH8p
 sKID6dzbYzPxXqp7z8vTkhrnSJpytDOXvNJbbE8+ZPgLlrUb9fZPducNVmiM1xDkzbVemIC0FmD
 8BQEezNEeAQ4ffP+pAgsTW8irNaRDagOrvBO757v2CFqfXVDY8PSKCi3NRuAfMQlK4Ny5ZbExkO
 SpkeWYOCFRz6p8DjnYDUmPCjBzZQfh803QPSYCBWUacpRUycdahB8DbHetqLtV7Y8D6wythV4kw
 =
X-Received: by 2002:a05:6000:4211:b0:4a6:4862:28fc with SMTP id
 ffacd0b85a97d-4abaa9764b7mr58332667f8f.7.1795957240426; 
 Sun, 29 Nov 2026 05:00:40 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de.
 [188.245.103.18]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab658e2e6dsm56442101f8f.6.2026.11.29.05.00.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 05:00:40 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Stephan Gerhold <stephan@gerhold.net>,
 Michael Srba <Michael.Srba@seznam.cz>, dri-devel@lists.freedesktop.org,
 linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Vladimir Bely <vlwwwwww@gmail.com>
Subject: [PATCH 4/5] drm/panel: s6e88a0-ams452ef01: move display off to
 disable callback
Date: Sun, 29 Nov 2026 16:00:25 +0300
Message-ID: <20261129130026.581466-5-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129130026.581466-1-vlwwwwww@gmail.com>
References: <20261129130026.581466-1-vlwwwwww@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 30 Nov 2026 15:13:06 +0000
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
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	FROM_LOCAL_NOVOWEL,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Currently the driver has no .disable callback and only sends
MIPI_DCS_SET_DISPLAY_OFF in unprepare(), after the DSI host has already
stopped the video stream. Because this is a video-mode AMOLED panel
without internal frame memory, leaving display-on active after video
stops produces ~160 ms of visible noise/stripes on every screen blank.

Add a .disable callback that sends display-off and waits 35 ms while
the video stream is still active, keeping sleep-in in unprepare().
Tested on Samsung Galaxy A3 (SM-A300F).

Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
 .../drm/panel/panel-samsung-s6e88a0-ams452ef01.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c b/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c
index a4063a5af..43502a3ea 100644
--- a/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c
+++ b/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c
@@ -82,8 +82,6 @@ static void s6e88a0_ams452ef01_off(struct s6e88a0_ams452ef01 *ctx)
 
 	dsi->mode_flags &= ~MIPI_DSI_MODE_LPM;
 
-	mipi_dsi_dcs_set_display_off_multi(&dsi_ctx);
-	mipi_dsi_msleep(&dsi_ctx, 35);
 	mipi_dsi_dcs_enter_sleep_mode_multi(&dsi_ctx);
 	mipi_dsi_msleep(&dsi_ctx, 120);
 }
@@ -110,6 +108,19 @@ static int s6e88a0_ams452ef01_prepare(struct drm_panel *panel)
 	return 0;
 }
 
+/* Blank the panel while the video stream still runs, it shows noise without */
+static int s6e88a0_ams452ef01_disable(struct drm_panel *panel)
+{
+	struct s6e88a0_ams452ef01 *ctx = to_s6e88a0_ams452ef01(panel);
+	struct mipi_dsi_multi_context dsi_ctx = { .dsi = ctx->dsi };
+
+	ctx->dsi->mode_flags &= ~MIPI_DSI_MODE_LPM;
+	mipi_dsi_dcs_set_display_off_multi(&dsi_ctx);
+	mipi_dsi_msleep(&dsi_ctx, 35);
+
+	return dsi_ctx.accum_err;
+}
+
 static int s6e88a0_ams452ef01_unprepare(struct drm_panel *panel)
 {
 	struct s6e88a0_ams452ef01 *ctx = to_s6e88a0_ams452ef01(panel);
@@ -156,6 +167,7 @@ static int s6e88a0_ams452ef01_get_modes(struct drm_panel *panel,
 }
 
 static const struct drm_panel_funcs s6e88a0_ams452ef01_panel_funcs = {
+	.disable = s6e88a0_ams452ef01_disable,
 	.unprepare = s6e88a0_ams452ef01_unprepare,
 	.prepare = s6e88a0_ams452ef01_prepare,
 	.get_modes = s6e88a0_ams452ef01_get_modes,
-- 
2.43.0

