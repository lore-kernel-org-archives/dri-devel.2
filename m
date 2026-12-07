Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48684606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:43:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=b7qpHXGv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F2EEF10FBC2;
	Tue,  8 Dec 2026 15:43:38 +0000 (UTC)
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com
 [209.85.221.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9184610F0A5
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 09:03:07 +0000 (UTC)
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-4ac109a8a12so1690425f8f.3
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 01:03:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=bytesatwork-ch.20260707.gappssmtp.com; s=20260707; t=1796634186; x=1797238986;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=UhndqSZDKw2NNLvW+wK68Tz1HwiOOmfOeQBCMhAJylc=;
 b=b7qpHXGvzCke5mtZMsM514jTOvgdYBmKCbQo8DWMHwSiwMU38NPqMt6AApAIloHj7m
 SJYrMhUnDn+R9MsGIaOCU2zjUaGyvqxA3BGWCgggUIKwJx3XNlmtt0LuaCSGsaPn2QZl
 6U30HqekNqYPWmKbmHnvBDUVpgY96cEGVSgZzSXYWalaV+Egcjy+8UOyB7CpxR899iJz
 VdQugGRrdH/3EovS+PYNo6IR7yNpoSDVB3OT330XFopTzZfmDaaCs/usaGtGqI+aKhFr
 1kdbHtgg5t8mvfHultKfOI4JgW7jE0NpjdUXc5m0rV0FkFIqNqx8RJSDpH1nE/NP7GuQ
 S1/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796634186; x=1797238986;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UhndqSZDKw2NNLvW+wK68Tz1HwiOOmfOeQBCMhAJylc=;
 b=0zKFNzDbAghErDMSPgTGr6B2OeMzH7EBdPSxO1y/l/fjmcPY2BLQppwSpA3d/dvlYJ
 7cXzEOpjXKkRBTcRpnbA0PeVNTAuhm7Zmijv3rZWc66eU/GArmISVTqnTVDV++6w88G6
 bnRlMzepguu6HR44/u15MWdZAo6TEAw5HEwPhNVQ7UneUwRdHEMhU6K6Y2WSMtei4/KE
 7yEWamzQbudYlvnEZstCPV4Rq+bakZylImvleEta+Ve0ChvuIIdGsiAltOz1twp55wEm
 U3gajk4ti2c+YLFst55nH2uXeHO54KY2EfgNzcTVkxRU8XHifYiM0RYNzbFBbGSIzZUd
 vP0g==
X-Gm-Message-State: AB4q+uEAVyiB2jTPaSpI5kN+PdwVpoJpkn0KKszkspogGlEN+YeTY90H
 1sDCbyqvYKYoisQe+Vyky/W0aAQb9q9lk9lQCBsNLdM3SlrkyodeW/EvEP4zV964ukM=
X-Gm-Gg: AZFdTZeiqs1rEbNMy+4BMyNUOO4ii9iRo8Db03TWYluoaDVWTm3yWKb+8Jxp2StNa6S
 tYydM9SbImoAsveRTrhJWN5+jtveP4jiCJM5FFHTnEyy9St74jm85o9kpd8wb1PoqI80gwaNHSs
 Gfyj3Ff0aDcWoMI4jla2+GOxuk23DHRYcxyvqLwSrynubl5ag3CW/2tv+CbVHEI38mt19vcGDws
 X1hYyxl+mK6WnHBOVTZK+qu8Opme1x5Lb7pWfYUdR2bLLwU0tD4VnUwnqM91/MpEqsxHFruWhOL
 26xrxorpP7qODKGU3HELNbTn5oiWaT7wapYkoJGFTH6bjpbVcBSyQ3d8i8jYMS8BkcSPXFGma5j
 GyStfT7I242vzLlmAtTu2WRgxdV3Kb45OUzFFRQN6AjltlYQq/vOIDKw9gcvkav7rlXI+29bKyC
 OgMaEmzSR+IDfh8smMbnm/H+CHxLnrrPaWYh1JP6S46NGxxm/OTGgxzaW7owT4Ot7kxzNdz9lxr
 sCwByQW4SCN8xnUiJdOzhq61mV7UpBIhkVmlwsWf+DmDrwx0nPIl0l4idgLJ6j9Lx8lA9PoMhNv
 OsidPGZ1UwAH40/QyFtScPzlAn2sAgNLdmPj4dHTT5xcRBDHRqvQpDeb7xzCJv+tROdjZU5+HlV
 YXn+rkQxlYA==
X-Received: by 2002:a05:6000:2893:b0:48e:20ed:d5e7 with SMTP id
 ffacd0b85a97d-4d1e9b20967mr19400867f8f.34.1796634186011; 
 Mon, 07 Dec 2026 01:03:06 -0800 (PST)
Received: from frobdeb.bytesatwork.ch (162.40.150.83.ftth.as8758.net.
 [83.150.40.162]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d172e41e06sm22654124f8f.24.2026.12.07.01.03.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 01:03:05 -0800 (PST)
From: Frank Obergfell <frank.obergfell@bytesatwork.ch>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 =?UTF-8?q?Stephan=20D=C3=BCnner?= <stephan.duenner@bytesatwork.ch>,
 Frank Obergfell <frank.obergfell@bytesatwork.ch>
Subject: [PATCH 2/2] drm/panel: simple: Add Youritech ET050WV05 panel
Date: Mon,  7 Dec 2026 10:02:42 +0100
Message-ID: <20261207090242.410114-3-frank.obergfell@bytesatwork.ch>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207090242.410114-1-frank.obergfell@bytesatwork.ch>
References: <20261207090242.410114-1-frank.obergfell@bytesatwork.ch>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:14 +0000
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Stephan Dünner <stephan.duenner@bytesatwork.ch>

Add Youritech ET050WV05 5" WVGA (800x480) LVDS TFT LCD panel.

Signed-off-by: Stephan Dünner <stephan.duenner@bytesatwork.ch>
Signed-off-by: Frank Obergfell <frank.obergfell@bytesatwork.ch>
---
 drivers/gpu/drm/panel/panel-simple.c | 30 ++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/drivers/gpu/drm/panel/panel-simple.c b/drivers/gpu/drm/panel/panel-simple.c
index fe93f59c1d8e..1fd2ed3fc7c3 100644
--- a/drivers/gpu/drm/panel/panel-simple.c
+++ b/drivers/gpu/drm/panel/panel-simple.c
@@ -5666,6 +5666,33 @@ static const struct panel_desc mchp_ac69t88a = {
 	},
 	.bus_flags = DRM_BUS_FLAG_DE_HIGH,
 	.bus_format = MEDIA_BUS_FMT_RGB888_1X7X4_JEIDA,
+};
+
+static const struct drm_display_mode youritech_et050wv05_ct_mode = {
+	.clock = 25000,
+	.hdisplay = 800,
+	.hsync_start = 800 + 8,
+	.hsync_end = 800 + 8 + 8,
+	.htotal = 800 + 8 + 8 + 4,
+	.vdisplay = 480,
+	.vsync_start = 480 + 8,
+	.vsync_end = 480 + 8 + 8,
+	.vtotal = 480 + 8 + 8 + 4,
+};
+
+static const struct panel_desc youritech_et050wv05_ct = {
+	.modes = &youritech_et050wv05_ct_mode,
+	.bpc = 8,
+	.num_modes = 1,
+	.size = {
+		.width = 108,
+		.height = 64,
+	},
+	.delay = {
+		.prepare = 50,
+		.disable = 50,
+	},
+	.bus_format = MEDIA_BUS_FMT_RGB888_1X7X4_SPWG,
 	.connector_type = DRM_MODE_CONNECTOR_LVDS,
 };
 
@@ -6284,6 +6311,9 @@ static const struct of_device_id platform_of_match[] = {
 	}, {
 		.compatible = "microchip,ac69t88a",
 		.data = &mchp_ac69t88a,
+	}, {
+		.compatible = "youritech,et050wv05",
+		.data = &youritech_et050wv05_ct,
 	}, {
 		/* Must be the last entry */
 		.compatible = "panel-dpi",
-- 
2.47.3

