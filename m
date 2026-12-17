Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 897A3606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 16:50:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=Gc4YqbfG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C78D8113237;
	Thu, 17 Dec 2026 16:50:34 +0000 (UTC)
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com
 [213.167.242.64])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9FCA2113237
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 16:50:28 +0000 (UTC)
Received: from [127.0.1.1] (91-158-153-178.elisa-laajakaista.fi
 [91.158.153.178])
 by perceval.ideasonboard.com (Postfix) with ESMTPSA id 501801F1A;
 Thu, 17 Dec 2026 17:47:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
 s=mail; t=1797526057;
 bh=pSA5ZhfKNfDn0oN2Dm192IdX2ct+kz04bsShWZKDqT8=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=Gc4YqbfGt/2G/AmAoQdvlWzhlYW6CH3AaIUDUiAGRXdJfOcGk7Jr8AANQ5Q/75aoX
 Zy/T43Wy+6QrM0ON4dI3hcI+1rWec7wxLBIxX3SHf4WTXU2DVgwz4Htj2nzrKcKO+L
 dVr3T42K61AixuFl0Mki6ousfNP2huBhooU5iRoo=
From: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Date: Thu, 17 Dec 2026 18:49:55 +0200
Subject: [PATCH v7 07/10] drm/tidss: oldi: Add power domain support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-beagley-ai-display-v7-7-cc226a0642d0@ideasonboard.com>
References: <20261217-beagley-ai-display-v7-0-cc226a0642d0@ideasonboard.com>
In-Reply-To: <20261217-beagley-ai-display-v7-0-cc226a0642d0@ideasonboard.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=14210;
 i=tomi.valkeinen@ideasonboard.com; h=from:subject:message-id;
 bh=pSA5ZhfKNfDn0oN2Dm192IdX2ct+kz04bsShWZKDqT8=;
 b=owEBbQKS/ZANAwAIAfo9qoy8lh71AcsmYgBrJBLGz4Q7yXnV07183rgFCL9FweDdiTcVTJbsr
 +UocQxF+2OJAjMEAAEIAB0WIQTEOAw+ll79gQef86f6PaqMvJYe9QUCayQSxgAKCRD6PaqMvJYe
 9ZokEACA/7vOEkU6Xz1nDiyT83JRPYfw4yK/kP40EhoGWv6r8kLV3f7x2jvOSVcTz4BMRXL7kDz
 heP7vHvRzjeraVqwNjnmVk4zmUcqo77mbGdkBorWZpdxECydgZoB9UwlvF0Mlg8i0wahwRLJFwN
 IdGti6G2sTUTGaM5SJFnvN1V61u8r9RiZeSCXyjTaaZDiEM6uWPPpkwNabR1htXf+L28RZj0yyp
 FIJDhAw8RHRg789DpDSKHPn39LxJV2FtCvjDGAk9WPSEfBK65PAmHP3otn3fJ0H+xK4Li28UoPS
 LpEFEU2NAMPXuNsDq1CGPFWaSIRmjqZbQEvJJHrbLqiDX6/Y8P3K5gfAhTW9WjrX6jCiT71X/FX
 JirHRi9SVviKrSaerPwUAwVIkz8tQzyNa3mCY9m9RG0tRcWSNLLCMHkH+yN0MfFaq3r0V/Z2VxY
 hOonEL/n5DEgxwqQ/5KoTYzOWaLPZZ9RBlzHiIQ1fE24C5DJZ/p/XSbK8RVvdGkMxm12rePG8CO
 +XI0QIWnDJdJiiasvNs8TLvetIa+ZV51OPeDScxOz4aGju5N3FRiRlkvIpEip6X9dCO9uauR4Xk
 HG7EwbO8G/HKbX611jEmYcwyFGOIo0XyhH4uzvQ8r2Kr0UNh4mx2cL4OGaDf8CLxlh6JWZQOh8r
 rn+qfzbkeTqEv5g==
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

The OLDI TXes on AM62P and J722S have power domains of their own, set in
the OLDI TX DT nodes. The OLDI TXes are not devices of their own, but
child nodes of the DSS, and the DSS controls the OLDIs. Thus nothing at
the moment will handle the OLDI PDs, and there are no APIs to do that:
having an OLDI device is mandatory.

