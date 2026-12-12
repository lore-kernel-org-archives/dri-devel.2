Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68C11606A327
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 20:46:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E7SUjzXo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CBCD010F0A1;
	Sat, 12 Dec 2026 20:46:26 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C2D4710F0A6
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 20:46:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A8EDF61DD9;
 Sat, 12 Dec 2026 20:46:00 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797108360;
 b=ZD8qwIPqHAr+vzruNg7NwyorBdHfE0/bdRD0PvdZQAopjMTWNVcZuovm36M1BAirxCdN
 cxbxO2KQz2ziNg9PXMkHd4vdyqJ1ElOzd9AZLKOkKpNrKuMY0yIgtcZTpRebO9ZIaHae2
 Lgvi/9QrgZrMgh3PqM8DzmuaMrN0rJO3xYq0oIPy3Cn47pFIysfYBqG6aOOPrp9HcG3fB
 lBtYQ6TDMRjiZmRPYHtf8/1l+Fu7DTSEQR8tQmFYjlPo4nBx5KCFkdHAYDHcyOdMuMl4u
 /ARfGna/Ok8j9M6doHDHSUjbDF1cBSBeHvbMD96rSIXXU0podXnVlNcR1WqxviUYsGg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797108360;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=5pWkAw5lCTjRWZEW7CtJ6O+5U6HQZmhAfIyNQFo1LD4=;
 b=Qw2jJJ57e948bhSjyfG+0CF1WBYu5xTlbHYmsr2y8pPaIUlDdRBpqgCZ/kfjA0AMD2RQ
 mKKAt0thoGdy4iSB6IXZ7dlJR9qZ8G2XQ+vzAaxnAhEOQA8bycaxSO9jkJ1NHuvk6GbQ2
 MH+EtDEZIYtgePT3duhHEEoDlzcpiZhMXNrfsSCHZPB5AQD20/GMIsoM8QscBdbF/GRKR
 E1i3vztw2xS1Id/AGOvAq+QEQKaXyKXO/TNM6iU/t8pvOWCgyovthZubP2ktRfl+XOQ4n
 t3peHziOW9LedgamRzfi/ov+h5NGanztgWUxKdzpHVQPHWmNWF8YdZOQ+c2JVBzMxAw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id A65BD1F01572;
 Sat, 12 Dec 2026 20:45:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797108360;
 bh=5pWkAw5lCTjRWZEW7CtJ6O+5U6HQZmhAfIyNQFo1LD4=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=E7SUjzXoq0gqysxQYqTjjCKcNEc4dG9aFQV2Qpa21QFZ/82KkjyIObP1FqQU/FYpT
 DwPotLn4O3fvWIK6NhF8G1Yu1vsiTh3iVa4m/03kecDdUMpxQF7s9y4jemp8rrSYWN
 lS+Dg755Hl1Atm8oFh/Spx7R/cQkT+ikor5wq5rEWeBKlIf41yo+Lsj2PqSXtmwZcu
 l80Go2rX5heL6GqXMhFopFJSF/SNTWxCWHt9qiTam7CBcuVJ1LKU2116Hjjxx3m9Fv
 TOf7IesW9Y8QZHvofj+EHrMKWtY0OYs91aQ2NZH6v8/BinWHdsEydXRPn0Ne1Cayqf
 Z4trHn2sJHtRg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 0A09F530A5;
 Sat, 12 Dec 2026 20:45:56 +0000 (UTC)
From: Ronald Claveau via B4 Relay
 <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Sat, 12 Dec 2026 21:45:11 +0100
Subject: [PATCH RFC/RFT v2 14/18] drm/meson: add legacy clkc provider
 lookup for old DTs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261212-aml_pll_clock-v2-14-e23b60e8a3d8@aliel.fr>
