Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 398E1606A332
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 08:11:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CyfxUR16
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9212410E201;
	Sun,  6 Dec 2026 08:11:06 +0000 (UTC)
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com
 [209.85.210.182])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6F7A110E201
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 08:11:00 +0000 (UTC)
Received: by mail-pf1-f182.google.com with SMTP id
 d2e1a72fcca58-8a07078200fso1234789b3a.2
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 00:11:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796544660; x=1797149460; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZUwtGVnCkM35Mugta/xiDisiQ8tZglibgUGQLJv4I/4=;
 b=CyfxUR16pbL0mfruekjK4PjIaThqcjTGJE2fA9fQp9hTtAQ0D0TmONQfdJSXfo6ap0
 MAr4rj/Amgq8CvM6UpqfngRt4IOzeZ8W5SbisVxsfmSEZflgFinTarXArcKAoSF35G+M
 6YasR+0pPiZrKT0QOQPk6XyFIxMWTKlM3jiQV+x45Evy14tGgfpUXAO3XT/m0fTCup4Y
 fQ+H31LVeKWt3jc+ThY/1UCRqrnTgVwuNRrQT23bDmMp7Vd3aexZtuMNWh8ogzqg2OWa
 iagOD/vXTLjIgw5ih5xQdp0n7EL2F+wQ1bqbs0NsBuvFBtHa5SoILh7WM8+rJ+/DxtMt
 DUhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796544660; x=1797149460;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ZUwtGVnCkM35Mugta/xiDisiQ8tZglibgUGQLJv4I/4=;
 b=Q2dFoFR2X0M/olK8vhWh5a+Q2ahpHmwdNtlxH5I6QG58QoOuuMLcvPheTZIqUdNgCH
 0X9c/IDhH8NiWqkwupvSDi6Vi9cD0202/J7HmGt47lVHsTMEbysn9Y3Nke4nTBG7fX8L
 ro6ogauUSU1wDopqu3JS8IV6lZNzYlqRE5zreBfjWoIHhwu+toYiJsMI0PExTzXfn7/n
 Lwas0yiiR2GVqBSwMV6P0wnpK2XOfetYTZZYGOvzG1N/O4GI5NOUtL2YO9qqQwemviwV
 BkRYHnCQ7XdlZWCjyA1XYvbaxZRhmwyUGtcxo2BjSnmBEkmVxTbeglTRUbNYhCfdlkGH
 SKSw==
X-Gm-Message-State: AB4q+uHuiFMRkdhv0pwU/URJG4FJUEUMYuqzfpTF6JLRLiuWaeBWWrxE
 JVWMCpOZ7VWyhgZjd9qqK33BvfV0ARjQIkklfrxomF0V8FYIRjrGEMlyHfYU5US/HaY=
X-Gm-Gg: AZFdTZcQnUw1UUjtEv5fl2nRUGsThbREilwHOC6ipqP2MarSDyqRgoe1ZqkaKcbREAt
 5KDch+CcY3WHVdGn6Ug2Ji+IZWlJxnYvtoNXwKbiFCD9u/gMdnA6uZCZUpuGeojOKmX36QILULS
 bfe/JhCG21W7z+P7aEHJEF08jgSk3NrdT+7MLxAuAd5to4cbbo4ayfz1WwhxENKElb1Lm4ufzLK
 7IGs7TIJI30qEgx2n9rbHWtbM9WMd0IxuW9TgEFkvTU54pMjaZ3ctPHwwcgvERevkulbjXqCaXZ
 lRLZkBoHKb0n3lJrfuQGynmGPXmP5Fdf6mYBKYwwSBstD6lKCsNvYfdhwcUf1GAAZZ4yU0hexBo
 Hdo1h51EzOepuopVkha8smZ0DuFtn8UenbLxy3GlJiaUUaEa6aisNFhxesor3liLB/FCuy18EaF
 igO3UY8KBliJjbQBLnrFFKlImJ68HMvyPU+HQy4izHdIj+cnCclbfOEHG6epzQUMbpyaPl9gQYv
 Dc1D3t5qUIscfk2XpLkIq0YrEqrTYAc++qlhr+kMSHkjDHhvBoUMH5HIgw5MZdHrqrRo6sWV28p
 bn5aVFUayqCakHdackce2wx39XZbAHkr0xk1KjzOhA5qeZBy+Mh4DqtbURnoE2NQbNRsAm3i8ic
 Xsj31wUbuBDzGP4KubCd6iKqod56/vmAjAhmbZN0YhhODzPwubUsWdMew/nzUMA==
