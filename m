Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 312F9606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 06:49:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qQbQn57A
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 92F9C10ED0E;
	Mon, 28 Dec 2026 06:48:57 +0000 (UTC)
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com
 [209.85.215.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E9A4110ED12
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 06:48:46 +0000 (UTC)
Received: by mail-pg1-f174.google.com with SMTP id
 41be03b00d2f7-ce46f965939so535432a12.2
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 22:48:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798440526; x=1799045326; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CgakTJr2tO2sCJDz6NEb35EDFtKJhXYLlA8rSSNYoYM=;
 b=qQbQn57A4veUnSt0KIOoaqO0uGdUef4vKac0kbFNdwWyPvg1HWr4b0BWan8xgCg8bg
 /ChhXi1D9W8veKI2gckpG0LzQeisLVtlJ1qbLd9h8bbVFVeXHq9gFRrjI91PTM5m3yn2
 nHa0KFZeXRszkRSzFLj3M90IAdqJ4ehehPR+/lErAry++CB48bYVuOp6Lawyyl6Eliwb
 olOt5SDFzGWo5SXkZLljITdmucf+dcEq/hVfObV20R0qOlt84Dx2T2ZNy/Cfx5hiDny0
 xnv7XtlBjh0UGPCULci67vJcbiiPEvpbvWGXoldjlXlstesJ5CJJEK4vuI2aPsqAXyvM
 0/Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798440526; x=1799045326;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=CgakTJr2tO2sCJDz6NEb35EDFtKJhXYLlA8rSSNYoYM=;
 b=lNaYLHz9cFULQAjSdG2E8Ovbdw9vonR10eX468ybRram8nUpBPY4QZTFrSrCT72BVX
 DBNrA/Zv5OY9mWqrF7xIeHe2DqS9FVbTsy6MP+yasjfmJ+hQMWeZZmeZCDfI1WOXVc7n
 I2ad1i60O4AQCVPYrGN6DcimmlrSaxhHeDVRWio5KZquT00/dnmWn3cD6lTCE4WZQ9Sm
 1/Q4mcVhUQqFj7et0xWd8E2a7ix3PDNbvPSN9e+8fwNIgFugLF61pTUeBUW7twhJm7ud
 KlHpQ0KviVTzan/+JUePdOpPqroenrDhkPgrLxvbyjkk2D+DqDhrdPDhF5irC0bZ8X7x
 HhiA==
X-Forwarded-Encrypted: i=1;
 AL+hErH/gQQdv0mGBZVqgmIjQuipItvjZIk1p2vTr4oa9GjZ6mI7IoOh78UygXKb7yNa1rF3k7LJQ4BkFck=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEviUUfKYl1wlAdHr4/lSzgJMqqrhNwriR/qRCnhtH1i2ypqIYt
 bVs7PDMK0SgQWwofspCLh29FIxkxMekdgpYWDiFaYkysopfLts904E/g
X-Gm-Gg: AZFdTZdZ8XPNwuCzlclIU03oYWK/6TtcnxDUKzOke+vt547+C/Yrd+wT0uK+Zk4YrsP
 nge3LwDqlVzex0gZyM4dpWfY+S25KW2xE2HJiPR5Rt9coEQbBpPIZxzFGxMSgO44xZtKvDKFWv8
 cprzDBXJ7UnwNzeqTU/X9KGx7wqhjHgN91vtKqMPPJnyiIbC3MY2+XSIITrDCyLKmfmu53r1DY2
 7uLfJ5pramYGHS6S6NokZdT1F6heg1/s5/4zP+6x1MbQWgT+wnEO0M4oiY4N3qzv5tH3Pq0MBUp
 I/WRI6Yil9psnOlCcdknfa7q6p0KdCKrZRYsOFJ0bnjSFL421SYNtRpY3Kc7CHj8COXQMYi0Nx+
 U5cR3pXHunivvxK+UP4Z9fuL6EqGNj9+ungkDTYDAU7FOvDmVZ1JqxEu5WhPdDHk/va3C8JpT8a
 mfW9vCPOSgUkC+WwqeFROPpJug5w/h8SLXU2WUeCqiTTnp85dc0HXe9BPkq2/fTfotxx9MZW5rT
 MSsbPBDqOIVOtARl3op9aIIyR2tkRwrOfaxbD2OhysIGkFM4cu1qEaxoFiCwmTToLnSD9jz44xF
 MH5k1XtRLneTTNwjU/hxGEhgn36RW5jODtZBMgN2LmM77MeyClJpwXTRpGe3Xt/IX+0uuWBR7Im
 R2MKWoZOOsE+MHK+L
X-Received: by 2002:a17:90b:17ca:b0:3b9:53f8:d4d1 with SMTP id
 98e67ed59e1d1-3bbbb491063mr14676455a91.40.1798440526317; 
 Sun, 27 Dec 2026 22:48:46 -0800 (PST)
Received: from anarsoul-xps15.lan (d75-157-219-253.bchsia.telus.net.
 [75.157.219.253]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3ba0f1dd4a6sm45001896a91.10.2026.12.27.22.48.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 22:48:45 -0800 (PST)
From: Vasily Khoruzhick <anarsoul@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Albert Esteve <aesteve@redhat.com>,
 =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig=20=28The=20Capable=20Hub=29?=
 <u.kleine-koenig@baylibre.com>, Icenowy Zheng <icenowy@aosc.io>,
 Torsten Duwe <duwe@suse.de>, dri-devel@lists.freedesktop.org
Cc: Vasily Khoruzhick <anarsoul@gmail.com>
Subject: [PATCH 3/5] drm/bridge: analogix-anx6345: enable the panel after link
 training
Date: Sun, 27 Dec 2026 23:45:56 -0700
Message-ID: <20261228064814.2216800-4-anarsoul@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228064814.2216800-1-anarsoul@gmail.com>
References: <20261228064814.2216800-1-anarsoul@gmail.com>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

anx6345_bridge_enable() calls drm_panel_enable() before the panel is even
powered up, so the backlight is turned on long before there is any video.
If link training has to be retried, it is visible as an extra blink.

It also means that the backlight is off only for tens of milliseconds if
the display is disabled and then enabled again right away, while the
datasheet of the panel used in Pinebook requires at least 100 ms.

Enable the panel once the link is trained and video output is enabled.
Disable it first in anx6345_bridge_disable(), before video is turned off.

The panel is not enabled now if the bridge fails to start, so don't try to
disable it in this case.

Signed-off-by: Vasily Khoruzhick <anarsoul@gmail.com>
---
 .../drm/bridge/analogix/analogix-anx6345.c    | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/bridge/analogix/analogix-anx6345.c b/drivers/gpu/drm/bridge/analogix/analogix-anx6345.c
index c52d709c5d1a..d89c5d4cb354 100644
--- a/drivers/gpu/drm/bridge/analogix/analogix-anx6345.c
+++ b/drivers/gpu/drm/bridge/analogix/analogix-anx6345.c
@@ -684,14 +684,18 @@ static void anx6345_bridge_disable(struct drm_bridge *bridge,
 {
 	struct anx6345 *anx6345 = bridge_to_anx6345(bridge);
 
+	/* Nothing to do if anx6345_start() failed, the panel isn't enabled */
+	if (!anx6345->powered)
+		return;
+
+	if (anx6345->panel)
+		drm_panel_disable(anx6345->panel);
+
 	/* Power off all modules except configuration registers access */
 	anx6345_set_bits(anx6345->map[I2C_IDX_TXCOM], SP_POWERDOWN_CTRL_REG,
 			 SP_HDCP_PD | SP_AUDIO_PD | SP_VIDEO_PD | SP_LINK_PD);
-	if (anx6345->panel)
-		drm_panel_disable(anx6345->panel);
 
-	if (anx6345->powered)
-		anx6345_poweroff(anx6345);
+	anx6345_poweroff(anx6345);
 }
 
 static void anx6345_bridge_enable(struct drm_bridge *bridge,
@@ -700,9 +704,6 @@ static void anx6345_bridge_enable(struct drm_bridge *bridge,
 	struct anx6345 *anx6345 = bridge_to_anx6345(bridge);
 	int err;
 
-	if (anx6345->panel)
-		drm_panel_enable(anx6345->panel);
-
 	err = anx6345_start(anx6345);
 	if (err) {
 		DRM_ERROR("Failed to initialize: %d\n", err);
@@ -712,6 +713,10 @@ static void anx6345_bridge_enable(struct drm_bridge *bridge,
 	err = anx6345_config_dp_output(anx6345);
 	if (err)
 		DRM_ERROR("Failed to enable DP output: %d\n", err);
+
+	/* Turn on the backlight only when there is something to show */
+	if (anx6345->panel)
+		drm_panel_enable(anx6345->panel);
 }
 
 static const struct drm_bridge_funcs anx6345_bridge_funcs = {
-- 
2.56.1

