Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42FBD606A332
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 13:48:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ll3Z9wn7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 39C3410F1FE;
	Fri, 18 Dec 2026 13:48:16 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9E7BA10F1FD
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 13:48:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 806D345A7A;
 Fri, 18 Dec 2026 13:48:08 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797601688;
 b=TK5+5jEwihPCQ+X2IOs5XcQcFwhUXduc2pO91A2CtdvbMsk2/OOoSFK6SCbqILKmkafv
 n5cdPW2duB4bAdSVkOB4io85qhcgAiYNzN4l0C2y9kroTURE2pYfm+cWK+YfiliyDz1pu
 ruEXymMO8dp6SvJ2Q5kqgkEtohuHejheAzQK21Ere2wqgErZGwa2qwD0uvc9bCOwRlHEw
 TbNUtWzT7VWa83PpzMZapp2qn4R9fU+B7L53va1O/hPIhLtn0zv+UF7I8kQqJkPKi4i5C
 yoZOdBL3xsVTlIVc7neq3UC3WLQAuW931N9XLJ4cQY5a0vXIHySzb/lx8Ydan7Ren5A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797601688;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=Ta/xf2JPf4b7G0ji8hmyQ9zMHM1mkWBzzloRZGydElE=;
 b=Hx8chnofpdTuRveXKWOs/DWofNPAJfYGuxKDYcloLWOCbVrViueRqI8fYMW8yJXh89JW
 oo7YKsScgxfCZJJ1Bled7CA8B0hL9EqQ4VKtaNDa2LQ3qaJPrib3+jaswtOi2zq50Etbh
 MLmz4dhpS7i+tPauFphBDHDzs6+1o903JO9FbB8WrMsAA1hx7EqL3oPA9GzZgdkkrFHr9
 6/rGyy/zYoM9wcC/jSOf8bckHOVL+zt4dGrCAsL0274iL2jXVXG5zH4S40eT9g2Ft9A7B
 sugtVfRjokmL6G1V/aYj6DKiJA0QPgi52dwuFJF7Z243MmjOllGXN+XVprEULEWnCVQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 5858F1F00AEE;
 Fri, 18 Dec 2026 13:48:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797601688;
 bh=Ta/xf2JPf4b7G0ji8hmyQ9zMHM1mkWBzzloRZGydElE=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=ll3Z9wn7KMImVEMlMpPL+3to+t/2aWe0SauVYZwlQbrc3ox/m/rjp6qz6Oksg0cqW
 iXLh6/AL9F7+DJbtA+KZb/GIDw/bll3BZ9NR5V2BT1wSK8GzthhHN01/GfVu0S1WSt
 7ut2VgJTuIjmvQWe54E6cUkYRwFi4ZViLfc4jblWURRwXMAQwIoeEUmdJ50LyUVvoh
 FwYbq19BBOoB9ZXDypoq3rvGd8dKagTtXP1saxX6/kCkWdFD+Upthx6ZgqeA/rAlrv
 OI1VuClEjtrwTOvKPCQtdK/roWwtkwSbeG6fLtuOBZIhSvCtsTbbqw7U9KP2PaJvAU
 R7MufZLv+VueQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id A804F5532D;
 Fri, 18 Dec 2026 13:47:59 +0000 (UTC)
From: Ao Xu via B4 Relay <devnull+ao.xu.amlogic.com@kernel.org>
Date: Fri, 18 Dec 2026 13:48:02 +0000
Subject: [PATCH 11/20] drm/meson: add OSD AFBC block
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261218-meson-vpu-pipeline-v1-11-f693ed1dc1d9@amlogic.com>
References: <20261218-meson-vpu-pipeline-v1-0-f693ed1dc1d9@amlogic.com>
In-Reply-To: <20261218-meson-vpu-pipeline-v1-0-f693ed1dc1d9@amlogic.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Ao Xu <ao.xu@amlogic.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797601674; l=14483;
 i=ao.xu@amlogic.com; s=20261218; h=from:subject:message-id;
 bh=uW8UnUWHy5lQgUhw8SUe5mnJ+F52vpT/Rzw5zmTLxAQ=;
 b=3LRDrxRtM6zLs7XjbYhH1+D+57i+yc6CoMGKd5r24Trp4DIdtqhfIpoMGYDG+7pUFUz70h39Z
 +azt2Ecsu9BAiojXkKQqE9aIzCxYiRIM1Fk4CMVMBQKbLJ2MMFCIA2B
