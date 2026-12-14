Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98206606A329
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 14:34:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M6cStLET
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3DBD610F578;
	Mon, 14 Dec 2026 14:34:17 +0000 (UTC)
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com
 [209.85.208.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C45A310F578
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 14:34:08 +0000 (UTC)
Received: by mail-lj1-f180.google.com with SMTP id
 38308e7fff4ca-3b04277e6f6so30623641fa.2
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 06:34:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797258847; x=1797863647; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VKBpoqz7HotZ1G+/MpL7EJjO1hOzrNB09e/U7RnEh4k=;
 b=M6cStLET8rP/+5+LYOy+fEwuh8I+jv5S6HziCvRjQuFrXMEozQpjI2jUt0p5THS7Vw
 i9T0mMl7qAMdN3EQJ/P0AIffnPuMOvbByW16KqjDovl4Z6KZ9WpQD1rw0aRRcFUTHdHn
 YAo2No9uAFxLVy4AgKCatPlxzMqf/Dz8mPU+Ea0RWCZKXniu5+qLAJs/9R6ZvPWWLufq
 xO0/i2lRlzgW76VWxonKxUJh0eCTW4rRKLJEy9Y9KYOES3GYiCea+o76tbuFMiyNMl1B
 R2Ac8tqdOKjMRtdX0yF8SEWIQda4MzuqkrKpcBo1BGZDI4pq7nO4y6fJWp+zgNyxhH4T
 LtEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797258847; x=1797863647;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=VKBpoqz7HotZ1G+/MpL7EJjO1hOzrNB09e/U7RnEh4k=;
 b=ZldfeLZnjCmZTYEc1yDu4T+HtIKyOrFed0UzUmtYnaCgHKtdPLpKhPcVlJsVQBCEQ2
 wqINz6Azv9zju4F9S8yhkaHsjuqSpb0DdlmCOj61UzYDtJJ6hF0pQh5zeZ9zWwtSoHV2
 CMyjlXPPzLxyUMXIKfsplcnHcs3ad6FOc571JSkYlWzO8fZtxTfm8My9lvrbeis2uvss
 jGlxC6IaD8Nq5KrGxR2GUGTNc1z+LU4eK7we56sXp0rdzv1f4oSqJEdmOhbLIl599fn/
 VbWf5UNBadHBBAzAYs0XdPQeNLL6YVe0oKV+ZhOvqj7sEBB8KVmn4bkxLKDSUKi4++Q4
 HjtQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEkM50xalS+VTJGkjVDQNlygZ71aApYnTftD4J4w3Q99FFP3JWLc3tyORBEnqXU+jreOX0XwUu1yT8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGA5qoLISlQlMNAtYrjEnWUKPaJy1UsejZ2H2AeL8BgDkKxZU0D
 HUVdW9i9tVeSOoOSYj7sdmHOrktI8Rv3mYl5ippBYtAT4qkxz6aYXYOFHyNp7c++
X-Gm-Gg: AZFdTZc2EwnZwWi94NlmNLdJhE0yAckZ8DxaDrMs43ozmAbbOBnCCCzqYOaVhh4HLZJ
 Rdx+5glDHH7TQjRCsAWt7FQIsFln8UjJ9ffvZjBdKTwJGnXrMOotFYWkNUL5fUcQqTykPgFU00C
 p5x87++3efLMkCpvlb4+3HJtv0kXjCUFD8aMTP2ZH6flO45lmkc5Fnb7Pb8teVa9nP8TeaaDHN+
 jn2Qi2g+PpmmomxHDeg1fs0d/zqnINwCdpKPaE4AtvOXYZoF5vsSSeMPWcarltDPuJoosFAy60d
 KBAppUY0uLvSekTbYtwx6uyW034cvu9xFTnuwcEhChUoQj7hx4AeOyi310WOha0oicypqlv49Eb
 IRkHbthaAIg/Jn2CPkNRz9i9m+jTBszJE99TwO52AFX3Ob+yW+rngMH9e23K+d3LqVYQssmyMHX
 /iyvOyPD1yAD0k4kBZeWvX9s2A5ea+5TN99boyZZ0+6Dm9Uxi7ORe++rZZxOOvQ421FgmMi65Fg
 pCK3RtBLNgqjAZaS6nw/6kvlFUD6dMr/QKxQuKZd4nQMOduaqFoncls+0Rtul/EdlBO/L/zi6Md
 1rDGRTFDd6J82AC4j7Bj3K/ziLWmPgY/AwBroZTyN7g/9g/4uHSDym8bwJLDKvAv46khyTfByGS
 o5CHZ1USlqWE3BHM/Y3Hb4dP3r69ZTvoye++j60+HFxFYbvrthCwwoyrgJ99gGx3APxOQLp6xGm
 anH/c7kpksQ1kbL8SyotbczTSMc4xmuSoJllFHWWnpr9N4j2i5z3KE
X-Received: by 2002:a05:6512:3410:b0:5c3:a5f0:f607 with SMTP id
 2adb3069b0e04-5c51897d393mr1533089e87.53.1797258846764; 
 Mon, 14 Dec 2026 06:34:06 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c51af89b67sm1464436e87.21.2026.12.14.06.34.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 06:34:06 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Alexey Minnekhanov <alexeymin@minlexx.ru>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: Sumit Semwal <sumits@kernel.org>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, phone-devel@vger.kernel.org
Subject: [PATCH 2/2] drm/panel: novatek-nt36672a: Add Tianma panel for Lenovo
 S5 Pro
Date: Mon, 14 Dec 2026 16:33:51 +0200
Message-ID: <20261214143351.94173-3-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214143351.94173-1-gabin278@gmail.com>
References: <20261214143351.94173-1-gabin278@gmail.com>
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNWANTED_LANGUAGE_BODY,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add support for the Tianma TL062FVMC32-01, a 1080x2246 video mode panel
based on Novatek NT36672A, used in the Lenovo S5 Pro smartphone
(lenovo-sprout).

The init and power-off sequences and the timings come from the vendor
device tree (qcom,mdss_dsi_nt36672a_tianma_fhd_video). It looks like the
Poco F1 Tianma panel but uses different values, so it gets its own
sequence.

Signed-off-by: Andrey Derkach <gabin278@gmail.com>
---
 .../gpu/drm/panel/panel-novatek-nt36672a.c    | 152 ++++++++++++++++++
 1 file changed, 152 insertions(+)

diff --git a/drivers/gpu/drm/panel/panel-novatek-nt36672a.c b/drivers/gpu/drm/panel/panel-novatek-nt36672a.c
index a5c1b1b8113b..7550810be019 100644
--- a/drivers/gpu/drm/panel/panel-novatek-nt36672a.c
+++ b/drivers/gpu/drm/panel/panel-novatek-nt36672a.c
@@ -710,6 +710,124 @@ static void txd_x00td_deinit_cmds(struct mipi_dsi_multi_context *dsi_ctx)
 	mipi_dsi_msleep(dsi_ctx, 120);
 }
 
