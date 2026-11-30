Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A97CA606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:18:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YBPFjcmY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 27D9F10F1C7;
	Mon, 30 Nov 2026 15:18:42 +0000 (UTC)
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com
 [209.85.210.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 366B910E0E6
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 07:44:53 +0000 (UTC)
Received: by mail-pf1-f174.google.com with SMTP id
 d2e1a72fcca58-8b6b22be970so3737666b3a.1
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 23:44:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796024693; x=1796629493; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=L91XtSwpZbwgGJWP6emt7kn6wrbCPKIc0ldovNlM/1w=;
 b=YBPFjcmYa/QQnTrUH/umszrWPgT1YQW0FOU7VELOP59NG5WQxS5f8RP2j5jFNVQLBt
 xG/BvgIGRRgehurswC7ylzHAwlXN23YXLoSGlVAcdKwB27cFs6S3LjL4wzMvqEwNWiHS
 E0hmN2qPjQLrfH5UKQSMvJ5B7ao2DC/QuUIwcK/uTgAuui2IT1ne/Qo0exKDRj/sh3/4
 40N53FDTWGEk9o9VrgIEjMOE359CZzrg1ds2hXuJNBHmdwe8zgKs40ehhUNptXYLfvrv
 wrCnZWUB1/s1gaf452wqclMGM06mtBlcttCd4CWQ61/5OxlThWW6YdS/nT5dpGhM95TV
 aP4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796024693; x=1796629493;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=L91XtSwpZbwgGJWP6emt7kn6wrbCPKIc0ldovNlM/1w=;
 b=bzSiza0D6WLQA93F5w+HaICaiGDhLEgyXKMEjWaBWHjWf7y4dHPhE1NI5FlxcA3HVY
 5cLkBWJ1LbadXwrziv486ycsR8+a1KExlAt6uNKfzRKFa/Wpw9Sjm7megAkC5Rj+Dr+y
 xeBTdPAn2XuNM2HsTpBrLTwFUzUx1/VydPJd2W9vgSr6xF1Q05m1BUPq0kIol6uLK5P1
 Q/wehLnEzH6/qrpN+/BrXXKnIvsrk8FUChRRctKTrbpzobrmA33eJu0VKlLefjrmvHAZ
 uEEA+jnd6N2iY+ZRFcySrAIUHWjLkTtUZjg28ue0m4TVPbSO0v1W1HlqiW0OgQjuHkn/
 1KuQ==
X-Gm-Message-State: APuU4Z9/ZYOhFubvTHjNJ8NlovIyGznDoYxAJ3HV15HfIPwUe2LVZgwI
 fBll/sWNihAtsVHPI5vATo+q9318qeweHg0O09TvK8Btuu7YIq9H4jV0Xbyfag==
X-Gm-Gg: AZFdTZdhzdxmYzaF4fdUp9mcXzuOdW6TOw836I/dC+0kqsWOT1MsZPVA2hJXScEukJp
 wX63qA9EFMuNksD1Wiwn/ZoDhJNZSGRWsp2K/cKgAJqA3hqz8islgJc7XgAWGwhiWQVJM4ygxGj
 FwlFgyZkrHo6RQA3m8RzS6mX9S62tsyyvsxl2zFL8uW2QYKI5YkViIycpWs0aD/pV+3/8jKs9jE
 ADf2SpXd53DxPhmn49gmjv62ohpEv9MQUo8JY18QBRwKV2scD9MCbD6f8ZL9YeLnJFAdfOaB7aZ
 W+gWkXEtvpunq6RfpIl4LBsWnJAleK0LYvMd+xTVQTkaX14+1xbGB1qa5UVQEr//CpcuixhhOjM
 34K5pncx0tgo0PlCy3pvCy2dxnSIuBTB5aZEVb7Vb/DmSHhFDoK7fxcBx5Iz6NcF03+YSO+dnOt
 r2eQCTlU5pIWKjllNQm7Mh5R3x/XvGMe4DMCzqpzOFtXPTstGMpWRci8setBykHZ0bc3IhfhRTK
 4CoJxQveU4JCnk9i35tVGzo5txQRQ7J5wpBUZR+fpH44mx5sb3yaqrMBrw25eMF743BnhI1yA4/
 8kTJD5vWZCXBAeDMv86Cxe26PnvgZkPhIfwXkfcJRZwVAkFDP7s+LjTU7zcw6rHOYOr1Ka+YAtU
 mWWA=
X-Received: by 2002:a05:6a20:e347:b0:3fa:a265:c983 with SMTP id
 adf61e73a8af0-4014da5c23bmr36053966637.41.1796024692667; 
 Sun, 29 Nov 2026 23:44:52 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad0:1caa::2db:4c])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c87343f83dsm17267692b3a.39.2026.11.29.23.44.48
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Sun, 29 Nov 2026 23:44:52 -0800 (PST)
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
Subject: [PATCH 3/4] drm/bridge: tc358775: keep DSI host node until detach
Date: Mon, 30 Nov 2026 15:44:31 +0800
Message-ID: <20261130074432.98185-4-zhiqizhangg@gmail.com>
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

