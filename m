Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBACE606A332
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 13:48:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=US36hgT5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1F55110F1C2;
	Fri, 18 Dec 2026 13:48:17 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B23E410F1CE
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 13:48:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 340F461829;
 Fri, 18 Dec 2026 13:48:00 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797601679;
 b=zXy7KtyKiGFfj7D9x/8SLhKk8v7DvNtaZa9ZkV3iRt5/AcdgQZCZRyZv2kY20tuU1Non
 +IobkorIL4Tx2R0T0p3CkfUGFUMBjvlsc3xG3B/LRfk9MuJWhHeACBHall+zFF48GtOJ+
 7T9kOUKCXiSK3trnmXBSMao1/clqYZO7G8WCD2DbnXPkCX08psvbCFQEqNdNufEJ4OwZt
 enBGB/5GROExKURkInPvT12vFEanGglo1HGksPfvaACuGRReUhI/xEqcWyUyVKXQLmRYA
 GLGm1dWDE7k0vZ8poboDhVX/+z4GWo4jyd6X3MT9NTSOTTCPSZ0jLmtATU+HcNmKx4Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797601679;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=RpjZSx/SUyIXeH3eCBW04DTWLKgDZQSt8+R544tQlGs=;
 b=bpb/OJYF5OJ5gAuvl9UH535yCJNurXJxXH52B8KS5qhyKL3sN2AZw+gN8wmsu7V2dDpW
 9pTM7O4oHS4VS/pSC8V0YuGyg12I+/6vk0lbhPxGudK7VUrnLRQkSTDGNO3BJLa6YrUvi
 cKJickXEdQmu+Kte4EdvOQSAU2kAUrV0gYkAkmTgK2ubdH5SFbqECBZdLMkXIamiyAy3J
 GGnl3b977FCUIAryHxrX9+TBWvtxwRfEYueWrUk/1erHhtUijfiRO12s6SQWdkwLCSSGR
 Xav3fLIpMvpG7tionGOYTuPn/vzZFh3pV2La9XUq/kYFtd6r4U+HJGAm4t/nBa2AeLg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 0DD871F008B4;
 Fri, 18 Dec 2026 13:47:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797601679;
 bh=RpjZSx/SUyIXeH3eCBW04DTWLKgDZQSt8+R544tQlGs=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=US36hgT5mIaYJqqBOzeLqy2M2sLoTm0kWxzPNL11PLKXQycCMp10nLu5RDj3/MfC0
 H444c5s1e0mS9h+rpnLfXOXD9EpX1j5ToO2tJ6V8JlwMNfSw6j1bbXlSy+NgmltLES
 ywxGvgTUoaa9M18KTOF9Lrakf7JTErYiMo4AxC8qdKMePmD2yUXSpOCCWLur2FDWdT
 ce5CF7s5pDm2BfSKAJjmUcnVbI8KnuWACijf6Li72AAyreN5Ef4xHEiIYzf7CfSSmn
 qFP5xoi36967avHf2Z7Ui7Kowy/ahvXcSKMgcXN3NZ4+8HEotjnoktDAFQsUy+G25U
 djyRa8iWtgFTw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 8A2FC5531B;
 Fri, 18 Dec 2026 13:47:58 +0000 (UTC)
From: Ao Xu via B4 Relay <devnull+ao.xu.amlogic.com@kernel.org>
Date: Fri, 18 Dec 2026 13:47:57 +0000
Subject: [PATCH 06/20] drm/meson: introduce VPU block definitions
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261218-meson-vpu-pipeline-v1-6-f693ed1dc1d9@amlogic.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797601674; l=4456;
 i=ao.xu@amlogic.com; s=20261218; h=from:subject:message-id;
 bh=+NzI2FrQRHiso5fsprbCYE6cKvgdA/PUAQ68EcwiDFs=;
 b=soYD6NiJ0I8RRDesSJC0a6lLa4KRlloQ4TYa5TmHnjWvt29pfr9otUXQI0s1f8NIkeOHmXspZ
 ngkpN/ekA2vCOcadkoV6EliD66xA8DjJpgnUIY49VibhdXFM4/lHsRI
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

Introduce the VPU block abstraction to describe individual hardware blocks
in the Meson display pipeline.

Define block IDs, types, capabilities, operation callbacks and descriptors
to provide a common interface for different hardware blocks.

This provides the foundation for managing SoC-specific VPU hardware
through a unified block interface.

Signed-off-by: Ao Xu <ao.xu@amlogic.com>
---
 drivers/gpu/drm/meson/meson_block.h | 135 ++++++++++++++++++++++++++++++++++++
 1 file changed, 135 insertions(+)

