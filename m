Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6126606A68C
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 12:27:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mGxAgCZf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1539210E464;
	Fri, 25 Dec 2026 12:27:10 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 96E4610E2DA
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 12:26:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 067BD611EB;
 Fri, 25 Dec 2026 12:26:46 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798201605;
 b=TqStMsE2SFNKe/BEEzgJcP3HfjqOjBGwzD7nbkGhUenJp4h8VcAXkUi/zr9DkeWyo1rO
 OtaAu+8T0sKHOOQmvsfwPKJ7NgQ9EMQfIMI5knK9kWyL9ybs/UmJPYAPv+AnQdGUFHUBC
 d2evDgYm1XMNGsd5ljEjRBMVFedbjlEuSSquSGavI6ukMIq7+u/udCqzNbst6PtIkE/ge
 UOMxzjJk9jTQF/89yod/VmYfwNf3FeRqMQmmdweauPFI/1Od/mZCrprqGYs+0gSbraV8i
 F2MgjSCDVK3/oKrC81NojCTFibhI87qeQ1rtWbpBR7uiYGkb8zOpW8a4yBp+LjjQ4XQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798201605;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=oz/SEZLYoA8NQ8j8mautymFSHiwHAvlQvvVLhkd2/pM=;
 b=VxSEEX+v9zFx2/SCQirKfNqXoiKokrv/VQLne2gOt7PNzhTm98t9yYt2io2rbiehqloo
 u9fKTOBPycXCjYWxPULc2PtqRjVtqkEgG7FvBFFlSjsWYBpd+aE9Y49q/Di7nvokSpvh/
 W/f+wNvF71ggWlUroWog/ogalUOQpDEJMRNc3jsiLFCTWtSPn2+puKvUMK7Kvq7HZ4bKb
 niHDfZoS43My39M+e3tcWv4Xrphbo+5RjFxD1ClgthYfcduwnJfPr58jOGwB0r/iI9KTV
 QjM6ip2vI6J6XjelT7DSsy6ZrqQLytdguDQ17rkyWJkhYAd1ZGnj0sm0XBV5AR37emQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id E78B31F000DB;
 Fri, 25 Dec 2026 12:26:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798201605;
 bh=oz/SEZLYoA8NQ8j8mautymFSHiwHAvlQvvVLhkd2/pM=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=mGxAgCZfOabpdB/V/vHE3MqvWUEWUsSCJh8t/uJJFt1Sd2g2O8U3ijI8s52lZ5f5U
 TFduhr8u5ZkhP6letIpToX2Mjtm21IRDhgNZxY7XkWhSJlcvuCna1mAcv1u9I/ocN7
 tnZcMImC61Te4Pk7I1HHgdwypABTOZQUNl8HB6ZSVdNUawXiPpkgLfwnjDM+F/BWWG
 YRj7joko6LI6S8HnZZsKEpujJINRJDXaPxF1cPMuidANM+mHwBaRci0RLN4mqOTEMe
 WvYfTkG+nBKFJ4PWpeLwYd3MHJ9IkYyGGrNVzUmQ83ZypVvikKjEo+mnIpzXF0Z0I8
 jNleNC6KIeOtg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 7888557972;
 Fri, 25 Dec 2026 12:26:44 +0000 (UTC)
From: Nizat Mikayilli via B4 Relay <devnull+nacht.dxdmail.cc@kernel.org>
Date: Fri, 25 Dec 2026 13:26:43 +0100
Subject: [PATCH v2 2/4] drm/panel: anapass-ana38407: Drop vddio supply
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261225-gts9wifi-enable-display-v2-2-9753842637b4@dxdmail.cc>
References: <20261225-gts9wifi-enable-display-v2-0-9753842637b4@dxdmail.cc>
In-Reply-To: <20261225-gts9wifi-enable-display-v2-0-9753842637b4@dxdmail.cc>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Nizat Mikayilli <nacht@dxdmail.cc>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798201602; l=2972;
 i=nacht@dxdmail.cc; s=20261004; h=from:subject:message-id;
 bh=r8Kpq0FyYjr4WPPibpoKhUuaFQ6FF3a4URdtu2Z1elw=;
 b=Z6Bj9NjfB01DGc1rbCvzqq5G0cx1D4xWvmb/PNbOKWqG2ga9etLGbYznbNeaCIod87PL0HZR7
 XM2GGF1X2NdCD6dx2gRgXc23pP8zn6yIadbYVk9yLKiNktYdh0g3kRg
