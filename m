Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7096F606A333
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 18:28:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=DJ/kIGiz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CB9C3113984;
	Fri, 18 Dec 2026 18:28:53 +0000 (UTC)
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 72C11113991
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 18:28:47 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 352B94E41A26;
 Fri, 18 Dec 2026 18:28:46 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 02B1F6044E;
 Fri, 18 Dec 2026 18:28:46 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 50E14103C1945; Fri, 18 Dec 2026 19:28:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797618523; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=6eJSj6sEkQ4K6u4sbkTlit+OEk8h+tarULigwmyoEfM=;
 b=DJ/kIGizxylsK+4iQe5xiAxCyhQ+ks1a1pTcI9PyjWg37+C/aD+pINmoXghpKkZFo6+9ey
 N8vporvfhfrXbIGn5LA8qsftQ4QMIrPIh8cpwDoAZk98tiI5C/5bKJvJC5qrI21twer+93
 GDzPU2O3zT1vWHIMj5nYSyUTKat+Ku9XRQfTtsNrW8xL18eYDLJGbSKupNjRUeG3YRZ69a
 vjQT19pH8nPQtVs2sso5S2Mp0tlqT1ss5vJx7zJlBOYp5VYc2pGqYTkO8Qr1v+BqAHNL6p
 txxDQK4r9MqcuTqJty7GZttukyPn5EekVUUQ9BbU9cXsmjtZiJebpOVsxsWYpQ==
From: Louis Chauvet <louis.chauvet@bootlin.com>
Date: Fri, 18 Dec 2026 19:27:52 +0100
Subject: [PATCH v8 03/42] drm/vkms: Protect configurations lists under RCU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-vkms-all-config-v8-3-009c1c59b71a@bootlin.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=38192;
 i=louis.chauvet@bootlin.com; h=from:subject:message-id;
 bh=a3H7YIaCLBIq74tdYIzoGjRElvdAuUoKnExFmwCiOys=;
 b=owEBiQJ2/ZANAwAIASCtLsZbECziAcsmYgBrJXs1/021J7qsj/i+peqWr+5R865gDEQch9jWn
 hyvg9sZfbGJAk8EAAEIADkWIQRPj7g/vng8MQxQWQQgrS7GWxAs4gUCayV7NRsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQIK0uxlsQLOJO3Q/+KAeLRr/YU7aKLkKORFGRIppw2ldoaHI
 y97plpDKd4XBKvIs70n+q68F+PRzQWPXdeEFFVrzVs86A1CJWzYZUkekPVGinTIui/r6o+UPyVi
 uu9NWBgHvB+mJXhid9Y6mK3eZZj6gg4RPzzBuYcUoENH54Et2PIV5iC3Ycgvr+oXh2us/55sKEq
 pHKfuMaQ+QF/NvAF36Hx73U35NN1WzbpkD6RDbPf10T96GU9t/CJjZUEuNCODKs2brn0crHNhhZ
 98u2BzboYP4cdQ36HkB0TU24dVEvJNdMSS1HzmpWutLiZ+DBihoCYAN9MbuVaEsT+vcseNuExmu
 Ahw9hpjICVjCvvpx6MDlOiukTOExqw1F2B70uTtZERnbMab5FSqUUdGlFSa4aqHRsqwLzDqmr2p
 wSKC7UGBHARQxVkOLpoTfRf3FoKw7PS5x3H3RyVF5B51BPc6bPxvYe/+vcc4RWpxDkUujooBAVJ
 1CADJOGqftYHmHXmh+rXpAKaPlZPXvy8GaWJUajOKWPHTYk4Owg3uPrrQjbeQH8AMncXVrmn6VV
 Q3rcqn5NPh9ajc1105NgzlnEigvmlrp/RusGQyftsnxc0kUeYTTEJBegwtQxSqFQEStjD9TPCTu
 QK92hu3aE4fRJwjTWzkj2fIwpVPQumGQNSUvsBo6TB3cLxNaI8lY=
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

Add protection on the configuration lists to avoid concurrency issues
(use-after-free, invalid pointers) between the configfs store/rmdir
callbacks and the debugfs config dump readers.

Fixes: 64229b846a7e ("drm/vkms: Allow to attach connectors and encoders via configfs")

Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>
---
 drivers/gpu/drm/vkms/tests/vkms_config_test.c | 423 ++++++++++++++++----------
 drivers/gpu/drm/vkms/vkms_config.c            |  80 ++---
 drivers/gpu/drm/vkms/vkms_config.h            |  21 +-
 drivers/gpu/drm/vkms/vkms_connector.c         |   6 +-
 drivers/gpu/drm/vkms/vkms_drv.c               |   1 +
 5 files changed, 329 insertions(+), 202 deletions(-)

diff --git a/drivers/gpu/drm/vkms/tests/vkms_config_test.c b/drivers/gpu/drm/vkms/tests/vkms_config_test.c
index 1e4ea1863420..5229d653f5fa 100644
--- a/drivers/gpu/drm/vkms/tests/vkms_config_test.c
+++ b/drivers/gpu/drm/vkms/tests/vkms_config_test.c
@@ -1,6 +1,8 @@
 // SPDX-License-Identifier: GPL-2.0+
 
 #include <kunit/test.h>
+#include <linux/cleanup.h>
+#include <linux/rcupdate.h>
 
 #include "../vkms_config.h"
 
@@ -11,8 +13,10 @@ static size_t vkms_config_get_num_planes(struct vkms_config *config)
 	struct vkms_config_plane *plane_cfg;
 	size_t count = 0;
 
-	vkms_config_for_each_plane(config, plane_cfg)
-		count++;
+	scoped_guard(rcu) {
+		vkms_config_for_each_plane(config, plane_cfg)
+			count++;
+	}
 
 	return count;
 }
@@ -22,8 +26,10 @@ static size_t vkms_config_get_num_encoders(struct vkms_config *config)
 	struct vkms_config_encoder *encoder_cfg;
 	size_t count = 0;
 
-	vkms_config_for_each_encoder(config, encoder_cfg)
-		count++;
+	scoped_guard(rcu) {
+		vkms_config_for_each_encoder(config, encoder_cfg)
+			count++;
+	}
 
 	return count;
 }
@@ -33,8 +39,10 @@ static size_t vkms_config_get_num_connectors(struct vkms_config *config)
 	struct vkms_config_connector *connector_cfg;
 	size_t count = 0;
 
-	vkms_config_for_each_connector(config, connector_cfg)
-		count++;
+	scoped_guard(rcu) {
+		vkms_config_for_each_connector(config, connector_cfg)
+			count++;
+	}
 
 	return count;
 }
@@ -43,8 +51,10 @@ static struct vkms_config_plane *get_first_plane(struct vkms_config *config)
 {
 	struct vkms_config_plane *plane_cfg;
 
-	vkms_config_for_each_plane(config, plane_cfg)
-		return plane_cfg;
+	scoped_guard(rcu) {
+		vkms_config_for_each_plane(config, plane_cfg)
+			return plane_cfg;
+	}
 
 	return NULL;
 }
