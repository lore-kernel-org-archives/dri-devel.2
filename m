Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84DBB606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:45:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=siemens.com header.i=alessandro.zini@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=XUEGoLTq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ADD8B10FC1D;
	Tue,  8 Dec 2026 15:44:13 +0000 (UTC)
X-Greylist: delayed 602 seconds by postgrey-1.36 at gabe;
 Mon, 07 Dec 2026 15:12:27 UTC
Received: from mta-65-226.siemens.flowmailer.net
 (mta-65-226.siemens.flowmailer.net [185.136.65.226])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9804610ECCA
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 15:12:27 +0000 (UTC)
Received: by mta-65-226.siemens.flowmailer.net with ESMTPSA id
 2026120715022380161257070002071d
 for <dri-devel@lists.freedesktop.org>;
 Mon, 07 Dec 2026 16:02:23 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=alessandro.zini@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=kdsKdOFTKSqX2C5MHBF0gsfYJeTXWfE++3kCjQ5C7XE=;
 b=XUEGoLTqJ4JmSvCgJmpRKHQUSaT7z1Crkg/e3Bdk1wxm804fH3bYpuuXTQK98MP0h7aRKX
 CfcFNmhCBpEozc//vPNJ6RZetemsJRF2Dh4ciyPWozWP0FfqgwBHie4ZAjsKcO8CSCLW91vu
 vqwp5D5pPiciiVUEw2oJ8In2ux/JGv4bXDShmMrDmYlOL0XjPdiEQAUX3nXkigmOlNMsujiK
 mc3jsglodc1N4MhlT61X6nhcAK1n8aYGauoIbpsBUo3yXkZsvRnMctnGXXbWZcopIDGMgmlx
 FHhEnEj9HIhyeSU7IkmkmWEE2hGZPnGoPTwg/dpLaPcEZPgSky3aXmPw==;
From: Alessandro Zini <alessandro.zini@siemens.com>
To: neil.armstrong@linaro.org, jesszhan0024@gmail.com, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org
Cc: maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, thierry.reding@gmail.com,
 sam@ravnborg.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, Wang Yang <yang.wang-wy@siemens.com>,
 Alessandro Zini <alessandro.zini@siemens.com>
Subject: [PATCH v3 3/3] drm/panel: simple: Add support for Goworld TFM19048B
 panel
Date: Mon,  7 Dec 2026 16:02:06 +0100
Message-ID: <20261207150206.561354-4-alessandro.zini@siemens.com>
In-Reply-To: <20261207150206.561354-1-alessandro.zini@siemens.com>
References: <20261207150206.561354-1-alessandro.zini@siemens.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1327013:519-21489:flowmailer
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:16 +0000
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wang Yang <yang.wang-wy@siemens.com>

Add display timing and panel descriptor for the Goworld TFM19048B LCD
panel.
Register the panel in the of_device_id table with the compatible string
"goworld,tfm19048b".

The module is also known as TFM16701A and TFM17839B, earlier revisions
with the same timing, interface and outline, so the compatible uses the
module number and not ILI6150H6, the driver IC of revision A.

The back porches subtract the sync pulse, which the datasheet counts in
them: the default mode is 1344 x 635 instead of 1345 x 638, the same
totals as the in-tree startek,kd070hdfld092 and avic,tm070ddh03.

.size is the active area, 154.2 x 85.9 mm.

Signed-off-by: Wang Yang <yang.wang-wy@siemens.com>
[alessandro: module number as compatible, DE flag, datasheet values]
Signed-off-by: Alessandro Zini <alessandro.zini@siemens.com>
---
 drivers/gpu/drm/panel/panel-simple.c | 33 ++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/drivers/gpu/drm/panel/panel-simple.c b/drivers/gpu/drm/panel/panel-simple.c
index fe93f59c1d8ee..f6f637a85e91d 100644
--- a/drivers/gpu/drm/panel/panel-simple.c
+++ b/drivers/gpu/drm/panel/panel-simple.c
@@ -2525,6 +2525,36 @@ static const struct panel_desc giantplus_gpm940b0 = {
 	.bus_flags = DRM_BUS_FLAG_DE_HIGH | DRM_BUS_FLAG_PIXDATA_SAMPLE_POSEDGE,
 };
 
+static const struct display_timing goworld_tfm19048b_timing = {
+	.pixelclock = { 44900000, 51200000, 63000000 },
+	.hactive = { 1024, 1024, 1024 },
+	.hfront_porch = { 16, 160, 216 },
+	.hback_porch = { 20, 159, 159 },
+	.hsync_len = { 1, 1, 140 },
+	.vactive = { 600, 600, 600 },
+	.vfront_porch = { 1, 12, 127 },
+	.vback_porch = { 3, 20, 22 },
+	.vsync_len = { 1, 3, 20 },
+	.flags = DISPLAY_FLAGS_DE_HIGH,
+};
+
+static const struct panel_desc goworld_tfm19048b = {
+	.timings = &goworld_tfm19048b_timing,
+	.num_timings = 1,
+	.bpc = 8,
+	.size = {
+		.width = 154,
+		.height = 86,
+	},
+	.delay = {
+		.enable = 25,
+		.disable = 25,
+	},
+	.bus_format = MEDIA_BUS_FMT_RGB888_1X7X4_SPWG,
+	.bus_flags = DRM_BUS_FLAG_DE_HIGH,
+	.connector_type = DRM_MODE_CONNECTOR_LVDS,
+};
+
 static const struct display_timing hannstar_hsd070pww1_timing = {
 	.pixelclock = { 64300000, 71100000, 82000000 },
 	.hactive = { 1280, 1280, 1280 },
@@ -5903,6 +5933,9 @@ static const struct of_device_id platform_of_match[] = {
 	}, {
 		.compatible = "giantplus,gpm940b0",
 		.data = &giantplus_gpm940b0,
+	}, {
+		.compatible = "goworld,tfm19048b",
+		.data = &goworld_tfm19048b,
 	}, {
 		.compatible = "hannstar,hsd070pww1",
 		.data = &hannstar_hsd070pww1,
-- 
2.56.1

