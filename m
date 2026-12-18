Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36779606A339
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 18:33:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=E0gU2wEb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 867AE1139CC;
	Fri, 18 Dec 2026 18:33:24 +0000 (UTC)
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EF9E21139CA
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 18:33:17 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id A8A5BC01332;
 Fri, 18 Dec 2026 18:33:34 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 93C3B6044E;
 Fri, 18 Dec 2026 18:33:16 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 8A7AA103C1006; Fri, 18 Dec 2026 19:33:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797618794; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=r/edPi5ccvUUymFFxA14gDVyoNd6YMw32p4/COiuoW8=;
 b=E0gU2wEb696n/2v2kIWLPy6pc6veIN91rk9t0hpBTrX/GQL7IKb1/rsRinAyif5RQpfSe1
 xMz50JJapzqReLtFpoP7vdrw+mhqY68dr89fyNmZ0brvCUFB1DPMvVOqpJNhjc69jpYl9+
 m9zJD3+bhlGWsw7IH4IYeyo/cJ1J2zga9YGqvgsKDKnGiBaxmZWtOVnHoLG0rTkbzc6Qk2
 nQI8ufBZ5XRZ94qv1p8KRDZxep6Llvc6/Vu7hzlsaiL6BZrzq9X19B1CCyq5rslKMyGm05
 Qe+cTwD/i2YOoNVlcnYCxfau/2SY8rSwlMosigdcfUdrvlMh+u5fsz0QlITMHg==
From: Louis Chauvet <louis.chauvet@bootlin.com>
Date: Fri, 18 Dec 2026 19:28:30 +0100
Subject: [PATCH v8 41/42] drm/vkms: Add connector parent configuration in
 vkms_config
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-vkms-all-config-v8-41-009c1c59b71a@bootlin.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=38209;
 i=louis.chauvet@bootlin.com; h=from:subject:message-id;
 bh=zcvTPQo1S5qQwBqb9IK0PVoQs/wDLEo3+pWo8kap9vg=;
 b=owEBiQJ2/ZANAwAIASCtLsZbECziAcsmYgBrJXs7abFvAaT0qCKlxBFwo7OR0LDyBmVW6AVV+
 mzgmWx02I2JAk8EAAEIADkWIQRPj7g/vng8MQxQWQQgrS7GWxAs4gUCayV7OxsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQIK0uxlsQLOLHbBAA1Mv6jNMvuGkXVUil2/BPPLE4CJiPEep
 CLq1rIRWsynkOrQyaGQ/mMXgr+X7rkV5IH85kUCaO2eG2p14DHymkffRXXNlTaJJiOWuX6KubKB
 KTvX98FJUFFOuIZSGmmCH2ShdrPvFZHu18fjNSzQQvhoS8I5Vmkx5PYVmddDtI02z7gM/BRMeS7
 5evQtarNWoWeRT+QVm4UMW7XRMupskD16z0lvgGNVx5EJjCCzZn5kuUG3YptiAKYNR9zWc0HLx2
 pSG3c+/hKQsu9lq6OwHhnBgOe2rQean6WE4731Tux4DNzyEgurMZ2FTbnF0OiLXWPBi+gSOU3Lm
 e6d93VaWZIrbVTVEjPZBQQ1f39TkPKcA+AFEABvu9DskqSg7z4JEOCVeSwbSUZ1LsCwlx1/Ig2c
 J5Dz8RjBn/HM+fcT2WPp0gKEtJeUXPhVZh9UfjfWlwCGPImwjxq+jhIjrizZ9Ss7DUbTqh1m34N
 sC7L1+ybxSQu9HBMyRPeUnzqW5q/FsOJZO/O33lOe7aCZl7N18cluKPEVL32MFLMo+4lfICEOW3
 K42bvGJOTJr63pn3GDJaUP5E5c0qARRndXqt6mdJdwTTGAoTNf564vFGlZyH0iKAGq844IFmZre
 ksIdrTaQakdNwKhHLDgOTontw33ioj4NQiMUE2UiMYx+HS4aO7DE=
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

In order to fully emulate MST connector from the userspace point of view,
add a way to configure the PATH property.

Add two things:
- port_id, to configure the MST port id (used to generate the last
  -<port-id> in the PATH property)
- parent, to configure the parent connector (used to
  generate <connector-id>- or -<port-id>- in the PATH property)

In order to properly populate the PATH property, it should be done after
all the connector initialization to ensure that the <connector-id> is
known.

Attaching a parent takes a reference on it; a destroyed parent stays
allocated while its children hold that reference, and
vkms_config_connector_get_parent() then reports NULL for it.
vkms_config_destroy_connector() detaches the connector from its own
parent and drops the initial reference; each release drops the
reference its children took on it, and the parent release chains
from there.

Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>
---
 drivers/gpu/drm/vkms/tests/vkms_config_test.c    | 364 ++++++++++++++++++++++-
 drivers/gpu/drm/vkms/tests/vkms_lifecycle_test.c |   2 +-
 drivers/gpu/drm/vkms/vkms_config.c               | 125 +++++++-
 drivers/gpu/drm/vkms/vkms_config.h               |  99 +++++-
 drivers/gpu/drm/vkms/vkms_configfs.c             |   2 +-
 drivers/gpu/drm/vkms/vkms_connector.c            | 114 ++++++-
 drivers/gpu/drm/vkms/vkms_connector.h            |   9 +
 drivers/gpu/drm/vkms/vkms_output.c               |  45 ++-
 8 files changed, 731 insertions(+), 29 deletions(-)

diff --git a/drivers/gpu/drm/vkms/tests/vkms_config_test.c b/drivers/gpu/drm/vkms/tests/vkms_config_test.c
index afa77e947d06..0b0714e7bd6f 100644
--- a/drivers/gpu/drm/vkms/tests/vkms_config_test.c
+++ b/drivers/gpu/drm/vkms/tests/vkms_config_test.c
@@ -454,7 +454,7 @@ static void vkms_config_test_get_connectors(struct kunit *test)
 	KUNIT_ASSERT_EQ(test, n_connectors, 2);
 	n_connectors = 0;
 
