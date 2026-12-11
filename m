Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72E1E606A325
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 02:16:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I8X+5J5A
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CC97211316C;
	Fri, 11 Dec 2026 02:16:22 +0000 (UTC)
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com
 [74.125.82.182])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0CCCC11316C
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 02:16:16 +0000 (UTC)
Received: by mail-dy1-f182.google.com with SMTP id
 5a478bee46e88-387486ad5abso755676eec.0
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 18:16:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796955375; x=1797560175; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=kngzdphfKlxbOq6810N+6rQ7t0JY2bgvh5hCiig8Pos=;
 b=I8X+5J5AOiWk0X5w28OKOeQS8mvjKUWz+UDGfOExRP6i+gROwWZ6E+ucivpGNw1Y+R
 /U8XIA62DZOrN2jAYmLjA01tGE0kwRzn2RaXe/OIEkDCOfud3sIoXPiu3DS7jRSZetOe
 2EE9J1Nm1KYxlciiJu6TWrnStxFvmLOIECl2CTSsuoaV/CsaGJuH9KYMqzpz1tR+RrYr
 POrM5hN5dN3S24SQjVClwrgQc3MPL8cBdhWiTcu/DWOan0BYlKWuZZdy3XOuj2QFVy1G
 uCIbYT7MfyX2csxZwDJmVxMR3f/brVYLsKhy+eibfT4yYe6nrdiyLRHB8hYRmm5sLdPz
 5Whg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796955375; x=1797560175;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kngzdphfKlxbOq6810N+6rQ7t0JY2bgvh5hCiig8Pos=;
 b=RNazPC1+49psjJ/FEloovIw5e9nDQvdWzFmDG/jFSk2+ZI3j3cIvXKyrDcSlH3Dvr4
 HsGG9zfjL6KcUvBWIiO1gh4qP/rwra6C3TE+QlpN85Cob1uCL7uGkEeljGFZuluyaUPH
 zH9DfgXPgeYKF3rLG/dagAucMsh4Y3V2rrpmynvaLVlr6n0ZD0PAimBcfY0xP99yAlxg
 z+8qV8oS5NKkDRa/Jc29GseEJ6Y2kuMEoYUjx2g8ruFqKgWyAjabHcwjj51OtQNwX2cK
 bR3FBU6t4SsGUwWCix6dug52/eKoshfuRxaMDjXgdC5rc7xzys/2uuESwMM777c8I7ox
 gJHw==
X-Gm-Message-State: AB4q+uEst2FS+sbvZBgX47i/GD8Y7cy7V3X8CfGtWOJyj4oRm2TcTDeT
 G5amCfAUP5fB7yWwc/mlU6R7PNISlzKuc0Mj7hwSZCVMCJKW9o1bHYj3QWMS/4ex
X-Gm-Gg: AZFdTZfC2d9/5HgIImNMKghOsWgqb0RayPCDlQF1JbjD0DZPPS96i482XM6Ot9ED5SZ
 hMCu+EU5Gt1K5VUCSrYF/RT9npXKxF2AdAI1L6FSqlYi9sQ4XQWk9R5RJvwO5wu8bGZkY8uFwoO
 2yz8zSl6xKY5vq8cx5YeVJkCf5zgVDU2RVF95LpIx/y+P+YSv2UuBTP8BQHaUiRwiqEKsAZqsRZ
 n5PlHiQKQ664lB4sreZg780GXXMu2Icuq4T7Dy9fgN01s07d02fYVN5KfwPROZRPAsYppVSg6tR
 AuqYB3BH0aOw0LWzpmjgIRcp01vjsdF1Jx0a2IfBQ69ANN6ferX2IuWWSBiVD+NYg++i2QDB3Fv
 pLoDp4yb67R2JpgwMQ6ClvybEQVm78UKX9phuauRk9hgowPeym3v7HQXz6nWGgWJU/Y00fLqRJl
 8JtLWMIugs4yLMZoJfBgaFDG50CAYUeuxQyvSeck+aaybr7OnG8/UXmIRqOMInA9RU/rMQoWrgE
 08Of73CeZnTWlZYVYgV2hFiwQhu6i2v6DRhO4oXJmd5BE8WA8LEJuV7Y5IgpskHvbedAgmn4C1k
 pb05WxXmSu5FfrNzI2XeJ0QcmplHzXlbGsxyN6fZpkenuKfzBoXc2v+5Seue/9ae1xauA7I2FvU
 acstJcfuNsR84I5ED+fvcRp8Xn8wwwLWnxSP3eyE0ZpJvshRgEEQ=
