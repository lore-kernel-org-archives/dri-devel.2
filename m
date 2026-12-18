Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27EFC606A32E
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 18:30:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ikhvfyMT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E70131139AC;
	Fri, 18 Dec 2026 18:30:39 +0000 (UTC)
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E74AE11399F
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 18:30:19 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id B8D891A1B3C;
 Fri, 18 Dec 2026 18:30:18 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 854646044E;
 Fri, 18 Dec 2026 18:30:18 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 33A28103C1006; Fri, 18 Dec 2026 19:30:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797618616; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=RhzZv+fZ5uMdhd5otGsM900rSC3EEEGtsx3VJDMwUOo=;
 b=ikhvfyMT6WgaAJ9lnmgOD8bD5OakJaRpTlKVzQXtbMhhoDUhQWVkTVPQU3gLWzlHBI381x
 /WJPGtglD3Lct2EVNlnrHNYjS2+GVdkMjQyBHPBcdY5dqr/rJxaXx54V6PBPTAkQlOX7Ox
 4b8xMzmQhY3QNVrJOFoXu9q2zUoVLO5OZK33p8Yi0Lx2L1wIUVsbgbbiFQWs8ePWGyPWcV
 0mZKCGabv/IEqM5t6Iu/CD7ZsrMPhOr1wMn8rxw8N4xZw7+xa7tcYvyf6Rh/1fk8lnDJQ3
 ssLvkipMTw/Tn0itq/FBWdc/ELd8S/EukT0icN8F8xox9e4kUXbT2Zzt9X7W3Q==
From: Louis Chauvet <louis.chauvet@bootlin.com>
Date: Fri, 18 Dec 2026 19:28:04 +0100
Subject: [PATCH v8 15/42] drm/vkms: Introduce config for plane name
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-vkms-all-config-v8-15-009c1c59b71a@bootlin.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5726;
 i=louis.chauvet@bootlin.com; h=from:subject:message-id;
 bh=/WhCTY0XMW9wihtFGtL+hG4N4rYXihr2iU4dSmlCnEg=;
 b=owEBiQJ2/ZANAwAIASCtLsZbECziAcsmYgBrJXs3JFwJRNJiJX2JLa1Ess63eJYHzX2rw0mGz
 VlVEl/NgV6JAk8EAAEIADkWIQRPj7g/vng8MQxQWQQgrS7GWxAs4gUCayV7NxsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQIK0uxlsQLOJhqQ/9H8UkBqFcv1mZcoBk6sVCJAU+O/JwlOS
 JRFFcMy70CiLknC1fj1TnLHCTeXl/p39T1KTcTXBsHoPV6gPf0fOohQ6kRGK3xT3/MqytkSN1/n
 HonRTY/9zUyEhxFyq2EyIzQ108WfYI60mP1B+IC7Gmsi4a79pCtr5VM2U8KNz+EA8vSF5Bf+J2e
 YgVe7LZw78t9ZGipKh92nVL3M5MYGBK1JLIqYthRP726OwvWxETN9agY0l7FTQfaM40F5ItvZxw
 3GQqCEUyk3oNjuP2Gpuq/TnQAzClaXb8VHYGCzt+E6U1Tg8KGu5mPUjoYZNDJE3MOPyprhlAm15
 BRgEcF9owlcCMBGzogbUDVWlaOD+5g5bGDtx5ACTOmBCe1TKs7mxHPbTjUWkMLwblXKGbsusn+N
 JqMGutSiGp5JeeTvXpBLGQy4U79kRumdmYbFN8L2OWk4kAGPzra/o4zuV6WvfPzuOe9JBCm0/qW
 v+bmqCKjbPoaYrG+PtlrllRRdZ8O3Of9t9Yxw7aq5fc+XyTAvMJDY1K2Akt1fw1J8qsWq08AKjy
 9XA3QXSryVgRQ2MCnfAoyh3XFykA0LjtJSkwol9chRupewFPY32YHK0ksWHC0o/fWptPzodc18N
 Q68THj2FPiEnk/nMbxmVQepNc6zjb0izM795kbmBB6P3NciZFnuc=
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

