Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E3CE606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 13:48:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dCXl5FCP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 62EBE1136FA;
	Fri, 18 Dec 2026 13:48:32 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B3A0F10F19D
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 13:48:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id BA5CB62840;
 Fri, 18 Dec 2026 13:48:03 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797601683;
 b=3jZoGb7Rt8wEurUZoqXnbLGA2JiN4vLGDNxlr1r5hMgj4s81YZTAhh8icNyIDw7hQf6Y
 5qcQ09V05atowYFV7KIcysQwsgG3yKws2WzMzfKu3xbv9N8neo53Xe0h+HK6ZLnWpEWby
 O2RE1V2dGqqHV/rbr7KcG8ZDLGXcRX6qnaNPb+z9vEUxGmoaM+zB0AkplsQE7c7+bFTje
 57cPo7GJNEOeUfUhuqw5693g5a6C+K1elZmh3ZOM2GhjDb075/lQYlN/QWUmMiFqTIrab
 pnp8YKkRxkY0M7t4o2sNKkBdFLTwFPYE0NHaHx8FSvK9oBsGRfK1OB8htXoPTm7Roag==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797601683;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=iQulGNfy9a2ekaLe2GaisP+f1tgFX2xUDX/DMpvgWec=;
 b=ni+D0gtHMDA4KOwVFrcZQ0aPCAdknzSCbD3LdIac94rx5IeDUTw8/nVa+68MgvLpVbEY
 yaGfNa9EjmnDC8AKnjbZhnNhvNAzfnDrXK5LVS7+W3EBqkgdoMYuIV8jilCxwab2qN8/o
 dPffcJ0R/kGOgFAaIdvNcasvkcdvvzNk0MA+LLtB1NGbQjDAQ+6rNKZMVAVDlcIjYG2NH
 jQNdl3e7YndHOSIHDx9nB5c2kc9v+0WbPGSr/D8Dh4/m3kie9W1Fcb1wagy2RSpeUs+ma
 Dv3v6qcsFtktlifYT22E4UfZoJ4HBRaZzGqWQh2LzxqmqgJsEgqsjryvJ79hlQFsLRg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 0C5F11F00AFB;
 Fri, 18 Dec 2026 13:48:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797601683;
 bh=iQulGNfy9a2ekaLe2GaisP+f1tgFX2xUDX/DMpvgWec=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=dCXl5FCPSQQmvgpfS20EI/jYDKvy5PyMa/ipgbc5Sn2rZbHUGy28thUnSzm+3k8ii
 Gpz9Ob35AMizsm6AHi9tqxz3aF1rIweHpUrz+08UY3NBI1szl28XhZPHX68qzpWmrQ
 xis14708eLqRB7parSIVS3+MP0VEqaSo2Pt75Fg2pv5sJw41qLGzjPckdfz81ejCEp
 BuvPk6hnFoY95esMXGAPfs8a2smqIvn786eKg1o2NkDAtxOfG1fzk4Uj86OjOCQ6bK
 aXDR4eoKX272eyQhwx6lKnvV4+xAqzWMcwXd55mjd6+/DONrpwwaKK1nl0XSBZlOyl
 z53u7zlqRA6xA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 8C1D95533A;
 Fri, 18 Dec 2026 13:48:00 +0000 (UTC)
From: Ao Xu via B4 Relay <devnull+ao.xu.amlogic.com@kernel.org>
Date: Fri, 18 Dec 2026 13:48:06 +0000
Subject: [PATCH 15/20] drm/meson: add video AFBC block
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261218-meson-vpu-pipeline-v1-15-f693ed1dc1d9@amlogic.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797601674; l=6366;
 i=ao.xu@amlogic.com; s=20261218; h=from:subject:message-id;
 bh=II0emWBLyT8siZXEShAjtyx+xC1wFPe9YbGGpt8+fW0=;
 b=69u7slsIqFiJV+bxrOaK36gTp1EZzaASuObfMMdrQoV5BvlXuXKpwabxIiCEjlUzC74jgZyeJ
 ENBqdnR4kOmC+Yos+VtddNuGXLzEC0WfUcDpwuFYZrz9FXFdFpjXq3h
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

Introduce the video AFBC decoder block.

Move video AFBC initialization, enable, disable and configuration
operations into a dedicated block implementation.