@@ -53,8 +63,10 @@ static struct vkms_config_crtc *get_first_crtc(struct vkms_config *config)
 {
 	struct vkms_config_crtc *crtc_cfg;
 
-	vkms_config_for_each_crtc(config, crtc_cfg)
-		return crtc_cfg;
+	scoped_guard(rcu) {
+		vkms_config_for_each_crtc(config, crtc_cfg)
+			return crtc_cfg;
+	}
 
 	return NULL;
 }
@@ -63,8 +75,10 @@ static struct vkms_config_encoder *get_first_encoder(struct vkms_config *config)
 {
 	struct vkms_config_encoder *encoder_cfg;
 
-	vkms_config_for_each_encoder(config, encoder_cfg)
-		return encoder_cfg;
+	scoped_guard(rcu) {
+		vkms_config_for_each_encoder(config, encoder_cfg)
+			return encoder_cfg;
+	}
 
 	return NULL;
 }
@@ -73,8 +87,10 @@ static struct vkms_config_connector *get_first_connector(struct vkms_config *con
 {
 	struct vkms_config_connector *connector_cfg;
 
-	vkms_config_for_each_connector(config, connector_cfg)
-		return connector_cfg;
+	scoped_guard(rcu) {
+		vkms_config_for_each_connector(config, connector_cfg)
+			return connector_cfg;
+	}
 
 	return NULL;
 }
@@ -103,7 +119,9 @@ static void vkms_config_test_empty_config(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, vkms_config_get_num_encoders(config), 0);
 	KUNIT_EXPECT_EQ(test, vkms_config_get_num_connectors(config), 0);
 
-	KUNIT_EXPECT_FALSE(test, vkms_config_is_valid(config));
+	scoped_guard(rcu) {
+		KUNIT_EXPECT_FALSE(test, vkms_config_is_valid(config));
+	}
 
 	vkms_config_destroy(config);
 }
@@ -146,22 +164,24 @@ static void vkms_config_test_default_config(struct kunit *test)
 	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, config);
 
 	/* Planes */
