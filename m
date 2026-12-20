Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C24D606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 08:36:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=tuxtab.com header.i=@tuxtab.com header.a=rsa-sha256 header.s=2016050301 header.b=gNN6txWD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1C14610EDC6;
	Mon, 21 Dec 2026 08:36:17 +0000 (UTC)
Received: from mx.pscan.uk (mx.pscan.uk [51.195.150.36])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3355D10E10B
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 23:19:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=tuxtab.com; 
 s=2016050301;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To
 :Message-Id:Date:Subject:Cc:To:From:Content-Type;
 bh=p3BbvAWh/mTP0q1PiiRkT2q24M4TP0iEqxmScLCgzVY=; b=gNN6txWDcPx009mKoYbWh0WHhq
 be7Npa1AJXDoh6yQi21FzTkfqlvrJDgp2bUeszrGNwFyLFLsJ3sGREYL2pYMdSIkrrzVl8N4yB+4p
 tknKE7g0zCXUDxQaq+nfgGZyoVGIjLUcHQmpJYDlXkGy5Z0YemZKZXP1L0uSjIIe/5to=;
Received: from [2a00:23c8:5aa4:901::1f6] (helo=desktop.lan)
 by mx.pscan.uk with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (Exim 4.100.3 (FreeBSD)) (envelope-from <dieselnutjob@tuxtab.com>)
 id 1xfPXD-000000008ed-3hw9; Sun, 20 Dec 2026 22:37:43 +0000
From: Philip <dieselnutjob@tuxtab.com>
To: Andy Shevchenko <andy@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 David Airlie <airlied@gmail.com>, David Lechner <dlechner@baylibre.com>,
 Heiko Stuebner <heiko@sntech.de>, Jagan Teki <jagan@edgeble.ai>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Jonathan Cameron <jic23@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 =?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
 Rob Herring <robh@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 Thomas Zimmermann <tzimmermann@suse.de>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-arm-kernel@lists.infradead.org, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-rockchip@lists.infradead.org
Subject: [PATCH RESEND 4/7] drm/panel: jadard-jd9365da-h3: Add Higole F8R panel
Date: Sun, 20 Dec 2026 22:37:17 +0000
Message-Id: <20261220223720.483103-5-dieselnutjob@tuxtab.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261220223720.483103-1-dieselnutjob@tuxtab.com>
References: <20261220223720.483103-1-dieselnutjob@tuxtab.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 21 Dec 2026 08:36:09 +0000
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the 8" 800x1280 panel of the Higole F8R tablet. Its JD9365 is
configured by OTP, so the init sequence only wakes it up, as the vendor
BSP does. The panel ignores those commands until the host has started
sending video, so use init_in_enable. The mode needs negative sync
polarities.

Written with the help of an AI assistant (Claude); reviewed and tested
on the hardware by the submitter.

Signed-off-by: Philip <dieselnutjob@tuxtab.com>
---
 .../gpu/drm/panel/panel-jadard-jd9365da-h3.c  | 48 +++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/drivers/gpu/drm/panel/panel-jadard-jd9365da-h3.c b/drivers/gpu/drm/panel/panel-jadard-jd9365da-h3.c
index 825d1f590..a81f87f93 100644
--- a/drivers/gpu/drm/panel/panel-jadard-jd9365da-h3.c
+++ b/drivers/gpu/drm/panel/panel-jadard-jd9365da-h3.c
@@ -3188,6 +3188,50 @@ static const struct jadard_panel_desc dcltek_dt300250_desc = {
 	.init = dcltek_dt300250_init_cmds,
 };
 
+static int higole_f8r_panel_init(struct jadard *jadard)
+{
+	struct mipi_dsi_multi_context dsi_ctx = { .dsi = jadard->dsi };
+
+	/*
+	 * The panel is configured by OTP; the vendor BSP only woke it up,
+	 * sending both commands as DCS short writes with a (zero) parameter.
+	 */
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, MIPI_DCS_EXIT_SLEEP_MODE, 0x00);
+	mipi_dsi_msleep(&dsi_ctx, 120);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, MIPI_DCS_SET_DISPLAY_ON, 0x00);
+	mipi_dsi_msleep(&dsi_ctx, 20);
+
+	return dsi_ctx.accum_err;
+}
+
+static const struct jadard_panel_desc higole_f8r_panel_desc = {
+	.mode_4ln = &(const struct drm_display_mode) {
+		.clock		= 78000,
+		.hdisplay	= 800,
+		.hsync_start	= 800 + 80,
+		.hsync_end	= 800 + 80 + 20,
+		.htotal		= 800 + 80 + 20 + 80,
+		.vdisplay	= 1280,
+		.vsync_start	= 1280 + 16,
+		.vsync_end	= 1280 + 16 + 8,
+		.vtotal		= 1280 + 16 + 8 + 22,
+		.width_mm	= 108,
+		.height_mm	= 172,
+		/* The vendor BSP uses active-low syncs. */
+		.flags		= DRM_MODE_FLAG_NHSYNC | DRM_MODE_FLAG_NVSYNC,
+		.type		= DRM_MODE_TYPE_DRIVER | DRM_MODE_TYPE_PREFERRED,
+	},
+	.lanes = 4,
+	.format = MIPI_DSI_FMT_RGB888,
+	.init = higole_f8r_panel_init,
+	.init_in_enable = true,
+	.vcioo_to_lp11_delay_ms = 20,
+	.display_off_to_enter_sleep_delay_ms = 20,
+	.enter_sleep_to_reset_down_delay_ms = 120,
+	.mode_flags = MIPI_DSI_MODE_VIDEO | MIPI_DSI_MODE_VIDEO_BURST |
+		      MIPI_DSI_MODE_LPM | MIPI_DSI_MODE_NO_EOT_PACKET,
+};
+
 static int jadard_dsi_probe(struct mipi_dsi_device *dsi)
 {
 	struct device *dev = &dsi->dev;
@@ -3298,6 +3342,10 @@ static const struct of_device_id jadard_of_match[] = {
 		.compatible = "dcltek,dt300250",
 		.data = &dcltek_dt300250_desc
 	},
+	{
+		.compatible = "higole,f8r-panel",
+		.data = &higole_f8r_panel_desc
+	},
 	{
 		.compatible = "kingdisplay,kd101ne3-40ti",
 		.data = &kingdisplay_kd101ne3_40ti_desc
-- 
2.25.1

