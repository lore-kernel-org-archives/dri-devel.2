Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FACA606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 08:48:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aTp8rTHt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8208E10EA18;
	Thu, 24 Dec 2026 08:48:01 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 788FC10E7C0
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 08:47:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 301C3618C7;
 Thu, 24 Dec 2026 08:47:42 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798102061;
 b=ZNaY21Ub+iFlHTVxx4ng5hgiror/dLlWtqqctSGEIhccOoKOaOYV9q1MSTA0bF1kCEct
 4Rpg8WsdS5rbLRQMfKt1VgqdYKYKIK/pzPG7vB4Bk0qFnFykbAH9xM/tLgA+x3yPW9Pku
 KAllBMd5BL97soh2REDk9sJC7a8TYK6DLV55vSUyuHgHfxpQUmyeP/QFKPeh+kqHzo3DB
 tKVke+0YsMSskhAkki4GWBRGEVEnJ01GFMdsUUm3kRMYv92sBbbCvC/UabR67PhqUFJGp
 Cc1E7ow0mty7BOBL8sEy6g8psWidaq4/sJfWItl+9FFHjuXOUJWlkfqhCQom0Gc3qhg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798102061;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=x0gdLC6YK8UHN2eUXKpp27hqpNH75MdBGqc7hsWB4PM=;
 b=CA6D3lCuWG9+3E1JsDdTDlM0eOOdpFiIORXB/L5HJi2+2GGwRIel1ugjWfcFWs700QQl
 IGHKopqPUZ6zTVWaNgrf2PUTGL3qBCZEjpb9IgApH/ZmtYO8Vu90O70v6m/2AadDj89Ng
 4X5vKtw/JbRhuWHT4EdtMPc0tHG6695GKQol7sR8mMVaRFqR1QLQ8auJIVqM9Pf8XIxiv
 S3/nm+2+uzGrMeE6uwqUp2eyF9sIre8+HtB+e5zvnDoIGnoURBzBQA9nOkD79A2YF+K7Q
 GSevJGANwx4GmFb6Kss2G9OlrrKnXmLgNKwCdbX8STr0QBb/PkN5BrMUnRDoiSbosAA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 346C51F000DC;
 Thu, 24 Dec 2026 08:47:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798102061;
 bh=x0gdLC6YK8UHN2eUXKpp27hqpNH75MdBGqc7hsWB4PM=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=aTp8rTHtBPKA0pSgE5xz7YgecYzF3d9D2PQlNUwg9pj9TeYIDyzcU+83bmoPvwM62
 wcLLfTDYL0q//ZrMIWJECN4jMG/k1wQBypHLsbckD6PDkCJcIWR8vsIAQc+uYJkkhs
 EoZ//D6L3mN6PJu8zZf9UAs4xBFKo3IFVOuFBnoCgliTpsN6XHBhGd3jXLEe2xqm5q
 aIOmjnHhNvoecVV2uGvAyf4One2H51vG0lMCqq6QClRt60yoxUwZCq6LWa3r5Iog5D
 8KMEZijIkyjoBJll+NP7sG24g8Rca8jJcS3+GyfQ0rMvgX7SMSEB7azpylx6or0k8C
 2OQ/pmlPoNltQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id B128557441;
 Thu, 24 Dec 2026 08:47:40 +0000 (UTC)
From: Aaron Kling via B4 Relay <devnull+webgeek1234.gmail.com@kernel.org>
Date: Thu, 24 Dec 2026 02:47:19 -0600
Subject: [PATCH 2/5] drm/panel: himax-hx83112a: Add panel orientation support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261224-duolite-top-panel-v1-2-a06d7cbf8022@gmail.com>
References: <20261224-duolite-top-panel-v1-0-a06d7cbf8022@gmail.com>
In-Reply-To: <20261224-duolite-top-panel-v1-0-a06d7cbf8022@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Luca Weiss <luca.weiss@fairphone.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 Aaron Kling <webgeek1234@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798102059; l=2023;
 i=webgeek1234@gmail.com; s=20250217; h=from:subject:message-id;
 bh=PGm7DiDZNI+R+lYpy2lKPtwrC1gIJcqeWJNp8F9zK9I=;
 b=0LNfalcp3PHbvKw8zCgNUoUsAiaIhZmUrvsSYOWUW7xmRse84GEmw9E2r1qBUxJ13OwT8aC7m
 fV8+6J9iPFFDPHI2Vn1b3wuytRSSDsQeSlxKWflluwFKhM5Ag5ukHvG
X-Developer-Key: i=webgeek1234@gmail.com; a=ed25519;
 pk=TQwd6q26txw7bkK7B8qtI/kcAohZc7bHHGSD7domdrU=
X-Endpoint-Received: by B4 Relay for webgeek1234@gmail.com/20250217 with
 auth_id=342
X-Original-From: Aaron Kling <webgeek1234@gmail.com>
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
Reply-To: webgeek1234@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Aaron Kling <webgeek1234@gmail.com>

Fetch orientation from the device tree if provided.

Signed-off-by: Aaron Kling <webgeek1234@gmail.com>
---
 drivers/gpu/drm/panel/panel-himax-hx83112a.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/gpu/drm/panel/panel-himax-hx83112a.c b/drivers/gpu/drm/panel/panel-himax-hx83112a.c
index 36ebfad7a3e9d..bcc318b5e79f3 100644
--- a/drivers/gpu/drm/panel/panel-himax-hx83112a.c
+++ b/drivers/gpu/drm/panel/panel-himax-hx83112a.c
@@ -12,6 +12,7 @@
 
 #include <drm/drm_mipi_dsi.h>
 #include <drm/drm_modes.h>
+#include <drm/drm_of.h>
 #include <drm/drm_panel.h>
 #include <drm/drm_probe_helper.h>
 
@@ -39,6 +40,7 @@ struct hx83112a_panel {
 	struct mipi_dsi_device *dsi;
 	struct regulator_bulk_data supplies[3];
 	struct gpio_desc *reset_gpio;
+	enum drm_panel_orientation orientation;
 };
 
 static inline struct hx83112a_panel *to_hx83112a_panel(struct drm_panel *panel)
@@ -256,11 +258,19 @@ static int hx83112a_get_modes(struct drm_panel *panel,
 	return drm_connector_helper_get_modes_fixed(connector, &hx83112a_mode);
 }
 
+static enum drm_panel_orientation hx83112a_get_orientation(struct drm_panel *panel)
+{
+	struct hx83112a_panel *ctx = to_hx83112a_panel(panel);
+
+	return ctx->orientation;
+}
+
 static const struct drm_panel_funcs hx83112a_panel_funcs = {
 	.prepare = hx83112a_prepare,
 	.unprepare = hx83112a_unprepare,
 	.disable = hx83112a_disable,
 	.get_modes = hx83112a_get_modes,
+	.get_orientation = hx83112a_get_orientation,
 };
 
 static int hx83112a_probe(struct mipi_dsi_device *dsi)
@@ -299,6 +309,12 @@ static int hx83112a_probe(struct mipi_dsi_device *dsi)
 
 	ctx->panel.prepare_prev_first = true;
 
+	ret = drm_of_get_panel_orientation(dev->of_node, &ctx->orientation);
+	if (ret < 0) {
+		dev_err(dev, "Failed to get orientation %d\n", ret);
+		return ret;
+	}
+
 	ret = drm_panel_of_backlight(&ctx->panel);
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to get backlight\n");

-- 
2.56.1


