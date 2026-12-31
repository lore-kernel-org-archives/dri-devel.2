Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F41B3606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 15:43:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=J62Cm/zL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6A00510E0DD;
	Thu, 31 Dec 2026 15:43:34 +0000 (UTC)
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C4F7910E0DD
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 15:43:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=kemnade.info; s=20220719; h=Cc:To:Subject:From:Reply-To:Content-ID:
 Content-Description:In-Reply-To:References;
 bh=2XLSWAEbGkNGMqH51sYfLY3X6yGHcRDRovGUdTGJ91U=; t=1798731807; x=1799941407; 
 b=J62Cm/zLDhSTjXrzWUc40mTogNvrNu//JnrlDbNLzaNxTi+gzDAWiapmVkgcLXh6zqVKIctYVK6
 F+Ji8HSwwgnUWrnltag8WFsRZLXAl0p4o/e2T2XlyyP62s+unClxzf5YAtuy02lEQqxWFAVZZucdZ
 gNivtiOpqo8jUkngvDqXfNDhbu3X0ADkDurYZOpAOwfHw/8dDa3L7L0ndFIu4A5dK0qWc3eOW53/J
 F+vCDGU0bbkL9Xcrx+4nzNUuQt17ZorwZfQjCZN0LIqwZh0Oee9mQcjI2vB++o2NdWF6bk46bkUlg
 oykn2tyxF1rAF3oN7gb1rbnpvGdFYJOAg2zw==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Thu, 31 Dec 2026 16:42:48 +0100
Subject: [PATCH] drm/omap: dsi: Avoid deferring probe after host registration
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-dsi-lifecycle-fix-v1-1-34d51716339f@kemnade.info>
X-B4-Tracking: v=1; b=H4sIAPd3NmsC/yXMQQqDQAyF4atI1gacsbTVq4iLacy0EVGZqCji3
 R3t8nvw/h2Ug7BCmewQeBGVoY8waQL0c/2XUZposJl9GpsbbFSwE8+0UcfoZcWscGRf+ePtvYH
 4GwPH+W5W9d86f1qm6QrBcZwbZck/dQAAAA==
X-Change-ID: 20261231-dsi-lifecycle-fix-09ac27348ff1
To: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Sebastian Reichel <sebastian.reichel@collabora.com>
Cc: Tomi Valkeinen <tomi.valkeinen@ti.com>, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Andreas Kemnade <andreas@kemnade.info>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=5849; i=andreas@kemnade.info; 
 h=from:subject:message-id;
 bh=MuiIuQGBakyN7+qfLBeXLaQfcBPYRKZyEVgZmYz2TPw=; 
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrNngIuRt7xzlzbiFOHEgVkizxEjdzQYZE1miL5
 N2GYR+SssuJAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCazZ4CAAKCRCEYUX6QCjc
 8aAlD/0WXMiqU/7kThz4TH9ZpJPioKKBTLejLIuzXCh04WF5Dh5oKd9B1s9qQwqXnLZD4r9L5M3
 DmagiBsxschCwA6M8dEVPPN7nBj2kIeprwabGP4RypVYEIXFnzHbN5qXFyoCuuU4gSGWpS3ArYN
 cDTek+s4/BCIVmXXfSVH7f7cuVFm7SDCsF7CGsAgsVzycDvrqjZcNZO91veg3HtqaLywyZkTWHz
 PwY3qNDtQw5wL7fVgFD+vWdjmI+KKmicdUUFgTg6bYk6Ns4eW4AMMaK10e3SzY+s1snWjo1gqcR
 9bKxVWCWsQQ8J6TfNxmVn+jkyf9AwdQpk9U8N529kjr81Ymb4MxmhQ4eoXuKTRoPK6l8Dr2Lq4w
 Xu5sXn2AM59pGLUxdnTM1KQ17sPVx+jDKjfnmRICfqJDiGLS8EyCCXiiK6xew+oH1FTeCFv5XS2
 ZqIpG+PI2oFnEW+e4e4OEfdU4KR/RABlvRHU/8o/jplrcqPaxeldytNw8HsPfkSlAtFGGaLuQMZ
 8EUCW2j3rfq7GF3cGG+YvyUc9AQjNA4f898YipVdGyeovPnZf3aS05KsDa/IuG0XjXzh+TaIkv/
 2cZi/WMD0sVFPBev2kGlbbbW/ozTxrGFBGuTCC7GWSpEmNLvI6ihrARRtiUCd1AK60m22VqY13w
 pPMjaPUZe2O6pDw==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mipi_dsi_host_register() creates MIPI DSI child devices. If the
