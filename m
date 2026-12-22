Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4068606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 22:32:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Um4sbZji
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 546C810F0B3;
	Tue, 22 Dec 2026 22:32:49 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 94BFD10F09B
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 22:32:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5F53C45176;
 Tue, 22 Dec 2026 22:32:32 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797978752;
 b=HPJ+fJ4j9qqpY5biwzGx7mbBOMRwAXY0EUwXhHriUMYnG9tkmtQ2U1zIY24I7b8aT6G2
 oj0uYZsr29iUpdW5wKr96ndxCs3XpSEv7WGS1s0p/cB+Gp8JFnil5QPhVOX3beh1CJWUs
 ZYSJ0R5UqurI+qljkJ/QOSJ/nDQYudhau7gpgqp5N2SWkJgT15CfJHY58zckxdbZ1ybol
 JTpwsz4TyKs+SRM4GCo2QADrV8pffudhd8zb8qIw7LkFTwZlIaOt7B87QJ/c1n/fgy06G
 01UmSOEoUpX0UPxDYRyS5Ku6coiofKfSpQ8GUwA3C1LNhJIqGaw60hmYMGiGWuUhUbw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797978752;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=97QfWZbKeR99lnAFQ6s2OjiT9NIvaNyZYrwu8gDG4nk=;
 b=ALlUrBsFI41LuGw4XU0WQBIxGVv0W5tyoJWywj5j6LmVioGhNIf2jmczITU8qEE6B+Hp
 I7/f5cimHbmp1bSzDgclOrVmyv08Lbd8s2+VfJIsbmE6ffoFNuTVyN9kUeBAsA9u7nkPQ
 hcGGg25sSkUbw5zzFjDA0+p+iNwPUiMFDbjHReMw8YRR9nNOfR8RMParudZGNFo73cWUu
 6HttsCDzNNiiZEN4DYZ3K7fvola2EQ8z2MJjkVI8Rf39kLT4RI5Nt/MR7crBjoWxwuj6u
 n6wDt9EDpk5ScXVSyjrsLDnF7ByuphWsDMAQu2Co8uCmbEVkfTjKFDMsU06mPUaa0XA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 057911F000DC;
 Tue, 22 Dec 2026 22:32:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797978752;
 bh=97QfWZbKeR99lnAFQ6s2OjiT9NIvaNyZYrwu8gDG4nk=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=Um4sbZjiYo1tY/FIZskXGUGgLQwLCCmjARyWCVPF+cUa4R/8/Vs6JpCR/u6zFibul
 nY2+tYIFLIL7rYmuEQgGFLZIvYgRj/VqVdfvrplJCiUQCb/XIP4VF+1osljC6IYTmy
 2AreEr2s1xkTKADCSiSaExXlug0M4obqQeeU71vmandzalm12PfHTl19AYPPWAS8yD
 74bWSldOhuYiFEg186qbUvHLlhsmLciS9DMl7pCA9ecigEovFSss+fQVSS8KcfyIIF
 ERwL+vPWLEJ12mCT145B9mNXr2PgquWQGRMIwcNCkA2M467SEmjJs4CoM7eBtmerGE
 JoH5XEvCDZXEQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 8323A56BB8;
 Tue, 22 Dec 2026 22:32:30 +0000 (UTC)
From: Ronald Claveau via B4 Relay
 <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Tue, 22 Dec 2026 23:29:52 +0100