Separate video AFBC handling from the video memory interface and
scaler implementations.

Signed-off-by: Ao Xu <ao.xu@amlogic.com>
---
 drivers/gpu/drm/meson/blocks/meson_video_afbc.c | 177 ++++++++++++++++++++++++
 1 file changed, 177 insertions(+)

diff --git a/drivers/gpu/drm/meson/blocks/meson_video_afbc.c b/drivers/gpu/drm/meson/blocks/meson_video_afbc.c
new file mode 100644
index 000000000000..41a8d57c16a2
--- /dev/null
+++ b/drivers/gpu/drm/meson/blocks/meson_video_afbc.c
@@ -0,0 +1,177 @@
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
+static int meson_vd_afbc_init(struct meson_vpu_block *block,
+			       struct meson_vpu_pipeline *pipe)
+{
+	/* No software resources need to be allocated for this decoder. */
+	return 0;
+}
+
+static void meson_vd_afbc_enable(struct meson_vpu_block *block,
+				 struct meson_vpu_pipeline_state *pipe_st)
+{
+	/* setup_block programs the decoder enable and frame configuration. */
+}
+
+static void meson_vd_afbc_disable(struct meson_vpu_block *block,
+				  struct meson_vpu_pipeline_state *pipe_st)
+{
+	struct meson_rdma_channel *channel = pipe_st->pipeline->rdma_handle;
+
+	meson_rdma_write_register(channel, AFBC_ENABLE, 0);
+}
+
+static void meson_vd_afbc_setup(struct meson_vpu_block *block,
+				struct meson_vpu_pipeline_state *pipe_st)
+{
+	struct meson_rdma_channel *rdma_channel;
+	struct drm_framebuffer *fb;
+	struct drm_gem_dma_object *gem;
+	bool vd_afbc = false;
+	u32 vd_afbc_mode, vd_afbc_en, vd_afbc_conv_ctrl, vd_afbc_dec_def_color;
+	u32 vd_afbc_vd_cfmt_ctrl;
+	u32 vd_afbc_head_addr, vd_afbc_body_addr;
+	u32 vd_addr, vd_stride, vd_height;
+	struct meson_vpu_plane_info *info = &pipe_st->plane_info[1];
+
+	rdma_channel = pipe_st->pipeline->rdma_handle;
+
+	fb = info->fb;
+
+	if ((fb->modifier & DRM_FORMAT_MOD_AMLOGIC_FBC(0, 0)) ==
+			    DRM_FORMAT_MOD_AMLOGIC_FBC(0, 0)) {
+		vd_afbc = true;
+
+		vd_afbc_mode = AFBC_MIF_URGENT(3) |
+					  AFBC_HOLD_LINE_NUM(8) |
+					  AFBC_BURST_LEN(2);
+
+		if (fb->modifier & DRM_FORMAT_MOD_AMLOGIC_FBC(0,
+						AMLOGIC_FBC_OPTION_MEM_SAVING))
+			vd_afbc_mode |= AFBC_BLK_MEM_MODE;
+
+		if ((fb->modifier & __fourcc_mod_amlogic_layout_mask) ==
+				AMLOGIC_FBC_LAYOUT_SCATTER)
+			vd_afbc_mode |= AFBC_SCATTER_MODE;
+
+		vd_afbc_en = 0x1600 | AFBC_DEC_ENABLE;
+
+		vd_afbc_conv_ctrl = AFBC_CONV_LBUF_LEN(256);
+
+		vd_afbc_dec_def_color = AFBC_DEF_COLOR_Y(1023);
+
+		/* 420: horizontal / 2, vertical / 4 */
+		vd_afbc_vd_cfmt_ctrl = AFBC_HORZ_RPT_PIXEL0 |
+						  AFBC_HORZ_Y_C_RATIO(1) |
+						  AFBC_HORZ_FMT_EN |
+						  AFBC_VERT_RPT_LINE0 |
+						  AFBC_VERT_INITIAL_PHASE(12) |
+						  AFBC_VERT_PHASE_STEP(8) |
+						  AFBC_VERT_FMT_EN;
+
+		switch (fb->format->format) {
+		/* AFBC Only formats */
+		case DRM_FORMAT_YUV420_10BIT:
+			vd_afbc_mode |=
+				AFBC_COMPBITS_YUV(AFBC_COMPBITS_10BIT);
+			vd_afbc_dec_def_color |=
+					AFBC_DEF_COLOR_U(512) |
+					AFBC_DEF_COLOR_V(512);
+			break;
+		case DRM_FORMAT_YUV420_8BIT:
+			vd_afbc_dec_def_color |=
+					AFBC_DEF_COLOR_U(128) |
+					AFBC_DEF_COLOR_V(128);
+			break;
+		}
+	}
+
+	if (vd_afbc) {
+		gem = drm_fb_dma_get_gem_obj(fb, 0);
+		vd_addr = gem->dma_addr + fb->offsets[0];
+		vd_stride = fb->pitches[0];
+		vd_height =
+			drm_format_info_plane_height(fb->format,
+						     fb->height, 0);
+		if (vd_afbc_mode & AFBC_SCATTER_MODE) {
+			/*
+			 * In Scatter mode, the header contains the physical
+			 * body content layout, thus the body content
+			 * size isn't needed.
+			 */
+			vd_afbc_head_addr = vd_addr >> 4;
+			vd_afbc_body_addr = 0;
+		} else {
+			/* Default mode is 4k per superblock */
+			unsigned long block_size = 4096;
+			unsigned long body_size;
+
+			/* 8bit mem saving mode is 3072bytes per superblock */
+			if (vd_afbc_mode & AFBC_BLK_MEM_MODE)
+				block_size = 3072;
+
+			body_size = (ALIGN(vd_stride, 64) / 64) *
+				    (ALIGN(vd_height, 32) / 32) *
+				    block_size;
+
+			vd_afbc_body_addr = vd_addr >> 4;
+			/* Header is after body content */
+			vd_afbc_head_addr = (vd_addr + body_size) >> 4;
+		}
+	}
+
+	if (vd_afbc) {
+		meson_rdma_write_register(rdma_channel, AFBC_ENABLE,
+					  vd_afbc_en);
+		if (block->variant->caps & BIT(CAP_VPP_BLEND_G12A))
+			meson_rdma_write_register(rdma_channel,
+						  VD1_AFBCD0_MISC_CTRL,
+						  VD1_AXI_SEL_AFBC |
+						  AFBC_VD1_SEL);
+		if (block->variant->caps & BIT(CAP_VPP_BLEND_GXBB))
+			meson_rdma_write_register_bits(rdma_channel,
+						       VIU_CTRL0_AFBC_TO_VD1,
+						       VIU_CTRL0_AFBC_TO_VD1,
+						       VIU_MISC_CTRL0);
+	} else {
+		meson_rdma_write_register(rdma_channel, AFBC_ENABLE, 0);
+		if (block->variant->caps & BIT(CAP_VPP_BLEND_G12A))
+			meson_rdma_write_register(rdma_channel,
+						  VD1_AFBCD0_MISC_CTRL, 0);
+		if (block->variant->caps & BIT(CAP_VPP_BLEND_GXBB))
+			meson_rdma_write_register_bits(rdma_channel,
+						       VIU_CTRL0_AFBC_TO_VD1,
+						       0, VIU_MISC_CTRL0);
+		return;
+	}
+
+	meson_rdma_write_register(rdma_channel, AFBC_HEAD_BADDR,
+				  vd_afbc_head_addr);
+	meson_rdma_write_register(rdma_channel, AFBC_BODY_BADDR,
+				  vd_afbc_body_addr);
+	meson_rdma_write_register(rdma_channel, AFBC_MODE, vd_afbc_mode);
+	meson_rdma_write_register(rdma_channel, AFBC_DEC_DEF_COLOR,
+				  vd_afbc_dec_def_color);
+	meson_rdma_write_register(rdma_channel, AFBC_CONV_CTRL,
+				  vd_afbc_conv_ctrl);
+	meson_rdma_write_register(rdma_channel, AFBC_VD_CFMT_CTRL,
+				  vd_afbc_vd_cfmt_ctrl);
+}
+
+/* vd scaler operation for g12a/g12b/sm1 */
+const struct meson_vpu_block_ops meson_vd_afbc_ops = {
+	.init_block = meson_vd_afbc_init,
+	.enable_block = meson_vd_afbc_enable,
+	.disable_block = meson_vd_afbc_disable,
+	.setup_block = meson_vd_afbc_setup,
+};

-- 
2.53.0


