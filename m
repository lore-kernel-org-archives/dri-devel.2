Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28F46606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 20:52:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iwrH7Tiu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AD4DB10E7E3;
	Wed, 23 Dec 2026 20:52:51 +0000 (UTC)
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com
 [209.85.221.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5318410E7FF
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 20:52:42 +0000 (UTC)
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-4ee2f54783bso1821676f8f.3
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 12:52:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798059161; x=1798663961; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6g88U/kr7+1VC48NilpSRBe739jnzVEjP/H/Bb6NRZs=;
 b=iwrH7Tiu9BaA9AUrXOoIAJw68HamQJtpYVQN0BoKN/MZ4CDA7n0ey+9ZbUx8jA94zR
 shJA6GeGuNkgGn8cyXX7kermvKj7vQPHNc5Vg0ILr4d+ynW3d00Zp15T8xIJCvXjgHa2
 RJUNxxHUTo/zo+gHl5dlJW8BtqrGmoMp040dflBb6R7m8ylOg2RJSunTXKKLSCPMTGql
 WlJit/ViX9KKPypAEFp/5m5BvCZBsL9Z6KBJeyksFVVZkkd+SaM/2a+JPYhZa6svYXJP
 7EC245QGJAl7VBDD/GmKdyn62F5wIO+G8OsG6R/pSyVwLzZJprD0mY8G4No+YgFIzOXK
 F3Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798059161; x=1798663961;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=6g88U/kr7+1VC48NilpSRBe739jnzVEjP/H/Bb6NRZs=;
 b=byvps1qKow/V6Ks+GpjsITOK+PzLN8/3XL6B7mXj4CGvnBr35dI+5DLPRpy1GHpGLC
 0IiFDrW63pnwaB6QoGFIa9sQbEI5azUsKGBJ5MZx0mh6BrvXGTE4/G8mtzFtIH6+evER
 3EzrnbNHoqKgSHrtQ3hdXS8jel681VTRkMIFAdfHw94Wk/Mv1RtZxN5EQ9azTDIP2SWX
 IWh6y6Ue4qW0lAQRzkhNgH5MUk239xyjqP+yyu8D7GyXOYVxLRscS2z0V4aemWpKApPk
 YAyGh1gz/H1bXA4HCB16n7lPJEZZ2Yq9+wadUXpo1VIwRgVfZjvkzX6YEgM532iPukzW
 wQyw==
X-Forwarded-Encrypted: i=1;
 AL+hErGgygkCBdeOwcfrPcpgDnXyaYfPufHJHNvQ0WggN1dXSOaoC07xugKbe8CCJobPHQPMm4LW4FxURxc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEdb5Ss2S8xtBR+PnZ99QZayAqlgAxLQW1RgK06Oecb9Kh3/siW
 NHHN+TrLFb5n5IhDcmuj4lURWpJOo79Setg9U3+MA8lv0Nd9jnYRcUzM
X-Gm-Gg: AZFdTZf1+z9fb17RlaDg2nHHWaAXXqC6UeMewpy2enqthvcjpCR5V/03lzGYwFw/zQj
 dPFcH1ymwpwMQdpMk2/cD3B+eWAYtb3tDImZr6QQL2BLcPo2B/57+RGSQSkOwCRBxSrwTqeU9b7
 nNHHG1G+O0QYCf/VPhbEZ9TlGrfA7jwAGMkoyxJgvSigkBsZU1sYCyA+xbht57zf/UtqrgfPFK1
 Fbu/ds53+JxnDoInAisAVWhKkVny0L6RViBPaVicgmZj/CEZAhDYTXUILoW7f6VCZ6fGVY5gy7w
 QEbmw96v1TJblgYINt+r7uACZLqAkks54yyWptDmBIK9tzPeRCjS+rvD8BspJFyloTIdvoEUvUO
 6l2PnpUIAUDVM35tj69SBVrgI2imlqHOR5xKu8US4UsuzFdMxL+fzOtwSUG2hD14nBcVp6kKou0
 dljkPa3bChR18Mfc532oHu17QqluExFOhgn+Y6V6W7iUxCyUBw4CFvCREzd9Z8WjJ02WHxaFUwn
 SQBHj0YMSQuKP4aRZBF11GshKX7sj1mYJDGMq+s9zETz4pqnWvVsLDEfglyI4arzRq4f1vekf9d
 ff/ncAdV0+7w9YyEiCx3o0s/lMrJJ3354IvcSgmc/BSHh7Alesp+xGpZc6rf4I78q15twc5+
X-Received: by 2002:a05:6000:24c4:b0:4f1:4ee7:4309 with SMTP id
 ffacd0b85a97d-4f14ee74342mr687293f8f.3.1798059160696; 
 Wed, 23 Dec 2026 12:52:40 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef44748f1dsm30726620f8f.21.2026.12.23.12.52.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 12:52:40 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Thomas Zimmermann <tzimmermann@suse.de>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kamlesh Gurudasani <kamlesh.gurudasani@gmail.com>,
 David Lechner <david@lechnology.com>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v2 3/3] drm/mipi-dbi: Send the damaged areas separately
