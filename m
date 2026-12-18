Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0D6060A2607
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 13:48:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MA6UdKmo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 318921136F3;
	Fri, 18 Dec 2026 13:48:15 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 81E8F10E18C
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 13:48:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 69665404FF;
 Fri, 18 Dec 2026 13:48:05 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797601685;
 b=UMO/lABeIQbNKRAYrXVnPVv2RSHG6yjF1YkkKnTbQ2y/+d8tikptlS9W/d7rnSMnJXdC
 QeSpxdKa70ZqdDVZ7R+GI74xtF1jlSF8uuQZ61Q9yWEaFAIfC5fyJgu0i+4WkLrEwJQN6
 zYdDIjnANl6b0pWY+UU0id+4bp3JrgnSZQiWUJ//AoepkFaiLNnZnoO0QfNxmVqFMIzw7
 xRQfH54+cp/+Qz3X2uVdmkN8pCI0bilivFWwOg3jSFXwF6rawEmtym6XhxG26zkXkVIGQ
 EJTFsBtsi8cfyAN0aEZUhw+lMiqOtQbkPX/8y9aFO9VIxunWI6KdwpISjQcoNyz1J8w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797601685;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=npO3w6N39UzOd9TRiX6XNLvX/OJtKOW11YNfdd1RsO0=;
 b=HQGaiDZ5QIVAlegyBayEJrNuUs5eXLFYzcRkwvzzwUQstxOfSNBFTOs1zayc2hjGvEvf
 v0aox7bd1VljKr331NAXRLZyokI/tZEJL0N1pDqmCMRUgSTaIO4TSQ68IjPTj2qreMYPs
 XO/Xpz6nCPIqBZgD/pe3nLFG5f6IlevCfr0+HbBw8O0uYP+y28GKLGEVWzyqcT4OPx5sI
 De2vv5cr9N0G+D+1yD8rGEK3yx6CnAwTkY1bxIazWbNQ8Q8HFkcPq6u81aTBBV5q3/Ecb
 xSiXjVybLMgPRuwAjhSPKkXev7xZufllXnUIBHCo7QSZicjY1kxFfh/f5Fx1r9CgqWg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id A471B1F00AF7;
 Fri, 18 Dec 2026 13:48:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797601685;
 bh=npO3w6N39UzOd9TRiX6XNLvX/OJtKOW11YNfdd1RsO0=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=MA6UdKmoU/37HY+hjjZDHBZlmdwS1lHbXVI/Mq2/5Qqe5xpWAy9uMKSpnNpB/GwBy
 BPQkcpg0JHKBViVO6D5SD2YkMznTm9GI9qOFDG+RRHqi7sG3dHLAU/jCgayIyB398i
 jgFhrzo1+twScgvMO/qKNrpPbup0V6CWgN14zu8SInzN32899+ED0JMsEiyXV+YN00
 tC7eTYON0IYZVcpOA75dz14W3da5MkNK75VD9nsmOmRUMcp7vG1O1rXRQxiNnft4Ju
 cAcP6oHVFzm+JlALsuiGFK+As87nRYb2u7g5hIpuBSse00oJJ7+cNdRZJhvJ66N7Xd
 zheKrBD/eTCeA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 20C8355333;
 Fri, 18 Dec 2026 13:48:00 +0000 (UTC)
From: Ao Xu via B4 Relay <devnull+ao.xu.amlogic.com@kernel.org>
Date: Fri, 18 Dec 2026 13:48:04 +0000
Subject: [PATCH 13/20] drm/meson: add OSD blend block
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261218-meson-vpu-pipeline-v1-13-f693ed1dc1d9@amlogic.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797601674; l=3758;
 i=ao.xu@amlogic.com; s=20261218; h=from:subject:message-id;
 bh=kjKWCxW27KrW9JlsnLh15FGIlABBtmgrNYceWo6TScc=;
 b=rA3WCiWarnthLVhNRFaiopWreWj/E5OM1aiiD41JU6oZ5wBRkE04PIJF91+LaGmfD1DeII9K3
 IWQEoxhJh5fA5n6YoPFkqg0vQlC3pY9m5L/zfkLAYcsv28dZ9QkpWqD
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNWANTED_LANGUAGE_BODY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ao Xu <ao.xu@amlogic.com>

Introduce the OSD blending hardware block.

Move OSDBLEND initialization and hardware configuration into a dedicated
block implementation.

Separate OSD blending from the VPP preblend and postblend processing
stages.

Signed-off-by: Ao Xu <ao.xu@amlogic.com>
---
 drivers/gpu/drm/meson/blocks/meson_osd_blend.c | 87 ++++++++++++++++++++++++++
 1 file changed, 87 insertions(+)

