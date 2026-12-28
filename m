Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E6F3606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 22:25:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qRkIq/YK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BDF0310F24B;
	Mon, 28 Dec 2026 22:25:18 +0000 (UTC)
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com
 [209.85.128.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AAF7410F24B
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 22:25:04 +0000 (UTC)
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bdb38d83adso40756765e9.3
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 14:25:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798496703; x=1799101503; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BABChLbp8MHKfDG5wYx4OhlLNgMpRwmSdJ+9cmg0X+Y=;
 b=qRkIq/YKT8otP9NC195tPjzhT3qXoVxGO+BzadmRp2fQA1noe8sv35P2e1EuGheIZv
 qzl37cqY18eq7fKu0iW2JWPiyLhum/T1kmmPxznHrZKCjy2Ds6ZKq5W6jreGRXRqsWrp
 i8G/8JEwhc/POC34Y4DF/3TOySSl3C+cHphLkcAtCNSVEPRRnJb0AQCk8RRCYcLcG0ER
 d6J9oHYgsVlgsgRcDF3iIgtOCg/5QHL0diW/FPI/rzQBPiRe23ieYI9eUzmhNdr/y1qo
 N5dYv5OB0IuED2Q6bja8aHsANsD4dpjBgILtAGlsCs+ddbX0LPwdFYnCuo9Rbac5itnJ
 cOew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798496703; x=1799101503;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=BABChLbp8MHKfDG5wYx4OhlLNgMpRwmSdJ+9cmg0X+Y=;
 b=xpefdzEEO6mz8pgZ+ddRbF1sm780UMD8kE4aV0Z3hsklJzcHiiRElz1nTyyBTjFGk/
 Uxyrwk4Mh1p9BW9JnbFN8Vb/XgWtJ0PNTpeeIHohAurnnPlAv6ePoQS4IeJisXFOJwKZ
 KB2ebbO/kiuKEhagAxUjCNPbghKk81JPNAKkkGzIL1UBzDUqJ+Bru8CwY29urfngIqyM
 Izm7upoMKdY3ZRcFJ5wX5jsylaDDMmoGoyCnwFIDMWqnJ+w+NqTvWbdEhmHumfgWRWk+
 XMtpLouGuY8sdvRHk032/CBvMSdqKG4KtxwrwKf81o5gxWsAUXjDHQfOh04WuZcUJHG7
 +w5A==
X-Forwarded-Encrypted: i=1;
 AL+hErEA1Ry9Wgn9rGP21pUHkvvdP3eMdJkCWonOgiF9226sLVUEMDB6zXklu3px1jlYleOzEkST5IpKSZA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHDk7B3dCht+Y2SYf2QCM/3h3Dg80pzYqm+oFQy0wEsNTK2tqGI
 eQWdrA/x5cadG5Q4sCAAD5QzXEGurOBz0gB6tylsOjH43MLPsCfi/doB
X-Gm-Gg: AZFdTZciaiI2efWFO6g8K0QjguvESObiPvaNfkNXASvGJ1e5nNNshbA4yfPVlIKQtmM
 V6zalACggCCIzKcD5MINi8tim/Z/hajfM0N82oc7KXBKmao92RPkeNrcO9syj8pRldgGwiajSNe
 mM6nRXzLATaVkW0UAV/bSkAwnS5P7EBJ5FJ7UiiJ3gQQsynPmdpGu3XBfdf1iRAWEIqGc7Yuyf2
 WQgKpBOepGaJkutD9CPP79FfYIbHVR90D83jLVsUODzl2q+5aohHO7UKj+TR7LDIy6RSzMhCwUy
 nGc1XXpW7SctyL8gKOfWNxysP1udneFFKUEn8UD8zW9NbsOxXglAFu0viEs5fGzA7zYAd8Rv/Oz
 PKCBL1LIpA7KYQ+gsKfWt3F+n+lsVQQnwkn+EDTstHceXSmhjoeqvpGkIzvTE0WcFeNBD+cc3PI
 m7dNN+1Ltvp2kY46Y9DuPU4O1VaeALW27isEb8kWQeY6cAQ2PEv/ltLccJq+DEk6ednt5tSchUD
 F/1ZPzC8Z3GxpG6XTedS8g3pxmPUTX2SicBfIKT9wdSwtQaA1p2CVQbzU48zxKbhT/eg3G4ta0P
 mB/PLuzEjtMy7c9QIK6WZ/vpclIE4Wp5DSLcF6Bil7rf1ceBSyZIMMv3aOEPo9tKb1wgKjYj
X-Received: by 2002:a05:600c:4e45:b0:4bd:c09f:8d76 with SMTP id
 5b1f17b1804b1-4bdcf8d6febmr344968245e9.24.1798496702942; 
 Mon, 28 Dec 2026 14:25:02 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef7e07b22fsm62304755f8f.44.2026.12.28.14.25.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 14:25:01 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Thomas Zimmermann <tzimmermann@suse.de>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kamlesh Gurudasani <kamlesh.gurudasani@gmail.com>,
 David Lechner <david@lechnology.com>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v3 3/4] drm/mipi-dbi: Move the CPU access out of
 mipi_dbi_buf_copy()
Date: Mon, 28 Dec 2026 23:24:52 +0100
Message-ID: <20261228222453.624081-4-angelo.compagnucci@gmail.com>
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