-	vkms_config_for_each_plane(config, plane_cfg) {
-		KUNIT_EXPECT_EQ(test,
-				vkms_config_plane_get_default_pipeline(plane_cfg),
-				params->enable_plane_pipeline);
-		switch (vkms_config_plane_get_type(plane_cfg)) {
-		case DRM_PLANE_TYPE_PRIMARY:
-			n_primaries++;
-			break;
-		case DRM_PLANE_TYPE_CURSOR:
-			n_cursors++;
-			break;
-		case DRM_PLANE_TYPE_OVERLAY:
-			n_overlays++;
-			break;
-		default:
-			KUNIT_FAIL_AND_ABORT(test, "Unknown plane type");
+	scoped_guard(rcu) {
+		vkms_config_for_each_plane(config, plane_cfg) {
+			KUNIT_EXPECT_EQ(test,
+					vkms_config_plane_get_default_pipeline(plane_cfg),
+					params->enable_plane_pipeline);
+			switch (vkms_config_plane_get_type(plane_cfg)) {
+			case DRM_PLANE_TYPE_PRIMARY:
+				n_primaries++;
+				break;
+			case DRM_PLANE_TYPE_CURSOR:
+				n_cursors++;
+				break;
+			case DRM_PLANE_TYPE_OVERLAY:
+				n_overlays++;
+				break;
+			default:
+				KUNIT_FAIL_AND_ABORT(test, "Unknown plane type");
+			}
 		}
 	}
 	KUNIT_EXPECT_EQ(test, n_primaries, 1);
@@ -175,16 +195,18 @@ static void vkms_config_test_default_config(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, vkms_config_crtc_get_writeback(crtc_cfg),
 			params->enable_writeback);
 
-	vkms_config_for_each_plane(config, plane_cfg) {
-		struct vkms_config_crtc *possible_crtc;
-		int n_possible_crtcs = 0;
-		unsigned long idx = 0;
-
-		vkms_config_plane_for_each_possible_crtc(plane_cfg, idx, possible_crtc) {
-			KUNIT_EXPECT_PTR_EQ(test, crtc_cfg, possible_crtc);
-			n_possible_crtcs++;
+	scoped_guard(rcu) {
+		vkms_config_for_each_plane(config, plane_cfg) {
+			struct vkms_config_crtc *possible_crtc;
+			int n_possible_crtcs = 0;
+			unsigned long idx = 0;
+
+			vkms_config_plane_for_each_possible_crtc(plane_cfg, idx, possible_crtc) {
+				KUNIT_EXPECT_PTR_EQ(test, crtc_cfg, possible_crtc);
+				n_possible_crtcs++;
+			}
+			KUNIT_EXPECT_EQ(test, n_possible_crtcs, 1);
 		}
-		KUNIT_EXPECT_EQ(test, n_possible_crtcs, 1);
 	}
 
 	/* Encoders */
@@ -193,7 +215,9 @@ static void vkms_config_test_default_config(struct kunit *test)
 	/* Connectors */
 	KUNIT_EXPECT_EQ(test, vkms_config_get_num_connectors(config), 1);
 
-	KUNIT_EXPECT_TRUE(test, vkms_config_is_valid(config));
+	scoped_guard(rcu) {
+		KUNIT_EXPECT_TRUE(test, vkms_config_is_valid(config));
+	}
 
 	vkms_config_destroy(config);
 }
@@ -208,35 +232,43 @@ static void vkms_config_test_get_planes(struct kunit *test)
 	config = vkms_config_create("test");
 	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, config);
 
-	vkms_config_for_each_plane(config, plane_cfg)
-		n_planes++;
+	scoped_guard(rcu) {
+		vkms_config_for_each_plane(config, plane_cfg)
+			n_planes++;
+	}
 	KUNIT_ASSERT_EQ(test, n_planes, 0);
 
 	plane_cfg1 = vkms_config_create_plane(config);
 	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, plane_cfg1);
-	vkms_config_for_each_plane(config, plane_cfg) {
-		n_planes++;
-		if (plane_cfg != plane_cfg1)
-			KUNIT_FAIL(test, "Unexpected plane");
+	scoped_guard(rcu) {
+		vkms_config_for_each_plane(config, plane_cfg) {
+			n_planes++;
+			if (plane_cfg != plane_cfg1)
+				KUNIT_FAIL(test, "Unexpected plane");
+		}
 	}
 	KUNIT_ASSERT_EQ(test, n_planes, 1);
 	n_planes = 0;
 
 	plane_cfg2 = vkms_config_create_plane(config);
 	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, plane_cfg2);
-	vkms_config_for_each_plane(config, plane_cfg) {
-		n_planes++;
-		if (plane_cfg != plane_cfg1 && plane_cfg != plane_cfg2)
-			KUNIT_FAIL(test, "Unexpected plane");
+	scoped_guard(rcu) {
+		vkms_config_for_each_plane(config, plane_cfg) {
+			n_planes++;
+			if (plane_cfg != plane_cfg1 && plane_cfg != plane_cfg2)
+				KUNIT_FAIL(test, "Unexpected plane");
+		}
 	}
 	KUNIT_ASSERT_EQ(test, n_planes, 2);
 	n_planes = 0;
 
 	vkms_config_destroy_plane(plane_cfg1);
-	vkms_config_for_each_plane(config, plane_cfg) {
-		n_planes++;
-		if (plane_cfg != plane_cfg2)
-			KUNIT_FAIL(test, "Unexpected plane");
+	scoped_guard(rcu) {
+		vkms_config_for_each_plane(config, plane_cfg) {
+			n_planes++;
+			if (plane_cfg != plane_cfg2)
+				KUNIT_FAIL(test, "Unexpected plane");
+		}
 	}
 	KUNIT_ASSERT_EQ(test, n_planes, 1);
 
@@ -253,30 +285,39 @@ static void vkms_config_test_get_crtcs(struct kunit *test)
 	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, config);
 
 	KUNIT_ASSERT_EQ(test, vkms_config_get_num_crtcs(config), 0);
-	vkms_config_for_each_crtc(config, crtc_cfg)
-		KUNIT_FAIL(test, "Unexpected CRTC");
+	scoped_guard(rcu) {
+		vkms_config_for_each_crtc(config, crtc_cfg)
+			KUNIT_FAIL(test, "Unexpected CRTC");
+	}
 
 	crtc_cfg1 = vkms_config_create_crtc(config);
 	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, crtc_cfg1);
 	KUNIT_ASSERT_EQ(test, vkms_config_get_num_crtcs(config), 1);
-	vkms_config_for_each_crtc(config, crtc_cfg) {
-		if (crtc_cfg != crtc_cfg1)
-			KUNIT_FAIL(test, "Unexpected CRTC");
+	scoped_guard(rcu) {
+		vkms_config_for_each_crtc(config, crtc_cfg) {
+			if (crtc_cfg != crtc_cfg1)
+				KUNIT_FAIL(test, "Unexpected CRTC");
+		}
 	}
 
 	crtc_cfg2 = vkms_config_create_crtc(config);
 	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, crtc_cfg2);
 	KUNIT_ASSERT_EQ(test, vkms_config_get_num_crtcs(config), 2);
-	vkms_config_for_each_crtc(config, crtc_cfg) {
-		if (crtc_cfg != crtc_cfg1 && crtc_cfg != crtc_cfg2)
-			KUNIT_FAIL(test, "Unexpected CRTC");
+	scoped_guard(rcu) {
+		vkms_config_for_each_crtc(config, crtc_cfg) {
+			if (crtc_cfg != crtc_cfg1 && crtc_cfg != crtc_cfg2)
+				KUNIT_FAIL(test, "Unexpected CRTC");
+		}
 	}
 
-	vkms_config_destroy_crtc(config, crtc_cfg2);
+	scoped_guard(mutex, &config->lock)
+		vkms_config_destroy_crtc(config, crtc_cfg2);
 	KUNIT_ASSERT_EQ(test, vkms_config_get_num_crtcs(config), 1);
-	vkms_config_for_each_crtc(config, crtc_cfg) {
-		if (crtc_cfg != crtc_cfg1)
-			KUNIT_FAIL(test, "Unexpected CRTC");
+	scoped_guard(rcu) {
+		vkms_config_for_each_crtc(config, crtc_cfg) {
+			if (crtc_cfg != crtc_cfg1)
+				KUNIT_FAIL(test, "Unexpected CRTC");
+		}
 	}
 
 	vkms_config_destroy(config);
@@ -292,35 +333,44 @@ static void vkms_config_test_get_encoders(struct kunit *test)
 	config = vkms_config_create("test");
 	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, config);
 
-	vkms_config_for_each_encoder(config, encoder_cfg)
-		n_encoders++;
+	scoped_guard(rcu) {
+		vkms_config_for_each_encoder(config, encoder_cfg)
+			n_encoders++;
+	}
 	KUNIT_ASSERT_EQ(test, n_encoders, 0);
 
 	encoder_cfg1 = vkms_config_create_encoder(config);
 	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, encoder_cfg1);
-	vkms_config_for_each_encoder(config, encoder_cfg) {
-		n_encoders++;
-		if (encoder_cfg != encoder_cfg1)
-			KUNIT_FAIL(test, "Unexpected encoder");
+	scoped_guard(rcu) {
+		vkms_config_for_each_encoder(config, encoder_cfg) {
+			n_encoders++;
+			if (encoder_cfg != encoder_cfg1)
+				KUNIT_FAIL(test, "Unexpected encoder");
+		}
 	}
 	KUNIT_ASSERT_EQ(test, n_encoders, 1);
 	n_encoders = 0;
 
 	encoder_cfg2 = vkms_config_create_encoder(config);
 	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, encoder_cfg2);
-	vkms_config_for_each_encoder(config, encoder_cfg) {
-		n_encoders++;
-		if (encoder_cfg != encoder_cfg1 && encoder_cfg != encoder_cfg2)
-			KUNIT_FAIL(test, "Unexpected encoder");
+	scoped_guard(rcu) {
+		vkms_config_for_each_encoder(config, encoder_cfg) {
+			n_encoders++;
+			if (encoder_cfg != encoder_cfg1 && encoder_cfg != encoder_cfg2)
+				KUNIT_FAIL(test, "Unexpected encoder");
+		}
 	}
 	KUNIT_ASSERT_EQ(test, n_encoders, 2);
 	n_encoders = 0;
 
-	vkms_config_destroy_encoder(config, encoder_cfg2);
-	vkms_config_for_each_encoder(config, encoder_cfg) {
-		n_encoders++;
-		if (encoder_cfg != encoder_cfg1)
-			KUNIT_FAIL(test, "Unexpected encoder");
+	scoped_guard(mutex, &config->lock)
+		vkms_config_destroy_encoder(config, encoder_cfg2);
+	scoped_guard(rcu) {
+		vkms_config_for_each_encoder(config, encoder_cfg) {
+			n_encoders++;
+			if (encoder_cfg != encoder_cfg1)
+				KUNIT_FAIL(test, "Unexpected encoder");
+		}
 	}
 	KUNIT_ASSERT_EQ(test, n_encoders, 1);
 	n_encoders = 0;
@@ -338,36 +388,44 @@ static void vkms_config_test_get_connectors(struct kunit *test)
 	config = vkms_config_create("test");
 	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, config);
 
-	vkms_config_for_each_connector(config, connector_cfg)
-		n_connectors++;
+	scoped_guard(rcu) {
+		vkms_config_for_each_connector(config, connector_cfg)
+			n_connectors++;
+	}
 	KUNIT_ASSERT_EQ(test, n_connectors, 0);
 
 	connector_cfg1 = vkms_config_create_connector(config);
 	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, connector_cfg1);
-	vkms_config_for_each_connector(config, connector_cfg) {
-		n_connectors++;
-		if (connector_cfg != connector_cfg1)
-			KUNIT_FAIL(test, "Unexpected connector");
+	scoped_guard(rcu) {
+		vkms_config_for_each_connector(config, connector_cfg) {
+			n_connectors++;
+			if (connector_cfg != connector_cfg1)
+				KUNIT_FAIL(test, "Unexpected connector");
+		}
 	}
 	KUNIT_ASSERT_EQ(test, n_connectors, 1);
 	n_connectors = 0;
 
 	connector_cfg2 = vkms_config_create_connector(config);
 	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, connector_cfg2);
-	vkms_config_for_each_connector(config, connector_cfg) {
-		n_connectors++;
-		if (connector_cfg != connector_cfg1 &&
-		    connector_cfg != connector_cfg2)
-			KUNIT_FAIL(test, "Unexpected connector");
+	scoped_guard(rcu) {
+		vkms_config_for_each_connector(config, connector_cfg) {
+			n_connectors++;
+			if (connector_cfg != connector_cfg1 &&
+			    connector_cfg != connector_cfg2)
+				KUNIT_FAIL(test, "Unexpected connector");
+		}
 	}
 	KUNIT_ASSERT_EQ(test, n_connectors, 2);
 	n_connectors = 0;
 
 	vkms_config_destroy_connector(connector_cfg2);
-	vkms_config_for_each_connector(config, connector_cfg) {
-		n_connectors++;
-		if (connector_cfg != connector_cfg1)
-			KUNIT_FAIL(test, "Unexpected connector");
+	scoped_guard(rcu) {
+		vkms_config_for_each_connector(config, connector_cfg) {
+			n_connectors++;
+			if (connector_cfg != connector_cfg1)
+				KUNIT_FAIL(test, "Unexpected connector");
+		}
 	}
 	KUNIT_ASSERT_EQ(test, n_connectors, 1);
 	n_connectors = 0;
@@ -387,13 +445,17 @@ static void vkms_config_test_invalid_plane_number(struct kunit *test)
 	/* Invalid: No planes */
 	plane_cfg = get_first_plane(config);
 	vkms_config_destroy_plane(plane_cfg);
-	KUNIT_EXPECT_FALSE(test, vkms_config_is_valid(config));
+	scoped_guard(rcu) {
+		KUNIT_EXPECT_FALSE(test, vkms_config_is_valid(config));
+	}
 
 	/* Invalid: Too many planes */
 	for (n = 0; n <= 32; n++)
 		KUNIT_ASSERT_NOT_ERR_OR_NULL(test, vkms_config_create_plane(config));
 
-	KUNIT_EXPECT_FALSE(test, vkms_config_is_valid(config));
+	scoped_guard(rcu) {
+		KUNIT_EXPECT_FALSE(test, vkms_config_is_valid(config));
+	}
 
 	vkms_config_destroy(config);
 }
@@ -420,7 +482,9 @@ static void vkms_config_test_valid_plane_type(struct kunit *test)
 	vkms_config_plane_set_type(plane_cfg, DRM_PLANE_TYPE_OVERLAY);
 	err = vkms_config_plane_attach_crtc(plane_cfg, crtc_cfg);
 	KUNIT_EXPECT_EQ(test, err, 0);
-	KUNIT_EXPECT_FALSE(test, vkms_config_is_valid(config));
+	scoped_guard(rcu) {
+		KUNIT_EXPECT_FALSE(test, vkms_config_is_valid(config));
+	}
 
 	/* Invalid: Multiple primary planes */
 	plane_cfg = vkms_config_create_plane(config);
@@ -435,11 +499,15 @@ static void vkms_config_test_valid_plane_type(struct kunit *test)
 	err = vkms_config_plane_attach_crtc(plane_cfg, crtc_cfg);
 	KUNIT_EXPECT_EQ(test, err, 0);
 
-	KUNIT_EXPECT_FALSE(test, vkms_config_is_valid(config));
+	scoped_guard(rcu) {
+		KUNIT_EXPECT_FALSE(test, vkms_config_is_valid(config));
+	}
 
 	/* Valid: One primary plane */
 	vkms_config_destroy_plane(plane_cfg);
-	KUNIT_EXPECT_TRUE(test, vkms_config_is_valid(config));
+	scoped_guard(rcu) {
+		KUNIT_EXPECT_TRUE(test, vkms_config_is_valid(config));
+	}
 
 	/* Invalid: Multiple cursor planes */
 	plane_cfg = vkms_config_create_plane(config);
@@ -454,11 +522,15 @@ static void vkms_config_test_valid_plane_type(struct kunit *test)
 	err = vkms_config_plane_attach_crtc(plane_cfg, crtc_cfg);
 	KUNIT_EXPECT_EQ(test, err, 0);
 
-	KUNIT_EXPECT_FALSE(test, vkms_config_is_valid(config));
+	scoped_guard(rcu) {
+		KUNIT_EXPECT_FALSE(test, vkms_config_is_valid(config));
+	}
 
 	/* Valid: One primary and one cursor plane */
 	vkms_config_destroy_plane(plane_cfg);
-	KUNIT_EXPECT_TRUE(test, vkms_config_is_valid(config));
+	scoped_guard(rcu) {
+		KUNIT_EXPECT_TRUE(test, vkms_config_is_valid(config));
+	}
 
 	/* Invalid: Second CRTC without primary plane */
 	crtc_cfg = vkms_config_create_crtc(config);
@@ -468,7 +540,9 @@ static void vkms_config_test_valid_plane_type(struct kunit *test)
 
 	err = vkms_config_encoder_attach_crtc(encoder_cfg, crtc_cfg);
 	KUNIT_EXPECT_EQ(test, err, 0);
-	KUNIT_EXPECT_FALSE(test, vkms_config_is_valid(config));
+	scoped_guard(rcu) {
+		KUNIT_EXPECT_FALSE(test, vkms_config_is_valid(config));
+	}
 
 	/* Valid: Second CRTC with a primary plane */
 	plane_cfg = vkms_config_create_plane(config);
@@ -476,7 +550,9 @@ static void vkms_config_test_valid_plane_type(struct kunit *test)
 	vkms_config_plane_set_type(plane_cfg, DRM_PLANE_TYPE_PRIMARY);
 	err = vkms_config_plane_attach_crtc(plane_cfg, crtc_cfg);
 	KUNIT_EXPECT_EQ(test, err, 0);
-	KUNIT_EXPECT_TRUE(test, vkms_config_is_valid(config));
+	scoped_guard(rcu) {
+		KUNIT_EXPECT_TRUE(test, vkms_config_is_valid(config));
+	}
 
 	vkms_config_destroy(config);
 }
@@ -495,7 +571,9 @@ static void vkms_config_test_valid_plane_possible_crtcs(struct kunit *test)
 
 	/* Invalid: Primary plane without a possible CRTC */
 	vkms_config_plane_detach_crtc(plane_cfg, crtc_cfg);
-	KUNIT_EXPECT_FALSE(test, vkms_config_is_valid(config));
+	scoped_guard(rcu) {
+		KUNIT_EXPECT_FALSE(test, vkms_config_is_valid(config));
+	}
 
 	vkms_config_destroy(config);
 }
