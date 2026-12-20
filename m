Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85774606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 08:36:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=tuxtab.com header.i=@tuxtab.com header.a=rsa-sha256 header.s=2016050301 header.b=Mfsy/Bd2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A1D0A10F015;
	Mon, 21 Dec 2026 08:36:46 +0000 (UTC)
Received: from mx.pscan.uk (mx.pscan.uk [51.195.150.36])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 69CCB10E10B
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 23:18:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=tuxtab.com; 
 s=2016050301;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To
 :Message-Id:Date:Subject:Cc:To:From:Content-Type;
 bh=SZL1w+CPJWaOQdUTr8KOXiPNkPB8kWAo3Y8JL+wVKZY=; b=Mfsy/Bd26wvn7qIIT3M6cG2Lfq
 pVxgrADsXS9v+3BsPkAXVFPJjnBGBob9/2LjiV6dKtl1FV7YOfPNL28NaSFoUNeGHziIAzFq85GZF
 nPjmgYfo76/L1cDKpRSz93//djwofO0qsIQc4C3HRI33ycoTgcUlAjZ8wrzJ08//x0FA=;
Received: from [2a00:23c8:5aa4:901::1f6] (helo=desktop.lan)
 by mx.pscan.uk with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (Exim 4.100.3 (FreeBSD)) (envelope-from <dieselnutjob@tuxtab.com>)
 id 1xfPXD-000000008ed-3Dgi; Sun, 20 Dec 2026 22:37:43 +0000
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
Subject: [PATCH RESEND 3/7] drm/panel: jadard-jd9365da-h3: Allow sending the
 init sequence from enable()
Date: Sun, 20 Dec 2026 22:37:16 +0000
Message-Id: <20261220223720.483103-4-dieselnutjob@tuxtab.com>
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

Some panels ignore DCS commands sent while the DSI host is still in
command mode with the clock lane in LP-11, as it is during prepare().
Add an init_in_enable flag so such panels get their init sequence from
enable(), once the host has started sending video.

Written with the help of an AI assistant (Claude); reviewed and tested
on the hardware by the submitter.

Signed-off-by: Philip <dieselnutjob@tuxtab.com>
---
 .../gpu/drm/panel/panel-jadard-jd9365da-h3.c  | 23 +++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-jadard-jd9365da-h3.c b/drivers/gpu/drm/panel/panel-jadard-jd9365da-h3.c
index 5202c1ffc..825d1f590 100644
--- a/drivers/gpu/drm/panel/panel-jadard-jd9365da-h3.c
+++ b/drivers/gpu/drm/panel/panel-jadard-jd9365da-h3.c
@@ -32,6 +32,11 @@ struct jadard_panel_desc {
 	enum mipi_dsi_pixel_format format;
 	int (*init)(struct jadard *jadard);
 	bool lp11_before_reset;
+	/*
+	 * Some panels ignore commands sent before the host has started
+	 * sending video: send the init sequence from enable() instead.
+	 */
+	bool init_in_enable;
 	bool reset_before_power_off_vcioo;
 	unsigned int vcioo_to_lp11_delay_ms;
 	unsigned int lp11_to_reset_delay_ms;
@@ -127,11 +132,20 @@ static int jadard_prepare(struct drm_panel *panel)
 	gpiod_set_value_cansleep(jadard->reset, 0);
 	msleep(130);
 
-	ret = jadard->desc->init(jadard);
-	if (ret)
-		return ret;
+	if (jadard->desc->init_in_enable)
+		return 0;
 
-	return 0;
+	return jadard->desc->init(jadard);
+}
+
+static int jadard_enable(struct drm_panel *panel)
+{
+	struct jadard *jadard = panel_to_jadard(panel);
+
+	if (!jadard->desc->init_in_enable)
+		return 0;
+
+	return jadard->desc->init(jadard);
 }
 
 static int jadard_unprepare(struct drm_panel *panel)
@@ -175,6 +189,7 @@ static const struct drm_panel_funcs jadard_funcs = {
 	.disable = jadard_disable,
 	.unprepare = jadard_unprepare,
 	.prepare = jadard_prepare,
+	.enable = jadard_enable,
 	.get_modes = jadard_get_modes,
 	.get_orientation = jadard_panel_get_orientation,
 };
-- 
2.25.1

