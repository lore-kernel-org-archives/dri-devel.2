Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CD51606A683
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 10:17:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DeOf/w4j
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 70AD010E91B;
	Mon, 21 Dec 2026 10:17:19 +0000 (UTC)
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com
 [209.85.214.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5675510F4F6
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 10:17:13 +0000 (UTC)
Received: by mail-pl1-f179.google.com with SMTP id
 d9443c01a7336-2f4fcfea5f2so2734725ad.0
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 02:17:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797848233; x=1798453033; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=MzZmZxmwYn8otTDcvscb5i1gWWMIM2tXZmgAL2o7IFk=;
 b=DeOf/w4jhTXKAbF3MFgtmKKkatzHq7gnQWJ+qxyjGRq6d8IxP4FjsJf6BwEh69BPlG
 DVcp+CQBvMaMyNeDYg848Ex/xXDmwyzsIBB28CF4zaReehMt2Wqtw/sYwKSPcPsDmVUR
 4iscmtSQfO5bM5wPKXDu5wyuSFWSR4X4BQd23AhnELX3XtYCt14BVrXOc5DTAUfoWOk7
 dR+f1Mllj1AGFPA6bRFqhOqVPXCHUaZqa12ns1iuZLwzaCEXQ7Ehgk1MPV7ExD8/ES6c
 9nVpP1a1i3nbrmBdKtCqM3PuxuoMCfJXAOO3ZAVBYjKV+CbxueGhOGekKRiBds0jbmWM
 YQtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797848233; x=1798453033;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=MzZmZxmwYn8otTDcvscb5i1gWWMIM2tXZmgAL2o7IFk=;
 b=o4xThrGsq9oH4oMlRax027+dbtYwVQeIj5CBI0V6WQVQAThPhmTOwabgbgHFCUSau5
 DhtyOhU4UKFC+HF8Mx12A4flTQeXeKSzhNCiXtbsbXNbRgIWBBKaFaj6wKzdk9xqy9Sr
 50dJQdHu9nXas9EGRWyq9LONszjSnKENthqDSU0ZoT9iBi5z2dndg4R4B1ZVlnuyAVBA
 QGWpOTeEj0i7Bl3PxHSQcgTFXKHPwWeu+yv7WVaPazwFS348Dvznpt1EmGOfXN80oXJ8
 xKGvD1+VOrORnKqkP27pEHTJi8VY9uaRI768+jCZXylfdVgu5K22MFKAuOjlbMcXnCH/
 u42g==
X-Forwarded-Encrypted: i=1;
 AL+hErFiphQ7fBsrSI6OaJSiaBkNvOh/dkOlIjJaj05s3LP4zuGyXHVQoZqc5dL5IMIGGxXQiKPAoNDGQwQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEjsW21G3EfkkNjRwgN8OTbVaX9LYATcJgChVaSK9tIAe+Hq9U4
 LyD9bpTNsOpt9X/4AW0GkghPvJ4MxRv3bocnl3Ju/0BEUOIJDJQXy7QS
X-Gm-Gg: AZFdTZecpjUFemKGi67rMsCLvorO7K6WqShKKsZqDogIP2yJlfkx0cHCRhXiPu5hIWG
 ILZGFYWHnkoLAThfb7aIW6XdeY+nkzGbxbwYZyDODj8492RY/BjeONPtNKkIxsi9QVQOTaPPC6l
 RYpzGSYVnQuKPweb5FeQ2nKclVdTXWMjw8rfMolQoLr1Gp2vWlyZWw+rkPfQ1908vB3W2zjDeI5
 0X6nNL07zy/Dng7OjHWLdLNWZn4ZbywfBUCKEjSFwHYunBreVHnaqNjdjs3UVuWmjYCXmqItm+X
 POuX+msb1Z1MpSUjnH3oD9zMFKyrnXoeAiMfOauqDxbC3n3XXqeZ2Is8g+Ijv4gLKc5E8xOtDqY
 Ldfia3ZNHsAbMKe6fdwEUQQw1R3YlUa/CUyUk6M/iKFUfSGi5qCk0vtTjTA5hXUzXCh8AqqYpe0
 9VnBewpbUm3q6h9gap9tLzyoPMMu8FLZOIYIw1h5OQnPdiZphrqaxdN490q9yzwf7WtRi2n2LiH
 SH7R06JJtRSUVbKMr5U7sgCklMPI+55oajfxr+X86zxOxY33Y2GJnXdml/BrZd/2AGh6c8MTu0L
 aftZfrQLrtP3ZZ+KpJlK3rJo8JlclS9gtpzqAc+9HpYDkg==
X-Received: by 2002:a17:903:2b0f:b0:2f5:342:c5f6 with SMTP id
 d9443c01a7336-2f58cb4608emr93883945ad.1.1797848232756; 
 Mon, 21 Dec 2026 02:17:12 -0800 (PST)
Received: from [127.0.0.1] ([204.152.208.132])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f58a212449sm42049715ad.25.2026.12.21.02.17.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 02:17:12 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Qiang Yu <yuq825@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, lima@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH v3] drm/lima: disallow sharing heap buffers across VMs
Date: Mon, 21 Dec 2026 18:16:37 +0800
Message-ID: <20261221101642.2175315-1-wirsbf@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Heap buffers are intended to be used by a single VM and task stream,
and lima already rejects pinning, vmapping and mmapping them. However,
they can still be shared with another VM through PRIME export (including
importing it back into lima on the same device, which bypasses .pin())
or legacy GEM flink/open. When a shared heap buffer grows, another VM
can hit a scatterlist use-after-free in bo->base.sgt or a NULL pointer
dereference on vm->bts[pbe].cpu.

