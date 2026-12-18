Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A276606A32F
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 13:48:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SWvu8S6k
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 58E701136D7;
	Fri, 18 Dec 2026 13:48:17 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6D10010F1CE
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 13:48:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4CD5445C2C;
 Fri, 18 Dec 2026 13:48:08 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797601688;
 b=ysQeeSZ08NPg9deAC0ajRmMq9cDX0YbjC8r2OA2up2cmvdRVoARXLyI0HXypCSCQzQwS
 JuN4DowxOAqva2KvWl+YOB5Y/5igWUNDlsjLJiHRXx47COxtDT+qpzeE2tRUy0RS1GZzV
 60Twz5GmDI4J0RYoo9zbfoAEsoWSqU3jY4S9UhEXg8zDNqwWat3bb29UeVXyvvTz9Ri+s
 X9VXJagmPuvNiaH/CUbS9d4d1I41plRIsW7URnZ4+uiTv809qV7222/lOx1Q4VO1HCXWw
 pPXsHRVuEwqAFRMkYhIt3uPduXMbDujLsgxLix8jlQNhAAbf1+LLGsqR+Fc3Ih9K8ng==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797601688;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=W1Gvn8oims0Nu+JoNvI8ZJNbuRR35wL0rsfNMntCWss=;
 b=MdLnMFzkZpTcWgND/4ls/QbnxddisNvp5Ks+CBYSuxprjUf9AXoyhlcmLFgH857SLsBk
 ZuewIrqta/wCETF+6hjpU5ouxfKTPvw+H3KHEZU5bFvQuwISnARlBOaKhzAJJQEIiAxl7
 6nDOP+d+WpcKg0x/XiCCfWbD4H8RTdnKhxeZfddImb4Hz99sUXvIL4Dc1Mp4Nvqd6nR+l
 Kjm0dydcItbVO4yPKW9DQOcOKcR7UX/d5m7EFdUcYtoYnAZCa0taxrZCxBf7m5E9xCP2x
 7w6PVUIxFKqFWyakF+aPjKYx9iK4F7nRo8yP36yNF9AhFUa/7IApGR02afvBOBpgdcQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 5D5BA1F01542;
 Fri, 18 Dec 2026 13:48:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797601688;
 bh=W1Gvn8oims0Nu+JoNvI8ZJNbuRR35wL0rsfNMntCWss=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=SWvu8S6kkbnN14b+nAzKeg2IaZvr7xn/q7cxaxb1GAiNkgRpIq9xVDTKkgHEklrql
 CcoKtmeZBnGX3m8V9VwuuO9J4o9aS4kFDpQDNPZVmLmOC967KlLXYYQ2SuJVZ7cRnv
 JdJ3odhn+PS65rxR7swaQwMaSHK5Ms3X21UC0tfexMC1d5ctdlevaV+EKqKt1/ydXn
 S7kGxN2EYwTPB691YMdv0dB8liveDFKjnCB/kH71YYjeBpgmdI3m+nK8+E+rhjWwZ8
 adCoKNjbgB8J5UE0hTNrr5t2EpGzJrheHzWyvhgzT4X9yP9o1E7d98XSjO2ZYpiNxv
 4xvMQzWQGlh/A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id C18E35533D;
 Fri, 18 Dec 2026 13:48:00 +0000 (UTC)
From: Ao Xu via B4 Relay <devnull+ao.xu.amlogic.com@kernel.org>
Date: Fri, 18 Dec 2026 13:48:07 +0000
Subject: [PATCH 16/20] drm/meson: add video scaler block
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261218-meson-vpu-pipeline-v1-16-f693ed1dc1d9@amlogic.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797601674; l=12214;
 i=ao.xu@amlogic.com; s=20261218; h=from:subject:message-id;
 bh=CbRtAkO0KKXVOncYcuWhl944cXNSe9zTOTlr1q4CjDE=;
 b=9jyHBhzkvDcibr7nfMPuM+MZvtW0gZRZ3vtlf0VsAle7sytwhW9mgC0bqNhMHEzJGsG5qn4ZB
 eJQJsQTkJn6ChcmBE5aEDHwjmI290vM7E40v6RHgGNTynmxxHeoeyoP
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