+static void tianma_sprout_init_cmds(struct mipi_dsi_multi_context *dsi_ctx)
+{
+	u8 reg;
+
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xff, 0x22);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xfb, 0x01);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x00, 0x40);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x01, 0x54);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x02, 0x5a);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x03, 0x60);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x04, 0x66);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x05, 0x6a);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x06, 0x6c);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x07, 0x6c);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x08, 0x68);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x09, 0x62);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x0a, 0x5b);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x0b, 0x53);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x0c, 0x4d);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x0d, 0x48);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x0e, 0x44);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x0f, 0x41);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x10, 0x40);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x11, 0x50);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x12, 0x60);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x13, 0x70);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x14, 0x58);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x15, 0x68);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x16, 0x78);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x17, 0x77);
+	for (reg = 0x18; reg <= 0x20; reg++)
+		mipi_dsi_dcs_write_var_seq_multi(dsi_ctx, reg, 0x40);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x21, 0x45);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x22, 0x49);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x23, 0x50);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x24, 0x55);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x25, 0x5b);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x26, 0x5e);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x27, 0x5c);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x28, 0x4e);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x2d, 0x00);
+	for (reg = 0x2f; reg <= 0x3b; reg++)
+		mipi_dsi_dcs_write_var_seq_multi(dsi_ctx, reg, 0x40);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x3d, 0x40);
+	for (reg = 0x3f; reg <= 0x52; reg++)
+		mipi_dsi_dcs_write_var_seq_multi(dsi_ctx, reg, 0x40);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x53, 0x01);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x54, 0x01);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x55, 0xff);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x56, 0x77);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x58, 0x5d);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x59, 0x63);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x5a, 0x5d);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x5b, 0x56);
+	for (reg = 0x5c; reg <= 0x6e; reg++)
+		mipi_dsi_dcs_write_var_seq_multi(dsi_ctx, reg, 0x50);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x6f, 0x56);
+	for (reg = 0x70; reg <= 0x73; reg++)
+		mipi_dsi_dcs_write_var_seq_multi(dsi_ctx, reg, 0x00);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x74, 0x06);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x75, 0x0c);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x76, 0x03);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x77, 0x09);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x78, 0x0f);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x79, 0x68);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x7a, 0x88);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x7f, 0x00);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x80, 0x00);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x81, 0x00);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x83, 0x00);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xb7, 0x76);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xb8, 0x76);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xb9, 0x05);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xba, 0x0d);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xbb, 0x14);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xbc, 0x0f);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xbd, 0x18);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xbe, 0x1f);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xbf, 0x05);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xc0, 0x0d);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xc1, 0x14);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xc2, 0x03);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xc3, 0x07);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xc4, 0x0a);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xc5, 0xa0);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xc6, 0x55);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xc7, 0xff);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xc8, 0x39);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xc9, 0x44);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xca, 0x12);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xcd, 0x80);
+	for (reg = 0xe5; reg <= 0xf6; reg++)
+		mipi_dsi_dcs_write_var_seq_multi(dsi_ctx, reg, 0x40);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xff, 0x10);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xfb, 0x01);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, MIPI_DCS_WRITE_POWER_SAVE, 0x81);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xff, 0x25);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xfb, 0x01);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x18, 0x96);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x19, 0x0b);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xff, 0x10);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xfb, 0x01);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xb0, 0x01);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, MIPI_DCS_SET_DISPLAY_BRIGHTNESS, 0xff);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, MIPI_DCS_WRITE_CONTROL_DISPLAY, 0x24);
+	mipi_dsi_dcs_set_display_on_multi(dsi_ctx);
+	mipi_dsi_dcs_exit_sleep_mode_multi(dsi_ctx);
+	mipi_dsi_msleep(dsi_ctx, 70);
+}
+
+static void tianma_sprout_deinit_cmds(struct mipi_dsi_multi_context *dsi_ctx)
+{
+	mipi_dsi_dcs_set_display_off_multi(dsi_ctx);
+	mipi_dsi_msleep(dsi_ctx, 20);
+	mipi_dsi_dcs_enter_sleep_mode_multi(dsi_ctx);
+	mipi_dsi_msleep(dsi_ctx, 120);
+}
+
 static const struct drm_display_mode tianma_fhd_video_panel_default_mode = {
 	.clock		= 161331,
 
@@ -888,6 +1006,39 @@ static const struct nt36672a_panel_desc txd_x00td_panel_desc = {
 	.send_deinit_cmds = txd_x00td_deinit_cmds,
 };
 
+static const struct drm_display_mode tianma_sprout_mode = {
+	.clock		= (1080 + 133 + 20 + 22) * (2246 + 10 + 2 + 8) * 60 / 1000,
+
+	.hdisplay	= 1080,
+	.hsync_start	= 1080 + 133,
+	.hsync_end	= 1080 + 133 + 20,
+	.htotal		= 1080 + 133 + 20 + 22,
+
+	.vdisplay	= 2246,
+	.vsync_start	= 2246 + 10,
+	.vsync_end	= 2246 + 10 + 2,
+	.vtotal		= 2246 + 10 + 2 + 8,
+
+	.width_mm	= 68,
+	.height_mm	= 142,
+
+	.type = DRM_MODE_TYPE_DRIVER | DRM_MODE_TYPE_PREFERRED,
+};
+
+static const struct nt36672a_panel_desc tianma_sprout_panel_desc = {
+	.display_mode = &tianma_sprout_mode,
+
+	.width_mm = 68,
+	.height_mm = 142,
+
+	.mode_flags = MIPI_DSI_MODE_VIDEO | MIPI_DSI_MODE_VIDEO_BURST |
+		      MIPI_DSI_CLOCK_NON_CONTINUOUS | MIPI_DSI_MODE_LPM,
+	.format = MIPI_DSI_FMT_RGB888,
+	.lanes = 4,
+	.send_init_cmds = tianma_sprout_init_cmds,
+	.send_deinit_cmds = tianma_sprout_deinit_cmds,
+};
+
 static int nt36672a_panel_add(struct nt36672a_panel *pinfo)
 {
 	struct device *dev = &pinfo->link->dev;
@@ -947,6 +1098,7 @@ static const struct of_device_id panel_nt36672a_match[] = {
 	{ .compatible = "shenchao,fhdplus-video", .data = &shenchao_lavender_panel_desc },
 	{ .compatible = "tianma,fhd-video", .data = &tianma_fhd_video_panel_desc },
 	{ .compatible = "tianma,tl060fvxs16-00", .data = &tianma_jasmine_panel_desc },
+	{ .compatible = "tianma,tl062fvmc32-01", .data = &tianma_sprout_panel_desc },
 	{ .compatible = "tianma,tl063fvmc43-02", .data = &tianmaplus_e7t_tulip_panel_desc },
 	{ .compatible = "tianma,tl063fvmca01-00", .data = &tianma_lavender_panel_desc },
 	{ .compatible = "txdkj,txdi600yanpa-43v3", .data = &txd_x00td_panel_desc },
-- 
2.53.0