diff --git a/drivers/gpu/drm/meson/meson_block.h b/drivers/gpu/drm/meson/meson_block.h
new file mode 100644
index 000000000000..c8756956c1fd
--- /dev/null
+++ b/drivers/gpu/drm/meson/meson_block.h
@@ -0,0 +1,135 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+/*
+ * Copyright (c) 2026 Amlogic, Inc. All rights reserved.
+ * Author: Ao Xu <ao.xu@amlogic.com>
+ *
+ * Written by:
+ *     Ao Xu <ao.xu@amlogic.com>
+ */
+
+#ifndef __MESON_BLOCK_H
+#define __MESON_BLOCK_H
+
+#include <linux/types.h>
+
+enum meson_vpu_block_id {
+	MESON_OSD1_MIF,
+	MESON_OSD_AFBC,
+	MESON_OSD1_SCALER,
+	MESON_OSDBLEND,
+	MESON_VD1_MIF,
+	MESON_VD_AFBC,
+	MESON_VD1_SCALER,
+	MESON_POSTBLEND,
+	MESON_MAX_BLOCK,
+};
+
+enum meson_vpu_block_type {
+	MESON_BLOCK_OSD_MIF,
+	MESON_BLOCK_OSD_AFBC,
+	MESON_BLOCK_OSD_SCALER,
+	MESON_BLOCK_OSDBLEND,
+	MESON_BLOCK_VIDEO_MIF,
+	MESON_BLOCK_VIDEO_AFBC,
+	MESON_BLOCK_VIDEO_SCALER,
+	MESON_BLOCK_POSTBLEND,
+};
+
+enum meson_vpu_block_cap {
+	CAP_OSD_AFBCD,
+	CAP_OSD_AFBCD_GXM,
+	CAP_OSD_AFBCD_G12A,
+	CAP_VPP_BLEND,
+	CAP_VPP_BLEND_GXBB,
+	CAP_VPP_BLEND_G12A,
+	CAP_MAX = 64,
+};
+
+struct meson_vpu_block;
+struct meson_vpu_block_ops;
+struct meson_vpu_pipeline_state;
+struct meson_vpu_pipeline;
+
+/*
+ * Per-block operations (SoC-specific)
+ */
+struct meson_vpu_block_ops {
+	int (*atomic_check)(struct meson_vpu_block *block,
+			    struct meson_vpu_pipeline_state *pipe_st);
+	int (*init_block)(struct meson_vpu_block *block,
+			   struct meson_vpu_pipeline *pipe);
+	void (*enable_block)(struct meson_vpu_block *block,
+			     struct meson_vpu_pipeline_state *pipe_st);
+	void (*disable_block)(struct meson_vpu_block *block,
+			      struct meson_vpu_pipeline_state *pipe_st);
+	void (*setup_block)(struct meson_vpu_block *block,
+			    struct meson_vpu_pipeline_state *pipe_st);
+	void (*fini_block)(struct meson_vpu_block *block);
+	bool (*format_mod_supported)(struct meson_vpu_block *block,
+				     u32 format, u64 modifier);
+};
+
+struct meson_vpu_block_variant {
+	u32 reg_offset;
+	u64 caps;
+	u64 quirks;
+};
+
+struct meson_vpu_block_desc {
+	enum meson_vpu_block_id id;
+	enum meson_vpu_block_type type;
+	u8 index;
+	const char *name;
+	const struct meson_vpu_block_ops *ops;
+};
+
+struct meson_vpu_plane_desc {
+	u8 plane_index;
+	const enum meson_vpu_block_id *blocks;
+	u32 num_blocks;
+};
+
+struct meson_vpu_pipeline_desc {
+	const char *name;
+
+	const enum meson_vpu_block_id *blocks;
+	u32 num_blocks;
+	const struct meson_vpu_plane_desc *planes;
+	u32 num_planes;
+	const enum meson_vpu_block_id *common_blocks;
+	u32 num_common_blocks;
+};
+
+/*
+ * Hardware block description (static, SoC-specific)
+ */
+struct meson_vpu_block {
+	const struct meson_vpu_block_desc *desc;
+	const struct meson_vpu_block_variant *variant;
+	const struct meson_vpu_block_ops *ops;
+	struct meson_vpu_pipeline *pipeline;
+	bool initialized;
+};
+
+struct meson_vpu_data {
+	const struct meson_vpu_pipeline_desc *pipelines;
+	u32 num_pipelines;
+
+	const struct meson_vpu_block_variant *variants;
+};
+
+extern const struct meson_vpu_data gxbb_vpu_data;
+extern const struct meson_vpu_data gxm_vpu_data;
+extern const struct meson_vpu_data g12_vpu_data;
+extern const struct meson_vpu_block_desc meson_blocks[MESON_MAX_BLOCK];
+
+extern const struct meson_vpu_block_ops meson_osd_mif_ops;
+extern const struct meson_vpu_block_ops meson_osd_afbc_ops;
+extern const struct meson_vpu_block_ops meson_osd_scaler_ops;
+extern const struct meson_vpu_block_ops meson_osd_blend_ops;
+extern const struct meson_vpu_block_ops meson_vpp_blend_ops;
+extern const struct meson_vpu_block_ops meson_vd_mif_ops;
+extern const struct meson_vpu_block_ops meson_vd_afbc_ops;
+extern const struct meson_vpu_block_ops meson_vd_scaler_ops;
+
+#endif

-- 
2.53.0