X-Developer-Key: i=ao.xu@amlogic.com; a=ed25519;
 pk=duGfCOpxaKU6Z7ie8DKxuMHm87VSiFTXpNSxnh6xZbQ=
X-Endpoint-Received: by B4 Relay for ao.xu@amlogic.com/20261218 with
 auth_id=1920
X-Original-From: Ao Xu <ao.xu@amlogic.com>
Content-Transfer-Encoding: 7bit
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
Reply-To: ao.xu@amlogic.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ao Xu <ao.xu@amlogic.com>

Introduce the OSD AFBC decoder block.

Move the GXM and G12A AFBC initialization, format configuration and
hardware control operations into a dedicated block.

Keep SoC-specific AFBC implementations behind a common block
operation interface.

Signed-off-by: Ao Xu <ao.xu@amlogic.com>
---
 drivers/gpu/drm/meson/blocks/meson_osd_afbc.c | 426 ++++++++++++++++++++++++++
 1 file changed, 426 insertions(+)

diff --git a/drivers/gpu/drm/meson/blocks/meson_osd_afbc.c b/drivers/gpu/drm/meson/blocks/meson_osd_afbc.c
new file mode 100644
index 000000000000..4d6fc4e5a048
--- /dev/null
+++ b/drivers/gpu/drm/meson/blocks/meson_osd_afbc.c
@@ -0,0 +1,426 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+#include <linux/array_size.h>
+#include <linux/soc/amlogic/meson-canvas.h>
+
+#include <drm/drm_framebuffer.h>
+#include <drm/drm_fb_dma_helper.h>
+#include <drm/drm_gem_atomic_helper.h>
+#include <drm/drm_gem_dma_helper.h>
+#include <drm/drm_print.h>
+
+#include "meson_block_common.h"
+
+static int meson_gxm_afbcd_pixel_fmt(u64 modifier, uint32_t format)
+{
+	switch (format) {
+	case DRM_FORMAT_XBGR8888:
+	case DRM_FORMAT_ABGR8888:
+		return OSD1_AFBCD_RGB32;
+	/* TOFIX support mode formats */
+	default:
+		DRM_DEBUG("unsupported afbc format[%08x]\n", format);
+		return -EINVAL;
+	}
+}
+
+static void gxm_osd_afbc_init(struct meson_vpu_block *block,
+			      struct meson_vpu_pipeline *pipe)
+{
+	meson_rdma_write_register(pipe->rdma_handle, OSD1_AFBCD_ENABLE, 0);
+}
+
+static void gxm_osd_afbc_enable(struct meson_vpu_block *block,
+				struct meson_vpu_pipeline_state *pipe_st)
+{
+	struct meson_rdma_channel *channel;
+	struct meson_vpu_plane_info *plane_info = &pipe_st->plane_info[0];
+	struct drm_framebuffer *fb = plane_info->fb;
+
+	if (!plane_info->enable || !fb ||
+	    !(fb->modifier & DRM_FORMAT_MOD_ARM_AFBC(MESON_MOD_AFBC_VALID_BITS)))
+		return;
+
+	channel = pipe_st->pipeline->rdma_handle;
+
+	meson_rdma_write_register(channel, OSD1_AFBCD_ENABLE,
+				  FIELD_PREP(OSD1_AFBCD_ID_FIFO_THRD, 0x40) |
+				  OSD1_AFBCD_DEC_ENABLE);
+}
+
+static void gxm_osd_afbc_disable(struct meson_vpu_block *block,
+				 struct meson_vpu_pipeline_state *pipe_st)
+{
+	struct meson_rdma_channel *channel;
+
+	channel = pipe_st->pipeline->rdma_handle;
+
+	/* disable_osd1_afbc start */
+	/* Disable AFBCD path for OSD1 */
+	meson_rdma_write_register(channel, OSD1_AFBCD_ENABLE, 0);
+}
+
+static void gxm_osd_afbc_setup(struct meson_vpu_block *block,
+			       struct meson_vpu_pipeline_state *pipe_st)
+{
+	u32 conv_lbuf_len, mode;
+	struct meson_rdma_channel *channel;
+	struct meson_vpu_plane_info *plane_info = &pipe_st->plane_info[0];
+	struct drm_framebuffer *fb = plane_info->fb;
+
+	if (!(fb->modifier & DRM_FORMAT_MOD_ARM_AFBC(MESON_MOD_AFBC_VALID_BITS))
+	    || !plane_info->enable)
+		return;
+
+	mode = FIELD_PREP(OSD1_AFBCD_MIF_URGENT, 3) |
+		   FIELD_PREP(OSD1_AFBCD_HOLD_LINE_NUM, 4) |
+		   FIELD_PREP(OSD1_AFBCD_RGBA_EXCHAN_CTRL, 0x34) |
+		   meson_gxm_afbcd_pixel_fmt(fb->modifier,
+					     fb->format->format);
+	if (fb->modifier & AFBC_FORMAT_MOD_SPARSE)
+		mode |= OSD1_AFBCD_HREG_HALF_BLOCK;
+
+	if (fb->modifier & AFBC_FORMAT_MOD_SPLIT)
+		mode |= OSD1_AFBCD_HREG_BLOCK_SPLIT;
+
+	channel = pipe_st->pipeline->rdma_handle;
+
+	/* Enable Mali AFBC Unpack */
+	meson_rdma_write_register(channel, OSD1_AFBCD_MODE, mode);
+	meson_rdma_write_register(channel, OSD1_AFBCD_SIZE_IN,
+				FIELD_PREP(OSD1_AFBCD_HREG_VSIZE_IN,
+				  fb->width) |
+				FIELD_PREP(OSD1_AFBCD_HREG_HSIZE_IN,
+				  fb->height));
+	meson_rdma_write_register(channel,
+				  OSD1_AFBCD_HDR_PTR,
+				  plane_info->phy_addr >> 4);
+	meson_rdma_write_register(channel,
+				  OSD1_AFBCD_FRAME_PTR,
+				  plane_info->phy_addr >> 4);
+	meson_rdma_write_register(channel,
+				  OSD1_AFBCD_CHROMA_PTR,
+				  (0xe4 << 24) | (plane_info->phy_addr & 0xffffff));
+	if (fb->width <= 128)
+		conv_lbuf_len = 32;
+	else if (fb->width <= 256)
+		conv_lbuf_len = 64;
+	else if (fb->width <= 512)
+		conv_lbuf_len = 128;
+	else if (fb->width <= 1024)
+		conv_lbuf_len = 256;
+	else if (fb->width <= 2048)
+		conv_lbuf_len = 512;
+	else
+		conv_lbuf_len = 1024;
+	meson_rdma_write_register(channel,
+				  OSD1_AFBCD_CONV_CTRL,
+				  conv_lbuf_len);
+	meson_rdma_write_register(channel,
+				  OSD1_AFBCD_PIXEL_HSCOPE,
+				  FIELD_PREP(OSD1_AFBCD_DEC_PIXEL_BGN_H, 0) |
+				  FIELD_PREP(OSD1_AFBCD_DEC_PIXEL_END_H,
+				  fb->width - 1));
+	meson_rdma_write_register(channel,
+				  OSD1_AFBCD_PIXEL_VSCOPE,
+				  FIELD_PREP(OSD1_AFBCD_DEC_PIXEL_BGN_V, 0) |
+				  FIELD_PREP(OSD1_AFBCD_DEC_PIXEL_END_V,
+				  fb->height - 1));
+}
+
+/* osd afbc operation for g12a/g12b/sm1 */
+static int meson_g12a_afbcd_pixel_fmt(u64 modifier, uint32_t format)
+{
+	switch (format) {
+	case DRM_FORMAT_XRGB8888:
+	case DRM_FORMAT_ARGB8888:
+		/* YTR is forbidden for non XBGR formats */
+		if (modifier & AFBC_FORMAT_MOD_YTR)
+			return -EINVAL;
+		fallthrough;
+	case DRM_FORMAT_XBGR8888:
+	case DRM_FORMAT_ABGR8888:
+		return MAFBC_FMT_RGBA8888;
+	case DRM_FORMAT_RGB888:
+		/* YTR is forbidden for non XBGR formats */
+		if (modifier & AFBC_FORMAT_MOD_YTR)
+			return -EINVAL;
+		return MAFBC_FMT_RGB888;
+	case DRM_FORMAT_RGB565:
+		/* YTR is forbidden for non XBGR formats */
+		if (modifier & AFBC_FORMAT_MOD_YTR)
+			return -EINVAL;
+		return MAFBC_FMT_RGB565;
+	/* TOFIX support mode formats */
+	default:
+		DRM_DEBUG("unsupported afbc format[%08x]\n", format);
+		return -EINVAL;
+	}
+}
+
+static int meson_g12a_afbcd_bpp(uint32_t format)
+{
+	switch (format) {
+	case DRM_FORMAT_XRGB8888:
+	case DRM_FORMAT_ARGB8888:
+	case DRM_FORMAT_XBGR8888:
+	case DRM_FORMAT_ABGR8888:
+		return 32;
+	case DRM_FORMAT_RGB888:
+		return 24;
+	case DRM_FORMAT_RGB565:
+		return 16;
+	/* TOFIX support mode formats */
+	default:
+		DRM_ERROR("unsupported afbc format[%08x]\n", format);
+		return 0;
+	}
+}
+
+static void g12a_osd_afbc_init(struct meson_vpu_block *block,
+			       struct meson_vpu_pipeline *pipe)
+{
+	struct meson_rdma_channel *rdma_channel;
+
+	rdma_channel = pipe->rdma_handle;
+
+	meson_rdma_write_register_bits(rdma_channel,
+				       MALI_AFBCD_MANUAL_RESET,
+				       MALI_AFBCD_MANUAL_RESET,
+				       MALI_AFBCD_TOP_CTRL);
+
+	meson_rdma_write_register_bits(rdma_channel,
+				       OSD_PATH_OSD_AXI_SEL_OSD1_AFBCD, 0,
+				       OSD_PATH_MISC_CTRL);
+	meson_rdma_write_register_bits(rdma_channel, VIU_OSD1_MALI_UNPACK_EN, 0,
+				       VIU_OSD1_MALI_UNPACK_CTRL);
+	meson_rdma_write_register(rdma_channel, VIU_SW_RESET,
+				  VIU_SW_RESET_G12A_AFBC_ARB |
+				  VIU_SW_RESET_G12A_OSD1_AFBCD);
+	meson_rdma_write_register(rdma_channel, VIU_SW_RESET, 0);
+	meson_rdma_write_register(rdma_channel, VPU_MAFBC_SURFACE_CFG, 0);
+}
+
+static void g12a_osd_afbc_enable(struct meson_vpu_block *block,
+				 struct meson_vpu_pipeline_state *pipe_st)
+{
+	struct meson_rdma_channel *rdma_channel;
+	struct drm_framebuffer *fb = pipe_st->plane_info[0].fb;
+
+	if (!(fb->modifier & DRM_FORMAT_MOD_ARM_AFBC(MESON_MOD_AFBC_VALID_BITS))
+	    || !pipe_st->plane_info->enable)
+		return;
+
+	rdma_channel = pipe_st->pipeline->rdma_handle;
+
+	meson_rdma_write_register(rdma_channel, VPU_MAFBC_IRQ_MASK,
+				  VPU_MAFBC_IRQ_SURFACES_COMPLETED |
+				  VPU_MAFBC_IRQ_CONFIGURATION_SWAPPED |
+				  VPU_MAFBC_IRQ_DECODE_ERROR |
+				  VPU_MAFBC_IRQ_DETILING_ERROR);
+
+	meson_rdma_write_register(rdma_channel, VPU_MAFBC_SURFACE_CFG,
+				  VPU_MAFBC_S0_ENABLE);
+
+	meson_rdma_write_register(rdma_channel, VPU_MAFBC_COMMAND,
+				  VPU_MAFBC_DIRECT_SWAP);
+}
+
+static void g12a_osd_afbc_disable(struct meson_vpu_block *block,
+				  struct meson_vpu_pipeline_state *pipe_st)
+{
+	struct meson_rdma_channel *rdma_channel;
+
+	rdma_channel = pipe_st->pipeline->rdma_handle;
+
+	/* disable_osd1_afbc start */
+	/* Disable AFBCD path for OSD1 */
+	meson_rdma_write_register_bits(rdma_channel,
+				       OSD_PATH_OSD_AXI_SEL_OSD1_AFBCD, 0,
+				       OSD_PATH_MISC_CTRL);
+
+	/* Disable AFBCD unpack */
+	meson_rdma_write_register_bits(rdma_channel, VIU_OSD1_MALI_UNPACK_EN, 0,
+				       VIU_OSD1_MALI_UNPACK_CTRL);
+	/* disable_osd1_afbc end */
+	meson_rdma_write_register_bits(rdma_channel, VPU_MAFBC_S0_ENABLE, 0,
+				       VPU_MAFBC_SURFACE_CFG);
+}
+
+static void g12a_osd_afbc_setup(struct meson_vpu_block *block,
+				struct meson_vpu_pipeline_state *pipe_st)
+{
+	int format;
+	u32 afbc_order = OSD1_MALI_ORDER_ARGB;
+	struct meson_vpu_plane_info *plane_info = &pipe_st->plane_info[0];
+	struct drm_framebuffer *fb = plane_info->fb;
+	struct meson_rdma_channel *rdma_channel = pipe_st->pipeline->rdma_handle;
+
+	if (!(fb->modifier & DRM_FORMAT_MOD_ARM_AFBC(MESON_MOD_AFBC_VALID_BITS))
+	    || !plane_info->enable) {
+		meson_rdma_write_register(rdma_channel,
+				  VPU_MAFBC_SURFACE_CFG, 0x0);
+		return;
+	}
+
+	format = meson_g12a_afbcd_pixel_fmt(fb->modifier, fb->format->format);
+
+	/* Enable Mali AFBC Unpack */
+	meson_rdma_write_register_bits(rdma_channel, VIU_OSD1_MALI_UNPACK_EN,
+				       VIU_OSD1_MALI_UNPACK_EN,
+				       VIU_OSD1_MALI_UNPACK_CTRL);
+
+	switch (fb->format->format) {
+	case DRM_FORMAT_XBGR8888:
+	case DRM_FORMAT_ABGR8888:
+		afbc_order = OSD1_MALI_ORDER_ABGR;
+		break;
+	}
+
+	/* Setup RGBA Reordering */
+	meson_rdma_write_register_bits(rdma_channel,
+				       VIU_OSD1_MALI_AFBCD_A_REORDER |
+				       VIU_OSD1_MALI_AFBCD_B_REORDER |
+				       VIU_OSD1_MALI_AFBCD_G_REORDER |
+				       VIU_OSD1_MALI_AFBCD_R_REORDER,
+				       afbc_order,
+				       VIU_OSD1_MALI_UNPACK_CTRL);
+
+	/* Select AFBCD path for OSD1 */
+	meson_rdma_write_register_bits(rdma_channel,
+				       OSD_PATH_OSD_AXI_SEL_OSD1_AFBCD,
+				       OSD_PATH_OSD_AXI_SEL_OSD1_AFBCD,
+				       OSD_PATH_MISC_CTRL);
+
+	if (fb->modifier & AFBC_FORMAT_MOD_YTR)
+		format |= VPU_MAFBC_YUV_TRANSFORM;
+
+	if (fb->modifier & AFBC_FORMAT_MOD_SPLIT)
+		format |= VPU_MAFBC_BLOCK_SPLIT;
+
+	if (fb->modifier & AFBC_FORMAT_MOD_TILED)
+		format |= VPU_MAFBC_TILED_HEADER_EN;
+
+	if ((fb->modifier & AFBC_FORMAT_MOD_BLOCK_SIZE_MASK) ==
+	    AFBC_FORMAT_MOD_BLOCK_SIZE_32x8)
+		format |= FIELD_PREP(VPU_MAFBC_SUPER_BLOCK_ASPECT, 1);
+
+	meson_rdma_write_register(rdma_channel,
+				  VPU_MAFBC_FORMAT_SPECIFIER_S0, format);
+
+	meson_rdma_write_register(rdma_channel,
+				  VPU_MAFBC_HEADER_BUF_ADDR_LOW_S0,
+				  plane_info->phy_addr);
+
+	meson_rdma_write_register(rdma_channel,
+				  VPU_MAFBC_HEADER_BUF_ADDR_HIGH_S0, 0);
+
+	meson_rdma_write_register(rdma_channel,
+				  VPU_MAFBC_BUFFER_WIDTH_S0,
+				  fb->width);
+
+	meson_rdma_write_register(rdma_channel,
+				  VPU_MAFBC_BUFFER_HEIGHT_S0,
+				  ALIGN(fb->height, 32));
+
+	meson_rdma_write_register(rdma_channel,
+				  VPU_MAFBC_BOUNDING_BOX_X_START_S0, 0);
+
+	meson_rdma_write_register(rdma_channel,
+				  VPU_MAFBC_BOUNDING_BOX_X_END_S0,
+				  fb->width - 1);
+
+	meson_rdma_write_register(rdma_channel,
+				  VPU_MAFBC_BOUNDING_BOX_Y_START_S0, 0);
+
+	meson_rdma_write_register(rdma_channel,
+				  VPU_MAFBC_BOUNDING_BOX_Y_END_S0,
+				  fb->height - 1);
+
+	meson_rdma_write_register(rdma_channel,
+				  VPU_MAFBC_OUTPUT_BUF_ADDR_LOW_S0,
+				  MESON_G12A_AFBCD_OUT_ADDR);
+
+	meson_rdma_write_register(rdma_channel,
+				  VPU_MAFBC_OUTPUT_BUF_ADDR_HIGH_S0, 0);
+
+	meson_rdma_write_register(rdma_channel,
+				  VPU_MAFBC_OUTPUT_BUF_STRIDE_S0, fb->width *
+				  (meson_g12a_afbcd_bpp(fb->format->format) /
+				  8));
+	meson_rdma_write_register(rdma_channel, VPU_MAFBC_IRQ_MASK,
+				  VPU_MAFBC_IRQ_SURFACES_COMPLETED |
+				  VPU_MAFBC_IRQ_CONFIGURATION_SWAPPED |
+				  VPU_MAFBC_IRQ_DECODE_ERROR |
+				  VPU_MAFBC_IRQ_DETILING_ERROR);
+	meson_rdma_write_register(rdma_channel, VPU_MAFBC_SURFACE_CFG,
+				  VPU_MAFBC_S0_ENABLE);
+	meson_rdma_write_register(rdma_channel, VPU_MAFBC_COMMAND, 1);
+
+}
+
+static int meson_osd_afbc_init(struct meson_vpu_block *block,
+				struct meson_vpu_pipeline *pipe)
+{
+	if (block->variant->caps & BIT(CAP_OSD_AFBCD_GXM))
+		gxm_osd_afbc_init(block, pipe);
+	else if (block->variant->caps & BIT(CAP_OSD_AFBCD_G12A))
+		g12a_osd_afbc_init(block, pipe);
+	return 0;
+}
+
+static void meson_osd_afbc_enable(struct meson_vpu_block *block,
+				  struct meson_vpu_pipeline_state *pipe_st)
+{
+	if (block->variant->caps & BIT(CAP_OSD_AFBCD_GXM))
+		gxm_osd_afbc_enable(block, pipe_st);
+	else if (block->variant->caps & BIT(CAP_OSD_AFBCD_G12A))
+		g12a_osd_afbc_enable(block, pipe_st);
+}
+
+static void meson_osd_afbc_disable(struct meson_vpu_block *block,
+				   struct meson_vpu_pipeline_state *pipe_st)
+{
+	if (block->variant->caps & BIT(CAP_OSD_AFBCD_GXM))
+		gxm_osd_afbc_disable(block, pipe_st);
+	else if (block->variant->caps & BIT(CAP_OSD_AFBCD_G12A))
+		g12a_osd_afbc_disable(block, pipe_st);
+}
+
+static void meson_osd_afbc_setup(struct meson_vpu_block *block,
+				 struct meson_vpu_pipeline_state *pipe_st)
+{
+	if (block->variant->caps & BIT(CAP_OSD_AFBCD_GXM))
+		gxm_osd_afbc_setup(block, pipe_st);
+	else if (block->variant->caps & BIT(CAP_OSD_AFBCD_G12A))
+		g12a_osd_afbc_setup(block, pipe_st);
+}
+
+static bool meson_osd_afbc_format_mod_supported(struct meson_vpu_block *block,
+						u32 format, u64 modifier)
+{
+	if (modifier & ~DRM_FORMAT_MOD_ARM_AFBC(MESON_MOD_AFBC_VALID_BITS))
+		return false;
+
+	if (block->variant->caps & BIT(CAP_OSD_AFBCD_GXM)) {
+		if ((modifier & AFBC_FORMAT_MOD_BLOCK_SIZE_MASK) ==
+		    AFBC_FORMAT_MOD_BLOCK_SIZE_32x8)
+			return false;
+		if (!(modifier & AFBC_FORMAT_MOD_YTR))
+			return false;
+		return meson_gxm_afbcd_pixel_fmt(modifier, format) >= 0;
+	}
+
+	if (block->variant->caps & BIT(CAP_OSD_AFBCD_G12A))
+		return meson_g12a_afbcd_pixel_fmt(modifier, format) >= 0;
+
+	return false;
+}
+
+/* osd scaler operation for g12a/g12b/sm1 */
+const struct meson_vpu_block_ops meson_osd_afbc_ops = {
+	.init_block = meson_osd_afbc_init,
+	.enable_block = meson_osd_afbc_enable,
+	.disable_block = meson_osd_afbc_disable,
+	.setup_block = meson_osd_afbc_setup,
+	.format_mod_supported = meson_osd_afbc_format_mod_supported,
+};

-- 
2.53.0


