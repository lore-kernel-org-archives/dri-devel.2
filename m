Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 642F0606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 22:25:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sUdQXIaq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D157210F270;
	Mon, 28 Dec 2026 22:25:33 +0000 (UTC)
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com
 [209.85.221.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9B49B10F25A
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 22:25:06 +0000 (UTC)
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-4f10ba7c9beso4205265f8f.0
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 14:25:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798496705; x=1799101505; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cXZpzv7m6qRBoX5au3o/GF9ug/LdKRz9ggUcKv4UarA=;
 b=sUdQXIaqPUo22K8/seFmC3ozmdLwhNrkEVwYmQVBry7PKTq6R8eGDVJYVe5pEL6in7
 MwGenqVhArP5FlD5v4JZhWPT14zeDy5prVUam6W+6Pehipcp5+O6nF+1F2K79JXySQHV
 /zwDQiozCL6SVRMQ7+/0CdCOpIgFnAxQGKCCG0Q2JCF0rEr+jCaCBNf/mhDrcr1Q/ono
 c9N2bvtDuuIObTUbgXwRZ8KueNYNGJR5PGTYPunCeQgK2r0FEWZIfe0NCgOTGB91yPVn
 nq/l88GL+A3ei+4RixMyB3ocvTjtHUjRhaPPAjreAMwWwrzcECsgS0Xz9xL2Ytx6c27u
 /57g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798496705; x=1799101505;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=cXZpzv7m6qRBoX5au3o/GF9ug/LdKRz9ggUcKv4UarA=;
 b=Ro4tJXmSMrXmy9mKDqX2GuFlmh+YV9L9oczVYyoZ2KI0+Eeeokl9Rl0joESdlzK5YA
 tC1mqzTj3VAW+ScOUFwYriDQnKLrQKQuRH7d/bX7tYbAcLti+KS1sOHs9NFN7lXJW3Nb
 x7j11CPgYKOuGC+vYG5qLPXq+/KLObVb0z/mad9DDujPVJ0gFkNATjk5f+hcikT9YBd+
 XV2IBVWuGsHd0Co0h38ClqVBXWUqyfMfNKnKmnI9/8rIn2ijz6gUD7a/+EjdKICtR5ne
 CNlB4zXTo/Q2hKDw3yeHSucKEu3C9h3rC79n9F2/9dRjGu/xuyrh84kUjttd+frzPxQ7
 jf6Q==
X-Forwarded-Encrypted: i=1;
 AL+hErGoHaXYWQd0uWFUbluvl9z2JI0uwBZEKcyGrz2QMeQDTfmbiCQvuH5YItYYt8CIelLGLTkan7vyv2M=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGRI2zp4kVMuZPKswqx6z1KwjCgffpRz4iaPJAzj99W+rM2281o
 CIk+8k52ArUZG5rxtL8pvU7DwXh5b+lopq/k96WTj7lgQV2vywJO/Fzp
X-Gm-Gg: AZFdTZd531EZ7Nsnwrypo+o7/Kz1KUgZxATasFTyYnfowXP4YEicj8eUvDp5N6bWNQk
 oOKpGcgIwjhi1BkG+My+HDHQZPUrSue5B6crObXhwaHnywF2QvemifgMkniFiph3Yqr71r5GC0S
 m2PD1u4hW/ALB4XieQ6stdIADEHasj6GaE2t5nBsvhzOviHf5zMowUNQtMdkVV2P7ByYrgNcKEc
 AwYcTjsgqGT4hpaaY/M9Um3noOW9ZtGmTu8xD7c8rDOWIgMLbcIvQA/V8OCcs/rL4aEWvNnWw3u
 wjn/dzIncJ6t+uMGyqpJhNr2xghQSf93tyBCHvXhSYIT3EqCeuqgxV8OVZLFmeH+cQHFafpTCe7
 r6b2rXg8Q6SyQcH46sUtOhpor3Ksu0fN+EoaxPKPW5JD5w72K4QRjFsxKK1sqjuwkeg1z/ruEuH
 wQ79T90W5cS5QUN4zdnOCf2jBrXGzODhsO91HsfxteTJlUTJwTUNMzPrAdOamWbDOXP2tsjzDno
 McobaX8RinwKpcFLGnRvC7Cu3zc6ZsRSPqHxToPXmShKY8fK8Jv5VvvVIr/XesPWvBR0R4Ie7H9
 cfe7/pdlN48T8Xd5z8vuSP1WJCnP4tp8a8pWnKVvDF5ZtYjHS3Jx/HY8NNw6p3KVcLdXLLem
X-Received: by 2002:a05:6000:29db:b0:4ec:fa6:2944 with SMTP id
 ffacd0b85a97d-4f00def08femr23622068f8f.42.1798496704949; 
 Mon, 28 Dec 2026 14:25:04 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef7e07b22fsm62304755f8f.44.2026.12.28.14.25.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 14:25:03 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Thomas Zimmermann <tzimmermann@suse.de>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kamlesh Gurudasani <kamlesh.gurudasani@gmail.com>,
 David Lechner <david@lechnology.com>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v3 4/4] drm/mipi-dbi: Send the damaged areas separately
