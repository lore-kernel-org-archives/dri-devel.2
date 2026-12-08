Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D16A606A32F
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 12:42:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q/6d/BD9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EE4CC10FA37;
	Tue,  8 Dec 2026 12:42:22 +0000 (UTC)
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com
 [209.85.218.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7612010E706
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 12:42:07 +0000 (UTC)
Received: by mail-ej1-f53.google.com with SMTP id
 a640c23a62f3a-c527383d51eso133882566b.0
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 04:42:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796733726; x=1797338526; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UTWj6XFP9mjOuyS06F5IXi53TyAmQSBkpodGbfD1JWA=;
 b=q/6d/BD9YELqjLRlzYnwfzTd8nfdrSON9oxsGFBuLTHIjJNsgAbDgmaq2nfbitGANc
 R/3Wr0Wq815hV5ctqUCxgjomeTPIQlJ7kDt9tS8eqC/zq1VBJeMi1CAwCSq8Cdhu70Eh
 kIM/7BNhAWAyUq0yh+Qu5Fg5DicWtpsA1WgBWYmMXcZKG8EX73z0L7w512SMMxa26LVj
 1HX5eueKh1eWcJaj3oNzWK1BN1n6yTgkPw+KkAIT3Bqn4c49jOKy4w8TF+6XXJBFPJ9+
 KGtVygJI2MVOUIJkhYRABsutFSFCtUb62OPPPFR6QmCGdkerPz/V8iBWHnNmvN8ayo9O
 z/pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796733726; x=1797338526;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=UTWj6XFP9mjOuyS06F5IXi53TyAmQSBkpodGbfD1JWA=;
 b=SNPntfuGK3QyoFBUg2as7rj/0dv/DlEPwikXsgnuf6Sl+vixAthSJqcoFRZfu4wUCj
 OzOd41088m4QxqEsH7+JAMcF7LEbx9LEhSn/ZL2gnNDqqDxmwUJFzLo6THq9KOlJ55OT
 nJV/b3NxO8jVpLcBIRCFGus0qq3/rdV03ue/MDETQp7HwBkiiHG4fC7Ld08K0b5gMAR5
 XUwah5Ji9jTGoSEItPih8aMBk0/9gdmeROx9f9i/kicIMoJHZfb/O7uWIEefn2jUiuad
 3KRp9dnIfg1n6NXPe8Oa3wr4H7sSZFCyIrUuOaAtgWvIwQ5ihaQbE90hhKz4P3yZL6wP
 FBcg==
X-Gm-Message-State: APuU4Z+3XOELSspXNsgGaiZ8CKbs4uP5Y9qLSdN144pJjobraW04Q6cU
 BhX44VtNGXmlnWYMJxeUR2VTzFuAviCmnJ+zlz0hk3lqFYrPQjB6Fzqf
X-Gm-Gg: AZFdTZcDZZ3cSjIF/lXyQ8iVGdmlLIjss7t8RANlEZvGAEe4zMZ/h1jLaWV0LotZUjE
 HWAPMBYtdu5qzrN1Mm31LQukPH8oI43djZZNCXcwMHKin/8hTOcXU9iiBiZtah1fBmKmKm+QcXv
 cBKJYzqkMD4T84PcMQRG+qoOYXM0KrKSrQB0QSjU4KKEZ0qRI+Z08dE/LnCmuJEV7yKeWGpnq3U
 QZ395aBl2YvX2YHgDFRFUjvnMp5dJtwdeKGnzLs18goo6t2zxJ6yavpmnZKraE9M9vho/CPj/fT
 ninhTL9/iQQkzzH8/3HF/+0FRYxmQDMvFYMeqvEwGDkCySSoXhjAA3KF20f1j2n8xuMmN+2JP8Y
 prOLcg7fKe2VZ2wSmXRc8oxDTZPo1BPjDjdaTWJEjxr03jpGJUcyVrV1l1+pLkhfXNbor27aa9+
 bUJ781DiXzm96sIQZ1bt/Ftc5lM5ftzZku+2LhwViIyr8hTmTq6IlodVckQ+VNusuNwDLTtPl0t
 fsKIVVc+FO6RIsYdsjLoaoMVOHtAzH5IBz+KjfnPgsRmGK3Rnh3pqUgkey6hAp2sqiabKxo7Cm3
 o7dXgfnj1S/KrF0s5qwsOA5ej34vGtbmb8jE7NGMYt/ZPMFoB93OwuPQRieWkRATBO6GdQW4+kX
 IIqs1Gh8GUQ==
X-Received: by 2002:a17:907:944e:b0:c51:369a:4263 with SMTP id
 a640c23a62f3a-c5576f7b4f7mr185740766b.10.1796733725413; 
 Tue, 08 Dec 2026 04:42:05 -0800 (PST)
Received: from xeon ([188.163.112.54]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c525b2b7624sm513146866b.5.2026.12.08.04.42.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 04:42:04 -0800 (PST)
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
Subject: [PATCH v10 10/12] drm/tegra: rgb: Parameterize configuration based on
 bus flags
Date: Tue,  8 Dec 2026 14:41:39 +0200
Message-ID: <20261208124141.181932-11-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208124141.181932-1-clamor95@gmail.com>
References: <20261208124141.181932-1-clamor95@gmail.com>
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

Parameterize configuration based on bus flags passed from the bridge or
panel. The supported flags now include pixel clock polarity and display
enable (DE) polarity. In addition, add bus-flag state checks and
fallbacks if the next bridge does not provide any.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/gpu/drm/tegra/rgb.c | 49 ++++++++++++++++++++++++++++++++++++-
 1 file changed, 48 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/tegra/rgb.c b/drivers/gpu/drm/tegra/rgb.c
index d48d498068ac8..c6babfcf640ff 100644
--- a/drivers/gpu/drm/tegra/rgb.c
+++ b/drivers/gpu/drm/tegra/rgb.c
@@ -5,6 +5,7 @@
  */
 
 #include <linux/clk.h>
+#include <linux/media-bus-format.h>
 #include <linux/of.h>
 
 #include <drm/drm_atomic_helper.h>
@@ -106,6 +107,7 @@ static void tegra_rgb_encoder_enable(struct drm_encoder *encoder,
 	struct tegra_output *output = encoder_to_output(encoder);
 	struct tegra_rgb *rgb = to_rgb(output);
 	struct drm_connector_state *conn_state;
+	struct drm_bridge_state *bridge_state;
 	struct drm_crtc_state *crtc_state;
 	struct drm_connector *connector;
 	struct drm_display_mode *mode;
@@ -117,12 +119,20 @@ static void tegra_rgb_encoder_enable(struct drm_encoder *encoder,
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
@@ -135,8 +145,23 @@ static void tegra_rgb_encoder_enable(struct drm_encoder *encoder,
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
@@ -163,10 +188,13 @@ tegra_rgb_encoder_atomic_check(struct drm_encoder *encoder,
 			       struct drm_connector_state *conn_state)
 {
 	struct tegra_output *output = encoder_to_output(encoder);
+	struct drm_atomic_commit *state = conn_state->state;
 	struct tegra_dc *dc = to_tegra_dc(conn_state->crtc);
 	unsigned long pclk = crtc_state->mode.clock * 1000;
 	struct tegra_rgb *rgb = to_rgb(output);
+	struct drm_bridge_state *bridge_state;
 	unsigned int div;
+	u32 bus_flags;
 	int err;
 
 	/*
@@ -204,6 +232,25 @@ tegra_rgb_encoder_atomic_check(struct drm_encoder *encoder,
 		return err;
 	}
 
+	bridge_state = drm_atomic_get_new_bridge_state(state, output->bridge);
+
+	bus_flags = bridge_state->input_bus_cfg.flags;
+	if (!bus_flags)
+		/* Set safe default bus flags if bridge does not specify any */
+		bus_flags = DRM_BUS_FLAG_PIXDATA_SAMPLE_POSEDGE |
+			    DRM_BUS_FLAG_DE_HIGH;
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
+	bridge_state->input_bus_cfg.flags = bus_flags;
+
 	return err;
 }
 
-- 
2.53.0

