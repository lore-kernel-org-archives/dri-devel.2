Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 850E2606A684
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:51:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=Hw561/AI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9C09B1124B4;
	Wed,  9 Dec 2026 16:51:19 +0000 (UTC)
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com
 [213.167.242.64])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1336E112496
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 16:51:09 +0000 (UTC)
Received: from [127.0.1.1] (91-158-153-178.elisa-laajakaista.fi
 [91.158.153.178])
 by perceval.ideasonboard.com (Postfix) with ESMTPSA id D44D7226F;
 Wed,  9 Dec 2026 17:48:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
 s=mail; t=1796834904;
 bh=QMqljy6P5wALgTPsOKRLqwwQbIq7Wky/jjzXmYROhAM=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=Hw561/AIJTYZw4qMbbBwWDlajn213m4qV/JHmrpy4yK+LmC6siLJ8oN4YKYiNZtkk
 IvSbSEq5fLfPZgMvLYWL9fd2umSYY/54sDKMfT/LTSGI80KD3ZPhA2WxGX74WQkTgs
 JhSJ1Wd3dxpu5y3lv5vURuGTM5BINY9sAaXhTDXg=
From: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Date: Wed, 09 Dec 2026 18:50:31 +0200
Subject: [PATCH v6 08/12] drm/tidss: oldi: Convert the OLDI TXes to
 auxiliary devices
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-beagley-ai-display-v6-8-191e4892223a@ideasonboard.com>
References: <20261209-beagley-ai-display-v6-0-191e4892223a@ideasonboard.com>
In-Reply-To: <20261209-beagley-ai-display-v6-0-191e4892223a@ideasonboard.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Aradhya Bhatia <aradhya.bhatia@linux.dev>, Nishanth Menon <nm@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Swamil Jain <s-jain1@ti.com>, 
 Devarsh Thakkar <devarsht@ti.com>, 
 Louis Chauvet <louis.chauvet@bootlin.com>, Jyri Sarha <jyri.sarha@iki.fi>, 
 Jayesh Choudhary <j-choudhary@ti.com>, Aradhya Bhatia <a-bhatia1@ti.com>, 
 Tero Kristo <kristo@kernel.org>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>, 
 Jyri Sarha <jsarha@ti.com>, Tomi Valkeinen <tomi.valkeinen@ti.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=17206;
 i=tomi.valkeinen@ideasonboard.com; h=from:subject:message-id;
 bh=QMqljy6P5wALgTPsOKRLqwwQbIq7Wky/jjzXmYROhAM=;
 b=owEBbQKS/ZANAwAIAfo9qoy8lh71AcsmYgBrGYbt6m9+N+bTp2DR/E2f5AxqJxRmNNAC5AfXE
 ambfwWaY/iJAjMEAAEIAB0WIQTEOAw+ll79gQef86f6PaqMvJYe9QUCaxmG7QAKCRD6PaqMvJYe
 9df9D/0cZ5osz3Ypi56xkDtus3pv4FCMvyiHxHCh7Gmhf1OdiQOsCO3kZYE1ITjf9N/3eLWTmrp
 DSZ4V5WHhvP2WOXs4QTJHDsohvCjlpajpqQpT6hRGuNStk/3scI/idAlutWtTLJjpIZBzXebkqi
 cHvMLuRmj3bTnsXypM/XWBFP1NC31xEYKm8RYLAdC4tx+uJ6qvHjTh49RH6hH6AZTR+c3r2xfUq
 aelM3yNXvRi2Mgp/A8o8B06ZhRIn4T9W8tQ38x1LZGuAi+57r04i0bW2bTc1rmoRdcSejfPPePD
 4VagGHp6lHhuC4QOaalAE0yg8ZoQkrrvzm3lemP0VCYPMD8EPZ2a2mBYAil6JStbGg8fbZ0K53I
 ehm4JCqNK7a9hpuMdz58zhGcla70CcBpcF0mygZS7LMdGPKMq0ly6q+qDN3ELk6wzPh8VALwXKR
 ilfu5/1vAAvaFKwCZ9dJpV7UBaPS23j7C8iL8O2dECLombOIQtq5HsPp2MIx/0D4jnC8xCBsDk+
 kClZ8rvOBwdTbiC8H4Z06OrZaedbF/rmHl9a5eDOpbS3/FsI4ip/t4n6yyvRRh56noa22QVufoa
 ILgBzoklLn7AZdbgB9TivNH4CWTjSp9viC4hBY2dW+4GUuiwKYRzuIzVF+U6rGorJRu05Vs+KKc
 G2u35ZQt0vrKzAA==
