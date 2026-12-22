Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B64A0606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 22:33:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eaLiOqmn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0EDE910F0B7;
	Tue, 22 Dec 2026 22:33:13 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B5ECF10F0A1
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 22:32:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B005C61153;
 Tue, 22 Dec 2026 22:32:31 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797978751;
 b=ZhcsxpLFfvgE6gOhXcJ+5iydnkuivWQu9EuUpO6qVkKEOPMr5zGJMROCrshNbjb475nH
 LEO16dX/WDmmQF+NNibdyWGBs6lwoLpNTGzXESTB0wZ7byGrhunKQg7TahQj7xbu3x/D/
 RcMBnd8CO69B6fRsSE2rY/PERN4qhpYyd/5Ta9saF7JeW39cXYz30OduSSDB61e1esqjV
 R13JNXKz3DywAAmEv1bxPq68gwG7RnyA9byj7F2kQnpJjjirAtuS6akfwQtk5KiqKeP8A
 gATKE1+tjEKOrdukf/3V5r5Hx/XAZicYanLfL81arFbIyf0QApzAcDXi8yaskJJORqg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797978751;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=FUSuYMqtOXnE4zlJiTnZR6Rfc6ccptzquC+2JOTbRQc=;
 b=vowTIzf970SdEgA8RU6FwCOkUIkk33mMUjuvpD474fWXiMgW/8mtX6QrFn7EVIncuSgd
 MMxmH7Qf1krh/bn4bXBsZAxAIEDCaIbwLQvwCYp+NTdzVBgXkVy3UMRoQI7+LkhnB8EiX
 5NuC1qLpT8Yc1rMCYKXGgTomCl4Lu3uQvCX1AsFUwFZLVOPbWtin94zBiegXt8hTY7MXp
 eqOGKMgZEqiwd3+fu1cicOScCo43cR/7tn1xzJA7UfjonzQd/9beffTo15ahhUYmHrZK+
 GqdwoDPymaG4M1cPO+VCvE+t4/I9xXwZWC1tMAZzWKpEU1wmXcfAQxyp2KN6FXgQm6g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id C41FA1F000E4;
 Tue, 22 Dec 2026 22:32:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797978751;
 bh=FUSuYMqtOXnE4zlJiTnZR6Rfc6ccptzquC+2JOTbRQc=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=eaLiOqmnhikvxlDLssETdMalj/1Cd1RrJk3dchH+ghNNG/KI6tNjq/AQlSeBkP7pG
 rgFgeSfFf7i4aMcnUGcK6pwGjsvjVRL0Ge/Qmt84a6GyU6nV6B41Rf8NAzUOg0zRLs
 EshkGLAV8Z/edJ53dO3y+BVTN1iedxk1XIwX9qXwilGcGpIFcbkoKvOKubss9rlE9t
 UGxvYl5yivF9x4uSf4cNrYQj5mDg6a2YInbfDlZYNR0Fi6TcK5kLrKUZHfq+mpsS3O
 qO9Vn4pg+Fv8dCoYwT8nKwmgK1rgC2PTVjkIyN8oqXAfgnVbclCJTFlCdKdqmYhs/o
 dXWwTrNhll2LA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 4B62556BB4;
 Tue, 22 Dec 2026 22:32:30 +0000 (UTC)
From: Ronald Claveau via B4 Relay
 <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Tue, 22 Dec 2026 23:29:51 +0100
Subject: [PATCH RFT 2/7] drm/meson: add clock enum and name table
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261222-aml-drm-to-ccf-v1-2-da0a6effd5ab@aliel.fr>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4125;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=/T+JSuTC3uRbVnqXpGfX4lhFvOiwfECYLDu7PVcx1N4=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7bWr7KbDOffyE7qeVVptpfb58KyCi/ben43nZeLSvTC9
 ganGu7oKGVhEONikBVTZOmfa3ni3eWjZ77uUU+BmcPKBDKEgYtTACaS2snwP8bBRn1RlUr06epH
 JxeKOT8I9LGw3MT0Np89KSFh5v8zfYwM8w85MgWJnNRnqvW/za3873zbjzOspo8+ONekb9s7XZi
 bHwA=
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

Add an enum describing the clocks of the video clock tree (HDMI PLL,
vid_pll, VCLK/VCLK2 dividers, ENCI/ENCP/VDAC/HDMI-TX muxes and gates)
together with a table of their names as used in the "clock-names"
property of the VPU node.

Store them in a clk_bulk_data array in struct meson_drm and fetch them
at bind time with devm_clk_bulk_get(). The enum value is used as index
into the array, so users can select a given clock without looking it up
by name.

No functional change yet: the clocks are only acquired here, they are
consumed by the conversion to the common clock framework in a following
patch.

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 drivers/gpu/drm/meson/meson_drv.c | 36 ++++++++++++++++++++++++++++++++++++
 drivers/gpu/drm/meson/meson_drv.h | 23 +++++++++++++++++++++++
 2 files changed, 59 insertions(+)