downstream bridge has not probed yet, dsi_init_output() returns
-EPROBE_DEFER and dsi_probe() unregisters the host. A child binding
successfully can trigger another deferred probe, resulting in a loop
of registering and unregistering the child devices. That was observed
during analysis of life cycle issues pointed out by Sashiko with the
addition of SPI child devices to the TC358762 bridge:
https://lore.kernel.org/lkml/20261228-b2-panel-via-bridge-v2-0-d33db8c0c0b5@kemnade.info/

Looking up the downstream bridge before registering the host would not
work either, as the bridge may belong to one of these child devices.

Instead, initialize the local output based on the presence of a remote
DT endpoint. Look up and attach the downstream bridge in the local
bridge's attach callback, which runs during the omapdrm platform
device's probe. The latter can defer without unregistering the DSI
host or its children.

Also register the DSI component before the host, as component_add()
can propagate a deferred probe from the component master bind. Since
adding the component can synchronously trigger omapdrm probing, defer
bridge attachment until the DSI host has been registered. Successful
probing of the DSI host or its downstream devices will trigger a
retry.

Fixes: 9cd87829522c0 ("drm/omap: dsi: introduce mipi_dsi_host")
Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
Found while trying to fix Sashiko issues on mentioned series, did same
ftrace analysis, did some hacks to find a solution, asked ChatGPT,
reviewed and tested the result by looking for probe / teardown cycles,
found none of them anymore.
---
 drivers/gpu/drm/omapdrm/dss/dsi.c | 63 ++++++++++++++++++++++++++-------------
 drivers/gpu/drm/omapdrm/dss/dsi.h |  1 +
 2 files changed, 44 insertions(+), 20 deletions(-)

diff --git a/drivers/gpu/drm/omapdrm/dss/dsi.c b/drivers/gpu/drm/omapdrm/dss/dsi.c
index 838b34ea7e31e..a3563d88fd768 100644
--- a/drivers/gpu/drm/omapdrm/dss/dsi.c
+++ b/drivers/gpu/drm/omapdrm/dss/dsi.c
@@ -4610,12 +4610,28 @@ static int dsi_bridge_attach(struct drm_bridge *bridge,
 			     enum drm_bridge_attach_flags flags)
 {
 	struct dsi_data *dsi = drm_bridge_to_dsi(bridge);
+	struct drm_bridge *next_bridge;
+	int r;
 
 	if (!(flags & DRM_BRIDGE_ATTACH_NO_CONNECTOR))
 		return -EINVAL;
 
-	return drm_bridge_attach(encoder, dsi->output.next_bridge,
-				 bridge, flags);
+	/*
+	 * component_add() may have triggered the omapdrm probe before the
+	 * DSI host has been registered.
+	 */
+	if (!smp_load_acquire(&dsi->host_registered))
+		return -EPROBE_DEFER;
+
+	next_bridge = of_drm_get_bridge_by_endpoint(dsi->dev->of_node,
+						   dsi->output.of_port, 0);
+	if (IS_ERR(next_bridge))
+		return PTR_ERR(next_bridge);
+
+	r = drm_bridge_attach(encoder, next_bridge, bridge, flags);
+	drm_bridge_put(next_bridge);
+
+	return r;
 }
 
 static enum drm_mode_status
