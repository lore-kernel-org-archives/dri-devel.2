Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 985AC606A332
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 23:45:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M0Fi9dpG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F027910E419;
	Sat,  5 Dec 2026 23:44:58 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 13EA110E3F7
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 23:44:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CA00645303;
 Sat,  5 Dec 2026 23:44:48 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796514288;
 b=L0UvmydSiGHUbGb8yKQIdvxvrW9EhcIreToXUtHwRZ7KnfRmBXI9S0VpZMSfF1XpM8GA
 k2upj/rMq4+7gQEUPyqLA7WTknNQtGgJfZL4HQCQzWa2FhJNc4H0PSR8RAw4W59TB95N3
 Z+3XG9UxzGcGSwz3GYNgqoi+AVcbTG0sMU5cD6Nn/Dw+wmP/jgZFeizY9l8GZUV/4yN7+
 XRrsM18WbbTWGINHqurXrk7pereJcX+4/5ILIPvZ1sH4U4agS6N/nV63zgTk1Ku0QkUvF
 VN0BVXgrMQozN3ROzLYZnpOKSf04NayiXOV8HzK6fjoZEOf/7qdxpLn7O/XeJA83TrQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796514288;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=LR9Xq6AFoBiTwHtDYFszqH6mqZiUImZh4c5XrmpS2yo=;
 b=1tI2Gi32xnmU3KxJI5zfrG6DVIQDrITtFWovPPqaRsSHKXDmOMvkIQvuPeul1Gq49e09
 r4rbWmm2HJ6MKXhfJf1vxiDdGzgsrfx4IUIQJl5rXqM9EmJEj4FWreaLjtI5AUlqrB26F
 hXUl77YD1pcM6yPgoV5hb/888OQGtkca5i5sgUzejR4nCzlLjt/kJVqMCoIzzXOHZWSP0
 LPpxrhjzGPF0ZxQh5h7vmcm3zIcrJuFMHxVgDOBSVIsosbv9ba3hRyixYi5elpCu/GEln
 1xPO/dLBNn+sjJfQV7pe/o5vThnIMlnEJENmP3czdYn7xLdx6y9xCkjE6PuWBhPlqtQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 856FF1F00A12;
 Sat,  5 Dec 2026 23:44:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796514288;
 bh=LR9Xq6AFoBiTwHtDYFszqH6mqZiUImZh4c5XrmpS2yo=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=M0Fi9dpGb4ccJRaUsAHmFeVNrmyGpo0DT8PJrF5US+p3QpwW9FFvfJ5fxem3NwG0G
 Zf6v4iL+NRSEn0MWetLDJSsoV36Dgbc2r0xQzsunrMlxdX9RV8UCTWuALgdbCpOfba
 ehpREcQ0g2r02En4kNwHC8J97oN0ErOsNvSzoaDkwIvLyMM/9uE0mTqU5jAqLb55wI
 xmYpwtMu533t4BqrohbaApnImy1GH1coolVyGzVGly/cKI7y87ud25IEElU5hn1met
 QBU5HLjLQ0uGIFMLxxT7XWzEL6WDJvMV5fcjISR2xyJUEZ0gKr1v1gNmqlsJxOI80V
 eDjpZk6L2DgpA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 0DDCE5050D;
 Sat,  5 Dec 2026 23:44:47 +0000 (UTC)
From: Alexandre Marquet via B4 Relay <devnull+tb.a-marquet.fr@kernel.org>
Date: Sun, 06 Dec 2026 00:44:27 +0100
Subject: [PATCH v2 3/4] drm/panel-edp: put panel delays in lexical order
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-drm-misc-next-manta-auxbus-v2-3-390b739ce0db@a-marquet.fr>
References: <20261206-drm-misc-next-manta-auxbus-v2-0-390b739ce0db@a-marquet.fr>
In-Reply-To: <20261206-drm-misc-next-manta-auxbus-v2-0-390b739ce0db@a-marquet.fr>
To: Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jingoo Han <jingoohan1@gmail.com>, Inki Dae <inki.dae@samsung.com>, 
 Inki Dae <daeinki@gmail.com>, Seung-Woo Kim <sw0312.kim@samsung.com>, 
 Kyungmin Park <kyungmin.park@samsung.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Douglas Anderson <dianders@chromium.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 Lukas Timmermann <linux@timmermann.space>, 
 Henrik Grimler <henrik@grimler.se>, Hendrik Noack <hendrik-noack@gmx.de>, 
 Nikita Zhandarovich <n.zhandarovich@fintech.ru>, 
 Alexandre Marquet <tb@a-marquet.fr>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796514285; l=6380;
 i=tb@a-marquet.fr; s=20261023; h=from:subject:message-id;
 bh=cdSt4ibq2fHqbO0GFqTM41oWcNalUlMnHfAR352dBe4=;
 b=YYZC9ocXSgtn4155OM6KxYm1rQ5ebP938q90fvMSV6BN/BWZFT+J3E/yad86ah9iOXtkrB05F
 0ogUL9CJFGYAwY9erE6tbFxeETT2s14uKulEpkj1JAe2/erB3N/WxkS
