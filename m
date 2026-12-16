Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AAE6606A334
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:27:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AugMDm4/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 99BDA11273A;
	Wed, 16 Dec 2026 10:27:36 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9F625112708
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 10:27:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 23595621A7;
 Wed, 16 Dec 2026 10:27:30 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797416849;
 b=bbBgxPxFtjtWUgY77bzqQtSa0oL+pfkBguuzFHia/LzHTq932603LDbDrLzIoYNAbCfu
 8K5Ns5hSAJeXv3ySQdwXWj9R4NfSVgxUFMgrQ/BPpvMnvfazLmKhl1b5UUD8z8Y0IO9BT
 GNdH87PAzesBYWmB5gqqFj9rWvZ0px2dAOWbbhgtFZMsFt2I+eOz+P6xJ2WIZu5LiI22L
 mEfpFKjWCIrNewxZ/t2F2HM80wA274tvfh1yS4r5Nghynk1C45xm6XcbYg/X14qUYWawR
 Ku0yjmZlw0djmBOBNPFXqNWiAfuNUkWOVzxUgsnQ86uOH1/QstwKRjAUL6Xab96MPnw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797416849;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=Fo9Dq3I+50LCk9y94mGDsulwl/nJRlwWhdfFFrfJ+oA=;
 b=ceprln6MhEjAghUd2bcwuNVmW/zNXRVt//WgLF+B4dfdI+fYSTHP94ye0BdUNXJApolh
 QzIWAPbbQGJUNh2RM/OJNQ/nZSYSOrZiQa8gnhuWU1ikyjzpKqsKQJgyf/5PeX9ixkSCa
 /fBA9L4kWIcPCdXMrGr01vvDTTl/qBalCx1x9XHysP04r6UESGoaaCcl3zQWLukTbLxAY
 q7LpMq+frJrBjXJa04Vg85sknjIVEXaSjUbNii0ezU9ujYHeIDk90VEsRNHIr4d5QV4vy
 7IcQcS7dX4EnKsgk2lGyQHmEPbgkpb9kZzTiSiLoammAaT/JE9ezQTl3U7rEU4dXQkw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 1E6391F0156B;
 Wed, 16 Dec 2026 10:27:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797416849;
 bh=Fo9Dq3I+50LCk9y94mGDsulwl/nJRlwWhdfFFrfJ+oA=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=AugMDm4/9mMB31lwBqvuuw+niznGquzqdzr/dWIcACfcs1oI/+RirC1twyLyGI+Zq
 b7XRkXCZnVT58BxVQUJQeMyE52KhdHbK/i6hIBrHvbzviDC0tnUeGSe/WJQXWqB61q
 GrTg05JIlMuSyGc3IEIiyXf4hMzqM/5L7ifXEnGJGWIQ4UiyHdSC8CLTQVJWdHsCsS
 EeN31XZCtXxx2wt+RxH9/bJrRL2rcofWWBp8RpXbVf3ErnImBM/HDCADVvz1m3Yxev
 hN/dHGe/gbK2Y4XeU6SCbXyvQOIC12zwbTLO7ROQCLHHbBoaUGAdBF4V12pwB9sZun
 me3BJLhDlpboA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id A500254610;
 Wed, 16 Dec 2026 10:27:28 +0000 (UTC)
From: Maksym Holovach via B4 Relay <devnull+nergzd.nergzd723.xyz@kernel.org>
Date: Wed, 16 Dec 2026 12:27:05 +0200
Subject: [PATCH 3/6] drm/panel: novatek-nt36536: Send the PPS from the init
 sequence
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261216-iceland-upstream-v1-3-2476ee171ea2@nergzd723.xyz>
References: <20261216-iceland-upstream-v1-0-2476ee171ea2@nergzd723.xyz>
In-Reply-To: <20261216-iceland-upstream-v1-0-2476ee171ea2@nergzd723.xyz>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pengyu Luo <mitltlatltl@gmail.com>
Cc: Markuss Broks <markuss.broks@gmail.com>, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Maksym Holovach <nergzd@nergzd723.xyz>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797416846; l=3471;
 i=nergzd@nergzd723.xyz; s=20261216; h=from:subject:message-id;
 bh=u9gVVzLFbY3G15NZAqqaYlVnmdVvriKt56dw/SNJdWM=;
 b=TipEBQMl/jERQ/6mqLRNxpZ1HqFhxnJYYRrL28HPpMa7tQGtQIZUqYLz5tsQw7+ySwiEd6+zb
 T/izdDDmStuBgkYFD3clwfUIwPR7Gsqyvxf0aOCEmdPdEet4F4mZRf2
X-Developer-Key: i=nergzd@nergzd723.xyz; a=ed25519;
 pk=l4Kv6d/WWY9ktcvzgtfrNUijHOXbS+pA96S64LWOISc=
