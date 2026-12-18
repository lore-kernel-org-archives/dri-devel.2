Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87E78606A33B
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 18:33:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=YEyzc0Pw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C03511139C8;
	Fri, 18 Dec 2026 18:33:06 +0000 (UTC)
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 88DA61139CA
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 18:33:00 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 52903C01332;
 Fri, 18 Dec 2026 18:33:17 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 3904A6044E;
 Fri, 18 Dec 2026 18:32:59 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 3EC53103C1AEC; Fri, 18 Dec 2026 19:32:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797618777; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=IjbAjAqRi++N85DHf+4zva3LL1x2fEkc/9DRuotRjvc=;
 b=YEyzc0Pwf9vuFYY/G2YwEYTmFQRw0/hZMsVbO8DpC/zmVmaQkjbFOxZSdmHx5orB9kN4y2
 L/8mjqlnbsu55BzC9ZokJTXqW455NRYt/5Kj2/I+gEhZQHjOH+ZZWLW0RxJaWnxz+1lcmm
 dFjFpIuho/b0cPbkyF7NSirMVBo3dRqPA7WYyz3GuOOYEU5dhNO8+hR39siYSuh0PbQUC/
 1GgoMLtNYblnb0n/J8JXQtQQYUJU7Aeel1zurl4ATz6p9YXj84hzAzLq+5pI8e6P0SY3Zx
 wmW32l267LhpT12Hl/ReMLQdeKGgwWu7Q+TViPjHInGXAsBUsDhrbvq8r3XUkg==
From: Louis Chauvet <louis.chauvet@bootlin.com>
Date: Fri, 18 Dec 2026 19:28:27 +0100
Subject: [PATCH v8 38/42] drm/connector: Add a way to detach encoders
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-vkms-all-config-v8-38-009c1c59b71a@bootlin.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3681;
 i=louis.chauvet@bootlin.com; h=from:subject:message-id;
 bh=1V2nntdtxDknXdEiHmgcVf35W0flYRB4QW2p2857XgI=;
 b=owEBiQJ2/ZANAwAIASCtLsZbECziAcsmYgBrJXs6wg6le8YSphWTEV5JRXKkycyu84yWhT0ry
 eGxPHT5gYeJAk8EAAEIADkWIQRPj7g/vng8MQxQWQQgrS7GWxAs4gUCayV7OhsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQIK0uxlsQLOKoexAAsrzfXFkWAYCTYqargCZY9LNCRFwtCTx
 8m1o43VjNEFVoTyJyMhx/Cpp83YheHjznVIYymsF+VPoltPl6CqnxX0SlONK7DoLxqID1uQewYI
 c9oJ/TX/lAiKf8xAX9jnUVevfbzpQc5Pa5JIPMcyY7D7RYvzRvIvOLs4u/rVMqUt0v1u2fnw51G
 1X1FHYyQYgZAJOnC7XjNw6gKjzc1/kaHCd7QsfNd2rFijppXCHlLrQ1TbDV+2WqkmZxuXnD6pGx
 9zN2u9JsfcdQJ+KH1Hhikclh/upLQwK+rNaZSqGtGZ/nZE5i+uD8v0PvFJl/H5d3JUGytEiH6r/
 M1y99jIIXDVlsBXv0SxvTU5M5vo245fcUcjgS+wMgp3utq3KG7x/3GiBG+88ovoqnlf6WdKBngF
 2ditU9Z3R2qYoF+uhHVtk2wX3UPPg7/qcnKvhwViDLhalRPZNYz58FPMkOrHbumLecvx0O4RLy/
 0eCGO8aUhJ6/eFMHFPqWJjwaRsqcbN+9Rws1X365dKU/jdKWV3gX9KRbkMDS6TYP0PTPt+k2a5A
 AVaOYcm9aSFr3Dn2Th1ax/96pq8m1v4A0Afn4aDVa28gGLxfGI2YIxFVwDmBjBirVVTGsnGEDWc
 M56lJ5odjSUTNJyCfST9UfgNTxH1jw54gpAm1ghSWF3iYil8cD1g=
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