X-Received: by 2002:a05:7301:e2b:b0:389:cbf4:eb31 with SMTP id
 5a478bee46e88-389e3623944mr1129933eec.8.1796955375019; 
 Thu, 10 Dec 2026 18:16:15 -0800 (PST)
Received: from localhost ([2405:201:c01e:618d:9f9e:c307:1b71:25b])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389e7769c21sm584135eec.12.2026.12.10.18.16.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 18:16:14 -0800 (PST)
From: Karthik Sarvan <karthiks1mail@gmail.com>
To: dri-devel@lists.freedesktop.org
Cc: maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, dmitry.baryshkov@oss.qualcomm.com,
 Karthik Sarvan <karthiks1mail@gmail.com>
Subject: [PATCH v2] drm/tests: connector: Check property value in connector
 state
Date: Fri, 11 Dec 2026 07:45:59 +0530
Message-ID: <20261211021559.40585-1-karthiks1mail@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

test_connector_property() currently only checks the default property
value on the base mode object and leaves a TODO to check the value in
the connector state.

Create the initial connector state in
drm_test_drm_connector_dynamic_init_properties() and use
drm_atomic_get_property() under connection_mutex to verify that
non-immutable atomic properties also read back as 0 from the state.

Export drm_atomic_get_property() via EXPORT_SYMBOL_FOR_TESTS_ONLY() so
modular KUnit builds (CONFIG_DRM_KUNIT_TEST=m) link cleanly.

Signed-off-by: Karthik Sarvan <karthiks1mail@gmail.com>
---
 drivers/gpu/drm/drm_atomic_uapi.c          |  2 ++
 drivers/gpu/drm/tests/drm_connector_test.c | 20 +++++++++++++++++++-
 2 files changed, 21 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/drm_atomic_uapi.c b/drivers/gpu/drm/drm_atomic_uapi.c
index 139210b093e8..fcacc2a382ac 100644
--- a/drivers/gpu/drm/drm_atomic_uapi.c
+++ b/drivers/gpu/drm/drm_atomic_uapi.c
@@ -36,6 +36,7 @@
 #include <drm/drm_writeback.h>
 #include <drm/drm_vblank.h>
 #include <drm/drm_colorop.h>
+#include <drm/drm_util.h>
 
 #include <linux/export.h>
 #include <linux/dma-fence.h>
@@ -1118,6 +1119,7 @@ int drm_atomic_get_property(struct drm_mode_object *obj,
 
 	return ret;
 }
+EXPORT_SYMBOL_FOR_TESTS_ONLY(drm_atomic_get_property);
 
 /*
  * The big monster ioctl
diff --git a/drivers/gpu/drm/tests/drm_connector_test.c b/drivers/gpu/drm/tests/drm_connector_test.c
index 2856294bafda..a59d82be81fc 100644
--- a/drivers/gpu/drm/tests/drm_connector_test.c
+++ b/drivers/gpu/drm/tests/drm_connector_test.c
@@ -285,7 +285,20 @@ static void test_connector_property(struct kunit *test,
 	KUNIT_EXPECT_EQ(test, ret, 0);
 	KUNIT_EXPECT_EQ(test, val, 0);
 
-	/* TODO: Check property value in the connector state. */
+	if (!(prop->flags & DRM_MODE_PROP_IMMUTABLE)) {
+		struct drm_modeset_acquire_ctx ctx;
+		uint64_t state_val = U64_MAX;
+
+		drm_modeset_acquire_init(&ctx, 0);
+		ret = drm_modeset_lock(&connector->dev->mode_config.connection_mutex, &ctx);
+		if (!ret)
+			ret = drm_atomic_get_property(&connector->base, prop, &state_val);
+		drm_modeset_drop_locks(&ctx);
+		drm_modeset_acquire_fini(&ctx);
+
+		KUNIT_EXPECT_EQ(test, ret, 0);
+		KUNIT_EXPECT_EQ(test, state_val, 0);
+	}
 }
 
 /*
@@ -305,6 +318,7 @@ static void drm_test_drm_connector_dynamic_init_properties(struct kunit *test)
 		config->tile_property,
 		config->prop_crtc_id,
 	};
+	struct drm_connector_state *state;
 	int ret;
 	int i;
 
@@ -314,6 +328,10 @@ static void drm_test_drm_connector_dynamic_init_properties(struct kunit *test)
 					 &priv->ddc);
 	KUNIT_ASSERT_EQ(test, ret, 0);
 
+	state = drm_atomic_helper_connector_create_state(connector);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, state);
+	connector->state = state;
+
 	for (i = 0; i < ARRAY_SIZE(props); i++)
 		test_connector_property(test, connector, props[i]);
 }
-- 
2.56.0

