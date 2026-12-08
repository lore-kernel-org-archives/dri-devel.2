Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8F99606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 19:21:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QhSDKbNm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D020710EA70;
	Tue,  8 Dec 2026 19:21:41 +0000 (UTC)
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com
 [209.85.221.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7B49010E9F1
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 18:44:45 +0000 (UTC)
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-4aa5833c263so135535f8f.2
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 10:44:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796755484; x=1797360284; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=77y4TrRWporKU3jKOyawFyuIUEBqoTUqso5+1PUd0nI=;
 b=QhSDKbNmD6z573GTyaC3IeRpY28k/UDBHq40jySzBJMRCozvbbzoiiak5uj5xPDAiP
 tnw7gzTfVmFqObAI5FyGvY9q5lBxp2nYesfvDDQIZGnDoHHmB14UzakNURsUXjiuRpyW
 /bSvkCtDlNQnlkWrQGmkx9ThLlz23V33NEhbe2sNNmCqdw568TerAl/RbMuA5czSv+T8
 eyaCLyZW2U+LzNWbX00m0mnbxfVyyVCjnAZDwDrHwWvCIutdEKzP+1BRUf1k4NB2rU8F
 WgwJ6/kCnRSmlEP4L2KtJ4o+XmQ5fJMujrGYF+31xrHmKzTYgXg0PwImL6WpjDP6pqJb
 j87A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796755484; x=1797360284;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=77y4TrRWporKU3jKOyawFyuIUEBqoTUqso5+1PUd0nI=;
 b=Mo0CT4mJ0BFUx06CQHweqFHpf9EModo2Clr5gsVjXFb5ebtmCwI6ECjjKUhW5cE2si
 rVJgqZEvh/2a4+kAJnaZnrXtrHiGgN8jJmPnmspICDvK3rhNXDqrzEMEkVkW1oAxwz9j
 fWMifoybfrzP1rQaFjxX2ysI9oKEwPsPO4ir1NpeAEMMQ9tEXVLqV79kTGWulgm89x78
 YQJSxhOUc+LvyZzQ15zr2X73y/5hYn8Z4M0oWvLJw7JxctuL2iEe95TS0LzbiVrGmzUq
 HoPQnO0P915dbU3ubvyw+ddvdZais+DIMgTHGiuuTgI5NoMMXd0SEf7c24OiFbEwydEI
 Q7Sg==
X-Forwarded-Encrypted: i=1;
 AL+hErGMjNO7qOiu5V/kzcAK/h2HIFSowegjKzqaPwhfobv/1qdEzouNgolJ4bAtEpkqriMkpCk92toXp1w=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGbVhZfsVzIznwUobszivHOSLfE0wXECusFhuL45IusJYFMra5r
 iNjzBAEnwHqu1qLiM/Y/MCXM0kvAn1AJywrSXZIpm+YAychOh8/hSxtD
X-Gm-Gg: AZFdTZc7D9pCqmAA6TfZLdLrl06ZxyfGf5axlAIN38hK7YT9Vb8AzNnNFPxvdx8oVKh
 xmH085aQS6Y4kH/DqL5WyLXBEEJfo9oWOvRMMbLW+NcmM5NJd4QekwoOSCzVOZSTjQ3YDMjfmD+
 YTzYb0egVAet/jKz9sczFant3KtBBmNgyJrF+2K0H/wcXqc2Bg/r7quFMU/oYO0GO622+YE2/x1
 caCTnMT7N3R9rswbgIVWYSUpe8d4sCmbQ6xWW2CIA5CtQf1ihWr7b089c9i/78BShuYMxnwY8De
 7tD5bXmlDj7bZqx2Vdr9aFx6OLMTnmd0vQ9KBN6e4uUwbP2zvjc1exg/V64iFwswsbUIvKu6lAk
 VCOx7VM8ugY3Jxy+sWeOA9QbSRoJAtPjOZZj0Wg7y+1aPM67p8o1/01P321dRZ53HdsHjg3RmAW
 f9VIMzahbaykkUurryX1+qjGIWhoS0rE8ISvVjy/MyW9eD6FVprITiu/0LriHKkxRdAbKPMUIP4
 2xftQNp9K/aaa94nBimhYr3k3p13Cwvl+a73hB6f0FoIdfUxw85jKNVj/e7SOPAIgbRWFs0bIm3
 QcnEwi5gL9aHFs77h0zbMBbtNZPuMYFpJuxY9yRRThYDLij9J6mq0xgG0toj5GtC26YGXR50WRJ
 +Hqt29KPwfHzl+MfzQo4Q2AdG3kDpoT32grptxbebwZl8
X-Received: by 2002:a05:6000:2b8f:b0:4a7:1fca:e52e with SMTP id
 ffacd0b85a97d-4e04aa15735mr299691f8f.50.1796755483695; 
 Tue, 08 Dec 2026 10:44:43 -0800 (PST)
Received: from hermes-agent.lan (233.red-83-61-65.dynamicip.rima-tde.net.
 [83.61.65.233]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e0291f1608sm735348f8f.40.2026.12.08.10.44.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 10:44:43 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?=
 <ramonjesusmiranda@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
Subject: [PATCH 1/2] drm/msm/dpu: add COLOR_ENCODING and COLOR_RANGE plane
 properties
Date: Tue,  8 Dec 2026 18:44:37 +0000
Message-ID: <20261208184438.3580083-2-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208184438.3580083-1-ramonjesusmiranda@gmail.com>
References: <20261208184438.3580083-1-ramonjesusmiranda@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 19:21:35 +0000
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

From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>

Planes that can scan out YUV always convert it with the BT.601 limited
range matrix, whatever the content is, and expose no property to say
otherwise. HD video is BT.709, so its colours are slightly off when a
compositor puts a video buffer straight on a plane, and compositors that
check for COLOR_ENCODING before doing so (to avoid exactly that) never
use the plane for video.

Add the standard COLOR_ENCODING (BT.601, BT.709) and COLOR_RANGE (limited,
full) properties to every plane whose format list has a YUV format, and
pick the CSC matrix from them. The defaults are BT.601 and limited range,
so nothing changes for userspace that does not set them.

The new coefficients are the usual YCbCr to RGB matrices rounded to the
S4.9 precision of the hardware, computed the same way that reproduces
the existing BT.601 limited range table.

Tested only on X1E80100 (Surface Pro 11, eDP panel).

This change was written with the help of an AI coding assistant
(Claude); the submitter reviewed and tested it.

Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_util.c | 90 +++++++++++++++++++++
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_util.h |  6 ++
 drivers/gpu/drm/msm/disp/dpu1/dpu_plane.c   | 50 +++++++++---
 3 files changed, 137 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_util.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_util.c
index c7a5f4a0d054..c02084ff5cfb 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_util.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_util.c
@@ -608,6 +608,96 @@ const struct dpu_csc_cfg dpu_csc10_YUV2RGB_601L = {
 	{ 0x00, 0x3ff, 0x00, 0x3ff, 0x00, 0x3ff,},
 };
 
+const struct dpu_csc_cfg dpu_csc_YUV2RGB_601FR = {
+	{
+		/* S15.16 format */
+		0x00010000, 0x00000000, 0x00016700,
+		0x00010000, 0xFFFFA800, 0xFFFF4900,
+		0x00010000, 0x0001C580, 0x00000000,
+	},
+	/* signed bias */
+	{ 0x0, 0xff80, 0xff80,},
+	{ 0x0, 0x0, 0x0,},
+	/* unsigned clamp */
+	{ 0x00, 0xff, 0x00, 0xff, 0x00, 0xff,},
+	{ 0x00, 0xff, 0x00, 0xff, 0x00, 0xff,},
+};
+
+const struct dpu_csc_cfg dpu_csc_YUV2RGB_709L = {
+	{
+		/* S15.16 format */
+		0x00012A00, 0x00000000, 0x0001CB00,
+		0x00012A00, 0xFFFFC980, 0xFFFF7780,
+		0x00012A00, 0x00021D00, 0x00000000,
+	},
+	/* signed bias */
+	{ 0xfff0, 0xff80, 0xff80,},
+	{ 0x0, 0x0, 0x0,},
+	/* unsigned clamp */
+	{ 0x10, 0xeb, 0x10, 0xf0, 0x10, 0xf0,},
+	{ 0x00, 0xff, 0x00, 0xff, 0x00, 0xff,},
+};
+
+const struct dpu_csc_cfg dpu_csc_YUV2RGB_709FR = {
+	{
+		/* S15.16 format */
+		0x00010000, 0x00000000, 0x00019300,
+		0x00010000, 0xFFFFD000, 0xFFFF8800,
+		0x00010000, 0x0001DB00, 0x00000000,
+	},
+	/* signed bias */
+	{ 0x0, 0xff80, 0xff80,},
+	{ 0x0, 0x0, 0x0,},
+	/* unsigned clamp */
+	{ 0x00, 0xff, 0x00, 0xff, 0x00, 0xff,},
+	{ 0x00, 0xff, 0x00, 0xff, 0x00, 0xff,},
+};
+
+const struct dpu_csc_cfg dpu_csc10_YUV2RGB_601FR = {
+	{
+		/* S15.16 format */
+		0x00010000, 0x00000000, 0x00016700,
+		0x00010000, 0xFFFFA800, 0xFFFF4900,
+		0x00010000, 0x0001C580, 0x00000000,
+	},
+	/* signed bias */
+	{ 0x0, 0xfe00, 0xfe00,},
+	{ 0x0, 0x0, 0x0,},
+	/* unsigned clamp */
+	{ 0x00, 0x3ff, 0x00, 0x3ff, 0x00, 0x3ff,},
+	{ 0x00, 0x3ff, 0x00, 0x3ff, 0x00, 0x3ff,},
+};
+
+const struct dpu_csc_cfg dpu_csc10_YUV2RGB_709L = {
+	{
+		/* S15.16 format */
+		0x00012A00, 0x00000000, 0x0001CB00,
+		0x00012A00, 0xFFFFC980, 0xFFFF7780,
+		0x00012A00, 0x00021D00, 0x00000000,
+	},
+	/* signed bias */
+	{ 0xffc0, 0xfe00, 0xfe00,},
+	{ 0x0, 0x0, 0x0,},
+	/* unsigned clamp */
+	{ 0x40, 0x3ac, 0x40, 0x3c0, 0x40, 0x3c0,},
+	{ 0x00, 0x3ff, 0x00, 0x3ff, 0x00, 0x3ff,},
+};
+
+const struct dpu_csc_cfg dpu_csc10_YUV2RGB_709FR = {
+	{
+		/* S15.16 format */
+		0x00010000, 0x00000000, 0x00019300,
+		0x00010000, 0xFFFFD000, 0xFFFF8800,
+		0x00010000, 0x0001DB00, 0x00000000,
+	},
+	/* signed bias */
+	{ 0x0, 0xfe00, 0xfe00,},
+	{ 0x0, 0x0, 0x0,},
+	/* unsigned clamp */
+	{ 0x00, 0x3ff, 0x00, 0x3ff, 0x00, 0x3ff,},
+	{ 0x00, 0x3ff, 0x00, 0x3ff, 0x00, 0x3ff,},
+};
+
 const struct dpu_csc_cfg dpu_csc10_rgb2yuv_601l = {
 	{
 		TO_S15D16(0x0083), TO_S15D16(0x0102), TO_S15D16(0x0032),
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_util.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_util.h
index 628befc65ce3..042163f9e59f 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_util.h
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_util.h
@@ -29,7 +29,13 @@
 	((uint32_t)((MS_TICKS_IN_SEC * XO_CLK_RATE)/(MDP_TICK_COUNT * fps)))
 
 extern const struct dpu_csc_cfg dpu_csc_YUV2RGB_601L;
+extern const struct dpu_csc_cfg dpu_csc_YUV2RGB_601FR;
+extern const struct dpu_csc_cfg dpu_csc_YUV2RGB_709L;
+extern const struct dpu_csc_cfg dpu_csc_YUV2RGB_709FR;
 extern const struct dpu_csc_cfg dpu_csc10_YUV2RGB_601L;
+extern const struct dpu_csc_cfg dpu_csc10_YUV2RGB_601FR;
+extern const struct dpu_csc_cfg dpu_csc10_YUV2RGB_709L;
+extern const struct dpu_csc_cfg dpu_csc10_YUV2RGB_709FR;
 extern const struct dpu_csc_cfg dpu_csc10_rgb2yuv_601l;
 
 /*
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_plane.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_plane.c
index bd510be1ddce..6ba87d6dc92e 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_plane.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_plane.c
@@ -13,7 +13,9 @@
 #include <drm/drm_atomic.h>
 #include <drm/drm_atomic_uapi.h>
 #include <drm/drm_blend.h>
+#include <drm/drm_color_mgmt.h>
 #include <drm/drm_damage_helper.h>
+#include <drm/drm_fourcc.h>
 #include <drm/drm_framebuffer.h>
 #include <drm/drm_gem_atomic_helper.h>
 
@@ -511,19 +513,30 @@ static void _dpu_plane_setup_pixel_ext(struct dpu_hw_scaler3_cfg *scale_cfg,
 }
 
 static const struct dpu_csc_cfg *_dpu_plane_get_csc(struct dpu_sw_pipe *pipe,
-						    const struct msm_format *fmt)
+						    const struct msm_format *fmt,
+						    const struct drm_plane_state *state)
 {
-	const struct dpu_csc_cfg *csc_ptr;
+	bool csc10, full;
 
 	if (!MSM_FORMAT_IS_YUV(fmt))
 		return NULL;
 
-	if (BIT(DPU_SSPP_CSC_10BIT) & pipe->sspp->cap->features)
-		csc_ptr = &dpu_csc10_YUV2RGB_601L;
-	else
-		csc_ptr = &dpu_csc_YUV2RGB_601L;
+	csc10 = test_bit(DPU_SSPP_CSC_10BIT, &pipe->sspp->cap->features);
+	full = state->color_range == DRM_COLOR_YCBCR_FULL_RANGE;
 
-	return csc_ptr;
+	/* COLOR_ENCODING and COLOR_RANGE default to BT.601 limited range */
+	if (state->color_encoding == DRM_COLOR_YCBCR_BT709) {
+		if (full)
+			return csc10 ? &dpu_csc10_YUV2RGB_709FR :
+				       &dpu_csc_YUV2RGB_709FR;
+
+		return csc10 ? &dpu_csc10_YUV2RGB_709L : &dpu_csc_YUV2RGB_709L;
+	}
+
+	if (full)
+		return csc10 ? &dpu_csc10_YUV2RGB_601FR : &dpu_csc_YUV2RGB_601FR;
+
+	return csc10 ? &dpu_csc10_YUV2RGB_601L : &dpu_csc_YUV2RGB_601L;
 }
 
 static void _dpu_plane_setup_scaler(struct dpu_sw_pipe *pipe,
@@ -1400,7 +1413,7 @@ static void dpu_plane_flush_csc(struct dpu_plane *pdpu, struct dpu_sw_pipe *pipe
 	if (!pipe->sspp || !pipe->sspp->ops.setup_csc)
 		return;
 
-	csc_ptr = _dpu_plane_get_csc(pipe, format);
+	csc_ptr = _dpu_plane_get_csc(pipe, format, pdpu->base.state);
 	if (!csc_ptr)
 		return;
 
@@ -1837,7 +1850,7 @@ static struct drm_plane *dpu_plane_init_common(struct drm_device *dev,
 	struct msm_drm_private *priv = dev->dev_private;
 	struct dpu_kms *kms = to_dpu_kms(priv->kms);
 	uint32_t supported_rotations;
-	int ret;
+	int ret, i;
 
 	pdpu = drmm_universal_plane_alloc(dev, struct dpu_plane, base,
 				0xff, &dpu_plane_funcs,
@@ -1872,6 +1885,25 @@ static struct drm_plane *dpu_plane_init_common(struct drm_device *dev,
 
 	drm_plane_enable_fb_damage_clips(plane);
 
+	for (i = 0; i < num_formats; i++) {
+		const struct drm_format_info *info = drm_format_info(format_list[i]);
+
+		if (!info || !info->is_yuv)
+			continue;
+
+		/* the default is what the driver has always programmed */
+		ret = drm_plane_create_color_properties(plane,
+							BIT(DRM_COLOR_YCBCR_BT601) |
+							BIT(DRM_COLOR_YCBCR_BT709),
+							BIT(DRM_COLOR_YCBCR_LIMITED_RANGE) |
+							BIT(DRM_COLOR_YCBCR_FULL_RANGE),
+							DRM_COLOR_YCBCR_BT601,
+							DRM_COLOR_YCBCR_LIMITED_RANGE);
+		if (ret)
+			DPU_ERROR("failed to install color properties, rc = %d\n", ret);
+		break;
+	}
+
 	DPU_DEBUG("%s created for pipe:%u id:%u\n", plane->name,
 					pipe, plane->base.id);
 	return plane;
-- 
2.43.0