X-Endpoint-Received: by B4 Relay for nergzd@nergzd723.xyz/20261216 with
 auth_id=1896
X-Original-From: Maksym Holovach <nergzd@nergzd723.xyz>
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
Reply-To: nergzd@nergzd723.xyz
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Maksym Holovach <nergzd@nergzd723.xyz>

The driver sends the DSC picture parameter set after the init sequence,
which has already taken the panel out of sleep. Some panels need the
PPS before sleep out.

Pass the DSC configuration to the init sequence and send the PPS from
there, as panel-novatek-nt36532 does, so that each panel sends it where
it needs it. The existing panel sends it at the end of its init
sequence, where the driver sent it before, so there is no functional
change.

Signed-off-by: Maksym Holovach <nergzd@nergzd723.xyz>
---
 drivers/gpu/drm/panel/panel-novatek-nt36536.c | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-novatek-nt36536.c b/drivers/gpu/drm/panel/panel-novatek-nt36536.c
index 8bd125650168..8aaaed39d56d 100644
--- a/drivers/gpu/drm/panel/panel-novatek-nt36536.c
+++ b/drivers/gpu/drm/panel/panel-novatek-nt36536.c
@@ -46,7 +46,8 @@ struct panel_desc {
 	const struct drm_display_mode *modes;
 	unsigned int num_modes;
 
-	int (*init_sequence)(struct mipi_dsi_multi_context *dsi_ctx);
+	int (*init_sequence)(struct mipi_dsi_multi_context *dsi_ctx,
+			     const struct drm_dsc_config *dsc);
 
 	bool is_dual_dsi;
 	bool has_dcs_backlight;
@@ -69,6 +70,15 @@ static inline struct mipi_dsi_device *to_primary_dsi(struct novatek *ctx)
 	return ctx->desc->is_dual_dsi ? ctx->dsi[1] : ctx->dsi[0];
 }
 
+static void novatek_send_pps(struct mipi_dsi_multi_context *dsi_ctx,
+			     const struct drm_dsc_config *dsc)
+{
+	struct drm_dsc_picture_parameter_set pps;
+
+	drm_dsc_pps_payload_pack(&pps, dsc);
+	mipi_dsi_picture_parameter_set_multi(dsi_ctx, &pps);
+}
+
 static void novatek_reset(struct novatek *ctx)
 {
 	gpiod_set_value_cansleep(ctx->reset_gpio, 1);
@@ -86,7 +96,6 @@ static int novatek_prepare(struct drm_panel *panel)
 	struct novatek *ctx = to_novatek(panel);
 	struct mipi_dsi_device *dsi = to_primary_dsi(ctx);
 	struct mipi_dsi_multi_context dsi_ctx = { .dsi = dsi };
-	struct drm_dsc_picture_parameter_set pps;
 	struct device *dev = &dsi->dev;
 	int ret;
 
@@ -97,7 +106,7 @@ static int novatek_prepare(struct drm_panel *panel)
 
 	novatek_reset(ctx);
 
-	ret = ctx->desc->init_sequence(&dsi_ctx);
+	ret = ctx->desc->init_sequence(&dsi_ctx, &ctx->dsc);
 	if (ret < 0) {
 		dev_err(dev, "Failed to initialize panel: %d\n", ret);
 		gpiod_set_value_cansleep(ctx->reset_gpio, 1);
@@ -106,8 +115,6 @@ static int novatek_prepare(struct drm_panel *panel)
 		return ret;
 	}
 
-	drm_dsc_pps_payload_pack(&pps, &ctx->dsc);
-	mipi_dsi_picture_parameter_set_multi(&dsi_ctx, &pps);
 	mipi_dsi_compression_mode_multi(&dsi_ctx, true);
 	mipi_dsi_msleep(&dsi_ctx, 28);
 
@@ -209,7 +216,8 @@ static struct backlight_device *novatek_create_backlight(struct novatek *ctx)
 					      &novatek_bl_ops, &props);
 }
 
-static int csot_pp8807hb1_1_init_seq(struct mipi_dsi_multi_context *dsi_ctx)
+static int csot_pp8807hb1_1_init_seq(struct mipi_dsi_multi_context *dsi_ctx,
+				     const struct drm_dsc_config *dsc)
 {
 	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xff, 0x20);
 	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xfb, 0x01);
@@ -270,6 +278,7 @@ static int csot_pp8807hb1_1_init_seq(struct mipi_dsi_multi_context *dsi_ctx)
 	mipi_dsi_msleep(dsi_ctx, 105);
 	mipi_dsi_dcs_set_display_on_multi(dsi_ctx);
 	mipi_dsi_msleep(dsi_ctx, 40);
+	novatek_send_pps(dsi_ctx, dsc);
 
 	return dsi_ctx->accum_err;
 }

-- 
2.56.1


