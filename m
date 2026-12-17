Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1260A606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 13:13:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=I7a3WX5h
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 77E21113053;
	Thu, 17 Dec 2026 13:13:11 +0000 (UTC)
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com
 [210.118.77.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3318E113053
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 13:13:05 +0000 (UTC)
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
 by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id
 20261217131303euoutp027d623da8f9cd4e4289f4163fd1ab31f7~yDLeNwINX2956829568euoutp02s
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 13:13:03 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com
 20261217131303euoutp027d623da8f9cd4e4289f4163fd1ab31f7~yDLeNwINX2956829568euoutp02s
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
 s=mail20170921; t=1797513183;
 bh=i1oFa74CrT3ZUSlIfEIw/xdq3YOqSuONcOFEKNB9YG0=;
 h=From:To:Cc:Subject:Date:References:From;
 b=I7a3WX5hChhqHHSsX3E6uLRY+j+1iqUdSM9PQAjetqQ/hPCrlfikkryzITgJyx1Hx
 wZ87x962kdVftjO7ntHLiQBPgB5pi+SiVUh2c+C+oSdfKzVbSIi6VGKas4EwMAMMhN
 00RTa5TxwqEIntu0ontzM1vy7Sccsp1XVlZLFlzg=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
 eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
 20261217131303eucas1p19a84797d9a6af68252b8237f66d09be3~yDLd3funR0914409144eucas1p1g;
 Thu, 17 Dec 2026 13:13:03 +0000 (GMT)
Received: from AMDC4653.digital.local (unknown [106.120.51.32]) by
 eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
 20261217131302eusmtip281150eb3479cec29cf3591060463f488~yDLdR0UCh1186211862eusmtip2t;
 Thu, 17 Dec 2026 13:13:02 +0000 (GMT)
From: Marek Szyprowski <m.szyprowski@samsung.com>
To: dri-devel@lists.freedesktop.org, linux-samsung-soc@vger.kernel.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, Inki Dae
 <inki.dae@samsung.com>, Seung-Woo Kim <sw0312.kim@samsung.com>, Andrzej
 Hajda <andrzej.hajda@intel.com>, David Airlie <airlied@gmail.com>, Simona
 Vetter <simona@ffwll.ch>, Krzysztof Kozlowski <krzk@kernel.org>, Peter
 Griffin <peter.griffin@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>,
 Maxime Ripard <mripard@kernel.org>
Subject: [PATCH] drm/exynos: dsi: Add the component from the DSI host attach
 hook
Date: Thu, 17 Dec 2026 14:12:56 +0100
Message-ID: <20261217131257.2270956-1-m.szyprowski@samsung.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261217131303eucas1p19a84797d9a6af68252b8237f66d09be3
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261217131303eucas1p19a84797d9a6af68252b8237f66d09be3
X-EPHeader: CA
X-CMS-RootMailID: 20261217131303eucas1p19a84797d9a6af68252b8237f66d09be3
References: <CGME20261217131303eucas1p19a84797d9a6af68252b8237f66d09be3@eucas1p1.samsung.com>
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Register the MIPI-DSI host from the probe function and add the component
to the DRM master only once a downstream panel or bridge has attached to
the host, as described in the "special care dsi" section of drm_bridge.c
and done by vc4_dsi. The bind hook then initializes the encoder and
attaches the whole bridge chain, so the downstream device is always known
and attached before the DRM device is registered.

Until now the host was registered from the bind hook and the bridge chain
was attached from the host attach hook, which runs whenever the
downstream device probes, for example when its module gets loaded. That
could happen at any point after the bind, including between the creation
of the initial KMS state and drm_dev_register(). Together with the panel
bridge only creating the connector state if the DRM device is already
registered, this left the connector without a state.

The DSI parameters are now stored in the host attach hook, before the
component can be bound. The hotplug event sent from attach and detach is
not needed any more: removing the downstream device removes the component
and with it the DRM device.

This changes when the Exynos DRM device is created: it now waits for the
downstream device of every enabled DSI host to attach, so a missing panel
driver delays or prevents the whole device, including other outputs such
as HDMI.

Suggested-by: Maxime Ripard <mripard@kernel.org>
Link: https://lore.kernel.org/all/ax_zOgxXKQbFDkx4@houat/
Closes: https://lore.kernel.org/all/20261210142645.374219-1-m.szyprowski@samsung.com/
Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
---
This patch has been developed with an aid of LLM under my supervision.
It has been tested on real Trats, Trats2, Arndale and TM2e boards.

Best regards
Marek Szyprowski, PhD
Samsung R&D Institute Poland
---
 drivers/gpu/drm/exynos/exynos_drm_dsi.c | 85 ++++++++++++-------------
 1 file changed, 41 insertions(+), 44 deletions(-)

diff --git a/drivers/gpu/drm/exynos/exynos_drm_dsi.c b/drivers/gpu/drm/exynos/exynos_drm_dsi.c
index b4d06cac20cb..55eb95c3c65a 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_dsi.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_dsi.c
@@ -37,44 +37,6 @@ static irqreturn_t exynos_dsi_te_irq_handler(struct samsung_dsim *dsim)
 	return IRQ_HANDLED;
 }
 
