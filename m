Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06FC3606A339
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 13:48:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HP6qZF9m
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9EC1310E18C;
	Fri, 18 Dec 2026 13:48:16 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4038F10F1FC
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 13:48:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1778C414FD;
 Fri, 18 Dec 2026 13:48:08 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797601688;
 b=ACuKIUjKiVpNCtp3bUlp5hnAtOC5ULLqye7LyER+wQGVJGkHudD3MNbAEpWXWfHQS2dO
 wy8g39fRwCOcgKdNZqn+wRD5/7+wpPMmXsl4tve2P14vFuptLTqOpU+bByd447zdt9xL4
 +GJbETVlgjhxiO4RHWdmPgoXonqOoMPDdI50wN1N6WqSnbNLHdzwqQNCeNNQZ5z2bSK/t
 T/6yLOBMBjtfFyRxCFMDpZyUQa3L2+SxNunVEhp1xdM9wu7D1olwXDGjfEEtzs4XvtBFy
 DxlJTQpbrWpbZvC0gaPTraBk1PMn5zF47A6aqhxD0Vs4bLMiWKR36nunKAfRqPtX42g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797601688;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=QYkSYWzWGPiQQptlKCNiwsofTIqpr85SeO3gVCMkdJ0=;
 b=vEtCA2k9wS+hdKGyu6tVrlGW8FZymJBglzdknbUVjrwAsGgeKx94ZyNXBNOnp2R7Ais/
 jh9tOCrB5UP6PSj81nl2XToxrD1rFviIdCcrmlb6QG0B222Jm3bXINpJsklE8+LDB/U2K
 mc0QnZnVi1X+m/AcoMfyARcc485SgXxefS/NNiPf9KCJXb/1KozQ+bklVgJ4FCdpuLTsK
 nsK6XtNBuQvfEaZ+k1nfIbXR20y+Kn3qq+DZVXfpqQM73h1qMcGjVFXaeI8Ns8iXm8vz9
 PCZCyTg2W+BQnAnmVhQdzqnyvETCuKBywCH/FUgIN24agB6PRXGdCAIFKuWPze+r9Zg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id E251D1F00AF9;
 Fri, 18 Dec 2026 13:48:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797601687;
 bh=QYkSYWzWGPiQQptlKCNiwsofTIqpr85SeO3gVCMkdJ0=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=HP6qZF9mhI5jPh56zpeQoTnBcPp7TYDGkbs3+tYQ6z8Hdoq1y50dbtUGCWtA0JmZH
 Ayubioyd6uy95w46YV0Lgxi4hcPTfQ4fUujeNlcC2FzV71UES7NDBqiaRotXLAvdmu
 pHIvcshTQhsozJX0wVvOrOPfXoJvzJaOfcCJ0JvNJ54rCJGE13eulaJhuZT8jfUBlE
 R4NND/Z3Yv40o9GSkw7t1VWFSVe7/z7VQWUppl68/aqwIDvaTnmDxMuhhJQxcYfffQ
 62ji9feO9qJaw9PnnlpWeiIqhhrK5MaWKVyP4EHJPqnZ2EUDwYNhjLmgYTsqgGuIHV
 dSrISmdgMFnwA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 562B355336;
 Fri, 18 Dec 2026 13:48:00 +0000 (UTC)
From: Ao Xu via B4 Relay <devnull+ao.xu.amlogic.com@kernel.org>
Date: Fri, 18 Dec 2026 13:48:05 +0000
Subject: [PATCH 14/20] drm/meson: add video MIF block
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261218-meson-vpu-pipeline-v1-14-f693ed1dc1d9@amlogic.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797601674; l=8514;
 i=ao.xu@amlogic.com; s=20261218; h=from:subject:message-id;
 bh=XujVVKRoXdAVbU/T0ZpKzP358KMCvzCCd/ZmpMWx0v0=;
 b=R7LMONsMrdwIIYAaaHMMn17tTGuLmjPt0gNrkFRuV17A5DxPA9bRo2PtlfiNG5ZWGiH1Eg+aU
 yX6ZvAGsw3IC44X8tmpD/4BZus4O6X+YuFqdg+8MPx7G7/QuooogMx4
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