Date: Wed, 23 Dec 2026 21:52:33 +0100
Message-ID: <20261223205233.1381910-4-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223205233.1381910-1-angelo.compagnucci@gmail.com>
References: <20261223201438.1149639-1-angelo.compagnucci@gmail.com>
 <20261223205233.1381910-1-angelo.compagnucci@gmail.com>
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

The plane update merges all the damage clips into one rectangle, and
sends all of it. When something changes at two corners of the screen,
the whole screen goes over SPI.

Send each damage clip separately when this is cheaper. The X server
(modesetting driver), Weston and wlroots already pass separate clips, so
they can benefit without changes.

Setting the window of a clip takes about 0.2 ms on the board below, as
long as sending 256 pixels. Add this to the size of each clip, and send
one rectangle as before if the clips cost more. So many tiny clips, or
clips that overlap, don't get slower, and the number of clips can't make
an update longer than before.

Time for one update on a 480x320 ILI9486 display, RGB565, with the SPI
clock at 20 MHz, best of 20:

                                   before      after
  2 small areas, far corners       144 ms     2.4 ms
  32 areas on the whole screen     114 ms      36 ms
  7 areas of a user interface       64 ms      43 ms
  1 small area                     2.1 ms     2.1 ms
  whole screen                     144 ms     144 ms

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 drivers/gpu/drm/drm_mipi_dbi.c | 38 +++++++++++++++++++++++++++++++++-
 1 file changed, 37 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/drm_mipi_dbi.c b/drivers/gpu/drm/drm_mipi_dbi.c
index 55c22daf381ac..d216691ced583 100644
--- a/drivers/gpu/drm/drm_mipi_dbi.c
+++ b/drivers/gpu/drm/drm_mipi_dbi.c
@@ -29,6 +29,7 @@
 #include <video/mipi_display.h>
 
 #define MIPI_DBI_MAX_SPI_READ_SPEED 2000000 /* 2MHz */
+#define MIPI_DBI_CLIP_COST 256 /* pixels */
 
 #define DCS_POWER_MODE_DISPLAY			BIT(2)
 #define DCS_POWER_MODE_DISPLAY_NORMAL_MODE	BIT(3)
@@ -339,6 +340,30 @@ int drm_mipi_dbi_plane_helper_atomic_check(struct drm_plane *plane,
 }
 EXPORT_SYMBOL(drm_mipi_dbi_plane_helper_atomic_check);
 
+/*
+ * Setting the window of a clip takes as long as sending some hundreds of
+ * pixels. Send the clips separately only if this is cheaper than sending
+ * one rectangle around all of them.
+ */
+static bool mipi_dbi_send_clips(const struct drm_plane_state *old_plane_state,
+				const struct drm_plane_state *plane_state,
+				const struct drm_rect *merged)
+{
+	int max_cost = drm_rect_width(merged) * drm_rect_height(merged);
+	struct drm_atomic_helper_damage_iter iter;
+	struct drm_rect clip;
+	int cost = 0;
+
+	drm_atomic_helper_damage_iter_init(&iter, old_plane_state, plane_state);
+	drm_atomic_for_each_plane_damage(&iter, &clip) {
+		cost += MIPI_DBI_CLIP_COST + drm_rect_width(&clip) * drm_rect_height(&clip);
+		if (cost >= max_cost)
+			return false;
+	}
+
+	return true;
+}
+
 /**
  * drm_mipi_dbi_plane_helper_atomic_update - Display update helper
  * @plane: Plane
@@ -354,6 +379,7 @@ void drm_mipi_dbi_plane_helper_atomic_update(struct drm_plane *plane,
 	struct drm_shadow_plane_state *shadow_plane_state = to_drm_shadow_plane_state(plane_state);
 	struct drm_framebuffer *fb = plane_state->fb;
 	struct drm_plane_state *old_plane_state = drm_atomic_get_old_plane_state(state, plane);
+	struct drm_atomic_helper_damage_iter iter;
 	struct drm_rect rect;
 	int idx;
 
@@ -366,10 +392,20 @@ void drm_mipi_dbi_plane_helper_atomic_update(struct drm_plane *plane,
 	if (drm_gem_fb_begin_cpu_access(fb, DMA_FROM_DEVICE))
 		goto out_drm_dev_exit;
 
-	if (drm_atomic_helper_damage_merged(old_plane_state, plane_state, &rect))
+	if (!drm_atomic_helper_damage_merged(old_plane_state, plane_state, &rect))
+		goto out_drm_gem_fb_end_cpu_access;
+
+	if (mipi_dbi_send_clips(old_plane_state, plane_state, &rect)) {
+		drm_atomic_helper_damage_iter_init(&iter, old_plane_state, plane_state);
+		drm_atomic_for_each_plane_damage(&iter, &rect)
+			mipi_dbi_fb_dirty(&shadow_plane_state->data[0], fb, &rect,
+					  &shadow_plane_state->fmtcnv_state);
+	} else {
 		mipi_dbi_fb_dirty(&shadow_plane_state->data[0], fb, &rect,
 				  &shadow_plane_state->fmtcnv_state);
+	}
 
+out_drm_gem_fb_end_cpu_access:
 	drm_gem_fb_end_cpu_access(fb, DMA_FROM_DEVICE);
 
 out_drm_dev_exit:
-- 
2.53.0