Subject: [PATCH RFT 3/7] drm/meson: add legacy clkc provider lookup for old DTs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261222-aml-drm-to-ccf-v1-3-da0a6effd5ab@aliel.fr>
References: <20261222-aml-drm-to-ccf-v1-0-da0a6effd5ab@aliel.fr>
In-Reply-To: <20261222-aml-drm-to-ccf-v1-0-da0a6effd5ab@aliel.fr>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Lucas Tanure <tanure@linux.com>, dri-devel@lists.freedesktop.org, 
 linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Ronald Claveau <linux-kernel-dev@aliel.fr>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=10093;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=1z8kP7A/s1uuTYwbh559pjBinz/qxjmVx6blN4amWEQ=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7bWr3Kj8jOHZB6vseV64PhOg8WZ4+CiE783KJ40/v4oU
 OnAuWkHOkpZGMS4GGTFFFn651qeeHf56Jmve9RTYOawMoEMYeDiFICJbFnHyHCUt0l+5+xVps9e
 zf7/NizY6XgGe2mA2BQJKfm/b+JuHWxh+J82Q1U+KqXsr3Ll0RkeHJFOWsb/bhrxdnX+85lyI/j
 XaV4A
X-Developer-Key: i=linux-kernel-dev@aliel.fr; a=openpgp;
 fpr=DFD863F61375BF917F0012173953305EF1D0EC3E
X-Endpoint-Received: by B4 Relay for linux-kernel-dev@aliel.fr/default with
 auth_id=744
X-Original-From: Ronald Claveau <linux-kernel-dev@aliel.fr>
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
Reply-To: linux-kernel-dev@aliel.fr
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

Device trees that predate the "clocks" and "clock-names" properties of
the VPU node do not describe the video clocks. Keep such platforms
working by looking the clocks up directly in the clock controller node
when the properties are absent.

Add a per-SoC table mapping each clock of the video clock tree to its
clock controller ID (GX and G12A families), and the compatible string
of the clock controller to search for. meson_drm_get_clks() first tries
the clocks described in the VPU node, and falls back to the clock
controller lookup with a warning otherwise.

The GX and G12A clock controller bindings headers define the same
CLKID_* names with different values, so the two ID tables live in
separate compilation units.

This legacy path is only meant to keep old device trees (downstream,
bootloader-provided) booting, and can be dropped once they are no
longer a concern.

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 drivers/gpu/drm/meson/Makefile         |  1 +
 drivers/gpu/drm/meson/meson_drm_g12a.c | 30 +++++++++++
 drivers/gpu/drm/meson/meson_drm_gx.c   | 30 +++++++++++
 drivers/gpu/drm/meson/meson_drv.c      | 95 +++++++++++++++++++++++++++++++++-
 drivers/gpu/drm/meson/meson_drv.h      | 17 ++++++
 5 files changed, 171 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/meson/Makefile b/drivers/gpu/drm/meson/Makefile
index 43071bdbd4b9..17ec65379e43 100644
--- a/drivers/gpu/drm/meson/Makefile
+++ b/drivers/gpu/drm/meson/Makefile
@@ -3,6 +3,7 @@ meson-drm-y := meson_drv.o meson_plane.o meson_crtc.o meson_encoder_cvbs.o
 meson-drm-y += meson_viu.o meson_vpp.o meson_venc.o meson_vclk.o meson_overlay.o
 meson-drm-y += meson_rdma.o meson_osd_afbcd.o
 meson-drm-y += meson_encoder_hdmi.o meson_encoder_dsi.o
+meson-drm-y += meson_drm_g12a.o meson_drm_gx.o
 
 obj-$(CONFIG_DRM_MESON) += meson-drm.o
 obj-$(CONFIG_DRM_MESON_DW_HDMI) += meson_dw_hdmi.o
