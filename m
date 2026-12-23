Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BB8F606A33A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 20:52:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=daoJS18Q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AA9EF10E4E1;
	Wed, 23 Dec 2026 20:52:51 +0000 (UTC)
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com
 [209.85.128.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0D71F10E7E8
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 20:52:41 +0000 (UTC)
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4bd8d604435so20901275e9.3
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 12:52:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798059159; x=1798663959; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WXe7FyxtlQjt/xodeTRwY+CO2cx+xg2RQQB/XEMKQuo=;
 b=daoJS18QezcGJ06XBohVF7OevjPYYAy5aTVwt3gmfied8mlb0XNYEZ/ESy+fSujXae
 bpa8MpMXogxuCFAzY7qBkwYf3L7vf3B35TWNCcu3Rp3ur1Pqc+YsxMPXqmxiZN76AXXT
 ofdNJfotAoiSVMgbezEwDmHQejx3KU1jMkHn7aPUjdWpcqx/bVxEpKKHHPJLGgh6a2zg
 E18qSKo6f/Utku9+lLUNkE8iy9z3UQ/xta6pUMpuqDroMr5dkQ/I7YEg9jMPjbjtYvp+
 LeKVRuJ+jIo22KQ7ReRh1QdtR8vkUfPU5wjBiQujTZ8NETBwKvVDYOk4pcrrFCRk/sEu
 5gUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798059159; x=1798663959;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=WXe7FyxtlQjt/xodeTRwY+CO2cx+xg2RQQB/XEMKQuo=;
 b=pUgTNx2RXqCe2MfWGC/87kMxwpV4WAzUccmYdoaCMoSORud7OeNsXi9CyAFjMaD47k
 ChyKR3omWOA2Hc4WOlzux/lpuGTSb5nxuVO/BYNIJxwBnnACPFSkgZBJYoUVp0HwnNC8
 1M/jiIDDWPArhD9/AH9UvEO72kxfIGeKH/yPL1P+Tx6YnlZeVklE3LhOuVIm/IBUdV2u
 2R8N1vdG1y+q99uLFe9XCUTZt8ftfWzkDwpBxSzm/JU1kM39/loFZ6UXa+ljd2lG9Sm6
 Ul+UdcHX59hakK1G2DkyWbOcqAK0js8S95RmtFuiLEZdRcE/fDywHwoWkHw+IJCztYns
 Z+Uw==
X-Forwarded-Encrypted: i=1;
 AL+hErEf8aATeToHIB+HMMzk6WFkkV44Nv2XEkFWiDFfiCv/5S+GjGMNJWyY32j/FA0pTHe7ywZuqWJdIAg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEYmQxXjzqYQ8iydBG6qTIpXaeg54rc11n5Jx+dn4Xtb+YEiIyO
 8Jp7pu+ZT2V5fDGlOKWp7v1Azl4h2K/PUifd9LNfy7AO/nzeV1ros2Dt
X-Gm-Gg: AZFdTZeSMoB8vkC0jp6Ls+Zc2CT5iy05g9c5T4gVUELJR4/YOca734v4D873hrtJOvc
 zmC1TWtFLCifAsiux+u/I+Cls13l2twv9KSSNk6Ny5nlVeFhzTQfKC6SzF5PE8fLgVGAsOac7EM
 8QbWAP6jBhGaXKmlseyfWVO2g2JfGDku0BUYy7hdCj1G21APVlEIJ5nJ09e/7Mpx25uW1yeKSI1
 coo7wU7AXmoi0/Z1w87dsXBuBRSVUI1VfkV5Krex2MQX5N5IJTKBbwQw5TybPMDQoP5iUQ3hXzy
 ScFDhCiFfTPn+GzjvVVShOlHMt5AvooVJqVeddyfz7BSR7XbpPp4WpFGYZTnHVFhVfe1lE4j8In
 uSdldWB2BdqKPQIDFAErN/xtpdz+IMz63ZoEv4+ZJp38VWF5PrHrth+3cuFh4sKDKCjFMhJDt1Z
 EF8e4VcSS5eDJdjggf9HMgEBxM9q5a1J/Sk4gV6TnX5ZATQAQeZz+lZnpMQH35j3yYc93WqyocB
 4t0f7nxJF3RHyDD/tZ2F8LQ2bM3M2Pi1acyZgQnmRUnND7bs0ZDj3CDlELH87Lre5i2RU2jsQwo
 VVPjbr9ydlkqZDlwwvnCqVfINkAjPR9naoy/2BVbnn9AS8El6ezPvoAZ34El20NRrNysCvB/
X-Received: by 2002:a05:600c:83c4:b0:4bd:cf7e:566e with SMTP id
 5b1f17b1804b1-4bdcf8c03e3mr112914625e9.15.1798059159269; 
 Wed, 23 Dec 2026 12:52:39 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef44748f1dsm30726620f8f.21.2026.12.23.12.52.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 12:52:38 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Thomas Zimmermann <tzimmermann@suse.de>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kamlesh Gurudasani <kamlesh.gurudasani@gmail.com>,
 David Lechner <david@lechnology.com>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v2 2/3] drm/mipi-dbi: Move the CPU access out of
 mipi_dbi_buf_copy()
Date: Wed, 23 Dec 2026 21:52:32 +0100
Message-ID: <20261223205233.1381910-3-angelo.compagnucci@gmail.com>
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
 drivers/gpu/drm/drm_mipi_dbi.c | 31 ++++++++++++++++++-------------
 drivers/gpu/drm/tiny/ili9225.c |  4 ++++
 2 files changed, 22 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/drm_mipi_dbi.c b/drivers/gpu/drm/drm_mipi_dbi.c
index 1583f7248573b..55c22daf381ac 100644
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
@@ -363,12 +360,20 @@ void drm_mipi_dbi_plane_helper_atomic_update(struct drm_plane *plane,
 	if (!fb)
 		return;
 
-	if (drm_dev_enter(plane->dev, &idx)) {
-		if (drm_atomic_helper_damage_merged(old_plane_state, plane_state, &rect))
-			mipi_dbi_fb_dirty(&shadow_plane_state->data[0], fb, &rect,
-					  &shadow_plane_state->fmtcnv_state);
-		drm_dev_exit(idx);
-	}
+	if (!drm_dev_enter(plane->dev, &idx))
+		return;
+
+	if (drm_gem_fb_begin_cpu_access(fb, DMA_FROM_DEVICE))
+		goto out_drm_dev_exit;
+
+	if (drm_atomic_helper_damage_merged(old_plane_state, plane_state, &rect))
+		mipi_dbi_fb_dirty(&shadow_plane_state->data[0], fb, &rect,
+				  &shadow_plane_state->fmtcnv_state);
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