-static int exynos_dsi_host_attach(struct samsung_dsim *dsim,
-				  struct mipi_dsi_device *device)
-{
-	struct exynos_dsi *dsi = dsim->priv;
-	struct drm_encoder *encoder = &dsi->encoder;
-	struct drm_device *drm = encoder->dev;
-
-	drm_bridge_attach(encoder, &dsim->bridge,
-			  list_first_entry_or_null(&encoder->bridge_chain,
-						   struct drm_bridge,
-						   chain_node), 0);
-
-	mutex_lock(&drm->mode_config.mutex);
-
-	dsim->lanes = device->lanes;
-	dsim->format = device->format;
-	dsim->mode_flags = device->mode_flags;
-	exynos_drm_crtc_get_by_type(drm, EXYNOS_DISPLAY_TYPE_LCD)->i80_mode =
-			!(dsim->mode_flags & MIPI_DSI_MODE_VIDEO);
-
-	mutex_unlock(&drm->mode_config.mutex);
-
-	if (drm->mode_config.poll_enabled)
-		drm_kms_helper_hotplug_event(drm);
-
-	return 0;
-}
-
-static void exynos_dsi_host_detach(struct samsung_dsim *dsim,
-				   struct mipi_dsi_device *device)
-{
-	struct exynos_dsi *dsi = dsim->priv;
-	struct drm_device *drm = dsi->encoder.dev;
-
-	if (drm->mode_config.poll_enabled)
-		drm_kms_helper_hotplug_event(drm);
-}
-
 static int exynos_dsi_bind(struct device *dev, struct device *master, void *data)
 {
 	struct samsung_dsim *dsim = dev_get_drvdata(dev);
@@ -90,9 +52,29 @@ static int exynos_dsi_bind(struct device *dev, struct device *master, void *data
 
 	ret = exynos_drm_set_possible_crtcs(encoder, EXYNOS_DISPLAY_TYPE_LCD);
 	if (ret < 0)
-		return ret;
+		goto err_encoder_cleanup;
 
-	return mipi_dsi_host_register(&dsim->dsi_host);
+	exynos_drm_crtc_get_by_type(drm_dev, EXYNOS_DISPLAY_TYPE_LCD)->i80_mode =
+			!(dsim->mode_flags & MIPI_DSI_MODE_VIDEO);
+
+	/*
+	 * The component is added only once the downstream panel or bridge is
+	 * attached to the DSI host, so the whole bridge chain can be attached
+	 * here.
+	 */
+	ret = drm_bridge_attach(encoder, &dsim->bridge,
+				list_first_entry_or_null(&encoder->bridge_chain,
+							 struct drm_bridge,
+							 chain_node), 0);
+	if (ret)
+		goto err_encoder_cleanup;
+
+	return 0;
+
+err_encoder_cleanup:
+	drm_encoder_cleanup(encoder);
+
+	return ret;
 }
 
 static void exynos_dsi_unbind(struct device *dev, struct device *master, void *data)
@@ -100,8 +82,6 @@ static void exynos_dsi_unbind(struct device *dev, struct device *master, void *d
 	struct samsung_dsim *dsim = dev_get_drvdata(dev);
 
 	dsim->bridge.funcs->atomic_disable(&dsim->bridge, NULL);
-
-	mipi_dsi_host_unregister(&dsim->dsi_host);
 }
 
 static const struct component_ops exynos_dsi_component_ops = {
@@ -109,6 +89,23 @@ static const struct component_ops exynos_dsi_component_ops = {
 	.unbind	= exynos_dsi_unbind,
 };
 
+static int exynos_dsi_host_attach(struct samsung_dsim *dsim,
+				  struct mipi_dsi_device *device)
+{
+	/* The DSI parameters have to be known when the component gets bound. */
+	dsim->lanes = device->lanes;
+	dsim->format = device->format;
+	dsim->mode_flags = device->mode_flags;
+
+	return component_add(dsim->dev, &exynos_dsi_component_ops);
+}
+
+static void exynos_dsi_host_detach(struct samsung_dsim *dsim,
+				   struct mipi_dsi_device *device)
+{
+	component_del(dsim->dev, &exynos_dsi_component_ops);
+}
+
 static int exynos_dsi_register_host(struct samsung_dsim *dsim)
 {
 	struct exynos_dsi *dsi;
@@ -120,12 +117,12 @@ static int exynos_dsi_register_host(struct samsung_dsim *dsim)
 	dsim->priv = dsi;
 	dsim->bridge.pre_enable_prev_first = true;
 
-	return component_add(dsim->dev, &exynos_dsi_component_ops);
+	return mipi_dsi_host_register(&dsim->dsi_host);
 }
 
 static void exynos_dsi_unregister_host(struct samsung_dsim *dsim)
 {
-	component_del(dsim->dev, &exynos_dsi_component_ops);
+	mipi_dsi_host_unregister(&dsim->dsi_host);
 }
 
 static const struct samsung_dsim_host_ops exynos_dsi_exynos_host_ops = {
-- 
2.43.0

