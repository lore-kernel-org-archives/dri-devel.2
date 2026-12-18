Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34C10606A332
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 13:48:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DxHBkxG/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 445321136F8;
	Fri, 18 Dec 2026 13:48:15 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 183C310F1F1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 13:48:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 82E8860CDF;
 Fri, 18 Dec 2026 13:48:07 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797601687;
 b=fJ/IfoP3q/tFYxb9UXMCHJQXxgVH1ir0BvamHTbkpSOo59Ho7ubGzh33rB2oHgatCgAU
 8IGKK6pjlTYfcBuJXzAAhS4kO9IV1P3gKIlWMNjm+8E0tUkFyyIoRxuEZhX/f/bKjfcoq
 EV9Ddx43+bkLjXek7EyxDsOec1mIbO9iYIVZK9bQCpF2V2T9twRJvPKVJr8fZW6d7BWVB
 pdhV2ScrqtM5qB3I6fM2HSNeQAdX3Za0xu9t2IVgJ4/vR+kf2oDPghGCL8vcDgnFp/Ea1
 AGPk6XyfWVlcx2rtaeY9Q/aUnshKuCVMB/7thrOaYqCbPwVYKxTIYYsamQ2qHNfM+tw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797601687;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=b8EhsyDV4D9uhCBwb//JHwer/CyK2hxMDEm1XnEAmR8=;
 b=BlwzuyNkr8FhLc99tjL7MoU5y16IuxpEIMTQP7yTnW+CghMWBpxvnyIKPKjAtv7wlq5Z
 BTs+qkJVYiC5rPFniyIWJtdKIeNcn09i/O1RhR3COKi73JEOQtc90DVrxACtHwhczZTyp
 OkM62FVlevY684INUPL3c81rGnakF4KMh80ksgPre0QD8VQpPjXSkaKGE4ydDX1rTP+mY
 Gwr9Hfg2R6FtNaElctHo/GTAOGVyC6IQA8bEpSgUBzjvdKJKWh8Jd6+4tzbtKp/5F8KPC
 AjHY10KlVNEmyTIQrbmmpVfcKLTCtNLL+Qzk1lYmr9lsHUWFHfsQX9hS6aaSl0D4YAw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 63D8F1F00AF1;
 Fri, 18 Dec 2026 13:48:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797601687;
 bh=b8EhsyDV4D9uhCBwb//JHwer/CyK2hxMDEm1XnEAmR8=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=DxHBkxG/03zST0Y+2VLq8eqNrP5ounlnaCH4b0m+XnRUz+C1idvtWef4yImJiHhs6
 oP9+S9Qh6KDjGdG6U7KMrk/s5pw3sfm3oxZcucnPU38Otv1X+HCU3UPglTt/Xs81mH
 a6usedRJe+LlHc9dRju9CoCkBM+nSyZAjOUHt8j7ZMcFVKkn3VW/x2WFqRF5JQKiyt
 6KIeCqtLqyR35NTsMkCUe4Q1ZJUbmt/VZz1utIU+dMUZSIOF2u7Qo2m2kg4ZpHhpgd
 teXGmCIWifWAG7tgCyLUZl6Wr6k+nY4SbitD7dPdY/13db1Ag0Vgqd4EtbXfb4fhhj
 wgOzFUGv0D7iw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id DF32455330;
 Fri, 18 Dec 2026 13:47:59 +0000 (UTC)
From: Ao Xu via B4 Relay <devnull+ao.xu.amlogic.com@kernel.org>
Date: Fri, 18 Dec 2026 13:48:03 +0000
Subject: [PATCH 12/20] drm/meson: add OSD scaler block
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261218-meson-vpu-pipeline-v1-12-f693ed1dc1d9@amlogic.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797601674; l=9361;
 i=ao.xu@amlogic.com; s=20261218; h=from:subject:message-id;
 bh=CBD3S179u/Lnctlq01j16SdYc3uoKys3V2ReMOxu76k=;
 b=fVs6CN/QW9aVjDkQcVXs0Qb4lOjvjcglVkxSKGK6J3AGgEYncvKiRKQ3NXFwhBiMCYlybeSOh
 3HCcNdNAax7CNd2N8xLMbR9+mWy26Y7j1Wvi2azc9m3GRLrib0kQapF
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

Introduce the OSD scaler hardware block.

Move OSD scaling filter configuration, initialization and hardware setup
into a dedicated block implementation.

Keep scaling configuration independent from the OSD memory interface and
blending blocks.