diff --git a/drivers/gpu/drm/meson/meson_drm_g12a.c b/drivers/gpu/drm/meson/meson_drm_g12a.c
new file mode 100644
index 000000000000..8e31ece6b19a
--- /dev/null
+++ b/drivers/gpu/drm/meson/meson_drm_g12a.c
@@ -0,0 +1,30 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+
+#include <dt-bindings/clock/g12a-clkc.h>
+#include "meson_drv.h"
+
+const struct meson_drm_clk_ids g12a_hdmi_clk_ids = {
+	.ids = {
+		[MESON_CLK_VCLK_DIV] = CLKID_VCLK_DIV,
+		[MESON_CLK_VCLK_DIV1] = CLKID_VCLK_DIV1,
+		[MESON_CLK_VCLK2_DIV] = CLKID_VCLK2_DIV,
+		[MESON_CLK_VCLK2_DIV1] = CLKID_VCLK2_DIV1,
+		[MESON_CLK_CTS_ENCI_SEL] = CLKID_CTS_ENCI_SEL,
+		[MESON_CLK_CTS_ENCI] = CLKID_CTS_ENCI,
+		[MESON_CLK_CTS_ENCP] = CLKID_CTS_ENCP,
+		[MESON_CLK_CTS_VDAC] = CLKID_CTS_VDAC,
+		[MESON_CLK_HDMI_TX] = CLKID_HDMI_TX,
+		[MESON_CLK_HDMI_PLL_DCO] = CLKID_HDMI_PLL_DCO,
+		[MESON_CLK_HDMI_PLL_OD] = CLKID_HDMI_PLL_OD,
+		[MESON_CLK_HDMI_PLL_OD2] = CLKID_HDMI_PLL_OD2,
+		[MESON_CLK_HDMI_PLL] = CLKID_HDMI_PLL,
+		[MESON_CLK_VID_PLL] = CLKID_VID_PLL,
+		[MESON_CLK_VID_PLL_DIV] = CLKID_VID_PLL_DIV,
+		[MESON_CLK_VPU_INTR] = CLKID_VPU_INTR,
+	},
+	.legacy_ids = {
+		[MESON_CLK_VCLK_SEL] = CLKID_VCLK_SEL,
+		[MESON_CLK_VCLK2_SEL] = CLKID_VCLK2_SEL,
+		[MESON_CLK_CTS_VDAC_SEL] = CLKID_CTS_VDAC_SEL,
+	}
+};
diff --git a/drivers/gpu/drm/meson/meson_drm_gx.c b/drivers/gpu/drm/meson/meson_drm_gx.c
new file mode 100644
index 000000000000..96d4e198ce1d
--- /dev/null
+++ b/drivers/gpu/drm/meson/meson_drm_gx.c
@@ -0,0 +1,30 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+
+#include <dt-bindings/clock/gxbb-clkc.h>
+#include "meson_drv.h"
+
+const struct meson_drm_clk_ids gx_hdmi_clk_ids = {
+	.ids = {
+		[MESON_CLK_VCLK_DIV] = CLKID_VCLK_DIV,
+		[MESON_CLK_VCLK_DIV1] = CLKID_VCLK_DIV1,
+		[MESON_CLK_VCLK2_DIV] = CLKID_VCLK2_DIV,
+		[MESON_CLK_VCLK2_DIV1] = CLKID_VCLK2_DIV1,
+		[MESON_CLK_CTS_ENCI_SEL] = CLKID_CTS_ENCI_SEL,
+		[MESON_CLK_CTS_ENCI] = CLKID_CTS_ENCI,
+		[MESON_CLK_CTS_ENCP] = CLKID_CTS_ENCP,
+		[MESON_CLK_CTS_VDAC] = CLKID_CTS_VDAC,
+		[MESON_CLK_HDMI_TX] = CLKID_HDMI_TX,
+		[MESON_CLK_HDMI_PLL_DCO] = CLKID_HDMI_PLL_DCO,
+		[MESON_CLK_HDMI_PLL_OD] = CLKID_HDMI_PLL_OD,
+		[MESON_CLK_HDMI_PLL_OD2] = CLKID_HDMI_PLL_OD2,
+		[MESON_CLK_HDMI_PLL] = CLKID_HDMI_PLL,
+		[MESON_CLK_VID_PLL] = CLKID_VID_PLL,
+		[MESON_CLK_VID_PLL_DIV] = CLKID_VID_PLL_DIV,
+		[MESON_CLK_VPU_INTR] = CLKID_VPU_INTR,
+	},
+	.legacy_ids = {
+		[MESON_CLK_VCLK_SEL] = CLKID_VCLK_SEL,
+		[MESON_CLK_VCLK2_SEL] = CLKID_VCLK2_SEL,
+		[MESON_CLK_CTS_VDAC_SEL] = CLKID_CTS_VDAC_SEL,
+	}
+};
diff --git a/drivers/gpu/drm/meson/meson_drv.c b/drivers/gpu/drm/meson/meson_drv.c
index 392f4f4ca08f..da685975a333 100644
--- a/drivers/gpu/drm/meson/meson_drv.c
+++ b/drivers/gpu/drm/meson/meson_drv.c
@@ -197,16 +197,82 @@ static const struct meson_drm_soc_attr meson_drm_soc_attrs[] = {
 	},
 };
 
