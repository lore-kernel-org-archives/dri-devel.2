Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE65E606A681
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 07:39:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=brOvgO1O
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 16E0610E59D;
	Sat, 19 Dec 2026 07:39:33 +0000 (UTC)
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com
 [209.85.214.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 669D810E5E2
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 07:39:25 +0000 (UTC)
Received: by mail-pl1-f170.google.com with SMTP id
 d9443c01a7336-2f59b45ce9cso314735ad.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:39:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797665965; x=1798270765; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jjNvZm8X1cWx+MqnnD1w+ywFf6bTBx6aNO7pmE5CXpI=;
 b=brOvgO1O8P2QFmKGjXOrkX+ZYD07Qvgm+VLWZX6rGxhHYr/66FWJxyZ6QtcAHHrD0l
 rRudGwPpXolhx0nx0JVC0PLvptE+mxZmoOuC0ZTcF5sygUfUyqWY8pyHhW0siIS/49gJ
 Y6TeSWkaDTcse08j2WyLMMwKEPGHCDMZSwmshagw47xuFHIkVNLmYLfC/d9jP/ETgXHC
 +CSvXzQ7YoLzLLBuNh+YFRy4rg1wOfJJW+0yOS7AqWlK7eq/KSiYbwVIPgLVgxnfSKzn
 gY4PxHpqzHgt5P6oBECaWgd/YZqEaVtiJyueNg+O1qGx6jwRrx6GZukZbImYe7TS5wJI
 dBvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797665965; x=1798270765;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jjNvZm8X1cWx+MqnnD1w+ywFf6bTBx6aNO7pmE5CXpI=;
 b=pme+2KnCbkQggx1ij7z3t6RAE1PvSujMGUfeRp7XukEs3R1fszl0kzsDEn67m46tGE
 kkg1RCrjhdiV44DTxS+FzFlYpP2ZwP3tC9zdcMXOekkuTNv2ym9xajz93494kXe/zmAJ
 MxZrwx5RcYBQ1c0r6+qHkSByiUCgSYesRSZcnJ+8HqTuFMzg9lcvwqDre3qQICNqcWm+
 QF4XMwu2ODHWOHldg2ku2NNEkZhnECifeJNOi7PKXfuQYuD/t0xmX/0nMtSLWPJ5nqnL
 tHzKXDaF1kp7PT2fPl312yxwFT/dgUZdlIoLTqFWuaqUNOwiPYSsWfCGkq30qzBMvNu1
 RN1Q==
X-Forwarded-Encrypted: i=1;
 AL+hErGwmK9iGQoIUdCKjyj4haRIQysj/rsBaOJY8GmmuYRGcNYGeh9ajMZ4pi+1m2ervWCs2QPc6mIlap4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGj6mMsdwfoBE/hSsTDVnQoQ0NkDXIIUIHBF3iBFa9owvzX+auE
 CseXwDtEjRGNoSDtmUOFvKKzNnbG6Ucp3Esgc9Rhre+zla2yX+sq/8v1
X-Gm-Gg: AZFdTZfaIB3sYlEhbu6rXE0X9SoJUhNVwWFY3kZstkekNdfcH9yaZW9Mcsd7HnzChTR
 M24oa9Bk/Foi+PCtE10TfsS8SVE9cNiRmN2LWyV0gdue/J5YfJjBbKhnxpsPAlFdUDmc3QBtbVS
 1erffjylEzcaXpGZFdkFeZWC8iuZx5SuRtuuTO9KS72YwEzBBJellF837s3rCDZmUjiOa05qDaS
 A5m2qryeM5e9GdyJ+nhETyf9BlfBPm0uRO8Llw4atidFB+5ho6c1ALMzXwtoWF1g0KMuUqXaZeR
 3WSHDsBPMqCzChntCScWwObywATNx6SjWAHhRZLBfVbY+rN6qknoOX59fihvyS5gWOZdredOgVA
 5v7H8aqj/QUObcbpLjX4wCEVd0T30mZ2rdEYZuOTnr3murlh0j3sYp4y/fTMgy6B6c/T6uVB73N
 S0PHqRKLYoaSCvm81BQQQ/TjbtpR1NHI84s68ByWqN/5wyZ0db7l3xhdmT2m1GexPFSlWc76lmX
 Sg0aWf1GtPIzINGGWTEI1FxKXPN6esqBY/8tBGszxZSoSyIQ2LJz7pImEJtRcShHWp3d353uMWp
 ooS3IbE/JYz8uJNPxgm5xZY4DKVFaKJu3/iLdT1b9tK3T+4=
X-Received: by 2002:a17:902:f787:b0:2f4:308c:65d3 with SMTP id
 d9443c01a7336-2f58cccd573mr7726125ad.44.1797665964347; 
 Fri, 18 Dec 2026 23:39:24 -0800 (PST)
Received: from [127.0.1.1] ([121.125.115.175])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f594cb6e6fsm4256515ad.30.2026.12.18.23.39.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 23:39:24 -0800 (PST)
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sat, 19 Dec 2026 16:36:08 +0900
Subject: [PATCH 3/7] drm/imagination: Stop locking reservations around map
 and unmap
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-pvr-vm-bind-v3-prep-v1-3-fc2a400f9e83@gmail.com>
References: <20261219-pvr-vm-bind-v3-prep-v1-0-fc2a400f9e83@gmail.com>
In-Reply-To: <20261219-pvr-vm-bind-v3-prep-v1-0-fc2a400f9e83@gmail.com>
To: Alessio Belle <alessio.belle@imgtec.com>, 
 Luigi Santivetti <luigi.santivetti@imgtec.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Matt Coster <opensource@mtcoster.net>, 
 Sarah Walker <sarah.walker@imgtec.com>, 
 Donald Robson <donald.robson@imgtec.com>, Sumit Semwal <sumits@kernel.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, Brendan King <Brendan.King@imgtec.com>
Cc: imagination@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Gyeyoung Baek <gye976@gmail.com>
X-Mailer: b4 0.15.1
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

The GPUVA lists are now protected by gpuva.lock instead of the
reservations, so map and unmap no longer need to lock the reservations.
Nothing else on that path relies on them.

Signed-off-by: Gyeyoung Baek <gye976@gmail.com>
Reviewed-by: Luigi Santivetti <luigi.santivetti@imgtec.com>
---
 drivers/gpu/drm/imagination/pvr_vm.c | 44 ------------------------------------
 1 file changed, 44 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_vm.c b/drivers/gpu/drm/imagination/pvr_vm.c
index cc7789a580661..887de2ce274b8 100644
--- a/drivers/gpu/drm/imagination/pvr_vm.c
+++ b/drivers/gpu/drm/imagination/pvr_vm.c
@@ -10,7 +10,6 @@
 #include "pvr_mmu.h"
 #include "pvr_rogue_fwif.h"
 
-#include <drm/drm_exec.h>
 #include <drm/drm_gem.h>
 #include <drm/drm_gpuvm.h>
 #include <drm/drm_print.h>
@@ -693,16 +692,6 @@ void pvr_destroy_vm_contexts_for_file(struct pvr_file *pvr_file)
 	}
 }
 
