Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86643606A69C
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:26:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d+bXIWTE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 87208113877;
	Fri, 18 Dec 2026 16:26:12 +0000 (UTC)
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com
 [209.85.208.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 88A26113874
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 16:26:06 +0000 (UTC)
Received: by mail-lj1-f179.google.com with SMTP id
 38308e7fff4ca-3b01cbdd3c5so17616071fa.2
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 08:26:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797611165; x=1798215965; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XsKUAMIjNDpAS7V6t5qD8dzCqCzsjSsPYZ9DQswNS54=;
 b=d+bXIWTEOhyRuj52AmpQddHgtOHxUOaVhAERlWYPCuXuUpHgJBanSyFFCmdKFqWHgn
 676vv5lZyzItLCNeAcV3058wyDlYbM2QDRG4RIAVgfNrcUPnIw3MJAMu38TjBTC1qV6P
 lIt0ob9p9VEDWsb5B2QQDvD4RXbh3mWv7ZEDkfu4+4FnEaWGxGHKTUxaDlDAIVzE9Hq9
 6J9KvYGQq27r5MOc/Aeaqmv7km1uuxEjqJNnPed4kI+4rwhq7fscMpRw5hhX429UG4Qo
 GTqf2hS3WASNcnqUlfrzkIUn+Ef7pSAMr2IWWiazJrZ8O3DVfaZh7dB0l2HP3Eznh225
 ljvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797611165; x=1798215965;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=XsKUAMIjNDpAS7V6t5qD8dzCqCzsjSsPYZ9DQswNS54=;
 b=zmaP23vIWUnw8J1yYaN6nlmtIOs5dX/e8KPEVe5qpDz35tte1YIXsyc5G83tAuOg/l
 vPRdz0VM4b04a1LrnKFk0FUyAEb6rdwbFidzfvOjGzgHvr9TOw6fUdkrw57ncQF3Fp8m
 fTeN68mlmfq35n+Bii1OuX908jCyDEhaI8QziXT3Ngp40Az9eBcYpr4JhMQGiDEZA0ID
 ZaLZFzr47KqM6KkF0nJwmTppYEsnfkVHuYenmFnzx3POqEov1IH6lq1XmzvSSWamYZqj
 bKk2UB74WdbkE0kKak9VWTfCsjccg+/tGrMi4xIZ1SI4k73ES1UwBVeNIC9sROwZPJFK
 QQWQ==
X-Gm-Message-State: AB4q+uHpyR+ybuH5vLrdStmpO4xFi61VpXGFwXs2e7uuW5vZXZqcJ79v
 42ZQoPob5FaDINzC6o5ICvTl07UPF9y5WBmIIhxTnv61hyy7FhVXw7om
X-Gm-Gg: AZFdTZcVZQZG+SGiIrvTBKK03VMb63eoZoLPG/ZkEAeGze6RMvBYLACMn6zsmle/B7O
 UvmhiURYN1UPaLpe/n6bDnVU50/d5mAjxgaybfhQ+HsIW9o3kTzOyUz8PZ5pEBsoDWMNMrOSIPS
 H4xTi/W86xLGPv/Xfm1Ik1zFOnDmfiWsWVOCCnl5jNSmoGfSahCzYTLFAoCR6RZTWrRcFEBBmld
 6pw8BSQDWjmxXhwt+7uHPbYUFGifRm4tyZWzUvQh3V2wGRVu3owOTO2cKaU20fiAAZ1dDCR2/Ih
 6DcLToFbY76I6jpc0k07Yvvsm8t8klsGLtjQ8uXxyc8NgcqKJTPR0hC8zVqPKoDSOP2EzQ+T0+/
 FZUapykYd5mjeV6+4xDSCwPhWNDMTnmz0ahCCba5iBEyAYUlQWdtPktbXN+ef7peeHVFjLGxL9M
 ryG3ahggk3si32lD2XPbrGicypZGry595Oxo4lTD4SXIPxihn09qoPoPXG1+R/slQHl2x135Lhz
 c71KNH2nDEFBpMdPgLteb1GfyAfW503rvwlt9CxFuYw2x4IQfBZqMQ8mLZFp+ZjnDzeAkhfP5X9
 B6jx9gf4PpFd01MUfWFv0aDdzK8O7lpQ24/HZ3Tf1FcBmXHtxhI8Ys+hRyOUqTrGpolr3bqUFDS
 2WAeweC7saPtlrP5CboCUmRNw/b4hDqRU
X-Received: by 2002:a05:651c:a1a5:b0:3b0:22b1:5f5f with SMTP id
 38308e7fff4ca-3bba270f3a3mr14992151fa.2.1797611164564; 
 Fri, 18 Dec 2026 08:26:04 -0800 (PST)
Received: from xeon ([188.163.112.69]) by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3bb82c1183bsm12371331fa.24.2026.12.18.08.26.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:26:02 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Thierry Reding <thierry.reding@kernel.org>,
 Jonathan Hunter <jonathanh@nvidia.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Mikko Perttunen <mperttunen@nvidia.com>,
 Svyatoslav Ryhel <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v12 11/13] drm/tegra: rgb: Parameterize configuration based on
 bus flags and bus width
