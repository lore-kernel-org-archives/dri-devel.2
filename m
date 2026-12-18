Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1D63606A33D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 18:30:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=NFwJfTyj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1EFC211399F;
	Fri, 18 Dec 2026 18:30:29 +0000 (UTC)
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6705B1139A2
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 18:30:13 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 26A7E4E41A28;
 Fri, 18 Dec 2026 18:30:12 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id E27386044E;
 Fri, 18 Dec 2026 18:30:11 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 59019103C1945; Fri, 18 Dec 2026 19:29:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797618603; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=QLmUMxtJN28kM3TcKoh42si9Aevf7hrXUq9SL6GlbF8=;
 b=NFwJfTyjHyFB4kaIcFHbPE9q+TA2v4cgPCV2ebBEd6MfkouVd3B7EFp8YAJIwQ7oE1fdq8
 kY7aUCmR/OIvO6/UEQ7T+mVqTHt041uPri659fZtRcbP1MNMvSlIWv6T/cb4bxTsa8FJEM
 kCAOC+qYFg7i0YbCAhbxHweiZIg4RS4/0w490oyoPTIqT4uSjKOJtffrHbyFo1ICWMWXCO
 XvCmPRjKxn1FuD2FLv3mqiq1iXIvW0hq7FKbXpOt/M+puuedyTaCQNndg7uZmAnGAgug6b
 1Dmi37ywfjhCyNjzjrxM1kwMcLHyQ5DsaOU16NYUhUnOivmKLqOOqL+w+jQ7Dw==
From: Louis Chauvet <louis.chauvet@bootlin.com>
Date: Fri, 18 Dec 2026 19:28:02 +0100
Subject: [PATCH v8 13/42] drm/vkms: Add KUnit test for device lifecycle
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-vkms-all-config-v8-13-009c1c59b71a@bootlin.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=9913;
 i=louis.chauvet@bootlin.com; h=from:subject:message-id;
 bh=ISUqhlYcikNVDrwhc0gtghkTF/Wp5jPBHKjf/zo9JbM=;
 b=owEBiQJ2/ZANAwAIASCtLsZbECziAcsmYgBrJXs3tzlijK14F5lzbkiowKpl7XytAfmVJyRqT
 zaqM+epM1mJAk8EAAEIADkWIQRPj7g/vng8MQxQWQQgrS7GWxAs4gUCayV7NxsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQIK0uxlsQLOIYPw//ZRnL652bA4JLtVmLpNGYoIqtoAL3m4t
 1jCwffBecU7ogKakRkLIEqPEODokvcuGLTwFpGwT+bp22ru2jGkajpWeir/FSjix+BSfCHMsHTV
 vKrMJAQVU77VQM51r2Q5pVb9K+uxrc1fsrg8hXesw4UDFRHx8pO+FsE0iQa1tMDqJ6CcN5CgvAn
 KiPydJaAXaXaf5ANg1Qw7e0wXSdzNA76HB5JTHlPMSUl7hcacKb/6G7/OmxOeJdPMQXjsymVk31
 jyqFOoHSyylTYbWPPX9d87Hv9oUtqqRbfjnZSRd+b22+RT17b8k8PvXecNY6YH170SM391kVwZf
 ezPyUjJQqATQZkrNn2v7A/kBBy+fNBTZKsxiwRiLEVg07zIUqti/+5OA2RxHUs34cJgxlzm6fmy
 DYFkKjZB5Zd/B27O68x5Je+RqKbiOcxKWRBM2ZoXp2PGaZbUaialB6BshesUVeYq+xnlQu9jl3D
 1mvM08UshxjFoM4AAgzctu2Mb8S69M2+Fx0yfAoB75kNBM55XDerK3bwUsFJgNTaOQF81zUhyXF
 tSKZDXXGvoGBdtTerJy9mTV1prZuvknPt7p0lIRn/tDmaveAMO9DtZvaHGWdYPnH3XV8ipA8Zjz
 LACVm8BsQAnhQ8f2SB5E6R1ryifsEbv+ucJhoIG5XtM/O8ei9WTk=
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