@@ -4710,10 +4726,10 @@ static void dsi_bridge_cleanup(struct dsi_data *dsi)
  * Probe & Remove, Suspend & Resume
  */
 
-static int dsi_init_output(struct dsi_data *dsi)
+static void dsi_init_output(struct dsi_data *dsi)
 {
 	struct omap_dss_device *out = &dsi->output;
-	int r;
+	struct device_node *remote;
 
 	dsi_bridge_init(dsi);
 
@@ -4730,15 +4746,20 @@ static int dsi_init_output(struct dsi_data *dsi)
 		       | DRM_BUS_FLAG_DE_HIGH
 		       | DRM_BUS_FLAG_SYNC_DRIVE_NEGEDGE;
 
-	r = omapdss_device_init_output(out, &dsi->bridge);
-	if (r < 0) {
-		dsi_bridge_cleanup(dsi);
-		return r;
+	/*
+	 * Only expose an output if there is a video sink in the DT.
+	 * Look up its bridge in dsi_bridge_attach(), not in our probe.
+	 */
+	if (of_graph_is_present(out->dev->of_node)) {
+		remote = of_graph_get_remote_node(out->dev->of_node,
+						  out->of_port, 0);
+		if (remote) {
+			out->bridge = drm_bridge_get(&dsi->bridge);
+			of_node_put(remote);
+		}
 	}
 
 	omapdss_device_register(out);
-
-	return 0;
 }
 
 static void dsi_uninit_output(struct dsi_data *dsi)
@@ -5013,26 +5034,28 @@ static int dsi_probe(struct platform_device *pdev)
 		goto err_pm_disable;
 	}
 
+	dsi_init_output(dsi);
+
+	r = component_add(&pdev->dev, &dsi_component_ops);
+	if (r)
+		goto err_uninit_output;
+
+	/* Do not defer probing after registering the DSI child devices. */
 	r = mipi_dsi_host_register(&dsi->host);
 	if (r < 0) {
 		dev_err(&pdev->dev, "failed to register DSI host: %d\n", r);
-		goto err_pm_disable;
+		goto err_component_del;
 	}
 
-	r = dsi_init_output(dsi);
-	if (r)
-		goto err_dsi_host_unregister;
-
-	r = component_add(&pdev->dev, &dsi_component_ops);
-	if (r)
-		goto err_uninit_output;
+	/* Paired with smp_load_acquire() in dsi_bridge_attach(). */
+	smp_store_release(&dsi->host_registered, true);
 
 	return 0;
 
+err_component_del:
+	component_del(&pdev->dev, &dsi_component_ops);
 err_uninit_output:
 	dsi_uninit_output(dsi);
-err_dsi_host_unregister:
-	mipi_dsi_host_unregister(&dsi->host);
 err_pm_disable:
 	pm_runtime_disable(dev);
 	return r;
diff --git a/drivers/gpu/drm/omapdrm/dss/dsi.h b/drivers/gpu/drm/omapdrm/dss/dsi.h
index 2b25247ea8935..54bc3e37d936f 100644
--- a/drivers/gpu/drm/omapdrm/dss/dsi.h
+++ b/drivers/gpu/drm/omapdrm/dss/dsi.h
@@ -354,6 +354,7 @@ struct dsi_data {
 	struct dss_device *dss;
 
 	struct mipi_dsi_host host;
+	bool host_registered;
 
 	struct dispc_clock_info user_dispc_cinfo;
 	struct dss_pll_clock_info user_dsi_cinfo;

---
base-commit: 9ca8ec2d657977718af097b914509fa4fe7e482a
base-tree: https://gitlab.freedesktop.org/drm/misc/kernel.git drm-misc-next
change-id: 20261231-dsi-lifecycle-fix-09ac27348ff1

Best regards,
--  
Andreas Kemnade <andreas@kemnade.info>

