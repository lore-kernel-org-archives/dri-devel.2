Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92A44606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 07:10:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=airkyi.com header.i=@airkyi.com header.a=rsa-sha256 header.s=altu2504 header.b=j48PkP+k
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C5D9A10EA54;
	Tue, 29 Dec 2026 07:10:32 +0000 (UTC)
Received: from bg5.exmail.qq.com (bg5.exmail.qq.com [43.154.209.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E437810EF2D
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 07:10:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=airkyi.com;
 s=altu2504; t=1798528188;
 bh=Zf27OMv0swss4YDftPSi3h1DSQMhiVYxo1B1abdiscY=;
 h=From:Date:Subject:MIME-Version:Message-Id:To;
 b=j48PkP+khE9RvfpgXJ6Wptvose0OkeZ8v+DLzHDaWqgHyitiETmAgdBbcpA21+nld
 v8m7P2ZdiqJhq0iv9ZL5jwKEvcPbDpc4prS2zV5UGOWn1Sm7G5EN4Bcna7p8KN3Ja3
 K8BR1APIIvjv/7sPD5bZCSO2ivJGr/G4zuT+n/6E=
X-QQ-mid: esmtpsz18t1798528186t0c88debe
X-QQ-Originating-IP: WaayGEhBGmIntKP8ob1g8umqGqeC7b5QxUw+ZhwALuQ=
Received: from [127.0.1.1] ( [58.22.7.114]) by bizesmtp.qq.com (ESMTP) with 
 id ; Tue, 29 Dec 2026 15:09:45 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 10278410176256502731
From: Chaoyi Chen <kernel@airkyi.com>
Date: Tue, 29 Dec 2026 15:09:34 +0800
Subject: [PATCH 2/2] drm/rockchip: vop2: Add support for RFBC on RK3576
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-vop-rfbc-v1-2-ac9acbfbecc5@rock-chips.com>
References: <20261229-vop-rfbc-v1-0-ac9acbfbecc5@rock-chips.com>
In-Reply-To: <20261229-vop-rfbc-v1-0-ac9acbfbecc5@rock-chips.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Heiko Stuebner <heiko@sntech.de>, Sandy Huang <hjc@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>, Andy Yan <andyshrk@163.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 Chaoyi Chen <chaoyi.chen@rock-chips.com>
X-Mailer: b4 0.16.0
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:airkyi.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: N13olRN0jpmH4WfpXNxbAz4ZT9Rfp6ajvdjsv0PrBwb4knixnwZxLmuJ
 ipuMmSlf0A04kjFvR9avThnBSoMRt9uF4HCFp+/iILdtKOQCh6oO7w3vhpk4top08Po1/SD
 sWO1wSnjWhjHTFDvao4o4nUTTUVEdR/LqmWkop7QC0ZYPgYXnAR+6bhnrqGElzVZVrGsE1K
 ayUcHwVsIH2tn57aYPjzU2G87Wvi1780a2nXuyCUSNXcriHnn60IiCyAkfY0xiAZWSLX+sJ
 /631V+pGGo5XoCPOOB1fw4nRVJTDCB/pGXYAkvlz957U3HEI7I8OB4ufDkNTlvOqDcmDJJG
 sedJbGMhEVS52qusIKHYqq3hw2j8S5N0uQeElfFbE36rxw/sevA+KG9dGdXryWMzyXTmQ1I
 2UeHHEzWbar4bWExEUvK1HQdiGXNH1EOtuk1ARyRUFMzSI8InBYDP79csc3+5PwPRBpYufQ
 YjCpBo7Q/yVYrUUNQYsQgx+mMymbf4tbkhmTS9CMKwQ6Lk6ItGtg+PZENMHAMoOdsUn/v1V
 pXhnMI6TfsK3VM69pMir+um/SAbt+9b8szumsZMkq1zHQJ3TCeKgrZ0b4cPgsLvnbXwfhqX
 n5hUxptGZBHqpIuC48irqvDSLEOqY4DyAt+yGCHwzjoz6pww6Xw2va0spHPAWwTjfUnNWxK
 bDZk0DtSGiQnZt4Tl3jYU0xLNVLXZdAodM6HPT2wy52JtnxZdzRG362i8z11VoqEuLpi0sb
 wlVXJJgE38CJ4lj7sa2ZUbp0XS1K4WY9OiDI9G9/Ptfg0OSobfBFc65JhQ2SMVxasyN0HmA
 /ws12APmixEMYdTQA+QEVKPXbRAO0s2FwK2TZxlNPb6MduF4XqO4xxV/3H4q2JnXiVlBVdJ
 femIW0GjRbchO09OTJqLy6a07rfggSJ/y2uwMv2IPJNHwiTlEqKs4lrofdC8jjjTZebdRHS
 tcVH7fsTpCcVusfaSfZ51ixi5dxzW81pUrUG7vEfdA+NDPJ2FuAZkNLeP
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
X-QQ-RECHKSPAM: 0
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chaoyi Chen <chaoyi.chen@rock-chips.com>

Add support for RFBC compressed buffers on RK3576 VOP2 Cluster
windows.

Supported formats are single-plane 8-bit and 10-bit YCbCr 4:4:4,
4:2:2 and 4:2:0.

Signed-off-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
---
 drivers/gpu/drm/rockchip/rockchip_drm_vop2.c | 96 ++++++++++++++++++++++++----
 drivers/gpu/drm/rockchip/rockchip_vop2_reg.c |  9 ++-
 2 files changed, 93 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
index 76d151b8bc52..82205f630b34 100644
--- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
+++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
@@ -203,8 +203,10 @@ static enum vop2_data_format vop2_convert_format(u32 format)
 		return VOP2_FMT_YUV422SP_10;
 	case DRM_FORMAT_NV24:
 	case DRM_FORMAT_NV42:
+	case DRM_FORMAT_VUY888:
 		return VOP2_FMT_YUV444SP;
 	case DRM_FORMAT_NV30:
+	case DRM_FORMAT_VUY101010:
 		return VOP2_FMT_YUV444SP_10;
 	case DRM_FORMAT_YUYV:
 	case DRM_FORMAT_YVYU:
@@ -225,6 +227,7 @@ static enum vop2_afbc_format vop2_convert_afbc_format(u32 format)
 	case DRM_FORMAT_ARGB2101010:
 	case DRM_FORMAT_XBGR2101010:
 	case DRM_FORMAT_ABGR2101010:
+	case DRM_FORMAT_VUY101010:
 		return VOP2_AFBC_FMT_ARGB2101010;
 	case DRM_FORMAT_XRGB8888:
 	case DRM_FORMAT_ARGB8888:
@@ -233,6 +236,7 @@ static enum vop2_afbc_format vop2_convert_afbc_format(u32 format)
 		return VOP2_AFBC_FMT_ARGB8888;
 	case DRM_FORMAT_RGB888:
 	case DRM_FORMAT_BGR888:
+	case DRM_FORMAT_VUY888:
 		return VOP2_AFBC_FMT_RGB888;
 	case DRM_FORMAT_RGB565:
 	case DRM_FORMAT_BGR565:
@@ -283,6 +287,32 @@ static bool vop2_afbc_uv_swap(u32 format)
 	}
 }
 