-static int meson_drm_get_clks(struct device *dev, struct meson_drm *priv)
+static void meson_clk_put(void *data)
+{
+	clk_put(data);
+}
+
+static struct clk *meson_drm_get_clk(struct device *dev,
+				     const struct of_device_id *clkc_match,
+				     const unsigned int id)
+{
+	struct of_phandle_args args = { .args_count = 1, .args[0] = id };
+	struct clk *clk;
+	int ret;
+
+	args.np = of_find_matching_node(NULL, clkc_match);
+	if (!args.np)
+		return ERR_PTR(-ENODEV);
+
+	clk = of_clk_get_from_provider(&args);
+	of_node_put(args.np);
+	if (IS_ERR(clk))
+		return clk;
+
+	ret = devm_add_action_or_reset(dev, meson_clk_put, clk);
+	if (ret)
+		return ERR_PTR(ret);
+
+	return clk;
+}
+
+static int meson_drm_get_provider_clks(struct device *dev,
+					    const struct of_device_id *clkc_match,
+					    const struct meson_drm_clk_ids *clk_ids,
+					    struct meson_drm *priv)
 {
 	int i;
 
+	for (i = 0; i < MESON_CLK_COUNT; i++) {
+		priv->clks[i].clk = meson_drm_get_clk(dev, clkc_match,
+						  clk_ids->ids[i]);
+		if (IS_ERR(priv->clks[i].clk))
+			return PTR_ERR(priv->clks[i].clk);
+	}
+
+	return 0;
+}
+
+static int meson_drm_get_clks(struct device *dev,
+			      const struct meson_drm_match_data *match,
+			      struct meson_drm *priv)
+{
+	struct clk *vclk_sel, *vclk2_sel, *vdac_sel;
+	int i, ret;
+
 	for (i = 0; i < MESON_CLK_COUNT; i++)
 		priv->clks[i].id = meson_drm_clk_names[i];
 
 	if (of_property_present(dev->of_node, "clock-names"))
 		return devm_clk_bulk_get(dev, MESON_CLK_COUNT, priv->clks);
 
+	/* DT legacy (downstream, U-Boot) */
+	dev_warn_once(dev, "no clocks in DT, using legacy clkc provider lookup\n");
+
+	vclk_sel = meson_drm_get_clk(dev, match->clkc_match,
+				     match->clk_ids->legacy_ids[MESON_CLK_VCLK_SEL]);
+	vclk2_sel = meson_drm_get_clk(dev, match->clkc_match,
+				     match->clk_ids->legacy_ids[MESON_CLK_VCLK2_SEL]);
+	vdac_sel = meson_drm_get_clk(dev, match->clkc_match,
+				     match->clk_ids->legacy_ids[MESON_CLK_CTS_VDAC_SEL]);
+
+	ret = meson_drm_get_provider_clks(dev, match->clkc_match, match->clk_ids, priv);
+	if (ret)
+		return ret;
+	clk_set_parent(vclk_sel, priv->clks[MESON_CLK_VID_PLL].clk);
+	clk_set_parent(vclk2_sel, priv->clks[MESON_CLK_VID_PLL].clk);
+	clk_set_parent(vdac_sel, priv->clks[MESON_CLK_VCLK2_DIV1].clk);
+
 	return 0;
 }
 
@@ -273,7 +339,7 @@ static int meson_drv_bind_master(struct device *dev, bool has_components)
 		goto free_drm;
 	}
 
