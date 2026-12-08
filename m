Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2B52606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 05:30:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TIReC4F9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4F01910E33E;
	Tue,  8 Dec 2026 05:30:53 +0000 (UTC)
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com
 [209.85.161.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9D3A310E16E
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 05:30:44 +0000 (UTC)
Received: by mail-oo1-f47.google.com with SMTP id
 006d021491bc7-71b945cc4a6so2862360eaf.2
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 21:30:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796707844; x=1797312644; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=H8657TL9qeyMCf6cHhnnqLK6YV7aJow0+CUOYVx3/Qs=;
 b=TIReC4F9+68mBJ0mw2RXLHLjBIZ0lS6bsH8/WcffgjXzA+xMmED0kAze9zG7x2oR76
 /+ymwIIQWiZRFKOA5X/YqmeGg3hHLNp9sQ/vjYixxtNjoJ3hJ66TfOVHLh0DsAndFrdx
 qX4Z6jT6ne/T1PBSQRenIFzpjY86nT71mjnedy4F305Cevxf0ijwc25wZ5ao2AZjX96L
 KGYZob+gVsKLpmJ1Kg1sIPrMdZwJHqGm7AcqE3WCaGnqECGz7wpPMrNbSX4aWzRI11sg
 yWNnAcIhnZ6G0+vlPPSoSGmcPe+DoN9x8Ldkw+ho/81EV2MLAVsKmq1cgQRD5c1nFpcN
 on8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796707844; x=1797312644;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=H8657TL9qeyMCf6cHhnnqLK6YV7aJow0+CUOYVx3/Qs=;
 b=NKbMPsDQ3ztfuMZc6A8L/Fx/CDvc6Lhiaay9KC254Ihcz7DpX7npYEHd/6mzz8vxg0
 y0DwNTeGpYKU4idgAD9Z1N+7TPlHR++0Aevk++hJ+7H/0Iik+0+WrtXYv+cqhacbnkAj
 //4UzMnNYXftHqfZevWHdQ/ZK4Ff1icIxqR6ZzT8KUo8hsFKXxXJLpQt+87tAvdBJ5SA
 zpNw0RjKRcTg3xQAourAtPwZKoyt1A6zL6Xxv6st+reB1kdVcFHOdGq3Fp1f1UWv7XpY
 upKpnTxLp74cPSipde9vw9JrGPJOx2Caxw+ZD0WURRAM84ZMuogSjpLe6qAzK02BmuQ4
 8FlQ==
X-Gm-Message-State: APuU4Z9QimbYL2m13elnChXG/ajJMyAPGFOVirDxYVVA+sF44tKm68vF
 g04mmqoSsOSIagDCmLMPF09gp7hNgAlIPDSSrY6TBTrBHMrU9o2imHt/VjH/ZRIg
X-Gm-Gg: AZFdTZe6QR9wLbDQe47fvv9fOR544DJTSeMEvcdiCmjVm41pU1iaWdQUDYQVbqKrS8P
 TfEZLLD0yOXzOMmyO7j/dwsCVh1FTpbu8+jBOZJVCVSv6SuAAKcIgAJIvjdceNRuGIPjqZxfE6f
 eUMIig6ZZnuutzGtHt+JgWmjrTyKLkn6zVvDsCO793hVGWxc0h1qMa34H/MKyAsgGYIplQdc1b8
 aIDrOgsKTeHtoLO8wmQy2xfg7m0kGeODdAQys/3Mz2l6SO8EKsJxLke4h2DUgn/dynr6D0xzj5v
 ZE8Yrfmaxe/eCZ4FFPEZK7oP7N6ddxLapYLqw7EFjAJSCew+shNuh8zZQt7Dig/+8/u06hmj0hD
 t8M4374Z74YeQMEslanIBBlstyInxKfMAPcoHy1Ou+uz+I04Kki6KsszxBmsu3StBdmDlKdUYS3
 /tlq6RSbqwecCJjmrkhZLGbwilclefFIbei49wFzFLzbIodnJ4aIyunL9pLqkuiwVyod5V+LCwI
 bhJYZTfzrv8NNzOg4Rj3mXbb5AfI0dkuPq/d42UnRPbnwW+afCtXeeL6sqj7tHTTj6hUNiRex95
 Sql1y4f8onqzgpL9cieSNUKl5XrB/EMcGQkVngnFY83tzg7iyAz4EpCIqpr5KeCyW06WN2LaWTJ
 tNtvPaCJqoA==
X-Received: by 2002:a05:6820:c2d0:10b0:70b:af3d:2b73 with SMTP id
 006d021491bc7-71bf206fc6fmr7259816eaf.15.1796707843359; 
 Mon, 07 Dec 2026 21:30:43 -0800 (PST)
Received: from localhost.localdomain ([72.12.197.23])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71beef0644asm11429916eaf.1.2026.12.07.21.30.42
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 07 Dec 2026 21:30:42 -0800 (PST)
From: Aditya Tipre <tipreaditya@gmail.com>
To: dri-devel@lists.freedesktop.org
Cc: virtualization@lists.linux.dev, airlied@redhat.com, kraxel@redhat.com,
 dmitry.osipenko@collabora.com, gurchetansingh@chromium.org,
 olvaffe@gmail.com, tipreaditya@gmail.com
Subject: [RFC PATCH v2 2/2] drm/virtio: test transfer completion and damage
 history
Date: Tue,  8 Dec 2026 00:30:29 -0500
Message-ID: <20261208053029.14359-3-tipreaditya@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261208053029.14359-1-tipreaditya@gmail.com>
References: <20261208053029.14359-1-tipreaditya@gmail.com>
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

Add KUnit coverage for the point at which a host transfer can establish
the contents of a scanout resource. Exercise reply validation, pending
and retired uploads, sharing, resource recreation and suspend admission.

Cover two- and three-buffer rotation, history expiration, missing and
empty damage, and invalidation during a pending transfer. Compare the
planned uploads against a pixel model over randomized frame sequences.

Build both suites into the virtio-gpu driver when
CONFIG_DRM_VIRTIO_GPU_KUNIT_TEST is enabled. They run without a GPU.

OpenAI Codex assisted with design and implementation.

Signed-off-by: Aditya Tipre <tipreaditya@gmail.com>

---
 drivers/gpu/drm/virtio/Kconfig                     |  12 +
 drivers/gpu/drm/virtio/Makefile                    |   3 +
 drivers/gpu/drm/virtio/tests/virtgpu_damage_test.c | 675 +++++++++++++++++++++
 .../gpu/drm/virtio/tests/virtgpu_transfer_test.c   | 415 +++++++++++++
 4 files changed, 1105 insertions(+)

diff --git a/drivers/gpu/drm/virtio/Kconfig b/drivers/gpu/drm/virtio/Kconfig
index fc884fb57b7eaf4217cbdf9277f79b89f5ab9021..247cdf0bacbc423b42c7e378d5beea0f08890367 100644
--- a/drivers/gpu/drm/virtio/Kconfig
+++ b/drivers/gpu/drm/virtio/Kconfig
@@ -23,3 +23,15 @@ config DRM_VIRTIO_GPU_KMS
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
index cede1184fa4ea19c1028e693bdad996ffa8b79b9..9db1b859d9a4feab7ad8d0d39e72bc8423889d77 100644
--- a/drivers/gpu/drm/virtio/Makefile
+++ b/drivers/gpu/drm/virtio/Makefile
@@ -9,4 +9,7 @@ virtio-gpu-y := virtgpu_drv.o virtgpu_kms.o virtgpu_gem.o virtgpu_vram.o \
 	virtgpu_ioctl.o virtgpu_prime.o virtgpu_trace_points.o virtgpu_submit.o \
 	virtgpu_transfer.o virtgpu_damage.o
 
+virtio-gpu-$(CONFIG_DRM_VIRTIO_GPU_KUNIT_TEST) += tests/virtgpu_transfer_test.o
+virtio-gpu-$(CONFIG_DRM_VIRTIO_GPU_KUNIT_TEST) += tests/virtgpu_damage_test.o
+
 obj-$(CONFIG_DRM_VIRTIO_GPU) += virtio-gpu.o
diff --git a/drivers/gpu/drm/virtio/tests/virtgpu_damage_test.c b/drivers/gpu/drm/virtio/tests/virtgpu_damage_test.c
new file mode 100644
index 0000000000000000000000000000000000000000..c779346a30c2197b6ad8ea65fcbd10fd0b40f934
--- /dev/null
+++ b/drivers/gpu/drm/virtio/tests/virtgpu_damage_test.c
@@ -0,0 +1,675 @@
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
+static void damage_test_untracked_write(struct kunit *test)
+{
+	struct damage_test *ctx = test->priv;
+	struct virtio_gpu_transfer transfer;
+	struct drm_rect small = DRM_RECT_INIT(1, 1, 4, 4);
+
+	transfer = damage_test_begin(test, 0, small);
+	damage_test_complete(test, &transfer);
+
+	spin_lock(&ctx->vgdev->ctrlq.qlock);
+	virtio_gpu_damage_write_locked(ctx->vgdev, &ctx->bo[1]);
+	spin_unlock(&ctx->vgdev->ctrlq.qlock);
+	transfer = damage_test_begin(test, 0, small);
+	damage_test_complete(test, &transfer);
+	damage_test_rect(test, &transfer.upload, small);
+
+	spin_lock(&ctx->vgdev->ctrlq.qlock);
+	virtio_gpu_damage_write_locked(ctx->vgdev, &ctx->bo[0]);
+	spin_unlock(&ctx->vgdev->ctrlq.qlock);
+	KUNIT_EXPECT_FALSE(test, ctx->bo[0].damage_stamp.valid);
+	KUNIT_EXPECT_FALSE(test, ctx->bo[0].damage_tainted);
+
+	transfer = damage_test_begin(test, 0, small);
+	damage_test_complete(test, &transfer);
+	damage_test_rect(test, &transfer.upload, transfer.full);
+	KUNIT_EXPECT_TRUE(test, ctx->bo[0].damage_stamp.valid);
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
+static void damage_test_retirement(struct kunit *test)
+{
+	struct damage_test *ctx = test->priv;
+	struct virtio_gpu_transfer transfer;
+	struct drm_rect small = DRM_RECT_INIT(1, 1, 4, 4);
+
+	transfer = damage_test_begin(test, 0, small);
+	damage_test_complete(test, &transfer);
+	virtio_gpu_damage_retire(ctx->vgdev, &ctx->bo[0]);
+	KUNIT_EXPECT_TRUE(test, ctx->bo[0].damage_stamp.valid);
+
+	transfer = damage_test_begin(test, 0, small);
+	KUNIT_ASSERT_TRUE(test, damage_test_plan(test, &transfer));
+	damage_test_submit(test, &transfer);
+	virtio_gpu_damage_retire(ctx->vgdev, &ctx->bo[0]);
+	damage_test_reply(test, &transfer, true, true);
+	KUNIT_EXPECT_FALSE(test, ctx->bo[0].damage_stamp.valid);
+}
+
+static void damage_test_shared_repair(struct kunit *test)
+{
+	struct damage_test *ctx = test->priv;
+	struct virtio_gpu_transfer transfer;
+	struct drm_rect small = DRM_RECT_INIT(1, 1, 4, 4);
+
+	transfer = damage_test_begin(test, 0, small);
+	damage_test_complete(test, &transfer);
+	virtio_gpu_damage_export_begin(ctx->vgdev, &ctx->bo[0]);
+	virtio_gpu_damage_export_end(ctx->vgdev, &ctx->bo[0], true);
+	KUNIT_ASSERT_TRUE(test, ctx->bo[0].damage_repair);
+
+	transfer = damage_test_begin(test, 0, small);
+	damage_test_complete(test, &transfer);
+	damage_test_rect(test, &transfer.upload, transfer.full);
+	KUNIT_EXPECT_FALSE(test, ctx->bo[0].damage_repair);
+	KUNIT_EXPECT_FALSE(test, ctx->bo[0].damage_stamp.valid);
+}
+
+static void damage_test_failed_export(struct kunit *test)
+{
+	struct damage_test *ctx = test->priv;
+	struct virtio_gpu_object *bo = &ctx->bo[0];
+	struct drm_rect small = DRM_RECT_INIT(1, 1, 4, 4);
+	struct virtio_gpu_transfer transfer;
+
+	transfer = damage_test_begin(test, 0, small);
+	damage_test_complete(test, &transfer);
+	transfer = damage_test_begin(test, 0, small);
+	virtio_gpu_damage_export_begin(ctx->vgdev, bo);
+	KUNIT_EXPECT_TRUE(test, damage_test_plan(test, &transfer));
+	damage_test_rect(test, &transfer.upload, transfer.full);
+	KUNIT_EXPECT_FALSE(test, transfer.stamp.valid);
+	virtio_gpu_damage_export_end(ctx->vgdev, bo, false);
+	damage_test_complete(test, &transfer);
+	damage_test_rect(test, &transfer.upload, small);
+	KUNIT_EXPECT_TRUE(test, bo->damage_stamp.valid);
+
+	/* A failed export must preserve sharing established by another path. */
+	virtio_gpu_damage_export_begin(ctx->vgdev, bo);
+	virtio_gpu_damage_taint(ctx->vgdev, bo);
+	virtio_gpu_damage_export_end(ctx->vgdev, bo, false);
+	KUNIT_EXPECT_TRUE(test, bo->damage_tainted);
+	KUNIT_EXPECT_TRUE(test, bo->damage_repair);
+}
+
+static void damage_test_earlier_writer(struct kunit *test)
+{
+	struct damage_test *ctx = test->priv;
+	struct virtio_gpu_transfer transfer;
+	struct drm_rect small = DRM_RECT_INIT(1, 1, 4, 4);
+
+	ctx->bo[0].damage_writers = 1;
+	transfer = damage_test_begin(test, 0, small);
+	KUNIT_ASSERT_TRUE(test, damage_test_plan(test, &transfer));
+	damage_test_submit(test, &transfer);
+	ctx->bo[0].damage_writers = 0;
+	damage_test_reply(test, &transfer, true, true);
+	KUNIT_EXPECT_FALSE(test, ctx->bo[0].damage_stamp.valid);
+
+	transfer = damage_test_begin(test, 0, small);
+	damage_test_complete(test, &transfer);
+	KUNIT_EXPECT_TRUE(test, ctx->bo[0].damage_stamp.valid);
+
+	ctx->bo[0].damage_writers = 1;
+	virtio_gpu_damage_recreate(ctx->vgdev, &ctx->bo[0]);
+	KUNIT_EXPECT_EQ(test, ctx->bo[0].damage_writers, 1U);
+	KUNIT_EXPECT_FALSE(test, ctx->bo[0].damage_tainted);
+	KUNIT_EXPECT_FALSE(test, ctx->bo[0].damage_stamp.valid);
+}
+
+static void damage_test_recreate_shared(struct kunit *test)
+{
+	struct damage_test *ctx = test->priv;
+	struct virtio_gpu_object *bo = &ctx->bo[0];
+
+	bo->damage_used = true;
+	bo->damage_tainted = true;
+	virtio_gpu_damage_recreate(ctx->vgdev, bo);
+	KUNIT_EXPECT_TRUE(test, bo->damage_repair);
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
+	KUNIT_CASE(damage_test_untracked_write),
+	KUNIT_CASE(damage_test_stale_plan),
+	KUNIT_CASE(damage_test_retirement),
+	KUNIT_CASE(damage_test_shared_repair),
+	KUNIT_CASE(damage_test_failed_export),
+	KUNIT_CASE(damage_test_earlier_writer),
+	KUNIT_CASE(damage_test_error_repair),
+	KUNIT_CASE(damage_test_recreate_shared),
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
diff --git a/drivers/gpu/drm/virtio/tests/virtgpu_transfer_test.c b/drivers/gpu/drm/virtio/tests/virtgpu_transfer_test.c
new file mode 100644
index 0000000000000000000000000000000000000000..8ac325ff9d039ede3b3bc71d795f00a6235a5b8c
--- /dev/null
+++ b/drivers/gpu/drm/virtio/tests/virtgpu_transfer_test.c
@@ -0,0 +1,415 @@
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
+	init_waitqueue_head(&ctx->vgdev->ctrlq.ack_queue);
+	spin_lock_init(&ctx->vgdev->ctrlq.qlock);
+	spin_lock_init(&ctx->vgdev->fence_drv.lock);
+	INIT_LIST_HEAD(&ctx->vgdev->fence_drv.fences);
+	ctx->vgdev->fence_drv.context = dma_fence_context_alloc(1);
+	virtio_gpu_transfer_init(ctx->vgdev);
+	/* Only GEM reference counting is needed; no device or backing is used. */
+	obj = &ctx->bo->bo.base.base;
+	kref_init(&obj->refcount);
+	obj->funcs = &transfer_test_bo_funcs;
+	dma_resv_init(&obj->_resv);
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
+	if (!ctx)
+		return;
+
+	virtio_gpu_transfer_stop(ctx->vgdev);
+	virtio_gpu_transfer_cancel_all(ctx->vgdev);
+	for (i = 0; i < ctx->count; i++)
+		virtio_gpu_transfer_put(ctx->owned[i]);
+	dma_resv_fini(&ctx->bo->bo.base.base._resv);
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
+	transfer = virtio_gpu_transfer_alloc(&ctx->bo->bo, 0);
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
+	struct virtio_gpu_vbuffer vbuf = {};
+	int ret;
+
+	spin_lock(&ctx->vgdev->ctrlq.qlock);
+	ret = virtio_gpu_transfer_admit(ctx->vgdev, transfer);
+	if (!ret) {
+		transfer->fence_id = virtio_gpu_transfer_request(ctx->vgdev, &vbuf, &request);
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
+static void transfer_test_suspend_admission(struct kunit *test)
+{
+	struct transfer_test *ctx = test->priv;
+	struct virtio_gpu_transfer *transfer = transfer_test_alloc(test);
+	struct virtio_gpu_ctrl_hdr response;
+
+	KUNIT_ASSERT_NOT_NULL(test, transfer);
+	KUNIT_ASSERT_EQ(test, transfer_test_publish(ctx, transfer), 0);
+	KUNIT_EXPECT_EQ(test, virtio_gpu_transfer_suspend(ctx->vgdev, 0), -EBUSY);
+	KUNIT_EXPECT_FALSE(test, ctx->vgdev->transfers_stopping);
+	response = transfer_test_response(transfer);
+	KUNIT_ASSERT_TRUE(test, virtio_gpu_transfer_reply(ctx->vgdev, transfer,
+							 &response, sizeof(response)));
+	KUNIT_EXPECT_EQ(test, virtio_gpu_transfer_suspend(ctx->vgdev, 0), 0);
+	KUNIT_EXPECT_TRUE(test, ctx->vgdev->transfers_stopping);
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
+	response.type = cpu_to_le32(VIRTIO_GPU_RESP_ERR_INVALID_PARAMETER);
+	KUNIT_EXPECT_TRUE(test, virtio_gpu_transfer_reply(ctx->vgdev, transfer,
+							  &response, sizeof(response)));
+	KUNIT_EXPECT_EQ(test, transfer->state, VIRTIO_GPU_TRANSFER_FAILED);
+	KUNIT_EXPECT_EQ(test, ctx->vgdev->transfer_count[0], 0);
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
+static void transfer_test_generic_event_is_not_response(struct kunit *test)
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
+	KUNIT_EXPECT_EQ(test, second->state, VIRTIO_GPU_TRANSFER_QUEUED);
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
+	KUNIT_EXPECT_EQ(test, first->state, VIRTIO_GPU_TRANSFER_COMPLETE);
+	KUNIT_EXPECT_EQ(test, ctx->vgdev->transfer_count[0], 0);
+}
+
+static void transfer_test_request_before_publish(struct kunit *test)
+{
+	struct transfer_test *ctx = test->priv;
+	struct virtio_gpu_transfer *transfer = transfer_test_alloc(test);
+	struct virtio_gpu_ctrl_hdr request = {};
+	struct virtio_gpu_vbuffer vbuf = {};
+
+	KUNIT_ASSERT_NOT_NULL(test, transfer);
+	/* The fence ID is prepared, but descriptor insertion then fails. */
+	transfer->fence_id = virtio_gpu_transfer_request(ctx->vgdev, &vbuf, &request);
+	KUNIT_EXPECT_EQ(test, le32_to_cpu(request.flags), VIRTIO_GPU_FLAG_FENCE);
+	KUNIT_EXPECT_EQ(test, le64_to_cpu(request.fence_id), transfer->fence_id);
+	KUNIT_EXPECT_EQ(test, transfer->state, VIRTIO_GPU_TRANSFER_PREPARED);
+	KUNIT_EXPECT_TRUE(test, list_empty(&ctx->vgdev->pending_transfers));
+	KUNIT_EXPECT_EQ(test, ctx->vgdev->transfer_count[0], 0);
+}
+
+static void transfer_test_writer_reply_dispatch(struct kunit *test)
+{
+	struct transfer_test *ctx = test->priv;
+	struct virtio_gpu_ctrl_hdr request = {};
+	struct virtio_gpu_ctrl_hdr response = {
+		.type = cpu_to_le32(VIRTIO_GPU_RESP_OK_NODATA),
+		.flags = cpu_to_le32(VIRTIO_GPU_FLAG_FENCE),
+	};
+	struct virtio_gpu_vbuffer writer = {}, legacy = {};
+
+	writer.damage_writer_id =
+		virtio_gpu_transfer_request(ctx->vgdev, &writer, &request);
+	response.fence_id = request.fence_id;
+
+	KUNIT_EXPECT_TRUE(test, virtio_gpu_transfer_matches(&response, sizeof(response),
+							   writer.damage_writer_id));
+	KUNIT_EXPECT_FALSE(test, virtio_gpu_vbuf_has_legacy_reply(&writer, &response));
+	KUNIT_EXPECT_TRUE(test, virtio_gpu_vbuf_has_legacy_reply(&legacy, &response));
+	response.flags = 0;
+	KUNIT_EXPECT_FALSE(test, virtio_gpu_vbuf_has_legacy_reply(&legacy, &response));
+}
+
+static void transfer_test_no_reservation_fence(struct kunit *test)
+{
+	struct transfer_test *ctx = test->priv;
+	struct virtio_gpu_transfer *transfer = transfer_test_alloc(test);
+	struct dma_resv *resv = &ctx->bo->bo.base.base._resv;
+
+	KUNIT_ASSERT_NOT_NULL(test, transfer);
+	KUNIT_ASSERT_EQ(test, transfer_test_publish(ctx, transfer), 0);
+	KUNIT_EXPECT_TRUE(test, dma_resv_test_signaled(resv, DMA_RESV_USAGE_READ));
+	virtio_gpu_transfer_stop(ctx->vgdev);
+	virtio_gpu_transfer_cancel_all(ctx->vgdev);
+	KUNIT_EXPECT_EQ(test, transfer->state, VIRTIO_GPU_TRANSFER_CANCELLED);
+}
+
+static struct kunit_case transfer_test_cases[] = {
+	KUNIT_CASE(transfer_test_suspend_admission),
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
+	KUNIT_CASE(transfer_test_generic_event_is_not_response),
+	KUNIT_CASE(transfer_test_request_before_publish),
+	KUNIT_CASE(transfer_test_writer_reply_dispatch),
+	KUNIT_CASE(transfer_test_no_reservation_fence),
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