diff --git a/drivers/gpu/drm/meson/meson_drv.c b/drivers/gpu/drm/meson/meson_drv.c
index 49ff9f1f16d3..392f4f4ca08f 100644
--- a/drivers/gpu/drm/meson/meson_drv.c
+++ b/drivers/gpu/drm/meson/meson_drv.c
@@ -58,6 +58,25 @@
  * - Powering Up HDMI controller and PHY
  */
 
+static const char * const meson_drm_clk_names[MESON_CLK_COUNT] = {
+	[MESON_CLK_VCLK_DIV]		= "vclk_div",
+	[MESON_CLK_VCLK_DIV1]		= "vclk_div1",
+	[MESON_CLK_VCLK2_DIV]		= "vclk2_div",
+	[MESON_CLK_VCLK2_DIV1]		= "vclk2_div1",
+	[MESON_CLK_CTS_ENCI_SEL]	= "cts_enci_sel",
+	[MESON_CLK_CTS_ENCI]		= "cts_enci",
+	[MESON_CLK_CTS_ENCP]		= "cts_encp",
+	[MESON_CLK_CTS_VDAC]		= "cts_vdac",
+	[MESON_CLK_HDMI_TX]		= "hdmi_tx",
+	[MESON_CLK_HDMI_PLL_DCO]	= "hdmi_pll_dco",
+	[MESON_CLK_HDMI_PLL_OD]		= "hdmi_pll_od",
+	[MESON_CLK_HDMI_PLL_OD2]	= "hdmi_pll_od2",
+	[MESON_CLK_HDMI_PLL]		= "hdmi_pll",
+	[MESON_CLK_VID_PLL]		= "vid_pll",
+	[MESON_CLK_VID_PLL_DIV]		= "vid_pll_div",
+	[MESON_CLK_VPU_INTR]		= "vsync",
+};
+
 static const struct drm_mode_config_funcs meson_mode_config_funcs = {
 	.atomic_check        = drm_atomic_helper_check,
 	.atomic_commit       = drm_atomic_helper_commit,
@@ -178,6 +197,19 @@ static const struct meson_drm_soc_attr meson_drm_soc_attrs[] = {
 	},
 };
 
+static int meson_drm_get_clks(struct device *dev, struct meson_drm *priv)
+{
+	int i;
+
+	for (i = 0; i < MESON_CLK_COUNT; i++)
+		priv->clks[i].id = meson_drm_clk_names[i];
+
+	if (of_property_present(dev->of_node, "clock-names"))
+		return devm_clk_bulk_get(dev, MESON_CLK_COUNT, priv->clks);
+
+	return 0;
+}
+
 static int meson_drv_bind_master(struct device *dev, bool has_components)
 {
 	struct platform_device *pdev = to_platform_device(dev);
@@ -241,6 +273,10 @@ static int meson_drv_bind_master(struct device *dev, bool has_components)
 		goto free_drm;
 	}
 
+	ret = meson_drm_get_clks(dev, priv);
+	if (ret)
+		goto free_drm;
+
 	priv->canvas = meson_canvas_get(dev);
 	if (IS_ERR(priv->canvas)) {
 		ret = PTR_ERR(priv->canvas);
diff --git a/drivers/gpu/drm/meson/meson_drv.h b/drivers/gpu/drm/meson/meson_drv.h
index be4b0e4df6e1..5b34c159cace 100644
--- a/drivers/gpu/drm/meson/meson_drv.h
+++ b/drivers/gpu/drm/meson/meson_drv.h
@@ -7,6 +7,7 @@
 #ifndef __MESON_DRV_H
 #define __MESON_DRV_H
 
+#include <linux/clk.h>
 #include <linux/device.h>
 #include <linux/of.h>
 #include <linux/regmap.h>
@@ -31,6 +32,26 @@ enum {
 	MESON_ENC_LAST,
 };
 
+enum meson_drm_clk {
+	MESON_CLK_VCLK_DIV,
+	MESON_CLK_VCLK_DIV1,
+	MESON_CLK_VCLK2_DIV,
+	MESON_CLK_VCLK2_DIV1,
+	MESON_CLK_CTS_ENCI_SEL,
+	MESON_CLK_CTS_ENCI,
+	MESON_CLK_CTS_ENCP,
+	MESON_CLK_CTS_VDAC,
+	MESON_CLK_HDMI_TX,
+	MESON_CLK_HDMI_PLL_DCO,
+	MESON_CLK_HDMI_PLL_OD,
+	MESON_CLK_HDMI_PLL_OD2,
+	MESON_CLK_HDMI_PLL,
+	MESON_CLK_VID_PLL,
+	MESON_CLK_VID_PLL_DIV,
+	MESON_CLK_VPU_INTR,
+	MESON_CLK_COUNT,
+};
+
 struct meson_drm_match_data {
 	enum vpu_compatible compat;
 	struct meson_afbcd_ops *afbcd_ops;
@@ -174,6 +195,8 @@ struct meson_drm {
 		u64 modifier;
 		u32 format;
 	} afbcd;
+
+	struct clk_bulk_data clks[MESON_CLK_COUNT];
 };
 
 static inline int meson_vpu_is_compatible(struct meson_drm *priv,

-- 
2.56.1