-static int
-pvr_vm_lock_extra(struct drm_gpuvm_exec *vm_exec)
-{
-	struct pvr_vm_bind_op *bind_op = vm_exec->extra.priv;
-	struct pvr_gem_object *pvr_obj = bind_op->pvr_obj;
-
-	/* Acquire lock on the GEM object being mapped/unmapped. */
-	return drm_exec_lock_obj(&vm_exec->exec, gem_from_pvr_gem(pvr_obj));
-}
-
 /**
  * pvr_vm_map() - Map a section of physical memory into a section of
  * device-virtual memory.
@@ -730,15 +719,6 @@ pvr_vm_map(struct pvr_vm_context *vm_ctx, struct pvr_gem_object *pvr_obj,
 	   u64 pvr_obj_offset, u64 device_addr, u64 size)
 {
 	struct pvr_vm_bind_op bind_op = {0};
-	struct drm_gpuvm_exec vm_exec = {
-		.vm = &vm_ctx->gpuvm_mgr,
-		.flags = DRM_EXEC_INTERRUPTIBLE_WAIT |
-			 DRM_EXEC_IGNORE_DUPLICATES,
-		.extra = {
-			.fn = pvr_vm_lock_extra,
-			.priv = &bind_op,
-		},
-	};
 
 	int err = pvr_vm_bind_op_map_init(&bind_op, vm_ctx, pvr_obj,
 					  pvr_obj_offset, device_addr,
@@ -750,16 +730,8 @@ pvr_vm_map(struct pvr_vm_context *vm_ctx, struct pvr_gem_object *pvr_obj,
 	pvr_gem_object_get(pvr_obj);
 
 	mutex_lock(&vm_ctx->lock);
-	err = drm_gpuvm_exec_lock(&vm_exec);
-	if (err)
-		goto err_cleanup;
-
 	err = pvr_vm_bind_op_exec(&bind_op);
 	pvr_vm_bind_op_sync(&bind_op);
-
-	drm_gpuvm_exec_unlock(&vm_exec);
-
-err_cleanup:
 	mutex_unlock(&vm_ctx->lock);
 	pvr_vm_bind_op_fini(&bind_op);
 
@@ -792,15 +764,6 @@ pvr_vm_unmap_obj_locked(struct pvr_vm_context *vm_ctx,
 			u64 device_addr, u64 size)
 {
 	struct pvr_vm_bind_op bind_op = {0};
-	struct drm_gpuvm_exec vm_exec = {
-		.vm = &vm_ctx->gpuvm_mgr,
-		.flags = DRM_EXEC_INTERRUPTIBLE_WAIT |
-			 DRM_EXEC_IGNORE_DUPLICATES,
-		.extra = {
-			.fn = pvr_vm_lock_extra,
-			.priv = &bind_op,
-		},
-	};
 
 	int err = pvr_vm_bind_op_unmap_init(&bind_op, vm_ctx, pvr_obj,
 					    device_addr, size);
@@ -809,16 +772,9 @@ pvr_vm_unmap_obj_locked(struct pvr_vm_context *vm_ctx,
 
 	pvr_gem_object_get(pvr_obj);
 
-	err = drm_gpuvm_exec_lock(&vm_exec);
-	if (err)
-		goto err_cleanup;
-
 	err = pvr_vm_bind_op_exec(&bind_op);
 	pvr_vm_bind_op_sync(&bind_op);
 
-	drm_gpuvm_exec_unlock(&vm_exec);
-
-err_cleanup:
 	pvr_vm_bind_op_fini(&bind_op);
 
 	return err;

-- 
2.43.0