X-Developer-Key: i=tomi.valkeinen@ideasonboard.com; a=openpgp;
 fpr=C4380C3E965EFD81079FF3A7FA3DAA8CBC961EF5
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

The OLDI TXes are described in child nodes of the DSS node, and tidss
creates the DRM bridges from those nodes in its probe. There is no
device for an OLDI TX. On the newer TI SoCs like AM62P and J722S, each
OLDI TX has a power domain of its own in its node, and the driver core
supports attaching a power domain only to a device. So we need something
more to support OLDI TX on those SoCs.

Create an auxiliary device for each OLDI TX, with the DSS as the parent
device. This provides the OLDI driver access to the power domains, but
also to device links, lifetimes (devm_*), oldi dev based debug prints,
etc.

However, creating devices dynamically from tidss has a challenge. The
tidss cannot set up the KMS pipeline before the OLDI bridges exist, so
OLDI bridges have to be available before tidss can bring up the
pipeline. And if the pipeline setup causes an -EPROBE_DEFER (e.g. a HDMI
bridge is still missing), the tidss removes the child devices it
created, and each successful child probe triggers a new round of
deferred probing, so the DSS probe can loop forever.

To solve this, use the component framework:

- The DSS probe adds the DSS as the component master, and then creates
  the OLDI devices.
- Each OLDI device adds itself as a component at the end of its
  probe.
- The master bind sets up the DSS. It runs from the probe of the last
  OLDI TX device, so an -EPROBE_DEFER from the bind defers the probe of
  that OLDI TX device, not the DSS probe.

In other words, a missing panel will cause OLDI probe to be retried,
instead of tidss probe to be retried.

Signed-off-by: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
---
 drivers/gpu/drm/tidss/Kconfig      |   1 +
 drivers/gpu/drm/tidss/tidss_drv.c  | 128 ++++++++++++++++++++---
 drivers/gpu/drm/tidss/tidss_drv.h  |   4 +-
 drivers/gpu/drm/tidss/tidss_oldi.c | 201 +++++++++++++++++++++++++++++++------
 drivers/gpu/drm/tidss/tidss_oldi.h |  11 +-
 5 files changed, 297 insertions(+), 48 deletions(-)

diff --git a/drivers/gpu/drm/tidss/Kconfig b/drivers/gpu/drm/tidss/Kconfig
index 52a64fa1ad5d..354a6785a480 100644
--- a/drivers/gpu/drm/tidss/Kconfig
+++ b/drivers/gpu/drm/tidss/Kconfig
@@ -2,6 +2,7 @@ config DRM_TIDSS
 	tristate "DRM Support for TI Keystone"
 	depends on DRM && OF
 	depends on ARM || ARM64 || COMPILE_TEST
+	select AUXILIARY_BUS
 	select DRM_CLIENT_SELECTION
 	select DRM_KMS_HELPER
 	select DRM_DISPLAY_HELPER
diff --git a/drivers/gpu/drm/tidss/tidss_drv.c b/drivers/gpu/drm/tidss/tidss_drv.c
index 60592efe5407..01e9ed91e0f7 100644
--- a/drivers/gpu/drm/tidss/tidss_drv.c
+++ b/drivers/gpu/drm/tidss/tidss_drv.c
@@ -4,6 +4,7 @@
  * Author: Tomi Valkeinen <tomi.valkeinen@ti.com>
  */
 
+#include <linux/component.h>
 #include <linux/console.h>
 #include <linux/of.h>
 #include <linux/module.h>
@@ -66,6 +67,10 @@ static int __maybe_unused tidss_suspend(struct device *dev)
 {
 	struct tidss_device *tidss = dev_get_drvdata(dev);
 
+	/* NULL if the component master is not bound */
+	if (!tidss)
+		return 0;
+
 	return drm_mode_config_helper_suspend(&tidss->ddev);
 }
 
@@ -73,6 +78,9 @@ static int __maybe_unused tidss_resume(struct device *dev)
 {
 	struct tidss_device *tidss = dev_get_drvdata(dev);
 
+	if (!tidss)
+		return 0;
+
 	return drm_mode_config_helper_resume(&tidss->ddev);
 }
 
@@ -102,15 +110,15 @@ static const struct drm_driver tidss_driver = {
 	.minor			= 0,
 };
 