drm_gem_fb_begin_cpu_access() syncs the whole framebuffer when its
buffer is imported. mipi_dbi_buf_copy() calls it for each copy, which
is too much for an update with several copies.

Call it in the plane update, as other drivers do, so that the next
patch can copy several areas with one sync. This also covers the path
that sends the framebuffer without a copy.

ili9225 is the only other user of mipi_dbi_buf_copy(). It keeps one
sync for each copy.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 drivers/gpu/drm/drm_mipi_dbi.c | 36 ++++++++++++++++++++++------------
 drivers/gpu/drm/tiny/ili9225.c |  4 ++++
 2 files changed, 27 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/drm_mipi_dbi.c b/drivers/gpu/drm/drm_mipi_dbi.c
index 463dd72f35dd2..0aa1a53f9ba37 100644
--- a/drivers/gpu/drm/drm_mipi_dbi.c
+++ b/drivers/gpu/drm/drm_mipi_dbi.c
@@ -174,6 +174,9 @@ EXPORT_SYMBOL(mipi_dbi_command_stackbuf);
  * @swap: When true, swap MSB/LSB of 16-bit values
  * @fmtcnv_state: Format-conversion state
  *
+ * The caller has to call drm_gem_fb_begin_cpu_access() before, and
+ * drm_gem_fb_end_cpu_access() after.
+ *
  * Returns:
  * Zero on success, negative error code on failure.
  */
@@ -184,11 +187,7 @@ int mipi_dbi_buf_copy(void *dst, struct iosys_map *src, struct drm_framebuffer *
 	struct mipi_dbi_dev *dbidev = drm_to_mipi_dbi_dev(fb->dev);
 	struct drm_gem_object *gem = drm_gem_fb_get_obj(fb, 0);
 	struct iosys_map dst_map = IOSYS_MAP_INIT_VADDR(dst);
-	int ret;
-
-	ret = drm_gem_fb_begin_cpu_access(fb, DMA_FROM_DEVICE);
-	if (ret)
-		return ret;
+	int ret = 0;
 
 	switch (fb->format->format) {
 	case DRM_FORMAT_RGB565:
@@ -223,8 +222,6 @@ int mipi_dbi_buf_copy(void *dst, struct iosys_map *src, struct drm_framebuffer *
 		ret = -EINVAL;
 	}
 
-	drm_gem_fb_end_cpu_access(fb, DMA_FROM_DEVICE);
-
 	return ret;
 }
 EXPORT_SYMBOL(mipi_dbi_buf_copy);
@@ -358,17 +355,30 @@ void drm_mipi_dbi_plane_helper_atomic_update(struct drm_plane *plane,
 	struct drm_framebuffer *fb = plane_state->fb;
 	struct drm_plane_state *old_plane_state = drm_atomic_get_old_plane_state(state, plane);
 	struct drm_rect rect;
-	int idx;
+	int idx, ret;
 
 	if (!fb)
 		return;
 
-	if (drm_dev_enter(plane->dev, &idx)) {
-		if (drm_atomic_helper_damage_merged(old_plane_state, plane_state, &rect))
-			mipi_dbi_fb_dirty(&shadow_plane_state->data[0], fb, &rect,
-					  &shadow_plane_state->fmtcnv_state);
-		drm_dev_exit(idx);
+	if (!drm_dev_enter(plane->dev, &idx))
+		return;
+
+	if (!drm_atomic_helper_damage_merged(old_plane_state, plane_state, &rect))
+		goto out_drm_dev_exit;
+
+	ret = drm_gem_fb_begin_cpu_access(fb, DMA_FROM_DEVICE);
+	if (ret) {
+		drm_err_once(fb->dev, "Failed to update display %d\n", ret);
+		goto out_drm_dev_exit;
 	}
+
+	mipi_dbi_fb_dirty(&shadow_plane_state->data[0], fb, &rect,
+			  &shadow_plane_state->fmtcnv_state);
+
+	drm_gem_fb_end_cpu_access(fb, DMA_FROM_DEVICE);
+
+out_drm_dev_exit:
+	drm_dev_exit(idx);
 }
 EXPORT_SYMBOL(drm_mipi_dbi_plane_helper_atomic_update);
 
diff --git a/drivers/gpu/drm/tiny/ili9225.c b/drivers/gpu/drm/tiny/ili9225.c
index 3b1f3b9a0abe9..4a66bf00c5e11 100644
--- a/drivers/gpu/drm/tiny/ili9225.c
+++ b/drivers/gpu/drm/tiny/ili9225.c
@@ -113,7 +113,11 @@ static void ili9225_fb_dirty(struct iosys_map *src, struct drm_framebuffer *fb,
 	if (!dbi->dc || !full || swap ||
 	    fb->format->format == DRM_FORMAT_XRGB8888) {
 		tr = dbidev->tx_buf;
+		ret = drm_gem_fb_begin_cpu_access(fb, DMA_FROM_DEVICE);
+		if (ret)
+			goto err_msg;
 		ret = mipi_dbi_buf_copy(tr, src, fb, rect, swap, fmtcnv_state);
+		drm_gem_fb_end_cpu_access(fb, DMA_FROM_DEVICE);
 		if (ret)
 			goto err_msg;
 	} else {
-- 
2.53.0

