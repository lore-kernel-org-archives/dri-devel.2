Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D69D8606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 08:03:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ioazvrUf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3AEF410E123;
	Sun,  6 Dec 2026 08:02:55 +0000 (UTC)
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com
 [209.85.210.172])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 35FEF10E123
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 08:02:48 +0000 (UTC)
Received: by mail-pf1-f172.google.com with SMTP id
 d2e1a72fcca58-8dfbecb6b2eso311704b3a.3
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 00:02:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796544168; x=1797148968; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iz/2NCfpOyrbxdAY12F78+EE2BqG5CtXFD/O2VXFGO4=;
 b=ioazvrUf4YYnO2W2XEkAPfm4tErKXsZida8/yxi8sL4EXYtZ2GAkbK28lt9W9Fq/N6
 sjQEswe3F8Wh48zBisojKGBN2DPTev0NrP3a9tVwCWxSVEmWB0fhdYIHA9jsaulDHP3h
 CN8Nfe1UMWF2MHih1KaXrGtlLl++6KzCQabxWjTv6IgCFLK9rxSSVsYMnIToGhYiPTwx
 ti6CzSA9TCbWPIhn0QuAeKV83SF7LWuGO50V5TRWFIYkbcoJAczRNWdvM/Eh+gC5bo0M
 A2OTJ08oMvV3K2ik6O6N5Zsdzrj+K2eNB5tcT0pl2BcYgRk9i2To6QDsDTxCH4ea2nQT
 iuUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796544168; x=1797148968;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=iz/2NCfpOyrbxdAY12F78+EE2BqG5CtXFD/O2VXFGO4=;
 b=ZrWvqdeUvQYHDE8qwXc6oBknXMOI0pJgGRhjK9IvTCy0Y6R6N4EEZcLC0zBFlck5W6
 n8m+XcwQj7WdHGOtqw6EN3+PTvKTcQ7sRORWJZCKYQJ/QJbzI+mDPZDvCw3LTo4ScbMy
 QlPI29n0Q0Q+lq6PmDA8FOk9ahg6+bcphZwZfmfGZIvVOpb7tdt8hACVr0wU89VkCRQc
 LFYrhyykd/ssw5jyYDtGrPyyT3kcwRHJIcY0yCYacJW8r+mW4bh17MsWZjxb/UhZQT0b
 1K6KLS171rqiJBWXyhruClwkI7Lq0JFH2HSCakBXeOM8E8FCSLZG9Y0IPPdStygnTTDy
 R3EA==
X-Gm-Message-State: APuU4Z9iZNQVKPpg6MxEnyAPGF5hEsK3BnlbrJwKlvpBnj1iLGDIdJe1
 26ghzq3BRjcejPk0guMZj0hlK39dG0MuUxCHVKwqIKAyR/fAfPf9tSxdhCjUIsrFk8w=
X-Gm-Gg: AZFdTZd7IXDlxUlkNCTJ0OVnvKj7K5H9ULBo3K9ArPT6Yhdy8r0TetoAZNWKNyGFn+p
 x7fkPrw1u4J0lUNz0XOe8dnT/lHKYbhKCDDnUvz9KTm1EwBN+aDbOPRX42Fpa5bJ54d4UmC5BFu
 eHK4y/44VHONmE1E/YrRQctrTDtkijTlEL4zZPK3dX5aybxooPxKTY2L6Zh23480to5oVXio4aB
 s3kdCDtuaxNNtfZjWsevkAhaM64Gy5upmsvRRN2T1biG+6N6SVHB8SHf4q2bTRh3jl1e7Ghba5H
 Qx95mxJc8sl8x2Br3m2mGKn0dQg0PZO6Uyy+3BXsHc/M/pNg63+YRkiqq7ZbLtMs9qGTEy2VYWz
 D9gIn4esnOfONzmHe8Te64U5c7TIJWcvVyWPU8MlAdQSUqIxBGC6O95MsZJWw+pgmbwMguwuMes
 wIOpWtghHflGtxd7BDLobWEJUsjQiLQcbDbH02lZ6t3f9Vm1wWPMg2d6JyS7+IypmVih//Sx7K3
 rGfIGWA4vmhxuvqMi9AbiKGb/ObCr3SDIs4W6AvM1AeqczG24FTu5m2W/DjEqzZs0z0q5aEJcnv
 0bzNBVFbrNX1m+veU5n1jMUv+4inDQPoCLkhLU9wQLIUFfuCFPdji88IxxxA46t3k+JTOCxZaDb
 jV9TEGGwOIc4FQ9EozmWWJWddRfxrncgrdKYkHzEftqz8KBacK5qHZfcd+1XAag==