-static int tidss_probe(struct platform_device *pdev)
+static int tidss_bind(struct device *dev, bool has_oldi_components)
 {
-	struct device *dev = &pdev->dev;
+	struct platform_device *pdev = to_platform_device(dev);
 	struct tidss_device *tidss;
 	struct drm_device *ddev;
 	int ret;
 	int irq;
 
-	tidss = devm_drm_dev_alloc(&pdev->dev, &tidss_driver,
+	tidss = devm_drm_dev_alloc(dev, &tidss_driver,
 				   struct tidss_device, ddev);
 	if (IS_ERR(tidss))
 		return PTR_ERR(tidss);
@@ -119,6 +127,7 @@ static int tidss_probe(struct platform_device *pdev)
 
 	tidss->dev = dev;
 	tidss->feat = of_device_get_match_data(dev);
+	tidss->has_oldi_components = has_oldi_components;
 
 	platform_set_drvdata(pdev, tidss);
 
@@ -127,12 +136,14 @@ static int tidss_probe(struct platform_device *pdev)
 	ret = dispc_init(tidss);
 	if (ret) {
 		dev_err(dev, "failed to initialize dispc: %d\n", ret);
-		return ret;
+		goto err_clear_drvdata;
 	}
 
-	ret = tidss_oldi_init(tidss);
-	if (ret)
-		return dev_err_probe(dev, ret, "failed to init OLDI\n");
+	if (has_oldi_components) {
+		ret = component_bind_all(dev, tidss);
+		if (ret)
+			goto err_clear_drvdata;
+	}
 
 	pm_runtime_enable(dev);
 
@@ -202,15 +213,18 @@ static int tidss_probe(struct platform_device *pdev)
 	pm_runtime_dont_use_autosuspend(dev);
 	pm_runtime_disable(dev);
 
-	tidss_oldi_deinit(tidss);
+	if (has_oldi_components)
+		component_unbind_all(dev, tidss);
+
+err_clear_drvdata:
+	platform_set_drvdata(pdev, NULL);
 
 	return ret;
 }
 
-static void tidss_remove(struct platform_device *pdev)
+static void tidss_unbind(struct device *dev)
 {
-	struct device *dev = &pdev->dev;
-	struct tidss_device *tidss = platform_get_drvdata(pdev);
+	struct tidss_device *tidss = dev_get_drvdata(dev);
 	struct drm_device *ddev = &tidss->ddev;
 
 	drm_dev_unregister(ddev);
@@ -226,17 +240,80 @@ static void tidss_remove(struct platform_device *pdev)
 	pm_runtime_dont_use_autosuspend(dev);
 	pm_runtime_disable(dev);
 
-	tidss_oldi_deinit(tidss);
+	if (tidss->has_oldi_components)
+		component_unbind_all(dev, tidss);
 
 	/* devm allocated dispc goes away with the dev so mark it NULL */
 	dispc_remove(tidss);
 
+	dev_set_drvdata(dev, NULL);
+
 	dev_dbg(dev, "%s done\n", __func__);
 }
 
+static int tidss_master_bind(struct device *dev)
+{
+	return tidss_bind(dev, true);
+}
+
+static void tidss_master_unbind(struct device *dev)
+{
+	tidss_unbind(dev);
+}
+
+static const struct component_master_ops tidss_master_ops = {
+	.bind = tidss_master_bind,
+	.unbind = tidss_master_unbind,
+};
+
+static int tidss_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct component_match *match = NULL;
+	int ret;
+
+	ret = tidss_oldi_add_component_matches(dev, &match);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to find OLDI TXes\n");
+
+	/* Manually call tidss_bind() if there are no OLDI components */
+	if (!match)
+		return tidss_bind(dev, false);
+
+	ret = component_master_add_with_match(dev, &tidss_master_ops, match);
+	if (ret)
+		return ret;
+
+	ret = tidss_oldi_create_devices(dev);
+	if (ret) {
+		component_master_del(dev, &tidss_master_ops);
+		return dev_err_probe(dev, ret,
+				     "failed to create OLDI TX devices\n");
+	}
+
+	return 0;
+}
+
+static void tidss_remove(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct tidss_device *tidss = dev_get_drvdata(dev);
+
+	/* Manually call tidss_unbind() if there are no components */
+	if (tidss && !tidss->has_oldi_components) {
+		tidss_unbind(dev);
+		return;
+	}
+
+	component_master_del(dev, &tidss_master_ops);
+}
+
 static void tidss_shutdown(struct platform_device *pdev)
 {
-	drm_atomic_helper_shutdown(platform_get_drvdata(pdev));
+	struct tidss_device *tidss = platform_get_drvdata(pdev);
+
+	if (tidss)
+		drm_atomic_helper_shutdown(&tidss->ddev);
 }
 
 static const struct of_device_id tidss_of_table[] = {
@@ -263,7 +340,30 @@ static struct platform_driver tidss_platform_driver = {
 	},
 };
 