X-Developer-Key: i=nacht@dxdmail.cc; a=ed25519;
 pk=Kay3P3pOJq5klUD+0/I8QX8JGOh0CeQXEwRVv7CMm4k=
X-Endpoint-Received: by B4 Relay for nacht@dxdmail.cc/20261004 with
 auth_id=1111
X-Original-From: Nizat Mikayilli <nacht@dxdmail.cc>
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
Reply-To: nacht@dxdmail.cc
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Nizat Mikayilli <nacht@dxdmail.cc>

The panel node in the vendor device tree of the Galaxy Tab S9 Wi-Fi lists
only one supply, which the binding describes as vci. The panel also works
with L12B turned off. The binding example used it as vddio-supply.

vddio-supply is gone from the binding, so the driver would only get a
dummy regulator and a warning. Request just vci, as a single regulator.

Fixes: ca92eaa7e716 ("drm/panel: Add driver for Anapass ANA38407 DDIC")
Signed-off-by: Nizat Mikayilli <nacht@dxdmail.cc>
---
 drivers/gpu/drm/panel/panel-anapass-ana38407.c | 25 +++++++++++--------------
 1 file changed, 11 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-anapass-ana38407.c b/drivers/gpu/drm/panel/panel-anapass-ana38407.c
index dbacdc658495..859608650e42 100644
--- a/drivers/gpu/drm/panel/panel-anapass-ana38407.c
+++ b/drivers/gpu/drm/panel/panel-anapass-ana38407.c
@@ -23,15 +23,10 @@ struct ana38407 {
 	struct drm_panel panel;
 	struct mipi_dsi_device *dsi;
 	struct drm_dsc_config dsc;
-	struct regulator_bulk_data *supplies;
+	struct regulator *vci;
 	struct gpio_desc *reset_gpio;
 };
 
-static const struct regulator_bulk_data ana38407_supplies[] = {
-	{ .supply = "vddio" },
-	{ .supply = "vci" },
-};
-
 static inline struct ana38407 *to_ana38407(struct drm_panel *panel)
 {
 	return container_of(panel, struct ana38407, panel);
@@ -142,9 +137,11 @@ static int ana38407_prepare(struct drm_panel *panel)
 	struct ana38407 *ctx = to_ana38407(panel);
 	int ret;
 
-	ret = regulator_bulk_enable(ARRAY_SIZE(ana38407_supplies), ctx->supplies);
-	if (ret < 0)
+	ret = regulator_enable(ctx->vci);
+	if (ret < 0) {
+		dev_err(panel->dev, "Failed to enable vci: %d\n", ret);
 		return ret;
+	}
 
 	usleep_range(11000, 12000);
 	gpiod_set_value_cansleep(ctx->reset_gpio, 1);
@@ -157,7 +154,7 @@ static int ana38407_prepare(struct drm_panel *panel)
 	if (ret < 0) {
 		gpiod_set_value_cansleep(ctx->reset_gpio, 1);
 		usleep_range(15000, 16000);
-		regulator_bulk_disable(ARRAY_SIZE(ana38407_supplies), ctx->supplies);
+		regulator_disable(ctx->vci);
 	}
 
 	return ret;
@@ -186,7 +183,7 @@ static int ana38407_unprepare(struct drm_panel *panel)
 
 	gpiod_set_value_cansleep(ctx->reset_gpio, 1);
 	usleep_range(15000, 16000);
-	regulator_bulk_disable(ARRAY_SIZE(ana38407_supplies), ctx->supplies);
+	regulator_disable(ctx->vci);
 
 	return 0;
 }
@@ -257,10 +254,10 @@ static int ana38407_probe(struct mipi_dsi_device *dsi)
 	if (IS_ERR(ctx))
 		return PTR_ERR(ctx);
 
-	ret = devm_regulator_bulk_get_const(dev, ARRAY_SIZE(ana38407_supplies),
-					    ana38407_supplies, &ctx->supplies);
-	if (ret < 0)
-		return ret;
+	ctx->vci = devm_regulator_get(dev, "vci");
+	if (IS_ERR(ctx->vci))
+		return dev_err_probe(dev, PTR_ERR(ctx->vci),
+				     "Failed to get vci-supply\n");
 
 	ctx->reset_gpio = devm_gpiod_get(dev, "reset", GPIOD_OUT_LOW);
 	if (IS_ERR(ctx->reset_gpio))

-- 
2.56.1