@@ -511,14 +589,19 @@ static void vkms_config_test_invalid_crtc_number(struct kunit *test)
 
 	/* Invalid: No CRTCs */
 	crtc_cfg = get_first_crtc(config);
-	vkms_config_destroy_crtc(config, crtc_cfg);
-	KUNIT_EXPECT_FALSE(test, vkms_config_is_valid(config));
+	scoped_guard(mutex, &config->lock)
+		vkms_config_destroy_crtc(config, crtc_cfg);
+	scoped_guard(rcu) {
+		KUNIT_EXPECT_FALSE(test, vkms_config_is_valid(config));
+	}
 
 	/* Invalid: Too many CRTCs */
 	for (n = 0; n <= 32; n++)
 		KUNIT_ASSERT_NOT_ERR_OR_NULL(test, vkms_config_create_crtc(config));
 
-	KUNIT_EXPECT_FALSE(test, vkms_config_is_valid(config));
+	scoped_guard(rcu) {
+		KUNIT_EXPECT_FALSE(test, vkms_config_is_valid(config));
+	}
 
 	vkms_config_destroy(config);
 }
@@ -534,14 +617,19 @@ static void vkms_config_test_invalid_encoder_number(struct kunit *test)
 
 	/* Invalid: No encoders */
 	encoder_cfg = get_first_encoder(config);