X-Developer-Key: i=tb@a-marquet.fr; a=ed25519;
 pk=zVRSO6FDK46rqmeA2GuzAhM24eFlUq1QpmXi9/KCFyk=
X-Endpoint-Received: by B4 Relay for tb@a-marquet.fr/20261023 with auth_id=1334
X-Original-From: Alexandre Marquet <tb@a-marquet.fr>
Content-Transfer-Encoding: 7bit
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
Reply-To: tb@a-marquet.fr
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alexandre Marquet <tb@a-marquet.fr>

No functional change. Ordering is actually pseudo-lexical, as numbers
are compared as a whole (to get 1-2-10-20 rather than 1-10-2-20).

Signed-off-by: Alexandre Marquet <tb@a-marquet.fr>
---
 drivers/gpu/drm/panel/panel-edp.c | 136 +++++++++++++++++++-------------------
 1 file changed, 68 insertions(+), 68 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-edp.c b/drivers/gpu/drm/panel/panel-edp.c
index fe2c1ce998475..9aab41dbc304e 100644
--- a/drivers/gpu/drm/panel/panel-edp.c
+++ b/drivers/gpu/drm/panel/panel-edp.c
@@ -1741,31 +1741,52 @@ static const struct of_device_id platform_of_match[] = {
 };
 MODULE_DEVICE_TABLE(of, platform_of_match);
 
