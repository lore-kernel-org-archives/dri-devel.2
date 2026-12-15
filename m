Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FF53606A321
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:35:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OD+L+u7R
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6CE3C112560;
	Wed, 16 Dec 2026 08:34:44 +0000 (UTC)
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com
 [209.85.214.178])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B1B5E10FE34
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 12:19:39 +0000 (UTC)
Received: by mail-pl1-f178.google.com with SMTP id
 d9443c01a7336-2f0621eec70so6383275ad.2
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 04:19:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797337179; x=1797941979; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=vicLN13Nshut711JWaBppdcZ5oR8VGYRNuBpGhUU+5w=;
 b=OD+L+u7RSjQoNjdVc2zJ2q546dMiidAoDJRRK3CqAOFxb3oWqWqqRsDwGYGH8Alfdk
 5pinsqaJRiRf6g7KE75dSTr2SUWP4wBMh7i/nFwqq1uZTtVwzreXVX+bhJ1yNEENFUNO
 ZH9bVG3ei0NWoXG3LfvhhJYdXKumakN3+Yj/KUud+hWJRffRkZzJfA/l0ik5U6x5vQAh
 GJOMJMmOlNMJhIungYhezrmXRtMwtJ5+9dHlch/vEj9FE1CtzoKnSUqxi1u/NAo5QKWF
 h4cQkXZb1wEwO1B+ENrMhXuT6C0AAjGmRHFtRsPuLBAEoiaI7B8kYqB5LgM8lY2B3eB6
 FOKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797337179; x=1797941979;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vicLN13Nshut711JWaBppdcZ5oR8VGYRNuBpGhUU+5w=;
 b=LdoyUhE74fDT/qgzWbLTUKKuOU/YB7NjW11VxV82PkX+2znWaObeSFgwKl3ofBf96u
 QpKpzZRNTkg0q7pEQOuBgGYS/p+MOZucvKeMdbE1XjNp36IJyHcE+08LeGOv+VI+wmsg
 NT3ZbDxBoG6FJfvCsGbde4gJF4yfY7pehkb7ML4G8SfRmuYLHTpqwR7F80LosirvPgCb
 ZAlADbb95GXAdSleXNO/+XZIdbKVbn7PP8yEsSG0YtIxLAtY/Rv3x2QkoqUT3PuOU1K/
 25L4TWcP07LJkEdm2FawgIpXhrWyzv38yYPDbyZqsjEWjbFdsMGf/ZiD/ZkkSnPF0pGr
 +TrA==
X-Forwarded-Encrypted: i=1;
 AL+hErFzjE8UmcdozA2LIfPj3k7oQ5DSUIU9UhY+Z/oDz/ZMTzAg5Jrg7ppeM79KqcxLhsEgPHTvBhkxpr8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGgfG0RITL13KG47uB3wQS0IVv5+NjcQKurO0Wtqr84JweeHAig
 SnU0UlSaX4IT+LhIKbSolR9ABRrZAgkIzK8VBcXX2SPivJ7xWDEvZfYY
X-Gm-Gg: AZFdTZewPCpnODjK7Zi5+bU5hpjyHSKefWbj4IxkseX5e9bUEie8BUOiGn2Fu1EsAp8
 pUb2XbMXUJoazaYDv0ZfKXw/qtZgHtF3PeoRcOk+KT7LDetALd5NiYUBhuWYHT1qYcRl8AeLsY7
 d201G7fiXIfzA/j821/r08hqh8EwB0MmoXCDmXEoLgDmUPTDU96tkhYYym8mVCFXXo4h3mUdC7F
 DZd3Q+fXYrbk8pU9XJX3Eo8PIW7f2KbzQ9Helth5aDzCHXsEVJfSl9sAxN8KNWZ66E/OiqCEFtb
 YdXtf/51dPkaHN2FfxGwo8o2WMQn98/jRLn3XQT9nPx6na3eCMmRNmo3lMPtgVyrV6N4zGAn92U
 UfbTtib4SKVB1mvfoeb3IY6aSf+ryfvFVq8S08mnlJwbg1VsJxL3RSn9I6WzacporDrhZwWkHKF
 Dq00WOp1mNXcJTde0+bGP4/mh3CNjJU1uGIErBhWG0QgjecIUGBFVANdGtm+lyVqW2NblId39M7
 VTO+quqUZorbzvL0kNuE1/UzcinYSxMQuCCs1VNlsedDFLpz/w0HdP3BSHIxlVcZl8uFPd2HBxh
 9+DQc7+vB0hpoVD50FlNGVam4FQqCKUVoD3gkPGIxbFNCA==
X-Received: by 2002:a17:902:cf09:b0:2ef:e13d:8f33 with SMTP id
 d9443c01a7336-2f504802e2cmr18746245ad.30.1797337179119; 
 Tue, 15 Dec 2026 04:19:39 -0800 (PST)
Received: from nixos ([103.176.18.218]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509a66903sm17884935ad.39.2026.12.15.04.19.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 04:19:38 -0800 (PST)
From: Samir Alam <imlunex2011@gmail.com>
To: hjc@rock-chips.com, heiko@sntech.de, andyshrk@163.com,
 dri-devel@lists.freedesktop.org
Cc: chaoyi.chen@rock-chips.com, damon.ding@rock-chips.com,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 luca.ceresoli@bootlin.com, mripard@kernel.org,
 Samir Alam <imlunex2011@gmail.com>
Subject: [PATCH] drm/rockchip: rgb: switch to devm_drm_panel_bridge_add_typed()
Date: Tue, 15 Dec 2026 18:19:17 +0600
Message-ID: <20261215121917.1097704-1-imlunex2011@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 16 Dec 2026 08:34:36 +0000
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

drm_panel_bridge_add_typed() and drm_panel_bridge_remove() are
being phased out in favor of the bridge embedded in drm_panel
(according to Documentation/gpu/todo.rst). Use the devm-managed variant,
which also lets us drop the manual removal in
rockchip_rgb_fini().

Compile-tested only.

Signed-off-by: Samir Alam <imlunex2011@gmail.com>
---
 drivers/gpu/drm/rockchip/rockchip_rgb.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/rockchip/rockchip_rgb.c b/drivers/gpu/drm/rockchip/rockchip_rgb.c
index 319a24f46a..2c6ae70253 100644
--- a/drivers/gpu/drm/rockchip/rockchip_rgb.c
+++ b/drivers/gpu/drm/rockchip/rockchip_rgb.c
@@ -143,8 +143,8 @@ struct rockchip_rgb *rockchip_rgb_init(struct device *dev,
 	drm_encoder_helper_add(encoder, &rockchip_rgb_encoder_helper_funcs);
 
 	if (panel) {
-		bridge = drm_panel_bridge_add_typed(panel,
-						    DRM_MODE_CONNECTOR_LVDS);
+		bridge = devm_drm_panel_bridge_add_typed(dev, panel,
+							 DRM_MODE_CONNECTOR_LVDS);
 		drm_panel_put(panel);
 		if (IS_ERR(bridge))
 			return ERR_CAST(bridge);
@@ -179,7 +179,6 @@ EXPORT_SYMBOL_GPL(rockchip_rgb_init);
 
 void rockchip_rgb_fini(struct rockchip_rgb *rgb)
 {
-	drm_panel_bridge_remove(rgb->bridge);
 	drm_connector_cleanup(&rgb->connector);
 	drm_encoder_cleanup(&rgb->encoder.encoder);
 }
-- 
2.54.0