As planes can have a name in DRM, prepare VKMS to configure it using
ConfigFS.

Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>
---
 drivers/gpu/drm/vkms/vkms_config.c | 37 ++++++++++++++++++++++++++++++++++++-
 drivers/gpu/drm/vkms/vkms_config.h | 23 +++++++++++++++++++++++
 drivers/gpu/drm/vkms/vkms_plane.c  |  9 +++++++--
 3 files changed, 66 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/vkms/vkms_config.c b/drivers/gpu/drm/vkms/vkms_config.c
index 84574bfef38d..f7ef79368f77 100644
--- a/drivers/gpu/drm/vkms/vkms_config.c
+++ b/drivers/gpu/drm/vkms/vkms_config.c
@@ -386,6 +386,9 @@ static int vkms_config_show(struct seq_file *m, void *data)
 			seq_puts(m, "plane:\n");
 			seq_printf(m, "\ttype=%s\n",
 				   drm_get_plane_type_name(vkms_config_plane_get_type(plane_cfg)));
+			seq_printf(m, "\tname=%s\n",
+				   vkms_config_plane_get_name(plane_cfg) ?
+				   vkms_config_plane_get_name(plane_cfg) : "(null)");
 		}
 
 		vkms_config_for_each_crtc(vkmsdev->config, crtc_cfg) {
@@ -431,25 +434,57 @@ struct vkms_config_plane __must_check *vkms_config_create_plane(struct vkms_conf
 	plane_cfg->config = config;
 	plane_cfg->default_pipeline = false;
 	vkms_config_plane_set_type(plane_cfg, DRM_PLANE_TYPE_OVERLAY);
+
+	ret = vkms_config_plane_set_name(plane_cfg, NULL, 0);
+	if (ret)
+		goto cleanup_plane_cfg;
+
 	xa_init_flags(&plane_cfg->possible_crtcs, XA_FLAGS_ALLOC);
 
 	list_add_tail_rcu(&plane_cfg->link, &config->planes);
 
 	return plane_cfg;
 
+cleanup_plane_cfg:
+	kfree(plane_cfg);
 fail:
 	return ERR_PTR(ret);
 }
 EXPORT_SYMBOL_IF_KUNIT(vkms_config_create_plane);
 
+static void vkms_config_plane_rcu_free(struct rcu_head *head)
+{
+	struct vkms_config_plane *plane_cfg =
+		container_of(head, struct vkms_config_plane, rcu);
+
+	kfree(plane_cfg->name);
+	kfree(plane_cfg);
+}
+
 void vkms_config_destroy_plane(struct vkms_config_plane *plane_cfg)
 {
 	xa_destroy(&plane_cfg->possible_crtcs);
 	list_del_rcu(&plane_cfg->link);
-	kfree_rcu(plane_cfg, rcu);
+	call_rcu(&plane_cfg->rcu, vkms_config_plane_rcu_free);
 }
 EXPORT_SYMBOL_IF_KUNIT(vkms_config_destroy_plane);
 
+int __must_check vkms_config_plane_set_name(struct vkms_config_plane *plane_cfg,
+					    const char *name, size_t name_len)
+{
+	char *new_name;
+
+	new_name = kmemdup_nul(name, name_len, GFP_KERNEL);
+	if (name && !new_name)
+		return -ENOMEM;
+
+	kfree(plane_cfg->name);
+	plane_cfg->name = new_name;
+
+	return 0;
+}
+EXPORT_SYMBOL_IF_KUNIT(vkms_config_plane_set_name);
+
 int __must_check vkms_config_plane_attach_crtc(struct vkms_config_plane *plane_cfg,
 					       struct vkms_config_crtc *crtc_cfg)
 {
diff --git a/drivers/gpu/drm/vkms/vkms_config.h b/drivers/gpu/drm/vkms/vkms_config.h
index 86e7bd6a268f..ca0deac09ca5 100644
--- a/drivers/gpu/drm/vkms/vkms_config.h
+++ b/drivers/gpu/drm/vkms/vkms_config.h
@@ -52,6 +52,7 @@ struct vkms_config {
  * @link: Link to the others planes in vkms_config
  * @rcu: RCU head for deferred freeing of this object
  * @config: The vkms_config this plane belongs to
+ * @name: Name of the plane
  * @type: Type of the plane. The creator of configuration needs to ensures that
  *        at least one primary plane is present.
  * @possible_crtcs: Array of CRTCs that can be used with this plane
@@ -65,6 +66,7 @@ struct vkms_config_plane {
 	struct rcu_head rcu;
 	struct vkms_config *config;
 
+	const char *name;
 	enum drm_plane_type type;
 	struct xarray possible_crtcs;
 	bool default_pipeline;
@@ -366,6 +368,27 @@ vkms_config_plane_set_default_pipeline(struct vkms_config_plane *plane_cfg,
 	plane_cfg->default_pipeline = default_pipeline;
 }
 
+/**
+ * vkms_config_plane_set_name() - Set the plane name
+ * @plane_cfg: Plane to set the name to
+ * @name: New plane name. The name is copied.
+ * @name_len: Lenght of the name
+ *
+ * Returns: -ENOMEM if the memory allocation failed, 0 in case of success
+ */
+int __must_check vkms_config_plane_set_name(struct vkms_config_plane *plane_cfg,
+					    const char *name, size_t name_len);
+
+/**
+ * vkms_config_plane_get_name - Get the plane name
+ * @plane_cfg: Plane to get the name from
+ */
+static inline const char *
+vkms_config_plane_get_name(const struct vkms_config_plane *plane_cfg)
+{
+	return plane_cfg->name;
+}
+
 /**
  * vkms_config_plane_attach_crtc - Attach a plane to a CRTC
  * @plane_cfg: Plane to attach
diff --git a/drivers/gpu/drm/vkms/vkms_plane.c b/drivers/gpu/drm/vkms/vkms_plane.c
index 737aa08413f0..69030c204206 100644
--- a/drivers/gpu/drm/vkms/vkms_plane.c
+++ b/drivers/gpu/drm/vkms/vkms_plane.c
@@ -1,6 +1,5 @@
 // SPDX-License-Identifier: GPL-2.0+
 
-#include "vkms_config.h"
 #include <linux/iosys-map.h>
 
 #include <drm/drm_atomic.h>
@@ -12,6 +11,7 @@
 #include <drm/drm_gem_framebuffer_helper.h>
 #include <drm/drm_print.h>
 
+#include "vkms_config.h"
 #include "vkms_drv.h"
 #include "vkms_formats.h"
 
@@ -263,11 +263,16 @@ struct vkms_plane *vkms_plane_init(struct vkms_device *vkmsdev,
 	struct drm_device *dev = &vkmsdev->drm;
 	struct vkms_plane *plane;
 
+	/*
+	 * Keep the default "plane-%d" name from the DRM core when no name is
+	 * configured, instead of passing a NULL string to "%s".
+	 */
 	plane = drmm_universal_plane_alloc(dev, struct vkms_plane, base, 0,
 					   &vkms_plane_funcs,
 					   vkms_formats, ARRAY_SIZE(vkms_formats),
 					   NULL, vkms_config_plane_get_type(plane_cfg),
-					   NULL);
+					   vkms_config_plane_get_name(plane_cfg) ? "%s" : NULL,
+					   vkms_config_plane_get_name(plane_cfg));
 	if (IS_ERR(plane))
 		return plane;
 

-- 
2.56.0