-	vkms_config_destroy_encoder(config, encoder_cfg);
-	KUNIT_EXPECT_FALSE(test, vkms_config_is_valid(config));
+	scoped_guard(mutex, &config->lock)
+		vkms_config_destroy_encoder(config, encoder_cfg);
+	scoped_guard(rcu) {
+		KUNIT_EXPECT_FALSE(test, vkms_config_is_valid(config));
+	}
 
 	/* Invalid: Too many encoders */
 	for (n = 0; n <= 32; n++)
 		KUNIT_ASSERT_NOT_ERR_OR_NULL(test, vkms_config_create_encoder(config));
 
-	KUNIT_EXPECT_FALSE(test, vkms_config_is_valid(config));
+	scoped_guard(rcu) {
+		KUNIT_EXPECT_FALSE(test, vkms_config_is_valid(config));
+	}
 
 	vkms_config_destroy(config);
 }
@@ -562,7 +650,9 @@ static void vkms_config_test_valid_encoder_possible_crtcs(struct kunit *test)
 	/* Invalid: Encoder without a possible CRTC */
 	encoder_cfg = vkms_config_create_encoder(config);
 	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, encoder_cfg);
-	KUNIT_EXPECT_FALSE(test, vkms_config_is_valid(config));
+	scoped_guard(rcu) {
+		KUNIT_EXPECT_FALSE(test, vkms_config_is_valid(config));
+	}
 
 	/* Valid: Second CRTC with shared encoder */
 	crtc_cfg2 = vkms_config_create_crtc(config);
@@ -580,16 +670,24 @@ static void vkms_config_test_valid_encoder_possible_crtcs(struct kunit *test)
 	err = vkms_config_encoder_attach_crtc(encoder_cfg, crtc_cfg2);
 	KUNIT_EXPECT_EQ(test, err, 0);
 
-	KUNIT_EXPECT_TRUE(test, vkms_config_is_valid(config));
+	scoped_guard(rcu) {
+		KUNIT_EXPECT_TRUE(test, vkms_config_is_valid(config));
+	}
 
 	/* Invalid: Second CRTC without encoders */
 	vkms_config_encoder_detach_crtc(encoder_cfg, crtc_cfg2);
-	KUNIT_EXPECT_FALSE(test, vkms_config_is_valid(config));
+	scoped_guard(rcu) {
+		KUNIT_EXPECT_FALSE(test, vkms_config_is_valid(config));
+	}
 
 	/* Valid: First CRTC with 2 possible encoder */
-	vkms_config_destroy_plane(plane_cfg);
-	vkms_config_destroy_crtc(config, crtc_cfg2);
-	KUNIT_EXPECT_TRUE(test, vkms_config_is_valid(config));
+	scoped_guard(mutex, &config->lock) {
+		vkms_config_destroy_plane(plane_cfg);
+		vkms_config_destroy_crtc(config, crtc_cfg2);
+	}
+	scoped_guard(rcu) {
+		KUNIT_EXPECT_TRUE(test, vkms_config_is_valid(config));
+	}
 
 	vkms_config_destroy(config);
 }
@@ -606,13 +704,17 @@ static void vkms_config_test_invalid_connector_number(struct kunit *test)
 	/* Invalid: No connectors */
 	connector_cfg = get_first_connector(config);
 	vkms_config_destroy_connector(connector_cfg);
-	KUNIT_EXPECT_FALSE(test, vkms_config_is_valid(config));
+	scoped_guard(rcu) {
+		KUNIT_EXPECT_FALSE(test, vkms_config_is_valid(config));
+	}
 
 	/* Invalid: Too many connectors */
 	for (n = 0; n <= 32; n++)
 		KUNIT_ASSERT_NOT_ERR_OR_NULL(test, vkms_config_create_connector(config));
 
-	KUNIT_EXPECT_FALSE(test, vkms_config_is_valid(config));
+	scoped_guard(rcu) {
+		KUNIT_EXPECT_FALSE(test, vkms_config_is_valid(config));
+	}
 
 	vkms_config_destroy(config);
 }
@@ -631,7 +733,9 @@ static void vkms_config_test_valid_connector_possible_encoders(struct kunit *tes
 
 	/* Invalid: Connector without a possible encoder */
 	vkms_config_connector_detach_encoder(connector_cfg, encoder_cfg);
-	KUNIT_EXPECT_FALSE(test, vkms_config_is_valid(config));
+	scoped_guard(rcu) {
+		KUNIT_EXPECT_FALSE(test, vkms_config_is_valid(config));
+	}
 
 	vkms_config_destroy(config);
 }
@@ -716,42 +820,45 @@ static void vkms_config_test_plane_attach_crtc(struct kunit *test)
 	crtc_cfg = vkms_config_create_crtc(config);
 	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, crtc_cfg);
 