X-Received: by 2002:a17:90a:e703:b0:3b4:c66c:ba01 with SMTP id
 98e67ed59e1d1-3b5e06a4485mr6694869a91.50.1796544659931; 
 Sun, 06 Dec 2026 00:10:59 -0800 (PST)
Received: from hostname.tail4fb79.ts.net
 ([2401:7400:c804:b668:a144:150d:733a:5ba2])
 by smtp.googlemail.com with ESMTPSA id
 98e67ed59e1d1-3b5c7d78d88sm17613202a91.13.2026.12.06.00.10.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 00:10:59 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: dri-devel@lists.freedesktop.org
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, linux-kernel@vger.kernel.org
Subject: [PATCH v4 1/4] drm/format-helper: Add XRGB8888 to UYVY conversion
Date: Sun,  6 Dec 2026 16:10:11 +0800
Message-ID: <20261206081017.109737-2-hjf3108@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261206081017.109737-1-hjf3108@gmail.com>
References: <20261206081017.109737-1-hjf3108@gmail.com>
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

Add a helper for devices that use packed UYVY but accept XRGB8888
framebuffers.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/gpu/drm/drm_format_helper.c   | 50 +++++++++++++++++++++++++++
 drivers/gpu/drm/drm_format_internal.h | 19 ++++++++++
 include/drm/drm_format_helper.h       |  4 +++
 3 files changed, 73 insertions(+)

diff --git a/drivers/gpu/drm/drm_format_helper.c b/drivers/gpu/drm/drm_format_helper.c
index 6cddf05c493b..7e5cbb60508e 100644
--- a/drivers/gpu/drm/drm_format_helper.c
+++ b/drivers/gpu/drm/drm_format_helper.c
@@ -1379,3 +1379,53 @@ void drm_fb_xrgb8888_to_gray2(struct iosys_map *dst, const unsigned int *dst_pit
 }
 EXPORT_SYMBOL(drm_fb_xrgb8888_to_gray2);
 
