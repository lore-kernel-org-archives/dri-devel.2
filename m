Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C85BD606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:28:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a0XofK/j
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3B38610E179;
	Fri, 11 Dec 2026 23:28:49 +0000 (UTC)
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com
 [74.125.82.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CF0CC10E3FA
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 23:28:42 +0000 (UTC)
Received: by mail-dy1-f177.google.com with SMTP id
 5a478bee46e88-3282db206d3so3085567eec.0
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 15:28:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797031722; x=1797636522; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=faumaczE17pGP6olQ8VKBy6Kr7MH1RbbyMb+k0PylIM=;
 b=a0XofK/jEb9KaZ1g21vqxYI9S+FgD1oix7jkMkVxLwTfa3jJpwTwCFOBDVI15WMhuC
 OyuV5aavIZ2KjboaIBS//Gc4jjINHD/NNE/F7UUv2iwXs07aB4q5umevUt9aZinsHzg8
 IPedCMR2t2DBcFCFRvlwm0Rrn7rbu0eSE8KLL7m4++fTriQuddOhaFHgcj/hJisZMK2F
 uZJX0zGpV8xaF64HciN0PH2aE0zit5N0/Hz2H82HSyligsoKWgrWpUY9QKRJ0kmQ9QgM
 lZ89K4fTDZ8WEtpg405H3qOtKQ0TAGG0Uu0OjcQEfXmHr450Xz3XT9ue2m5Bkn4v2TEV
 dKYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797031722; x=1797636522;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=faumaczE17pGP6olQ8VKBy6Kr7MH1RbbyMb+k0PylIM=;
 b=nn2HbngC74IEzTZ8LyzhO2kZe3BtdDsSZRo6Yn7FFr3peZlZeF5HCuKtLzwLd8NeZv
 hhhwjQU9YAFQPilvyrS894p+n1Y4XYfYw6di5jvfOSaVkF6g0WiAl3ucccCLLcLPOtas
 TDlt9edKnDBRMVaP6HWVPMGg2KSdQ/9EQnmGjzdvoTQBK4qweycFK0NL8wR9iHV19fua
 w08UPWpcnJ/Rf4MLuV67akVDOiP1TR10qPn+V/7Jct8XUdcjJUMANK2gx6V1YO+Mt645
 85nHTE5no6pW+kmSaLFN/is7R0q6EoqeBRGZIwupE0BFcqiGMMG1gRln2tOcV0gCMmaI
 Zrew==
X-Forwarded-Encrypted: i=1;
 AL+hErETO0NNyRsfjvQz7I51KFMdKqiv1AfRk62ESgXRxN0hgbge5numO7w4mgK95YRF8MdiXiMDrcsdBas=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF8nxRfWORifAkjPoI4afkdXTAe1pPC+khY6uN2nIzF34FO590e
 xrvXvlkHx7ka1T+RXTaTqm5Eiv4LPLVaToe6B4U+jVJvKgVeSV2Mz1VE
X-Gm-Gg: AZFdTZc6/rI+zmcV/RY6URu64ZJE+htwxqlFBSFZDa/5aOdiwSlUDfrrCQonDyvu1dn
 x8fwCPkV9O3+S8pRDJPOwDc02NX5qkZWifGKUQ1HszMI9yn71otS2KU124Fb/3GGc3evsdzMnfp
 dhRsR+37y64E1j2f6qgmsZMq6GTzwnJQiwqgJN7040Bf5ikn41rRiHYAaHFLqUoHgRoH25d0qVy
 RngkQlWC2utC0FSE/78bKcRT0oRnUuCRcHOo4uryXRPLk9Fx9o5fhJZFpC6gK6G/S1/pkr2GFsM
 3QL2rOkZZv+I+94qeTSwjqEGkVdKp3yzK7VUFeh38wSdYpsdZw6gJrU2NO3KCV8+Rk1pxq8QJ8O
 mRYVpQutyvQju2mAlLmKzmi1n2OvsFr8ArQ9T/sifkaAsTKMWZVLtGazj/OGf8LuEZrtQ70hh4k
 K973enyfOA7dez1qM7hMCR7zfiMWMm9aM8dmsF3/9xthZ9+Ru24TR+khokUzQxAu5Nklx6VOavz
 n4QjOh5ZD4aqMo5idmUGr20RmCO6e+3XRPN5cvpVEykPYBm81Il5VJUiFJAZb0sY85v5WxCcIUc
 Qz0dmhNw95KlBtLzpH5VPa/Sh4PHpDAjcwuql4FzUEFc9zK3g/XbPsOJPbwcT0E8LpqBtkNOiSd
 pjglzLoCbcOrSEcLosb9mg3Q=
X-Received: by 2002:a05:7300:818b:b0:387:4fda:8134 with SMTP id
 5a478bee46e88-389e368165bmr3760542eec.39.1797031721854; 
 Fri, 11 Dec 2026 15:28:41 -0800 (PST)
Received: from fabio-X870-EAGLE-WIFI7.tail2bb604.ts.net
 ([2804:1b3:a800:cdd0:dd60:6cdf:dbc4:2f17])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f7736b59sm197947eec.29.2026.12.11.15.28.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 15:28:41 -0800 (PST)
From: Fabio Estevam <festevam@gmail.com>
To: neil.armstrong@linaro.org
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 LW@karo-electronics.de, Fabio Estevam <festevam@gmail.com>
Subject: [PATCH 2/2] drm/panel: simple: Add EDT ETML1010G0DKA panel
Date: Fri, 11 Dec 2026 20:28:31 -0300
Message-ID: <20261211232833.1103571-2-festevam@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211232833.1103571-1-festevam@gmail.com>
References: <20261211232833.1103571-1-festevam@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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

Add support for the EDT ETML1010G0DKA 10.1-inch 1280x800 LVDS panel
used in the Ka-Ro TX6 MB7 device trees.

Use the 71.1 MHz mode, active area and 24-bit SPWG format from Lothar
Waßmann's 2017 submission.

Link: https://lists.openwall.net/linux-kernel/2017/10/11/486
Signed-off-by: Fabio Estevam <festevam@gmail.com>
---
 drivers/gpu/drm/panel/panel-simple.c | 29 ++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/drivers/gpu/drm/panel/panel-simple.c b/drivers/gpu/drm/panel/panel-simple.c
index 4455de340c34..7f018daad156 100644
--- a/drivers/gpu/drm/panel/panel-simple.c
+++ b/drivers/gpu/drm/panel/panel-simple.c
@@ -2279,6 +2279,32 @@ static const struct panel_desc edt_etml0700y5dha = {
 	.connector_type = DRM_MODE_CONNECTOR_LVDS,
 };
 
+static const struct drm_display_mode edt_etml1010g0dka_mode = {
+	.clock = 71100,
+	.hdisplay = 1280,
+	.hsync_start = 1280 + 25,
+	.hsync_end = 1280 + 25 + 80,
+	.htotal = 1280 + 25 + 80 + 55,
+	.vdisplay = 800,
+	.vsync_start = 800 + 5,
+	.vsync_end = 800 + 5 + 2,
+	.vtotal = 800 + 5 + 2 + 16,
+	.flags = DRM_MODE_FLAG_NHSYNC | DRM_MODE_FLAG_NVSYNC,
+};
+
+static const struct panel_desc edt_etml1010g0dka = {
+	.modes = &edt_etml1010g0dka_mode,
+	.num_modes = 1,
+	.bpc = 8,
+	.size = {
+		.width = 217,
+		.height = 136,
+	},
+	.bus_format = MEDIA_BUS_FMT_RGB888_1X7X4_SPWG,
+	.bus_flags = DRM_BUS_FLAG_DE_HIGH,
+	.connector_type = DRM_MODE_CONNECTOR_LVDS,
+};
+
 static const struct display_timing edt_etml1010g3dra_timing = {
 	.pixelclock = { 66300000, 72400000, 78900000 },
 	.hactive = { 1280, 1280, 1280 },
@@ -5876,6 +5902,9 @@ static const struct of_device_id platform_of_match[] = {
 	}, {
 		.compatible = "edt,etml0700y5dha",
 		.data = &edt_etml0700y5dha,
+	}, {
+		.compatible = "edt,etml1010g0dka",
+		.data = &edt_etml1010g0dka,
 	}, {
 		.compatible = "edt,etml1010g3dra",
 		.data = &edt_etml1010g3dra,
-- 
2.43.0