-drm_module_platform_driver(tidss_platform_driver);
+static int __init tidss_init(void)
+{
+	int ret;
+
+	ret = tidss_oldi_register_driver();
+	if (ret)
+		return ret;
+
+	ret = drm_platform_driver_register(&tidss_platform_driver);
+	if (ret) {
+		tidss_oldi_unregister_driver();
+		return ret;
+	}
+
+	return 0;
+}
+module_init(tidss_init);
+
+static void __exit tidss_exit(void)
+{
+	platform_driver_unregister(&tidss_platform_driver);
+	tidss_oldi_unregister_driver();
+}
+module_exit(tidss_exit);
 
 MODULE_AUTHOR("Tomi Valkeinen <tomi.valkeinen@ti.com>");
 MODULE_DESCRIPTION("TI Keystone DSS Driver");
diff --git a/drivers/gpu/drm/tidss/tidss_drv.h b/drivers/gpu/drm/tidss/tidss_drv.h
index e1c1f41d8b4b..37e07ac59c50 100644
--- a/drivers/gpu/drm/tidss/tidss_drv.h
+++ b/drivers/gpu/drm/tidss/tidss_drv.h
@@ -16,7 +16,6 @@
 #define TIDSS_MAX_OLDI_TXES 2
 
 typedef u32 dispc_irq_t;