Auxiliary devices can be used in cases like this. However, creating a
full aux device and driver, where the driver would e.g. set up the DRM
bridge for the OLDI, for OLDI is complicated. The OLDI registers are
inside DSS IP, so OLDI is very much part of DSS, and creating child
devices at runtime must be done with care: returning -EPROBE_DEFER after
a child device has probed would trigger the deferred probes again,
creating a loop.

This means that setting up the KMS pipelines, which could defer if, say,
HDMI bridge is still missing, should be done before the OLDI devices are
registered, yet it must be done after the OLDI has probed so that the
OLDI bridge is available. That's impossible, thus something like
component model is needed to disconnect the probe and the KMS setup.

However, component model brings problems of its own. For example, the
recommended way to set up DRM device is with devm_drm_dev_alloc(). It
allocates the DRM device and driver private struct. With component model
this can't be done at probe(), but instead has to be done in the
component model's bind(). But we need state and e.g. DISPC management
already during probe, for example to manage upcoming bootsplash support.

This would mean separate structs and lifetimes for a DSS struct and a
DSS-DRM struct, and somehow linking them. This all gets very complicated
and fragile.

So, instead of going that way, just for the OLDI power-domains' sake,
this version creates tiny OLDI aux devices for the sole purpose of
managing OLDI PDs. These devices can be created late, after the OLDI
bridge has already been created and the KMS pipelines bound.

The OLDI TXes without a power domain get no device, and work as before.

Signed-off-by: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
---
 drivers/gpu/drm/tidss/Kconfig      |   1 +
 drivers/gpu/drm/tidss/tidss_drv.c  |  53 +++++++++-
 drivers/gpu/drm/tidss/tidss_drv.h  |   4 +
 drivers/gpu/drm/tidss/tidss_oldi.c | 212 +++++++++++++++++++++++++++++++++++++
 drivers/gpu/drm/tidss/tidss_oldi.h |   4 +
 5 files changed, 271 insertions(+), 3 deletions(-)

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
index 60592efe5407..a16101fb9ad9 100644
--- a/drivers/gpu/drm/tidss/tidss_drv.c
+++ b/drivers/gpu/drm/tidss/tidss_drv.c
@@ -5,6 +5,7 @@
  */
 
 #include <linux/console.h>
+#include <linux/fwnode.h>
 #include <linux/of.h>
 #include <linux/module.h>
 #include <linux/pm_runtime.h>
@@ -122,6 +123,14 @@ static int tidss_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, tidss);
 
+	/*
+	 * The OLDI TX power domain devices, which are children of the DSS, must
+	 * probe when they are added during the DSS probe. The OF graph links
+	 * the OLDI TXes to the DSS, so make sure fw_devlink does not defer
+	 * their probe until the DSS has probed.
+	 */
+	fwnode_set_flag(dev_fwnode(dev), FWNODE_FLAG_NEEDS_CHILD_BOUND_ON_ADD);
+
 	spin_lock_init(&tidss->irq_lock);
 
 	ret = dispc_init(tidss);
@@ -164,18 +173,28 @@ static int tidss_probe(struct platform_device *pdev)
 		goto err_runtime_suspend;
 	}
 
+	/*
+	 * The probe must not defer after this point, as deferring after
+	 * creating child devices could create probe loops.
+	 */
+	ret = tidss_oldi_create_pd_devs(tidss);
+	if (ret) {
+		dev_err(dev, "failed to create OLDI PD devices: %d\n", ret);
+		goto err_irq_uninstall;
+	}
+
 	drm_kms_helper_poll_init(ddev);
 
 	ret = drm_mode_config_create_initial_state(ddev);
 	if (ret) {
 		dev_err(dev, "failed to create initial state: %d\n", ret);
-		goto err_irq_uninstall;
+		goto err_oldi_destroy;
 	}
 
 	ret = drm_dev_register(ddev, 0);
 	if (ret) {
 		dev_err(dev, "failed to register DRM device\n");
-		goto err_irq_uninstall;
+		goto err_oldi_destroy;
 	}
 
 	/* Remove possible early fb before setting up the fbdev */
@@ -192,6 +211,9 @@ static int tidss_probe(struct platform_device *pdev)
 err_drm_dev_unreg:
 	drm_dev_unregister(ddev);
 