+static void drm_fb_xrgb8888_to_uyvy_line(void *dbuf, const void *sbuf, unsigned int pixels)
+{
+	__le32 *dbuf32 = dbuf;
+	const __le32 *sbuf32 = sbuf;
+	const __le32 *send32 = sbuf32 + pixels;
+
+	while (sbuf32 < send32) {
+		u32 pix1 = le32_to_cpup(sbuf32);
+		u32 pix2 = le32_to_cpup(sbuf32 + 1);
+		u32 val32 = drm_pixel_xrgb8888_to_uyvy_bt601(pix1, pix2);
+
+		*dbuf32++ = cpu_to_le32(val32);
+		sbuf32 += 2;
+	}
+}
+
+/**
+ * drm_fb_xrgb8888_to_uyvy - Convert XRGB8888 to UYVY clip buffer
+ * @dst: Array of UYVY destination buffers
+ * @dst_pitch: Array of numbers of bytes between the start of two consecutive scanlines
+ *             within @dst; can be NULL if scanlines are stored next to each other.
+ * @src: Array of XRGB8888 source buffers
+ * @fb: DRM framebuffer
+ * @clip: Clip rectangle area to copy; x1 and x2 must be even
+ * @state: Transform and conversion state
+ *
+ * This function copies parts of a framebuffer to display memory and converts the
+ * color format during the process. The parameters @dst, @dst_pitch and @src refer
+ * to arrays. Each array must have at least as many entries as there are planes in
+ * @fb's format. Each entry stores the value for the format's respective color plane
+ * at the same index.
+ *
+ * This function does not apply clipping on @dst (i.e. the destination is at the
+ * top-left corner).
+ *
+ * Drivers can use this function for UYVY devices that don't support XRGB8888
+ * natively. ITU BT.601 is being used for the RGB -> YUV conversion.
+ */
+void drm_fb_xrgb8888_to_uyvy(struct iosys_map *dst, const unsigned int *dst_pitch,
+			     const struct iosys_map *src, const struct drm_framebuffer *fb,
+			     const struct drm_rect *clip, struct drm_format_conv_state *state)
+{
+	static const u8 dst_pixsize[DRM_FORMAT_MAX_PLANES] = {
+		2,
+	};
+
+	drm_fb_xfrm(dst, dst_pitch, dst_pixsize, src, fb, clip, false, state,
+		    drm_fb_xrgb8888_to_uyvy_line);
+}
+EXPORT_SYMBOL(drm_fb_xrgb8888_to_uyvy);
diff --git a/drivers/gpu/drm/drm_format_internal.h b/drivers/gpu/drm/drm_format_internal.h
index ce29dd05bcc5..41875656e59e 100644
--- a/drivers/gpu/drm/drm_format_internal.h
+++ b/drivers/gpu/drm/drm_format_internal.h
@@ -159,6 +159,25 @@ static inline u32 drm_pixel_xrgb8888_to_abgr2101010(u32 pix)
 	       drm_pixel_xrgb8888_to_xbgr2101010(pix);
 }
 
+static inline u32 drm_pixel_xrgb8888_to_uyvy_bt601(u32 pix1, u32 pix2)
+{
+	u32 r1 = (pix1 & 0x00ff0000) >> 16;
+	u32 g1 = (pix1 & 0x0000ff00) >> 8;
+	u32 b1 =  pix1 & 0x000000ff;
+	u32 r2 = (pix2 & 0x00ff0000) >> 16;
+	u32 g2 = (pix2 & 0x0000ff00) >> 8;
+	u32 b2 =  pix2 & 0x000000ff;
+	u32 r = r1 + r2;
+	u32 g = g1 + g2;
+	u32 b = b1 + b2;
+	u32 y1 = ((16U << 16) + 16829 * r1 + 33039 * g1 + 6416 * b1 + 32768) >> 16;
+	u32 y2 = ((16U << 16) + 16829 * r2 + 33039 * g2 + 6416 * b2 + 32768) >> 16;
+	u32 u = ((128U << 17) - 9714 * r - 19071 * g + 28784 * b + 65536) >> 17;
+	u32 v = ((128U << 17) + 28784 * r - 24103 * g - 4681 * b + 65536) >> 17;
+
+	return u | (y1 << 8) | (v << 16) | (y2 << 24);
+}
+
 /*
  * Conversion from ARGB8888
  */
diff --git a/include/drm/drm_format_helper.h b/include/drm/drm_format_helper.h
index 2b5c1aef80b0..e50f96e07484 100644
--- a/include/drm/drm_format_helper.h
+++ b/include/drm/drm_format_helper.h
@@ -136,4 +136,8 @@ void drm_fb_xrgb8888_to_gray2(struct iosys_map *dst, const unsigned int *dst_pit
 			      const struct iosys_map *src, const struct drm_framebuffer *fb,
 			      const struct drm_rect *clip, struct drm_format_conv_state *state);
 
+void drm_fb_xrgb8888_to_uyvy(struct iosys_map *dst, const unsigned int *dst_pitch,
+			     const struct iosys_map *src, const struct drm_framebuffer *fb,
+			     const struct drm_rect *clip, struct drm_format_conv_state *state);
+
 #endif /* __LINUX_DRM_FORMAT_HELPER_H */
-- 
2.55.0