X-Received: by 2002:a05:6a00:94c8:b0:8a0:3ed7:93a0 with SMTP id
 d2e1a72fcca58-8de2e9b98dbmr6240269b3a.48.1796544167507; 
 Sun, 06 Dec 2026 00:02:47 -0800 (PST)
Received: from hostname.tail4fb79.ts.net
 ([2401:7400:c804:b668:a144:150d:733a:5ba2])
 by smtp.googlemail.com with ESMTPSA id
 d2e1a72fcca58-8e0c77eab9esm723684b3a.11.2026.12.06.00.02.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 00:02:46 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: dri-devel@lists.freedesktop.org
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, linux-kernel@vger.kernel.org
Subject: [PATCH v3 1/4] drm/format-helper: Add XRGB8888 to UYVY conversion
Date: Sun,  6 Dec 2026 16:02:23 +0800
Message-ID: <20261206080229.102629-2-hjf3108@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261206080229.102629-1-hjf3108@gmail.com>
References: <20261206080229.102629-1-hjf3108@gmail.com>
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
framebuffers. Read conversion input through iosys_map so imported
framebuffers mapped in I/O memory can use the same helper.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/gpu/drm/drm_format_helper.c   | 102 +++++++++++++++++++-------
 drivers/gpu/drm/drm_format_internal.h |  19 +++++
 include/drm/drm_format_helper.h       |   4 +
 3 files changed, 99 insertions(+), 26 deletions(-)

diff --git a/drivers/gpu/drm/drm_format_helper.c b/drivers/gpu/drm/drm_format_helper.c
index 6cddf05c493b..cd10e78fb0f3 100644
--- a/drivers/gpu/drm/drm_format_helper.c
+++ b/drivers/gpu/drm/drm_format_helper.c
@@ -137,7 +137,7 @@ EXPORT_SYMBOL(drm_fb_clip_offset);
 
 /* TODO: Make this function work with multi-plane formats. */
 static int __drm_fb_xfrm(void *dst, unsigned long dst_pitch, unsigned long dst_pixsize,
-			 const void *vaddr, const struct drm_framebuffer *fb,
+			 const struct iosys_map *src, const struct drm_framebuffer *fb,
 			 const struct drm_rect *clip, bool vaddr_cached_hint,
 			 struct drm_format_conv_state *state,
 			 void (*xfrm_line)(void *dbuf, const void *sbuf, unsigned int npixels))
