Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F712606A339
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:39:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=KUQTzphL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 257C11120B6;
	Wed,  2 Dec 2026 10:39:15 +0000 (UTC)
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com
 [209.85.221.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 17D911120A4
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 10:39:09 +0000 (UTC)
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-48e20ed3b9dso11486457f8f.2
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 02:39:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796207947; x=1796812747;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KU1cVYvoaOGt6VhUkPi6/KpwdZTFU3XxaMOn6sHho1A=;
 b=KUQTzphLTRlp28/MO6PtFVm2O/tQXAatUvBzhWyPklT3iIgDbTvn3PbbWfGzT0BWNt
 22W2gxysHhhGkyoxWj4YxUC2D7PCJ7W7dKQOLYJMrNtnB7kF3ZmPdlSEzGiwyrQ9tRTN
 Hfb8W14EXpS6nzbajktPkk7ANO//cYtxC76lk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796207947; x=1796812747;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=KU1cVYvoaOGt6VhUkPi6/KpwdZTFU3XxaMOn6sHho1A=;
 b=E5wm+5cre6ua50EOgR40rj/7BTDeSuEY/0poTg1whdIY3A8bQgE54KA5up3qr8mZET
 +SJtIDELe4cdfMqv+L7nJQtReJBdlN/rd85JnkOeX2gaki0rhQvgzZChyj75GR/x3uFX
 OXrgTA7QTaU/V79Wmfhh05eV180EGC3tJJVZ4i2kIzb1QiaamtfyA10F7NwUnRbTUMd4
 ZaCX2yliPf54JNDEMhokm4YMNG322V0ZnFLnp3vjuoMSOemDnpMd+DojVei/hi4yfNky
 NeByPaa8z5uWaXWkrcliAbEwZqPYzJA2NBsAXNuUFtguSW6B9LukX+h8U1xSnmsBCePl
 SMHw==
X-Forwarded-Encrypted: i=1;
 AL+hErFFOB5jHbTii1vB7j1fo5caHcn3QxTkWV9LT5smqPr6UzKbaNyJS718O7epdG9n8u2TIbEYo2Lyfvc=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/c8tK+Ov4n7vsnQ/5bYipyV5qL38dC5P+jD/biUnw7qXlDKb6/
 VxyjP5oe3XA6PyP45UVV6sMhAKI/FtxLnDRZH+ozGUmsapMUlVZhUr8o2RpsZaoredQ=
X-Gm-Gg: AZFdTZcgB2DTGGXZEwnnQnGdKTlt62u6Od1OSCFkQ3oZ6YmIb+zn+rQqsj9mtdNxlwl
 jGaDiYlWYM+VbovuGAO+44Ag9iZIFTSgxGgafNV27WV4SUON8+GJYnxlqrCrwddiuKRAZ0EqZEJ
 hgWaiVJd0RZAQmWrLGFzzFv3c+3ErcdaaNCV2Idk9uBgLMa24mFIdzbR3nmSzjPixNbobdA6bku
 frsoT7OUz7N5MuqVn837o3ua7y68YZOShS4PBaoi7qj3l2/+OHJARWrqF0AwQl5PKQvVTw2toVH
 SQz81sD64Y/KxQqODW2jczq3hQLXBnxg1ZLwJVeQNVoVo43VH7UvoGTyKU6ti3cve3Vg7ugsJf7
 xwutg0bDukm+Lyf5ZjQ898A1fFtWONgtK/a3oQl7/XPBaQyRHlztsn9ONgpDB04xQ2F/N4Xqu4n
 pe8Xepu+oJCpuqkHq2yU3egtqrQ80FIdXtWKddr1/cP9S5XiMUQOBZ+WwQYBQETFBxkk6JHUEV5
 esh1aKman0OyLqyY5BlYB+sb30HVrHaox0/tzGCFjjzn2MCZWoiAXwXSTVwSXkdJ6zcFAeEYS0d
 7Bj6eH6rd4dYNMvOX7WlcgVnuwNGPcz5LXQTYr/VINqcERkGUJc+G8j5uv5ASP3UEYUz5DvPpHj
 w1fuf9DTUEMTUefWYp5eX
X-Received: by 2002:a05:6000:178f:b0:4bb:c85e:d565 with SMTP id
 ffacd0b85a97d-4bbc86e17b5mr40887097f8f.55.1796207947514; 
 Wed, 02 Dec 2026 02:39:07 -0800 (PST)
Received: from localhost.localdomain ([2001:b07:6474:ebbf:6962:3ebc:7df:e6bf])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf61e8sm79130701f8f.11.2026.12.02.02.39.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 02:39:07 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: Valeriy.Yatsenko@bshg.com, simon.holesch@bshg.com,
 michael@amarulasolutions.com, linux-amarula@amarulasolutions.com,
 Leonhard Hesse <leonhard.hesse@bshg.com>,
 =?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 David Airlie <airlied@gmail.com>, Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Simona Vetter <simona@ffwll.ch>, Thomas Zimmermann <tzimmermann@suse.de>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [RFC PATCH v2 1/6] drm/panel: Add sro_enable_resources hook
Date: Wed,  2 Dec 2026 11:38:49 +0100
Message-ID: <20261202103901.577431-2-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202103901.577431-1-dario.binacchi@amarulasolutions.com>
References: <20261202103901.577431-1-dario.binacchi@amarulasolutions.com>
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a panel is read out as active, the panel bridge prepares and
enables it, so that its driver holds the resources it releases when
the panel is unprepared. Doing so also resets and initializes a panel
that is already displaying an image.

Add the sro_enable_resources hook, for a panel driver to acquire its
resources without touching the hardware. On success the panel is
marked as prepared and enabled.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

---

Changes in v2:
- Rename the hook to sro_enable_resources
- Call the hook from the panel bridge install state added by the
  state readout series

 drivers/gpu/drm/drm_panel.c |  8 ++++++++
 include/drm/drm_panel.h     | 10 ++++++++++
 2 files changed, 18 insertions(+)

diff --git a/drivers/gpu/drm/drm_panel.c b/drivers/gpu/drm/drm_panel.c
index ad521b6894ca..0286934de676 100644
--- a/drivers/gpu/drm/drm_panel.c
+++ b/drivers/gpu/drm/drm_panel.c
@@ -360,6 +360,14 @@ panel_bridge_install_state(struct drm_bridge *bridge,
 {
 	struct drm_panel *panel = drm_bridge_to_panel(bridge);
 
+	/* Take over the running panel without reprogramming it */
+	if (panel->funcs && panel->funcs->sro_enable_resources &&
+	    !panel->funcs->sro_enable_resources(panel)) {
+		panel->prepared = true;
+		panel->enabled = true;
+		return;
+	}
+
 	if (!panel->prepared)
 		drm_panel_prepare(panel);
 
diff --git a/include/drm/drm_panel.h b/include/drm/drm_panel.h
index d9059a9606fc..f64b4771a54a 100644
--- a/include/drm/drm_panel.h
+++ b/include/drm/drm_panel.h
@@ -136,6 +136,16 @@ struct drm_panel_funcs {
 	 * Allows panels to create panels-specific debugfs files.
 	 */
 	void (*debugfs_init)(struct drm_panel *panel, struct dentry *root);
+
+	/**
+	 * @sro_enable_resources:
+	 *
+	 * Acquire the resources of a panel found enabled when the hardware
+	 * state was read out, without touching the hardware.
+	 *
+	 * This function is optional.
+	 */
+	int (*sro_enable_resources)(struct drm_panel *panel);
 };
 
 struct drm_panel_follower_funcs {
-- 
2.43.0

