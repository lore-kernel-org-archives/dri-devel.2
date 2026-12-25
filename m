Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5472A606A680
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 04:22:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H1TumBN4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 72B6010E133;
	Fri, 25 Dec 2026 04:22:18 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C039310E262
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 04:22:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3CEDC41075;
 Fri, 25 Dec 2026 04:22:10 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798172530;
 b=dqRz1qB+Ol78WQU620niIjb0jLtaYnVgDl536yWC03IlPN2rmx0wTq8HofwILwHqI/xy
 pGFDo+x+bNHeRfBSFb9tdp2ONVdRAR43S5pMmpgMebcWylf215suag/vFXy9PJhyk3JIY
 snkxVpNwQ9tHQrUeEaukVn6rm/G6f3fvHhDV7FYf0KAdIZROtssHZEio5FEGzZVJ59m5S
 pcS7VKMTCGgmYaisLJxBYg8d3Y5VclGUjHx39HJm9UxHNLOUPdiwuxoBS55Jni0GphuYv
 ophEEde+cLo5dJpEJ/QSt45dTkp37x3zq9W2xwWSbaYabejeYozweucZQEDgBPot+Ig==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798172530;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=9cmFSBIKHomm2rFni5q3HMGms/O02wo9XT7zWJVBcLE=;
 b=le9HPpKUlsXiucO0nTSRz0/hwjIiTDCw5rmCGJtJS7fcomLuptltehxE4RQDtPZ1rMiQ
 IbK6V03JKCruzyhuSq+ggUMyaVLz8PTCW+5P0KFCYga2FKE+9X/56MKmSjtcqFk/MPWpD
 341GZDpm6yYuk8InAutZYflC1jOHE/GqCXTQ+exZnlkv8n/02b33TOlZNfK/fbgUBdkqb
 701o/HNS58nZhJr/5zj5cISwqv4NES89cQspWNE8TwzGRPmpRFY87GwXjk3/oLGr7js5D
 fCAcnPKBaAUArf68pbcMVrhx8EQFAXv37fNbA60NE6X78IePk21ZNENjuV1NLQxrWTQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id ACB0E1F00AE7;
 Fri, 25 Dec 2026 04:22:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798172530;
 bh=9cmFSBIKHomm2rFni5q3HMGms/O02wo9XT7zWJVBcLE=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=H1TumBN4NpzJ/Wu93zWFfTjgRpyOdRhHoukrZwS1k4m/esTogR9HIn76MhuOhFrKy
 3QUYdoZVbyqP/dOOqEyGjIA8iUvFrs4QCSdH0SpqtdnGfXLfhSAkzaawf/BXKRsR8O
 UjFhXgBIqsspsf28CcOQ9K6cDDFqIalRHdUEHDtmKCDkgDQHgdxNa5AHhxt2PZtIPf
 JmChxcTIHgGcY6rr8eBQfmgM38LvcoRppvqdiJvanV+Y8qVoZgabjJHuSfqzp36Fvc
 c+jQTCxGQCUHL79Z5hORCAvJfCNO77v0jZphaSJxAYq+ODgPbHYpovmbTnxGzbqr6n
 oRCRcQeCOuzrw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 2EF9657807;
 Fri, 25 Dec 2026 04:22:05 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay
 <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Fri, 25 Dec 2026 06:21:46 +0200
Subject: [PATCH v3 09/16] drm/bridge-connector: let the bridges set up the
 connector
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261225-drm-panel-orientation-v3-9-48775405e7c5@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1156;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ZqNLQOypfD97eQ4xHWw+IpQ8jnt/9fa8GFLH+ULGUws=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrLe9jY3/20/B66C/w6deXUJtQHATsDaEpTWdzf
 diUaUdWDLmJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay3vYwAKCRCLPIo+Aiko
 1WhoB/9iBeCs2+kg45AixF9r+6Eky6FVanUzzHE0PE9uHskDQhMgQMWP+2VO9iXy/ENsX/4DhQJ
 pzMe4ucdJ0lmQlY5W5fiPPCccLH/V9fzjdhDN+fTewE16CN8bF4aEE9Stsmm+6/kJQsvIw2HU4x
 Gq/wWcXUpzPzq7cEpy1wmMU8jUsshPZipQKE8Gkqbujk+U9HRjWj5DAfwKgU5VjgKbtOMbnavAO
 NVYdT8piZztNJFFnmvjx4YnlO7ySXthsfH/RFCpWjYePRvMt6CuIdoa9nthY+j3MB7xQbzAdM6/
 op3IMVn9bic83qqJdzOAA3X0Q4fB9sebUwsJ7aCTHJZrHnMR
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

Call drm_bridge_chain_connector_init() once the connector is initialized,
so that the bridges implementing the connector_init callback get to set
up their part of it.

The panel bridge is the first user: it is going to set the panel
orientation from connector_init, replacing the panel-specific code in
drm_bridge_connector.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/gpu/drm/display/drm_bridge_connector.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/display/drm_bridge_connector.c b/drivers/gpu/drm/display/drm_bridge_connector.c
index 2202e6044444..924a25d1f460 100644
--- a/drivers/gpu/drm/display/drm_bridge_connector.c
+++ b/drivers/gpu/drm/display/drm_bridge_connector.c
@@ -1141,6 +1141,10 @@ struct drm_connector *drm_bridge_connector_init(struct drm_device *drm,
 		connector->polled = DRM_CONNECTOR_POLL_CONNECT
 				  | DRM_CONNECTOR_POLL_DISCONNECT;
 
+	ret = drm_bridge_chain_connector_init(encoder, connector);
+	if (ret)
+		return ERR_PTR(ret);
+
 	if (panel_bridge)
 		drm_panel_bridge_set_orientation(connector, panel_bridge);
 

-- 
2.47.3