Introduce the video scaler hardware block.

Move video scaling filter configuration, phase calculation and scaler setup
operations into a dedicated block implementation.

Keep video scaling independent from the video memory interface and AFBC
decoder blocks.

Signed-off-by: Ao Xu <ao.xu@amlogic.com>
---
 drivers/gpu/drm/meson/blocks/meson_video_scaler.c | 324 ++++++++++++++++++++++
 1 file changed, 324 insertions(+)

diff --git a/drivers/gpu/drm/meson/blocks/meson_video_scaler.c b/drivers/gpu/drm/meson/blocks/meson_video_scaler.c
new file mode 100644
index 000000000000..248301ebdb49
--- /dev/null
+++ b/drivers/gpu/drm/meson/blocks/meson_video_scaler.c
@@ -0,0 +1,324 @@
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
+static int meson_vd_scaler_init(struct meson_vpu_block *block,
+				 struct meson_vpu_pipeline *pipe)
+{
+	/* The video scaler has no independent software resources. */
+	return 0;
+}
+
+static void meson_vd_scaler_enable(struct meson_vpu_block *block,
+				   struct meson_vpu_pipeline_state *pipe_st)
+{
+	/* setup_block writes VPP_SC_MISC with the video scaler enable bits. */
+}
+
+static void meson_vd_scaler_disable(struct meson_vpu_block *block,
+				    struct meson_vpu_pipeline_state *pipe_st)
+{
+	struct meson_rdma_channel *channel = pipe_st->pipeline->rdma_handle;
+	u32 mask = VPP_SC_TOP_EN_ENABLE | VPP_SC_HSC_EN_ENABLE |
+		   VPP_SC_VSC_EN_ENABLE;
+
+	/* Preserve VPP_SC_VD_EN_ENABLE, which is also used by OSD scaling. */
+	meson_rdma_write_register_bits(channel, mask, 0, VPP_SC_MISC);
+}
+
+static const uint8_t skip_tab[6] = {
+	0x24, 0x04, 0x68, 0x48, 0x28, 0x08,
+};
+
+static void meson_overlay_get_vertical_phase(unsigned int ratio_y, int *phase,
+					     int *repeat, bool interlace)
+{
+	int offset_in = 0;
+	int offset_out = 0;
+	int repeat_skip = 0;
+
+	if (!interlace && ratio_y > (1 << 18))
+		offset_out = (1 * ratio_y) >> 10;
+
+	while ((offset_in + (4 << 8)) <= offset_out) {
+		repeat_skip++;
+		offset_in += 4 << 8;
+	}
+
+	*phase = (offset_out - offset_in) >> 2;
+
+	if (*phase > 0x100)
+		repeat_skip++;
+
+	*phase = *phase & 0xff;
+
+	if (repeat_skip > 5)
+		repeat_skip = 5;
+
+	*repeat = skip_tab[repeat_skip];
+}
+
+static void meson_vd_scaler_setup(struct meson_vpu_block *block,
+				  struct meson_vpu_pipeline_state *pipe_st)
+{
+	struct meson_rdma_channel *rdma_channel;
+	struct meson_vpu_plane_info *info;
+	int video_top, video_left, video_width, video_height;
+	unsigned int vd_start_lines, vd_end_lines;
+	unsigned int hd_start_lines, hd_end_lines;
+	unsigned int crtc_height, crtc_width;
+	unsigned int vsc_startp, vsc_endp;
+	unsigned int hsc_startp, hsc_endp;
+	unsigned int crop_top, crop_left;
+	int vphase, vphase_repeat_skip;
+	unsigned int ratio_x, ratio_y;
+	int temp_height, temp_width;
+	unsigned int w_in, h_in;
+	int afbc_left, afbc_right;
+	int afbc_top_src, afbc_bottom_src;
+	int afbc_top, afbc_bottom;
+	int temp, start, end;
+	bool interlace_mode;
+	u32 reg_offset = block->variant->reg_offset;
+
+	rdma_channel = pipe_st->pipeline->rdma_handle;
+	info = &pipe_st->plane_info[1];
+	interlace_mode = info->interlace;
+
+	crtc_height = info->mode_height;
+	crtc_width = info->mode_width;
+
+	w_in = fixed16_to_int(info->src_w);
+	h_in = fixed16_to_int(info->src_h);
+	crop_top = fixed16_to_int(info->src_y);
+	crop_left = fixed16_to_int(info->src_x);
+
+	video_top = info->dst_y;
+	video_left = info->dst_x;
+	video_width = info->dst_w;
+	video_height = info->dst_h;
+
+	DRM_DEBUG("crtc_width %d crtc_height %d interlace %d\n",
+		  crtc_width, crtc_height, interlace_mode);
+	DRM_DEBUG("w_in %d h_in %d crop_top %d crop_left %d\n",
+		  w_in, h_in, crop_top, crop_left);
+	DRM_DEBUG("video top %d left %d width %d height %d\n",
+		  video_top, video_left, video_width, video_height);
+
+	if (!video_width || !video_height)
+		return;
+
+	ratio_x = (w_in << 18) / video_width;
+	ratio_y = (h_in << 18) / video_height;
+
+	if (ratio_x * video_width < (w_in << 18))
+		ratio_x++;
+
+	DRM_DEBUG("ratio x 0x%x y 0x%x\n", ratio_x, ratio_y);
+
+	meson_overlay_get_vertical_phase(ratio_y, &vphase, &vphase_repeat_skip,
+					 interlace_mode);
+
+	DRM_DEBUG("vphase 0x%x skip %d\n", vphase, vphase_repeat_skip);
+
+	/* Vertical */
+
+	start = video_top + video_height / 2 - ((h_in << 17) / ratio_y);
+	end = (h_in << 18) / ratio_y + start - 1;
+
+	if (video_top < 0 && start < 0)
+		vd_start_lines = (-(start) * ratio_y) >> 18;
+	else if (start < video_top)
+		vd_start_lines = ((video_top - start) * ratio_y) >> 18;
+	else
+		vd_start_lines = 0;
+
+	if (video_top < 0)
+		temp_height = min_t(unsigned int,
+				    video_top + video_height - 1,
+				    crtc_height - 1);
+	else
+		temp_height = min_t(unsigned int,
+				    video_top + video_height - 1,
+				    crtc_height - 1) - video_top + 1;
+
+	temp = vd_start_lines + (temp_height * ratio_y >> 18);
+	vd_end_lines = (temp <= (h_in - 1)) ? temp : (h_in - 1);
+
+	vd_start_lines += crop_left;
+	vd_end_lines += crop_left;
+
+	/*
+	 * TOFIX: Input frames are handled and scaled like progressive frames,
+	 * proper handling of interlaced field input frames need to be figured
+	 * out using the proper framebuffer flags set by userspace.
+	 */
+	if (interlace_mode) {
+		start >>= 1;
+		end >>= 1;
+	}
+
+	vsc_startp = max_t(int, start,
+			   max_t(int, 0, video_top));
+	vsc_endp = min_t(int, end,
+			 min_t(int, crtc_height - 1,
+			       video_top + video_height - 1));
+
+	DRM_DEBUG("vsc startp %d endp %d start_lines %d end_lines %d\n",
+		 vsc_startp, vsc_endp, vd_start_lines, vd_end_lines);
+
+	afbc_top = round_down(vd_start_lines, 4);
+	afbc_bottom = round_up(vd_end_lines + 1, 4);
+	afbc_top_src = 0;
+	afbc_bottom_src = round_up(h_in + 1, 4);
+
+	DRM_DEBUG("afbc top %d (src %d) bottom %d (src %d)\n",
+		  afbc_top, afbc_top_src, afbc_bottom, afbc_bottom_src);
+
+	/* Horizontal */
+
+	start = video_left + video_width / 2 - ((w_in << 17) / ratio_x);
+	end = (w_in << 18) / ratio_x + start - 1;
+
+	if (video_left < 0 && start < 0)
+		hd_start_lines = (-(start) * ratio_x) >> 18;
+	else if (start < video_left)
+		hd_start_lines = ((video_left - start) * ratio_x) >> 18;
+	else
+		hd_start_lines = 0;
+
+	if (video_left < 0)
+		temp_width = min_t(unsigned int,
+				   video_left + video_width - 1,
+				   crtc_width - 1);
+	else
+		temp_width = min_t(unsigned int,
+				   video_left + video_width - 1,
+				   crtc_width - 1) - video_left + 1;
+
+	temp = hd_start_lines + (temp_width * ratio_x >> 18);
+	hd_end_lines = (temp <= (w_in - 1)) ? temp : (w_in - 1);
+
+	hsc_startp = max_t(int, start, max_t(int, 0, video_left));
+	hsc_endp = min_t(int, end, min_t(int, crtc_width - 1,
+					 video_left + video_width - 1));
+
+	hd_start_lines += crop_top;
+	hd_end_lines += crop_top;
+
+	DRM_DEBUG("hsc startp %d endp %d start_lines %d end_lines %d\n",
+		 hsc_startp, hsc_endp, hd_start_lines, hd_end_lines);
+
+	if (hd_start_lines > 0 || (hd_end_lines < w_in)) {
+		afbc_left = 0;
+		afbc_right = round_up(w_in, 32);
+	} else {
+		afbc_left = round_down(hd_start_lines, 32);
+		afbc_right = round_up(hd_end_lines + 1, 32);
+	}
+
+	DRM_DEBUG("afbc left %d right %d\n", afbc_left, afbc_right);
+
+	meson_rdma_write_register(rdma_channel, VPP_PIC_IN_HEIGHT, h_in);
+	meson_rdma_write_register(rdma_channel, VPP_POSTBLEND_VD1_H_START_END,
+				  VD_H_START(hsc_startp) | VD_H_END(hsc_endp));
+	meson_rdma_write_register(rdma_channel, VPP_POSTBLEND_VD1_V_START_END,
+				  VD_V_START(vsc_startp) | VD_V_END(vsc_endp));
+	meson_rdma_write_register(rdma_channel, VPP_LINE_IN_LENGTH,
+				  hd_end_lines - hd_start_lines + 1);
+	meson_rdma_write_register(rdma_channel, VPP_PREBLEND_H_SIZE,
+				  hd_end_lines - hd_start_lines + 1);
+
+	meson_rdma_write_register(rdma_channel, VPP_SC_MISC, VPP_VSC_BANK_LENGTH(4) |
+			       VPP_HSC_BANK_LENGTH(4) |
+			       VPP_SC_VD_EN_ENABLE |
+			       VPP_SC_TOP_EN_ENABLE |
+			       VPP_SC_HSC_EN_ENABLE |
+			       VPP_SC_VSC_EN_ENABLE);
+	meson_rdma_write_register(rdma_channel, VPP_HSC_REGION12_STARTP,
+				  VD_REGION13_END(0) |
+				  VD_REGION24_START(hsc_startp));
+	meson_rdma_write_register(rdma_channel, VPP_HSC_REGION34_STARTP,
+				  VD_REGION13_END(hsc_startp) |
+				  VD_REGION24_START(hsc_endp - hsc_startp));
+	meson_rdma_write_register(rdma_channel, VPP_HSC_REGION4_ENDP,
+				  hsc_endp - hsc_startp);
+	meson_rdma_write_register(rdma_channel, VPP_HSC_START_PHASE_STEP,
+				  ratio_x << 6);
+	meson_rdma_write_register(rdma_channel, VPP_HSC_REGION1_PHASE_SLOPE, 0);
+	meson_rdma_write_register(rdma_channel, VPP_HSC_REGION3_PHASE_SLOPE, 0);
+	meson_rdma_write_register(rdma_channel, VPP_HSC_PHASE_CTRL,
+				  (1 << 21) | (4 << 16));
+
+	meson_rdma_write_register(rdma_channel, VPP_VSC_REGION12_STARTP, 0);
+	meson_rdma_write_register(rdma_channel, VPP_VSC_REGION34_STARTP,
+				  VD_REGION13_END(vsc_endp - vsc_startp) |
+				  VD_REGION24_START(vsc_endp - vsc_startp));
+	meson_rdma_write_register(rdma_channel, VPP_VSC_REGION4_ENDP,
+				  vsc_endp - vsc_startp);
+	meson_rdma_write_register(rdma_channel, VPP_VSC_START_PHASE_STEP,
+				  ratio_y << 6);
+	meson_rdma_write_register(rdma_channel, VPP_VSC_INI_PHASE,
+				  vphase << 8);
+	meson_rdma_write_register(rdma_channel, VPP_VSC_PHASE_CTRL,
+				  (1 << 13) | (4 << 8) | vphase_repeat_skip);
+
+	meson_rdma_write_register(rdma_channel, VPP_SCALE_COEF_IDX, 0x42);
+
+	meson_rdma_write_register(rdma_channel, reg_offset + VD1_IF0_LUMA_X0,
+				  VD_X_START(hd_start_lines) |
+				  VD_X_END(hd_end_lines));
+	meson_rdma_write_register(rdma_channel, reg_offset + VD1_IF0_CHROMA_X0,
+				  VD_X_START(hd_start_lines >> 1) |
+				  VD_X_END(hd_end_lines >> 1));
+	meson_rdma_write_register(rdma_channel, reg_offset + VD1_IF0_LUMA_Y0,
+				  VD_Y_START(vd_start_lines) |
+				  VD_Y_END(vd_end_lines));
+	meson_rdma_write_register(rdma_channel, reg_offset + VD1_IF0_CHROMA_Y0,
+				  VD_Y_START(vd_start_lines >> 1) |
+				  VD_Y_END(vd_end_lines >> 1));
+
+	meson_rdma_write_register(rdma_channel, reg_offset + VIU_VD1_FMT_W,
+			VD_H_WIDTH(hd_end_lines - hd_start_lines + 1) |
+			VD_V_WIDTH(hd_end_lines/2 - hd_start_lines/2 + 1));
+
+	meson_rdma_write_register(rdma_channel, AFBC_VD_CFMT_W,
+			AFBC_VD_H_WIDTH(afbc_right - afbc_left) |
+			AFBC_VD_V_WIDTH(afbc_right / 2 - afbc_left / 2));
+	meson_rdma_write_register(rdma_channel, AFBC_VD_CFMT_H,
+				  AFBC_VD_HEIGHT((afbc_bottom - afbc_top) / 2));
+	meson_rdma_write_register(rdma_channel, AFBC_SIZE_IN,
+				AFBC_HSIZE_IN(afbc_right - afbc_left) |
+				AFBC_VSIZE_IN(afbc_bottom_src - afbc_top_src));
+	meson_rdma_write_register(rdma_channel, AFBC_SIZE_OUT,
+				AFBC_HSIZE_OUT(afbc_right - afbc_left) |
+				AFBC_VSIZE_OUT(afbc_bottom - afbc_top));
+	meson_rdma_write_register(rdma_channel, AFBC_MIF_HOR_SCOPE,
+				AFBC_MIF_BLK_BGN_H(afbc_left / 32) |
+				AFBC_MIF_BLK_END_H((afbc_right / 32) - 1));
+	meson_rdma_write_register(rdma_channel, AFBC_MIF_VER_SCOPE,
+				AFBC_MIF_BLK_BGN_V(afbc_top / 4) |
+				AFBC_MIF_BLK_END_V((afbc_bottom / 4) - 1));
+	meson_rdma_write_register(rdma_channel, AFBC_PIXEL_HOR_SCOPE,
+				AFBC_DEC_PIXEL_BGN_H(hd_start_lines - afbc_left) |
+				AFBC_DEC_PIXEL_END_H(hd_end_lines - afbc_left));
+	meson_rdma_write_register(rdma_channel, AFBC_PIXEL_VER_SCOPE,
+				AFBC_DEC_PIXEL_BGN_V(vd_start_lines - afbc_top) |
+				AFBC_DEC_PIXEL_END_V(vd_end_lines - afbc_top));
+}
+
+
+const struct meson_vpu_block_ops meson_vd_scaler_ops = {
+	.init_block = meson_vd_scaler_init,
+	.enable_block = meson_vd_scaler_enable,
+	.disable_block = meson_vd_scaler_disable,
+	.setup_block = meson_vd_scaler_setup,
+};

-- 
2.53.0


