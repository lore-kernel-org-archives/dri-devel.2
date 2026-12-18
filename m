Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EA0F606A33C
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 18:32:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=OJc86i34
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 472D51139BD;
	Fri, 18 Dec 2026 18:32:14 +0000 (UTC)
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2216110E766
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 18:32:07 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id DF21F4E41A2C;
 Fri, 18 Dec 2026 18:32:05 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id AF3966044E;
 Fri, 18 Dec 2026 18:32:05 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 2E517103C1455; Fri, 18 Dec 2026 19:31:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797618723; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=Y9Dx5lNPHotH5LjF0iP4Md9yeou4APIyk1TFXAMsMFU=;
 b=OJc86i34GWLyZ6qjX7ZqbjB8ZnMg4eeuuuK5hY+Ms73V7FvZT707pQf3kePjngz9+0hlaW
 +ZmRQtvBSIPJCE0dKqY1wvipGqcFEYdMJBRjHymwUzmKNURT1ifZSwO2epHoYIIGKdEKZy
 mD3lyhhhhriCkDVEqv8t2CksLv475Z8RedDdr//ZJlnazNifD7aL+4bbkxs6YWps0/6ZJi
 T23LNlsoDBBCqIMqhnjEzSfWajcWLcJgADBwmCs37NTFZ8UKIJ8gtxtfLtp1uGKq4scgvg
 u1gDiRYgMV2URey42htPlbLPrUQUBAvtvNl+R9gEUSaRlrIgGzVON9TC6gcvkw==
From: Louis Chauvet <louis.chauvet@bootlin.com>
Date: Fri, 18 Dec 2026 19:28:20 +0100
Subject: [PATCH v8 31/42] drm/vkms: Rename vkms_connector_init to
 vkms_connector_init_static
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-vkms-all-config-v8-31-009c1c59b71a@bootlin.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2848;
 i=louis.chauvet@bootlin.com; h=from:subject:message-id;
 bh=0lLngUjkkUPc2SUlh8Bkjxc0gnQ4iZ8mk09IsDW1wNI=;
 b=owEBiQJ2/ZANAwAIASCtLsZbECziAcsmYgBrJXs5rcimxfXIx89KbN41oaJlTWyz4g6QodZzg
 L9thll29paJAk8EAAEIADkWIQRPj7g/vng8MQxQWQQgrS7GWxAs4gUCayV7ORsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQIK0uxlsQLOLRQg//VKumoNOC/GdrxbyUofA6e4hxKHLCOf7
 4AMrx8LyuwLGeJmtIyPKSEj9gwR4QXRnP0lAjkOcEkIhlhIB4muTDMmdQ5NQTkjcgm97dF37OVf
 IMxQdb5FyhnDux44K79B8BHbrznEKoJe3gYLnrOqWF03Tp+mu4joizLhKoL/JVX1CjSmXDwRM33
 J5DbBHHJYsWNxAWEzut01RM0Sc/G/Ib4y6V3/ClvLyYejusQNDoWuiW9XUpCIZTA6dHGzvZKDaN
 oGRlemNmo85gAPY2KxwScrrZdwc/h0Dzz/AEp2La0orklQ6IQoQPzfziVtGNyA6EFuQZGhuhFUS
 KSwbqrrODpcrPbxiT7nOEHfsg3Ahf+xOOoHCdeEI8v6DaoCQggpgRDdYNsxGn1m37t0F0mbY33/
 yVcNaMPK+Zlz48gPYPeFPkN4rfyXorjvCLyF3lrTbIw5297yjRz9uHHYVyX5SIDK4uqsvpLJ8GR
 g/sbExXrJ5w21t3D8GjrS5Rnrp2XXioH0UvB/y//WiYeAW3nYGNZcR2Jctq22rj2V40ZP1/SfU7
 GgxUU0VlomEMwy8s7pMiZfgzBYjJqAntfvWbR6EPoCgIIqAO9sqPFNfmjE3AbtNnnhiz+iO65hn
 CPq8gVGI1FNGAbL3ClsC69ffgtYLWghS8+V5uqTLKFglTCYeezL8=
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

With the introduction of dynamic connectors we will have two way of
initializing a VKMS connector. Rename the current function to clarify
the case.

Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
Reviewed-by: Oarora Etimis <oaroraetimis@gmail.com>
Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>
---
 drivers/gpu/drm/vkms/vkms_connector.c | 5 ++---
 drivers/gpu/drm/vkms/vkms_connector.h | 6 +++---
 drivers/gpu/drm/vkms/vkms_output.c    | 2 +-
 3 files changed, 6 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/vkms/vkms_connector.c b/drivers/gpu/drm/vkms/vkms_connector.c
index 84c49915ed44..7264ca84f910 100644
--- a/drivers/gpu/drm/vkms/vkms_connector.c
+++ b/drivers/gpu/drm/vkms/vkms_connector.c
@@ -76,9 +76,8 @@ static void vkms_connector_static_cfg_release(struct drm_device *dev, void *res)
 	vkms_config_connector_put(connector->cfg);
 }
 
-
-struct vkms_connector *vkms_connector_init(struct vkms_device *vkmsdev,
-					   struct vkms_config_connector *connector_cfg)
+struct vkms_connector *vkms_connector_init_static(struct vkms_device *vkmsdev,
+						  struct vkms_config_connector *connector_cfg)
 {
 	struct drm_device *dev = &vkmsdev->drm;
 	struct vkms_connector *connector;
diff --git a/drivers/gpu/drm/vkms/vkms_connector.h b/drivers/gpu/drm/vkms/vkms_connector.h
index 89d7f3a15d6e..61a8dd55d7f7 100644
--- a/drivers/gpu/drm/vkms/vkms_connector.h
+++ b/drivers/gpu/drm/vkms/vkms_connector.h
@@ -23,15 +23,15 @@ struct vkms_connector {
 };
 
 /**
- * vkms_connector_init() - Initialize a connector
+ * vkms_connector_init_static() - Initialize a connector
  * @vkmsdev: VKMS device containing the connector
  * @connector_cfg: Connector's configuration
  *
  * Returns:
  * The connector or an error on failure.
  */
-struct vkms_connector *vkms_connector_init(struct vkms_device *vkmsdev,
-					   struct vkms_config_connector *connector_cfg);
+struct vkms_connector *vkms_connector_init_static(struct vkms_device *vkmsdev,
+						  struct vkms_config_connector *connector_cfg);
 
 /**
  * vkms_trigger_connector_hotplug() - Update the device's connectors status
diff --git a/drivers/gpu/drm/vkms/vkms_output.c b/drivers/gpu/drm/vkms/vkms_output.c
index a2117a5f8fa8..7dd06d8cb2ed 100644
--- a/drivers/gpu/drm/vkms/vkms_output.c
+++ b/drivers/gpu/drm/vkms/vkms_output.c
@@ -100,7 +100,7 @@ int vkms_output_init(struct vkms_device *vkmsdev)
 			struct vkms_config_encoder *possible_encoder;
 			unsigned long idx = 0;
 
-			connector_cfg->connector = vkms_connector_init(vkmsdev, connector_cfg);
+			connector_cfg->connector = vkms_connector_init_static(vkmsdev, connector_cfg);
 			if (IS_ERR(connector_cfg->connector)) {
 				DRM_ERROR("Failed to init connector\n");
 				return PTR_ERR(connector_cfg->connector);

-- 
2.56.0

