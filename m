Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D05EB606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 11:43:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vV1ZMKsK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C45A310EEEF;
	Mon, 30 Nov 2026 11:42:53 +0000 (UTC)
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com
 [209.85.218.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5F6E010EEE8
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 11:42:34 +0000 (UTC)
Received: by mail-ej1-f45.google.com with SMTP id
 a640c23a62f3a-c4d427836e9so1346829466b.1
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 03:42:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796038953; x=1796643753; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QFIStcsP7f/KiObi46QK0YUyJR9QjJrdXMKBTjSmqao=;
 b=vV1ZMKsK6puqhwK+ji6fSRDPDR+HPmWd3GlZ/YQmUc+V2NXZNBGKcqBbd8cpvtaWTX
 ucYJhQVWqQoUJa7UOQJ0lXVIU61NV6gIGNPtLzEp/8gIdJIZ6tvCVcaDypZU366J+bGm
 pjzLnjyDwN86y7AyZz5UqKT5anNcGbe67OoesCBZAyxblKaUfGYWlUPLGr+DpMRJu/m2
 OwE8d7TDnQgp5CC+Iy/aqd1R3ymgSkUP2ogby9W9k6jldD6ji41khc+m0/GzjpNrrF4q
 +7fXDfutONvhuWq+3rDEDXtWcZnkaMznDlui0bMwYcMB3XV2hnFkFXts6DAtQXgQ5b+Q
 OQbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796038953; x=1796643753;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=QFIStcsP7f/KiObi46QK0YUyJR9QjJrdXMKBTjSmqao=;
 b=Wqcbd7j95EAMMhX7fxCvgejr8fEy7FKI148c7+rEzhDVoA2Mz6q2OCb/J0uQQdUWyp
 RhzXouGdLt5qX4DJrZXAV/SElG/CcMgtAtcJyuREli8taf8O61a7kxoO7fusTjN1lgNk
 n5oeE0kONi7zUCS69mi4ppWWlYMv5mHvPg8eQWneoB6Y8pzxk0NwHnzIULnNHcYH03xB
 lwHcfdb3r1VswM/lXXlYMuvJZKG2Tj4VUowwV6mB1mR4k2lA+TutjgjohMNIdTQ45ST3
 +HXqygzRbfD+vbEznuQyV+Rf4Xl4YHdGVM5X6JNO7t1CPuz4Tx15Gh2UG8nC4pVaM4T7
 DXIg==
X-Gm-Message-State: APuU4Z/KODDn3mkq+scTXlwjqSLC+BovfvVUtrXFdSSOR+3gEwuQa3hk
 gK5jJX7+dKGqEBiob4y0Iuwo01lDfChGeaKZ5CdAu+veXhe8vF+0/FaG
X-Gm-Gg: AZFdTZd3BQqKD1vNhspeESRgI5BTLnbMhJMvm8GHRyjBy2cWbBSQmYSFZ1vra21QAA0
 IuXZqrs0KjHTeW+Z/SlX6iyF0lcH2gdSGbMt1SRjd6K7KOSmf51Y4H2qJyLR9RRQJNuQC0wBz3m
 JkoYM6eBeHfatgTFmVlZOsCMVGVlCOcMiWTRhiZWewfq4y5evl+YuEsCZHpV7MfYo+ezMOtxU4e
 VTsY/cNFTDC82E7t/MWPwNeNkeZOxXwY95sKqFg6LiZyvP53iCc9kEAuUaHZn3NLSOcgFpIRpZs
 u92TJy4IbhM2oyH3d+E8XlwZeKM8eNZeu9iAnwa6ayYvpuVNVi8m11UI8ca7fcWew3UyMv5BbFS
 zhTmoR9P9Gw1R/QCka9Uz8jT10q+1fHXi1vmLo07YOXwKpAvXhCJ9wO9amlAeIgJ2AX03QUgx9Q
 OZIp1QfkbRZOFtuoCby57x0yQlZ1dv9kiAXFuJ9gRiksSITlWgPrRq9gC6KBl9+tCP/2WqO+3z6
 QDep0Hn1VZkVqFBz+coKOMkm5t5H2RrlaCMs2/mcMFfVboLkuz/QXIwb5e0ZucHaz3AzyG/6cCz
 PcLHNabjnx/Ng7qOQ5YCqRazDQrsLQ5qB9p7Zao3RBEhftP4ZX5y3TMBtSy+n78cnsD1uGx9E8q
 OeLuz3slNDA==
X-Received: by 2002:a17:906:d7a5:b0:c51:249f:7250 with SMTP id
 a640c23a62f3a-c513ac66e13mr1962402566b.39.1796038952620; 
 Mon, 30 Nov 2026 03:42:32 -0800 (PST)
Received: from xeon ([188.163.112.54]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c513afc73d3sm1139733466b.64.2026.11.30.03.42.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 03:42:32 -0800 (PST)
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
Subject: [PATCH v9 11/13] drm/tegra: rgb: Parameterize configuration based on
 bus flags and DT property
Date: Mon, 30 Nov 2026 13:41:52 +0200
Message-ID: <20261130114155.72920-12-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130114155.72920-1-clamor95@gmail.com>
References: <20261130114155.72920-1-clamor95@gmail.com>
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Parameterize configuration based on bus flags passed from the bridge or
panel. The supported flags now include pixel clock polarity and display
enable (DE) polarity. In addition, the panel wiring type is adjustable
via a Device Tree property.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/gpu/drm/tegra/rgb.c | 43 +++++++++++++++++++++++++++++++++----
 1 file changed, 39 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/tegra/rgb.c b/drivers/gpu/drm/tegra/rgb.c
index d48d498068ac8..c311f4e2c44bb 100644
--- a/drivers/gpu/drm/tegra/rgb.c
+++ b/drivers/gpu/drm/tegra/rgb.c
@@ -5,6 +5,7 @@
  */
 
 #include <linux/clk.h>
+#include <linux/media-bus-format.h>
 #include <linux/of.h>
 
 #include <drm/drm_atomic_helper.h>
@@ -24,6 +25,8 @@ struct tegra_rgb {
 	struct clk *pll_d2_out0;
 	struct clk *clk_parent;
 	struct clk *clk;
+
+	bool has_contiguous_rgb_pins;
 };
 
 static inline struct tegra_rgb *to_rgb(struct tegra_output *output)
@@ -106,6 +109,7 @@ static void tegra_rgb_encoder_enable(struct drm_encoder *encoder,
 	struct tegra_output *output = encoder_to_output(encoder);
 	struct tegra_rgb *rgb = to_rgb(output);
 	struct drm_connector_state *conn_state;
+	struct drm_bridge_state *bridge_state;
 	struct drm_crtc_state *crtc_state;
 	struct drm_connector *connector;
 	struct drm_display_mode *mode;
@@ -117,12 +121,20 @@ static void tegra_rgb_encoder_enable(struct drm_encoder *encoder,
 	crtc_state = drm_atomic_get_new_crtc_state(state, conn_state->crtc);
 	mode = &crtc_state->adjusted_mode;
 
+	/* Get but flags from the bridge state. */
+	bridge_state = drm_atomic_get_new_bridge_state(state, output->bridge);
+	if (bridge_state)
+		bus_flags = bridge_state->input_bus_cfg.flags;
+	else
+		bus_flags = DRM_BUS_FLAG_PIXDATA_SAMPLE_POSEDGE |
+			    DRM_BUS_FLAG_DE_HIGH;
+
 	tegra_dc_write_regs(rgb->dc, rgb_enable, ARRAY_SIZE(rgb_enable));
 
 	value = DE_SELECT_ACTIVE | DE_CONTROL_NORMAL;
 	tegra_dc_writel(rgb->dc, value, DC_DISP_DATA_ENABLE_OPTIONS);
 
-	/* configure H- and V-sync signal polarities */
+	/* configure H- and V-sync and pixel clock signal polarities */
 	value = tegra_dc_readl(rgb->dc, DC_COM_PIN_OUTPUT_POLARITY(1));
 
 	if (mode->flags & DRM_MODE_FLAG_NHSYNC)
@@ -135,11 +147,31 @@ static void tegra_rgb_encoder_enable(struct drm_encoder *encoder,
 	else
 		value &= ~LVS_OUTPUT_POLARITY_LOW;
 
+	if (bus_flags & DRM_BUS_FLAG_PIXDATA_SAMPLE_POSEDGE)
+		value |= PIN_POS(PIN_LSC0);
+	else
+		value &= ~PIN_POS(PIN_LSC0);
+
 	tegra_dc_writel(rgb->dc, value, DC_COM_PIN_OUTPUT_POLARITY(1));
 
-	/* XXX: parameterize? */
-	value = DISP_DATA_FORMAT_DF1P1C | DISP_ALIGNMENT_MSB |
-		DISP_ORDER_RED_BLUE;
+	/* configure DE signal polarities */
+	value = tegra_dc_readl(rgb->dc, DC_COM_PIN_OUTPUT_POLARITY(3));
+
+	if (bus_flags & DRM_BUS_FLAG_DE_LOW)
+		value |= PIN_POS(PIN_LSPI);
+	else
+		value &= ~PIN_POS(PIN_LSPI);
+
+	tegra_dc_writel(rgb->dc, value, DC_COM_PIN_OUTPUT_POLARITY(3));
+
+	/* configure DATA order and alignment */
+	value = DISP_DATA_FORMAT_DF1P1C | DISP_ORDER_RED_BLUE;
+
+	if (rgb->has_contiguous_rgb_pins)
+		value |= DISP_ALIGNMENT_LSB;
+	else
+		value &= ~DISP_ALIGNMENT_LSB;
+
 	tegra_dc_writel(rgb->dc, value, DC_DISP_DISP_INTERFACE_CONTROL);
 
 	tegra_dc_commit(rgb->dc);
@@ -287,6 +319,9 @@ int tegra_dc_rgb_probe(struct tegra_dc *dc)
 		}
 	}
 
+	if (of_property_read_bool(np, "nvidia,contiguous-rgb-pins"))
+		rgb->has_contiguous_rgb_pins = true;
+
 	dc->rgb = &rgb->output;
 
 	return 0;
-- 
2.53.0