-static const struct panel_delay delay_200_500_p2e80 = {
-	.hpd_absent = 200,
+static const struct panel_delay delay_50_500_e200_d200_po2e335 = {
+	.hpd_absent = 50,
 	.unprepare = 500,
-	.prepare_to_enable = 80,
+	.enable = 200,
+	.disable = 200,
+	.powered_on_to_enable = 335,
 };
 
-static const struct panel_delay delay_200_500_e50_p2e80 = {
-	.hpd_absent = 200,
+static const struct panel_delay delay_80_500_e50 = {
+	.hpd_absent = 80,
 	.unprepare = 500,
 	.enable = 50,
-	.prepare_to_enable = 80,
 };
 
-static const struct panel_delay delay_200_500_p2e100 = {
-	.hpd_absent = 200,
+static const struct panel_delay delay_80_500_e50_d50 = {
+	.hpd_absent = 80,
 	.unprepare = 500,
-	.prepare_to_enable = 100,
+	.enable = 50,
+	.disable = 50,
 };
 
-static const struct panel_delay delay_200_500_p2e200 = {
-	.hpd_absent = 200,
+static const struct panel_delay delay_80_500_e80_p2e200 = {
+	.hpd_absent = 80,
 	.unprepare = 500,
+	.enable = 80,
 	.prepare_to_enable = 200,
 };
 
+static const struct panel_delay delay_100_500_e200 = {
+	.hpd_absent = 100,
+	.unprepare = 500,
+	.enable = 200,
+};
+
+static const struct panel_delay delay_200_150_e50 = {
+	.hpd_absent = 200,
+	.unprepare = 150,
+	.enable = 50,
+};
+
+static const struct panel_delay delay_200_150_e200 = {
+	.hpd_absent = 200,
+	.unprepare = 150,
+	.enable = 200,
+};
+
 static const struct panel_delay delay_200_500_e50 = {
 	.hpd_absent = 200,
 	.unprepare = 500,
@@ -1780,63 +1801,59 @@ static const struct panel_delay delay_200_500_e50_d50_p2e200 = {
 	.prepare_to_enable = 200,
 };
 
-static const struct panel_delay delay_200_500_e80 = {
+static const struct panel_delay delay_200_500_e50_d100 = {
 	.hpd_absent = 200,
 	.unprepare = 500,
-	.enable = 80,
+	.enable = 50,
+	.disable = 100,
 };
 
-static const struct panel_delay delay_200_500_e80_d50 = {
+static const struct panel_delay delay_200_500_e50_p2e80 = {
 	.hpd_absent = 200,
 	.unprepare = 500,
-	.enable = 80,
-	.disable = 50,
+	.enable = 50,
+	.prepare_to_enable = 80,
 };
 
-static const struct panel_delay delay_80_500_e50 = {
-	.hpd_absent = 80,
+static const struct panel_delay delay_200_500_e50_po2e200 = {
+	.hpd_absent = 200,
 	.unprepare = 500,
 	.enable = 50,
+	.powered_on_to_enable = 200,
 };
 
-static const struct panel_delay delay_80_500_e80_p2e200 = {
-	.hpd_absent = 80,
+static const struct panel_delay delay_200_500_e50_po2e200_d100 = {
+	.hpd_absent = 200,
 	.unprepare = 500,
-	.enable = 80,
-	.prepare_to_enable = 200,
+	.enable = 50,
+	.powered_on_to_enable = 200,
+	.disable = 100,
 };
 
-static const struct panel_delay delay_200_500_e80_pu100 = {
+static const struct panel_delay delay_200_500_e80 = {
 	.hpd_absent = 200,
 	.unprepare = 500,
 	.enable = 80,
-	.pre_unprepare = 100,
-};
-
-static const struct panel_delay delay_100_500_e200 = {
-	.hpd_absent = 100,
-	.unprepare = 500,
-	.enable = 200,
 };
 
-static const struct panel_delay delay_200_500_e200 = {
+static const struct panel_delay delay_200_500_e80_d50 = {
 	.hpd_absent = 200,
 	.unprepare = 500,
-	.enable = 200,
+	.enable = 80,
+	.disable = 50,
 };
 
-static const struct panel_delay delay_200_500_e200_d100 = {
+static const struct panel_delay delay_200_500_e80_pu100 = {
 	.hpd_absent = 200,
 	.unprepare = 500,
-	.enable = 200,
-	.disable = 100,
+	.enable = 80,
+	.pre_unprepare = 100,
 };
 
-static const struct panel_delay delay_200_500_e200_d200 = {
+static const struct panel_delay delay_200_500_e200 = {
 	.hpd_absent = 200,
 	.unprepare = 500,
 	.enable = 200,
-	.disable = 200,
 };
 
 static const struct panel_delay delay_200_500_e200_d10 = {
@@ -1853,31 +1870,18 @@ static const struct panel_delay delay_200_500_e200_d50 = {
 	.disable = 50,
 };
 
-static const struct panel_delay delay_200_150_e200 = {
-	.hpd_absent = 200,
-	.unprepare = 150,
-	.enable = 200,
-};
-
-static const struct panel_delay delay_200_500_e50_po2e200 = {
-	.hpd_absent = 200,
-	.unprepare = 500,
-	.enable = 50,
-	.powered_on_to_enable = 200,
-};
-
-static const struct panel_delay delay_200_500_e50_po2e200_d100 = {
+static const struct panel_delay delay_200_500_e200_d100 = {
 	.hpd_absent = 200,
 	.unprepare = 500,
-	.enable = 50,
-	.powered_on_to_enable = 200,
+	.enable = 200,
 	.disable = 100,
 };
 
-static const struct panel_delay delay_200_150_e50 = {
+static const struct panel_delay delay_200_500_e200_d200 = {
 	.hpd_absent = 200,
-	.unprepare = 150,
-	.enable = 50,
+	.unprepare = 500,
+	.enable = 200,
+	.disable = 200,
 };
 
 static const struct panel_delay delay_200_500_e250 = {
@@ -1886,26 +1890,22 @@ static const struct panel_delay delay_200_500_e250 = {
 	.enable = 250,
 };
 
-static const struct panel_delay delay_50_500_e200_d200_po2e335 = {
-	.hpd_absent = 50,
+static const struct panel_delay delay_200_500_p2e80 = {
+	.hpd_absent = 200,
 	.unprepare = 500,
-	.enable = 200,
-	.disable = 200,
-	.powered_on_to_enable = 335,
+	.prepare_to_enable = 80,
 };
 
-static const struct panel_delay delay_200_500_e50_d100 = {
+static const struct panel_delay delay_200_500_p2e100 = {
 	.hpd_absent = 200,
 	.unprepare = 500,
-	.enable = 50,
-	.disable = 100,
+	.prepare_to_enable = 100,
 };
 
-static const struct panel_delay delay_80_500_e50_d50 = {
-	.hpd_absent = 80,
+static const struct panel_delay delay_200_500_p2e200 = {
+	.hpd_absent = 200,
 	.unprepare = 500,
-	.enable = 50,
-	.disable = 50,
+	.prepare_to_enable = 200,
 };
 
 #define EDP_PANEL_ENTRY(vend_chr_0, vend_chr_1, vend_chr_2, product_id, _delay, _name) \

-- 
2.43.0