@@ -145,6 +145,7 @@ static int __drm_fb_xfrm(void *dst, unsigned long dst_pitch, unsigned long dst_p
 	unsigned long linepixels = drm_rect_width(clip);
 	unsigned long lines = drm_rect_height(clip);
 	size_t sbuf_len = linepixels * fb->format->cpp[0];
+	size_t offset = drm_fb_clip_offset(fb->pitches[0], fb->format, clip);
 	void *stmp = NULL;
 	unsigned long i;
 	const void *sbuf;
@@ -154,7 +155,7 @@ static int __drm_fb_xfrm(void *dst, unsigned long dst_pitch, unsigned long dst_p
 	 * caching, so reads are uncached. Speed up access by fetching
 	 * one line at a time.
 	 */
-	if (!vaddr_cached_hint) {
+	if (!vaddr_cached_hint || src->is_iomem) {
 		stmp = drm_format_conv_state_reserve(state, sbuf_len, GFP_KERNEL);
 		if (!stmp)
 			return -ENOMEM;
@@ -162,15 +163,16 @@ static int __drm_fb_xfrm(void *dst, unsigned long dst_pitch, unsigned long dst_p
 
 	if (!dst_pitch)
 		dst_pitch = drm_rect_width(clip) * dst_pixsize;
-	vaddr += clip_offset(clip, fb->pitches[0], fb->format->cpp[0]);
 
 	for (i = 0; i < lines; ++i) {
-		if (stmp)
-			sbuf = memcpy(stmp, vaddr, sbuf_len);
-		else
-			sbuf = vaddr;
+		if (stmp) {
+			iosys_map_memcpy_from(stmp, src, offset, sbuf_len);
+			sbuf = stmp;
+		} else {
+			sbuf = src->vaddr + offset;
+		}
 		xfrm_line(dst, sbuf, linepixels);
-		vaddr += fb->pitches[0];
+		offset += fb->pitches[0];
 		dst += dst_pitch;
 	}
 
@@ -179,7 +181,7 @@ static int __drm_fb_xfrm(void *dst, unsigned long dst_pitch, unsigned long dst_p
 
 /* TODO: Make this function work with multi-plane formats. */
 static int __drm_fb_xfrm_toio(void __iomem *dst, unsigned long dst_pitch, unsigned long dst_pixsize,
-			      const void *vaddr, const struct drm_framebuffer *fb,
+			      const struct iosys_map *src, const struct drm_framebuffer *fb,
 			      const struct drm_rect *clip, bool vaddr_cached_hint,
 			      struct drm_format_conv_state *state,
 			      void (*xfrm_line)(void *dbuf, const void *sbuf, unsigned int npixels))
@@ -189,32 +191,33 @@ static int __drm_fb_xfrm_toio(void __iomem *dst, unsigned long dst_pitch, unsign
 	size_t dbuf_len = linepixels * dst_pixsize;
 	size_t stmp_off = round_up(dbuf_len, ARCH_KMALLOC_MINALIGN); /* for sbuf alignment */
 	size_t sbuf_len = linepixels * fb->format->cpp[0];
+	size_t offset = drm_fb_clip_offset(fb->pitches[0], fb->format, clip);
+	bool need_stmp = !vaddr_cached_hint || src->is_iomem;
 	void *stmp = NULL;
 	unsigned long i;
 	const void *sbuf;
 	void *dbuf;
 
-	if (vaddr_cached_hint) {
-		dbuf = drm_format_conv_state_reserve(state, dbuf_len, GFP_KERNEL);
-	} else {
-		dbuf = drm_format_conv_state_reserve(state, stmp_off + sbuf_len, GFP_KERNEL);
-		stmp = dbuf + stmp_off;
-	}
+	dbuf = drm_format_conv_state_reserve(state, need_stmp ? stmp_off + sbuf_len : dbuf_len,
+					     GFP_KERNEL);
 	if (!dbuf)
 		return -ENOMEM;
+	if (need_stmp)
+		stmp = dbuf + stmp_off;
 
 	if (!dst_pitch)
 		dst_pitch = linepixels * dst_pixsize;
-	vaddr += clip_offset(clip, fb->pitches[0], fb->format->cpp[0]);
 
 	for (i = 0; i < lines; ++i) {
-		if (stmp)
-			sbuf = memcpy(stmp, vaddr, sbuf_len);
-		else
-			sbuf = vaddr;
+		if (stmp) {
+			iosys_map_memcpy_from(stmp, src, offset, sbuf_len);
+			sbuf = stmp;
+		} else {
+			sbuf = src->vaddr + offset;
+		}
 		xfrm_line(dbuf, sbuf, linepixels);
 		memcpy_toio(dst, dbuf, dbuf_len);
-		vaddr += fb->pitches[0];
+		offset += fb->pitches[0];
 		dst += dst_pitch;
 	}
 
@@ -236,15 +239,12 @@ static int drm_fb_xfrm(struct iosys_map *dst,
 	if (!dst_pitch)
 		dst_pitch = default_dst_pitch;
 
-	/* TODO: handle src in I/O memory here */
 	if (dst[0].is_iomem)
 		return __drm_fb_xfrm_toio(dst[0].vaddr_iomem, dst_pitch[0], dst_pixsize[0],
-					  src[0].vaddr, fb, clip, vaddr_cached_hint, state,
-					  xfrm_line);
+					  src, fb, clip, vaddr_cached_hint, state, xfrm_line);
 	else
 		return __drm_fb_xfrm(dst[0].vaddr, dst_pitch[0], dst_pixsize[0],
-				     src[0].vaddr, fb, clip, vaddr_cached_hint, state,
-				     xfrm_line);
+				     src, fb, clip, vaddr_cached_hint, state, xfrm_line);
 }
 
 #define ALIGN_DOWN_PIXELS(end, n, a) \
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

