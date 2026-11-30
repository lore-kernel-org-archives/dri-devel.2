Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 905C5606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:15:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tOWBmFtX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 124F910F1A0;
	Mon, 30 Nov 2026 15:15:43 +0000 (UTC)
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com
 [209.85.210.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CDFEF10E081
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 07:44:57 +0000 (UTC)
Received: by mail-pf1-f171.google.com with SMTP id
 d2e1a72fcca58-89d6bd67045so4604430b3a.0
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 23:44:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796024697; x=1796629497; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vTUB8bB4bj5dHyt36o0lVgT4iLV5VcVtfMg5bllJFcs=;
 b=tOWBmFtXbQWqPIN2qWOiHeNBwkih7p7ayqYVIpS53X11D0rHPWh/WLViZTBLleKD2V
 LO4J/uZfU2tKPbpR/8eNDOKrARpTpu4NlgkMOwjyMTpDmYru4SIpvuZqNMUT3UwXOkMS
 N+WWuxzSwW1ocl44PUfAIThIG5C2s+B6QROjs5AVB4IFjseIzrYH7J8kujBmROoPh6Tb
 026IYzdwNIzjbU6wtz51vS3z3xCT/L+kh1P1JHz8PgeaCprw+YraEMqbzdxOFxNjOJs+
 3p8eI6L74xPNsbCIazxT8B0gYuDlRz8xagNJCUWdoLR559UQmW22pgPxYWD4D66FTukB
 hlCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796024697; x=1796629497;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=vTUB8bB4bj5dHyt36o0lVgT4iLV5VcVtfMg5bllJFcs=;
 b=dTCkyl81A4IMdZVjtj+qx7ZvEBmuIEWR0haGP6Yk45Dkugskb5ZHb7W3vKOyYFkI10
 JTIqXVlT47JzYaLhrpflh8wdzXc2ejSxr8YyqL/kOZu8c5WtQxnBs+hjUa3PNsvr1zOy
 XFYJwygEtlSPHTVaJsog/4NrYtWJwsIHrXTaaCm/YmicF+Z8F92W5o8BOAtj3VlSLh2R
 yVRYvgt91AIu6l2vE8Hzl91wdoZWF3Hz1vltBcW4COyen9VUc+v8jswjDgxZU/RoPW8q
 ZRhkH0++o+OHjfvB0wHlkoowNZ5+9BRfbeGx8pTGC3uq0NpIAjmbGa7jBOXGMcGtK6L3
 6TMQ==
X-Gm-Message-State: APuU4Z+uqgIdUPOLPu7N+isGZbEiSOtXpB04eCqvF1IY4OMTkMFl1q9R
 gM1V8LS+2VaHF7XegLQr/auelC+Xoh4mQjG6lFa0DvunxfGpeNJhnZ87QfhRhA==
X-Gm-Gg: AZFdTZeAYDBWmP7aKMxJWRPuLdXtxgB/zAivO7CoS8iHFckRK2akxp2wDGSgL/d4FqX
 5fGhGl9RvaGeO3m8ArdV8n7rsg8tU04RpKitoFTO42/FeFk61M4bbHMklfwfFW4uHRaJnzFMLxI
 VW7DKJ9aptRsbkGULBqoLZsYz1s9AuQu2Gp0WKpX9xR28wBPlk+iGw7bN5DSHvnoBcjGIhfcwUs
 9W14dyvV3Qw8WKTIRtaiRCctNh3Od5YIWRPMMN+RgejWyrxEpvvy+iJ9L6y5tDBIK71ARMT9QNG
 UoARgufwyrg6zRpHX+C6ohJ8W3En0RazdpOLjH0MXbP0KaEGFy5RGY8f60W0d+esoRqpBGtycrC
 3TY6pyD++bataDDrIjG9B2XBEqqUofO1abPjUK/1PIqJUWbVa9SRWVr07o095i3TL5tF32N2EFP
 Kq6ozFCw/gvP/Oq2wcYdPKSiLLyVDnN+colSX9mTojyrrHpt/h8hmptpxuaw/+pZwqznVQvQEQD
 xyUfQ9pOriTrlPGLW4J6PSjhX5GDhvHNheQT+djV93uvLfbpmnATKBi1PbfScaPoeRQcUNenSap
 HWMTkvg1n4y3YZYJl9fVArPeNEXYFkqWB2DsxAK4+nZ7K91OjqTT6iZHp+n1sMuBtHp431dK3ix
 p/C8=
X-Received: by 2002:a05:6a00:244d:b0:8b7:a925:6f with SMTP id
 d2e1a72fcca58-8c7dd30729amr23127631b3a.15.1796024697243; 
 Sun, 29 Nov 2026 23:44:57 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad0:1caa::2db:4c])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c87343f83dsm17267692b3a.39.2026.11.29.23.44.53
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Sun, 29 Nov 2026 23:44:56 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: dri-devel@lists.freedesktop.org
Cc: Jagan Teki <jagan@amarulasolutions.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Zhiqi Zhang <zhiqizhangg@gmail.com>
Subject: [PATCH 4/4] drm/bridge: chipone: manage I2C DSI device lifetime
Date: Mon, 30 Nov 2026 15:44:32 +0800
Message-ID: <20261130074432.98185-5-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261130074432.98185-1-zhiqizhangg@gmail.com>
References: <20261130074432.98185-1-zhiqizhangg@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 30 Nov 2026 15:13:06 +0000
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The I2C probe path creates a synthetic MIPI DSI device so the bridge can
attach to the upstream DSI host. That device is registered with
mipi_dsi_device_register_full(), but after a successful attach the I2C
driver has no remove callback or devres action that unregisters it.
devm_mipi_dsi_attach() only detaches the device; it does not unregister
the child device that was created by the driver.

