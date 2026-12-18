Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D7FB606A68B
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 18:32:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=JMkywJYb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AAFC51139B9;
	Fri, 18 Dec 2026 18:31:56 +0000 (UTC)
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5A78D1139C4
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 18:31:49 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 2D75A1A1B3D;
 Fri, 18 Dec 2026 18:31:48 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id F38EB6044E;
 Fri, 18 Dec 2026 18:31:47 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 0260E103C1455; Fri, 18 Dec 2026 19:31:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797618705; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=6wm2+ksU+ucmVy9AjGU4NAykgZoEpNYp2skn86VXblA=;
 b=JMkywJYbTOS3ZurnRtG3PWBvzTeGuDB+WrbJNUia8v33TrEf9PuuTCqJ/rIPxGGAk+yyvQ
 jzwjn74ICIj0wcHMNRylXZrO/adxqvELll6BiMx3gH1zsdSBqH36wuj8qxTUpbLpARF1Z1
 5ipe4/9V8DvTXcC7Dtcnf/+dsddnClMPEWxc8Y8d5/L0gnEFWGgmOOCAyzORD0FIo/fx1K
 B4du2XwCtXl0KZQz4eXR5aLeEzmJQNxiv0QkaoL2wq0ol0U/mpV5eJeTzKDMfNlSQaeQDX
 B3iMZCYDcsl2FU0aIR+2KidtfGYM1PHO1NiK1aBm/UhFPJgw6RpoIk7O11ofVw==
From: Louis Chauvet <louis.chauvet@bootlin.com>
Date: Fri, 18 Dec 2026 19:28:17 +0100
Subject: [PATCH v8 28/42] drm/vkms: Introduce back pointer to connector
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-vkms-all-config-v8-28-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
In-Reply-To: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
To: Haneen Mohammed <hamohammed.sa@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, jose.exposito89@gmail.com, 
 Jonathan Corbet <corbet@lwn.net>, Oarora Etimis <oaroraetimis@gmail.com>, 
 Harry Wentland <harry.wentland@amd.com>, 
 Lucas De Marchi <demarchi@kernel.org>, 
 =?utf-8?q?Ville_Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Nick Desaulniers <ndesaulniers@google.com>, 
 Louis Chauvet <louis.chauvet@bootlin.com>, 
 Shuah Khan <skhan@linuxfoundation.org>, Miguel Ojeda <ojeda@kernel.org>, 
 Nathan Chancellor <nathan@kernel.org>, 
 Nick Desaulniers <nick.desaulniers+lkml@gmail.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>
Cc: Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Kory Maincent <kory.maincent@bootlin.com>, sebastian.wick@redhat.com, 
 victoria@system76.com, thomas.petazzoni@bootlin.com, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, markyacoub@google.com, 
 Simona Vetter <simona.vetter@ffwll.ch>, llvm@lists.linux.dev
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=4902;
 i=louis.chauvet@bootlin.com; h=from:subject:message-id;
 bh=5hIukRURwVOJz9w5pTtD+CPbqRDElYdLvt7lfVwA0vI=;
 b=owEBiQJ2/ZANAwAIASCtLsZbECziAcsmYgBrJXs5DSM1KCqLuRue5PeFFx8LdUpVhCBXAK6VN
 1y/1CwpU5SJAk8EAAEIADkWIQRPj7g/vng8MQxQWQQgrS7GWxAs4gUCayV7ORsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQIK0uxlsQLOJ1ww/9FbQF++EgA48K+67PI264dcAUI6fktzI
 7fSbqujZW8lnXPftS039DhjAzVMSCSm6RBYVZwzyS5xdbPyJ8WfxtY61K6mH5ZD2+W2hDB8stfO
 HcV3C5NqyoUz+d1mWIP8Zhq8zbRUtmzXfhZ3HeRIvrw4tl92zb7L1fAlzlMkNCbXVFmurwgzeV5
 B4JnxyeIVHgjA5pwCnI6vsM0sutIXSfsmiID1nuLo849fppilBDhmxZP5pQxhuTwr4aJghkdoK5
 HuYIbrnIWutT1kaYoQno4ENtR8h7MLyAKCP9a/SlFS/sN4OLV5T7YVxz3vZqxul/URMjBP/373G
 nXKR/YyZggvZEHjdza63C8A4+482V23zb6PJ+a5T9ycIoXWWprcv0oVD97gkUaknmJXQTvJIxZO
 Op67Bllm3T+qCPrrt7nDLGcpv5EIeRTIlojolKMtvRET7NMtgaHCzeEWKqmT4INQEc65+VgVGo0
 0NdV5Gdk4bgdAGjGqjdvZ4Zg5TVfWh+eEoqX1fdVTmrFgRyGYinlYoR3RJhtgXLD8+l0Y7tVLKi
 qrsQ9h/FUK80lMkCZ6gsUeQ3rgX2+C9nOA+zql7SlQVTkkTFShmVGHPEzSOl3A9nLtBnsD75tCw
 OQGQLDiUlgoQEKwZQyrU1y2xr+SrR8op9gC2lssph4apeFVvim3s=
X-Developer-Key: i=louis.chauvet@bootlin.com; a=openpgp;
 fpr=8B7104AE9A272D6693F527F2EC1883F55E0B40A5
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

