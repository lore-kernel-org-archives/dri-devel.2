Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3537606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 13:48:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KmHSg9l5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D8CAB1136F6;
	Fri, 18 Dec 2026 13:48:33 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0C0CC10F1FE
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 13:48:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E3D5B45F0E;
 Fri, 18 Dec 2026 13:48:08 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797601688;
 b=zQceLpjNN3ytgwK9c5qCWTGH1ZZ7KH60IiGHn/0vh+23R9nZpoORnGkXuRL1BmMZ39iZ
 6CVqG/lcJ09PwgOP4jHELm5D6UvkyENuknf0/RI35Xr0pLwtGdubE/qwTfKlVEYbmXzte
 3wJ0ACFpnrFBYCO67jgrpgsi9Kux2UpWLl/FSnw/mXkziXbZHxdegS72u0BgkMGFwX6bm
 rAlzQ7YbilJzw6Yllc5YKNnCU9Ls284JaYGZ4VruQHvHilM65i/TWub0lMyjaNQxwxDqS
 g2A3KHGIJI2ijCB1lk6U+WNMl0MSPf1PiazzQnVtTHW/fjsgrKmGDvdux9leoK2GlVw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797601688;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=CTfdmDweDQmYiUR2GzXuM4g7pyeshDKsl56MZ1CYTKU=;
 b=geRYYyEKDfn3txDnr5WMpoSQ1ktFfud9DDbsUPjOqbl4fRIZt0mFLofxXCAlFbanJbfR
 zh4z0EI+CwEsWdY0UyOXSKFwDDBVKDNn4l5fLzY0RXQDdL2jxGDIrCG/JjVQqzJ8Sz00l
 LGVWQalvz2xCsF0yKKHdQasmaf8l5SN0MmTqWAQpAVvlcKwT9elRVWYZ7IoMHF8OUkWy4
 Sowtfgij+Jvnm5yverZL2zPMKkuGoTu67UmE/ObIk/TuJKfXx8el3ygxyccvVEe9+vcuv
 OcVS/R3fg7W1jOHmUZ2Ve8WKoCCkkpqzAPBPRv4Y1I2IJPN8KpOReFfXSx0AmnDqvyA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id ABE451F008B4;
 Fri, 18 Dec 2026 13:48:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797601688;
 bh=CTfdmDweDQmYiUR2GzXuM4g7pyeshDKsl56MZ1CYTKU=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=KmHSg9l51H8aZiv32BSpyQcDEx/+BL+04xl9U5GPz3TYSIYgt/+eHmyBcgqZrEBCj
 ifUuqNuDmYs4+B/SaUGcyMUmz/olVOtDyPqv1MtyXL1tMOHbo5RNOjTIkLa1PHSl5n
 bc8VLdHIePBadbch9K2Fi70g1PlWXrXiYMpDSPlOyo+YwzhajbXmJXKm4Xc2pRH5Wf
 iHPZO3jNhh7dWkKWlglA+3N45tTjijWFmzEWU8NhzcR4quj+Bu/lJIG+LRGGDVB9gH
 XAZ/mIHvwuB01cbtojWBslu6JId/9/l+jr23Qp3lR8CFIa+YEjMOqenmvPf28fGcoz
 ICkBXMW/5ayDw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 073B555340;
 Fri, 18 Dec 2026 13:48:01 +0000 (UTC)
From: Ao Xu via B4 Relay <devnull+ao.xu.amlogic.com@kernel.org>
Date: Fri, 18 Dec 2026 13:48:08 +0000
Subject: [PATCH 17/20] drm/meson: add VPP blend blocks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261218-meson-vpu-pipeline-v1-17-f693ed1dc1d9@amlogic.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797601674; l=6230;
 i=ao.xu@amlogic.com; s=20261218; h=from:subject:message-id;
 bh=nK2I6DtbJODJYSmKRWchGOtn75+yj25YQMzUlLf94Zg=;
 b=o4aWAYzbX8vnvqJZWmHV2OKmTqf7Cop2FtW37ON3XmSZC15mKgOk2s9RlBEBhMOo17GVaBlID
 1l4OQQEvQcNDIrh4exo9NlW2LocDIbSILpFiPQ7VLhIk7MY+gBcw5jy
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

