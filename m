Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 933B5606A320
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 14:48:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LfYSzQPz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9810F10E993;
	Wed, 16 Dec 2026 14:48:22 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8705710E3A9
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 14:48:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 227C445B5B;
 Wed, 16 Dec 2026 14:48:15 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797432495;
 b=nFf6dcnBFo4EiwprnFBxUlq+1aJGA0o8kI/LdTSGZH4JSQyouIFjhPCjE/YXzgpXePje
 c2g4mb1RHz2rid7j8WtOXE2ZyE/L5xx47MYH85Cnroeh0IZd/Xqij7MIo9VJPJAWlkcts
 J6y1UmujVhrtzqZS0qSniLpiJSKIZtXQzwkOtVMQqT388vng15h/C3fzYZG///eEefQ3D
 Iv1YG1k88Q2Yewtb6uVn4KjBYyXLVN7O88lZXNDIA0fB0L+GYqwlnko2rygNn+lzua4ZR
 2MX/yf4WlrLVOjfCQJof95jew2S2EKgW0H3tjIY+RgNSnKJUCC9ehVwUq/UTWp6zFBg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797432495;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=zJ2xdyuLPFC2y2cJAQBuTDZsiqOUCN+gNVX6DfGIPMU=;
 b=GlS1+C4WDONd+kZSZhdeSmBUbWQhemZIu2moYTPotCIBOXTUkrdbdEDoTJjz2DEmJKxF
 A4O4uCdWV9Q6Q23YjYqGeevRcDFl6ELtBVBj0QtmWcFDpciWN8yNfJnJvN9+vkia62evC
 LTG7haDB9AgANep8wKSjxLh+qvTT+F6yubRyM4X/Kx1VU1Vrv/6ywokZPbDUZnroTD3C0
 4TG31Fr63Nfqik4dyka7S1sQ7mxBBf78XZWjSj7mT20ULup8j0+a3M+BRNDEF4zoctTxp
 8v4TpbLxCyPmUIln4wOOQTFpfk0oA3cEtU4fSUxMPK+n6jtO29ZYkjEFzJpCqai5jGw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 6C0D91F01573;
 Wed, 16 Dec 2026 14:48:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797432495;
 bh=zJ2xdyuLPFC2y2cJAQBuTDZsiqOUCN+gNVX6DfGIPMU=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=LfYSzQPzPYZPCqhIYNzRvvflZloCcXh39qms9P8ph3AZ4sH/j4DPO67tSmLwRtm5f
 i+svdHFGhglHuGm94lttmJ2cIG/X3ZZFr5HA1lDGXH8vJeLPc2BdzetXBKiPIhXMV5
 J81vDET62j91sn4L/BSz91np1UjBQQWRLc1+PP2dy8MxMs/MBmhRKZf0LdqSihcQQr
 5+y3JwesvaJbJmmUhAZKadlicg6ylmyx/O0xETM9hjXydJSVcrTAj1d15rpMO8dVtz
 dqCbjZbYVIZHBEdyWbJ1pnaMX0UQmvfW443H4YYrWXMaNfdA9a6TgYpd1xNLdFghY/
 +9ldAYnKP168w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id B6F1254774;
 Wed, 16 Dec 2026 14:48:10 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay
 <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Wed, 16 Dec 2026 16:47:43 +0200
Subject: [PATCH v2 07/11] drm/tegra: sor: set the panel orientation on the
 connector
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261216-drm-panel-orientation-v2-7-10f900a0d5c8@oss.qualcomm.com>
References: <20261216-drm-panel-orientation-v2-0-10f900a0d5c8@oss.qualcomm.com>
In-Reply-To: <20261216-drm-panel-orientation-v2-0-10f900a0d5c8@oss.qualcomm.com>
To: Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Inki Dae <inki.dae@samsung.com>, Seung-Woo Kim <sw0312.kim@samsung.com>, 
 Kyungmin Park <kyungmin.park@samsung.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Stefan Agner <stefan@agner.ch>, 
 Alison Wang <alison.wang@nxp.com>, Paul Kocialkowski <paulk@sys-base.io>, 
 Yannick Fertre <yannick.fertre@foss.st.com>, 
 Raphael Gallais-Pou <raphael.gallais-pou@foss.st.com>, 
 Philippe Cornu <philippe.cornu@foss.st.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Mikko Perttunen <mperttunen@nvidia.com>, 
 Jonathan Hunter <jonathanh@nvidia.com>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Douglas Anderson <dianders@chromium.org>, Ondrej Jirman <megi@xff.cz>, 
 Javier Martinez Canillas <javierm@redhat.com>, 
 Igor Reznichenko <igor@reznichenko.net>, Michael Walle <mwalle@kernel.org>, 
 Dario Binacchi <dario.binacchi@amarulasolutions.com>, 
 Jagan Teki <jagan@edgeble.ai>, Jianhua Lu <lujianhua000@gmail.com>, 
 =?utf-8?q?Guido_G=C3=BCnther?= <agx@sigxcpu.org>, 
 Purism Kernel Team <kernel@puri.sm>
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-stm32@st-md-mailman.stormreply.com, linux-sunxi@lists.linux.dev, 
 linux-tegra@vger.kernel.org, Romain TISSERAND <romain.tisserand@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1105;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=nF9l/EvTxaDfs0nRZPM71kS5Hz6M4LstABSfhBria78=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIqSk+tpHP+f+vRWfpc6e2obUeS790pAjAuJ+6
 EatMu8x1ceJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayKkpAAKCRCLPIo+Aiko
 1R33B/wJcovNcPcGKXXed3qCko4B4hIbGXiNGUWz7zq7wTjzDP9RRavEzE/5Y6UkGYxcVOTA1oM
 clG+vcFVXPrR2UaDQt7cSbRhE7qvuHhZ/tdntK+pJC6BBXPXKov6W2iNawoq5UsJMJbVJtwSDzZ
 tpAsiNx0aoI6Mnxh/Q0xv9hU/BJul3hNQzxzoJpCfXAhDPDYisQGJEadfZ2HqzJAvR0r2+iHBLw
 O5o3PsKCSf6XrlBiKQJGrD++yqmWk1W06yrHH0HixiAf9F4+NYsYcdhHRgaWeWJzxIMDQ8fJmk8
 54s+McQibqOgQGRiGk4Buns/uolx3dY9pl+xqgFvhK7eu9+Q
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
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
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The panel is used directly, without the panel bridge, so nothing sets
its orientation on the connector apart from the workaround in the
get_modes() of some panel drivers, which runs too late.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/gpu/drm/tegra/sor.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/tegra/sor.c b/drivers/gpu/drm/tegra/sor.c
index 061c5dbb738b..284cad3fc5de 100644
--- a/drivers/gpu/drm/tegra/sor.c
+++ b/drivers/gpu/drm/tegra/sor.c
@@ -3110,6 +3110,13 @@ static int tegra_sor_init(struct host1x_client *client)
 				 &tegra_sor_connector_helper_funcs);
 	sor->output.connector.dpms = DRM_MODE_DPMS_OFF;
 
+	err = drm_connector_set_orientation_from_panel(&sor->output.connector,
+						       sor->output.panel);
+	if (err < 0) {
+		dev_err(sor->dev, "failed to set panel orientation: %d\n", err);
+		return err;
+	}
+
 	drm_encoder_init(drm, &sor->output.encoder,
 			 &tegra_sor_encoder_funcs_cleanup, encoder, NULL);
 	drm_encoder_helper_add(&sor->output.encoder, helpers);

-- 
2.47.3


