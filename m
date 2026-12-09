Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 553F3606A684
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:51:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=iHd0j1Ii
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F27731124B7;
	Wed,  9 Dec 2026 16:51:19 +0000 (UTC)
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com
 [213.167.242.64])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 69FDE1124A0
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 16:51:10 +0000 (UTC)
Received: from [127.0.1.1] (91-158-153-178.elisa-laajakaista.fi
 [91.158.153.178])
 by perceval.ideasonboard.com (Postfix) with ESMTPSA id 3AD68232C;
 Wed,  9 Dec 2026 17:48:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
 s=mail; t=1796834905;
 bh=vMj4RqXEEtVtek1wjowiAyXyminBlp9JEcW355K/zew=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=iHd0j1IiGRbzwq3rySXc8mZj3BFOeUrGrHn5hONPndbk1eVUFdNYAyh7fUKToFQ2P
 s3eSot5wNamtqoYCAUCpU5Gd6HLuwZ6l6XSseL0g9tCY1yhLZMEQWxShbkCchtfAfz
 MdhxVaG17OgofsC0bulieMHDeqA/PeR83nycezu4=
From: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Date: Wed, 09 Dec 2026 18:50:32 +0200
Subject: [PATCH v6 09/12] drm/tidss: oldi: Add power domain support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-beagley-ai-display-v6-9-191e4892223a@ideasonboard.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5184;
 i=tomi.valkeinen@ideasonboard.com; h=from:subject:message-id;
 bh=vMj4RqXEEtVtek1wjowiAyXyminBlp9JEcW355K/zew=;
 b=owEBbQKS/ZANAwAIAfo9qoy8lh71AcsmYgBrGYbux1VrzJrzb6KN+OkCkadjlzQ2nq3j4PQvO
 uzHaafk7V+JAjMEAAEIAB0WIQTEOAw+ll79gQef86f6PaqMvJYe9QUCaxmG7gAKCRD6PaqMvJYe
 9ZawD/0akyRed59s2Db6MfzeBjDVORAW15gqiKXGgeKSYmpbGTu/EcABKgDdiwBrA34jyIZwSkf
 FQt7tDLc0fhv8n5M/jizaDS8gbKYYoKzNrtD8d/94V5+P0z4RzU/3Rm66nYsxjmVm1iKPpOfDXJ
 ia8It1uVvl+9C+s/n6iJE+KdoIrClcdSrgHXU/IoipRxaZeu4o3b4waW2p1Q0Ff9GrG3gxtY2g8
 Zm5mSM6H1xUReT5UVnOPzroA+WFjzmm5Y3QTeXBIogAN8X8AO1qYx29s2Z00aUw+h9bzzADkT2S
 fVUQUc3MC24qBD0enCOGpFjwl3NNW815OpBn1b57RA8x/UL7Ora0h44Y49WqfJgufUs2zV0/al5
 mvLrpICe7Njx29SfuNW0fXIdok663EOOFe+PKeh7TSkABeFO//imsWLeeEZ4pN+T1JaC2LeH2fU
 Go9hSDiQQCcA8VVrnOYc/rmohlIrQ/9co4Ivm0enOWIudd1z7qTp6ylyjYt1q33ZsZFB4Xag2dn
 pVHPOOjhNo+O+WlcxWRR8Zz/q9Q/BtDakwBr5spFY8tzi+afKJrM+C3dUWOFZlqanz+42zQ4B2x
 AIZT1zXVCAi8reR1ARYAFvjquDuoQWqxsWYzph56HECDfnkmdJwgTA68MsNCSsFxIaIBFwPL3Hu
 za2IPSnkcKexp2w==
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

The OLDI TXes on AM62P and J722S have power domains of their own. Now
that OLDIs are aux devices, we can add runtime PM support which lets
the device framework to handle the power domains.

In dual-link mode, the primary OLDI TX bridge also drives the secondary
OLDI TX. Create the device of the secondary OLDI TX first and in the
probe of the primary OLDI TX, add a device link with DL_FLAG_PM_RUNTIME
to the device of the secondary, so that the runtime PM of the primary
also resumes the secondary.

Signed-off-by: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
---
 drivers/gpu/drm/tidss/tidss_oldi.c | 93 ++++++++++++++++++++++++++++++++++----
 1 file changed, 83 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/tidss/tidss_oldi.c b/drivers/gpu/drm/tidss/tidss_oldi.c
index f790b370bb87..1288ca75a606 100644
--- a/drivers/gpu/drm/tidss/tidss_oldi.c
+++ b/drivers/gpu/drm/tidss/tidss_oldi.c
@@ -13,6 +13,7 @@
 #include <linux/of_graph.h>
 #include <linux/mfd/syscon.h>
 #include <linux/media-bus-format.h>
+#include <linux/pm_runtime.h>
 #include <linux/regmap.h>
 #include <linux/slab.h>
 