Date: Fri, 18 Dec 2026 18:25:05 +0200
Message-ID: <20261218162507.144870-12-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218162507.144870-1-clamor95@gmail.com>
References: <20261218162507.144870-1-clamor95@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Read the RGB endpoint bus-width property during probe (defaulting to 24
bits) to configure base_color_size for 16-, 18-, or 24-bit output,
returning -EINVAL on unsupported widths.

In tegra_rgb_encoder_enable(), read input_bus_cfg.flags from the new
bridge state with defaults for pixel data sample edge (posedge) and
display enable polarity (active-high), and apply pixel data sample and DE
signal polarities to the DC pin output polarity registers.

Reviewed-by: Mikko Perttunen <mperttunen@nvidia.com>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/gpu/drm/tegra/rgb.c | 73 ++++++++++++++++++++++++++++++++++++-
 1 file changed, 71 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/tegra/rgb.c b/drivers/gpu/drm/tegra/rgb.c
index aed9705dbf53c..5b173295b7818 100644
--- a/drivers/gpu/drm/tegra/rgb.c
+++ b/drivers/gpu/drm/tegra/rgb.c
@@ -6,6 +6,7 @@
 
 #include <linux/clk.h>
 #include <linux/of.h>
+#include <linux/of_graph.h>
 
 #include <drm/drm_atomic_helper.h>
 #include <drm/drm_bridge_connector.h>
@@ -16,6 +17,8 @@
 #include "drm.h"
 #include "dc.h"
 
