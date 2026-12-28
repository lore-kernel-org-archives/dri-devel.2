Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67B86606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 06:49:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LtXSR+xN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B154D10ED14;
	Mon, 28 Dec 2026 06:49:10 +0000 (UTC)
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com
 [209.85.216.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CFF9810E6C6
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 06:48:48 +0000 (UTC)
Received: by mail-pj1-f53.google.com with SMTP id
 98e67ed59e1d1-3bbd5501dd9so1945444a91.0
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 22:48:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798440528; x=1799045328; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NmrKMvIPmrxAEcDW7aMqnsZNVjN+NzNeoOKBAIUONf0=;
 b=LtXSR+xN+AuIWWv1Ltpf/qN4vg0BF3YQXCN2aQGR0WMwdoGbiQbsVf2m+t0LV6pp6k
 PP/Q3UQyb0Z4cIMWBqwQowOQWqPHW3WQV42hoCj665AakoEzXGPNlZ/XPvfDg8eMgyJM
 XHNMWiW8uOsHlx7ahr/auE1JGIL5O4T4JaGXI6xcpBC5CpUq4irKUM/S2n6QZxeqGFDn
 3yicRST7qPXtErELSIw0rQzomN4wYnYaYfBG26tpXYXtuX20qtCgBmg4571vjf0gAM3K
 ES9gnyqpa3LsfH3FIxGGjTF1Oq4KZ9pwxNyawRoM78AwTyjLtwTA7SF4Vlcqor3rCgRS
 mMTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798440528; x=1799045328;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=NmrKMvIPmrxAEcDW7aMqnsZNVjN+NzNeoOKBAIUONf0=;
 b=fW54+ODbDMKu0t79q8WWJVqkaHmUY8BwjuRbdB2gJUUDPdYrSb4ENv/A8Zh3yFF8UP
 kAEzMqvEvMzjGJZAR312A54rlu2PF2zcos6o04HN/IJMWoWmZz8IRowQQrQPfDHyuV/E
 U9pvt7AgnAFq+YXhIkR78OMKfBX0n8EeadrStp1klb2Wp4ctRqF8Wr+GyG0fzkULILtq
 qIodEOFMOZ5eWcPtx0YrrZCWWI1WnegrH+u28AZ4XPYJrgP00RgxuvYb4/udbGRfiBPV
 sibnCXg81LK/KlXFVlcCzi+Ntr2Gjs/a1ODdznNfCtjnPfezKIOqiwjL7PnFCpLs+3qz
 QNPA==
X-Forwarded-Encrypted: i=1;
 AL+hErFWlQsOIgF+Wi2KSqzbxp5722k5MD6zYsqayO1mxC/2G+K11QXbHgqudLqTR/CbAVlAnnk2HMl2nho=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFplTmLB/ltNwxf0/viTA+aJv0zP4rVjlsm76mQNpN8Ib+SHsIC
 QlmhKf89DeRmTJk7BdK5MdTu6IQcA+Fxr2Hzkun0a35cEXHh2KGzvVvY3EDU2zEg
X-Gm-Gg: AZFdTZdjVO2Wra2Ym3fqtDUGhG0l09iQeJnbuSrKqVG4GWhXGdZdhUHnDjB5Izx81G3
 M72YO8sRcna8q1rIWvSdQ3GydDEqAzU7IRHtGcOvyEy5J1GH9UwZixZcOPrQhir9iArJDFe7pZW
 y1MGnUetPVLOhZxuF0WpEx0dQ4e7p+2zAX1Td5Q1+Ti/nwO1Zyg6a4iWWy1EN1RosIq9qDd2hH+
 iYcxVQAfwFedSp3RJzXfnJwk5q6C53KGq18xuwIgoNGcjpVufKBlu6MqgMVKe9WdngMPIvQCv8c
 8mnxawHBdfDqB35bV6xQlaqNsJaI6wUeuRal0k1ZwXaW8BENyCyTdUNh6JIbJN87P1g3AkWp3Ao
 bIOLYnt1oltBEjjf606cLsBl2xe/9dgWjpWcWmoOVotxi6ZWY//dTMw5X9w7lNrzmtbLLE13f7d
 PxWj1dAfNWrnP/tQWkqMbJMoiJGWmMnI6HFlCWYOzlrO2QN2RVgqKxg30drrmH+NdpLh7Q8ag+d
 D31+jjVn0FWtHOxAb+9ti3DIXea+bYe7FbwX45LI9e5d7JT+z2brB3dfShG/X95UrqCYOj4Lq5O
 9hIvyytIxXMWogCxJ7jtlagXoirwPl/Ha/tveVe1CuNCECuarA4CMdr4U81MGqjsoi9E8GzxbtP
 b8ZZ8jRaUl8+sNGLmw25vUeAp/JybOe9tllSilA==
X-Received: by 2002:a17:90b:17c9:b0:3bb:a7c0:662 with SMTP id
 98e67ed59e1d1-3bbbb7d387fmr14255194a91.38.1798440528295; 
 Sun, 27 Dec 2026 22:48:48 -0800 (PST)
Received: from anarsoul-xps15.lan (d75-157-219-253.bchsia.telus.net.
 [75.157.219.253]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3ba0f1dd4a6sm45001896a91.10.2026.12.27.22.48.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 22:48:47 -0800 (PST)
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
Subject: [PATCH 5/5] drm/bridge: analogix-anx6345: reject AUX transfers if
 bridge is off
Date: Sun, 27 Dec 2026 23:45:58 -0700
Message-ID: <20261228064814.2216800-6-anarsoul@gmail.com>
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

Userspace can access AUX channel through /dev/drm_dp_auxN or its I2C
adapter at any time, but the driver doesn't check whether the bridge is
powered. On Pinebook I2C bus pull-ups are powered from the same supply as
the bridge, so when the bridge is off every I2C transfer times out with

  i2c i2c-0: mv64xxx: I2C bus locked, block: 1, time_left: 0

It takes 2 seconds, and since DPCD accesses are retried 32 times, a single
read from /dev/drm_dp_aux0 blocks for more than a minute.

Use drm_dp_dpcd_set_powered() to reject AUX transfers while the bridge is
powered off. It takes a mutex that is initialized by drm_dp_aux_init(), so
call it from probe, before the bridge is powered on for the first time.

Fixes: 6aa192698089 ("drm/bridge: Add Analogix anx6345 support")
Signed-off-by: Vasily Khoruzhick <anarsoul@gmail.com>
---
 drivers/gpu/drm/bridge/analogix/analogix-anx6345.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/bridge/analogix/analogix-anx6345.c b/drivers/gpu/drm/bridge/analogix/analogix-anx6345.c
index 4483e2da01c3..ea8088ae0088 100644
--- a/drivers/gpu/drm/bridge/analogix/analogix-anx6345.c
+++ b/drivers/gpu/drm/bridge/analogix/analogix-anx6345.c
@@ -405,6 +405,7 @@ static void anx6345_poweron(struct anx6345 *anx6345)
 	if (anx6345->panel)
 		drm_panel_prepare(anx6345->panel);
 
+	drm_dp_dpcd_set_powered(&anx6345->aux, true);
 	anx6345->powered = true;
 }
 
@@ -412,6 +413,9 @@ static void anx6345_poweroff(struct anx6345 *anx6345)
 {
 	int err;
 
+	/* Wait for the ongoing AUX transfer and reject the new ones */
+	drm_dp_dpcd_set_powered(&anx6345->aux, false);
+
 	gpiod_set_value_cansleep(anx6345->gpiod_reset, 1);
 	usleep_range(1000, 2000);
 
@@ -616,10 +620,7 @@ static int anx6345_bridge_attach(struct drm_bridge *bridge,
 	}
 
 	/* Register aux channel */
-	anx6345->aux.name = "DP-AUX";
-	anx6345->aux.dev = &anx6345->client->dev;
 	anx6345->aux.drm_dev = bridge->dev;
-	anx6345->aux.transfer = anx6345_aux_transfer;
 
 	err = drm_dp_aux_register(&anx6345->aux);
 	if (err < 0) {
@@ -873,6 +874,11 @@ static int anx6345_i2c_probe(struct i2c_client *client)
 		}
 	}
 
+	anx6345->aux.name = "DP-AUX";
+	anx6345->aux.dev = dev;
+	anx6345->aux.transfer = anx6345_aux_transfer;
+	drm_dp_aux_init(&anx6345->aux);
+
 	/* Look for supported chip ID */
 	anx6345_poweron(anx6345);
 	if (anx6345_get_chip_id(anx6345)) {
-- 
2.56.1