@@ -38,6 +39,8 @@ struct tidss_oldi {
 
 	struct clk *serial;
 	struct regmap *io_ctrl;
+
+	struct device *companion_dev;
 };
 
 struct oldi_bus_format {
@@ -247,6 +250,8 @@ static void tidss_oldi_atomic_pre_enable(struct drm_bridge *bridge,
 	if (oldi->link_type == OLDI_MODE_SECONDARY_CLONE_SINGLE_LINK)
 		return;
 
+	WARN_ON(pm_runtime_get_sync(oldi->dev) < 0);
+
 	connector = drm_atomic_get_new_connector_for_encoder(state,
 							     bridge->encoder);
 	if (WARN_ON(!connector))
@@ -292,6 +297,8 @@ static void tidss_oldi_atomic_post_disable(struct drm_bridge *bridge,
 
 	/* Clear OLDI Config */
 	tidss_disable_oldi(oldi->tidss, oldi->parent_vp);
+
+	pm_runtime_put(oldi->dev);
 }
 
 #define MAX_INPUT_SEL_FORMATS	1
@@ -491,6 +498,47 @@ static const struct component_ops tidss_oldi_component_ops = {
 	.unbind = tidss_oldi_component_unbind,
 };
 
+static void tidss_oldi_unlink_companion(void *data)
+{
+	struct tidss_oldi *oldi = data;
+
+	device_link_remove(oldi->dev, oldi->companion_dev);
+	put_device(oldi->companion_dev);
+}
+
+/*
+ * Add a device link from the primary OLDI TX of a dual link to its
+ * companion, so that the runtime PM of the primary also resumes the
+ * companion.
+ */
+static int tidss_oldi_link_companion(struct tidss_oldi *oldi)
+{
+	struct device *dev = oldi->dev;
+	struct device *companion_dev;
+
+	struct device_node *companion __free(device_node) =
+		of_parse_phandle(dev->of_node, "ti,companion-oldi", 0);
+	companion_dev = device_find_child(dev->parent, companion,
+					  device_match_of_node);
+
+	if (!companion_dev)
+		return dev_err_probe(dev, -EINVAL,
+				     "OLDI%u: Companion OLDI not found.\n",
+				     oldi->oldi_instance);
+
+	if (!device_link_add(dev, companion_dev,
+			     DL_FLAG_STATELESS | DL_FLAG_PM_RUNTIME)) {
+		put_device(companion_dev);
+		return dev_err_probe(dev, -EINVAL,
+				     "OLDI%u: Failed to link the companion OLDI.\n",
+				     oldi->oldi_instance);
+	}
+
+	oldi->companion_dev = companion_dev;
+
+	return devm_add_action_or_reset(dev, tidss_oldi_unlink_companion, oldi);
+}
+
 static int tidss_oldi_probe(struct auxiliary_device *auxdev,
 			    const struct auxiliary_device_id *id)
 {
@@ -511,6 +559,10 @@ static int tidss_oldi_probe(struct auxiliary_device *auxdev,
 	if (ret)
 		return ret;
 
+	ret = devm_pm_runtime_enable(dev);
+	if (ret)
+		return ret;
+
 	link_type = get_oldi_mode(oldi_tx, &companion_instance);
 	if (link_type == OLDI_MODE_UNSUPPORTED) {
 		ret = dev_err_probe(dev, -EINVAL,
@@ -585,6 +637,12 @@ static int tidss_oldi_probe(struct auxiliary_device *auxdev,
 	oldi->link_type = link_type;
 	oldi->dev = dev;
 
+	if (link_type == OLDI_MODE_DUAL_LINK) {
+		ret = tidss_oldi_link_companion(oldi);
+		if (ret)
+			return ret;
+	}
+
 	/*
 	 * Only the primary OLDI needs to reference the io-ctrl system
 	 * registers, and the serial clock.
@@ -754,16 +812,31 @@ int tidss_oldi_create_devices(struct device *tidss_dev)
 	if (!oldi_parent)
 		return 0;
 
-	for_each_available_child_of_node_scoped(oldi_parent, child) {
-		ret = get_parent_dss_vp(child, NULL);
-		if (ret == -ENODEV)
-			continue;
-		if (ret)
-			return ret;
-
-		ret = tidss_oldi_create_device(tidss_dev, child);
-		if (ret)
-			return ret;
+	/*
+	 * Create the devices of the secondary OLDI TXes first. The probe of
+	 * a primary OLDI TX then finds the device of its companion.
+	 */
+	for (int pass = 0; pass < 2; pass++) {
+		bool create_secondaries = pass == 0;
+
+		for_each_available_child_of_node_scoped(oldi_parent, child) {
+			bool secondary;
+
+			ret = get_parent_dss_vp(child, NULL);
+			if (ret == -ENODEV)
+				continue;
+			if (ret)
+				return ret;
+
+			secondary = of_property_read_bool(child,
+							  "ti,secondary-oldi");
+			if (secondary != create_secondaries)
+				continue;
+
+			ret = tidss_oldi_create_device(tidss_dev, child);
+			if (ret)
+				return ret;
+		}
 	}
 
 	return 0;

-- 
2.53.0