-	/* No primary or cursor planes */
-	KUNIT_EXPECT_NULL(test, vkms_config_crtc_primary_plane(config, crtc_cfg));
-	KUNIT_EXPECT_NULL(test, vkms_config_crtc_cursor_plane(config, crtc_cfg));
-
-	/* Overlay plane, but no primary or cursor planes */
-	err = vkms_config_plane_attach_crtc(overlay_cfg, crtc_cfg);
-	KUNIT_EXPECT_EQ(test, err, 0);
-	KUNIT_EXPECT_NULL(test, vkms_config_crtc_primary_plane(config, crtc_cfg));
-	KUNIT_EXPECT_NULL(test, vkms_config_crtc_cursor_plane(config, crtc_cfg));
-
-	/* Primary plane, attaching it twice must fail */
-	err = vkms_config_plane_attach_crtc(primary_cfg, crtc_cfg);
-	KUNIT_EXPECT_EQ(test, err, 0);
-	err = vkms_config_plane_attach_crtc(primary_cfg, crtc_cfg);
-	KUNIT_EXPECT_NE(test, err, 0);
-	KUNIT_EXPECT_PTR_EQ(test,
-			    vkms_config_crtc_primary_plane(config, crtc_cfg),
-			    primary_cfg);
-	KUNIT_EXPECT_NULL(test, vkms_config_crtc_cursor_plane(config, crtc_cfg));
-
-	/* Primary and cursor planes */
-	err = vkms_config_plane_attach_crtc(cursor_cfg, crtc_cfg);
-	KUNIT_EXPECT_EQ(test, err, 0);
-	KUNIT_EXPECT_PTR_EQ(test,
-			    vkms_config_crtc_primary_plane(config, crtc_cfg),
-			    primary_cfg);
-	KUNIT_EXPECT_PTR_EQ(test,
-			    vkms_config_crtc_cursor_plane(config, crtc_cfg),
-			    cursor_cfg);
-
-	/* Detach primary and destroy cursor plane */
-	vkms_config_plane_detach_crtc(overlay_cfg, crtc_cfg);
-	vkms_config_plane_detach_crtc(primary_cfg, crtc_cfg);
-	vkms_config_destroy_plane(cursor_cfg);
-	KUNIT_EXPECT_NULL(test, vkms_config_crtc_primary_plane(config, crtc_cfg));
-	KUNIT_EXPECT_NULL(test, vkms_config_crtc_cursor_plane(config, crtc_cfg));
+	/* The helpers below walk the RCU-protected plane list: hold config->lock */
+	scoped_guard(mutex, &config->lock) {
+		/* No primary or cursor planes */
+		KUNIT_EXPECT_NULL(test, vkms_config_crtc_primary_plane(config, crtc_cfg));
+		KUNIT_EXPECT_NULL(test, vkms_config_crtc_cursor_plane(config, crtc_cfg));
+
+		/* Overlay plane, but no primary or cursor planes */
+		err = vkms_config_plane_attach_crtc(overlay_cfg, crtc_cfg);
+		KUNIT_EXPECT_EQ(test, err, 0);
+		KUNIT_EXPECT_NULL(test, vkms_config_crtc_primary_plane(config, crtc_cfg));
+		KUNIT_EXPECT_NULL(test, vkms_config_crtc_cursor_plane(config, crtc_cfg));
+
+		/* Primary plane, attaching it twice must fail */
+		err = vkms_config_plane_attach_crtc(primary_cfg, crtc_cfg);
+		KUNIT_EXPECT_EQ(test, err, 0);
+		err = vkms_config_plane_attach_crtc(primary_cfg, crtc_cfg);
+		KUNIT_EXPECT_NE(test, err, 0);
+		KUNIT_EXPECT_PTR_EQ(test,
+				    vkms_config_crtc_primary_plane(config, crtc_cfg),
+				    primary_cfg);
+		KUNIT_EXPECT_NULL(test, vkms_config_crtc_cursor_plane(config, crtc_cfg));
+
+		/* Primary and cursor planes */
+		err = vkms_config_plane_attach_crtc(cursor_cfg, crtc_cfg);
+		KUNIT_EXPECT_EQ(test, err, 0);
+		KUNIT_EXPECT_PTR_EQ(test,
+				    vkms_config_crtc_primary_plane(config, crtc_cfg),
+				    primary_cfg);
+		KUNIT_EXPECT_PTR_EQ(test,
+				    vkms_config_crtc_cursor_plane(config, crtc_cfg),
+				    cursor_cfg);
+
+		/* Detach primary and destroy cursor plane */
+		vkms_config_plane_detach_crtc(overlay_cfg, crtc_cfg);
+		vkms_config_plane_detach_crtc(primary_cfg, crtc_cfg);
+		vkms_config_destroy_plane(cursor_cfg);
+		KUNIT_EXPECT_NULL(test, vkms_config_crtc_primary_plane(config, crtc_cfg));
+		KUNIT_EXPECT_NULL(test, vkms_config_crtc_cursor_plane(config, crtc_cfg));
+	}
 
 	vkms_config_destroy(config);
 }
diff --git a/drivers/gpu/drm/vkms/vkms_config.c b/drivers/gpu/drm/vkms/vkms_config.c
index cf24a76e3e11..31671dc09223 100644
--- a/drivers/gpu/drm/vkms/vkms_config.c
+++ b/drivers/gpu/drm/vkms/vkms_config.c
@@ -120,17 +120,19 @@ void vkms_config_destroy(struct vkms_config *config)
 	struct vkms_config_encoder *encoder_cfg, *encoder_tmp;
 	struct vkms_config_connector *connector_cfg, *connector_tmp;
 
-	list_for_each_entry_safe(plane_cfg, plane_tmp, &config->planes, link)
-		vkms_config_destroy_plane(plane_cfg);
+	scoped_guard(mutex, &config->lock) {
+		list_for_each_entry_safe(plane_cfg, plane_tmp, &config->planes, link)
+			vkms_config_destroy_plane(plane_cfg);
 
-	list_for_each_entry_safe(crtc_cfg, crtc_tmp, &config->crtcs, link)
-		vkms_config_destroy_crtc(config, crtc_cfg);
+		list_for_each_entry_safe(crtc_cfg, crtc_tmp, &config->crtcs, link)
+			vkms_config_destroy_crtc(config, crtc_cfg);
 
-	list_for_each_entry_safe(encoder_cfg, encoder_tmp, &config->encoders, link)
-		vkms_config_destroy_encoder(config, encoder_cfg);
+		list_for_each_entry_safe(encoder_cfg, encoder_tmp, &config->encoders, link)
+			vkms_config_destroy_encoder(config, encoder_cfg);
 
-	list_for_each_entry_safe(connector_cfg, connector_tmp, &config->connectors, link)
-		vkms_config_destroy_connector(connector_cfg);
+		list_for_each_entry_safe(connector_cfg, connector_tmp, &config->connectors, link)
+			vkms_config_destroy_connector(connector_cfg);
+	}
 
 	mutex_destroy(&config->lock);
 	mutex_destroy(&config->dev_lock);
