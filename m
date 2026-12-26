Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A99E606A33A
	for <dri-devel@archiver.kernel.org>; Sat, 26 Dec 2026 19:06:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L5NEtPgt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D9C3210E733;
	Sat, 26 Dec 2026 19:06:50 +0000 (UTC)
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com
 [74.125.82.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 60B0610E733
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 19:06:42 +0000 (UTC)
Received: by mail-dy1-f180.google.com with SMTP id
 5a478bee46e88-38d03109f4cso3277941eec.0
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 11:06:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798312002; x=1798916802; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DkcX9gua2bhLQQccW0hgpPBykmlyy5me1laR0z3kPYg=;
 b=L5NEtPgtuxsQGlZD/woNX679gUO0uC/IqhqFsjDkxb1vvIO+VbFUU8vnRbFdvgFcy+
 2PhxFsz480ZRK8q3jdu/CzJLNiyLDGhcg9f91/AU2xZqIXaDt8RdwmpK76VGcqk2mVNY
 NB6o1k10Wliw/pgxSMDCpd6PibP0VWq4pPW7K9oYmoWprbSDB2O/WDqOkvEjMBPkrzsF
 uRDtmhpb3qnepskgcrcZwh2rLsgRdVVCaIABrt+torP9YcTEzQSFVcOP5uEx0KQAV34A
 atjuMB2xp+4XSU7ucv5oNqF5Fc829p1S7+TSrjsOur2W9YHJemcTmvo1CzcpXTt9TFmk
 4Nxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798312002; x=1798916802;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=DkcX9gua2bhLQQccW0hgpPBykmlyy5me1laR0z3kPYg=;
 b=pLWXmReX79W5SK+ZB8bJUtYYynxvlLYXqnvLVX5qRZyCk6JHRfjgYZdUeqcLNTQxbH
 F9+UaoIWLN6G9cKALZpT0BOGmTf6+kDwmoaH9yW/5WexWf7MKw9kAKg2TLpPS40lRZSV
 IbzFBGw8y8pKTeuBwelMoTKdBmC6+D1uzc5qXOA8qSuzUKkvFZa1BZePEHLsI2YjaRTF
 ECFk4ksSe/lMEP3e3KndHTqPH9OrHZGIi1ts52oTTODsV6Eq9kHaJoAxTKROvfpe1T/L
 ScbPCZ7i+8QBBDoyrh2G/DPrm+zEeExSHH2+WiTC8ziw9HASeIearh4/gGaxEKZ00OYG
 rxDQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGn5u1/bfhuHMERUwOYrMP/MzdZTjPiwKE4nk6q5aPv1UmgOqoQITqVE9j27AkCdIubwFBU8IZ2wKY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE5p1pyiJ62DX//zl7i3WKOdSMoLNfvsz2eKjXjnniv1QhG4XWs
 JtmwiILoFxX75JV90jqbV/XTyMnFxQNjFrZS8eAuQW8qq0sXb4RcPlmi
X-Gm-Gg: AZFdTZeEJaszDMk3p7MeCWBj3t0MB4O+PY3ZMyuBSBvq3zAqHCp1Sh0a8StJXiFuf44
 fHb0K5U7kWuhWTPHkvdZ1p7XCxESNoHSe/bPXLEgid8Gu0T4OZk/Odf2THdjFnnBvNJYUqV0ccF
 6crcI7GZP4Nb4P4gvODuplkLf+eYlJF5xThOhlxi3+iHI9VodG/MATWTidqdVuwUqZTEvuiF04r
 06kYk23BbjwQk0MqhHfWU/BzH0ral+ccbgcVhmNI7xTrlrQQE4sPzWbm3OwlcQHAatZbZeAopoX
 Ga6FIjIRbpWWj72zl21JdlJnXqbGbDFwMKe8vr9UfpHGX1XkIUDXh/L9JvmJTa9n+D6kqd3wh8u
 FbGdBKRfgX6Saw3EKj95nkDrX0k3qiTFJcL//B+hp/CMapanhZoSAGpki5xH7jC0OwHGEg1impe
 KFGVp8Zt1nrh5zuArmR3yMF+a6yWiENZWWdU+vjVNjEX37bDFTOrcSlhPe55disNhiPvjb7xxHp
 nYlVmV54/r5p4pW45OOKwIV0VczR3vP8iArJAOWycpl+vlr1Z91Z71YL+/anqjHzuvYMonXkojh
 H3H1dkbNn9VrHMWrm5TJCw+6AUhuga1jMaO5PB1M4/B4aRybeq/d1WOtvwcu2gsWVDr2
X-Received: by 2002:a05:7300:dc05:b0:38a:37a4:c403 with SMTP id
 5a478bee46e88-38b18206227mr22585165eec.8.1798312001615; 
 Sat, 26 Dec 2026 11:06:41 -0800 (PST)
Received: from [127.0.1.1] ([121.125.115.175])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d2cc2384esm19967224eec.9.2026.12.26.11.06.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 11:06:41 -0800 (PST)
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sun, 27 Dec 2026 04:05:38 +0900
Subject: [PATCH v2 3/7] drm/imagination: Stop locking reservations around
 map and unmap
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261227-pvr-vm-bind-v3-prep-v2-3-fb534da51a76@gmail.com>
References: <20261227-pvr-vm-bind-v3-prep-v2-0-fb534da51a76@gmail.com>
In-Reply-To: <20261227-pvr-vm-bind-v3-prep-v2-0-fb534da51a76@gmail.com>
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
 linaro-mm-sig@lists.linaro.org, Ryan Brue <ryanbrue.dev@gmail.com>, 
 Gyeyoung Baek <gye976@gmail.com>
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
Tested-by: Ryan Brue <ryanbrue.dev@gmail.com> # amazon-suez
---
 drivers/gpu/drm/imagination/pvr_vm.c | 46 ------------------------------------
 1 file changed, 46 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_vm.c b/drivers/gpu/drm/imagination/pvr_vm.c
index 276f39e2681a..9cac9a99a895 100644
--- a/drivers/gpu/drm/imagination/pvr_vm.c
+++ b/drivers/gpu/drm/imagination/pvr_vm.c
@@ -10,7 +10,6 @@
 #include "pvr_mmu.h"
 #include "pvr_rogue_fwif.h"
 
-#include <drm/drm_exec.h>
 #include <drm/drm_gem.h>
 #include <drm/drm_gpuvm.h>
 #include <drm/drm_print.h>
@@ -692,16 +691,6 @@ void pvr_destroy_vm_contexts_for_file(struct pvr_file *pvr_file)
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
@@ -729,15 +718,6 @@ pvr_vm_map(struct pvr_vm_context *vm_ctx, struct pvr_gem_object *pvr_obj,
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
@@ -749,17 +729,8 @@ pvr_vm_map(struct pvr_vm_context *vm_ctx, struct pvr_gem_object *pvr_obj,
 	pvr_gem_object_get(pvr_obj);
 
 	mutex_lock(&vm_ctx->lock);
-	err = drm_gpuvm_exec_lock(&vm_exec);
-	if (err)
-		goto err_cleanup;
-
 	err = pvr_vm_bind_op_exec(&bind_op);
-
-	drm_gpuvm_exec_unlock(&vm_exec);
-
 	pvr_vm_bind_op_sync(&bind_op);
-
-err_cleanup:
 	mutex_unlock(&vm_ctx->lock);
 	pvr_vm_bind_op_fini(&bind_op);
 
@@ -792,15 +763,6 @@ pvr_vm_unmap_obj_locked(struct pvr_vm_context *vm_ctx,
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
@@ -809,17 +771,9 @@ pvr_vm_unmap_obj_locked(struct pvr_vm_context *vm_ctx,
 
 	pvr_gem_object_get(pvr_obj);
 
-	err = drm_gpuvm_exec_lock(&vm_exec);
-	if (err)
-		goto err_cleanup;
-
 	err = pvr_vm_bind_op_exec(&bind_op);
-
-	drm_gpuvm_exec_unlock(&vm_exec);
-
 	pvr_vm_bind_op_sync(&bind_op);
 
-err_cleanup:
 	pvr_vm_bind_op_fini(&bind_op);
 
 	return err;

-- 
2.43.0

