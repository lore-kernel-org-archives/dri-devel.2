Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 060F8606A325
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:18:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pb8JsixY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0F65110F1C6;
	Mon, 30 Nov 2026 15:18:42 +0000 (UTC)
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com
 [209.85.221.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 794BA10E6E2
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 00:25:22 +0000 (UTC)
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-4a358881793so4857154f8f.0
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 16:25:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795911921; x=1796516721; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/I3gbhDNSEvY5ogEezEX/8IQFGND5YNp/2ByanVuv34=;
 b=Pb8JsixYte9SBVS2Uc8lcPJMGy4ZN+jb56wChgdt/0bWVt67wX+2zS1o8D8z6g6PxD
 e/almQZ70NG6z0Y7DrSgI3xhtj8NBiKjE19Ef0hhlH0QJe02Zv7I8ku4X/qWUdmTeJme
 Je6+sXeBk3j3IFDH1h3Wkg4pE3gyxCtSnj0Kn1cbGY70VZgYHhrI5Jddo0GOdT1HjCnw
 rEjPN0RfR1GoYkKqzkCUtdRvl/0atCMYtvjiPBQMme8u7PKiWPcWuk3iqsf2eHGymFjY
 BC2gfiGpEfVD88TdC2eE8QO6Ec95srJ7ON8yk6T4OC26QR4nbcYMhbDXbwiZj8CxnjyA
 VoEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795911921; x=1796516721;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=/I3gbhDNSEvY5ogEezEX/8IQFGND5YNp/2ByanVuv34=;
 b=vap/CFNVWeorS9C3j7g6IeRnRtlkNtPy9Vou+EP79x0m5OmeaiwpRsaOQqqLdtWhWl
 HiKkdV0AxNmvSnOms48yoFn1o7sB5jAr7BerNrdyhcMnubcJWah5SnrJthZhqTd9LRX/
 vVlQEmpoPFuk3NXeXEIzTeRnYrP8XnogFB5JtGz4EbpB1GhYxYq6sJhzXRFI5yqQHY91
 esHcOJDCpAxrLrvdy5EVsFER6IeNRpDzwSNil7JjXGDjZXCJV1ezy6t9jwwtCcB8gror
 Vtv+f69vb3Ok66MPbWmYiEjsTsY28fwO6hbzGtGq4fCBFp8NfPazH3SbNT50QF/zIL0t
 2mSg==
X-Forwarded-Encrypted: i=1;
 AL+hErFPnCedU9Q+qGcr1WNxbzwCKFC70c/wyg/V2nS+kJLGG5x/XXPUKPj5s8vqD1U7CoK1w6fREx1ahio=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z85FL56f4ggIsmkhPu2BNGkP/3d7Ai2EoX7tMEjeoJgeHPhzAqP
 DdoVjlg2K7ukpiJCsJwnI45ZFRAHXGJvJb2t38pvAy+3yRbVqORys9KI
X-Gm-Gg: AZFdTZdBUXuEZ4hsqPAy/FBxBaZwTYIcB3rVxpbYxJ0V5hq9fDaRnZHd6cbxoBZ1ZY9
 uZXr+mP+7X6mqQRpfiXyKvrL0GWyBSZi+yTWNU+JNpcZP7TeSec9BvyJrIO7XsJVmStI9Jf94FD
 12VA/yAiV8JQKQwP+y40QuzMhEErNBsGIPwwOK9h7kt79s85pTYLiCVssM3GzMx31qYfOevkY+/
 KboTObZ0sbOJXx0HtrydPpchguOxMINfp+U2PImadFQv6tSCc9ew0LJ4iJhdSrOHx7ClzPwAJiL
 xFA8JK1Pl813phI6Sy6mA2RPLjKPnjKIO7BqTUG6abHNmtRiE2V2t3fAximklL6zUWLbekmYeob
 12KxC658O+scs0tno88kNB5GPVDFdzBZ5WqrtUaO+ymoNf1+BdniLzBbtNqC+dukswKbaQIXmTC
 8Ws83kKPyF2Zu1T3hbnV3p+WgphMlaPWNa0H67h3ziTSxn9y9ow5k6SvW5dLFv5gyTqkvh+9s6K
 PWEOPmDw0CJ/a5YzMumsZHN2o2F5TqXtbKDAHyLApWBof3Ad0H2iIVbN1xjpA7LTUhXnOmVcf0t
 vWvGbuE9t6JqHi3U0ZCf97MgZ981Qj22DeNNlni7CnA8YniPIwlYytiCOJREgLyOfTL9epBMLx0
 =
X-Received: by 2002:a05:6000:2386:b0:4b7:6dcb:e90c with SMTP id
 ffacd0b85a97d-4b76dcbead5mr32041560f8f.17.1795911920752; 
 Sat, 28 Nov 2026 16:25:20 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de.
 [188.245.103.18]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4b70c05b9desm31325618f8f.54.2026.11.28.16.25.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 16:25:19 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Michael Srba <Michael.Srba@seznam.cz>, dri-devel@lists.freedesktop.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
 Vladimir Bely <vlwwwwww@gmail.com>
Subject: [PATCH 2/3] drm/panel: s6e88a0-ams452ef01: move display off to
 disable callback
Date: Sun, 29 Nov 2026 03:25:11 +0300
Message-ID: <20261129002512.993570-3-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129002512.993570-1-vlwwwwww@gmail.com>
References: <20261129002512.993570-1-vlwwwwww@gmail.com>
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

