Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A4D3606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:44:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sl8t+Z+x
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 04B4910FBC3;
	Tue,  8 Dec 2026 15:43:45 +0000 (UTC)
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8776010E89D
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 17:12:05 +0000 (UTC)
Received: by mail-dl1-f47.google.com with SMTP id
 a92af1059eb24-1b59dfe466bso1774531c88.1
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 09:12:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796404325; x=1797009125; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=CHBiR80ydxb3VjiFqwi1DOcuGqfi7l5kEOIS9BHOwjw=;
 b=sl8t+Z+xOZAX0kH7BuQnFfi7lAjIdoXt1jF4HhJSoadLH9n5m2G4C8u62LmHr36ByL
 9ta8yw3GGDEKP+RxwJMfw1cIi9+RrAW19Ne2rTBmZan+iKLRJgHsPJKjESkxY2YZkqO7
 TPFnOpjJ+X90Q2cOA9loEYfSnnVsp9ULDL3DpbIZk2kgvqMS9Zno0S9tLQ/oZ7d4MK5m
 OJ2ixaEUCICIaGIlJBf7K3aUvrVgRvSoPuIHHW4YxxRBw1r6P098X15DDF0rK/zieDMB
 GpUQx6FziOS8ONze/TlsYQ97e6vWuomepOIQYDGoQcFBykrSWBz5KpPkGsMuiUNEux4I
 Nj6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796404325; x=1797009125;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CHBiR80ydxb3VjiFqwi1DOcuGqfi7l5kEOIS9BHOwjw=;
 b=m9fBh6ZBITZe34UBcNTM4vLzhtnLfioYFCUsnj3P2gdGTW3S7xRVuODnME2dqEpJpB
 rWwE0GRRNmiWxst+cXKDXREXTXjaZhQSuXotRXME++tnubY9NFZBQR2l4jinuqHNYoGQ
 uXj5BrMBUrpakgYdhXsO655bkaEei6Vyx4YxXnkZ4VXE07W+5AeqQBGlq5wABe4qkytz
 lYS5w9p0/ZGoTQG1j4bxg/TvqPUMlq/1FScalIs9/Fa2Vq0MBQlBLXV0vfGHhQJryPvt
 lW4sIRUtz9vakRw56Qk0K4C39b+hj+79/J845SfBxnSTEXbKL5xV7ZKvzeFTp4VNK+LT
 ePWg==
X-Gm-Message-State: APuU4Z+W2/QWq7m/UWwIxk42srtWZvVYvsnwu3+mrMmwB2G4yFXD3yGc
 iXxEu8GHAxz/ycfUa1s5XTQyFKpQ6KDBfYMSwFHXTX2X79x5/jJIMMj6Tqx6AeEi
X-Gm-Gg: AZFdTZewIh9LQ+mLv6CtkTGfevFw6y8l4xjmRlJpl0PNllKsnr3SZxjpmrbWdUhOn5F
 23LyBUo2M1dchLK/A1NWoXm/7jrsB/bNCB4rpKImHi0aXZuysffbhHu3ATTi8VmQTs4F11L94yt
 Ao3aEUirFRk75N8RdVu5Q9tuFB8N64iEXztQUKq/cmNWreZbJT96M19HUu5j3Xa20P/iIjDtUKg
 BQVKOIBKXTNO/vKSzbJPGZHLoyk676bBnid7tPlg4a/bruiFDXYstCQgXwM0jO2i0ZsbF3vFlBi
 F4wLXmMZH2DdpFIcTQ9RlEy69jSvpEcfuQm3nzZ5vJfqjf6ig/iTea/4usRWDnn0ztuQJX0W2fc
 WLT+quy+bd7dsxlUuLbBajG/2OdpUJ05IQ0ckOHGdNITiQCQjTMqVRiG9GaYq5HBdIvmssOJcFd
 BgIBpvkkbqwvdWpeozB1SZjcqZnsMonYLOrIdk1z0gTSnpSeavycJs6BwUaSrlusByZf828+03b
 iuYiP5hyukZvFrYJHionVgB0G+P5JTRv/i4xp/Mv8iCrJXB58sAShJFNseEFS+QIo0ZzDVqVmgR
 5diM9HgNxk2Bl0JiivArOYy5vn+Bq0h+aUg5iRlZ1/jyQcMtFOCNQ5bTSMdsNaj0FzG8RZeVTmW
 4AbyzWb6QZ/nE9zztRvX/4zgmmzIENjBGy4nqXS5vSHIZoH0AWA==
X-Received: by 2002:a05:7022:b1d5:10b0:1b5:88bc:820f with SMTP id
 a92af1059eb24-1b5d70cee21mr2172379c88.9.1796404324442; 
 Fri, 04 Dec 2026 09:12:04 -0800 (PST)
Received: from localhost ([2405:201:c01e:618d:9f9e:c307:1b71:25b])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d646ce0fsm8062628c88.12.2026.12.04.09.12.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 09:12:03 -0800 (PST)
From: Karthik Sarvan <karthiks1mail@gmail.com>
To: dri-devel@lists.freedesktop.org
Cc: maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, dmitry.baryshkov@oss.qualcomm.com,
 Karthik Sarvan <karthiks1mail@gmail.com>
Subject: [PATCH] drm/tests: connector: Check property value in connector state
Date: Fri,  4 Dec 2026 22:41:49 +0530
Message-ID: <20261204171149.53209-1-karthiks1mail@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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

Signed-off-by: Karthik Sarvan <karthiks1mail@gmail.com>
---
 drivers/gpu/drm/tests/drm_connector_test.c | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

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