References: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr>
In-Reply-To: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jian Hu <jian.hu@amlogic.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
 Ronald Claveau <linux-kernel-dev@aliel.fr>, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=9300;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=R7effq3m50Uhv0ye2QxGVl4v11WJtrI/RYoyI7zN1fw=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7bspoolMQy2DbVCT+VsIl3EkkTUotpj7gft6gzge+Ree
 uee36uOUhYGMS4GWTFFlv65lifeXT565use9RSYOaxMIEMYuDgFYCJ7XBkZWiea+Tw6t8Ti9oJA
 5rT3m/g/plfF3zk0aV51bpr83LtZTxkZejU5PP13CIienThlfvZ3zklBn8WC/sgf3jFHJvy4okQ
 PHwA=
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
 drivers/gpu/drm/meson/meson_drm_g12a.c | 34 ++++++++++++++++++
 drivers/gpu/drm/meson/meson_drm_gx.c   | 34 ++++++++++++++++++
 drivers/gpu/drm/meson/meson_drv.c      | 64 ++++++++++++++++++++++++++++++++--
 drivers/gpu/drm/meson/meson_drv.h      |  9 +++++
 5 files changed, 139 insertions(+), 3 deletions(-)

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
index 000000000000..c812dd12f204
--- /dev/null
+++ b/drivers/gpu/drm/meson/meson_drm_g12a.c
@@ -0,0 +1,34 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+
+#include <dt-bindings/clock/g12a-clkc.h>
+#include "meson_drv.h"
+
+const struct meson_drm_clk_ids g12a_hdmi_clk_ids = {
+	.ids = {
+		[MESON_CLK_VCLK_SEL] = CLKID_VCLK_SEL,
+		[MESON_CLK_VCLK_DIV] = CLKID_VCLK_DIV,
+		[MESON_CLK_VCLK_DIV1] = CLKID_VCLK_DIV1,
+		[MESON_CLK_VCLK_DIV2] = CLKID_VCLK_DIV2,
+		[MESON_CLK_VCLK_DIV4] = CLKID_VCLK_DIV4,
+		[MESON_CLK_VCLK_DIV6] = CLKID_VCLK_DIV6,
+		[MESON_CLK_VCLK_DIV12] = CLKID_VCLK_DIV12,
+		[MESON_CLK_VCLK2_SEL] = CLKID_VCLK2_SEL,
+		[MESON_CLK_VCLK2_DIV] = CLKID_VCLK2_DIV,
+		[MESON_CLK_VCLK2_DIV1] = CLKID_VCLK2_DIV1,
+		[MESON_CLK_CTS_ENCI_SEL] = CLKID_CTS_ENCI_SEL,
+		[MESON_CLK_CTS_ENCP_SEL] = CLKID_CTS_ENCP_SEL,
+		[MESON_CLK_CTS_VDAC_SEL] = CLKID_CTS_VDAC_SEL,
+		[MESON_CLK_HDMI_TX_SEL] = CLKID_HDMI_TX_SEL,
+		[MESON_CLK_CTS_ENCI] = CLKID_CTS_ENCI,
+		[MESON_CLK_CTS_ENCP] = CLKID_CTS_ENCP,
+		[MESON_CLK_CTS_VDAC] = CLKID_CTS_VDAC,
+		[MESON_CLK_HDMI_TX] = CLKID_HDMI_TX,
+		[MESON_CLK_HDMI_PLL_DCO] = CLKID_HDMI_PLL_DCO,
+		[MESON_CLK_HDMI_PLL_OD] = CLKID_HDMI_PLL_OD,
+		[MESON_CLK_HDMI_PLL_OD2] = CLKID_HDMI_PLL_OD2,
+		[MESON_CLK_HDMI_PLL] = CLKID_HDMI_PLL,
+		[MESON_CLK_VID_PLL] = CLKID_VID_PLL,
+		[MESON_CLK_VID_PLL_SEL] = CLKID_VID_PLL_SEL,
+		[MESON_CLK_VID_PLL_DIV] = CLKID_VID_PLL_DIV,
+	},
+};
diff --git a/drivers/gpu/drm/meson/meson_drm_gx.c b/drivers/gpu/drm/meson/meson_drm_gx.c
new file mode 100644
index 000000000000..8248e01518c6
--- /dev/null
+++ b/drivers/gpu/drm/meson/meson_drm_gx.c
@@ -0,0 +1,34 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+
+#include <dt-bindings/clock/gxbb-clkc.h>
+#include "meson_drv.h"
+
+const struct meson_drm_clk_ids gx_hdmi_clk_ids = {
+	.ids = {
+		[MESON_CLK_VCLK_SEL] = CLKID_VCLK_SEL,
+		[MESON_CLK_VCLK_DIV] = CLKID_VCLK_DIV,
+		[MESON_CLK_VCLK_DIV1] = CLKID_VCLK_DIV1,
+		[MESON_CLK_VCLK_DIV2] = CLKID_VCLK_DIV2,
+		[MESON_CLK_VCLK_DIV4] = CLKID_VCLK_DIV4,
+		[MESON_CLK_VCLK_DIV6] = CLKID_VCLK_DIV6,
+		[MESON_CLK_VCLK_DIV12] = CLKID_VCLK_DIV12,
+		[MESON_CLK_VCLK2_SEL] = CLKID_VCLK2_SEL,
+		[MESON_CLK_VCLK2_DIV] = CLKID_VCLK2_DIV,
+		[MESON_CLK_VCLK2_DIV1] = CLKID_VCLK2_DIV1,
+		[MESON_CLK_CTS_ENCI_SEL] = CLKID_CTS_ENCI_SEL,
+		[MESON_CLK_CTS_ENCP_SEL] = CLKID_CTS_ENCP_SEL,
+		[MESON_CLK_CTS_VDAC_SEL] = CLKID_CTS_VDAC_SEL,
+		[MESON_CLK_HDMI_TX_SEL] = CLKID_HDMI_TX_SEL,
+		[MESON_CLK_CTS_ENCI] = CLKID_CTS_ENCI,
+		[MESON_CLK_CTS_ENCP] = CLKID_CTS_ENCP,
+		[MESON_CLK_CTS_VDAC] = CLKID_CTS_VDAC,
+		[MESON_CLK_HDMI_TX] = CLKID_HDMI_TX,
+		[MESON_CLK_HDMI_PLL_DCO] = CLKID_HDMI_PLL_DCO,
+		[MESON_CLK_HDMI_PLL_OD] = CLKID_HDMI_PLL_OD,
+		[MESON_CLK_HDMI_PLL_OD2] = CLKID_HDMI_PLL_OD2,
+		[MESON_CLK_HDMI_PLL] = CLKID_HDMI_PLL,
+		[MESON_CLK_VID_PLL] = CLKID_VID_PLL,
+		[MESON_CLK_VID_PLL_SEL] = CLKID_VID_PLL_SEL,
+		[MESON_CLK_VID_PLL_DIV] = CLKID_VID_PLL_DIV,
+	},
+};
diff --git a/drivers/gpu/drm/meson/meson_drv.c b/drivers/gpu/drm/meson/meson_drv.c
index 909b6f18a1a8..5cdebde0f924 100644
--- a/drivers/gpu/drm/meson/meson_drv.c
+++ b/drivers/gpu/drm/meson/meson_drv.c
@@ -206,7 +206,54 @@ static const struct meson_drm_soc_attr meson_drm_soc_attrs[] = {
 	},
 };
 
