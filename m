Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9609B606A320
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 11:42:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H90TEhIh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DF5FD10EEDD;
	Mon, 30 Nov 2026 11:42:52 +0000 (UTC)
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com
 [209.85.218.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 945F810E369
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 11:42:31 +0000 (UTC)
Received: by mail-ej1-f54.google.com with SMTP id
 a640c23a62f3a-c51d158acc6so467539766b.0
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 03:42:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796038950; x=1796643750; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8feT0imZ8+otS4XWUoQmTqgaBkPkOVMxXON0qHwgEuc=;
 b=H90TEhIhCmFwQkA3N5x/Kep8SyhLlqSn6KycCXEUp0oSvrzwkuOiYhAAAbNo2LqWuB
 bmIDXmvsI9qEvCQOM/HEt3qNqno7l5gVHbgNWugCuQ31YXvBcfPfLvTW4AM/eO+zo15V
 1u9Oc9SiH2QTqsKVrzu+lzmCgnUPGUg/lvCxPxwxahiVA4qTGMLm93wqsuJMzgXgNvj7
 7px4swEaf0D9d0TMp1iCR0iD7wT0b8fDUTSxBMPwx2mNaLGUBfJh3EW7kF/uXqzuXdSS
 Fwi3WSkbXg5GMhCMjOeQthkk4SqtCMBssnA0DwJY3MXAUyJbwtmspfkCW+JC/CPQfiGr
 Znvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796038950; x=1796643750;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=8feT0imZ8+otS4XWUoQmTqgaBkPkOVMxXON0qHwgEuc=;
 b=Q+bR+ETANGB5oTCFKiojfLOOqMePEjcNeoVhdUYe7//L6k9JNF+Xkv5y9rpQNzCjG4
 S3TLScj1oN8wHqnGOrj3suoREIvEvmffUK0pcW3E6qCUsHrOFaJ+BGhoR85UOvV8wEYC
 tBG1CM/7QqSJ9O3bodFguoe6egRVgkvHxqWav+Tw5hSoPajn9rvhFURzwHxbEP+WPJFC
 HrXBMrvaiTc5GqY/xQpMgmIlC1w5KG/+yMY13xHX3lQmdme62XAvjAflrzpPxnemvM02
 pvaC0TdH3xziQkC5lbb/ZomyapKKDbeX7RGX3+nvtnac0Oh8fUzf9toI+Wug9HC9qnDL
 /g6Q==
X-Gm-Message-State: APuU4Z9WciVLPOYlHZLF+ALBWOaKrMp5RhzefjzcEk+o5AH+xToGxh88
 fXLm465B9Dl8Tusba5MJffrTBWuCdCwFZQF641chmru+ielLS9w6PU8FJ/QcwA==
X-Gm-Gg: AZFdTZcqrEj8srSz8JcO+Qpv5csNgZ97cbaNn6HvWpr3vZ/nUyAw/83SQjsAIeZRdxN
 japO1otvDbyPrhjC9+PU4ZDOj/dOl5Gt4yLk89e3tXM5eYRZc/9/qslK5VRZOfKTK1p9E+6cfqJ
 bOLpN1K3FfJRSCqiG8HFuD+yUGXjgLwMbqd4PmhzSKPBAsbOO1UbKI0UFJ7q3/5RggIr5mEenzd
 dOHhSIuMEWmJk5nkxlDxKCaURLtXR9S9vcBl/CiKpsZ1+bA9zh03vCWmCq/vWMdClMnPkzBNKNh
 37mzViB/oQ/ek36VK+skR7nNuDUMYMSmBVmRvUIDyTJd7s2hJgim6P/KwGNxATmH5G5TH8GOd/g
 dkAT/XbrPcmOQWv+g5kZtdH2WHs7R+yFM6VK3BkIHW956YliP1QupJDgfbUfgwZSvtVIIRzYamD
 HO7KU9G05KiAQN1xmUIId9OqVR5UTgKR/Qih5vFtTulTEhiFkhGo0p4rKhlSbOlGMU8pabtRNr4
 7155VT9yDmJEqBx+82b0MrylwtdZvv1CGNdGeBURbr36dnudogWF3AP0ehTnkyCGlG24wswfjAj
 5tdte9j5wmCHNjqLm0RHVR91lI8iZLAUafM+qpBq0DQKIDkuuhdQ078ST8WD4cgfxNzQ9CgTegC
 bdzEoRxMOwA==
X-Received: by 2002:a17:906:da0b:b0:c42:2d07:4c38 with SMTP id
 a640c23a62f3a-c513a85f70amr2076349066b.26.1796038949767; 
 Mon, 30 Nov 2026 03:42:29 -0800 (PST)
Received: from xeon ([188.163.112.54]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c513afc73d3sm1139733466b.64.2026.11.30.03.42.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 03:42:29 -0800 (PST)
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
Subject: [PATCH v9 09/13] drm/tegra: Convert to use atomic versions of
 drm_encoder_helper_funcs
Date: Mon, 30 Nov 2026 13:41:50 +0200
Message-ID: <20261130114155.72920-10-clamor95@gmail.com>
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

Switch to using the atomic versions of the enable() and disable()
operations.

This is required for RGB to acquire the next bridge state via atomic state
access, which is not possible with the non-atomic functions. DSI, HDMI,
and SOR are also converted for consistency.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/gpu/drm/tegra/dsi.c  | 55 +++++++++++++++++++++++---------
 drivers/gpu/drm/tegra/hdmi.c | 31 ++++++++++++++----
 drivers/gpu/drm/tegra/rgb.c  | 23 +++++++++----
 drivers/gpu/drm/tegra/sor.c  | 62 ++++++++++++++++++++++++++----------
 4 files changed, 127 insertions(+), 44 deletions(-)

diff --git a/drivers/gpu/drm/tegra/dsi.c b/drivers/gpu/drm/tegra/dsi.c
index 6d6adc485e51e..dd3fc09f57487 100644
--- a/drivers/gpu/drm/tegra/dsi.c
+++ b/drivers/gpu/drm/tegra/dsi.c
@@ -108,9 +108,16 @@ static inline struct tegra_dsi *to_dsi(struct tegra_output *output)
 	return container_of(output, struct tegra_dsi, output);
 }
 
-static struct tegra_dsi_state *tegra_dsi_get_state(struct tegra_dsi *dsi)
+static struct tegra_dsi_state *
+tegra_dsi_get_state(struct tegra_dsi *dsi, struct drm_atomic_commit *state)
 {
-	return to_dsi_state(dsi->output.connector.state);
+	struct drm_connector_state *conn_state;
+
+	conn_state = drm_atomic_get_new_connector_state(state, &dsi->output.connector);
+	if (!conn_state)
+		return NULL;
+
+	return to_dsi_state(conn_state);
 }
 
 static inline u32 tegra_dsi_readl(struct tegra_dsi *dsi, unsigned int offset)
@@ -486,7 +493,8 @@ static unsigned int tegra_dsi_get_lanes(struct tegra_dsi *dsi)
 }
 
 static void tegra_dsi_configure(struct tegra_dsi *dsi, unsigned int pipe,
-				const struct drm_display_mode *mode)
+				const struct drm_display_mode *mode,
+				struct drm_atomic_commit *comm_state)
 {
 	unsigned int hact, hsw, hbp, hfp, i, mul, div;
 	struct tegra_dsi_state *state;
@@ -495,9 +503,9 @@ static void tegra_dsi_configure(struct tegra_dsi *dsi, unsigned int pipe,
 
 	/* XXX: pass in state into this function? */
 	if (dsi->master)
-		state = tegra_dsi_get_state(dsi->master);
+		state = tegra_dsi_get_state(dsi->master, comm_state);
 	else
-		state = tegra_dsi_get_state(dsi);
+		state = tegra_dsi_get_state(dsi, comm_state);
 
 	mul = state->mul;
 	div = state->div;
@@ -620,7 +628,7 @@ static void tegra_dsi_configure(struct tegra_dsi *dsi, unsigned int pipe,
 	tegra_dsi_writel(dsi, value, DSI_SOL_DELAY);
 
 	if (dsi->slave) {
-		tegra_dsi_configure(dsi->slave, pipe, mode);
+		tegra_dsi_configure(dsi->slave, pipe, mode, comm_state);
 
 		/*
 		 * TODO: Support modes other than symmetrical left-right
@@ -855,14 +863,21 @@ static void tegra_dsi_unprepare(struct tegra_dsi *dsi)
 		dev_err(dsi->dev, "failed to suspend: %d\n", err);
 }
 
-static void tegra_dsi_encoder_disable(struct drm_encoder *encoder)
+static void tegra_dsi_encoder_disable(struct drm_encoder *encoder,
+				      struct drm_atomic_commit *comm_state)
 {
 	struct tegra_output *output = encoder_to_output(encoder);
-	struct tegra_dc *dc = to_tegra_dc(encoder->crtc);
 	struct tegra_dsi *dsi = to_dsi(output);
+	struct drm_connector_state *conn_state;
+	struct drm_connector *connector;
+	struct tegra_dc *dc;
 	u32 value;
 	int err;
 
+	connector = drm_atomic_get_new_connector_for_encoder(comm_state, encoder);
+	conn_state = drm_atomic_get_new_connector_state(comm_state, connector);
+	dc = to_tegra_dc(conn_state->crtc);
+
 	if (output->panel)
 		drm_panel_disable(output->panel);
 
@@ -919,16 +934,26 @@ static int tegra_dsi_prepare(struct tegra_dsi *dsi)
 	return 0;
 }
 
-static void tegra_dsi_encoder_enable(struct drm_encoder *encoder)
+static void tegra_dsi_encoder_enable(struct drm_encoder *encoder,
+				     struct drm_atomic_commit *comm_state)
 {
-	struct drm_display_mode *mode = &encoder->crtc->state->adjusted_mode;
 	struct tegra_output *output = encoder_to_output(encoder);
-	struct tegra_dc *dc = to_tegra_dc(encoder->crtc);
 	struct tegra_dsi *dsi = to_dsi(output);
+	struct drm_connector_state *conn_state;
+	struct drm_crtc_state *crtc_state;
+	struct drm_connector *connector;
 	struct tegra_dsi_state *state;
+	struct drm_display_mode *mode;
+	struct tegra_dc *dc;
 	u32 value;
 	int err;
 
+	connector = drm_atomic_get_new_connector_for_encoder(comm_state, encoder);
+	conn_state = drm_atomic_get_new_connector_state(comm_state, connector);
+	crtc_state = drm_atomic_get_new_crtc_state(comm_state, conn_state->crtc);
+	dc = to_tegra_dc(conn_state->crtc);
+	mode = &crtc_state->adjusted_mode;
+
 	err = tegra_dsi_prepare(dsi);
 	if (err < 0) {
 		dev_err(dsi->dev, "failed to prepare: %d\n", err);
@@ -944,7 +969,7 @@ static void tegra_dsi_encoder_enable(struct drm_encoder *encoder)
 	if (value & DSI_POWER_CONTROL_ENABLE)
 		tegra_dsi_disable(dsi);
 
-	state = tegra_dsi_get_state(dsi);
+	state = tegra_dsi_get_state(dsi, comm_state);
 
 	tegra_dsi_set_timeout(dsi, state->bclk, state->vrefresh);
 
@@ -957,7 +982,7 @@ static void tegra_dsi_encoder_enable(struct drm_encoder *encoder)
 	if (output->panel)
 		drm_panel_prepare(output->panel);
 
-	tegra_dsi_configure(dsi, dc->pipe, mode);
+	tegra_dsi_configure(dsi, dc->pipe, mode, comm_state);
 
 	/* enable display controller */
 	value = tegra_dc_readl(dc, DC_DISP_DISP_WIN_OPTIONS);
@@ -1059,8 +1084,8 @@ static const struct drm_encoder_funcs tegra_dsi_encoder_funcs = {
 };
 
 static const struct drm_encoder_helper_funcs tegra_dsi_encoder_helper_funcs = {
-	.disable = tegra_dsi_encoder_disable,
-	.enable = tegra_dsi_encoder_enable,
+	.atomic_disable = tegra_dsi_encoder_disable,
+	.atomic_enable = tegra_dsi_encoder_enable,
 	.atomic_check = tegra_dsi_encoder_atomic_check,
 };
 
diff --git a/drivers/gpu/drm/tegra/hdmi.c b/drivers/gpu/drm/tegra/hdmi.c
index e8c4347f09e69..f7705ccba3d59 100644
--- a/drivers/gpu/drm/tegra/hdmi.c
+++ b/drivers/gpu/drm/tegra/hdmi.c
@@ -1166,14 +1166,21 @@ tegra_hdmi_connector_helper_funcs = {
 	.mode_valid = tegra_hdmi_connector_mode_valid,
 };
 
-static void tegra_hdmi_encoder_disable(struct drm_encoder *encoder)
+static void tegra_hdmi_encoder_disable(struct drm_encoder *encoder,
+				       struct drm_atomic_commit *comm_state)
 {
 	struct tegra_output *output = encoder_to_output(encoder);
-	struct tegra_dc *dc = to_tegra_dc(encoder->crtc);
 	struct tegra_hdmi *hdmi = to_hdmi(output);
+	struct drm_connector_state *conn_state;
+	struct drm_connector *connector;
+	struct tegra_dc *dc;
 	u32 value;
 	int err;
 
+	connector = drm_atomic_get_new_connector_for_encoder(comm_state, encoder);
+	conn_state = drm_atomic_get_new_connector_state(comm_state, connector);
+	dc = to_tegra_dc(conn_state->crtc);
+
 	tegra_hdmi_audio_lock(hdmi);
 
 	/*
@@ -1209,18 +1216,28 @@ static void tegra_hdmi_encoder_disable(struct drm_encoder *encoder)
 		dev_err(hdmi->dev, "failed to suspend: %d\n", err);
 }
 
-static void tegra_hdmi_encoder_enable(struct drm_encoder *encoder)
+static void tegra_hdmi_encoder_enable(struct drm_encoder *encoder,
+				      struct drm_atomic_commit *comm_state)
 {
-	struct drm_display_mode *mode = &encoder->crtc->state->adjusted_mode;
 	unsigned int h_sync_width, h_front_porch, h_back_porch, i, rekey;
 	struct tegra_output *output = encoder_to_output(encoder);
-	struct tegra_dc *dc = to_tegra_dc(encoder->crtc);
 	struct tegra_hdmi *hdmi = to_hdmi(output);
+	struct drm_connector_state *conn_state;
+	struct drm_crtc_state *crtc_state;
 	unsigned int pulse_start, div82;
+	struct drm_connector *connector;
+	struct drm_display_mode *mode;
+	struct tegra_dc *dc;
 	int retries = 1000;
 	u32 value;
 	int err;
 
+	connector = drm_atomic_get_new_connector_for_encoder(comm_state, encoder);
+	conn_state = drm_atomic_get_new_connector_state(comm_state, connector);
+	crtc_state = drm_atomic_get_new_crtc_state(comm_state, conn_state->crtc);
+	dc = to_tegra_dc(conn_state->crtc);
+	mode = &crtc_state->adjusted_mode;
+
 	err = host1x_client_resume(&hdmi->client);
 	if (err < 0) {
 		dev_err(hdmi->dev, "failed to resume: %d\n", err);
@@ -1460,8 +1477,8 @@ tegra_hdmi_encoder_atomic_check(struct drm_encoder *encoder,
 }
 
 static const struct drm_encoder_helper_funcs tegra_hdmi_encoder_helper_funcs = {
-	.disable = tegra_hdmi_encoder_disable,
-	.enable = tegra_hdmi_encoder_enable,
+	.atomic_disable = tegra_hdmi_encoder_disable,
+	.atomic_enable = tegra_hdmi_encoder_enable,
 	.atomic_check = tegra_hdmi_encoder_atomic_check,
 };
 
diff --git a/drivers/gpu/drm/tegra/rgb.c b/drivers/gpu/drm/tegra/rgb.c
index 227a178f761bd..d48d498068ac8 100644
--- a/drivers/gpu/drm/tegra/rgb.c
+++ b/drivers/gpu/drm/tegra/rgb.c
@@ -90,7 +90,8 @@ static void tegra_dc_write_regs(struct tegra_dc *dc,
 		tegra_dc_writel(dc, table[i].value, table[i].offset);
 }
 
-static void tegra_rgb_encoder_disable(struct drm_encoder *encoder)
+static void tegra_rgb_encoder_disable(struct drm_encoder *encoder,
+				      struct drm_atomic_commit *state)
 {
 	struct tegra_output *output = encoder_to_output(encoder);
 	struct tegra_rgb *rgb = to_rgb(output);
@@ -99,12 +100,22 @@ static void tegra_rgb_encoder_disable(struct drm_encoder *encoder)
 	tegra_dc_commit(rgb->dc);
 }
 
-static void tegra_rgb_encoder_enable(struct drm_encoder *encoder)
+static void tegra_rgb_encoder_enable(struct drm_encoder *encoder,
+				     struct drm_atomic_commit *state)
 {
-	struct drm_display_mode *mode = &encoder->crtc->state->adjusted_mode;
 	struct tegra_output *output = encoder_to_output(encoder);
 	struct tegra_rgb *rgb = to_rgb(output);
-	u32 value;
+	struct drm_connector_state *conn_state;
+	struct drm_crtc_state *crtc_state;
+	struct drm_connector *connector;
+	struct drm_display_mode *mode;
+	u32 bus_flags, value;
+
+	/* Get mode flags */
+	connector = drm_atomic_get_new_connector_for_encoder(state, encoder);
+	conn_state = drm_atomic_get_new_connector_state(state, connector);
+	crtc_state = drm_atomic_get_new_crtc_state(state, conn_state->crtc);
+	mode = &crtc_state->adjusted_mode;
 
 	tegra_dc_write_regs(rgb->dc, rgb_enable, ARRAY_SIZE(rgb_enable));
 
@@ -201,8 +212,8 @@ static const struct drm_encoder_funcs tegra_rgb_encoder_funcs = {
 };
 
 static const struct drm_encoder_helper_funcs tegra_rgb_encoder_helper_funcs = {
-	.disable = tegra_rgb_encoder_disable,
-	.enable = tegra_rgb_encoder_enable,
+	.atomic_disable = tegra_rgb_encoder_disable,
+	.atomic_enable = tegra_rgb_encoder_enable,
 	.atomic_check = tegra_rgb_encoder_atomic_check,
 };
 
diff --git a/drivers/gpu/drm/tegra/sor.c b/drivers/gpu/drm/tegra/sor.c
index ebac9068b670f..754c323f81fc5 100644
--- a/drivers/gpu/drm/tegra/sor.c
+++ b/drivers/gpu/drm/tegra/sor.c
@@ -2203,14 +2203,21 @@ static void tegra_sor_hdmi_scdc_start(struct tegra_sor *sor)
 	}
 }
 
-static void tegra_sor_hdmi_disable(struct drm_encoder *encoder)
+static void tegra_sor_hdmi_disable(struct drm_encoder *encoder,
+				   struct drm_atomic_commit *comm_state)
 {
 	struct tegra_output *output = encoder_to_output(encoder);
-	struct tegra_dc *dc = to_tegra_dc(encoder->crtc);
 	struct tegra_sor *sor = to_sor(output);
+	struct drm_connector_state *conn_state;
+	struct drm_connector *connector;
+	struct tegra_dc *dc;
 	u32 value;
 	int err;
 
+	connector = drm_atomic_get_new_connector_for_encoder(comm_state, encoder);
+	conn_state = drm_atomic_get_new_connector_state(comm_state, connector);
+	dc = to_tegra_dc(conn_state->crtc);
+
 	tegra_sor_audio_unprepare(sor);
 	tegra_sor_hdmi_scdc_stop(sor);
 
@@ -2244,22 +2251,30 @@ static void tegra_sor_hdmi_disable(struct drm_encoder *encoder)
 	host1x_client_suspend(&sor->client);
 }
 
-static void tegra_sor_hdmi_enable(struct drm_encoder *encoder)
+static void tegra_sor_hdmi_enable(struct drm_encoder *encoder,
+				  struct drm_atomic_commit *comm_state)
 {
 	struct tegra_output *output = encoder_to_output(encoder);
 	unsigned int h_ref_to_sync = 1, pulse_start, max_ac;
-	struct tegra_dc *dc = to_tegra_dc(encoder->crtc);
 	struct tegra_sor_hdmi_settings *settings;
+	struct drm_connector_state *conn_state;
 	struct tegra_sor *sor = to_sor(output);
+	struct drm_crtc_state *crtc_state;
+	struct drm_connector *connector;
 	struct tegra_sor_state *state;
 	struct drm_display_mode *mode;
+	struct tegra_dc *dc;
 	unsigned long rate, pclk;
 	unsigned int div, i;
 	u32 value;
 	int err;
 
-	state = to_sor_state(output->connector.state);
-	mode = &encoder->crtc->state->adjusted_mode;
+	connector = drm_atomic_get_new_connector_for_encoder(comm_state, encoder);
+	conn_state = drm_atomic_get_new_connector_state(comm_state, connector);
+	crtc_state = drm_atomic_get_new_crtc_state(comm_state, conn_state->crtc);
+	dc = to_tegra_dc(conn_state->crtc);
+	state = to_sor_state(conn_state);
+	mode = &crtc_state->adjusted_mode;
 	pclk = mode->clock * 1000;
 
 	err = host1x_client_resume(&sor->client);
@@ -2657,19 +2672,26 @@ static void tegra_sor_hdmi_enable(struct drm_encoder *encoder)
 }
 
 static const struct drm_encoder_helper_funcs tegra_sor_hdmi_helpers = {
-	.disable = tegra_sor_hdmi_disable,
-	.enable = tegra_sor_hdmi_enable,
+	.atomic_disable = tegra_sor_hdmi_disable,
+	.atomic_enable = tegra_sor_hdmi_enable,
 	.atomic_check = tegra_sor_encoder_atomic_check,
 };
 
-static void tegra_sor_dp_disable(struct drm_encoder *encoder)
+static void tegra_sor_dp_disable(struct drm_encoder *encoder,
+				 struct drm_atomic_commit *comm_state)
 {
 	struct tegra_output *output = encoder_to_output(encoder);
-	struct tegra_dc *dc = to_tegra_dc(encoder->crtc);
 	struct tegra_sor *sor = to_sor(output);
+	struct drm_connector_state *conn_state;
+	struct drm_connector *connector;
+	struct tegra_dc *dc;
 	u32 value;
 	int err;
 
+	connector = drm_atomic_get_new_connector_for_encoder(comm_state, encoder);
+	conn_state = drm_atomic_get_new_connector_state(comm_state, connector);
+	dc = to_tegra_dc(conn_state->crtc);
+
 	if (output->panel)
 		drm_panel_disable(output->panel);
 
@@ -2726,21 +2748,29 @@ static void tegra_sor_dp_disable(struct drm_encoder *encoder)
 	host1x_client_suspend(&sor->client);
 }
 
-static void tegra_sor_dp_enable(struct drm_encoder *encoder)
+static void tegra_sor_dp_enable(struct drm_encoder *encoder,
+				struct drm_atomic_commit *comm_state)
 {
 	struct tegra_output *output = encoder_to_output(encoder);
-	struct tegra_dc *dc = to_tegra_dc(encoder->crtc);
 	struct tegra_sor *sor = to_sor(output);
+	struct drm_connector_state *conn_state;
+	struct drm_crtc_state *crtc_state;
+	struct drm_connector *connector;
 	struct tegra_sor_config config;
 	struct tegra_sor_state *state;
 	struct drm_display_mode *mode;
 	struct drm_display_info *info;
+	struct tegra_dc *dc;
 	unsigned int i;
 	u32 value;
 	int err;
 
-	state = to_sor_state(output->connector.state);
-	mode = &encoder->crtc->state->adjusted_mode;
+	connector = drm_atomic_get_new_connector_for_encoder(comm_state, encoder);
+	conn_state = drm_atomic_get_new_connector_state(comm_state, connector);
+	crtc_state = drm_atomic_get_new_crtc_state(comm_state, conn_state->crtc);
+	dc = to_tegra_dc(conn_state->crtc);
+	state = to_sor_state(conn_state);
+	mode = &crtc_state->adjusted_mode;
 	info = &output->connector.display_info;
 
 	err = host1x_client_resume(&sor->client);
@@ -2961,8 +2991,8 @@ static void tegra_sor_dp_enable(struct drm_encoder *encoder)
 }
 
 static const struct drm_encoder_helper_funcs tegra_sor_dp_helpers = {
-	.disable = tegra_sor_dp_disable,
-	.enable = tegra_sor_dp_enable,
+	.atomic_disable = tegra_sor_dp_disable,
+	.atomic_enable = tegra_sor_dp_enable,
 	.atomic_check = tegra_sor_encoder_atomic_check,
 };
 
-- 
2.53.0