Introduce the VPP preblend and postblend hardware blocks.

Move VPP blending initialization and configuration operations into a
dedicated block implementation.

Keep preblend, postblend and OSD blending as separate hardware blocks
in the VPU pipeline.

Signed-off-by: Ao Xu <ao.xu@amlogic.com>
---
 drivers/gpu/drm/meson/blocks/meson_vpp_blend.c | 143 +++++++++++++++++++++++++
 1 file changed, 143 insertions(+)

diff --git a/drivers/gpu/drm/meson/blocks/meson_vpp_blend.c b/drivers/gpu/drm/meson/blocks/meson_vpp_blend.c
new file mode 100644
index 000000000000..c06248ed0ca5
--- /dev/null
+++ b/drivers/gpu/drm/meson/blocks/meson_vpp_blend.c
@@ -0,0 +1,143 @@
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
+#define MESON_PLANE_OSD1 0
+#define MESON_PLANE_VD1  1
+
+static int meson_vpp_blend_init(struct meson_vpu_block *block,
+				 struct meson_vpu_pipeline *pipe)
+{
+	/* The VPP blend is configured for each atomic pipeline state. */
+	return 0;
+}
+
+static void meson_vpp_blend_enable(struct meson_vpu_block *block,
+				   struct meson_vpu_pipeline_state *pipe_st)
+{
+	struct meson_rdma_channel *channel = pipe_st->pipeline->rdma_handle;
+	struct meson_vpu_plane_info *plane_info = &pipe_st->plane_info[MESON_PLANE_OSD1];
+
+	if (block->variant->caps & BIT(CAP_VPP_BLEND_GXBB)) {
+		/* enable osd*/
+		meson_rdma_write_register_bits(channel, VPP_OSD1_POSTBLEND,
+					       VPP_OSD1_POSTBLEND, VPP_MISC);
+		meson_rdma_write_register(channel, VPP_POSTBLEND_H_SIZE,
+					  plane_info->mode_width);
+		meson_rdma_write_register(channel, VPP_PREBLEND_VD1_V_START_END,
+					  FIELD_PREP(GENMASK(11, 0), 2303));
+		meson_rdma_write_register_bits(channel, VPP_POSTBLEND_ENABLE,
+					       VPP_POSTBLEND_ENABLE, VPP_MISC);
+	} else if (block->variant->caps & BIT(CAP_VPP_BLEND_G12A)) {
+		meson_rdma_write_register(channel, VPP_PREBLEND_VD1_V_START_END,
+					  FIELD_PREP(GENMASK(11, 0), 2303));
+		meson_rdma_write_register(channel, VPP_POSTBLEND_H_SIZE,
+					  plane_info->mode_width |
+					  plane_info->mode_height << 16);
+		meson_rdma_write_register(channel, VPP_OSD1_BLD_H_SCOPE, 0 << 16 |
+					  (plane_info->mode_width - 1));
+		meson_rdma_write_register(channel, VPP_OSD1_BLD_V_SCOPE, 0 << 16 |
+					  (plane_info->mode_height - 1));
+		meson_rdma_write_register(channel, VPP_OUT_H_V_SIZE,
+					  (plane_info->mode_width << 16) |
+					  plane_info->mode_height);
+	}
+}
+
+static void meson_vpp_blend_disable(struct meson_vpu_block *block,
+				    struct meson_vpu_pipeline_state *pipe_st)
+{
+	struct meson_rdma_channel *channel = pipe_st->pipeline->rdma_handle;
+
+	if (block->variant->caps & BIT(CAP_VPP_BLEND_GXBB)) {
+		meson_rdma_write_register_bits(channel, VPP_OSD1_POSTBLEND | VPP_VD1_POSTBLEND |
+			    VPP_VD1_PREBLEND | VPP_POSTBLEND_ENABLE, 0, VPP_MISC);
+	}
+}
+
+static void meson_vpp_blend_setup(struct meson_vpu_block *block,
+				  struct meson_vpu_pipeline_state *pipe_st)
+{
+	struct meson_rdma_channel *channel = pipe_st->pipeline->rdma_handle;
+	struct meson_vpu_plane_info *plane_info = &pipe_st->plane_info[0];
+
+	if (block->variant->caps & BIT(CAP_VPP_BLEND_GXBB)) {
+		/* enable osd*/
+
+		if (pipe_st->block_mask & BIT(MESON_OSD1_MIF)) {
+			meson_rdma_write_register_bits(channel, VPP_OSD1_POSTBLEND,
+						       VPP_OSD1_POSTBLEND,
+						       VPP_MISC);
+		} else {
+			meson_rdma_write_register_bits(channel,
+						       VPP_OSD1_POSTBLEND,
+						       0, VPP_MISC);
+		}
+
+		if (pipe_st->block_mask & BIT(MESON_VD1_MIF)) {
+			meson_rdma_write_register_bits(channel, VPP_VD1_PREBLEND |
+						       VPP_VD1_POSTBLEND |
+						       VPP_COLOR_MNG_ENABLE,
+						       VPP_VD1_PREBLEND |
+						       VPP_VD1_POSTBLEND |
+						       VPP_COLOR_MNG_ENABLE,
+						       VPP_MISC);
+		} else {
+			meson_rdma_write_register_bits(channel, VPP_VD1_PREBLEND |
+						       VPP_VD1_POSTBLEND |
+						       VPP_COLOR_MNG_ENABLE, 0,
+						       VPP_MISC);
+		}
+		meson_rdma_write_register(channel, VPP_POSTBLEND_H_SIZE,
+					  plane_info->mode_width);
+		meson_rdma_write_register(channel, VPP_PREBLEND_VD1_V_START_END,
+					  FIELD_PREP(GENMASK(11, 0), 2303));
+		meson_rdma_write_register_bits(channel, VPP_POSTBLEND_ENABLE,
+					       VPP_POSTBLEND_ENABLE, VPP_MISC);
+	} else if (block->variant->caps & BIT(CAP_VPP_BLEND_G12A)) {
+		meson_rdma_write_register(channel, VPP_PREBLEND_VD1_V_START_END,
+					  FIELD_PREP(GENMASK(11, 0), 2303));
+		meson_rdma_write_register(channel, VPP_POSTBLEND_H_SIZE,
+					  plane_info->mode_width |
+					  plane_info->mode_height << 16);
+		meson_rdma_write_register(channel, VPP_OSD1_BLD_H_SCOPE, 0 << 16 |
+					  (plane_info->mode_width - 1));
+		meson_rdma_write_register(channel, VPP_OSD1_BLD_V_SCOPE, 0 << 16 |
+					  (plane_info->mode_height - 1));
+		if (pipe_st->block_mask & BIT(MESON_VD1_MIF)) {
+			meson_rdma_write_register(channel, VD1_BLEND_SRC_CTRL,
+						  VD_BLEND_PREBLD_SRC_VD1 |
+						  VD_BLEND_PREBLD_PREMULT_EN |
+						  VD_BLEND_POSTBLD_SRC_VD1 |
+						  VD_BLEND_POSTBLD_PREMULT_EN);
+		} else {
+			meson_rdma_write_register(channel, VD1_BLEND_SRC_CTRL, 0);
+		}
+
+		meson_rdma_write_register(channel, VPP_OUT_H_V_SIZE,
+					  plane_info->mode_width << 16 |
+					  plane_info->mode_height);
+		if (pipe_st->block_mask & BIT(MESON_OSD1_MIF))
+			meson_rdma_write_register_bits(channel, 3 << 8, 3 << 8,
+						       OSD1_BLEND_SRC_CTRL);
+		else
+			meson_rdma_write_register_bits(channel, 3 << 8, 0,
+						       OSD1_BLEND_SRC_CTRL);
+	}
+}
+
+/* vd mif operation for g12a/g12b/sm1 */
+const struct meson_vpu_block_ops meson_vpp_blend_ops = {
+	.init_block = meson_vpp_blend_init,
+	.enable_block = meson_vpp_blend_enable,
+	.disable_block = meson_vpp_blend_disable,
+	.setup_block = meson_vpp_blend_setup,
+};

-- 
2.53.0