+#define TEGRA_DEFAULT_BUS_WIDTH			18
+
 struct tegra_rgb {
 	struct tegra_output output;
 	struct tegra_dc *dc;
@@ -24,6 +27,8 @@ struct tegra_rgb {
 	struct clk *pll_d2_out0;
 	struct clk *clk_parent;
 	struct clk *clk;
+
+	u32 base_color_size;
 };
 
 static inline struct tegra_rgb *to_rgb(struct tegra_output *output)
@@ -106,9 +111,11 @@ static void tegra_rgb_encoder_enable(struct drm_encoder *encoder,
 	struct tegra_output *output = encoder_to_output(encoder);
 	struct tegra_rgb *rgb = to_rgb(output);
 	struct drm_connector_state *conn_state;
+	struct drm_bridge_state *bridge_state;
 	struct drm_crtc_state *crtc_state;
 	struct drm_connector *connector;
 	struct drm_display_mode *mode;
+	u32 bus_flags = 0;
 	u32 value;
 
 	/* Get mode flags */
@@ -117,12 +124,32 @@ static void tegra_rgb_encoder_enable(struct drm_encoder *encoder,
 	crtc_state = drm_atomic_get_new_crtc_state(state, conn_state->crtc);
 	mode = &crtc_state->adjusted_mode;
 
+	/*
+	 * Read bus flags from the new bridge state during enable so hardware
+	 * polarity registers are programmed alongside the atomic commit state.
+	 */
+	bridge_state = drm_atomic_get_new_bridge_state(state, output->bridge);
+	if (bridge_state)
+		bus_flags = bridge_state->input_bus_cfg.flags;
+
+	if (!bus_flags && output->bridge && output->bridge->timings)
+		bus_flags = output->bridge->timings->input_bus_flags;
+
+	/* Default to DRM_BUS_FLAG_PIXDATA_SAMPLE_POSEDGE if nothing is set */
+	if (!(bus_flags & (DRM_BUS_FLAG_PIXDATA_SAMPLE_POSEDGE |
+			   DRM_BUS_FLAG_PIXDATA_SAMPLE_NEGEDGE)))
+		bus_flags |= DRM_BUS_FLAG_PIXDATA_SAMPLE_POSEDGE;
+
+	/* Default to DRM_BUS_FLAG_DE_HIGH if nothing is set */
+	if (!(bus_flags & (DRM_BUS_FLAG_DE_HIGH | DRM_BUS_FLAG_DE_LOW)))
+		bus_flags |= DRM_BUS_FLAG_DE_HIGH;
+
 	tegra_dc_write_regs(rgb->dc, rgb_enable, ARRAY_SIZE(rgb_enable));
 
 	value = DE_SELECT_ACTIVE | DE_CONTROL_NORMAL;
 	tegra_dc_writel(rgb->dc, value, DC_DISP_DATA_ENABLE_OPTIONS);
 
-	/* configure H- and V-sync signal polarities */
+	/* configure H- and V-sync and pixel data sample polarities */
 	value = tegra_dc_readl(rgb->dc, DC_COM_PIN_OUTPUT_POLARITY(1));
 
 	if (mode->flags & DRM_MODE_FLAG_NHSYNC)
@@ -135,13 +162,33 @@ static void tegra_rgb_encoder_enable(struct drm_encoder *encoder,
 	else
 		value &= ~LVS_OUTPUT_POLARITY_LOW;
 
+	if (bus_flags & DRM_BUS_FLAG_PIXDATA_SAMPLE_POSEDGE)
+		value |= PIN_VALUE_BIT(PIN_LSC0);
+	else
+		value &= ~PIN_VALUE_BIT(PIN_LSC0);
+
 	tegra_dc_writel(rgb->dc, value, DC_COM_PIN_OUTPUT_POLARITY(1));
 
+	/* configure DE signal polarities */
+	value = tegra_dc_readl(rgb->dc, DC_COM_PIN_OUTPUT_POLARITY(3));
+
+	if (bus_flags & DRM_BUS_FLAG_DE_LOW)
+		value |= PIN_VALUE_BIT(PIN_LSPI);
+	else
+		value &= ~PIN_VALUE_BIT(PIN_LSPI);
+
+	tegra_dc_writel(rgb->dc, value, DC_COM_PIN_OUTPUT_POLARITY(3));
+
 	/* XXX: parameterize? */
 	value = DISP_DATA_FORMAT_DF1P1C | DISP_ALIGNMENT_MSB |
 		DISP_ORDER_RED_BLUE;
 	tegra_dc_writel(rgb->dc, value, DC_DISP_DISP_INTERFACE_CONTROL);
 
+	value = tegra_dc_readl(rgb->dc, DC_DISP_DISP_COLOR_CONTROL);
+	value &= ~BASE_COLOR_SIZE_MASK;
+	value |= rgb->base_color_size;
+	tegra_dc_writel(rgb->dc, value, DC_DISP_DISP_COLOR_CONTROL);
+
 	tegra_dc_commit(rgb->dc);
 }
 
@@ -224,8 +271,9 @@ static void tegra_dc_of_node_put(void *data)
 
 int tegra_dc_rgb_probe(struct tegra_dc *dc)
 {
-	struct device_node *np;
+	struct device_node *np, *ep;
 	struct tegra_rgb *rgb;
+	u32 bus_width = TEGRA_DEFAULT_BUS_WIDTH;
 	int err;
 
 	np = of_get_child_by_name(dc->dev->of_node, "rgb");
@@ -247,6 +295,27 @@ int tegra_dc_rgb_probe(struct tegra_dc *dc)
 	rgb->output.of_node = np;
 	rgb->dc = dc;
 
+	ep = of_graph_get_endpoint_by_regs(np, -1, -1);
+	if (ep) {
+		of_property_read_u32(ep, "bus-width", &bus_width);
+		of_node_put(ep);
+	}
+
+	switch (bus_width) {
+	case 16:
+		rgb->base_color_size = BASE_COLOR_SIZE_565;
+		break;
+	case 18:
+		rgb->base_color_size = BASE_COLOR_SIZE_666;
+		break;
+	case 24:
+		rgb->base_color_size = BASE_COLOR_SIZE_888;
+		break;
+	default:
+		WARN(1, "%u bus width not supported\n", bus_width);
+		return -EINVAL;
+	}
+
 	err = tegra_output_probe(&rgb->output, true);
 	if (err < 0)
 		return err;
-- 
2.53.0