Signed-off-by: Ao Xu <ao.xu@amlogic.com>
---
 drivers/gpu/drm/meson/blocks/meson_osd_scaler.c | 254 ++++++++++++++++++++++++
 1 file changed, 254 insertions(+)

diff --git a/drivers/gpu/drm/meson/blocks/meson_osd_scaler.c b/drivers/gpu/drm/meson/blocks/meson_osd_scaler.c
new file mode 100644
index 000000000000..921e09a688c8
--- /dev/null
+++ b/drivers/gpu/drm/meson/blocks/meson_osd_scaler.c
@@ -0,0 +1,254 @@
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
+static const uint32_t vpp_filter_coefs_4point_bspline[] = {
+	0x15561500, 0x14561600, 0x13561700, 0x12561800,
+	0x11551a00, 0x11541b00, 0x10541c00, 0x0f541d00,
+	0x0f531e00, 0x0e531f00, 0x0d522100, 0x0c522200,
+	0x0b522300, 0x0b512400, 0x0a502600, 0x0a4f2700,
+	0x094e2900, 0x084e2a00, 0x084d2b00, 0x074c2c01,
+	0x074b2d01, 0x064a2f01, 0x06493001, 0x05483201,
+	0x05473301, 0x05463401, 0x04453601, 0x04433702,
+	0x04423802, 0x03413a02, 0x03403b02, 0x033f3c02,
+	0x033d3d03
+};
+
+static const uint32_t vpp_filter_coefs_bicubic[] = {
+	0x00800000, 0x007f0100, 0xff7f0200, 0xfe7f0300,
+	0xfd7e0500, 0xfc7e0600, 0xfb7d0800, 0xfb7c0900,
+	0xfa7b0b00, 0xfa7a0dff, 0xf9790fff, 0xf97711ff,
+	0xf87613ff, 0xf87416fe, 0xf87218fe, 0xf8701afe,
+	0xf76f1dfd, 0xf76d1ffd, 0xf76b21fd, 0xf76824fd,
+	0xf76627fc, 0xf76429fc, 0xf7612cfc, 0xf75f2ffb,
+	0xf75d31fb, 0xf75a34fb, 0xf75837fa, 0xf7553afa,
+	0xf8523cfa, 0xf8503ff9, 0xf84d42f9, 0xf84a45f9,
+	0xf84848f8
+};
+
+static void meson_scaling_filter_coefs(struct meson_rdma_channel *rdma_channel,
+				       const unsigned int *coefs,
+				       bool is_horizontal)
+{
+	int i;
+
+	meson_rdma_write_register(rdma_channel,
+				  VPP_OSD_SCALE_COEF_IDX,
+				  is_horizontal ? VPP_SCALE_HORIZONTAL_COEF : 0);
+
+	for (i = 0; i < 33; i++)
+		meson_rdma_append_register(rdma_channel, VPP_OSD_SCALE_COEF,
+					   coefs[i]);
+}
+
+static void meson_vpp_write_vd_scaling_filter_coefs(struct meson_rdma_channel *rdma_channel,
+						    const unsigned int *coefs,
+						    bool is_horizontal)
+{
+	int i;
+
+	meson_rdma_write_register(rdma_channel, VPP_SCALE_COEF_IDX,
+				  is_horizontal ? VPP_SCALE_HORIZONTAL_COEF : 0);
+
+	for (i = 0; i < 33; i++)
+		meson_rdma_append_register(rdma_channel, VPP_SCALE_COEF,
+					   coefs[i]);
+}
+
+static int meson_osd_scaler_init(struct meson_vpu_block *block,
+				  struct meson_vpu_pipeline *pipe)
+{
+	struct meson_rdma_channel *rdma_channel = pipe->rdma_handle;
+	/* Set horizontal/vertical bank length and enable video scale out */
+	meson_rdma_write_register(rdma_channel, VPP_SC_MISC,
+				  VPP_VSC_BANK_LENGTH(4) |
+				  VPP_HSC_BANK_LENGTH(4) |
+				  VPP_SC_VD_EN_ENABLE);
+
+	/* Enable minus black level for vadj1 */
+	meson_rdma_write_register(rdma_channel, VPP_VADJ_CTRL,
+				  VPP_MINUS_BLACK_LVL_VADJ1_ENABLE);
+
+	/* Write in the proper filter coefficients. */
+	meson_scaling_filter_coefs(rdma_channel,
+				   vpp_filter_coefs_4point_bspline, false);
+	meson_scaling_filter_coefs(rdma_channel,
+				   vpp_filter_coefs_4point_bspline, true);
+
+	/* Write the VD proper filter coefficients. */
+	meson_vpp_write_vd_scaling_filter_coefs(rdma_channel,
+						vpp_filter_coefs_bicubic,
+						false);
+	meson_vpp_write_vd_scaling_filter_coefs(rdma_channel,
+						vpp_filter_coefs_bicubic,
+						true);
+	return 0;
+}
+
+static void meson_osd_scaler_enable(struct meson_vpu_block *block,
+				    struct meson_vpu_pipeline_state *pipe_st)
+{
+	/* setup_block writes the scaler control registers and enable bits. */
+}
+
+static void meson_osd_scaler_disable(struct meson_vpu_block *block,
+				     struct meson_vpu_pipeline_state *pipe_st)
+{
+	struct meson_rdma_channel *rdma_channel = pipe_st->pipeline->rdma_handle;
+	/* Disable Scalers */
+	meson_rdma_write_register(rdma_channel, VPP_OSD_SC_CTRL0, 0);
+	meson_rdma_write_register(rdma_channel, VPP_OSD_VSC_CTRL0, 0);
+	meson_rdma_write_register(rdma_channel, VPP_OSD_HSC_CTRL0, 0);
+}
+
+static void meson_osd_scaler_setup(struct meson_vpu_block *block,
+				   struct meson_vpu_pipeline_state *pipe_st)
+{
+	u32 osd_sc_ctrl0;
+	u32 osd_sc_i_wh_m1;
+	u32 osd_sc_o_h_start_end, osd_sc_o_v_start_end;
+	u32 osd_sc_v_ini_phase, osd_sc_h_ini_phase;
+	u32 osd_sc_v_phase_step, osd_sc_h_phase_step;
+	u32 osd_sc_h_ctrl0, osd_sc_v_ctrl0;
+	struct meson_rdma_channel *rdma_channel;
+	u32 dst_y, dst_h;
+	u32 vsc_bot_rcv_num, vsc_bot_rpt_p0_num;
+	u32 hf_bank_len, vf_bank_len;
+	u32 hsc_ini_rcv_num, vsc_ini_rcv_num;
+	u32 hsc_ini_rpt_p0_num, vsc_ini_rpt_p0_num;
+	u32 hf_phase_step, vf_phase_step;
+	u32 bot_ini_phase;
+	struct drm_rect dest;
+	struct meson_vpu_plane_info *plane_info;
+
+	plane_info = &pipe_st->plane_info[0];
+	rdma_channel = pipe_st->pipeline->rdma_handle;
+
+	/* Default scaler parameters */
+	vsc_bot_rcv_num = 0;
+	vsc_bot_rpt_p0_num = 0;
+	hf_bank_len = 4;
+	vf_bank_len = 4;
+
+	if (plane_info->interlace) {
+		dst_y = plane_info->dst_y >> 1;
+		dst_h = plane_info->dst_h >> 1;
+		vsc_bot_rcv_num = 6;
+		vsc_bot_rpt_p0_num = 2;
+	} else {
+		dst_y = plane_info->dst_y;
+		dst_h = plane_info->dst_h;
+	}
+
+	hsc_ini_rcv_num = hf_bank_len;
+	vsc_ini_rcv_num = vf_bank_len;
+	hsc_ini_rpt_p0_num = (hf_bank_len / 2) - 1;
+	vsc_ini_rpt_p0_num = (vf_bank_len / 2) - 1;
+
+	hf_phase_step = ((plane_info->src_w << 18) / plane_info->dst_w) << 6;
+	vf_phase_step = (plane_info->src_h << 20) / plane_info->dst_h;
+
+	if (plane_info->interlace)
+		bot_ini_phase = ((vf_phase_step / 2) >> 4);
+	else
+		bot_ini_phase = 0;
+
+	vf_phase_step = (vf_phase_step << 4);
+
+	dest.x1 = plane_info->dst_x;
+	dest.y1 = dst_y;
+	dest.x2 = plane_info->dst_x + plane_info->dst_w;
+	dest.y2 = dst_y + dst_h;
+
+	/* In interlaced mode, scaler is always active */
+	if (plane_info->src_h != plane_info->dst_h ||
+		plane_info->src_w != plane_info->dst_w) {
+		osd_sc_i_wh_m1 = SCI_WH_M1_W(plane_info->src_w - 1) |
+						SCI_WH_M1_H(plane_info->src_h - 1);
+		osd_sc_o_h_start_end = SCO_HV_START(dest.x1) |
+						SCO_HV_END(dest.x2 - 1);
+		osd_sc_o_v_start_end = SCO_HV_START(dest.y1) |
+						SCO_HV_END(dest.y2 - 1);
+		/* Enable OSD Scaler */
+		osd_sc_ctrl0 = SC_CTRL0_PATH_EN | SC_CTRL0_SEL_OSD1;
+	} else {
+		osd_sc_i_wh_m1 = 0;
+		osd_sc_o_h_start_end = 0;
+		osd_sc_o_v_start_end = 0;
+		osd_sc_ctrl0 = 0;
+	}
+
+	/* In interlaced mode, vertical scaler is always active */
+	if (plane_info->src_h != plane_info->dst_h) {
+		osd_sc_v_ctrl0 =
+					VSC_BANK_LEN(vf_bank_len) |
+					VSC_TOP_INI_RCV_NUM(vsc_ini_rcv_num) |
+					VSC_TOP_RPT_L0_NUM(vsc_ini_rpt_p0_num) |
+					VSC_VERTICAL_SCALER_EN;
+
+		if (plane_info->interlace)
+			osd_sc_v_ctrl0 |=
+					VSC_BOT_INI_RCV_NUM(vsc_bot_rcv_num) |
+					VSC_BOT_RPT_L0_NUM(vsc_bot_rpt_p0_num) |
+					VSC_PROG_INTERLACE;
+
+		osd_sc_v_phase_step = SC_PHASE_STEP(vf_phase_step);
+		osd_sc_v_ini_phase = VSC_INI_PHASE_BOT(bot_ini_phase);
+	} else {
+		osd_sc_v_ctrl0 = 0;
+		osd_sc_v_phase_step = 0;
+		osd_sc_v_ini_phase = 0;
+	}
+
+	/* Horizontal scaler is only used if width does not match */
+	if (plane_info->src_w != plane_info->dst_w) {
+		osd_sc_h_ctrl0 =
+					HSC_BANK_LENGTH(hf_bank_len) |
+					HSC_INI_RCV_NUM0(hsc_ini_rcv_num) |
+					HSC_RPT_P0_NUM0(hsc_ini_rpt_p0_num) |
+					HSC_HORIZ_SCALER_EN;
+		osd_sc_h_phase_step = SC_PHASE_STEP(hf_phase_step);
+		osd_sc_h_ini_phase = 0;
+	} else {
+		osd_sc_h_ctrl0 = 0;
+		osd_sc_h_phase_step = 0;
+		osd_sc_h_ini_phase = 0;
+	}
+
+	meson_rdma_write_register(rdma_channel, VPP_OSD_SC_CTRL0,
+				  osd_sc_ctrl0);
+	meson_rdma_write_register(rdma_channel, VPP_OSD_SCI_WH_M1,
+				  osd_sc_i_wh_m1);
+	meson_rdma_write_register(rdma_channel, VPP_OSD_SCO_H_START_END,
+				  osd_sc_o_h_start_end);
+	meson_rdma_write_register(rdma_channel, VPP_OSD_SCO_V_START_END,
+				  osd_sc_o_v_start_end);
+	meson_rdma_write_register(rdma_channel, VPP_OSD_VSC_INI_PHASE,
+				  osd_sc_v_ini_phase);
+	meson_rdma_write_register(rdma_channel, VPP_OSD_VSC_PHASE_STEP,
+				  osd_sc_v_phase_step);
+	meson_rdma_write_register(rdma_channel, VPP_OSD_HSC_INI_PHASE,
+				  osd_sc_h_ini_phase);
+	meson_rdma_write_register(rdma_channel, VPP_OSD_HSC_PHASE_STEP,
+				  osd_sc_h_phase_step);
+	meson_rdma_write_register(rdma_channel, VPP_OSD_HSC_CTRL0,
+				  osd_sc_h_ctrl0);
+	meson_rdma_write_register(rdma_channel, VPP_OSD_VSC_CTRL0,
+				  osd_sc_v_ctrl0);
+}
+
+/* osd scaler operation for g12a/g12b/sm1 */
+const struct meson_vpu_block_ops meson_osd_scaler_ops = {
+	.init_block = meson_osd_scaler_init,
+	.enable_block = meson_osd_scaler_enable,
+	.disable_block = meson_osd_scaler_disable,
+	.setup_block = meson_osd_scaler_setup,
+};

-- 
2.53.0


