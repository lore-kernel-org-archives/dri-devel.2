Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2237C606A32E
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 12:59:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BgzuDxkC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8A4F210FE96;
	Tue, 15 Dec 2026 12:59:08 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DC7B010FE96
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 12:59:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C413440857;
 Tue, 15 Dec 2026 12:59:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00EFE1F0156A;
 Tue, 15 Dec 2026 12:59:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797339541;
 bh=KkHJtuafCFjr3PxXOBzn6vFLjGFAQW8R8rgjPn6pjok=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=BgzuDxkC0wh6x3QQw5oMPUZTaAcU5JkMyV1ZlKrZBpAqOXLcM6sNSxFOPkY5EP0Xt
 C9TBsktopCv9/5d2wo9duSaKfMESntWxwAGUlg1AqDq1GPE5G9W0jLAAjJ5xeVHfSt
 6bhtSavfv6QBM6g1XJ8vYvhKm1cFYBt8OZhSk/lh/ugXCQ7vZ0hNuXBK4KO7EFHIq6
 3yAc6f8vUJ6oQD+MWI61GCkHPqZElXZAOHRmI76RqcJf12GD3RpWR1vfdtSjJNhDLn
 34uqECXJmNy2fKoDVBL91xA6NcsX7i7RUMfXDc61b3JtAIMhMlvv63xw0fdiM9IxiF
 3TUWyp0BeTjqg==
From: Maxime Ripard <mripard@kernel.org>
Date: Tue, 15 Dec 2026 13:58:39 +0100
Subject: [PATCH v14 04/10] drm/tests: kunit: Add a modeset acquire context
 helper
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-drm-reset-state-flag-v14-4-40835a6ec943@kernel.org>
References: <20261215-drm-reset-state-flag-v14-0-40835a6ec943@kernel.org>
In-Reply-To: <20261215-drm-reset-state-flag-v14-0-40835a6ec943@kernel.org>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, 
 Melissa Wen <melissa.srw@gmail.com>
Cc: Daniel Stone <daniels@collabora.com>, 
 Harry Wentland <harry.wentland@amd.com>, 
 Jocelyn Falempe <jfalempe@redhat.com>, 
 =?utf-8?q?Jonas_=C3=85dahl?= <jadahl@redhat.com>, 
 =?utf-8?q?Michel_D=C3=A4nzer?= <mdaenzer@redhat.com>, 
 Pekka Paalanen <pekka.paalanen@collabora.com>, 
 Sebastian Wick <sebastian.wick@redhat.com>, Simon Ser <contact@emersion.fr>, 
 Victoria Brekenfeld <victoria@system76.com>, 
 Xaver Hugl <xaver.hugl@kde.org>, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Maxime Ripard <mripard@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3763; i=mripard@kernel.org;
 h=from:subject:message-id; bh=neDZzSKnjoI6jGYTkorsef25brzoguDOiJLM3Sp81hY=;
 b=owGbwMvMwCmsHn9OcpHtvjLG02pJDNmKlo1ri7omMXRnRxknivtyPDk1Y1v+xg93PuhXTfviN
 P1Ryg25jqksDMKcDLJiiixPZMJOL29fXOVgv/IHzBxWJpAhDFycAjARWyPG+syj51O+ZX75toBh
 n+N6fbGvLAV/3pROOm3+pHrHyRN1ld8EtnufWv6Y8dXqlgt+Z+1eVDE2nJQRb0gptOx45f7JRcZ
 x/wOhr3te6HzXsn+gcbica832yE617K0LZs/cN9tb7torpbx8AA==
X-Developer-Key: i=mripard@kernel.org; a=openpgp;
 fpr=BE5675C37E818C8B5764241C254BCFC56BF6CE8D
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Tests taking modeset locks usually keep their acquire context on the
stack, and drop the locks and finalize the context at the end of the
test.

However, a failed KUNIT_ASSERT_*() leaves the test thread without
unwinding its stack, so the cleanup at the end of the test never runs.
The thread then exits with the locks held, which trips lockdep, and
drm_modeset_lock_fini() complains about the locks still being linked
to the context when the device gets torn down.