tc358775_parse_dt() stores the remote DSI host node in tc->host_node,
and tc_attach_host() later passes that pointer to
of_find_mipi_dsi_host_by_node().

The parser currently drops the OF node reference immediately after
storing the pointer, leaving the later host lookup to use a node without
an owned reference. Keep the reference for the lifetime of the probed
bridge instead, and put it on probe failures after parse_dt() as well as
on remove.

Fixes: b26975593b17 ("display/drm/bridge: TC358775 DSI/LVDS driver")
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
---
AI assistance disclosure: I found the bug. Codex modified the code.
I reviewed the change.

Build-tested with ARCH=arm64 allmodconfig object builds.
I did not test on hardware.

 drivers/gpu/drm/bridge/tc358775.c | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/bridge/tc358775.c b/drivers/gpu/drm/bridge/tc358775.c
index 203dc738ec..b2fefc1995 100644
--- a/drivers/gpu/drm/bridge/tc358775.c
+++ b/drivers/gpu/drm/bridge/tc358775.c
@@ -559,8 +559,6 @@ static int tc358775_parse_dt(struct device_node *np, struct tc_data *tc)
 	if (!tc->host_node)
 		return -ENODEV;
 
-	of_node_put(tc->host_node);
-
 	tc->lvds_link = SINGLE_LINK;
 	endpoint = of_graph_get_endpoint_by_regs(tc->dev->of_node,
 						 TC358775_LVDS_OUT1, -1);
@@ -681,25 +679,27 @@ static int tc_probe(struct i2c_client *client)
 	if (IS_ERR(tc->vddio)) {
 		ret = PTR_ERR(tc->vddio);
 		dev_err(dev, "vddio-supply not found\n");
-		return ret;
+		goto err_put_node;
 	}
 
 	tc->vdd = devm_regulator_get(dev, "vdd-supply");
 	if (IS_ERR(tc->vdd)) {
 		ret = PTR_ERR(tc->vdd);
 		dev_err(dev, "vdd-supply not found\n");
-		return ret;
+		goto err_put_node;
 	}
 
 	tc->stby_gpio = devm_gpiod_get_optional(dev, "stby", GPIOD_OUT_HIGH);
-	if (IS_ERR(tc->stby_gpio))
-		return PTR_ERR(tc->stby_gpio);
+	if (IS_ERR(tc->stby_gpio)) {
+		ret = PTR_ERR(tc->stby_gpio);
+		goto err_put_node;
+	}
 
 	tc->reset_gpio = devm_gpiod_get(dev, "reset", GPIOD_OUT_HIGH);
 	if (IS_ERR(tc->reset_gpio)) {
 		ret = PTR_ERR(tc->reset_gpio);
 		dev_err(dev, "cannot get reset-gpios %d\n", ret);
-		return ret;
+		goto err_put_node;
 	}
 
 	tc->bridge.of_node = dev->of_node;
@@ -716,6 +716,8 @@ static int tc_probe(struct i2c_client *client)
 
 err_bridge_remove:
 	drm_bridge_remove(&tc->bridge);
+err_put_node:
+	of_node_put(tc->host_node);
 	return ret;
 }
 
@@ -724,6 +726,7 @@ static void tc_remove(struct i2c_client *client)
 	struct tc_data *tc = i2c_get_clientdata(client);
 
 	drm_bridge_remove(&tc->bridge);
+	of_node_put(tc->host_node);
 }
 
 static const struct i2c_device_id tc358775_i2c_ids[] = {
-- 
2.54.0 (Apple Git-157)

