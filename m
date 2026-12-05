Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC2EE606A322
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 06:34:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IZsgpCz3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2F1E310E345;
	Sat,  5 Dec 2026 06:34:30 +0000 (UTC)
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com
 [209.85.161.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DD0C410E238
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 06:34:23 +0000 (UTC)
Received: by mail-oo1-f43.google.com with SMTP id
 006d021491bc7-703be215729so709654eaf.1
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 22:34:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796452463; x=1797057263; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Pf/LMyaEwwqCd2jeF6K7zqINFVlvKxlmhr0o/Yud0jY=;
 b=IZsgpCz3fdYUFVsTJHH1pwE6BdFIxa7pqZceO8F8BBO8aTEkGAobtgAVIYfJJ98i+w
 ZQLb1ymWBH61eNIPM69N9o7azZdJtW0Y082fz4c2Mnc2f4vP8wNHVnFwNiQTpDbbzuQK
 tp+48mtAPdEe3cLVfrVJotK/63Z9ShH8ubZgZ4wiycIUj6UIiHps7w4gGoQT9AMx2+8P
 BXnDj/tBeH+KeQRi6BwcB+Z/wetQxAJG9sqtw+HglY3IEi5X18apJLfzSsbnwZAptEIc
 JDEevW+21PpcXAdSrTJKVW7dWzPNmL7fGXunuGBHRlvExkdNyVK3XMWmvwYydIiez6iF
 9fWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796452463; x=1797057263;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Pf/LMyaEwwqCd2jeF6K7zqINFVlvKxlmhr0o/Yud0jY=;
 b=pB7784QvN1YwQzrXmZlELJ+CmNF/mF5z0s2N27eTokD7zRTgIhxMvzlqec9BQbuHqs
 MDCndz/hJXXyZ9+af8pl3gyVkvyP/tzcPD/HnldBIPVBUD9w0M5XVm2vF6LDxyWvCGyu
 XS45NsuduBxT3bVpPkfNGYxKZrvGrI+NeCRBQU/g7AFtzK1yhU/ABYfiJgIXgt5Cb8O8
 5mR/VrxcuRpfN5Uf8CIqGPh7iXKuciajOYRNcRd7LIPYHONiy4iO/bP9CjTPBNV5L5dE
 lJxjr4eoW5gYyPUMuySI6agi6ZoCy1SU2P1U/qBDkVvoT+mjyU8rKRgcrS72DKlivh1I
 7w6w==
X-Gm-Message-State: APuU4Z+96tRb44mugOiDtaSpEdDPIsEjA8oF5wyYWqbtxAvlXGnPJdwV
 kR5dqKzfQxB2DcEd8RX8+AMLkBfcaBdKwriRWE87iugRNDlL89S1iPB4rgHRg0pG
X-Gm-Gg: AZFdTZexZSkQVTfvl9OPQic1ua7VKx2QFf4PFertf9LFbKXwIua2AWhSQjIJkCSqGCR
 nxVXyHsQNSNqWdecU64tPJMjhCvFnqopZvEh+eqyF15DGRlwr2u9JTdrDAwcl5tgobHPmxtnOlx
 mTUdHtcyK/jvSX4Em4vOcwmcka8EjTarjUsHKKUq5lvvu0OtIAgpoKTxRUW5Zil531xlumS4PDh
 mvvrwijyszaDGmoWpFormsh83uu6+2c/juUwQTCJNa2h0D+7k0qqFa8hQqkpTXnjwjl2Kriw8lh
 YGl9yUbRl7i2Btc7o611sWJis1MWt9h56a2lg4n4savfn1yfWQ3UmnHGXPNdnRAomSTcYdcQhHM
 u+u1LoDbspH+fWyUdn9/Dn55Xeqhkhpyodb1uRPxQ+JjyZ8vpLkOxDMjZfc28hqgef5B10g+oNI
 m2Ut5AIOWOndoRMZAUH1SaZbY0FlRS1uTmKJ90L5VtKHNZvXXKX5OHWQupc7Z2HtEw3lO0qEIMv
 naE91je/DQtFd40GqTZjxf4yMaRLxByNKBjlqHlVWqk5wGTRAb9R1ZO+X7FBD7IKxHwEaU0E5d8
 sB4S/bs4cbGTZYWLeLgYNbADUg2/XiijeKKFu0ojHUwxiihwXdh6oAG7TqyLelUsakChTG5I6TY
 //tBOpsJHdg==
X-Received: by 2002:a05:6820:1353:b0:71b:1d8c:af83 with SMTP id
 006d021491bc7-71bf18d102emr4262000eaf.0.1796452462800; 
 Fri, 04 Dec 2026 22:34:22 -0800 (PST)
Received: from localhost.localdomain ([72.12.197.23])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-863f815e97asm4511615a34.1.2026.12.04.22.34.22
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 04 Dec 2026 22:34:22 -0800 (PST)
From: Aditya Tipre <tipreaditya@gmail.com>
To: dri-devel@lists.freedesktop.org
Cc: virtualization@lists.linux.dev, airlied@redhat.com, kraxel@redhat.com,
 dmitry.osipenko@collabora.com, gurchetansingh@chromium.org,
 olvaffe@gmail.com, tipreaditya@gmail.com
Subject: [RFC PATCH 2/2] drm/virtio: test transfer and damage history
Date: Sat,  5 Dec 2026 01:33:21 -0500
Message-ID: <20261205063321.56168-3-tipreaditya@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261205063321.56168-1-tipreaditya@gmail.com>
References: <20261205063321.56168-1-tipreaditya@gmail.com>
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add KUnit coverage for transfer ownership, response validation,
cancellation, bounded history, buffer reuse, writer invalidation,
counter exhaustion, and out-of-order completions.

Run 500 randomized updates across three simulated host buffers. Apply
the planned upload when needed and compare the selected host buffer
with the complete reference scene after each update.

OpenAI Codex assisted with test design and implementation.

Signed-off-by: Aditya Tipre <tipreaditya@gmail.com>

---
diff --git a/drivers/gpu/drm/virtio/Kconfig b/drivers/gpu/drm/virtio/Kconfig
--- a/drivers/gpu/drm/virtio/Kconfig
+++ b/drivers/gpu/drm/virtio/Kconfig
@@ -23,3 +23,15 @@
 	   required.
 
 	   If unsure, say Y.
+
+config DRM_VIRTIO_GPU_KUNIT_TEST
+	bool "KUnit tests for virtio GPU transfers and damage" if !KUNIT_ALL_TESTS
+	depends on DRM_VIRTIO_GPU && KUNIT=y
+	default KUNIT_ALL_TESTS
+	help
+	  Test transfer completion validation, resource lifetime and bounded
+	  damage history without requiring a virtio GPU device. The tests cover
+	  malformed and reordered responses, writer invalidation, buffer reuse
+	  and randomized damage accumulation.
+
+	  If unsure, say N.
diff --git a/drivers/gpu/drm/virtio/Makefile b/drivers/gpu/drm/virtio/Makefile
--- a/drivers/gpu/drm/virtio/Makefile
+++ b/drivers/gpu/drm/virtio/Makefile
@@ -9,4 +9,7 @@
 	virtgpu_ioctl.o virtgpu_prime.o virtgpu_trace_points.o virtgpu_submit.o \
 	virtgpu_transfer.o virtgpu_damage.o
 
+virtio-gpu-$(CONFIG_DRM_VIRTIO_GPU_KUNIT_TEST) += tests/virtgpu_transfer_test.o
+virtio-gpu-$(CONFIG_DRM_VIRTIO_GPU_KUNIT_TEST) += tests/virtgpu_damage_test.o
+
 obj-$(CONFIG_DRM_VIRTIO_GPU) += virtio-gpu.o
diff --git a/drivers/gpu/drm/virtio/tests/virtgpu_damage_test.c b/drivers/gpu/drm/virtio/tests/virtgpu_damage_test.c
new file mode 100644
--- /dev/null
+++ b/drivers/gpu/drm/virtio/tests/virtgpu_damage_test.c
@@ -0,0 +1,542 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+#include <kunit/test.h>
+
+#include "../virtgpu_transfer.h"
+
+struct damage_test {
+	struct virtio_gpu_device *vgdev;
+	struct virtio_gpu_object bo[3];
+	struct drm_framebuffer fb;
+	struct virtio_gpu_plane_state state;
+	bool modeset;
+};
+
+static int damage_test_init(struct kunit *test)
+{
+	struct damage_test *ctx = kunit_kzalloc(test, sizeof(*ctx), GFP_KERNEL);
+
+	if (!ctx)
+		return -ENOMEM;
+	ctx->vgdev = kunit_kzalloc(test, sizeof(*ctx->vgdev), GFP_KERNEL);
+	if (!ctx->vgdev)
+		return -ENOMEM;
+	test->priv = ctx;
+	spin_lock_init(&ctx->vgdev->ctrlq.qlock);
+	virtio_gpu_transfer_init(ctx->vgdev);
+	ctx->vgdev->damage_enabled = true;
+	ctx->vgdev->num_scanouts = 1;
+	ctx->fb.width = 640;
+	ctx->fb.height = 480;
+	return 0;
+}
+
+static struct virtio_gpu_transfer damage_test_begin(struct kunit *test, u32 bo,
+						   struct drm_rect damage)
+{
+	struct damage_test *ctx = test->priv;
+	struct virtio_gpu_plane_state old = ctx->state;
+	struct virtio_gpu_transfer transfer = {
+		.bo = &ctx->bo[bo],
+		.damage = true,
+		.full = DRM_RECT_INIT(0, 0, ctx->fb.width, ctx->fb.height),
+		.pitch = ctx->fb.width * 4,
+	};
+
+	ctx->state = (struct virtio_gpu_plane_state) {
+		.base.fb = &ctx->fb,
+		.damage_eligible = true,
+		.frame_damage = damage,
+	};
+	KUNIT_EXPECT_TRUE(test, virtio_gpu_damage_begin(ctx->vgdev, 0, &ctx->state,
+						      &old, ctx->modeset));
+	ctx->modeset = false;
+	transfer.stamp.cookie = ctx->state.damage_cookie;
+	return transfer;
+}
+
+static bool damage_test_plan(struct kunit *test, struct virtio_gpu_transfer *transfer)
+{
+	struct damage_test *ctx = test->priv;
+	bool copy;
+
+	spin_lock(&ctx->vgdev->ctrlq.qlock);
+	copy = virtio_gpu_damage_plan(ctx->vgdev, transfer);
+	spin_unlock(&ctx->vgdev->ctrlq.qlock);
+	return copy;
+}
+
+static void damage_test_submit(struct kunit *test, struct virtio_gpu_transfer *transfer)
+{
+	struct damage_test *ctx = test->priv;
+
+	spin_lock(&ctx->vgdev->ctrlq.qlock);
+	virtio_gpu_damage_submitted(ctx->vgdev, transfer);
+	ctx->vgdev->transfer_count[0]++;
+	spin_unlock(&ctx->vgdev->ctrlq.qlock);
+}
+
+static void damage_test_reply(struct kunit *test, struct virtio_gpu_transfer *transfer,
+			      bool matched, bool success)
+{
+	struct damage_test *ctx = test->priv;
+
+	spin_lock(&ctx->vgdev->ctrlq.qlock);
+	virtio_gpu_damage_completed(ctx->vgdev, transfer, matched, success);
+	if (matched)
+		ctx->vgdev->transfer_count[0]--;
+	spin_unlock(&ctx->vgdev->ctrlq.qlock);
+}
+
+static void damage_test_complete(struct kunit *test, struct virtio_gpu_transfer *transfer)
+{
+	if (damage_test_plan(test, transfer)) {
+		damage_test_submit(test, transfer);
+		damage_test_reply(test, transfer, true, true);
+	}
+}
+
+static void damage_test_rect(struct kunit *test, const struct drm_rect *actual,
+			     struct drm_rect expected)
+{
+	KUNIT_EXPECT_TRUE_MSG(test, drm_rect_equals(actual, &expected),
+		"got %d,%d-%d,%d expected %d,%d-%d,%d", actual->x1, actual->y1,
+		actual->x2, actual->y2, expected.x1, expected.y1, expected.x2, expected.y2);
+}
+
+static void damage_test_first_and_reuse(struct kunit *test)
+{
+	struct damage_test *ctx = test->priv;
+	struct virtio_gpu_transfer transfer;
+	struct drm_rect small = DRM_RECT_INIT(10, 20, 32, 32);
+
+	transfer = damage_test_begin(test, 0, small);
+	damage_test_complete(test, &transfer);
+	damage_test_rect(test, &transfer.upload, transfer.full);
+	KUNIT_ASSERT_TRUE(test, ctx->bo[0].damage_stamp.valid);
+	transfer = damage_test_begin(test, 0, small);
+	damage_test_complete(test, &transfer);
+	damage_test_rect(test, &transfer.upload, small);
+	KUNIT_EXPECT_EQ(test, ctx->bo[0].damage_stamp.cookie.sequence, 2);
+}
+
+static void damage_test_three_buffers(struct kunit *test)
+{
+	struct virtio_gpu_transfer transfer;
+	u32 i;
+
+	for (i = 0; i < 4; i++) {
+		transfer = damage_test_begin(test, i % 3, DRM_RECT_INIT(i * 40, i * 24, 32, 32));
+		damage_test_complete(test, &transfer);
+		if (i < 3)
+			damage_test_rect(test, &transfer.upload, transfer.full);
+	}
+	/* Ring entries contain raw frame damage, not the earlier full uploads. */
+	damage_test_rect(test, &transfer.upload, DRM_RECT_INIT(40, 24, 112, 80));
+}
+
+static void damage_test_history_boundary(struct kunit *test)
+{
+	struct virtio_gpu_transfer transfer;
+	u32 i;
+
+	for (i = 0; i < 9; i++) {
+		transfer = damage_test_begin(test, i == 0 || i == 8 ? 0 : 1,
+			DRM_RECT_INIT(i * 4, 0, 4, 4));
+		damage_test_complete(test, &transfer);
+	}
+	damage_test_rect(test, &transfer.upload, DRM_RECT_INIT(4, 0, 32, 4));
+}
+
+static void damage_test_history_expiration(struct kunit *test)
+{
+	struct virtio_gpu_transfer transfer;
+	u32 i;
+
+	for (i = 0; i < 10; i++) {
+		transfer = damage_test_begin(test, i == 0 || i == 9 ? 0 : 1,
+			DRM_RECT_INIT(i * 4, 0, 4, 4));
+		damage_test_complete(test, &transfer);
+	}
+	damage_test_rect(test, &transfer.upload, transfer.full);
+}
+
+static void damage_test_empty_binding_change(struct kunit *test)
+{
+	struct damage_test *ctx = test->priv;
+	struct virtio_gpu_transfer transfer;
+	u64 version;
+
+	transfer = damage_test_begin(test, 0, (struct drm_rect) {});
+	damage_test_complete(test, &transfer);
+	transfer = damage_test_begin(test, 1, (struct drm_rect) {});
+	damage_test_complete(test, &transfer);
+	version = ctx->bo[0].damage_version;
+	transfer = damage_test_begin(test, 0, (struct drm_rect) {});
+	KUNIT_EXPECT_FALSE(test, damage_test_plan(test, &transfer));
+	KUNIT_EXPECT_EQ(test, ctx->bo[0].damage_version, version);
+	KUNIT_EXPECT_EQ(test, ctx->bo[0].damage_stamp.cookie.sequence, 3);
+	KUNIT_EXPECT_EQ(test, ctx->vgdev->transfer_count[0], 0);
+}
+
+static void damage_test_missing_damage(struct kunit *test)
+{
+	struct virtio_gpu_transfer transfer;
+
+	transfer = damage_test_begin(test, 0, DRM_RECT_INIT(10, 10, 4, 4));
+	damage_test_complete(test, &transfer);
+	/* The KMS damage helper normalizes a missing blob to the full source. */
+	transfer = damage_test_begin(test, 0, transfer.full);
+	damage_test_complete(test, &transfer);
+	damage_test_rect(test, &transfer.upload, transfer.full);
+}
+
+static void damage_test_predecessor_discontinuity(struct kunit *test)
+{
+	struct damage_test *ctx = test->priv;
+	struct virtio_gpu_transfer transfer;
+	u64 epoch;
+
+	transfer = damage_test_begin(test, 0, DRM_RECT_INIT(1, 1, 4, 4));
+	damage_test_complete(test, &transfer);
+	epoch = ctx->state.damage_cookie.epoch;
+	ctx->state.damage_cookie.sequence = 0;
+	transfer = damage_test_begin(test, 0, DRM_RECT_INIT(2, 2, 4, 4));
+	damage_test_complete(test, &transfer);
+	damage_test_rect(test, &transfer.upload, transfer.full);
+	KUNIT_EXPECT_GT(test, transfer.stamp.cookie.epoch, epoch);
+}
+
+static void damage_test_layout_change(struct kunit *test)
+{
+	struct damage_test *ctx = test->priv;
+	struct virtio_gpu_transfer transfer;
+
+	transfer = damage_test_begin(test, 0, DRM_RECT_INIT(1, 1, 4, 4));
+	damage_test_complete(test, &transfer);
+	ctx->fb.width = 320;
+	transfer = damage_test_begin(test, 0, DRM_RECT_INIT(2, 2, 4, 4));
+	damage_test_complete(test, &transfer);
+	damage_test_rect(test, &transfer.upload, DRM_RECT_INIT(0, 0, 320, 480));
+}
+
+static void damage_test_modeset(struct kunit *test)
+{
+	struct damage_test *ctx = test->priv;
+	struct virtio_gpu_transfer transfer;
+
+	transfer = damage_test_begin(test, 0, DRM_RECT_INIT(1, 1, 4, 4));
+	damage_test_complete(test, &transfer);
+	ctx->modeset = true;
+	transfer = damage_test_begin(test, 0, DRM_RECT_INIT(2, 2, 4, 4));
+	damage_test_complete(test, &transfer);
+	damage_test_rect(test, &transfer.upload, transfer.full);
+}
+
+static void damage_test_pending_output(struct kunit *test)
+{
+	struct damage_test *ctx = test->priv;
+	struct virtio_gpu_transfer first, second;
+
+	first = damage_test_begin(test, 0, DRM_RECT_INIT(1, 1, 4, 4));
+	damage_test_complete(test, &first);
+	first = damage_test_begin(test, 1, DRM_RECT_INIT(2, 2, 4, 4));
+	KUNIT_ASSERT_TRUE(test, damage_test_plan(test, &first));
+	damage_test_submit(test, &first);
+	second = damage_test_begin(test, 0, DRM_RECT_INIT(3, 3, 4, 4));
+	KUNIT_EXPECT_TRUE(test, damage_test_plan(test, &second));
+	damage_test_rect(test, &second.upload, second.full);
+	KUNIT_EXPECT_EQ(test, ctx->vgdev->transfer_count[0], 1);
+	damage_test_reply(test, &first, true, true);
+}
+
+static void damage_test_overlapping_writes(struct kunit *test, bool reverse)
+{
+	struct damage_test *ctx = test->priv;
+	struct virtio_gpu_transfer first, second;
+
+	first = damage_test_begin(test, 0, DRM_RECT_INIT(1, 1, 4, 4));
+	KUNIT_ASSERT_TRUE(test, damage_test_plan(test, &first));
+	damage_test_submit(test, &first);
+	second = damage_test_begin(test, 0, DRM_RECT_INIT(2, 2, 4, 4));
+	KUNIT_ASSERT_TRUE(test, damage_test_plan(test, &second));
+	damage_test_rect(test, &second.upload, second.full);
+	damage_test_submit(test, &second);
+	damage_test_reply(test, reverse ? &second : &first, true, true);
+	KUNIT_EXPECT_FALSE(test, ctx->bo[0].damage_stamp.valid);
+	damage_test_reply(test, reverse ? &first : &second, true, true);
+	KUNIT_EXPECT_FALSE(test, ctx->bo[0].damage_stamp.valid);
+	KUNIT_EXPECT_EQ(test, ctx->bo[0].damage_pending, 0);
+	second = damage_test_begin(test, 0, DRM_RECT_INIT(3, 3, 4, 4));
+	damage_test_complete(test, &second);
+	damage_test_rect(test, &second.upload, second.full);
+	KUNIT_EXPECT_TRUE(test, ctx->bo[0].damage_stamp.valid);
+}
+
+static void damage_test_ordered_replies(struct kunit *test)
+{
+	damage_test_overlapping_writes(test, false);
+}
+
+static void damage_test_reversed_replies(struct kunit *test)
+{
+	damage_test_overlapping_writes(test, true);
+}
+
+static void damage_test_taint_pending(struct kunit *test)
+{
+	struct damage_test *ctx = test->priv;
+	struct virtio_gpu_transfer transfer;
+
+	transfer = damage_test_begin(test, 0, DRM_RECT_INIT(1, 1, 4, 4));
+	KUNIT_ASSERT_TRUE(test, damage_test_plan(test, &transfer));
+	damage_test_submit(test, &transfer);
+	virtio_gpu_damage_taint(ctx->vgdev, &ctx->bo[0]);
+	damage_test_reply(test, &transfer, true, true);
+	KUNIT_EXPECT_FALSE(test, ctx->bo[0].damage_stamp.valid);
+	ctx->modeset = true;
+	transfer = damage_test_begin(test, 0, DRM_RECT_INIT(2, 2, 4, 4));
+	damage_test_complete(test, &transfer);
+	damage_test_rect(test, &transfer.upload, transfer.full);
+	KUNIT_EXPECT_FALSE(test, ctx->bo[0].damage_stamp.valid);
+	KUNIT_EXPECT_TRUE(test, ctx->bo[0].damage_tainted);
+}
+
+static void damage_test_epoch_pending(struct kunit *test)
+{
+	struct damage_test *ctx = test->priv;
+	struct virtio_gpu_transfer transfer;
+
+	transfer = damage_test_begin(test, 0, DRM_RECT_INIT(1, 1, 4, 4));
+	KUNIT_ASSERT_TRUE(test, damage_test_plan(test, &transfer));
+	damage_test_submit(test, &transfer);
+	virtio_gpu_damage_invalidate(ctx->vgdev, 0);
+	damage_test_reply(test, &transfer, true, true);
+	KUNIT_EXPECT_FALSE(test, ctx->bo[0].damage_stamp.valid);
+}
+
+static void damage_test_stale_plan(struct kunit *test)
+{
+	struct damage_test *ctx = test->priv;
+	struct virtio_gpu_transfer transfer;
+
+	transfer = damage_test_begin(test, 0, DRM_RECT_INIT(1, 1, 4, 4));
+	damage_test_complete(test, &transfer);
+	transfer = damage_test_begin(test, 0, DRM_RECT_INIT(2, 2, 4, 4));
+	KUNIT_ASSERT_TRUE(test, damage_test_plan(test, &transfer));
+	damage_test_rect(test, &transfer.upload, DRM_RECT_INIT(2, 2, 4, 4));
+	/* A writer intervenes while a submitter waits for queue space. */
+	virtio_gpu_damage_taint(ctx->vgdev, &ctx->bo[0]);
+	KUNIT_EXPECT_TRUE(test, damage_test_plan(test, &transfer));
+	damage_test_rect(test, &transfer.upload, transfer.full);
+	KUNIT_EXPECT_FALSE(test, transfer.stamp.valid);
+}
+
+static void damage_test_error_repair(struct kunit *test)
+{
+	struct damage_test *ctx = test->priv;
+	struct virtio_gpu_transfer transfer;
+
+	transfer = damage_test_begin(test, 0, DRM_RECT_INIT(1, 1, 4, 4));
+	KUNIT_ASSERT_TRUE(test, damage_test_plan(test, &transfer));
+	damage_test_submit(test, &transfer);
+	damage_test_reply(test, &transfer, true, false);
+	KUNIT_EXPECT_FALSE(test, ctx->bo[0].damage_stamp.valid);
+	transfer = damage_test_begin(test, 0, DRM_RECT_INIT(2, 2, 4, 4));
+	damage_test_complete(test, &transfer);
+	damage_test_rect(test, &transfer.upload, transfer.full);
+	KUNIT_EXPECT_TRUE(test, ctx->bo[0].damage_stamp.valid);
+}
+
+static void damage_test_uncertain_quarantine(struct kunit *test)
+{
+	struct damage_test *ctx = test->priv;
+	struct virtio_gpu_transfer transfer;
+
+	transfer = damage_test_begin(test, 0, DRM_RECT_INIT(1, 1, 4, 4));
+	KUNIT_ASSERT_TRUE(test, damage_test_plan(test, &transfer));
+	damage_test_submit(test, &transfer);
+	damage_test_reply(test, &transfer, false, false);
+	KUNIT_EXPECT_EQ(test, ctx->bo[0].damage_pending, 1);
+	KUNIT_EXPECT_TRUE(test, ctx->bo[0].damage_tainted);
+	spin_lock(&ctx->vgdev->ctrlq.qlock);
+	virtio_gpu_damage_cancelled(&transfer);
+	ctx->vgdev->transfer_count[0]--;
+	spin_unlock(&ctx->vgdev->ctrlq.qlock);
+	KUNIT_EXPECT_EQ(test, ctx->bo[0].damage_pending, 0);
+}
+
+static void damage_test_allocation_identity(struct kunit *test)
+{
+	struct damage_test *ctx = test->priv;
+	struct virtio_gpu_transfer transfer;
+
+	ctx->bo[0].hw_res_handle = 7;
+	ctx->bo[1].hw_res_handle = 7;
+	transfer = damage_test_begin(test, 0, DRM_RECT_INIT(1, 1, 4, 4));
+	damage_test_complete(test, &transfer);
+	transfer = damage_test_begin(test, 1, DRM_RECT_INIT(2, 2, 4, 4));
+	damage_test_complete(test, &transfer);
+	damage_test_rect(test, &transfer.upload, transfer.full);
+}
+
+static void damage_test_backing_replacement(struct kunit *test)
+{
+	struct damage_test *ctx = test->priv;
+
+	virtio_gpu_damage_backing(ctx->vgdev, &ctx->bo[0]);
+	KUNIT_EXPECT_FALSE(test, ctx->bo[0].damage_tainted);
+	virtio_gpu_damage_backing(ctx->vgdev, &ctx->bo[0]);
+	KUNIT_EXPECT_TRUE(test, ctx->bo[0].damage_tainted);
+}
+
+static void damage_test_counter_wrap(struct kunit *test)
+{
+	struct damage_test *ctx = test->priv;
+	struct virtio_gpu_transfer transfer;
+
+	transfer = damage_test_begin(test, 0, DRM_RECT_INIT(1, 1, 4, 4));
+	damage_test_complete(test, &transfer);
+	ctx->bo[0].damage_version = U64_MAX;
+	transfer = damage_test_begin(test, 0, DRM_RECT_INIT(2, 2, 4, 4));
+	KUNIT_EXPECT_TRUE(test, damage_test_plan(test, &transfer));
+	KUNIT_EXPECT_TRUE(test, ctx->vgdev->damage_broken);
+	damage_test_rect(test, &transfer.upload, transfer.full);
+	KUNIT_EXPECT_EQ(test, ctx->bo[0].damage_version, U64_MAX);
+}
+
+static void damage_test_handle_sharing(struct kunit *test)
+{
+	struct damage_test *ctx = test->priv;
+
+	virtio_gpu_damage_handle_open(ctx->vgdev, &ctx->bo[0]);
+	KUNIT_EXPECT_FALSE(test, ctx->bo[0].damage_tainted);
+	virtio_gpu_damage_handle_open(ctx->vgdev, &ctx->bo[0]);
+	KUNIT_EXPECT_TRUE(test, ctx->bo[0].damage_tainted);
+}
+
+static void damage_test_sequence_limit(struct kunit *test)
+{
+	struct damage_test *ctx = test->priv;
+	struct virtio_gpu_transfer transfer;
+	struct virtio_gpu_damage_history *history = &ctx->vgdev->outputs[0].damage;
+
+	transfer = damage_test_begin(test, 0, DRM_RECT_INIT(1, 1, 4, 4));
+	damage_test_complete(test, &transfer);
+	history->sequence = U64_MAX - 1;
+	ctx->state.damage_cookie.sequence = U64_MAX - 1;
+	ctx->bo[0].damage_stamp.cookie.sequence = U64_MAX - 1;
+	transfer = damage_test_begin(test, 0, DRM_RECT_INIT(2, 2, 4, 4));
+	damage_test_complete(test, &transfer);
+	damage_test_rect(test, &transfer.upload, DRM_RECT_INIT(2, 2, 4, 4));
+	KUNIT_EXPECT_EQ(test, history->sequence, U64_MAX);
+	KUNIT_EXPECT_FALSE(test, virtio_gpu_damage_begin(ctx->vgdev, 0,
+		&ctx->state, &ctx->state, false));
+	KUNIT_EXPECT_TRUE(test, ctx->vgdev->damage_broken);
+	KUNIT_EXPECT_EQ(test, history->sequence, U64_MAX);
+}
+
+static void damage_test_device_wrap(struct kunit *test)
+{
+	struct damage_test *ctx = test->priv;
+
+	ctx->vgdev->damage_epoch = U64_MAX;
+	virtio_gpu_transfer_stop(ctx->vgdev);
+	KUNIT_EXPECT_TRUE(test, ctx->vgdev->damage_broken);
+	KUNIT_EXPECT_EQ(test, ctx->vgdev->damage_epoch, U64_MAX);
+	virtio_gpu_transfer_start(ctx->vgdev);
+	KUNIT_EXPECT_TRUE(test, ctx->vgdev->damage_broken);
+}
+
+static void damage_test_randomized_surface(struct kunit *test)
+{
+	struct damage_test *ctx = test->priv;
+	struct virtio_gpu_transfer transfer;
+	u32 *scene, *host;
+	u32 seed = 0x31415926;
+	u32 frame, slot, x, y, row, value;
+	const u32 width = 64, height = 48;
+	struct drm_rect damage;
+
+	ctx->fb.width = width;
+	ctx->fb.height = height;
+	scene = kunit_kcalloc(test, width * height, sizeof(*scene), GFP_KERNEL);
+	host = kunit_kcalloc(test, 3 * width * height, sizeof(*host), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, scene);
+	KUNIT_ASSERT_NOT_NULL(test, host);
+	for (frame = 0; frame < 500; frame++) {
+		seed ^= seed << 13;
+		seed ^= seed >> 17;
+		seed ^= seed << 5;
+		slot = seed % 3;
+		x = (seed >> 8) % (width - 4);
+		y = (seed >> 16) % (height - 4);
+		value = frame + 1;
+		damage = DRM_RECT_INIT(x, y, 4, 4);
+		if (frame % 13) {
+			for (row = y; row < y + 4; row++)
+				for (u32 col = x; col < x + 4; col++)
+					scene[row * width + col] = value;
+		} else {
+			damage = (struct drm_rect) {};
+		}
+		if (frame % 29 == 0)
+			damage = DRM_RECT_INIT(0, 0, width, height);
+		ctx->modeset = frame % 53 == 0;
+		transfer = damage_test_begin(test, slot, damage);
+		if (damage_test_plan(test, &transfer)) {
+			KUNIT_ASSERT_GE(test, transfer.upload.x1, 0);
+			KUNIT_ASSERT_GE(test, transfer.upload.y1, 0);
+			KUNIT_ASSERT_LE(test, transfer.upload.x2, width);
+			KUNIT_ASSERT_LE(test, transfer.upload.y2, height);
+			for (row = transfer.upload.y1; row < transfer.upload.y2; row++) {
+				u32 offset = row * width + transfer.upload.x1;
+
+				memcpy(&host[slot * width * height + offset], &scene[offset],
+				       drm_rect_width(&transfer.upload) * sizeof(*scene));
+			}
+			damage_test_submit(test, &transfer);
+			damage_test_reply(test, &transfer, true, true);
+		}
+		KUNIT_ASSERT_MEMEQ(test, &host[slot * width * height], scene,
+				   width * height * sizeof(*scene));
+	}
+}
+
+static struct kunit_case damage_test_cases[] = {
+	KUNIT_CASE(damage_test_first_and_reuse),
+	KUNIT_CASE(damage_test_three_buffers),
+	KUNIT_CASE(damage_test_history_boundary),
+	KUNIT_CASE(damage_test_history_expiration),
+	KUNIT_CASE(damage_test_empty_binding_change),
+	KUNIT_CASE(damage_test_missing_damage),
+	KUNIT_CASE(damage_test_predecessor_discontinuity),
+	KUNIT_CASE(damage_test_layout_change),
+	KUNIT_CASE(damage_test_modeset),
+	KUNIT_CASE(damage_test_pending_output),
+	KUNIT_CASE(damage_test_ordered_replies),
+	KUNIT_CASE(damage_test_reversed_replies),
+	KUNIT_CASE(damage_test_taint_pending),
+	KUNIT_CASE(damage_test_epoch_pending),
+	KUNIT_CASE(damage_test_stale_plan),
+	KUNIT_CASE(damage_test_error_repair),
+	KUNIT_CASE(damage_test_uncertain_quarantine),
+	KUNIT_CASE(damage_test_allocation_identity),
+	KUNIT_CASE(damage_test_backing_replacement),
+	KUNIT_CASE(damage_test_handle_sharing),
+	KUNIT_CASE(damage_test_counter_wrap),
+	KUNIT_CASE(damage_test_sequence_limit),
+	KUNIT_CASE(damage_test_device_wrap),
+	KUNIT_CASE(damage_test_randomized_surface),
+	{}
+};
+
+static struct kunit_suite damage_test_suite = {
+	.name = "virtio-gpu-damage",
+	.init = damage_test_init,
+	.test_cases = damage_test_cases,
+};
+
+kunit_test_suite(damage_test_suite);
+
+MODULE_LICENSE("GPL");
diff --git a/drivers/gpu/drm/virtio/tests/virtgpu_transfer_test.c b/drivers/gpu/drm/virtio/tests/virtgpu_transfer_test.c
new file mode 100644
--- /dev/null
+++ b/drivers/gpu/drm/virtio/tests/virtgpu_transfer_test.c
@@ -0,0 +1,370 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+#include <kunit/test.h>
+
+#include "../virtgpu_transfer.h"
+
+struct transfer_test_bo {
+	struct virtio_gpu_object bo;
+	unsigned int *freed;
+};
+
+struct transfer_test {
+	struct virtio_gpu_device *vgdev;
+	struct transfer_test_bo *bo;
+	struct virtio_gpu_transfer *owned[VIRTIO_GPU_TRANSFER_LIMIT + 1];
+	unsigned int count;
+	unsigned int freed;
+	bool owns_bo;
+};
+
+static void transfer_test_free_bo(struct drm_gem_object *obj)
+{
+	struct transfer_test_bo *bo =
+		container_of(gem_to_virtio_gpu_obj(obj), struct transfer_test_bo, bo);
+
+	(*bo->freed)++;
+}
+
+static const struct drm_gem_object_funcs transfer_test_bo_funcs = {
+	.free = transfer_test_free_bo,
+};
+
+static int transfer_test_init(struct kunit *test)
+{
+	struct transfer_test *ctx;
+	struct drm_gem_object *obj;
+
+	ctx = kunit_kzalloc(test, sizeof(*ctx), GFP_KERNEL);
+	if (!ctx)
+		return -ENOMEM;
+	ctx->vgdev = kunit_kzalloc(test, sizeof(*ctx->vgdev), GFP_KERNEL);
+	ctx->bo = kunit_kzalloc(test, sizeof(*ctx->bo), GFP_KERNEL);
+	if (!ctx->vgdev || !ctx->bo)
+		return -ENOMEM;
+	test->priv = ctx;
+	spin_lock_init(&ctx->vgdev->ctrlq.qlock);
+	spin_lock_init(&ctx->vgdev->fence_drv.lock);
+	INIT_LIST_HEAD(&ctx->vgdev->fence_drv.fences);
+	ctx->vgdev->fence_drv.context = dma_fence_context_alloc(1);
+	virtio_gpu_transfer_init(ctx->vgdev);
+	/* Only GEM reference counting is needed; no device or backing is used. */
+	obj = &ctx->bo->bo.base.base;
+	kref_init(&obj->refcount);
+	obj->funcs = &transfer_test_bo_funcs;
+	ctx->bo->freed = &ctx->freed;
+	ctx->owns_bo = true;
+	return 0;
+}
+
+static void transfer_test_exit(struct kunit *test)
+{
+	struct transfer_test *ctx = test->priv;
+	unsigned int i;
+
+	virtio_gpu_transfer_stop(ctx->vgdev);
+	virtio_gpu_transfer_cancel_all(ctx->vgdev);
+	for (i = 0; i < ctx->count; i++)
+		virtio_gpu_transfer_put(ctx->owned[i]);
+	if (ctx->owns_bo)
+		drm_gem_object_put(&ctx->bo->bo.base.base);
+	KUNIT_EXPECT_EQ(test, ctx->freed, 1);
+	KUNIT_EXPECT_TRUE(test, list_empty(&ctx->vgdev->fence_drv.fences));
+	KUNIT_EXPECT_TRUE(test, list_empty(&ctx->vgdev->pending_transfers));
+	KUNIT_EXPECT_EQ(test, ctx->vgdev->transfer_count[0], 0);
+}
+
+static struct virtio_gpu_transfer *transfer_test_alloc(struct kunit *test)
+{
+	struct transfer_test *ctx = test->priv;
+	struct virtio_gpu_transfer *transfer;
+
+	transfer = virtio_gpu_transfer_alloc(ctx->vgdev, &ctx->bo->bo, 0);
+	if (!transfer)
+		return NULL;
+	ctx->owned[ctx->count++] = transfer;
+	return transfer;
+}
+
+static int transfer_test_publish(struct transfer_test *ctx,
+				 struct virtio_gpu_transfer *transfer)
+{
+	struct virtio_gpu_ctrl_hdr request = {};
+	int ret;
+
+	spin_lock(&ctx->vgdev->ctrlq.qlock);
+	ret = virtio_gpu_transfer_admit(ctx->vgdev, transfer);
+	if (!ret) {
+		virtio_gpu_fence_emit(ctx->vgdev, &request, transfer->fence);
+		virtio_gpu_transfer_publish(ctx->vgdev, transfer);
+	}
+	spin_unlock(&ctx->vgdev->ctrlq.qlock);
+	return ret;
+}
+
+static struct virtio_gpu_ctrl_hdr transfer_test_response(struct virtio_gpu_transfer *transfer)
+{
+	return (struct virtio_gpu_ctrl_hdr) {
+		.type = cpu_to_le32(VIRTIO_GPU_RESP_OK_NODATA),
+		.flags = cpu_to_le32(VIRTIO_GPU_FLAG_FENCE),
+		.fence_id = cpu_to_le64(transfer->fence_id),
+	};
+}
+
+static void transfer_test_success(struct kunit *test)
+{
+	struct transfer_test *ctx = test->priv;
+	struct virtio_gpu_transfer *transfer = transfer_test_alloc(test);
+	struct virtio_gpu_ctrl_hdr response;
+
+	KUNIT_ASSERT_NOT_NULL(test, transfer);
+	KUNIT_ASSERT_EQ(test, transfer_test_publish(ctx, transfer), 0);
+	response = transfer_test_response(transfer);
+	KUNIT_EXPECT_TRUE(test, virtio_gpu_transfer_reply(ctx->vgdev, transfer,
+							  &response, sizeof(response)));
+	KUNIT_EXPECT_EQ(test, transfer->state, VIRTIO_GPU_TRANSFER_COMPLETE);
+	KUNIT_EXPECT_EQ(test, ctx->vgdev->transfer_count[0], 0);
+	KUNIT_EXPECT_EQ(test, kref_read(&transfer->ref), 1);
+	virtio_gpu_fence_event_process(ctx->vgdev, transfer->fence_id);
+}
+
+static void transfer_test_error(struct kunit *test)
+{
+	struct transfer_test *ctx = test->priv;
+	struct virtio_gpu_transfer *transfer = transfer_test_alloc(test);
+	struct virtio_gpu_ctrl_hdr response;
+
+	KUNIT_ASSERT_NOT_NULL(test, transfer);
+	KUNIT_ASSERT_EQ(test, transfer_test_publish(ctx, transfer), 0);
+	response = transfer_test_response(transfer);
+	response.type = cpu_to_le32(VIRTIO_GPU_RESP_ERR_INVALID_RESOURCE_ID);
+	KUNIT_EXPECT_TRUE(test, virtio_gpu_transfer_reply(ctx->vgdev, transfer,
+							  &response, sizeof(response)));
+	KUNIT_EXPECT_EQ(test, transfer->state, VIRTIO_GPU_TRANSFER_FAILED);
+	KUNIT_EXPECT_EQ(test, ctx->vgdev->transfer_count[0], 0);
+	KUNIT_EXPECT_EQ(test, dma_fence_get_status(&transfer->fence->f), -EIO);
+}
+
+static void transfer_test_unpublished_reply(struct kunit *test)
+{
+	struct transfer_test *ctx = test->priv;
+	struct virtio_gpu_transfer *transfer = transfer_test_alloc(test);
+	struct virtio_gpu_ctrl_hdr response;
+
+	KUNIT_ASSERT_NOT_NULL(test, transfer);
+	response = transfer_test_response(transfer);
+	KUNIT_EXPECT_FALSE(test, virtio_gpu_transfer_reply(ctx->vgdev, transfer,
+							   &response, sizeof(response)));
+	KUNIT_EXPECT_EQ(test, transfer->state, VIRTIO_GPU_TRANSFER_PREPARED);
+	KUNIT_EXPECT_EQ(test, ctx->vgdev->transfer_count[0], 0);
+}
+
+static void transfer_test_duplicate_reply(struct kunit *test)
+{
+	struct transfer_test *ctx = test->priv;
+	struct virtio_gpu_transfer *transfer = transfer_test_alloc(test);
+	struct virtio_gpu_ctrl_hdr response;
+
+	KUNIT_ASSERT_NOT_NULL(test, transfer);
+	KUNIT_ASSERT_EQ(test, transfer_test_publish(ctx, transfer), 0);
+	response = transfer_test_response(transfer);
+	KUNIT_EXPECT_TRUE(test, virtio_gpu_transfer_reply(ctx->vgdev, transfer,
+							  &response, sizeof(response)));
+	KUNIT_EXPECT_FALSE(test, virtio_gpu_transfer_reply(ctx->vgdev, transfer,
+							   &response, sizeof(response)));
+	KUNIT_EXPECT_EQ(test, transfer->state, VIRTIO_GPU_TRANSFER_COMPLETE);
+	KUNIT_EXPECT_EQ(test, ctx->vgdev->transfer_count[0], 0);
+	KUNIT_EXPECT_EQ(test, kref_read(&transfer->ref), 1);
+	virtio_gpu_fence_event_process(ctx->vgdev, transfer->fence_id);
+}
+
+enum bad_response {
+	SHORT_RESPONSE,
+	LONG_RESPONSE,
+	UNFENCED_RESPONSE,
+	WRONG_ID_RESPONSE,
+	WRONG_TYPE_RESPONSE,
+};
+
+static void transfer_test_bad_response(struct kunit *test, enum bad_response bad)
+{
+	struct transfer_test *ctx = test->priv;
+	struct virtio_gpu_transfer *transfer = transfer_test_alloc(test);
+	struct virtio_gpu_ctrl_hdr response;
+	unsigned int length = sizeof(response);
+
+	KUNIT_ASSERT_NOT_NULL(test, transfer);
+	KUNIT_ASSERT_EQ(test, transfer_test_publish(ctx, transfer), 0);
+	response = transfer_test_response(transfer);
+	switch (bad) {
+	case SHORT_RESPONSE:
+		length--;
+		break;
+	case LONG_RESPONSE:
+		length++;
+		break;
+	case UNFENCED_RESPONSE:
+		response.flags = 0;
+		break;
+	case WRONG_ID_RESPONSE:
+		response.fence_id = cpu_to_le64(transfer->fence_id + 1);
+		break;
+	case WRONG_TYPE_RESPONSE:
+		response.type = cpu_to_le32(VIRTIO_GPU_RESP_OK_DISPLAY_INFO);
+		break;
+	}
+	KUNIT_EXPECT_FALSE(test, virtio_gpu_transfer_reply(ctx->vgdev, transfer,
+							   &response, length));
+	KUNIT_EXPECT_EQ(test, transfer->state, VIRTIO_GPU_TRANSFER_UNCERTAIN);
+	KUNIT_EXPECT_EQ(test, ctx->vgdev->transfer_count[0], 1);
+	KUNIT_EXPECT_EQ(test, kref_read(&transfer->ref), 2);
+	KUNIT_EXPECT_EQ(test, dma_fence_get_status(&transfer->fence->f), -EIO);
+	/* Simulate freeing the atomic/vbuffer state and closing the GEM handle. */
+	ctx->owned[0] = NULL;
+	virtio_gpu_transfer_put(transfer);
+	ctx->owns_bo = false;
+	drm_gem_object_put(&ctx->bo->bo.base.base);
+	KUNIT_EXPECT_EQ(test, ctx->freed, 0);
+	virtio_gpu_transfer_stop(ctx->vgdev);
+	virtio_gpu_transfer_cancel_all(ctx->vgdev);
+	KUNIT_EXPECT_EQ(test, ctx->freed, 1);
+}
+
+static void transfer_test_short_response(struct kunit *test)
+{
+	transfer_test_bad_response(test, SHORT_RESPONSE);
+}
+
+static void transfer_test_long_response(struct kunit *test)
+{
+	transfer_test_bad_response(test, LONG_RESPONSE);
+}
+
+static void transfer_test_unfenced_response(struct kunit *test)
+{
+	transfer_test_bad_response(test, UNFENCED_RESPONSE);
+}
+
+static void transfer_test_wrong_id_response(struct kunit *test)
+{
+	transfer_test_bad_response(test, WRONG_ID_RESPONSE);
+}
+
+static void transfer_test_wrong_type_response(struct kunit *test)
+{
+	transfer_test_bad_response(test, WRONG_TYPE_RESPONSE);
+}
+
+static void transfer_test_admission_limit(struct kunit *test)
+{
+	struct transfer_test *ctx = test->priv;
+	struct virtio_gpu_transfer *transfer;
+	unsigned int i;
+
+	for (i = 0; i <= VIRTIO_GPU_TRANSFER_LIMIT; i++) {
+		transfer = transfer_test_alloc(test);
+		KUNIT_ASSERT_NOT_NULL(test, transfer);
+		KUNIT_EXPECT_EQ(test, transfer_test_publish(ctx, transfer),
+				i == VIRTIO_GPU_TRANSFER_LIMIT ? -EBUSY : 0);
+	}
+	KUNIT_EXPECT_EQ(test, ctx->vgdev->transfer_count[0], VIRTIO_GPU_TRANSFER_LIMIT);
+}
+
+static void transfer_test_stop_start(struct kunit *test)
+{
+	struct transfer_test *ctx = test->priv;
+	struct virtio_gpu_transfer *transfer = transfer_test_alloc(test);
+
+	KUNIT_ASSERT_NOT_NULL(test, transfer);
+	virtio_gpu_transfer_stop(ctx->vgdev);
+	KUNIT_EXPECT_EQ(test, transfer_test_publish(ctx, transfer), -ENODEV);
+	KUNIT_EXPECT_EQ(test, transfer->state, VIRTIO_GPU_TRANSFER_PREPARED);
+	virtio_gpu_transfer_start(ctx->vgdev);
+	KUNIT_EXPECT_EQ(test, transfer_test_publish(ctx, transfer), 0);
+}
+
+static void transfer_test_later_fence_is_not_response(struct kunit *test)
+{
+	struct transfer_test *ctx = test->priv;
+	struct virtio_gpu_transfer *first = transfer_test_alloc(test);
+	struct virtio_gpu_transfer *second = transfer_test_alloc(test);
+	struct virtio_gpu_ctrl_hdr response;
+
+	KUNIT_ASSERT_NOT_NULL(test, first);
+	KUNIT_ASSERT_NOT_NULL(test, second);
+	KUNIT_ASSERT_EQ(test, transfer_test_publish(ctx, first), 0);
+	KUNIT_ASSERT_EQ(test, transfer_test_publish(ctx, second), 0);
+	virtio_gpu_fence_event_process(ctx->vgdev, second->fence_id);
+	KUNIT_EXPECT_TRUE(test, dma_fence_is_signaled(&first->fence->f));
+	KUNIT_EXPECT_EQ(test, first->state, VIRTIO_GPU_TRANSFER_QUEUED);
+	KUNIT_EXPECT_EQ(test, ctx->vgdev->transfer_count[0], 2);
+	response = transfer_test_response(second);
+	KUNIT_EXPECT_TRUE(test, virtio_gpu_transfer_reply(ctx->vgdev, second,
+							  &response, sizeof(response)));
+	KUNIT_EXPECT_EQ(test, first->state, VIRTIO_GPU_TRANSFER_QUEUED);
+	KUNIT_EXPECT_EQ(test, ctx->vgdev->transfer_count[0], 1);
+	response = transfer_test_response(first);
+	KUNIT_EXPECT_TRUE(test, virtio_gpu_transfer_reply(ctx->vgdev, first,
+							  &response, sizeof(response)));
+	KUNIT_EXPECT_EQ(test, ctx->vgdev->transfer_count[0], 0);
+}
+
+static void transfer_test_cancel_before_publish(struct kunit *test)
+{
+	struct transfer_test *ctx = test->priv;
+	struct virtio_gpu_transfer *transfer = transfer_test_alloc(test);
+	struct virtio_gpu_ctrl_hdr request = {};
+
+	KUNIT_ASSERT_NOT_NULL(test, transfer);
+	/* The fence ID is prepared, but descriptor insertion then fails. */
+	virtio_gpu_fence_emit(ctx->vgdev, &request, transfer->fence);
+	virtio_gpu_fence_cancel(ctx->vgdev, transfer->fence, -ENOMEM);
+	KUNIT_EXPECT_EQ(test, dma_fence_get_status(&transfer->fence->f), -ENOMEM);
+	KUNIT_EXPECT_EQ(test, transfer->state, VIRTIO_GPU_TRANSFER_PREPARED);
+	KUNIT_EXPECT_TRUE(test, list_empty(&ctx->vgdev->pending_transfers));
+	KUNIT_EXPECT_EQ(test, ctx->vgdev->transfer_count[0], 0);
+}
+
+static void transfer_test_cancel_only_own_fence(struct kunit *test)
+{
+	struct transfer_test *ctx = test->priv;
+	struct virtio_gpu_transfer *first = transfer_test_alloc(test);
+	struct virtio_gpu_transfer *second = transfer_test_alloc(test);
+
+	KUNIT_ASSERT_NOT_NULL(test, first);
+	KUNIT_ASSERT_NOT_NULL(test, second);
+	KUNIT_ASSERT_EQ(test, transfer_test_publish(ctx, first), 0);
+	KUNIT_ASSERT_EQ(test, transfer_test_publish(ctx, second), 0);
+	virtio_gpu_fence_cancel(ctx->vgdev, second->fence, -ENOSPC);
+	KUNIT_EXPECT_EQ(test, dma_fence_get_status(&second->fence->f), -ENOSPC);
+	KUNIT_EXPECT_FALSE(test, dma_fence_is_signaled(&first->fence->f));
+}
+
+static struct kunit_case transfer_test_cases[] = {
+	KUNIT_CASE(transfer_test_success),
+	KUNIT_CASE(transfer_test_error),
+	KUNIT_CASE(transfer_test_unpublished_reply),
+	KUNIT_CASE(transfer_test_duplicate_reply),
+	KUNIT_CASE(transfer_test_short_response),
+	KUNIT_CASE(transfer_test_long_response),
+	KUNIT_CASE(transfer_test_unfenced_response),
+	KUNIT_CASE(transfer_test_wrong_id_response),
+	KUNIT_CASE(transfer_test_wrong_type_response),
+	KUNIT_CASE(transfer_test_admission_limit),
+	KUNIT_CASE(transfer_test_stop_start),
+	KUNIT_CASE(transfer_test_later_fence_is_not_response),
+	KUNIT_CASE(transfer_test_cancel_before_publish),
+	KUNIT_CASE(transfer_test_cancel_only_own_fence),
+	{}
+};
+
+static struct kunit_suite transfer_test_suite = {
+	.name = "virtio-gpu-transfer",
+	.init = transfer_test_init,
+	.exit = transfer_test_exit,
+	.test_cases = transfer_test_cases,
+};
+
+kunit_test_suite(transfer_test_suite);
+
+MODULE_LICENSE("GPL");