Introduce the video memory interface block.

Move video MIF initialization, enable, disable and configuration operations
into a dedicated hardware block implementation.

This provides a common interface for managing video input hardware in the
VPU pipeline.

Signed-off-by: Ao Xu <ao.xu@amlogic.com>
---
 drivers/gpu/drm/meson/blocks/meson_video_mif.c | 233 +++++++++++++++++++++++++
 1 file changed, 233 insertions(+)

diff --git a/drivers/gpu/drm/meson/blocks/meson_video_mif.c b/drivers/gpu/drm/meson/blocks/meson_video_mif.c
new file mode 100644
index 000000000000..6543e3a92368
--- /dev/null
+++ b/drivers/gpu/drm/meson/blocks/meson_video_mif.c
@@ -0,0 +1,233 @@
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
+static int meson_vd_mif_init(struct meson_vpu_block *block,
+			      struct meson_vpu_pipeline *pipe)
+{
+
+	return meson_alloc_canvases(pipe->canvas, pipe->canvas_vd, VD_CANVAS_NUM);
+}
+
+static void meson_vd_mif_fini(struct meson_vpu_block *block)
+{
+	struct meson_vpu_pipeline *pipe = block->pipeline;
+
+	meson_free_canvases(pipe->canvas, pipe->canvas_vd, VD_CANVAS_NUM);
+}
+
+static void meson_vd_mif_enable(struct meson_vpu_block *block,
+				struct meson_vpu_pipeline_state *pipe_st)
+{
+	struct meson_rdma_channel *channel = pipe_st->pipeline->rdma_handle;
+	u32 reg = block->variant->reg_offset + VD1_IF0_GEN_REG;
+
+	meson_rdma_write_register_bits(channel, VD_ENABLE, VD_ENABLE, reg);
+}
+
+static void meson_vd_mif_disable(struct meson_vpu_block *block,
+				 struct meson_vpu_pipeline_state *pipe_st)
+{
+	struct meson_rdma_channel *channel = pipe_st->pipeline->rdma_handle;
+	u32 reg = block->variant->reg_offset + VD1_IF0_GEN_REG;
+
+	meson_rdma_write_register_bits(channel, VD_ENABLE, 0, reg);
+}
+
+static void meson_vd_mif_setup(struct meson_vpu_block *block,
+			       struct meson_vpu_pipeline_state *pipe_st)
+{
+	struct drm_framebuffer *fb;
+	struct drm_gem_dma_object *gem;
+	struct meson_rdma_channel *rdma_channel;
+	struct meson_vpu_plane_info *info;
+	struct meson_vpu_pipeline *pipe;
+	u32 fmt_ctrl = 0;
+	u32 gen_reg = 0, gen_reg2 = 0;
+	u32 vd_addr, vd_stride, vd_height;
+	u8 canvas_id[3];
+	u32 canvas0 = 0;
+	u32 reg_offset = block->variant->reg_offset;
+	bool vd1_afbc = false;
+
+	pipe = pipe_st->pipeline;
+	rdma_channel = pipe->rdma_handle;
+	info = &pipe_st->plane_info[1];
+	fb = info->fb;
+	memcpy(canvas_id, &pipe->canvas_vd[pipe->front_idx * 3],
+	       sizeof(canvas_id));
+	pipe->front_idx ^= 1;
+
+	if ((fb->modifier & DRM_FORMAT_MOD_AMLOGIC_FBC(0, 0)) ==
+			    DRM_FORMAT_MOD_AMLOGIC_FBC(0, 0))
+		vd1_afbc = true;
+
+	if (!vd1_afbc) {
+		gen_reg = VD_URGENT_CHROMA | VD_URGENT_LUMA | VD_HOLD_LINES(9) |
+				VD_CHRO_RPT_LASTL_CTRL | VD_ENABLE;
+	}
+
+	/* None will match for AFBC Only formats */
+	switch (fb->format->format) {
+	/* TOFIX DRM_FORMAT_RGB888 should be supported */
+	case DRM_FORMAT_YUYV:
+		gen_reg |= VD_BYTES_PER_PIXEL(1);
+		canvas0 = CANVAS_ADDR2(canvas_id[0]) |
+					CANVAS_ADDR1(canvas_id[0]) |
+					CANVAS_ADDR0(canvas_id[0]);
+		fmt_ctrl = VD_HORZ_Y_C_RATIO(1) | /* /2 */
+				VD_HORZ_FMT_EN |
+				VD_VERT_RPT_LINE0 |
+				VD_VERT_INITIAL_PHASE(12) |
+				VD_VERT_PHASE_STEP(16) | /* /2 */
+				VD_VERT_FMT_EN;
+		break;
+	case DRM_FORMAT_NV12:
+	case DRM_FORMAT_NV21:
+		gen_reg |= VD_SEPARATE_EN;
+		canvas0 = CANVAS_ADDR2(canvas_id[1]) |
+					CANVAS_ADDR1(canvas_id[1]) |
+					CANVAS_ADDR0(canvas_id[0]);
+		if (fb->format->format == DRM_FORMAT_NV12)
+			gen_reg2 = VD_COLOR_MAP(1);
+		else
+			gen_reg2 = VD_COLOR_MAP(2);
+		fmt_ctrl = VD_HORZ_Y_C_RATIO(1) | /* /2 */
+				VD_HORZ_FMT_EN |
+				VD_VERT_RPT_LINE0 |
+				VD_VERT_INITIAL_PHASE(12) |
+				VD_VERT_PHASE_STEP(8) | /* /4 */
+				VD_VERT_FMT_EN;
+		break;
+	case DRM_FORMAT_YUV444:
+	case DRM_FORMAT_YUV422:
+	case DRM_FORMAT_YUV420:
+	case DRM_FORMAT_YUV411:
+	case DRM_FORMAT_YUV410:
+		gen_reg |= VD_SEPARATE_EN;
+		canvas0 = CANVAS_ADDR2(canvas_id[2]) |
+					CANVAS_ADDR1(canvas_id[1]) |
+					CANVAS_ADDR0(canvas_id[0]);
+		switch (fb->format->format) {
+		case DRM_FORMAT_YUV422:
+			fmt_ctrl = VD_HORZ_Y_C_RATIO(1) | /* /2 */
+					VD_HORZ_FMT_EN |
+					VD_VERT_RPT_LINE0 |
+					VD_VERT_INITIAL_PHASE(12) |
+					VD_VERT_PHASE_STEP(16) | /* /2 */
+					VD_VERT_FMT_EN;
+			break;
+		case DRM_FORMAT_YUV420:
+			fmt_ctrl = VD_HORZ_Y_C_RATIO(1) | /* /2 */
+					VD_HORZ_FMT_EN |
+					VD_VERT_RPT_LINE0 |
+					VD_VERT_INITIAL_PHASE(12) |
+					VD_VERT_PHASE_STEP(8) | /* /4 */
+					VD_VERT_FMT_EN;
+			break;
+		case DRM_FORMAT_YUV411:
+			fmt_ctrl = VD_HORZ_Y_C_RATIO(2) | /* /4 */
+					VD_HORZ_FMT_EN |
+					VD_VERT_RPT_LINE0 |
+					VD_VERT_INITIAL_PHASE(12) |
+					VD_VERT_PHASE_STEP(16) | /* /2 */
+					VD_VERT_FMT_EN;
+			break;
+		case DRM_FORMAT_YUV410:
+			fmt_ctrl = VD_HORZ_Y_C_RATIO(2) | /* /4 */
+					VD_HORZ_FMT_EN |
+					VD_VERT_RPT_LINE0 |
+					VD_VERT_INITIAL_PHASE(12) |
+					VD_VERT_PHASE_STEP(8) | /* /4 */
+					VD_VERT_FMT_EN;
+			break;
+		}
+		break;
+	}
+
+	switch (fb->format->num_planes) {
+	case 3:
+		gem = drm_fb_dma_get_gem_obj(fb, 2);
+		vd_addr = gem->dma_addr + fb->offsets[2];
+		vd_stride = fb->pitches[2];
+		vd_height = drm_format_info_plane_height(fb->format,
+						fb->height, 2);
+		DRM_DEBUG("plane 2 addr 0x%x stride %d height %d\n",
+			 vd_addr,
+			 vd_stride,
+			 vd_height);
+		meson_canvas_config(pipe->canvas, canvas_id[2], vd_addr,
+				    vd_stride, vd_height,
+				    MESON_CANVAS_WRAP_NONE,
+				    MESON_CANVAS_BLKMODE_LINEAR,
+				    MESON_CANVAS_ENDIAN_SWAP64);
+		fallthrough;
+	case 2:
+		gem = drm_fb_dma_get_gem_obj(fb, 1);
+		vd_addr = gem->dma_addr + fb->offsets[1];
+		vd_stride = fb->pitches[1];
+		vd_height = drm_format_info_plane_height(fb->format,
+						fb->height, 1);
+		DRM_DEBUG("plane 1 addr 0x%x stride %d height %d\n",
+			 vd_addr,
+			 vd_stride,
+			 vd_height);
+		meson_canvas_config(pipe->canvas, canvas_id[1], vd_addr,
+				    vd_stride, vd_height,
+				    MESON_CANVAS_WRAP_NONE,
+				    MESON_CANVAS_BLKMODE_LINEAR,
+				    MESON_CANVAS_ENDIAN_SWAP64);
+		fallthrough;
+	case 1:
+		gem = drm_fb_dma_get_gem_obj(fb, 0);
+		vd_addr = gem->dma_addr + fb->offsets[0];
+		vd_stride = fb->pitches[0];
+		vd_height = drm_format_info_plane_height(fb->format,
+						     fb->height, 0);
+		DRM_DEBUG("plane 0 addr 0x%x stride %d height %d\n",
+			 vd_addr,
+			 vd_stride,
+			 vd_height);
+		meson_canvas_config(pipe->canvas, canvas_id[0], vd_addr,
+				    vd_stride, vd_height,
+				    MESON_CANVAS_WRAP_NONE,
+				    MESON_CANVAS_BLKMODE_LINEAR,
+				    MESON_CANVAS_ENDIAN_SWAP64);
+	}
+
+	meson_rdma_write_register(rdma_channel, AFBC_ENABLE, 0);
+	meson_rdma_write_register(rdma_channel, reg_offset + VD1_IF0_GEN_REG, gen_reg);
+	meson_rdma_write_register(rdma_channel, reg_offset + VD1_IF0_GEN_REG2, gen_reg2);
+	meson_rdma_write_register(rdma_channel, reg_offset + VIU_VD1_FMT_CTRL, fmt_ctrl);
+
+	meson_rdma_write_register(rdma_channel, reg_offset + VD1_IF0_CANVAS0, canvas0);
+
+	meson_rdma_write_register(rdma_channel, reg_offset + VD1_IF0_RPT_LOOP, 0);
+	meson_rdma_write_register(rdma_channel, reg_offset + VD1_IF0_LUMA0_RPT_PAT,
+				  info->interlace ? 8 : 0);
+	meson_rdma_write_register(rdma_channel, reg_offset + VD1_IF0_CHROMA0_RPT_PAT,
+				  info->interlace ? 8 : 0);
+
+	meson_rdma_write_register(rdma_channel, reg_offset + VD1_IF0_LUMA_PSEL, 0);
+	meson_rdma_write_register(rdma_channel, reg_offset + VD1_IF0_CHROMA_PSEL, 0);
+	meson_rdma_write_register(rdma_channel, reg_offset + VD1_IF0_RANGE_MAP_Y, 0);
+	meson_rdma_write_register(rdma_channel, reg_offset + VD1_IF0_RANGE_MAP_CB, 0);
+	meson_rdma_write_register(rdma_channel, reg_offset + VD1_IF0_RANGE_MAP_CR, 0);
+}
+
+/* vd afbc operation for g12a/g12b/sm1 */
+const struct meson_vpu_block_ops meson_vd_mif_ops = {
+	.init_block = meson_vd_mif_init,
+	.fini_block = meson_vd_mif_fini,
+	.enable_block = meson_vd_mif_enable,
+	.disable_block = meson_vd_mif_disable,
+	.setup_block = meson_vd_mif_setup,
+};

-- 
2.53.0