@@ -352,28 +354,30 @@ static int vkms_config_show(struct seq_file *m, void *data)
 	struct vkms_config_encoder *encoder_cfg;
 	struct vkms_config_connector *connector_cfg;
 
-	dev_name = vkms_config_get_device_name((struct vkms_config *)vkmsdev->config);
-	seq_printf(m, "dev_name=%s\n", dev_name);
+	scoped_guard(rcu) {
+		dev_name = vkms_config_get_device_name((struct vkms_config *)vkmsdev->config);
+		seq_printf(m, "dev_name=%s\n", dev_name);
 
-	vkms_config_for_each_plane(vkmsdev->config, plane_cfg) {
-		seq_puts(m, "plane:\n");
-		seq_printf(m, "\ttype=%s\n",
-			   drm_get_plane_type_name(vkms_config_plane_get_type(plane_cfg)));
-	}
+		vkms_config_for_each_plane(vkmsdev->config, plane_cfg) {
+			seq_puts(m, "plane:\n");
+			seq_printf(m, "\ttype=%s\n",
+				   drm_get_plane_type_name(vkms_config_plane_get_type(plane_cfg)));
+		}
 
-	vkms_config_for_each_crtc(vkmsdev->config, crtc_cfg) {
-		seq_puts(m, "crtc:\n");
-		seq_printf(m, "\twriteback=%s\n",
-			   str_enabled_disabled(vkms_config_crtc_get_writeback(crtc_cfg)));
-	}
+		vkms_config_for_each_crtc(vkmsdev->config, crtc_cfg) {
+			seq_puts(m, "crtc:\n");
+			seq_printf(m, "\twriteback=%s\n",
+				   str_enabled_disabled(vkms_config_crtc_get_writeback(crtc_cfg)));
+		}
 
-	vkms_config_for_each_encoder(vkmsdev->config, encoder_cfg)
-		seq_puts(m, "encoder\n");
+		vkms_config_for_each_encoder(vkmsdev->config, encoder_cfg)
+			seq_puts(m, "encoder\n");
 
-	vkms_config_for_each_connector(vkmsdev->config, connector_cfg) {
-		seq_puts(m, "connector:\n");
-		seq_printf(m, "\tstatus=%s\n",
-			   drm_get_connector_status_name(vkms_config_connector_get_status(connector_cfg)));
+		vkms_config_for_each_connector(vkmsdev->config, connector_cfg) {
+			seq_puts(m, "connector:\n");
+			seq_printf(m, "\tstatus=%s\n",
+				   drm_get_connector_status_name(vkms_config_connector_get_status(connector_cfg)));
+		}
 	}
 
 	return 0;
@@ -405,7 +409,7 @@ struct vkms_config_plane __must_check *vkms_config_create_plane(struct vkms_conf
 	vkms_config_plane_set_type(plane_cfg, DRM_PLANE_TYPE_OVERLAY);
 	xa_init_flags(&plane_cfg->possible_crtcs, XA_FLAGS_ALLOC);
 
-	list_add_tail(&plane_cfg->link, &config->planes);
+	list_add_tail_rcu(&plane_cfg->link, &config->planes);
 
 	return plane_cfg;
 
@@ -417,8 +421,8 @@ EXPORT_SYMBOL_IF_KUNIT(vkms_config_create_plane);
 void vkms_config_destroy_plane(struct vkms_config_plane *plane_cfg)
 {
 	xa_destroy(&plane_cfg->possible_crtcs);
-	list_del(&plane_cfg->link);
-	kfree(plane_cfg);
+	list_del_rcu(&plane_cfg->link);
+	kfree_rcu(plane_cfg, rcu);
 }
 EXPORT_SYMBOL_IF_KUNIT(vkms_config_destroy_plane);
 
@@ -466,7 +470,7 @@ struct vkms_config_crtc *vkms_config_create_crtc(struct vkms_config *config)
 	crtc_cfg->config = config;
 	vkms_config_crtc_set_writeback(crtc_cfg, false);
 
-	list_add_tail(&crtc_cfg->link, &config->crtcs);
+	list_add_tail_rcu(&crtc_cfg->link, &config->crtcs);
 
 	return crtc_cfg;
 }
@@ -484,8 +488,8 @@ void vkms_config_destroy_crtc(struct vkms_config *config,
 	vkms_config_for_each_encoder(config, encoder_cfg)
 		vkms_config_encoder_detach_crtc(encoder_cfg, crtc_cfg);
 
-	list_del(&crtc_cfg->link);
-	kfree(crtc_cfg);
+	list_del_rcu(&crtc_cfg->link);
+	kfree_rcu(crtc_cfg, rcu);
 }
 EXPORT_SYMBOL_IF_KUNIT(vkms_config_destroy_crtc);
 
@@ -545,7 +549,7 @@ struct vkms_config_encoder *vkms_config_create_encoder(struct vkms_config *confi
 	encoder_cfg->config = config;
 	xa_init_flags(&encoder_cfg->possible_crtcs, XA_FLAGS_ALLOC);
 
-	list_add_tail(&encoder_cfg->link, &config->encoders);
+	list_add_tail_rcu(&encoder_cfg->link, &config->encoders);
 
 	return encoder_cfg;
 }
@@ -560,8 +564,8 @@ void vkms_config_destroy_encoder(struct vkms_config *config,
 		vkms_config_connector_detach_encoder(connector_cfg, encoder_cfg);
 
 	xa_destroy(&encoder_cfg->possible_crtcs);
-	list_del(&encoder_cfg->link);
-	kfree(encoder_cfg);
+	list_del_rcu(&encoder_cfg->link);
+	kfree_rcu(encoder_cfg, rcu);
 }
 EXPORT_SYMBOL_IF_KUNIT(vkms_config_destroy_encoder);
 
@@ -610,7 +614,7 @@ struct vkms_config_connector *vkms_config_create_connector(struct vkms_config *c
 	connector_cfg->status = connector_status_connected;
 	xa_init_flags(&connector_cfg->possible_encoders, XA_FLAGS_ALLOC);
 
-	list_add_tail(&connector_cfg->link, &config->connectors);
+	list_add_tail_rcu(&connector_cfg->link, &config->connectors);
 
 	return connector_cfg;
 }
@@ -619,8 +623,8 @@ EXPORT_SYMBOL_IF_KUNIT(vkms_config_create_connector);
 void vkms_config_destroy_connector(struct vkms_config_connector *connector_cfg)
 {
 	xa_destroy(&connector_cfg->possible_encoders);
-	list_del(&connector_cfg->link);
-	kfree(connector_cfg);
+	list_del_rcu(&connector_cfg->link);
+	kfree_rcu(connector_cfg, rcu);
 }
 EXPORT_SYMBOL_IF_KUNIT(vkms_config_destroy_connector);
 
diff --git a/drivers/gpu/drm/vkms/vkms_config.h b/drivers/gpu/drm/vkms/vkms_config.h
index 170a6c22a255..bd74a8e27917 100644
--- a/drivers/gpu/drm/vkms/vkms_config.h
+++ b/drivers/gpu/drm/vkms/vkms_config.h
@@ -4,6 +4,7 @@
 #define _VKMS_CONFIG_H_
 
 #include <linux/list.h>
+#include <linux/rculist.h>
 #include <linux/mutex.h>
 #include <linux/types.h>
 #include <linux/xarray.h>
@@ -41,6 +42,7 @@ struct vkms_config {
  * struct vkms_config_plane
  *
  * @link: Link to the others planes in vkms_config
+ * @rcu: RCU head for deferred freeing of this object
  * @config: The vkms_config this plane belongs to
  * @type: Type of the plane. The creator of configuration needs to ensures that
  *        at least one primary plane is present.
@@ -52,6 +54,7 @@ struct vkms_config {
  */
 struct vkms_config_plane {
 	struct list_head link;
+	struct rcu_head rcu;
 	struct vkms_config *config;
 
 	enum drm_plane_type type;
@@ -66,6 +69,7 @@ struct vkms_config_plane {
  * struct vkms_config_crtc
  *
  * @link: Link to the others CRTCs in vkms_config
+ * @rcu: RCU head for deferred freeing of this object
  * @config: The vkms_config this CRTC belongs to
  * @writeback: If true, a writeback buffer can be attached to the CRTC
  * @crtc: Internal usage. This pointer should never be considered as valid.
@@ -75,6 +79,7 @@ struct vkms_config_plane {
  */
 struct vkms_config_crtc {
 	struct list_head link;
+	struct rcu_head rcu;
 	struct vkms_config *config;
 
 	bool writeback;
@@ -87,6 +92,7 @@ struct vkms_config_crtc {
  * struct vkms_config_encoder
  *
  * @link: Link to the others encoders in vkms_config
+ * @rcu: RCU head for deferred freeing of this object
  * @config: The vkms_config this CRTC belongs to
  * @possible_crtcs: Array of CRTCs that can be used with this encoder
  * @encoder: Internal usage. This pointer should never be considered as valid.
@@ -96,6 +102,7 @@ struct vkms_config_crtc {
  */
 struct vkms_config_encoder {
 	struct list_head link;
+	struct rcu_head rcu;
 	struct vkms_config *config;
 
 	struct xarray possible_crtcs;
@@ -108,6 +115,7 @@ struct vkms_config_encoder {
  * struct vkms_config_connector
  *
  * @link: Link to the others connector in vkms_config
+ * @rcu: RCU head for deferred freeing of this object
  * @config: The vkms_config this connector belongs to
  * @status: Status (connected, disconnected...) of the connector
  * @possible_encoders: Array of encoders that can be used with this connector
@@ -118,6 +126,7 @@ struct vkms_config_encoder {
  */
 struct vkms_config_connector {
 	struct list_head link;
+	struct rcu_head rcu;
 	struct vkms_config *config;
 
 	enum drm_connector_status status;
@@ -133,7 +142,8 @@ struct vkms_config_connector {
  * @plane_cfg: &struct vkms_config_plane pointer used as cursor
  */
 #define vkms_config_for_each_plane(config, plane_cfg) \
-	list_for_each_entry((plane_cfg), &(config)->planes, link)
+	list_for_each_entry_rcu((plane_cfg), &(config)->planes, link, \
+				      lockdep_is_held(&(config)->lock))
 
 /**
  * vkms_config_for_each_crtc - Iterate over the vkms_config CRTCs
@@ -141,7 +151,8 @@ struct vkms_config_connector {
  * @crtc_cfg: &struct vkms_config_crtc pointer used as cursor
  */
 #define vkms_config_for_each_crtc(config, crtc_cfg) \
-	list_for_each_entry((crtc_cfg), &(config)->crtcs, link)
+	list_for_each_entry_rcu((crtc_cfg), &(config)->crtcs, link, \
+				      lockdep_is_held(&(config)->lock))
 
 /**
  * vkms_config_for_each_encoder - Iterate over the vkms_config encoders
@@ -149,7 +160,8 @@ struct vkms_config_connector {
  * @encoder_cfg: &struct vkms_config_encoder pointer used as cursor
  */
 #define vkms_config_for_each_encoder(config, encoder_cfg) \
-	list_for_each_entry((encoder_cfg), &(config)->encoders, link)
+	list_for_each_entry_rcu((encoder_cfg), &(config)->encoders, link, \
+				      lockdep_is_held(&(config)->lock))
 
 /**
  * vkms_config_for_each_connector - Iterate over the vkms_config connectors
@@ -157,7 +169,8 @@ struct vkms_config_connector {
  * @connector_cfg: &struct vkms_config_connector pointer used as cursor
  */
 #define vkms_config_for_each_connector(config, connector_cfg) \
-	list_for_each_entry((connector_cfg), &(config)->connectors, link)
+	list_for_each_entry_rcu((connector_cfg), &(config)->connectors, link, \
+				      lockdep_is_held(&(config)->lock))
 
 /**
  * vkms_config_plane_for_each_possible_crtc - Iterate over the vkms_config_plane
diff --git a/drivers/gpu/drm/vkms/vkms_connector.c b/drivers/gpu/drm/vkms/vkms_connector.c
index 57138027966f..080a0240d5e9 100644
--- a/drivers/gpu/drm/vkms/vkms_connector.c
+++ b/drivers/gpu/drm/vkms/vkms_connector.c
@@ -27,8 +27,10 @@ static enum drm_connector_status vkms_connector_detect(struct drm_connector *con
 	status = connector->status;
 
 	vkms_config_for_each_connector(vkmsdev->config, connector_cfg) {
-		if (connector_cfg->connector == vkms_connector)
-			status = vkms_config_connector_get_status(connector_cfg);
+		if (connector_cfg->connector == vkms_connector) {
+			scoped_guard(mutex, &vkmsdev->config->lock)
+				status = vkms_config_connector_get_status(connector_cfg);
+		}
 	}
 
 	return status;
diff --git a/drivers/gpu/drm/vkms/vkms_drv.c b/drivers/gpu/drm/vkms/vkms_drv.c
index e73f390d9c2e..d25fb0d63bbf 100644
--- a/drivers/gpu/drm/vkms/vkms_drv.c
+++ b/drivers/gpu/drm/vkms/vkms_drv.c
@@ -298,6 +298,7 @@ static void __exit vkms_exit(void)
 
 	vkms_destroy(default_config);
 	vkms_config_destroy(default_config);
+	rcu_barrier();
 }
 
 module_init(vkms_init);

-- 
2.56.0