-	vkms_config_destroy_connector(connector_cfg2);
+	vkms_config_destroy_connector(config, connector_cfg2);
 	scoped_guard(rcu) {
 		vkms_config_for_each_connector(config, connector_cfg) {
 			n_connectors++;
@@ -1006,7 +1006,7 @@ static void vkms_config_test_invalid_connector_number(struct kunit *test)
 
 	/* Invalid: No connectors */
 	connector_cfg = get_first_connector(config);
-	vkms_config_destroy_connector(connector_cfg);
+	vkms_config_destroy_connector(config, connector_cfg);
 	scoped_guard(rcu) {
 		KUNIT_EXPECT_FALSE(test, vkms_config_is_valid(config));
 	}
@@ -1403,6 +1403,361 @@ static void vkms_config_test_connector_status(struct kunit *test)
 	vkms_config_destroy(config);
 }
 
+static void vkms_config_test_connector_dynamic_status(struct kunit *test)
+{
+	struct vkms_config *config;
+	struct vkms_config_connector *connector_cfg;
+	struct vkms_config_encoder *encoder_cfg;
+	struct vkms_config_crtc *crtc_cfg;
+	struct vkms_config_plane *plane_cfg;
+	enum drm_connector_status status;
+	int err;
+
+	config = vkms_config_create("test");
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, config);
+
+	/* Create a complete pipeline */
+	crtc_cfg = vkms_config_create_crtc(config);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, crtc_cfg);
+
+	encoder_cfg = vkms_config_create_encoder(config);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, encoder_cfg);
+
+	connector_cfg = vkms_config_create_connector(config);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, connector_cfg);
+
+	plane_cfg = vkms_config_create_plane(config);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, plane_cfg);
+
+	vkms_config_plane_set_type(plane_cfg, DRM_PLANE_TYPE_PRIMARY);
+	err = vkms_config_plane_attach_crtc(plane_cfg, crtc_cfg);
+	KUNIT_EXPECT_EQ(test, err, 0);
+
+	err = vkms_config_encoder_attach_crtc(encoder_cfg, crtc_cfg);
+	KUNIT_EXPECT_EQ(test, err, 0);
+
+	err = vkms_config_connector_attach_encoder(connector_cfg, encoder_cfg);
+	KUNIT_EXPECT_EQ(test, err, 0);
+
+	/* Test dynamic status changes */
+	status = vkms_config_connector_get_status(connector_cfg);
+	KUNIT_EXPECT_EQ(test, status, connector_status_connected);
+
+	vkms_config_connector_set_status(connector_cfg, connector_status_disconnected);
+	status = vkms_config_connector_get_status(connector_cfg);
+	KUNIT_EXPECT_EQ(test, status, connector_status_disconnected);
+
+	/* Configuration should still be valid regardless of connector status */
+	scoped_guard(rcu) {
+		KUNIT_EXPECT_TRUE(test, vkms_config_is_valid(config));
+	}
+
+	vkms_config_connector_set_status(connector_cfg, connector_status_connected);
+	status = vkms_config_connector_get_status(connector_cfg);
+	KUNIT_EXPECT_EQ(test, status, connector_status_connected);
+
+	scoped_guard(rcu) {
+		KUNIT_EXPECT_TRUE(test, vkms_config_is_valid(config));
+	}
+
+	/* Test with unknown status */
+	vkms_config_connector_set_status(connector_cfg, connector_status_unknown);
+	status = vkms_config_connector_get_status(connector_cfg);
+	KUNIT_EXPECT_EQ(test, status, connector_status_unknown);
+
+	/* Configuration should still be valid */
+	scoped_guard(rcu) {
+		KUNIT_EXPECT_TRUE(test, vkms_config_is_valid(config));
+	}
+
+	vkms_config_destroy(config);
+}
+
+static void vkms_config_test_dynamic_connector_validity(struct kunit *test)
+{
+	struct vkms_config *config;
+	struct vkms_config_connector *connector_cfg1, *connector_cfg2;
+	struct vkms_config_encoder *encoder_cfg;
+	struct vkms_config_crtc *crtc_cfg;
+	struct vkms_config_plane *plane_cfg;
+	int err;
+
+	config = vkms_config_create("test");
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, config);
+
+	/* Create a complete pipeline */
+	crtc_cfg = vkms_config_create_crtc(config);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, crtc_cfg);
+
+	encoder_cfg = vkms_config_create_encoder(config);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, encoder_cfg);
+
+	connector_cfg1 = vkms_config_create_connector(config);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, connector_cfg1);
+
+	plane_cfg = vkms_config_create_plane(config);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, plane_cfg);
+
+	vkms_config_plane_set_type(plane_cfg, DRM_PLANE_TYPE_PRIMARY);
+	err = vkms_config_plane_attach_crtc(plane_cfg, crtc_cfg);
+	KUNIT_EXPECT_EQ(test, err, 0);
+
+	err = vkms_config_encoder_attach_crtc(encoder_cfg, crtc_cfg);
+	KUNIT_EXPECT_EQ(test, err, 0);
+
+	err = vkms_config_connector_attach_encoder(connector_cfg1, encoder_cfg);
+	KUNIT_EXPECT_EQ(test, err, 0);
+
+	/* Valid: Non-dynamic connector */
+	vkms_config_connector_set_dynamic(connector_cfg1, false);
+	scoped_guard(rcu) {
+		KUNIT_EXPECT_TRUE(test, vkms_config_is_valid(config));
+	}
+
+	/* Valid: Dynamic connector */
+	vkms_config_connector_set_dynamic(connector_cfg1, true);
+	scoped_guard(rcu) {
+		KUNIT_EXPECT_TRUE(test, vkms_config_is_valid(config));
+	}
+
+	/* Valid: Multiple dynamic connectors */
+	connector_cfg2 = vkms_config_create_connector(config);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, connector_cfg2);
+	vkms_config_connector_set_dynamic(connector_cfg2, true);
+	err = vkms_config_connector_attach_encoder(connector_cfg2, encoder_cfg);
+	KUNIT_EXPECT_EQ(test, err, 0);
+	scoped_guard(rcu) {
+		KUNIT_EXPECT_TRUE(test, vkms_config_is_valid(config));
+	}
+
+	vkms_config_destroy(config);
+}
+
+static void vkms_config_test_dynamic_connector_parent_validity(struct kunit *test)
+{
+	struct vkms_config *config;
+	struct vkms_config_connector *connector_cfg1, *connector_cfg2, *connector_cfg3;
+	struct vkms_config_encoder *encoder_cfg;
+	struct vkms_config_crtc *crtc_cfg;
+	struct vkms_config_plane *plane_cfg;
+	int err;
+
+	config = vkms_config_create("test");
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, config);
+
+	/* Create a complete pipeline */
+	crtc_cfg = vkms_config_create_crtc(config);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, crtc_cfg);
+
+	encoder_cfg = vkms_config_create_encoder(config);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, encoder_cfg);
+
+	connector_cfg1 = vkms_config_create_connector(config);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, connector_cfg1);
+
+	plane_cfg = vkms_config_create_plane(config);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, plane_cfg);
+
+	vkms_config_plane_set_type(plane_cfg, DRM_PLANE_TYPE_PRIMARY);
+	err = vkms_config_plane_attach_crtc(plane_cfg, crtc_cfg);
+	KUNIT_EXPECT_EQ(test, err, 0);
+
+	err = vkms_config_encoder_attach_crtc(encoder_cfg, crtc_cfg);
+	KUNIT_EXPECT_EQ(test, err, 0);
+
+	err = vkms_config_connector_attach_encoder(connector_cfg1, encoder_cfg);
+	KUNIT_EXPECT_EQ(test, err, 0);
+
+	/* Valid: Non-dynamic connector with no parent */
+	vkms_config_connector_set_dynamic(connector_cfg1, false);
+	scoped_guard(rcu) {
+		KUNIT_EXPECT_TRUE(test, vkms_config_is_valid(config));
+	}
+
+	/* Valid: Dynamic connector with no parent */
+	vkms_config_connector_set_dynamic(connector_cfg1, true);
+	scoped_guard(rcu) {
+		KUNIT_EXPECT_TRUE(test, vkms_config_is_valid(config));
+	}
+
+	/* Valid: Dynamic connector with dynamic parent */
+	connector_cfg2 = vkms_config_create_connector(config);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, connector_cfg2);
+	vkms_config_connector_set_dynamic(connector_cfg2, true);
+	err = vkms_config_connector_attach_encoder(connector_cfg2, encoder_cfg);
+	KUNIT_EXPECT_EQ(test, err, 0);
+	vkms_config_connector_attach_parent(connector_cfg2, connector_cfg1);
+	scoped_guard(rcu) {
+		KUNIT_EXPECT_TRUE(test, vkms_config_is_valid(config));
+	}
+
+	/* Valid: Dynamic connector with non-dynamic parent */
+	vkms_config_connector_set_dynamic(connector_cfg1, false);
+	scoped_guard(rcu) {
+		KUNIT_EXPECT_TRUE(test, vkms_config_is_valid(config));
+	}
+
+	/* Valid: Non-dynamic connector with no parent */
+	vkms_config_connector_attach_parent(connector_cfg2, NULL);
+	scoped_guard(rcu) {
+		KUNIT_EXPECT_TRUE(test, vkms_config_is_valid(config));
+	}
+
+	/* Valid: Multiple levels of dynamic parent-child relationships */
+	vkms_config_connector_set_dynamic(connector_cfg1, true);
+	vkms_config_connector_attach_parent(connector_cfg2, connector_cfg1);
+	connector_cfg3 = vkms_config_create_connector(config);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, connector_cfg3);
+	vkms_config_connector_set_dynamic(connector_cfg3, true);
+	err = vkms_config_connector_attach_encoder(connector_cfg3, encoder_cfg);
+	KUNIT_EXPECT_EQ(test, err, 0);
+	vkms_config_connector_attach_parent(connector_cfg3, connector_cfg2);
+	scoped_guard(rcu) {
+		KUNIT_EXPECT_TRUE(test, vkms_config_is_valid(config));
+	}
+
+	vkms_config_destroy(config);
+}
+
+static void vkms_config_test_dynamic_connector_parent_loop(struct kunit *test)
+{
+	struct vkms_config *config;
+	struct vkms_config_connector *connector_cfg1, *connector_cfg2, *connector_cfg3;
+	struct vkms_config_encoder *encoder_cfg;
+	struct vkms_config_crtc *crtc_cfg;
+	struct vkms_config_plane *plane_cfg;
+	int err;
+
+	config = vkms_config_create("test");
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, config);
+
+	/* Create a complete pipeline */
+	crtc_cfg = vkms_config_create_crtc(config);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, crtc_cfg);
+
+	encoder_cfg = vkms_config_create_encoder(config);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, encoder_cfg);
+
+	connector_cfg1 = vkms_config_create_connector(config);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, connector_cfg1);
+
+	plane_cfg = vkms_config_create_plane(config);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, plane_cfg);
+
+	vkms_config_plane_set_type(plane_cfg, DRM_PLANE_TYPE_PRIMARY);
+	err = vkms_config_plane_attach_crtc(plane_cfg, crtc_cfg);
+	KUNIT_EXPECT_EQ(test, err, 0);
+
+	err = vkms_config_encoder_attach_crtc(encoder_cfg, crtc_cfg);
+	KUNIT_EXPECT_EQ(test, err, 0);
+
+	err = vkms_config_connector_attach_encoder(connector_cfg1, encoder_cfg);
+	KUNIT_EXPECT_EQ(test, err, 0);
+
+	/* Valid: Single dynamic connector with no parent */
+	vkms_config_connector_set_dynamic(connector_cfg1, true);
+	scoped_guard(rcu) {
+		KUNIT_EXPECT_TRUE(test, vkms_config_is_valid(config));
+	}
+
+	/* Valid: Two dynamic connectors in a chain */
+	connector_cfg2 = vkms_config_create_connector(config);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, connector_cfg2);
+	vkms_config_connector_set_dynamic(connector_cfg2, true);
+	err = vkms_config_connector_attach_encoder(connector_cfg2, encoder_cfg);
+	KUNIT_EXPECT_EQ(test, err, 0);
+	vkms_config_connector_attach_parent(connector_cfg2, connector_cfg1);
+	scoped_guard(rcu) {
+		KUNIT_EXPECT_TRUE(test, vkms_config_is_valid(config));
+	}
+
+	/* Invalid: Create a loop - connector2 -> connector1 -> connector2 */
+	vkms_config_connector_attach_parent(connector_cfg1, connector_cfg2);
+	scoped_guard(rcu) {
+		KUNIT_EXPECT_FALSE(test, vkms_config_is_valid(config));
+	}
+
+	/* Fix the loop */
+	vkms_config_connector_attach_parent(connector_cfg1, NULL);
+	scoped_guard(rcu) {
+		KUNIT_EXPECT_TRUE(test, vkms_config_is_valid(config));
+	}
+
+	/* Invalid: Create a longer loop - connector1 -> connector2 -> connector3 -> connector1 */
+	connector_cfg3 = vkms_config_create_connector(config);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, connector_cfg3);
+	vkms_config_connector_set_dynamic(connector_cfg3, true);
+	err = vkms_config_connector_attach_encoder(connector_cfg3, encoder_cfg);
+	KUNIT_EXPECT_EQ(test, err, 0);
+	vkms_config_connector_attach_parent(connector_cfg3, connector_cfg2);
+	vkms_config_connector_attach_parent(connector_cfg1, connector_cfg3);
+	scoped_guard(rcu) {
+		KUNIT_EXPECT_FALSE(test, vkms_config_is_valid(config));
+	}
+
+	vkms_config_destroy(config);
+}
+
+static void vkms_config_test_connector_parent_cycle_rejected(struct kunit *test)
+{
+	struct vkms_config *config;
+	struct vkms_config_connector *connector_cfg1, *connector_cfg2, *connector_cfg3;
+
+	config = vkms_config_create("test");
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, config);
+
+	connector_cfg1 = vkms_config_create_connector(config);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, connector_cfg1);
+	connector_cfg2 = vkms_config_create_connector(config);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, connector_cfg2);
+	connector_cfg3 = vkms_config_create_connector(config);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, connector_cfg3);
+
+	/* Detaching (NULL parent) never loops */
+	scoped_guard(rcu) {
+		KUNIT_EXPECT_FALSE(test,
+				  vkms_config_connector_parent_cycle(connector_cfg1, NULL));
+	}
+
+	/* Self-link is rejected */
+	scoped_guard(rcu) {
+		KUNIT_EXPECT_TRUE(test,
+				  vkms_config_connector_parent_cycle(connector_cfg1, connector_cfg1));
+	}
+
+	/* Attaching a connector with no ancestors is fine */
+	scoped_guard(rcu) {
+		KUNIT_EXPECT_FALSE(test,
+				  vkms_config_connector_parent_cycle(connector_cfg2, connector_cfg1));
+	}
+	vkms_config_connector_attach_parent(connector_cfg2, connector_cfg1);
+
+	/* A -> B -> A would loop: rejected */
+	scoped_guard(rcu) {
+		KUNIT_EXPECT_TRUE(test,
+				  vkms_config_connector_parent_cycle(connector_cfg1, connector_cfg2));
+	}
+
+	/* A longer acyclic chain C -> B -> A is fine */
+	scoped_guard(rcu) {
+		KUNIT_EXPECT_FALSE(test,
+				  vkms_config_connector_parent_cycle(connector_cfg3, connector_cfg2));
+	}
+
+	/*
+	 * If a loop already exists (created before this check was in place),
+	 * attaching into it must be rejected too, and the walk must terminate.
+	 */
+	vkms_config_connector_attach_parent(connector_cfg1, connector_cfg2);
+	scoped_guard(rcu) {
+		KUNIT_EXPECT_FALSE(test, vkms_config_is_valid(config));
+		KUNIT_EXPECT_TRUE(test,
+				  vkms_config_connector_parent_cycle(connector_cfg3, connector_cfg1));
+	}
+
+	vkms_config_destroy(config);
+}
+
 static struct kunit_case vkms_config_test_cases[] = {
 	KUNIT_CASE(vkms_config_test_empty_config),
 	KUNIT_CASE_PARAM(vkms_config_test_default_config,
@@ -1429,6 +1784,11 @@ static struct kunit_case vkms_config_test_cases[] = {
 	KUNIT_CASE(vkms_config_test_encoder_get_possible_crtcs),
 	KUNIT_CASE(vkms_config_test_connector_get_possible_encoders),
 	KUNIT_CASE(vkms_config_test_connector_status),
+	KUNIT_CASE(vkms_config_test_connector_dynamic_status),
+	KUNIT_CASE(vkms_config_test_dynamic_connector_validity),
+	KUNIT_CASE(vkms_config_test_dynamic_connector_parent_validity),
+	KUNIT_CASE(vkms_config_test_dynamic_connector_parent_loop),
+	KUNIT_CASE(vkms_config_test_connector_parent_cycle_rejected),
 	{}
 };
 
diff --git a/drivers/gpu/drm/vkms/tests/vkms_lifecycle_test.c b/drivers/gpu/drm/vkms/tests/vkms_lifecycle_test.c
index acfee0a6361f..01d8d96fa825 100644
--- a/drivers/gpu/drm/vkms/tests/vkms_lifecycle_test.c
+++ b/drivers/gpu/drm/vkms/tests/vkms_lifecycle_test.c
@@ -227,7 +227,7 @@ static void vkms_lifecycle_test_connector_ref_outlives_config(struct kunit *test
 
 	/* Simulate the rmdir while DRM hold the device */
 	vkms_config_connector_get(connector_cfg);
-	vkms_config_destroy_connector(connector_cfg);
+	vkms_config_destroy_connector(config, connector_cfg);
 	vkms_config_destroy(config);
 
 	/* The connector must survive, detached from the configuration. */
diff --git a/drivers/gpu/drm/vkms/vkms_config.c b/drivers/gpu/drm/vkms/vkms_config.c
index bc9542b60932..73c634c9da7d 100644
--- a/drivers/gpu/drm/vkms/vkms_config.c
+++ b/drivers/gpu/drm/vkms/vkms_config.c
@@ -180,7 +180,17 @@ static void vkms_config_release(struct kref *ref)
 			vkms_config_destroy_encoder(config, encoder_cfg);
 
 		list_for_each_entry_safe(connector_cfg, connector_tmp, &config->connectors, link) {
-			/* The config is dying: drop the list's reference on each connector */
+			/*
+			 * The config is dying: break the parent chain first so parent
+			 * cycles are reclaimable, then drop the list's reference on
+			 * each connector.
+			 */
+			if (connector_cfg->parent) {
+				struct vkms_config_connector *parent = connector_cfg->parent;
+
+				connector_cfg->parent = NULL;
+				vkms_config_connector_put(parent);
+			}
 			vkms_config_connector_put(connector_cfg);
 		}
 	}
@@ -509,6 +519,43 @@ static bool valid_connector_colorspaces(const struct vkms_config *config)
 	return true;
 }
 
+static bool valid_connector_parents(const struct vkms_config *config)
+{
+	struct drm_device *dev = config->dev ? &config->dev->drm : NULL;
+
+	struct vkms_config_connector *connector_cfg;
+	const struct vkms_config_connector *parent;
+	size_t num_connectors = 0;
+	size_t depth;
+
+	vkms_config_for_each_connector(config, connector_cfg)
+		num_connectors++;
+
+	vkms_config_for_each_connector(config, connector_cfg) {
+		bool expected_status = !connector_cfg->dynamic || connector_cfg->enabled;
+
+		parent = connector_cfg;
+		for (depth = 0; parent; depth++) {
+			/* A loop in the parent chain is walked more than
+			 * num_connectors times.
+			 */
+			if (depth > num_connectors) {
+				drm_info(dev, "Parents of connector should not form a loop\n");
+				return false;
+			}
+
+			if (expected_status && (!parent->dynamic || parent->enabled) != expected_status) {
+				drm_info(dev, "All parents of an enabled connector must be enabled\n");
+				return false;
+			}
+
+			parent = vkms_config_connector_get_parent(parent);
+		}
+	}
+
+	return true;
+}
+
 bool vkms_config_is_valid(const struct vkms_config *config)
 {
 	struct drm_device *dev = config->dev ? &config->dev->drm : NULL;
@@ -589,6 +636,9 @@ bool vkms_config_is_valid(const struct vkms_config *config)
 	if (!valid_connector_colorspaces(config))
 		return false;
 
+	if (!valid_connector_parents(config))
+		return false;
+
 	return true;
 }
 EXPORT_SYMBOL_IF_KUNIT(vkms_config_is_valid);
@@ -1100,6 +1150,8 @@ static void vkms_config_connector_release(struct kref *ref)
 	if (!connector_cfg->unlinked)
 		list_del_init(&connector_cfg->link);
 	vkms_config_put(connector_cfg->config);
+	if (connector_cfg->parent)
+		vkms_config_connector_put(connector_cfg->parent);
 	if (connector_cfg->edid)
 		call_rcu(&rcu_dereference_protected(connector_cfg->edid, true)->rcu, vkms_config_edid_rcu_cb);
 	kfree_rcu(connector_cfg, rcu);
@@ -1186,7 +1238,8 @@ int vkms_config_connector_set_edid(struct vkms_config_connector *connector_cfg,
 }
 EXPORT_SYMBOL_IF_KUNIT(vkms_config_connector_set_edid);
 
-void vkms_config_destroy_connector(struct vkms_config_connector *connector_cfg)
+void vkms_config_destroy_connector(struct vkms_config *config,
+				   struct vkms_config_connector *connector_cfg)
 {
 	/*
 	 * Pin the config, then unlink and drop the list's reference. If this
@@ -1195,13 +1248,79 @@ void vkms_config_destroy_connector(struct vkms_config_connector *connector_cfg)
 	 * nor free the config (pinned). list_del_rcu() because a concurrent
 	 * dump may still be walking this connector.
 	 */
-	vkms_config_get(connector_cfg->config);
+	vkms_config_get(config);
 	list_del_rcu(&connector_cfg->link);
 	connector_cfg->unlinked = true;
+	/*
+	 * The connector is logically destroyed but stays allocated
+	 * while its children still hold a reference on it; detach it
+	 * from its own parent now. Without this, a parent cycle
+	 * (accepted at link time, rejected when enabling the device)
+	 * would keep every member of the cycle alive forever, as
+	 * plain krefs cannot be reclaimed in a loop.
+	 */
+	if (connector_cfg->parent) {
+		struct vkms_config_connector *parent = connector_cfg->parent;
+
+		connector_cfg->parent = NULL;
+		vkms_config_connector_put(parent);
+	}
+
 	vkms_config_connector_put(connector_cfg);
 }
 EXPORT_SYMBOL_IF_KUNIT(vkms_config_destroy_connector);
 
+void vkms_config_connector_attach_parent(struct vkms_config_connector *connector_cfg,
+					 struct vkms_config_connector *parent)
+{
+	if (parent)
+		vkms_config_connector_get(parent);
+
+	if (connector_cfg->parent)
+		vkms_config_connector_put(connector_cfg->parent);
+
+	connector_cfg->parent = parent;
+}
+EXPORT_SYMBOL_IF_KUNIT(vkms_config_connector_attach_parent);
+
+bool vkms_config_connector_parent_cycle(const struct vkms_config_connector *connector_cfg,
+					const struct vkms_config_connector *parent_cfg)
+{
+	const struct vkms_config_connector *ancestor = parent_cfg;
+	struct vkms_config_connector *iter;
+	size_t num_connectors = 0;
+	size_t depth;
+
+	if (!parent_cfg)
+		return false;
+
+	/* Self-link */
+	if (parent_cfg == connector_cfg)
+		return true;
+
+	vkms_config_for_each_connector(connector_cfg->config, iter)
+		num_connectors++;
+
+	/*
+	 * Walk the ancestors of the prospective parent: the new chain of
+	 * @connector_cfg loops if it reaches @connector_cfg, or if it is walked
+	 * more than num_connectors times, which can only happen when a loop
+	 * already exists (same bound as valid_connector_parents()).
+	 */
+	for (depth = 0; ancestor; depth++) {
+		if (ancestor == connector_cfg)
+			return true;
+
+		if (depth > num_connectors)
+			return true;
+
+		ancestor = vkms_config_connector_get_parent(ancestor);
+	}
+
+	return false;
+}
+EXPORT_SYMBOL_IF_KUNIT(vkms_config_connector_parent_cycle);
+
 int __must_check vkms_config_connector_attach_encoder(struct vkms_config_connector *connector_cfg,
 						      struct vkms_config_encoder *encoder_cfg)
 {
diff --git a/drivers/gpu/drm/vkms/vkms_config.h b/drivers/gpu/drm/vkms/vkms_config.h
index 3e9fc95de681..ab8887b9b4b8 100644
--- a/drivers/gpu/drm/vkms/vkms_config.h
+++ b/drivers/gpu/drm/vkms/vkms_config.h
@@ -190,6 +190,13 @@ struct vkms_config_edid {
  * @possible_encoders: Array of encoders that can be used with this connector
  * @unlinked: Set when the connector was unlinked from config->connectors
  *            by vkms_config_destroy_connector()
+ * @parent: To emulate MST connector, pointer to the parent connector. Attaching
+ *          a parent takes a reference on it; the parent then stays allocated
+ *          until the child detaches or is released, even if the parent itself
+ *          is destroyed (it then stays logically detached: vkms_config_connector_get_parent()
+ *          reports NULL for it)
+ * @port_id: To emulate MST connector, this contains the physical port id. Used to
+ *           generate the PATH property.
  * @connector: Internal usage. This pointer should never be considered as valid.
  *             It can be used to store a temporary reference to a VKMS connector
  *             during device creation. This pointer is not managed by the
@@ -211,6 +218,8 @@ struct vkms_config_connector {
 	struct vkms_config_edid __rcu *edid;
 	struct xarray possible_encoders;
 	bool unlinked;
+	struct vkms_config_connector *parent;
+	u8 port_id;
 
 	/* Internal usage */
 	struct vkms_connector *connector;
@@ -440,6 +449,92 @@ static inline void vkms_config_edid_put(struct vkms_config_edid *edid)
 	if (edid)
 		kref_put(&edid->refcount, vkms_config_edid_release);
 }
+/**
+ * vkms_config_connector_attach_parent - Attach a connector to a parent connector
+ * @connector_cfg: Connector to attach
+ * @parent: Parent connector to attach @connector_cfg to. Can be NULL to detach
+ *          the current parent.
+ *
+ * Attaching takes a reference on @parent, detached or replaced parents are
+ * released. Must be called with the configuration lock held, as the release
+ * of a replaced parent can free it.
+ */
+void vkms_config_connector_attach_parent(struct vkms_config_connector *connector_cfg,
+					 struct vkms_config_connector *parent);
+
+/**
+ * vkms_config_connector_parent_cycle - Check whether attaching a parent would loop
+ * @connector_cfg: Connector that would get @parent_cfg as its parent
+ * @parent_cfg: Prospective parent connector, may be NULL
+ *
+ * Must be called with the configuration lock held.
+ *
+ * Walks the ancestor chain of @parent_cfg: attaching it to @connector_cfg
+ * makes the parent chain of @connector_cfg loop if the chain reaches
+ * @connector_cfg itself (this includes the self-link @parent_cfg ==
+ * @connector_cfg), or if the chain is longer than the number of connectors
+ * in the configuration, which can only happen if a loop already exists.
+ *
+ * Returns: true if attaching @parent_cfg to @connector_cfg would make the
+ * parent chain loop, false otherwise.
+ */
+bool vkms_config_connector_parent_cycle(const struct vkms_config_connector *connector_cfg,
+					const struct vkms_config_connector *parent_cfg);
+
+/**
+ * vkms_config_connector_get_parent - Get the parent connector of a connector
+ * @connector_cfg: Connector to get the parent from
+ *
+ * Returns:
+ * The parent connector of @connector_cfg, or NULL if none is assigned or if
+ * the parent was destroyed: a destroyed parent stays allocated while its
+ * children hold a reference on it, but is logically detached, and its
+ * children then behave as if they had no parent.
+ */
+static inline struct vkms_config_connector*
+vkms_config_connector_get_parent(const struct vkms_config_connector *connector_cfg)
+{
+	struct vkms_config_connector *parent = connector_cfg->parent;
+
+	/*
+	 * A destroyed parent is unlinked from config->connectors but stays
+	 * allocated while its children hold a reference on it. list_del_rcu()
+	 * leaves link.next pointing at the old neighbor, so list_empty() is
+	 * false for it; use the unlinked flag (set by
+	 * vkms_config_destroy_connector()) instead, plus list_empty() for the
+	 * list_del_init() done by the release path.
+	 */
+	if (parent && (parent->unlinked || list_empty(&parent->link)))
+		return NULL;
+
+	return parent;
+}
+
+/**
+ * vkms_config_connector_get_port_id() - Get the port ID for a connector
+ * @connector_cfg: Connector configuration to query
+ *
+ * Returns:
+ * The port ID for this connector.
+ */
+static inline u8
+vkms_config_connector_get_port_id(const struct vkms_config_connector *connector_cfg)
+{
+	return connector_cfg->port_id;
+}
+
+/**
+ * vkms_config_connector_set_port_id() - Set the port ID for a connector
+ * @connector_cfg: Connector configuration to modify
+ * @port_id: New port ID for this connector
+ */
+static inline void
+vkms_config_connector_set_port_id(struct vkms_config_connector *connector_cfg,
+				  u8 port_id)
+{
+	connector_cfg->port_id = port_id;
+}
+
 
 int vkms_config_connector_set_edid(struct vkms_config_connector *connector_cfg,
 				   const u8 *edid, unsigned int len);
@@ -1104,9 +1199,11 @@ void vkms_config_connector_put(struct vkms_config_connector *connector_cfg);
 
 /**
  * vkms_config_destroy_connector() - Remove and free a connector configuration
+ * @config: Configuration to remove the connector from
  * @connector_cfg: Connector configuration to destroy
  */
-void vkms_config_destroy_connector(struct vkms_config_connector *connector_cfg);
+void vkms_config_destroy_connector(struct vkms_config *config,
+				   struct vkms_config_connector *connector_cfg);
 
 /**
  * vkms_config_connector_attach_encoder - Attach a connector to an encoder
diff --git a/drivers/gpu/drm/vkms/vkms_configfs.c b/drivers/gpu/drm/vkms/vkms_configfs.c
index fd818345a927..363dc662e07e 100644
--- a/drivers/gpu/drm/vkms/vkms_configfs.c
+++ b/drivers/gpu/drm/vkms/vkms_configfs.c
@@ -1490,7 +1490,7 @@ static void connector_release(struct config_item *item)
 			if (connector->dev->enabled && connector_cfg->dynamic && connector_cfg->enabled)
 				to_remove = connector_cfg->connector;
 
-			vkms_config_destroy_connector(connector->config);
+			vkms_config_destroy_connector(connector->dev->config, connector->config);
 
 			kfree(connector);
 		}
diff --git a/drivers/gpu/drm/vkms/vkms_connector.c b/drivers/gpu/drm/vkms/vkms_connector.c
index ccc76efd8047..4282dfc79724 100644
--- a/drivers/gpu/drm/vkms/vkms_connector.c
+++ b/drivers/gpu/drm/vkms/vkms_connector.c
@@ -3,11 +3,94 @@
 #include <drm/drm_atomic_helper.h>
 #include <drm/drm_edid.h>
 #include <drm/drm_managed.h>
+#include <drm/drm_print.h>
 #include <drm/drm_probe_helper.h>
 
 #include "vkms_config.h"
 #include "vkms_connector.h"
 
+/**
+ * vkms_connector_build_path_property() - Build the PATH property string for MST connectors
+ * @connector: The connector to build the PATH property for
+ * @connector_cfg: The connector configuration
+ *
+ * The PATH property format is:
+ *     mst:<drm object ID of root connector>-<dash-separated list of port_id>
+ * For nested MST connectors, this builds the full path like mst:45-2-3-4-2
+ */
+static void vkms_connector_build_path_property(struct vkms_connector *connector,
+						       const struct vkms_config_connector *connector_cfg)
+{
+	const struct vkms_config_connector *current_cfg = connector_cfg;
+	const struct vkms_config_connector *root_cfg = NULL;
+	struct vkms_connector *root_connector = NULL;
+	char path[128]; /* Increased size for nested MST paths */
+	int len = 0;
+	u8 port_ids[16]; /* Max 16 levels of nesting */
+	int port_count = 0;
+	int i;
+
+	if (!vkms_config_connector_get_parent(connector_cfg))
+		return;
+
+	while (current_cfg) {
+		if (!vkms_config_connector_get_parent(current_cfg)) {
+			root_cfg = current_cfg;
+			break;
+		}
+
+		/*
+		 * Hard cap on the chain depth: parent links are validated when
+		 * the configuration is checked, but this walk can run while
+		 * the parent links are being modified concurrently (hot-add runs
+		 * outside config->lock), so a loop would spin forever here.
+		 * 16 levels matches the MST nesting limit of port_ids[].
+		 */
+		if (port_count >= ARRAY_SIZE(port_ids)) {
+			DRM_ERROR("vkms: connector parent chain deeper than %zu levels, possible loop\n",
+				  ARRAY_SIZE(port_ids));
+			return;
+		}
+
+		port_ids[port_count++] = current_cfg->port_id;
+
+		current_cfg = vkms_config_connector_get_parent(current_cfg);
+	}
+
+	if (!root_cfg || !root_cfg->connector)
+		return;
+
+	root_connector = root_cfg->connector;
+
+	len = snprintf(path, sizeof(path), "mst:%d", root_connector->base.base.id);
+
+	for (i = port_count - 1; i >= 0; i--) {
+		int added = snprintf(path + len, sizeof(path) - len,
+				     "-%u", port_ids[i]);
+		if (added < 0 || len + added >= sizeof(path))
+			return;
+		len += added;
+	}
+
+	drm_connector_set_path_property(&connector->base, path);
+}
+
+/**
+ * vkms_connector_update_path_properties() - Update PATH properties for all connectors
+ * @vkmsdev: VKMS device
+ *
+ * This should be called after all connectors are created to ensure parent connectors
+ * have valid DRM object IDs.
+ */
+void vkms_connector_update_path_properties(struct vkms_device *vkmsdev)
+{
+	struct vkms_config_connector *connector_cfg;
+
+	vkms_config_for_each_connector(vkmsdev->config, connector_cfg)
+		if (connector_cfg->connector)
+			vkms_connector_build_path_property(connector_cfg->connector, connector_cfg);
+}
+
 static enum drm_connector_status vkms_connector_detect(struct drm_connector *connector,
 						       bool force)
 {
@@ -118,13 +201,6 @@ static const struct drm_connector_helper_funcs vkms_conn_helper_funcs = {
 	.best_encoder = vkms_conn_best_encoder,
 };
 
-static void vkms_connector_static_cfg_release(struct drm_device *dev, void *res)
-{
-	struct vkms_connector *connector = res;
-
-	vkms_config_connector_put(connector->cfg);
-}
-
 /**
  * vkms_connector_init - Common initialization for all vkms connectors
  * @connector: Already allocated connector
@@ -165,9 +241,25 @@ static int __must_check vkms_connector_init(struct vkms_connector *connector,
 	if (connector_cfg->type == DRM_MODE_CONNECTOR_VIRTUAL)
 		drm_connector_attach_edid_property(&connector->base);
 
+	if (vkms_config_connector_get_parent(connector_cfg))
+		drm_object_attach_property(&connector->base.base,
+					   connector->base.dev->mode_config.path_property, 0);
+
 	return 0;
 }
 
+static void vkms_connector_static_cfg_release(struct drm_device *dev, void *res)
+{
+	struct vkms_connector *connector = res;
+
+	if (connector->cfg) {
+		scoped_guard(mutex, &connector->cfg->config->lock)
+			connector->cfg->connector = NULL;
+		vkms_config_connector_put(connector->cfg);
+		connector->cfg = NULL;
+	}
+}
+
 struct vkms_connector *vkms_connector_init_static(struct vkms_device *vkmsdev,
 						  struct vkms_config_connector *connector_cfg)
 {
@@ -194,8 +286,12 @@ struct vkms_connector *vkms_connector_init_static(struct vkms_device *vkmsdev,
 	vkms_config_connector_get(connector_cfg);
 	ret = drmm_add_action_or_reset(dev, vkms_connector_static_cfg_release,
 				       connector);
-	if (ret)
+	if (ret) {
+		/* The release action was not registered: drop the kref here */
+		connector->cfg = NULL;
+		vkms_config_connector_put(connector_cfg);
 		return ERR_PTR(ret);
+	}
 
 	return connector;
 }
@@ -287,6 +383,8 @@ struct vkms_connector *vkms_connector_hot_add(struct vkms_device *vkmsdev,
 		return ERR_PTR(ret);
 	}
 
+	vkms_connector_build_path_property(connector, connector_cfg);
+
 	/*
 	 * Attach the configuration before registration and serialize the
 	 * registration with in-flight probes: drm_mode_getconnector() holds
diff --git a/drivers/gpu/drm/vkms/vkms_connector.h b/drivers/gpu/drm/vkms/vkms_connector.h
index 4c09574faacf..de0431f579de 100644
--- a/drivers/gpu/drm/vkms/vkms_connector.h
+++ b/drivers/gpu/drm/vkms/vkms_connector.h
@@ -147,4 +147,13 @@ int vkms_connector_hot_attach_encoder(struct vkms_connector *connector,
 int vkms_connector_hot_detach_encoder(struct vkms_connector *connector,
 				      struct drm_encoder *encoder);
 
+/**
+ * vkms_connector_update_path_properties() - Update PATH properties for all connectors
+ * @vkmsdev: VKMS device
+ *
+ * This should be called after all connectors are created to ensure parent connectors
+ * have valid DRM object IDs.
+ */
+void vkms_connector_update_path_properties(struct vkms_device *vkmsdev);
+
 #endif /* _VKMS_CONNECTOR_H_ */
diff --git a/drivers/gpu/drm/vkms/vkms_output.c b/drivers/gpu/drm/vkms/vkms_output.c
index bd490ff81eab..a199b18f683f 100644
--- a/drivers/gpu/drm/vkms/vkms_output.c
+++ b/drivers/gpu/drm/vkms/vkms_output.c
@@ -100,20 +100,37 @@ int vkms_output_init(struct vkms_device *vkmsdev)
 			struct vkms_config_encoder *possible_encoder;
 			unsigned long idx = 0;
 
-			connector_cfg->connector = vkms_connector_init_static(vkmsdev, connector_cfg);
-			if (IS_ERR(connector_cfg->connector)) {
-				DRM_ERROR("Failed to init connector\n");
-				return PTR_ERR(connector_cfg->connector);
-			}
+			if (connector_cfg->enabled) {
+				struct vkms_connector *conn;
 
-			vkms_config_connector_for_each_possible_encoder(connector_cfg,
-									idx,
-									possible_encoder) {
-				ret = drm_connector_attach_encoder(&connector_cfg->connector->base,
-								   possible_encoder->encoder);
-				if (ret) {
-					DRM_ERROR("Failed to attach connector to encoder\n");
-					return ret;
+				conn = vkms_connector_init_static(vkmsdev, connector_cfg);
+				if (IS_ERR(conn)) {
+					DRM_ERROR("Failed to init connector\n");
+					return PTR_ERR(conn);
+				}
+
+				connector_cfg->connector = conn;
+
+				vkms_config_connector_for_each_possible_encoder(connector_cfg,
+										idx,
+										possible_encoder) {
+					/*
+					 * Device creation time: the device is not registered
+					 * yet, so no modeset can be in flight and no other
+					 * thread can hold mode_config.mutex on this device
+					 * (dev_lock serializes configfs against this path).
+					 * Taking it here keeps the connector->encoder
+					 * accesses under the same lock as the atomic path,
+					 * uniformly with the runtime attach paths.
+					 */
+					scoped_guard(mutex, &dev->mode_config.mutex)
+						ret = drm_connector_attach_encoder(
+							&connector_cfg->connector->base,
+							possible_encoder->encoder);
+					if (ret) {
+						DRM_ERROR("Failed to attach connector to encoder\n");
+						return ret;
+					}
 				}
 			}
 		}
@@ -153,6 +170,8 @@ int vkms_output_init(struct vkms_device *vkmsdev)
 				connector_cfg->connector = conn;
 			}
 		}
+
+		vkms_connector_update_path_properties(vkmsdev);
 	}
 
 	return 0;

-- 
2.56.0