Date: Mon, 28 Dec 2026 23:24:53 +0100
Message-ID: <20261228222453.624081-5-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228222453.624081-1-angelo.compagnucci@gmail.com>
References: <20261228222453.624081-1-angelo.compagnucci@gmail.com>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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

Setting the window of a clip takes about 0.2 ms on the board below, with
the bus at 10, 20 or 60 MHz. Count this time as pixels, and send one
rectangle as before if the clips look more expensive. Count only 0.15 ms,
because the CPU needs some time for each pixel too. This also limits the
work when there are many clips, or when they overlap.

It is an estimate, so close to the limit an update can take a bit longer
than before.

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
 drivers/gpu/drm/drm_mipi_dbi.c | 49 ++++++++++++++++++++++++++++++++--
 1 file changed, 47 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/drm_mipi_dbi.c b/drivers/gpu/drm/drm_mipi_dbi.c
index 0aa1a53f9ba37..9ddf3db0130f1 100644
--- a/drivers/gpu/drm/drm_mipi_dbi.c
+++ b/drivers/gpu/drm/drm_mipi_dbi.c
@@ -29,6 +29,7 @@
 #include <video/mipi_display.h>
 
 #define MIPI_DBI_MAX_SPI_READ_SPEED 2000000 /* 2MHz */
+#define MIPI_DBI_CLIP_SETUP_US 150
 
 #define DCS_POWER_MODE_DISPLAY			BIT(2)
 #define DCS_POWER_MODE_DISPLAY_NORMAL_MODE	BIT(3)
@@ -339,6 +340,41 @@ int drm_mipi_dbi_plane_helper_atomic_check(struct drm_plane *plane,
 }
 EXPORT_SYMBOL(drm_mipi_dbi_plane_helper_atomic_check);
 
+/*
+ * Most of the time to set the window of a clip doesn't depend on the bus
+ * speed. Count it as the pixels that the bus can send in this time, and send
+ * the clips separately only if this looks cheaper than sending one rectangle
+ * around all of them. This is an estimate: MIPI_DBI_CLIP_SETUP_US is a bit less
+ * than the measured time, because the CPU needs some time for each pixel too.
+ */
+static bool mipi_dbi_send_clips(struct mipi_dbi_dev *dbidev,
+				const struct drm_plane_state *old_plane_state,
+				const struct drm_plane_state *plane_state,
+				const struct drm_rect *merged)
+{
+	unsigned int bpp = drm_format_info(dbidev->pixel_format)->cpp[0] * 8;
+	unsigned int speed_hz = dbidev->dbi.spi ? dbidev->dbi.spi->max_speed_hz : 0;
+	unsigned int setup_bits = speed_hz / 1000 * MIPI_DBI_CLIP_SETUP_US / 1000;
+	int max_cost = drm_rect_width(merged) * drm_rect_height(merged);
+	struct drm_atomic_helper_damage_iter iter;
+	int setup_cost = setup_bits / bpp;
+	struct drm_rect clip;
+	int cost = 0;
+
+	/* Unknown bus speed, or not on SPI */
+	if (!setup_bits)
+		return false;
+
+	drm_atomic_helper_damage_iter_init(&iter, old_plane_state, plane_state);
+	drm_atomic_for_each_plane_damage(&iter, &clip) {
+		cost += setup_cost + drm_rect_width(&clip) * drm_rect_height(&clip);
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
@@ -350,10 +386,12 @@ EXPORT_SYMBOL(drm_mipi_dbi_plane_helper_atomic_check);
 void drm_mipi_dbi_plane_helper_atomic_update(struct drm_plane *plane,
 					     struct drm_atomic_commit *state)
 {
+	struct mipi_dbi_dev *dbidev = drm_to_mipi_dbi_dev(plane->dev);
 	struct drm_plane_state *plane_state = plane->state;
 	struct drm_shadow_plane_state *shadow_plane_state = to_drm_shadow_plane_state(plane_state);
 	struct drm_framebuffer *fb = plane_state->fb;
 	struct drm_plane_state *old_plane_state = drm_atomic_get_old_plane_state(state, plane);
+	struct drm_atomic_helper_damage_iter iter;
 	struct drm_rect rect;
 	int idx, ret;
 
@@ -372,8 +410,15 @@ void drm_mipi_dbi_plane_helper_atomic_update(struct drm_plane *plane,
 		goto out_drm_dev_exit;
 	}
 
-	mipi_dbi_fb_dirty(&shadow_plane_state->data[0], fb, &rect,
-			  &shadow_plane_state->fmtcnv_state);
+	if (mipi_dbi_send_clips(dbidev, old_plane_state, plane_state, &rect)) {
+		drm_atomic_helper_damage_iter_init(&iter, old_plane_state, plane_state);
+		drm_atomic_for_each_plane_damage(&iter, &rect)
+			mipi_dbi_fb_dirty(&shadow_plane_state->data[0], fb, &rect,
+					  &shadow_plane_state->fmtcnv_state);
+	} else {
+		mipi_dbi_fb_dirty(&shadow_plane_state->data[0], fb, &rect,
+				  &shadow_plane_state->fmtcnv_state);
+	}
 
 	drm_gem_fb_end_cpu_access(fb, DMA_FROM_DEVICE);
 
-- 
2.53.0