Add drm_kunit_helper_acquire_ctx_alloc() that allocates and
initializes an acquire context with the flags requested by the caller,
and ties its cleanup to the test so that the locks are always dropped,
whether the test runs to completion or aborts.

Signed-off-by: Maxime Ripard <mripard@kernel.org>
---
 drivers/gpu/drm/tests/drm_kunit_helpers.c | 47 +++++++++++++++++++++++++++++++
 include/drm/drm_kunit_helpers.h           |  3 ++
 2 files changed, 50 insertions(+)

diff --git a/drivers/gpu/drm/tests/drm_kunit_helpers.c b/drivers/gpu/drm/tests/drm_kunit_helpers.c
index 5fdffbf78245..d38d3155617d 100644
--- a/drivers/gpu/drm/tests/drm_kunit_helpers.c
+++ b/drivers/gpu/drm/tests/drm_kunit_helpers.c
@@ -203,10 +203,57 @@ drm_kunit_helper_atomic_state_alloc(struct kunit *test,
 
 	return state;
 }
 EXPORT_SYMBOL_GPL(drm_kunit_helper_atomic_state_alloc);
 
+static void kunit_action_drm_modeset_acquire_fini(void *ptr)
+{
+	struct drm_modeset_acquire_ctx *ctx = ptr;
+
+	drm_modeset_drop_locks(ctx);
+	drm_modeset_acquire_fini(ctx);
+}
+
+/**
+ * drm_kunit_helper_acquire_ctx_alloc - Allocates a modeset acquire context
+ * @test: The test context object
+ * @flags: Flags to pass to drm_modeset_acquire_init()
+ *
+ * Allocates and initializes a modeset acquire context.
+ *
+ * The context is tied to the kunit test context: the locks it holds
+ * are dropped and the context is finalized at the end of the test, so
+ * we must not call drm_modeset_drop_locks() or drm_modeset_acquire_fini()
+ * on it. Since a failed KUNIT_ASSERT_*() leaves the test without
+ * unwinding its stack, this also makes sure that the locks are dropped
+ * when the test aborts.
+ *
+ * Returns:
+ * An ERR_PTR on error, a pointer to the newly allocated context otherwise
+ */
+struct drm_modeset_acquire_ctx *
+drm_kunit_helper_acquire_ctx_alloc(struct kunit *test, uint32_t flags)
+{
+	struct drm_modeset_acquire_ctx *ctx;
+	int ret;
+
+	ctx = kunit_kzalloc(test, sizeof(*ctx), GFP_KERNEL);
+	if (!ctx)
+		return ERR_PTR(-ENOMEM);
+
+	drm_modeset_acquire_init(ctx, flags);
+
+	ret = kunit_add_action_or_reset(test,
+					kunit_action_drm_modeset_acquire_fini,
+					ctx);
+	if (ret)
+		return ERR_PTR(ret);
+
+	return ctx;
+}
+EXPORT_SYMBOL_GPL(drm_kunit_helper_acquire_ctx_alloc);
+
 static const uint32_t default_plane_formats[] = {
 	DRM_FORMAT_XRGB8888,
 };
 
 static const uint64_t default_plane_modifiers[] = {
diff --git a/include/drm/drm_kunit_helpers.h b/include/drm/drm_kunit_helpers.h
index 6aafaeeacf32..91e7cb4e0727 100644
--- a/include/drm/drm_kunit_helpers.h
+++ b/include/drm/drm_kunit_helpers.h
@@ -104,10 +104,13 @@ __drm_kunit_helper_alloc_drm_device(struct kunit *test,
 struct drm_atomic_commit *
 drm_kunit_helper_atomic_state_alloc(struct kunit *test,
 				    struct drm_device *drm,
 				    struct drm_modeset_acquire_ctx *ctx);
 
+struct drm_modeset_acquire_ctx *
+drm_kunit_helper_acquire_ctx_alloc(struct kunit *test, uint32_t flags);
+
 struct drm_plane *
 drm_kunit_helper_create_primary_plane(struct kunit *test,
 				      struct drm_device *drm,
 				      const struct drm_plane_funcs *funcs,
 				      const struct drm_plane_helper_funcs *helper_funcs,

-- 
2.56.1

