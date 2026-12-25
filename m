Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B20860A261A
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 04:22:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BTa22PkB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F1C4D10E18B;
	Fri, 25 Dec 2026 04:22:18 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 498EA10E121
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 04:22:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 28B9340AC0;
 Fri, 25 Dec 2026 04:22:10 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798172530;
 b=a/qgIEi8H6kP3XQjX1LqY7LQIe/jgSTcEbO8c9VX1ce+LHC/22z8C1jIpZvLEXmuzIS7
 rLkpTyiAozxrlhEAcO/W6fvbAbTHRZ9ExQXZjdPAe17P9XX5rEgG2QpJ6dWpEXF5Fheqc
 LJjB4TKZ6LWd5qGyJ2fKaN5r2BiLKEy8HJkTA8txzIIjIaokCRt86Ea2C3bn4xvGn5GAt
 ovYwyAH2S4GDETRFtw/OkZtkwgdP9Gf7gqt2hbHi0vwuRvBPRc/qIXydHxOI3l3pCKfVn
 /6ZBWpJqPeMNE99yefQ8gD+L+enKD5NEll5cAa5wNBjHtZZxtIGt+nQcfHlcjJcuanw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798172530;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=kypSUk/l4ujdwE8i4UZSlzTvqAj2y1mTfHEyPgxJ8+E=;
 b=2auTSkkMqgc7PQqIVRrD3c201jI5LepIK8q0PBaKNoKp/njPpdv3iwC2bvErhCatwCcf
 C5E9HScjEa905e125hN9mVSEwNE9sKVAq6dzXnbX9UV815xd+5c/GFxLvywePPgIHi7Co
 tJaQu2U1cc1q813dSHRjn3uVUHgsGrdm5EFixKJM8iQG9EPHroXnjd6eMtXc5SzAK+OI9
 inGSKkHmDyjieT+Zz7jrmdCTuzgYsARHU5kHvLSz5rQtDRk90x9j7QFUwOeyJ/uH+aSJT
 yF3pqiQcV/1tyX9vdscpxLqyGc0RzZv8KthyfJFUrbdqJ2qbdvrv2a9qEbd6fNLoKKw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 4A45C1F000DB;
 Fri, 25 Dec 2026 04:22:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798172530;
 bh=kypSUk/l4ujdwE8i4UZSlzTvqAj2y1mTfHEyPgxJ8+E=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=BTa22PkBI7p2usb9CiAc/yrcDUJKbTLpHoxZ+qE2g+pBU/XM5VZIA9/TF+ny/khIX
 4EUa3y+HY5/6SR76uhe6mDPh4NtHIfQaxi1ajKh1GajdXekqrHpLJx/KByL8T8hRRM
 Nwo/TYU1CRlMUlETNSLwoEQCNUccdDh3tBYXYZHtSpUZGhlU/AqfZbV9nypF6FCY7Z
 6Ma0jdf6L3xsl8dnuFUrjmWPPmVbj0CaVfDb9q4QyxlfC5z0dI+XE5Y/NUgmn2VG67
 saA/x7s+A0NQ61VRoQdqH/DTFnPWVUv2v9YzTelu5caQantIEp/EHdXh1CU01uUNya
 HJXVywjJ5mjGQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id A4AC8577FF;
 Fri, 25 Dec 2026 04:22:04 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay
 <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Fri, 25 Dec 2026 06:21:44 +0200
Subject: [PATCH v3 07/16] drm/tegra: sor: set the panel orientation on the
 connector
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261225-drm-panel-orientation-v3-7-48775405e7c5@oss.qualcomm.com>
References: <20261225-drm-panel-orientation-v3-0-48775405e7c5@oss.qualcomm.com>
In-Reply-To: <20261225-drm-panel-orientation-v3-0-48775405e7c5@oss.qualcomm.com>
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
 Purism Kernel Team <kernel@puri.sm>, 
 Jagan Teki <jagan@amarulasolutions.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-stm32@st-md-mailman.stormreply.com, linux-sunxi@lists.linux.dev, 
 linux-tegra@vger.kernel.org, Romain TISSERAND <romain.tisserand@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1319;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=kzhwdxCG9twj1+FVIrQCEBSSg6rmK/vcTU0xexTMpkA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrLe9hpv0IyDAz9hyzyDZShyR7oVBJ0H9gO88OY
 noLO1+ylNiJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay3vYQAKCRCLPIo+Aiko
 1VJLB/9ws3RzkzyyBg2cTSqPl1iclDh4a3qWcVcV4ClYR44hGx5embleA2ovx0evWpvcy3ADbr4
 0rArO71Do7NdxLp3vhZuYH3w73/L9svTlrqzIPYnccZI8nwnfAIKGYrsV5Z/tPBvwelNROBY8oe
 rhbj8IA/urCHOvV3sRKo+yAtAs7Wf2JFR7gpzQZT0ASL0FpfJb+lCTxC+Zfjv3m5e6ZES3x/0n6
 0qa6OqZd+2XnI45gwWnO0HdC4Ft9YGBG7X/b56sXVbpnk+oFrwcs9oQ/KoEye0ofqj9db4wu19b
 /Ftav8cpKSQbZTVtk7hyBz4moX1zp+kNyTrSZC5m4gOpjFjU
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The panel is used directly, without the panel bridge, so nothing sets
its orientation on the connector apart from the workaround in the
get_modes() of some panel drivers, which runs too late.

The error path does not clean up the connector, like the other error
paths after drm_connector_init() in this function: struct tegra_sor
outlives the bind and drm_mode_config_cleanup() destroys the connector.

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