+err_oldi_destroy:
+	tidss_oldi_destroy_pd_devs(tidss);
+
 err_irq_uninstall:
 	tidss_irq_uninstall(ddev);
 
@@ -217,6 +239,8 @@ static void tidss_remove(struct platform_device *pdev)
 
 	drm_atomic_helper_shutdown(ddev);
 
+	tidss_oldi_destroy_pd_devs(tidss);
+
 	tidss_irq_uninstall(ddev);
 
 #ifndef CONFIG_PM
@@ -263,7 +287,30 @@ static struct platform_driver tidss_platform_driver = {
 	},
 };
 
-drm_module_platform_driver(tidss_platform_driver);
+static int __init tidss_init(void)
+{
+	int ret;
+
+	ret = tidss_oldi_pd_driver_register();
+	if (ret)
+		return ret;
+
+	ret = drm_platform_driver_register(&tidss_platform_driver);
+	if (ret) {
+		tidss_oldi_pd_driver_unregister();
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
+	tidss_oldi_pd_driver_unregister();
+}
+module_exit(tidss_exit);
 
 MODULE_AUTHOR("Tomi Valkeinen <tomi.valkeinen@ti.com>");
 MODULE_DESCRIPTION("TI Keystone DSS Driver");
diff --git a/drivers/gpu/drm/tidss/tidss_drv.h b/drivers/gpu/drm/tidss/tidss_drv.h
index e1c1f41d8b4b..1b3cd963d589 100644
--- a/drivers/gpu/drm/tidss/tidss_drv.h
+++ b/drivers/gpu/drm/tidss/tidss_drv.h
@@ -17,6 +17,7 @@
 
 typedef u32 dispc_irq_t;
 struct tidss_oldi;
+struct tidss_oldi_pd_dev;
 
 struct tidss_device {
 	struct drm_device ddev;		/* DRM device for DSS */
@@ -36,6 +37,9 @@ struct tidss_device {
 	unsigned int num_oldis;
 	struct tidss_oldi *oldis[TIDSS_MAX_OLDI_TXES];
 
+	/* Indexed by the OLDI TX instance, NULL if there is no power domain */
+	struct tidss_oldi_pd_dev *oldi_pd_devs[TIDSS_MAX_OLDI_TXES];
+
 	unsigned int irq;
 
 	/* protects the irq masks field and irqenable/irqstatus registers */
diff --git a/drivers/gpu/drm/tidss/tidss_oldi.c b/drivers/gpu/drm/tidss/tidss_oldi.c
index 9345a10c13d6..0b4a443fecd4 100644
--- a/drivers/gpu/drm/tidss/tidss_oldi.c
+++ b/drivers/gpu/drm/tidss/tidss_oldi.c
@@ -5,12 +5,16 @@
  * Aradhya Bhatia <a-bhatia1@ti.com>
  */
 
+#include <linux/auxiliary_bus.h>
 #include <linux/clk.h>
+#include <linux/idr.h>
 #include <linux/of.h>
 #include <linux/of_graph.h>
 #include <linux/mfd/syscon.h>
 #include <linux/media-bus-format.h>
+#include <linux/pm_runtime.h>
 #include <linux/regmap.h>
+#include <linux/slab.h>
 
 #include <drm/drm_atomic_helper.h>
 #include <drm/drm_bridge.h>
@@ -20,6 +24,15 @@
 #include "tidss_dispc_regs.h"
 #include "tidss_oldi.h"
 
+/*
+ * The power domain device of an OLDI TX. The device exists only for managing
+ * the power domain of the OLDI TX.
+ */
+struct tidss_oldi_pd_dev {
+	struct auxiliary_device auxdev;
+	bool probed;
+};
+
 struct tidss_oldi {
 	struct tidss_device	*tidss;
 	struct device		*dev;
@@ -214,6 +227,43 @@ static int tidss_oldi_config(struct tidss_oldi *oldi,
 	return ret;
 }
 
+static int tidss_oldi_pd_get(struct tidss_device *tidss, u32 oldi_instance)
+{
+	struct tidss_oldi_pd_dev *pd_dev = tidss->oldi_pd_devs[oldi_instance];
+
+	return pd_dev ? pm_runtime_get_sync(&pd_dev->auxdev.dev) : 0;
+}
+
+static void tidss_oldi_pd_put(struct tidss_device *tidss, u32 oldi_instance)
+{
+	struct tidss_oldi_pd_dev *pd_dev = tidss->oldi_pd_devs[oldi_instance];
+
+	if (pd_dev)
+		pm_runtime_put(&pd_dev->auxdev.dev);
+}
+
+static int tidss_oldi_power_on(struct tidss_oldi *oldi)
+{
+	int ret_companion = 0;
+	int ret;
+
+	if (oldi->link_type == OLDI_MODE_DUAL_LINK)
+		ret_companion = tidss_oldi_pd_get(oldi->tidss,
+						  oldi->companion_instance);
+
+	ret = tidss_oldi_pd_get(oldi->tidss, oldi->oldi_instance);
+
+	return ret_companion < 0 ? ret_companion : ret;
+}
+
+static void tidss_oldi_power_off(struct tidss_oldi *oldi)
+{
+	tidss_oldi_pd_put(oldi->tidss, oldi->oldi_instance);
+
+	if (oldi->link_type == OLDI_MODE_DUAL_LINK)
+		tidss_oldi_pd_put(oldi->tidss, oldi->companion_instance);
+}
+
 static int tidss_oldi_atomic_check(struct drm_bridge *bridge,
 				   struct drm_bridge_state *bridge_state,
 				   struct drm_crtc_state *crtc_state,
@@ -243,6 +293,9 @@ static void tidss_oldi_atomic_pre_enable(struct drm_bridge *bridge,
 	if (oldi->link_type == OLDI_MODE_SECONDARY_CLONE_SINGLE_LINK)
 		return;
 
+	if (WARN_ON(tidss_oldi_power_on(oldi) < 0))
+		return;
+
 	connector = drm_atomic_get_new_connector_for_encoder(state,
 							     bridge->encoder);
 	if (WARN_ON(!connector))
@@ -288,6 +341,8 @@ static void tidss_oldi_atomic_post_disable(struct drm_bridge *bridge,
 
 	/* Clear OLDI Config */
 	tidss_disable_oldi(oldi->tidss, oldi->parent_vp);
+
+	tidss_oldi_power_off(oldi);
 }
 
 #define MAX_INPUT_SEL_FORMATS	1
@@ -620,3 +675,160 @@ int tidss_oldi_init(struct tidss_device *tidss)
 
 	return 0;
 }
+
+static int tidss_oldi_pd_probe(struct auxiliary_device *auxdev,
+			       const struct auxiliary_device_id *id)
+{
+	struct tidss_oldi_pd_dev *pd_dev =
+		container_of(auxdev, struct tidss_oldi_pd_dev, auxdev);
+	int ret;
+
+	ret = devm_pm_runtime_enable(&auxdev->dev);
+	if (ret)
+		return ret;
+
+	pd_dev->probed = true;
+
+	return 0;
+}
+
+static const struct auxiliary_device_id tidss_oldi_pd_id_table[] = {
+	{ .name = KBUILD_MODNAME ".oldi" },
+	{ }
+};
+
+static struct auxiliary_driver tidss_oldi_pd_driver = {
+	.name = "oldi",
+	.probe = tidss_oldi_pd_probe,
+	.id_table = tidss_oldi_pd_id_table,
+	.driver = {
+		/* The DSS driver expects the device to probe when it is added */
+		.probe_type = PROBE_FORCE_SYNCHRONOUS,
+		.suppress_bind_attrs = true,
+	},
+};
+
+int tidss_oldi_pd_driver_register(void)
+{
+	return auxiliary_driver_register(&tidss_oldi_pd_driver);
+}
+
+void tidss_oldi_pd_driver_unregister(void)
+{
+	auxiliary_driver_unregister(&tidss_oldi_pd_driver);
+}
+
+static DEFINE_IDA(tidss_oldi_pd_ida);
+
+static void tidss_oldi_pd_dev_release(struct device *dev)
+{
+	struct auxiliary_device *auxdev = to_auxiliary_dev(dev);
+	struct tidss_oldi_pd_dev *pd_dev =
+		container_of(auxdev, struct tidss_oldi_pd_dev, auxdev);
+
+	ida_free(&tidss_oldi_pd_ida, auxdev->id);
+	of_node_put(dev->of_node);
+	kfree(pd_dev);
+}
+
+static int tidss_oldi_create_pd_dev(struct tidss_device *tidss,
+				    struct device_node *oldi_tx)
+{
+	struct tidss_oldi_pd_dev *pd_dev;
+	struct auxiliary_device *auxdev;
+	u32 oldi_instance;
+	int ret;
+
+	ret = of_property_read_u32(oldi_tx, "reg", &oldi_instance);
+	if (ret)
+		return ret;
+
+	if (oldi_instance >= TIDSS_MAX_OLDI_TXES)
+		return -EINVAL;
+
+	/* The OLDI PD device is only for OLDIs with PDs */
+	if (!of_property_present(oldi_tx, "power-domains"))
+		return 0;
+
+	pd_dev = kzalloc_obj(*pd_dev);
+	if (!pd_dev)
+		return -ENOMEM;
+
+	ret = ida_alloc(&tidss_oldi_pd_ida, GFP_KERNEL);
+	if (ret < 0) {
+		kfree(pd_dev);
+		return ret;
+	}
+
+	auxdev = &pd_dev->auxdev;
+	auxdev->name = "oldi";
+	auxdev->id = ret;
+	auxdev->dev.parent = tidss->dev;
+	auxdev->dev.release = tidss_oldi_pd_dev_release;
+
+	ret = auxiliary_device_init(auxdev);
+	if (ret) {
+		ida_free(&tidss_oldi_pd_ida, auxdev->id);
+		kfree(pd_dev);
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
+	if (!pd_dev->probed) {
+		dev_err(tidss->dev, "OLDI%u: power domain device did not probe\n",
+			oldi_instance);
+		auxiliary_device_destroy(auxdev);
+		return -ENODEV;
+	}
+
+	tidss->oldi_pd_devs[oldi_instance] = pd_dev;
+
+	return 0;
+}
+
+void tidss_oldi_destroy_pd_devs(struct tidss_device *tidss)
+{
+	for (unsigned int i = 0; i < TIDSS_MAX_OLDI_TXES; i++) {
+		struct tidss_oldi_pd_dev *pd_dev = tidss->oldi_pd_devs[i];
+
+		if (!pd_dev)
+			continue;
+
+		tidss->oldi_pd_devs[i] = NULL;
+		auxiliary_device_destroy(&pd_dev->auxdev);
+	}
+}
+
+/*
+ * Create the power domain devices for the OLDI TXes which have a power domain.
+ *
+ * The devices probe when they are created, and the DSS driver must not return
+ * -EPROBE_DEFER after that. So this has to be called only after all the
+ * steps of the DSS probe that can defer.
+ */
+int tidss_oldi_create_pd_devs(struct tidss_device *tidss)
+{
+	int ret;
+
+	struct device_node *oldi_parent __free(device_node) =
+		of_get_child_by_name(tidss->dev->of_node, "oldi-transmitters");
+	if (!oldi_parent)
+		return 0;
+
+	for_each_available_child_of_node_scoped(oldi_parent, child) {
+		ret = tidss_oldi_create_pd_dev(tidss, child);
+		if (ret) {
+			tidss_oldi_destroy_pd_devs(tidss);
+			return ret;
+		}
+	}
+
+	return 0;
+}
diff --git a/drivers/gpu/drm/tidss/tidss_oldi.h b/drivers/gpu/drm/tidss/tidss_oldi.h
index ef9597fe5409..dd1ea786e36f 100644
--- a/drivers/gpu/drm/tidss/tidss_oldi.h
+++ b/drivers/gpu/drm/tidss/tidss_oldi.h
@@ -36,5 +36,9 @@ enum tidss_oldi_link_type {
 
 int tidss_oldi_init(struct tidss_device *tidss);
 void tidss_oldi_deinit(struct tidss_device *tidss);
+int tidss_oldi_create_pd_devs(struct tidss_device *tidss);
+void tidss_oldi_destroy_pd_devs(struct tidss_device *tidss);
+int tidss_oldi_pd_driver_register(void);
+void tidss_oldi_pd_driver_unregister(void);
 
 #endif /* __TIDSS_OLDI_H__ */

-- 
2.53.0