-static int meson_drm_get_clks(struct device *dev, struct meson_drm *priv)
+static void meson_clk_put(void *data)
+{
+	clk_put(data);
+}
+
+static struct clk *meson_drm_get_clk(struct device *dev, const char *clkc_compat,
+				     const unsigned int id)
+{
+	struct of_phandle_args args = { .args_count = 1, .args[0] = id };
+	struct clk *clk;
+	int ret;
+
+	args.np = of_find_compatible_node(NULL, NULL, clkc_compat);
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
+					    const char *clkc_compat,
+					    const struct meson_drm_clk_ids *clk_ids,
+					    struct meson_drm *priv)
+{
+	int i;
+
+	for (i = 0; i < MESON_CLK_COUNT; i++) {
+		priv->clks[i].clk = meson_drm_get_clk(dev, clkc_compat,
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
 {
 	int i;
 
@@ -216,7 +263,10 @@ static int meson_drm_get_clks(struct device *dev, struct meson_drm *priv)
 	if (of_property_present(dev->of_node, "clock-names"))
 		return devm_clk_bulk_get(dev, MESON_CLK_COUNT, priv->clks);
 
-	return 0;
+	/* DT legacy (downstream, U-Boot) */
+	dev_warn_once(dev, "no clocks in DT, using legacy clkc provider lookup\n");
+	return meson_drm_get_provider_clks(dev, match->clkc_compat,
+					   match->clk_ids, priv);
 }
 
 static int meson_drv_bind_master(struct device *dev, bool has_components)
@@ -282,7 +332,7 @@ static int meson_drv_bind_master(struct device *dev, bool has_components)
 		goto free_drm;
 	}
 
-	ret = meson_drm_get_clks(dev, priv);
+	ret = meson_drm_get_clks(dev, match, priv);
 	if (ret)
 		goto free_drm;
 
@@ -568,20 +618,28 @@ static void meson_drv_remove(struct platform_device *pdev)
 
 static struct meson_drm_match_data meson_drm_gxbb_data = {
 	.compat = VPU_COMPATIBLE_GXBB,
+	.clk_ids = &gx_hdmi_clk_ids,
+	.clkc_compat = "amlogic,gxbb-clkc",
 };
 
 static struct meson_drm_match_data meson_drm_gxl_data = {
 	.compat = VPU_COMPATIBLE_GXL,
+	.clk_ids = &gx_hdmi_clk_ids,
+	.clkc_compat = "amlogic,gxl-clkc",
 };
 
 static struct meson_drm_match_data meson_drm_gxm_data = {
 	.compat = VPU_COMPATIBLE_GXM,
 	.afbcd_ops = &meson_afbcd_gxm_ops,
+	.clk_ids = &gx_hdmi_clk_ids,
+	.clkc_compat = "amlogic,gxl-clkc",
 };
 
 static struct meson_drm_match_data meson_drm_g12a_data = {
 	.compat = VPU_COMPATIBLE_G12A,
 	.afbcd_ops = &meson_afbcd_g12a_ops,
+	.clk_ids = &g12a_hdmi_clk_ids,
+	.clkc_compat = "amlogic,g12a-clkc",
 };
 
 static const struct of_device_id dt_match[] = {
diff --git a/drivers/gpu/drm/meson/meson_drv.h b/drivers/gpu/drm/meson/meson_drv.h
index 5ca4d3562db4..eb48b12d8394 100644
--- a/drivers/gpu/drm/meson/meson_drv.h
+++ b/drivers/gpu/drm/meson/meson_drv.h
@@ -61,9 +61,15 @@ enum meson_drm_clk {
 	MESON_CLK_COUNT,
 };
 
+struct meson_drm_clk_ids {
+	unsigned int ids[MESON_CLK_COUNT];
+};
+
 struct meson_drm_match_data {
 	enum vpu_compatible compat;
 	struct meson_afbcd_ops *afbcd_ops;
+	const char *clkc_compat;
+	const struct meson_drm_clk_ids *clk_ids;
 };
 
 struct meson_drm_soc_limits {
@@ -208,6 +214,9 @@ struct meson_drm {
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