diff --git a/drivers/gpu/drm/meson/blocks/meson_osd_blend.c b/drivers/gpu/drm/meson/blocks/meson_osd_blend.c
new file mode 100644
index 000000000000..b0db08848212
--- /dev/null
+++ b/drivers/gpu/drm/meson/blocks/meson_osd_blend.c
@@ -0,0 +1,87 @@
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
+static int meson_osd_blend_init(struct meson_vpu_block *block,
+				 struct meson_vpu_pipeline *pipe)
+{
+	struct meson_rdma_channel *channel = pipe->rdma_handle;
+	u32 val = (u32)VIU_OSD_BLEND_REORDER(0, 1) |
+		  (u32)VIU_OSD_BLEND_REORDER(1, 0) |
+		  (u32)VIU_OSD_BLEND_REORDER(2, 0) |
+		  (u32)VIU_OSD_BLEND_REORDER(3, 0) |
+		  (u32)VIU_OSD_BLEND_DIN_EN(1) |
+		  (u32)VIU_OSD_BLEND1_DIN3_BYPASS_TO_DOUT1 |
+		  (u32)VIU_OSD_BLEND1_DOUT_BYPASS_TO_BLEND2 |
+		  (u32)VIU_OSD_BLEND_DIN0_BYPASS_TO_DOUT0 |
+		  (u32)VIU_OSD_BLEND_BLEN2_PREMULT_EN(1) |
+		  (u32)VIU_OSD_BLEND_HOLD_LINES(4);
+
+	meson_rdma_write_register(channel, VIU_OSD_BLEND_CTRL, val);
+
+	meson_rdma_write_register(channel, VIU_OSD_BLEND_DUMMY_DATA0, 0);
+	return 0;
+}
+
+static void meson_osd_blend_enable(struct meson_vpu_block *block,
+				   struct meson_vpu_pipeline_state *pipe_st)
+{
+	meson_osd_blend_init(block, pipe_st->pipeline);
+}
+
+static void meson_osd_blend_disable(struct meson_vpu_block *block,
+				    struct meson_vpu_pipeline_state *pipe_st)
+{
+	struct meson_rdma_channel *channel = pipe_st->pipeline->rdma_handle;
+
+	meson_rdma_write_register(channel, VIU_OSD_BLEND_CTRL, 0);
+}
+
+static void meson_osd_blend_setup(struct meson_vpu_block *block,
+				  struct meson_vpu_pipeline_state *pipe_st)
+{
+	struct meson_rdma_channel *channel = pipe_st->pipeline->rdma_handle;
+	struct meson_vpu_plane_info *plane_info = &pipe_st->plane_info[0];
+	uint32_t osd_blend_din0_scope_h;
+	uint32_t  osd_blend_din0_scope_v;
+	uint32_t osd_blend0_size;
+	uint32_t osd_blend1_size;
+	u32 dst_y, dst_h;
+
+	if (plane_info->interlace) {
+		dst_y = plane_info->dst_y >> 1;
+		dst_h = plane_info->dst_h >> 1;
+	} else {
+		dst_y = plane_info->dst_y;
+		dst_h = plane_info->dst_h;
+	}
+
+	osd_blend_din0_scope_h = ((plane_info->dst_x + plane_info->dst_w - 1) << 16) |
+				  plane_info->dst_x;
+	osd_blend_din0_scope_v = ((dst_y + dst_h - 1) << 16) | dst_y;
+
+
+	osd_blend0_size = (dst_h << 16) | plane_info->dst_w;
+	osd_blend1_size = (dst_h << 16) | plane_info->dst_w;
+
+	meson_rdma_write_register(channel, VIU_OSD_BLEND_DIN0_SCOPE_H, osd_blend_din0_scope_h);
+	meson_rdma_write_register(channel, VIU_OSD_BLEND_DIN0_SCOPE_V, osd_blend_din0_scope_v);
+	meson_rdma_write_register(channel, VIU_OSD_BLEND_BLEND0_SIZE, osd_blend0_size);
+	meson_rdma_write_register(channel, VIU_OSD_BLEND_BLEND1_SIZE, osd_blend1_size);
+}
+
+/* vpp blend operation for g12a/g12b/sm1 */
+const struct meson_vpu_block_ops meson_osd_blend_ops = {
+	.init_block = meson_osd_blend_init,
+	.enable_block = meson_osd_blend_enable,
+	.disable_block = meson_osd_blend_disable,
+	.setup_block = meson_osd_blend_setup,
+};

-- 
2.53.0