The configuration objects are now reference-counted and their lifetime is
driven by explicit get/put calls. Add tests aiming to spot UAF and leaks
using KASAN.

Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>
---
 drivers/gpu/drm/vkms/tests/Makefile              |   3 +-
 drivers/gpu/drm/vkms/tests/vkms_lifecycle_test.c | 264 +++++++++++++++++++++++
 drivers/gpu/drm/vkms/vkms_drv.c                  |   3 +
 3 files changed, 269 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/vkms/tests/Makefile b/drivers/gpu/drm/vkms/tests/Makefile
index d4d9ba8d4c54..a7810a12c9c8 100644
--- a/drivers/gpu/drm/vkms/tests/Makefile
+++ b/drivers/gpu/drm/vkms/tests/Makefile
@@ -3,6 +3,7 @@
 vkms-kunit-tests-y := \
 	vkms_config_test.o \
 	vkms_format_test.o \
-	vkms_color_test.o
+	vkms_color_test.o \
+	vkms_lifecycle_test.o \
 
 obj-$(CONFIG_DRM_VKMS_KUNIT_TEST) += vkms-kunit-tests.o
diff --git a/drivers/gpu/drm/vkms/tests/vkms_lifecycle_test.c b/drivers/gpu/drm/vkms/tests/vkms_lifecycle_test.c
new file mode 100644
index 000000000000..acfee0a6361f
--- /dev/null
+++ b/drivers/gpu/drm/vkms/tests/vkms_lifecycle_test.c
@@ -0,0 +1,264 @@
+// SPDX-License-Identifier: GPL-2.0+
+
+#include <kunit/test.h>
+#include <linux/string.h>
+
+#include "../vkms_config.h"
+#include "../vkms_drv.h"
+
+MODULE_IMPORT_NS("EXPORTED_FOR_KUNIT_TESTING");
+
+#define LIFECYCLE_ITERATIONS 50
+#define STRESS_ITERATIONS    500
+
+/*
+ * vkms_init() may already have registered a device named DEFAULT_DEVICE_NAME,
+ * so give each test configuration its own name: vkms_create() fails with
+ * -EEXIST otherwise.
+ */
+static void vkms_lifecycle_test_set_unique_name(struct kunit *test,
+						struct vkms_config *config,
+						const char *name)
+{
+	const char *new_name = kstrdup_const(name, GFP_KERNEL);
+
+	KUNIT_ASSERT_NOT_NULL(test, new_name);
+	kfree_const(config->dev_name);
+	config->dev_name = new_name;
+}
+
+static void vkms_lifecycle_test_create_destroy_default(struct kunit *test)
+{
+	struct vkms_config *config;
+	int ret, i;
+
+	for (i = 0; i < LIFECYCLE_ITERATIONS; i++) {
+		config = vkms_config_default_create(true, true, false, false);
+		KUNIT_ASSERT_NOT_ERR_OR_NULL(test, config);
+		vkms_lifecycle_test_set_unique_name(test, config, test->name);
+
+		ret = vkms_create(config);
+		KUNIT_ASSERT_EQ(test, ret, 0);
+
+		vkms_destroy(config);
+		vkms_config_destroy(config);
+	}
+}
+
+static void vkms_lifecycle_test_create_destroy_with_overlay(struct kunit *test)
+{
+	struct vkms_config *config;
+	int ret, i;
+
+	for (i = 0; i < LIFECYCLE_ITERATIONS; i++) {
+		config = vkms_config_default_create(true, true, true, false);
+		KUNIT_ASSERT_NOT_ERR_OR_NULL(test, config);
+		vkms_lifecycle_test_set_unique_name(test, config, test->name);
+
+		ret = vkms_create(config);
+		KUNIT_ASSERT_EQ(test, ret, 0);
+
+		vkms_destroy(config);
+		vkms_config_destroy(config);
+	}
+}
+
+static void vkms_lifecycle_test_create_destroy_with_pipeline(struct kunit *test)
+{
+	struct vkms_config *config;
+	int ret, i;
+
+	for (i = 0; i < LIFECYCLE_ITERATIONS; i++) {
+		config = vkms_config_default_create(true, true, true, true);
+		KUNIT_ASSERT_NOT_ERR_OR_NULL(test, config);
+		vkms_lifecycle_test_set_unique_name(test, config, test->name);
+
+		ret = vkms_create(config);
+		KUNIT_ASSERT_EQ(test, ret, 0);
+
+		vkms_destroy(config);
+		vkms_config_destroy(config);
+	}
+}
+
+static void vkms_lifecycle_test_create_destroy_minimal(struct kunit *test)
+{
+	struct vkms_config *config;
+	int ret, i;
+
+	for (i = 0; i < LIFECYCLE_ITERATIONS; i++) {
+		config = vkms_config_default_create(false, false, false, false);
+		KUNIT_ASSERT_NOT_ERR_OR_NULL(test, config);
+		vkms_lifecycle_test_set_unique_name(test, config, test->name);
+
+		ret = vkms_create(config);
+		KUNIT_ASSERT_EQ(test, ret, 0);
+
+		vkms_destroy(config);
+		vkms_config_destroy(config);
+	}
+}
+
+static void vkms_lifecycle_test_create_destroy_writeback(struct kunit *test)
+{
+	struct vkms_config *config;
+	int ret, i;
+
+	for (i = 0; i < LIFECYCLE_ITERATIONS; i++) {
+		config = vkms_config_default_create(false, true, false, false);
+		KUNIT_ASSERT_NOT_ERR_OR_NULL(test, config);
+		vkms_lifecycle_test_set_unique_name(test, config, test->name);
+
+		ret = vkms_create(config);
+		KUNIT_ASSERT_EQ(test, ret, 0);
+
+		vkms_destroy(config);
+		vkms_config_destroy(config);
+	}
+}
+
+static void vkms_lifecycle_test_stress_many_cycles(struct kunit *test)
+{
+	struct vkms_config *config;
+	int ret, i;
+
+	for (i = 0; i < STRESS_ITERATIONS; i++) {
+		config = vkms_config_default_create(true, true, true, false);
+		KUNIT_ASSERT_NOT_ERR_OR_NULL(test, config);
+		vkms_lifecycle_test_set_unique_name(test, config, test->name);
+
+		ret = vkms_create(config);
+		KUNIT_ASSERT_EQ(test, ret, 0);
+
+		vkms_destroy(config);
+		vkms_config_destroy(config);
+	}
+}
+
+static void vkms_lifecycle_test_interleaved_create_destroy(struct kunit *test)
+{
+	struct vkms_config *configs[5];
+	char name[64];
+	int ret, i, j;
+
+	for (j = 0; j < 20; j++) {
+		for (i = 0; i < 5; i++) {
+			configs[i] = vkms_config_default_create(i & 1, i & 2, i & 4, false);
+			KUNIT_ASSERT_NOT_ERR_OR_NULL(test, configs[i]);
+
+			snprintf(name, sizeof(name), "%s-%d", test->name, i);
+			vkms_lifecycle_test_set_unique_name(test, configs[i], name);
+
+			ret = vkms_create(configs[i]);
+			KUNIT_ASSERT_EQ(test, ret, 0);
+		}
+
+		for (i = 4; i >= 0; i--) {
+			vkms_destroy(configs[i]);
+			vkms_config_destroy(configs[i]);
+		}
+	}
+}
+
+static void vkms_lifecycle_test_destroy_uncreated_device(struct kunit *test)
+{
+	struct vkms_config *config;
+
+	config = vkms_config_default_create(true, true, false, false);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, config);
+
+	KUNIT_ASSERT_NULL(test, config->dev);
+
+	vkms_config_destroy(config);
+}
+
+static void vkms_lifecycle_test_double_destroy(struct kunit *test)
+{
+	struct vkms_config *config;
+	int ret;
+
+	config = vkms_config_default_create(true, true, false, false);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, config);
+	vkms_lifecycle_test_set_unique_name(test, config, test->name);
+
+	ret = vkms_create(config);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	vkms_destroy(config);
+	KUNIT_ASSERT_NULL(test, config->dev);
+
+	vkms_config_destroy(config);
+}
+
+static void vkms_lifecycle_test_create_after_destroy(struct kunit *test)
+{
+	struct vkms_config *config;
+	int ret, i;
+
+	for (i = 0; i < 20; i++) {
+		config = vkms_config_default_create(true, true, false, false);
+		KUNIT_ASSERT_NOT_ERR_OR_NULL(test, config);
+		vkms_lifecycle_test_set_unique_name(test, config, test->name);
+
+		ret = vkms_create(config);
+		KUNIT_ASSERT_EQ(test, ret, 0);
+
+		vkms_destroy(config);
+
+		ret = vkms_create(config);
+		KUNIT_ASSERT_EQ(test, ret, 0);
+
+		vkms_destroy(config);
+		vkms_config_destroy(config);
+	}
+}
+
+static void vkms_lifecycle_test_connector_ref_outlives_config(struct kunit *test)
+{
+	struct vkms_config_connector *connector_cfg;
+	struct vkms_config *config;
+
+	config = vkms_config_default_create(false, false, false, false);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, config);
+	KUNIT_ASSERT_FALSE(test, list_empty(&config->connectors));
+
+	connector_cfg = list_first_entry(&config->connectors,
+					 struct vkms_config_connector, link);
+
+	/* Simulate the rmdir while DRM hold the device */
+	vkms_config_connector_get(connector_cfg);
+	vkms_config_destroy_connector(connector_cfg);
+	vkms_config_destroy(config);
+
+	/* The connector must survive, detached from the configuration. */
+	KUNIT_EXPECT_EQ(test, kref_read(&connector_cfg->refcnt), 1);
+	KUNIT_EXPECT_TRUE(test, connector_cfg->unlinked);
+
+	/* Last reference: connector and configuration are freed here. */
+	vkms_config_connector_put(connector_cfg);
+}
+
+static struct kunit_case vkms_lifecycle_test_cases[] = {
+	KUNIT_CASE(vkms_lifecycle_test_create_destroy_default),
+	KUNIT_CASE(vkms_lifecycle_test_create_destroy_with_overlay),
+	KUNIT_CASE(vkms_lifecycle_test_create_destroy_with_pipeline),
+	KUNIT_CASE(vkms_lifecycle_test_create_destroy_minimal),
+	KUNIT_CASE(vkms_lifecycle_test_create_destroy_writeback),
+	KUNIT_CASE(vkms_lifecycle_test_stress_many_cycles),
+	KUNIT_CASE(vkms_lifecycle_test_interleaved_create_destroy),
+	KUNIT_CASE(vkms_lifecycle_test_destroy_uncreated_device),
+	KUNIT_CASE(vkms_lifecycle_test_double_destroy),
+	KUNIT_CASE(vkms_lifecycle_test_create_after_destroy),
+	KUNIT_CASE(vkms_lifecycle_test_connector_ref_outlives_config),
+	{}
+};
+
+static struct kunit_suite vkms_lifecycle_test_suite = {
+	.name = "vkms-lifecycle",
+	.test_cases = vkms_lifecycle_test_cases,
+};
+
+kunit_test_suite(vkms_lifecycle_test_suite);
+
+MODULE_LICENSE("GPL");
+MODULE_DESCRIPTION("KUnit test for VKMS device lifecycle, aiming to catch UAF and memory issues");
diff --git a/drivers/gpu/drm/vkms/vkms_drv.c b/drivers/gpu/drm/vkms/vkms_drv.c
index 7e4ae3ac0841..acce85230544 100644
--- a/drivers/gpu/drm/vkms/vkms_drv.c
+++ b/drivers/gpu/drm/vkms/vkms_drv.c
@@ -18,6 +18,7 @@
 #include <drm/drm_atomic.h>
 #include <drm/drm_atomic_helper.h>
 #include <drm/drm_colorop.h>
+#include <kunit/visibility.h>
 #include <drm/drm_drv.h>
 #include <drm/drm_fbdev_shmem.h>
 #include <drm/drm_file.h>
@@ -225,6 +226,7 @@ static int __vkms_create(struct vkms_config *config)
 	faux_device_destroy(fdev);
 	return ret;
 }
+EXPORT_SYMBOL_IF_KUNIT(vkms_create);
 
 int vkms_create(struct vkms_config *config)
 {
@@ -289,6 +291,7 @@ static void __vkms_destroy(struct vkms_config *config)
 
 	vkms_config_put(config);
 }
+EXPORT_SYMBOL_IF_KUNIT(vkms_destroy);
 
 void vkms_destroy(struct vkms_config *config)
 {

-- 
2.56.0