Each connector now stores a pointer to its vkms_config_connector and
takes a reference on it when created, released through a drmm action on
device cleanup; detect() uses the back-pointer instead of walking the
configuration list.

Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>
---
 drivers/gpu/drm/vkms/vkms_connector.c | 33 ++++++++++++++++++++++++---------
 drivers/gpu/drm/vkms/vkms_connector.h |  9 ++++++++-
 drivers/gpu/drm/vkms/vkms_output.c    |  2 +-
 3 files changed, 33 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/vkms/vkms_connector.c b/drivers/gpu/drm/vkms/vkms_connector.c
index 080a0240d5e9..bb023b5af4e4 100644
--- a/drivers/gpu/drm/vkms/vkms_connector.c
+++ b/drivers/gpu/drm/vkms/vkms_connector.c
@@ -11,11 +11,9 @@
 static enum drm_connector_status vkms_connector_detect(struct drm_connector *connector,
 						       bool force)
 {
-	struct drm_device *dev = connector->dev;
-	struct vkms_device *vkmsdev = drm_device_to_vkms_device(dev);
 	struct vkms_connector *vkms_connector;
+	struct vkms_config_connector *cfg;
 	enum drm_connector_status status;
-	struct vkms_config_connector *connector_cfg;
 
 	vkms_connector = drm_connector_to_vkms_connector(connector);
 
@@ -26,11 +24,12 @@ static enum drm_connector_status vkms_connector_detect(struct drm_connector *con
 	 */
 	status = connector->status;
 
-	vkms_config_for_each_connector(vkmsdev->config, connector_cfg) {
-		if (connector_cfg->connector == vkms_connector) {
-			scoped_guard(mutex, &vkmsdev->config->lock)
-				status = vkms_config_connector_get_status(connector_cfg);
-		}
+	cfg = vkms_connector->cfg;
+	if (cfg) {
+		cfg = vkms_config_connector_get(cfg);
+		scoped_guard(mutex, &cfg->config->lock)
+			status = vkms_config_connector_get_status(cfg);
+		vkms_config_connector_put(cfg);
 	}
 
 	return status;
@@ -70,7 +69,16 @@ static const struct drm_connector_helper_funcs vkms_conn_helper_funcs = {
 	.best_encoder = vkms_conn_best_encoder,
 };
 
-struct vkms_connector *vkms_connector_init(struct vkms_device *vkmsdev)
+static void vkms_connector_static_cfg_release(struct drm_device *dev, void *res)
+{
+	struct vkms_connector *connector = res;
+
+	vkms_config_connector_put(connector->cfg);
+}
+
+
+struct vkms_connector *vkms_connector_init(struct vkms_device *vkmsdev,
+					   struct vkms_config_connector *connector_cfg)
 {
 	struct drm_device *dev = &vkmsdev->drm;
 	struct vkms_connector *connector;
@@ -87,6 +95,13 @@ struct vkms_connector *vkms_connector_init(struct vkms_device *vkmsdev)
 
 	drm_connector_helper_add(&connector->base, &vkms_conn_helper_funcs);
 
+	connector->cfg = connector_cfg;
+	vkms_config_connector_get(connector_cfg);
+	ret = drmm_add_action_or_reset(dev, vkms_connector_static_cfg_release,
+				       connector);
+	if (ret)
+		return ERR_PTR(ret);
+
 	return connector;
 }
 
diff --git a/drivers/gpu/drm/vkms/vkms_connector.h b/drivers/gpu/drm/vkms/vkms_connector.h
index 52ae97af2bc1..89d7f3a15d6e 100644
--- a/drivers/gpu/drm/vkms/vkms_connector.h
+++ b/drivers/gpu/drm/vkms/vkms_connector.h
@@ -4,6 +4,7 @@
 #define _VKMS_CONNECTOR_H_
 
 #include "vkms_drv.h"
+#include "vkms_config.h"
 
 #define drm_connector_to_vkms_connector(target) \
 	container_of(target, struct vkms_connector, base)
@@ -12,19 +13,25 @@
  * struct vkms_connector - VKMS custom type wrapping around the DRM connector
  *
  * @base: Base DRM connector
+ * @cfg: Configuration of the connector. A reference on it is taken at
+ *	 creation and released by a drmm action on device cleanup
  */
 struct vkms_connector {
 	struct drm_connector base;
+
+	struct vkms_config_connector *cfg;
 };
 
 /**
  * vkms_connector_init() - Initialize a connector
  * @vkmsdev: VKMS device containing the connector
+ * @connector_cfg: Connector's configuration
  *
  * Returns:
  * The connector or an error on failure.
  */
-struct vkms_connector *vkms_connector_init(struct vkms_device *vkmsdev);
+struct vkms_connector *vkms_connector_init(struct vkms_device *vkmsdev,
+					   struct vkms_config_connector *connector_cfg);
 
 /**
  * vkms_trigger_connector_hotplug() - Update the device's connectors status
diff --git a/drivers/gpu/drm/vkms/vkms_output.c b/drivers/gpu/drm/vkms/vkms_output.c
index 13e13f563e42..a2117a5f8fa8 100644
--- a/drivers/gpu/drm/vkms/vkms_output.c
+++ b/drivers/gpu/drm/vkms/vkms_output.c
@@ -100,7 +100,7 @@ int vkms_output_init(struct vkms_device *vkmsdev)
 			struct vkms_config_encoder *possible_encoder;
 			unsigned long idx = 0;
 
-			connector_cfg->connector = vkms_connector_init(vkmsdev);
+			connector_cfg->connector = vkms_connector_init(vkmsdev, connector_cfg);
 			if (IS_ERR(connector_cfg->connector)) {
 				DRM_ERROR("Failed to init connector\n");
 				return PTR_ERR(connector_cfg->connector);

-- 
2.56.0