-	ret = meson_drm_get_clks(dev, priv);
+	ret = meson_drm_get_clks(dev, match, priv);
 	if (ret)
 		goto free_drm;
 
@@ -557,22 +623,47 @@ static void meson_drv_remove(struct platform_device *pdev)
 	component_master_del(&pdev->dev, &meson_drv_master_ops);
 }
 
+static const struct of_device_id meson_gxbb_clkc_match[] = {
+	{ .compatible = "amlogic,gxbb-clkc" },
+	{ /* sentinel */ }
+};
+
 static struct meson_drm_match_data meson_drm_gxbb_data = {
 	.compat = VPU_COMPATIBLE_GXBB,
+	.clk_ids = &gx_hdmi_clk_ids,
+	.clkc_match = meson_gxbb_clkc_match,
+};
+
+static const struct of_device_id meson_gxl_clkc_match[] = {
+	{ .compatible = "amlogic,gxl-clkc" },
+	{ /* sentinel */ }
 };
 
 static struct meson_drm_match_data meson_drm_gxl_data = {
 	.compat = VPU_COMPATIBLE_GXL,
+	.clk_ids = &gx_hdmi_clk_ids,
+	.clkc_match = meson_gxl_clkc_match,
 };
 
 static struct meson_drm_match_data meson_drm_gxm_data = {
 	.compat = VPU_COMPATIBLE_GXM,
 	.afbcd_ops = &meson_afbcd_gxm_ops,
+	.clk_ids = &gx_hdmi_clk_ids,
+	.clkc_match = meson_gxl_clkc_match,
+};
+
+static const struct of_device_id meson_g12_clkc_match[] = {
+	{ .compatible = "amlogic,g12a-clkc" },
+	{ .compatible = "amlogic,g12b-clkc" },
+	{ .compatible = "amlogic,sm1-clkc" },
+	{ /* sentinel */ }
 };
 
 static struct meson_drm_match_data meson_drm_g12a_data = {
 	.compat = VPU_COMPATIBLE_G12A,
 	.afbcd_ops = &meson_afbcd_g12a_ops,
+	.clk_ids = &g12a_hdmi_clk_ids,
+	.clkc_match = meson_g12_clkc_match,
 };
 
 static const struct of_device_id dt_match[] = {
diff --git a/drivers/gpu/drm/meson/meson_drv.h b/drivers/gpu/drm/meson/meson_drv.h
index 5b34c159cace..1545eb5a3982 100644
--- a/drivers/gpu/drm/meson/meson_drv.h
+++ b/drivers/gpu/drm/meson/meson_drv.h
@@ -52,9 +52,23 @@ enum meson_drm_clk {
 	MESON_CLK_COUNT,
 };
 
+enum meson_drm_legacy_clk {
+	MESON_CLK_VCLK_SEL,
+	MESON_CLK_VCLK2_SEL,
+	MESON_CLK_CTS_VDAC_SEL,
+	MESON_LEGACY_CLK_COUNT,
+};
+
+struct meson_drm_clk_ids {
+	unsigned int ids[MESON_CLK_COUNT];
+	unsigned int legacy_ids[MESON_LEGACY_CLK_COUNT];
+};
+
 struct meson_drm_match_data {
 	enum vpu_compatible compat;
 	struct meson_afbcd_ops *afbcd_ops;
+	const struct of_device_id *clkc_match;
+	const struct meson_drm_clk_ids *clk_ids;
 };
 
 struct meson_drm_soc_limits {
@@ -199,6 +213,9 @@ struct meson_drm {
 	struct clk_bulk_data clks[MESON_CLK_COUNT];
 };
 
+extern const struct meson_drm_clk_ids gx_hdmi_clk_ids;
+extern const struct meson_drm_clk_ids g12a_hdmi_clk_ids;
+
 static inline int meson_vpu_is_compatible(struct meson_drm *priv,
 					  enum vpu_compatible family)
 {

-- 
2.56.1