-struct tidss_oldi;
 
 struct tidss_device {
 	struct drm_device ddev;		/* DRM device for DSS */
@@ -33,8 +32,7 @@ struct tidss_device {
 	unsigned int num_planes;
 	struct drm_plane *planes[TIDSS_MAX_PLANES];
 
-	unsigned int num_oldis;
-	struct tidss_oldi *oldis[TIDSS_MAX_OLDI_TXES];
+	bool has_oldi_components;
 
 	unsigned int irq;
 
diff --git a/drivers/gpu/drm/tidss/tidss_oldi.c b/drivers/gpu/drm/tidss/tidss_oldi.c
index a8a29870212c..f790b370bb87 100644
--- a/drivers/gpu/drm/tidss/tidss_oldi.c
+++ b/drivers/gpu/drm/tidss/tidss_oldi.c
@@ -5,12 +5,16 @@
  * Aradhya Bhatia <a-bhatia1@ti.com>
  */
 
+#include <linux/auxiliary_bus.h>
 #include <linux/clk.h>
+#include <linux/component.h>
+#include <linux/idr.h>
 #include <linux/of.h>
 #include <linux/of_graph.h>
 #include <linux/mfd/syscon.h>
 #include <linux/media-bus-format.h>
 #include <linux/regmap.h>
+#include <linux/slab.h>
 
 #include <drm/drm_atomic_helper.h>
 #include <drm/drm_bridge.h>
@@ -454,21 +458,44 @@ static int get_parent_dss_vp(struct device_node *oldi_tx, u32 *parent_vp)
 	return 0;
 }
 
-void tidss_oldi_deinit(struct tidss_device *tidss)
+static int tidss_oldi_component_bind(struct device *dev,
+				     struct device *tidss_dev, void *data)
 {
-	for (int i = 0; i < tidss->num_oldis; i++) {
-		if (tidss->oldis[i]) {
-			drm_bridge_remove(&tidss->oldis[i]->bridge);
-			tidss->is_ext_vp_clk[tidss->oldis[i]->parent_vp] = false;
-			tidss->oldis[i] = NULL;
-		}
-	}
+	struct tidss_oldi *oldi = dev_get_drvdata(dev);
+	struct tidss_device *tidss = data;
+
+	if (!oldi)
+		return 0;
+
+	oldi->tidss = tidss;
+	tidss->is_ext_vp_clk[oldi->parent_vp] = true;
+
+	return 0;
+}
+
+static void tidss_oldi_component_unbind(struct device *dev,
+					struct device *tidss_dev, void *data)
+{
+	struct tidss_oldi *oldi = dev_get_drvdata(dev);
+	struct tidss_device *tidss = data;
+
+	if (!oldi)
+		return;
+
+	tidss->is_ext_vp_clk[oldi->parent_vp] = false;
+	oldi->tidss = NULL;
 }
 
-static int tidss_oldi_init_one(struct tidss_device *tidss,
-			       struct device_node *oldi_tx)
+static const struct component_ops tidss_oldi_component_ops = {
+	.bind = tidss_oldi_component_bind,
+	.unbind = tidss_oldi_component_unbind,
+};
+
+static int tidss_oldi_probe(struct auxiliary_device *auxdev,
+			    const struct auxiliary_device_id *id)
 {
-	struct device *dev = tidss->dev;
+	struct device *dev = &auxdev->dev;
+	struct device_node *oldi_tx = dev->of_node;
 	struct tidss_oldi *oldi;
 	struct drm_bridge *bridge;
 	u32 parent_vp, oldi_instance;
@@ -518,9 +545,10 @@ static int tidss_oldi_init_one(struct tidss_device *tidss,
 		 * companion to the primary OLDI, when it is configured
 		 * for the dual-link mode. Since the primary OLDI will
 		 * be a part of bridge chain, no need to put this one
-		 * too. Continue onto the next OLDI node.
+		 * too. The device is still a component, so that the
+		 * DSS binds only after all OLDI TX devices probe.
 		 */
-		return 0;
+		return component_add(dev, &tidss_oldi_component_ops);
 	}
 
 	/*
@@ -575,7 +603,7 @@ static int tidss_oldi_init_one(struct tidss_device *tidss,
 			return ret;
 		}
 
-		oldi->serial = devm_get_clk_from_child(dev, oldi_tx, "serial");
+		oldi->serial = devm_clk_get(dev, "serial");
 		if (IS_ERR(oldi->serial)) {
 			ret = dev_err_probe(oldi->dev, PTR_ERR(oldi->serial),
 					    "OLDI%u: Failed to get serial clock.\n",
@@ -588,40 +616,155 @@ static int tidss_oldi_init_one(struct tidss_device *tidss,
 	oldi->bridge.of_node = oldi_tx;
 	oldi->bridge.driver_private = oldi;
 
-	tidss->oldis[tidss->num_oldis++] = oldi;
-	tidss->is_ext_vp_clk[oldi->parent_vp] = true;
-	oldi->tidss = tidss;
+	ret = devm_drm_bridge_add(dev, &oldi->bridge);
+	if (ret)
+		return ret;
 
-	drm_bridge_add(&oldi->bridge);
+	auxiliary_set_drvdata(auxdev, oldi);
 
-	return 0;
+	return component_add(dev, &tidss_oldi_component_ops);
+}
+
+static void tidss_oldi_remove(struct auxiliary_device *auxdev)
+{
+	component_del(&auxdev->dev, &tidss_oldi_component_ops);
+}
+
+static const struct auxiliary_device_id tidss_oldi_id_table[] = {
+	{ .name = KBUILD_MODNAME ".oldi" },
+	{ }
+};
+
+static struct auxiliary_driver tidss_oldi_driver = {
+	.name = "oldi",
+	.probe = tidss_oldi_probe,
+	.remove = tidss_oldi_remove,
+	.id_table = tidss_oldi_id_table,
+	.driver = {
+		.suppress_bind_attrs = true,
+	},
+};
+
+int tidss_oldi_register_driver(void)
+{
+	return auxiliary_driver_register(&tidss_oldi_driver);
+}
+
+void tidss_oldi_unregister_driver(void)
+{
+	auxiliary_driver_unregister(&tidss_oldi_driver);
+}
+
+/*
+ * The auxiliary device IDs are not the OLDI TX instance numbers, as the
+ * OLDI TX nodes of two DSS instances can have the same instance number.
+ */
+static DEFINE_IDA(tidss_oldi_ida);
+
+static void tidss_oldi_device_release(struct device *dev)
+{
+	struct auxiliary_device *auxdev = to_auxiliary_dev(dev);
+
+	ida_free(&tidss_oldi_ida, auxdev->id);
+	of_node_put(dev->of_node);
+	kfree(auxdev);
 }
 
-int tidss_oldi_init(struct tidss_device *tidss)
+static int tidss_oldi_create_device(struct device *tidss_dev,
+				    struct device_node *oldi_tx)
 {
+	struct auxiliary_device *auxdev;
 	int ret;
 
-	tidss->num_oldis = 0;
+	auxdev = kzalloc_obj(*auxdev);
+	if (!auxdev)
+		return -ENOMEM;
+
+	ret = ida_alloc(&tidss_oldi_ida, GFP_KERNEL);
+	if (ret < 0) {
+		kfree(auxdev);
+		return ret;
+	}
+
+	auxdev->name = "oldi";
+	auxdev->id = ret;
+	auxdev->dev.parent = tidss_dev;
+	auxdev->dev.release = tidss_oldi_device_release;
+
+	ret = auxiliary_device_init(auxdev);
+	if (ret) {
+		ida_free(&tidss_oldi_ida, auxdev->id);
+		kfree(auxdev);
+		return ret;
+	}
+
+	device_set_node(&auxdev->dev, of_fwnode_handle(of_node_get(oldi_tx)));
+
+	ret = auxiliary_device_add(auxdev);
+	if (ret) {
+		auxiliary_device_uninit(auxdev);
+		return ret;
+	}
+
+	return devm_add_action_or_reset(tidss_dev, auxiliary_device_destroy,
+					auxdev);
+}
+
+int tidss_oldi_add_component_matches(struct device *tidss_dev,
+				     struct component_match **match)
+{
+	int ret;
 
 	struct device_node *oldi_parent __free(device_node) =
-		of_get_child_by_name(tidss->dev->of_node, "oldi-transmitters");
+		of_get_child_by_name(tidss_dev->of_node, "oldi-transmitters");
 	if (!oldi_parent)
-		/* Return gracefully */
 		return 0;
 
 	for_each_available_child_of_node_scoped(oldi_parent, child) {
-		/* Skip the OLDI TXes that do not connect to the DSS */
 		ret = get_parent_dss_vp(child, NULL);
 		if (ret == -ENODEV)
 			continue;
-
-		if (!ret)
-			ret = tidss_oldi_init_one(tidss, child);
-		if (ret) {
-			tidss_oldi_deinit(tidss);
+		if (ret)
 			return ret;
+
+		component_match_add_release(tidss_dev, match,
+					    component_release_of,
+					    component_compare_of,
+					    of_node_get(child));
+
+		if (IS_ERR(*match)) {
+			of_node_put(child);
+			return PTR_ERR(*match);
 		}
 	}
 
 	return 0;
 }
+
+/*
+ * Create an auxiliary device for each OLDI TX that connects to the DSS.
+ * The devices are destroyed via devm when tidss unbinds.
+ */
+int tidss_oldi_create_devices(struct device *tidss_dev)
+{
+	int ret;
+
+	struct device_node *oldi_parent __free(device_node) =
+		of_get_child_by_name(tidss_dev->of_node, "oldi-transmitters");
+	if (!oldi_parent)
+		return 0;
+
+	for_each_available_child_of_node_scoped(oldi_parent, child) {
+		ret = get_parent_dss_vp(child, NULL);
+		if (ret == -ENODEV)
+			continue;
+		if (ret)
+			return ret;
+
+		ret = tidss_oldi_create_device(tidss_dev, child);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
diff --git a/drivers/gpu/drm/tidss/tidss_oldi.h b/drivers/gpu/drm/tidss/tidss_oldi.h
index ef9597fe5409..6d5a9e1bc5c0 100644
--- a/drivers/gpu/drm/tidss/tidss_oldi.h
+++ b/drivers/gpu/drm/tidss/tidss_oldi.h
@@ -10,6 +10,9 @@
 
 #include "tidss_drv.h"
 
+struct component_match;
+struct device;
+
 /* OLDI PORTS */
 #define OLDI_INPUT_PORT		0
 #define OLDI_OUTPUT_PORT	1
@@ -34,7 +37,11 @@ enum tidss_oldi_link_type {
 	OLDI_MODE_SECONDARY_DUAL_LINK,
 };
 
-int tidss_oldi_init(struct tidss_device *tidss);
-void tidss_oldi_deinit(struct tidss_device *tidss);
+int tidss_oldi_add_component_matches(struct device *tidss_dev,
+				     struct component_match **match);
+int tidss_oldi_create_devices(struct device *tidss_dev);
+
+int tidss_oldi_register_driver(void);
+void tidss_oldi_unregister_driver(void);
 
 #endif /* __TIDSS_OLDI_H__ */

-- 
2.53.0