+static bool vop2_afbc_rb_swap(u32 format)
+{
+	switch (format) {
+	case DRM_FORMAT_VUY888:
+	case DRM_FORMAT_VUY101010:
+		return true;
+	default:
+		return false;
+	}
+}
+
+static bool vop2_is_rfbc_format(u32 format)
+{
+	switch (format) {
+	case DRM_FORMAT_YUV420_8BIT:
+	case DRM_FORMAT_YUV420_10BIT:
+	case DRM_FORMAT_YUYV:
+	case DRM_FORMAT_Y210:
+	case DRM_FORMAT_VUY888:
+	case DRM_FORMAT_VUY101010:
+		return true;
+	default:
+		return false;
+	}
+}
+
 static bool vop2_win_uv_swap(u32 format)
 {
 	switch (format) {
@@ -396,13 +426,21 @@ static bool rockchip_vop2_mod_supported(struct drm_plane *plane, u32 format,
 		return false;
 	}
 
+	if (vop2->version == VOP_VERSION_RK3576 && vop2_is_rfbc_format(format) &&
+	    modifier != DRM_FORMAT_MOD_ROCKCHIP_RFBC)
+		return false;
+
 	/* Linear is otherwise supported everywhere */
 	if (modifier == DRM_FORMAT_MOD_LINEAR)
 		return true;
 
 	/* Not all format+modifier combinations are allowable */
-	if (vop2_convert_afbc_format(format) == VOP2_AFBC_FMT_INVALID)
+	if (modifier == DRM_FORMAT_MOD_ROCKCHIP_RFBC) {
+		if (!vop2_is_rfbc_format(format))
+			return false;
+	} else if (vop2_convert_afbc_format(format) == VOP2_AFBC_FMT_INVALID) {
 		return false;
+	}
 
 	/* Different windows have different format/modifier support */
 	for (i = 0; i < plane->modifier_count; i++) {
@@ -419,12 +457,16 @@ static bool rockchip_vop2_mod_supported(struct drm_plane *plane, u32 format,
  */
 static bool vop2_half_block_enable(struct drm_plane_state *pstate)
 {
-	if (pstate->rotation & (DRM_MODE_ROTATE_270 | DRM_MODE_ROTATE_90))
+	if (pstate->rotation & (DRM_MODE_ROTATE_270 | DRM_MODE_ROTATE_90) ||
+	    pstate->fb->modifier == DRM_FORMAT_MOD_ROCKCHIP_RFBC)
 		return false;
 	else
 		return true;
 }
 
+#define TRANSFORM_XOFFSET GENMASK(7, 0)
+#define TRANSFORM_YOFFSET GENMASK(23, 16)
+
 static u32 vop2_afbc_transform_offset(struct drm_plane_state *pstate,
 				      bool afbc_half_block_en)
 {
@@ -442,6 +484,25 @@ static u32 vop2_afbc_transform_offset(struct drm_plane_state *pstate,
 	u8 tx, ty;
 	u8 bottom_crop_line_num = 0;
 
+	if (fb->modifier == DRM_FORMAT_MOD_ROCKCHIP_RFBC) {
+		u32 block_w = 64;
+		u32 block_h = 4;
+		u32 vir_height = ALIGN(fb->height, block_h);
+
+		if (pstate->rotation & DRM_MODE_REFLECT_X)
+			tx = ALIGN(act_xoffset + width, block_w) - act_xoffset - width;
+		else
+			tx = act_xoffset % block_w;
+
+		if (pstate->rotation & DRM_MODE_REFLECT_Y)
+			ty = (vir_height - act_yoffset - height) % block_h;
+		else
+			ty = act_yoffset % block_h;
+
+		return FIELD_PREP(TRANSFORM_XOFFSET, tx) |
+			FIELD_PREP(TRANSFORM_YOFFSET, ty);
+	}
+
 	/* 16 pixel align */
 	if (height & 0xf)
 		align16_crop = 16 - (height & 0xf);
@@ -494,8 +555,6 @@ static u32 vop2_afbc_transform_offset(struct drm_plane_state *pstate,
 	if (afbc_half_block_en)
 		ty &= 0x7f;
 
-#define TRANSFORM_XOFFSET GENMASK(7, 0)
-#define TRANSFORM_YOFFSET GENMASK(23, 16)
 	return FIELD_PREP(TRANSFORM_XOFFSET, tx) |
 		FIELD_PREP(TRANSFORM_YOFFSET, ty);
 }
@@ -1325,6 +1384,7 @@ static void vop2_plane_atomic_update(struct drm_plane *plane,
 	unsigned long offset;
 	bool half_block_en;
 	bool afbc_en;
+	bool rfbc_en;
 	dma_addr_t yrgb_mst;
 	dma_addr_t uv_mst;
 
@@ -1343,13 +1403,14 @@ static void vop2_plane_atomic_update(struct drm_plane *plane,
 	}
 
 	afbc_en = drm_is_afbc(fb->modifier);
+	rfbc_en = fb->modifier == DRM_FORMAT_MOD_ROCKCHIP_RFBC;
 
 	offset = (src->x1 >> 16) * fb->format->cpp[0];
 
 	/*
 	 * AFBC HDR_PTR must set to the zero offset of the framebuffer.
 	 */
-	if (afbc_en)
+	if (afbc_en || rfbc_en)
 		offset = 0;
 	else if (pstate->rotation & DRM_MODE_REFLECT_Y)
 		offset += ((src->y2 >> 16) - 1) * fb->pitches[0];
@@ -1366,7 +1427,7 @@ static void vop2_plane_atomic_update(struct drm_plane *plane,
 		offset = (src->x1 >> 16) * fb->format->cpp[1] / hsub;
 		offset += (src->y1 >> 16) * fb->pitches[1] / vsub;
 
-		if ((pstate->rotation & DRM_MODE_REFLECT_Y) && !afbc_en)
+		if ((pstate->rotation & DRM_MODE_REFLECT_Y) && !afbc_en && !rfbc_en)
 			offset += fb->pitches[1] * ((pstate->src_h >> 16) - 2) / vsub;
 
 		rk_obj = to_rockchip_obj(fb->obj[0]);
@@ -1401,7 +1462,7 @@ static void vop2_plane_atomic_update(struct drm_plane *plane,
 		vp->id, win->data->name, src_w, src_h, dsp_w, dsp_h,
 		dest->x1, dest->y1,
 		&fb->format->format,
-		afbc_en ? "AFBC" : "", &yrgb_mst);
+		afbc_en ? "AFBC" : rfbc_en ? "RFBC" : "", &yrgb_mst);
 
 	if (vop2->version > VOP_VERSION_RK3568) {
 		vop2_win_write(win, VOP2_WIN_AXI_BUS_ID, win->data->axi_bus_id);
@@ -1415,11 +1476,14 @@ static void vop2_plane_atomic_update(struct drm_plane *plane,
 	if (vop2_cluster_window(win))
 		vop2_win_write(win, VOP2_WIN_AFBC_HALF_BLOCK_EN, half_block_en);
 
-	if (afbc_en) {
+	if (afbc_en || rfbc_en) {
 		u32 stride, block_w;
 
-		/* the afbc superblock is 16 x 16 or 32 x 8 */
-		block_w = fb->modifier & AFBC_FORMAT_MOD_BLOCK_SIZE_32x8 ? 32 : 16;
+		/* the afbc superblock is 16 x 16 or 32 x 8, rfbc is 64 x 4 */
+		if (rfbc_en)
+			block_w = 64;
+		else
+			block_w = fb->modifier & AFBC_FORMAT_MOD_BLOCK_SIZE_32x8 ? 32 : 16;
 
 		afbc_format = vop2_convert_afbc_format(fb->format->format);
 
@@ -1454,6 +1518,8 @@ static void vop2_plane_atomic_update(struct drm_plane *plane,
 		if (vop2_cluster_window(win))
 			vop2_win_write(win, VOP2_WIN_AFBC_ENABLE, 1);
 		vop2_win_write(win, VOP2_WIN_AFBC_FORMAT, afbc_format);
+		rb_swap = vop2_afbc_rb_swap(fb->format->format);
+		vop2_win_write(win, VOP2_WIN_AFBC_RB_SWAP, rb_swap);
 		vop2_win_write(win, VOP2_WIN_AFBC_UV_SWAP, uv_swap);
 		/*
 		 * On rk3566/8, this bit is auto gating enable,
@@ -1482,7 +1548,15 @@ static void vop2_plane_atomic_update(struct drm_plane *plane,
 		vop2_win_write(win, VOP2_WIN_AFBC_HDR_PTR, yrgb_mst);
 		vop2_win_write(win, VOP2_WIN_AFBC_PIC_SIZE, act_info);
 		vop2_win_write(win, VOP2_WIN_TRANSFORM_OFFSET, transform_offset);
-		vop2_win_write(win, VOP2_WIN_AFBC_PIC_OFFSET, ((src->x1 >> 16) | src->y1));
+		if (rfbc_en) {
+			u32 yoffset = ymirror ? (src->y2 >> 16) - 1 : src->y1 >> 16;
+
+			vop2_win_write(win, VOP2_WIN_AFBC_PIC_OFFSET,
+				       (src->x1 >> 16) | (yoffset << 16));
+		} else {
+			vop2_win_write(win, VOP2_WIN_AFBC_PIC_OFFSET,
+				       ((src->x1 >> 16) | src->y1));
+		}
 		vop2_win_write(win, VOP2_WIN_AFBC_DSP_OFFSET, (dest->x1 | (dest->y1 << 16)));
 		vop2_win_write(win, VOP2_WIN_AFBC_PIC_VIR_WIDTH, stride);
 		vop2_win_write(win, VOP2_WIN_AFBC_TILE_NUM, afbc_tile_num);
diff --git a/drivers/gpu/drm/rockchip/rockchip_vop2_reg.c b/drivers/gpu/drm/rockchip/rockchip_vop2_reg.c
index c44648e1bc0d..a50a9df0707a 100644
--- a/drivers/gpu/drm/rockchip/rockchip_vop2_reg.c
+++ b/drivers/gpu/drm/rockchip/rockchip_vop2_reg.c
@@ -100,6 +100,12 @@ static const uint32_t formats_rk3576_cluster[] = {
 	DRM_FORMAT_NV15, /* yuv420_10bit linear mode, 2 plane, no padding */
 	DRM_FORMAT_NV20, /* yuv422_10bit linear mode, 2 plane, no padding */
 	DRM_FORMAT_NV30, /* yuv444_10bit linear mode, 2 plane, no padding */
+	DRM_FORMAT_YUV420_8BIT, /* yuv420_8bit non-Linear mode only */
+	DRM_FORMAT_YUV420_10BIT, /* yuv420_10bit non-Linear mode only */
+	DRM_FORMAT_YUYV, /* yuv422_8bit non-Linear mode only */
+	DRM_FORMAT_Y210, /* yuv422_10bit non-Linear mode only */
+	DRM_FORMAT_VUY888, /* yuv444_8bit non-Linear mode only */
+	DRM_FORMAT_VUY101010, /* yuv444_10bit non-Linear mode only */
 };
 
 static const uint32_t formats_esmart[] = {
@@ -236,7 +242,7 @@ static const uint64_t format_modifiers_afbc[] = {
 	DRM_FORMAT_MOD_INVALID,
 };
 
-/* used from rk3576, afbc 32*8 half mode */
+/* used from rk3576, afbc 32*8 half mode and rfbc 64x4 */
 static const uint64_t format_modifiers_rk3576_afbc[] = {
 	DRM_FORMAT_MOD_ARM_AFBC(AFBC_FORMAT_MOD_BLOCK_SIZE_32x8 |
 				AFBC_FORMAT_MOD_SPLIT),
@@ -274,6 +280,7 @@ static const uint64_t format_modifiers_rk3576_afbc[] = {
 				AFBC_FORMAT_MOD_YTR |
 				AFBC_FORMAT_MOD_SPARSE |
 				AFBC_FORMAT_MOD_SPLIT),
+	DRM_FORMAT_MOD_ROCKCHIP_RFBC,
 	DRM_FORMAT_MOD_LINEAR,
 	DRM_FORMAT_MOD_INVALID,
 };

-- 
2.53.0

