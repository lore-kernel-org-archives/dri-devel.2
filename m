Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2CED606A33F
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:23:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Nt15WnvA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0DC4810E750;
	Tue,  8 Dec 2026 15:23:12 +0000 (UTC)
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 18A8710FB71
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 15:23:06 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id D6508C08C97;
 Tue,  8 Dec 2026 15:23:16 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 2F48560259;
 Tue,  8 Dec 2026 15:23:03 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 3F96A11EA162F; Tue, 08 Dec 2026 16:23:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796743382; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=qBNRVuNJMv26CNk5pCxuaSNF9qnUItx3TFN45epSG8g=;
 b=Nt15WnvAoXaxoRPTQO/x0C3IDWjZ7E0ZVJzu03T431wBg8gxyqLgPLajSPJiPXHCLXqIZz
 kCddHlY5hCHTpWlrWe4mm8RYeG2riqb7dDyrySvz3L8QANAMVlFNILnoyfzqdW6w8FXvzD
 8U5ccWVb6hHgdd3Cl3f0oV5//cSGDIGIIjqZ2nqZ/9bKOAqVQN7EJ36nsTJoxpk8PHpOlN
 O03m8Eu0ZkafeaBt96KqiFK03herLBxFkFHHSUtaCbWQIhxsdAaO9HpqOvWP75DSTrBNTR
 kLvTP8Zlw9iZRLBKItCWIPkYL3yRPU1j+BvdBr0nhUdIXUI9cxA236V98YrXSg==
From: Kory Maincent <kory.maincent@bootlin.com>
Date: Tue, 08 Dec 2026 16:22:41 +0100
Subject: [PATCH v4 2/3] drm/panel: ilitek-ili9881c: Add support for
 two-lane configuration
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-feature_sfto340xc-v4-2-f1d2d843788f@bootlin.com>
References: <20261208-feature_sfto340xc-v4-0-f1d2d843788f@bootlin.com>
In-Reply-To: <20261208-feature_sfto340xc-v4-0-f1d2d843788f@bootlin.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Kory Maincent <kory.maincent@bootlin.com>, luca.ceresoli@bootlin.com, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org
X-Mailer: b4 0.16.1-dev-17221
X-Last-TLS-Session-Version: TLSv1.3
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

Enable support for two-lane configuration which is done by setting the
LANSEL_SW_EN and LANSEL_SW bits in the Pad Control register.

Configure the number of DSI data lanes from the data-lanes property of
the remote (DSI host side) endpoint.  This property takes priority over
the panel descriptor value, which is now only used as a fallback.

Signed-off-by: Kory Maincent <kory.maincent@bootlin.com>
---

Changes in v4:
- Prefer the data-lanes property of the remote endpoint over the panel
  descriptor value.
---
 drivers/gpu/drm/panel/panel-ilitek-ili9881c.c | 26 ++++++++++++++++++++++----
 1 file changed, 22 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c b/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
index 0854c4cf7ebd7..f0fa2f995bbdc 100644
--- a/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
+++ b/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
@@ -2612,6 +2612,16 @@ static void ili9881c_send_cmd_data(struct mipi_dsi_multi_context *mctx, u8 cmd,
 	mipi_dsi_dcs_write_buffer_multi(mctx, buf, sizeof(buf));
 }
 
+static void ili9881c_set_lanes_cfg(struct mipi_dsi_multi_context *mctx)
+{
+	if (mctx->dsi->lanes != 2)
+		return;
+
+	ili9881c_switch_page(mctx, 1);
+
+	ili9881c_send_cmd_data(mctx, 0xB7, 0x3);
+}
+
 static int ili9881c_prepare(struct drm_panel *panel)
 {
 	struct ili9881c *ctx = panel_to_ili9881c(panel);
@@ -2652,6 +2662,8 @@ static int ili9881c_prepare(struct drm_panel *panel)
 					       instr->arg.cmd.data);
 	}
 
+	ili9881c_set_lanes_cfg(&mctx);
+
 	ili9881c_switch_page(&mctx, 0);
 
 	if (ctx->address_mode)
@@ -3012,14 +3024,20 @@ static int ili9881c_dsi_probe(struct mipi_dsi_device *dsi)
 	if (ret)
 		return ret;
 
+	dsi->mode_flags = ctx->desc->mode_flags;
+	dsi->format = MIPI_DSI_FMT_RGB888;
+	ret = drm_of_get_data_lanes_count_remote(dsi->dev.of_node, 0, -1, 2, 4);
+	if (ret < 0 || ret == 3) {
+		dev_info(&dsi->dev, "No or wrong devicetree lanes number\n");
+		dsi->lanes = ctx->desc->lanes;
+	} else {
+		dsi->lanes = ret;
+	}
+
 	ret = devm_drm_panel_add(&dsi->dev, &ctx->panel);
 	if (ret)
 		return ret;
 
-	dsi->mode_flags = ctx->desc->mode_flags;
-	dsi->format = MIPI_DSI_FMT_RGB888;
-	dsi->lanes = ctx->desc->lanes;
-
 	return devm_mipi_dsi_attach(&dsi->dev, dsi);
 }
 

-- 
2.43.0