As vkms can fully configure dynamic connectors at runtime, add a clean way
to detach encoder from a connector.

Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>
---
 drivers/gpu/drm/drm_connector.c | 45 +++++++++++++++++++++++++++++++++++++++++
 include/drm/drm_connector.h     |  2 ++
 2 files changed, 47 insertions(+)

diff --git a/drivers/gpu/drm/drm_connector.c b/drivers/gpu/drm/drm_connector.c
index 8a0967f3daf6..e6598c8b9e1d 100644
--- a/drivers/gpu/drm/drm_connector.c
+++ b/drivers/gpu/drm/drm_connector.c
@@ -811,6 +811,13 @@ EXPORT_SYMBOL(drm_connector_attach_edid_property);
  * restrictions between encoders and crtcs are exposed to userspace through the
  * possible_clones and possible_crtcs bitmasks.
  *
+ * When called at runtime, i.e. after the device has been registered and can
+ * race with a modeset, the caller must hold dev->mode_config.mutex: the
+ * WARN_ON below reads connector->encoder, which the atomic commit path writes
+ * under that lock (drm_atomic_helper_update_legacy_modeset_state()). Calls
+ * made during device initialization, before the device is registered, need no
+ * lock as no modeset can be in flight.
+ *
  * Returns:
  * Zero on success, negative errno on failure.
  */
@@ -837,6 +844,44 @@ int drm_connector_attach_encoder(struct drm_connector *connector,
 }
 EXPORT_SYMBOL(drm_connector_attach_encoder);
 
+/**
+ * drm_connector_detach_encoder - detach an encoder from a connector
+ * @connector: connector to detach
+ * @encoder: encoder to detach @connector from
+ *
+ * If @encoder is the encoder currently bound to @connector (connector->encoder,
+ * set by the atomic commit path), the binding is cleared as well, so that a
+ * later drm_connector_attach_encoder() does not hit the WARN_ON there.
+ *
+ * The caller must hold dev->mode_config.mutex when calling this at runtime:
+ * connector->encoder and connector->possible_encoders are also accessed by the
+ * atomic commit path under that lock
+ * (drm_atomic_helper_update_legacy_modeset_state()). Calling this during
+ * device initialization, before the device is registered, requires no lock as
+ * no modeset can be in flight.
+ *
+ * Returns:
+ * Zero on success, negative errno on failure.
+ */
+int drm_connector_detach_encoder(struct drm_connector *connector,
+				 struct drm_encoder *encoder)
+{
+	connector->possible_encoders &= ~drm_encoder_mask(encoder);
+
+	/*
+	 * The caller must hold dev->mode_config.mutex (or run before the
+	 * device is registered, when no modeset can be in flight):
+	 * connector->encoder is written by the atomic path under the same
+	 * lock (drm_atomic_helper_update_legacy_modeset_state()), so these
+	 * plain accesses are serialized against it.
+	 */
+	if (connector->encoder == encoder)
+		connector->encoder = NULL;
+
+	return 0;
+}
+EXPORT_SYMBOL(drm_connector_detach_encoder);
+
 /**
  * drm_connector_has_possible_encoder - check if the connector and encoder are
  * associated with each other
diff --git a/include/drm/drm_connector.h b/include/drm/drm_connector.h
index 753e082ce6a5..fdc5da33cc28 100644
--- a/include/drm/drm_connector.h
+++ b/include/drm/drm_connector.h
@@ -2856,6 +2856,8 @@ int drm_connector_dynamic_register(struct drm_connector *connector);
 void drm_connector_unregister(struct drm_connector *connector);
 int drm_connector_attach_encoder(struct drm_connector *connector,
 				      struct drm_encoder *encoder);
+int drm_connector_detach_encoder(struct drm_connector *connector,
+				 struct drm_encoder *encoder);
 
 void drm_connector_cleanup(struct drm_connector *connector);
 

-- 
2.56.0