Reject exporting heap buffers in .export and reject adding a heap buffer
to a second VM in lima_vm_bo_add() while keeping same-VM refcount
increments working.

Fixes: 6aebc51d7aef ("drm/lima: support heap buffer creation")
Cc: stable@vger.kernel.org
Suggested-by: Qiang Yu <yuq825@gmail.com>
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
v3:
- Instead of serializing cross-VM heap expansion with bo->lock, disallow
  sharing heap buffers across VMs via PRIME export or GEM flink/open, as
  heap buffers are only intended for a single VM/task stream (Qiang Yu).
  This also closes the cross-VM vm->bts[pbe].cpu NULL dereference noted
  in v2.
- Link to v2: https://lore.kernel.org/dri-devel/20261220105010.1509884-1-wirsbf@gmail.com/

v2:
- Resend after v1 was not received by the maintainer.
- Keep lima_vm_map_bo() name instead of renaming to lima_vm_map_bo_locked(),
  since it has a single caller and asserts bo->lock via lockdep.

 drivers/gpu/drm/lima/lima_gem.c | 13 +++++++++++++
 drivers/gpu/drm/lima/lima_vm.c  |  5 +++++
 2 files changed, 18 insertions(+)

diff --git a/drivers/gpu/drm/lima/lima_gem.c b/drivers/gpu/drm/lima/lima_gem.c
index 97e1dc541..2a245adb4 100644
--- a/drivers/gpu/drm/lima/lima_gem.c
+++ b/drivers/gpu/drm/lima/lima_gem.c
@@ -9,6 +9,7 @@
 #include <linux/dma-mapping.h>
 
 #include <drm/drm_file.h>
+#include <drm/drm_prime.h>
 #include <drm/drm_syncobj.h>
 #include <drm/drm_timeout.h>
 
@@ -178,6 +179,17 @@ static void lima_gem_object_close(struct drm_gem_object *obj, struct drm_file *f
 	lima_vm_bo_del(vm, bo);
 }
 
+static struct dma_buf *lima_gem_prime_export(struct drm_gem_object *obj,
+					     int flags)
+{
+	struct lima_bo *bo = to_lima_bo(obj);
+
+	if (bo->heap_size)
+		return ERR_PTR(-EINVAL);
+
+	return drm_gem_prime_export(obj, flags);
+}
+
 static int lima_gem_pin(struct drm_gem_object *obj)
 {
 	struct lima_bo *bo = to_lima_bo(obj);
@@ -213,6 +225,7 @@ static const struct drm_gem_object_funcs lima_gem_funcs = {
 	.open = lima_gem_object_open,
 	.close = lima_gem_object_close,
 	.print_info = drm_gem_shmem_object_print_info,
+	.export = lima_gem_prime_export,
 	.pin = lima_gem_pin,
 	.unpin = drm_gem_shmem_object_unpin,
 	.get_sg_table = drm_gem_shmem_object_get_sg_table,
diff --git a/drivers/gpu/drm/lima/lima_vm.c b/drivers/gpu/drm/lima/lima_vm.c
index c1b75b15c..3ec9135ba 100644
--- a/drivers/gpu/drm/lima/lima_vm.c
+++ b/drivers/gpu/drm/lima/lima_vm.c
@@ -109,6 +109,11 @@ int lima_vm_bo_add(struct lima_vm *vm, struct lima_bo *bo, bool create)
 		return -ENOENT;
 	}
 
+	if (bo->heap_size && !list_empty(&bo->va)) {
+		err = -EINVAL;
+		goto err_out0;
+	}
+
 	bo_va = kzalloc_obj(*bo_va);
 	if (!bo_va) {
 		err = -ENOMEM;

base-commit: 55a36ac33a2cf0f64477c5d51d10a70b7a7e39df
-- 
2.56.1