Use devm_mipi_dsi_device_register_full() so the DSI device is
unregistered when the I2C device is unwound. The managed DSI attach is
registered after the managed DSI device, so devres releases them in the
right order: detach first, then unregister.

Fixes: 8dde6f7452a1 ("drm: bridge: icn6211: Add I2C configuration support")
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
---
AI assistance disclosure: I found the bug. Codex modified the code.
I reviewed the change.

Build-tested with ARCH=arm64 allmodconfig object builds.
I did not test on hardware.

 drivers/gpu/drm/bridge/chipone-icn6211.c | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/bridge/chipone-icn6211.c b/drivers/gpu/drm/bridge/chipone-icn6211.c
index 14eaae0745..0b3fa2c370 100644
--- a/drivers/gpu/drm/bridge/chipone-icn6211.c
+++ b/drivers/gpu/drm/bridge/chipone-icn6211.c
@@ -545,7 +545,6 @@ static int chipone_dsi_host_attach(struct chipone *icn)
 	struct device_node *endpoint;
 	struct mipi_dsi_device *dsi;
 	struct mipi_dsi_host *host;
-	int ret = 0;
 
 	const struct mipi_dsi_device_info info = {
 		.type = "chipone",
@@ -565,7 +564,7 @@ static int chipone_dsi_host_attach(struct chipone *icn)
 	if (!host)
 		return dev_err_probe(dev, -EPROBE_DEFER, "failed to find dsi host\n");
 
-	dsi = mipi_dsi_device_register_full(host, &info);
+	dsi = devm_mipi_dsi_device_register_full(dev, host, &info);
 	if (IS_ERR(dsi)) {
 		return dev_err_probe(dev, PTR_ERR(dsi),
 				     "failed to create dsi device\n");
@@ -573,11 +572,7 @@ static int chipone_dsi_host_attach(struct chipone *icn)
 
 	icn->dsi = dsi;
 
-	ret = chipone_dsi_attach(icn);
-	if (ret < 0)
-		mipi_dsi_device_unregister(dsi);
-
-	return ret;
+	return chipone_dsi_attach(icn);
 }
 
 static int chipone_attach(struct drm_bridge *bridge,
-- 
2.54.0 (Apple Git-157)

