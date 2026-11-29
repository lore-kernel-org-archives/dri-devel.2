Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAEEC606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:15:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MZFNQPev
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B4F2F10F189;
	Mon, 30 Nov 2026 15:15:25 +0000 (UTC)
Received: from mail-yx2-f11.google.com (mail-yx2-f11.google.com
 [74.125.224.139])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2702310E0CF
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 15:45:00 +0000 (UTC)
Received: by mail-yx2-f11.google.com with SMTP id
 00721157ae682-8b2f75e9c8bso1728017b3.0
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 07:45:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795967099; cv=none;
 d=google.com; s=arc-20260327;
 b=c5kFwlbZ0OHjvqDYjrnqHr814KwhiW37+EqjOQn8OqselOXJ9rYvTktKbcjwLmXjZQ
 gv10Pxy7oCtnn++WZjbhiI+/NHYMzxbiXgWxvu/PJ3rkn/PKHdeM+DiF29a7/i8FMybX
 XZ7umB8s+Ojj1L+231FkZOT5GbDAt/A/9ujpRFz1MnAG+HedN59rQrOSSoY2fZSWn0Uv
 IjF77IBwr75AVMNdkb2dm7XAI5Shtd3Ned98YfB71XnVeWJF50eSkSDEuU+q057i8JyF
 JV/Yr1VlBWJqD+EjbJoajexew5X8G2yDXbmNNNjJeuqJkU0S4ZJuyGXqSOHWQw2nN4xD
 ScDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :mime-version:dkim-signature;
 bh=7bOfC61Y60LHvQ2KANAJXhMgUmz72BKN5PR2geUYs4o=;
 fh=vL2kQp+aNJnEdYrjIGnE+3BmZoGbRaKnDpZdg90Znms=;
 b=J5jylf+LrMdmiZo7gM92MakNVPvxsY3rmflftc0NCgT49kA5Jb2iV1VOm+2ptyaSWK
 o1Q7M6+EBfXehNoCMlMscf87r1XjE4CsR47YhHfqAmH/G8HcZeM5hNZNHGF+h466Yvay
 fbnaiMe44u4MzGoDbfLSrBhDp7Xd/UeptyU8EamEKpnUQVWWUoYodOIy+5vzH6imJTtB
 6FvgJrcz+Q2lt7tUBmArPtGdN7xHa/zJzWkGn3pQ00WRqG4INQ/bhLUxfVtiH7reYOI8
 CU5fji3H9TZFIfFs94iJQUQfJo53AX428ReSWtf2qw4a9cSkFNIHNPFhLRd7bDilnSlL
 IiaA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795967099; x=1796571899; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=7bOfC61Y60LHvQ2KANAJXhMgUmz72BKN5PR2geUYs4o=;
 b=MZFNQPevJpg8zNDgxiO283TytZqxQWd8d4I4ra/3JOLSOeK/qZuKOEtNQhPb76O9BN
 O8RZ0gMbC1RuB9VIZ1k6ZlLhQHX3jPLA10fljALs5w+9KRGkLcBYgwLxE9ojFBHMWhRz
 Efh9EW11aQbHj9Hn1mlQQ4QMMxQl5+2nA22rJw++2Tt7Wfz8oQ+BxYGV0XQUT9z40m/7
 j/GlNftAwwdWc23niFecKYP25v3afg8Y1nKIp6lLxWeWPygpPjn3OQXF2YzrUc66X5qQ
 VazCnmqVz74HdRT9+dDF9d93z4GCaP4z1W6deN1B+i/0ovCTMXub/TfBJ8YJPHGINwhp
 mjpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795967099; x=1796571899;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=7bOfC61Y60LHvQ2KANAJXhMgUmz72BKN5PR2geUYs4o=;
 b=d0OYW8FA00CeFIM9JYe8LDgp5/IG98ypoJGL8SJoDuykVWimqoispEi2hI6HlgoXW6
 SlfIslNfvAPaAKQu1rEwC90e1SplqxoAkVURN12N8qfavULEkJCACTMbPATSNzLcKNa+
 ntYkQlp6TERmY48CSGNx/FpN59v25aRyzfjpYpIC4XBahuSYD7ZJ2Gc98cqna27TAh+b
 66Et2P/zv09KZgbGhP6w4SOpUH86Z/QMMoYQPT2YKGmNQ56r43XCOMpV6ypDwt8tVOo8
 4ngF93XPL60548AALyP/pzm9rH6A/lF20/bHtg5+ZoVvn4q8s8ARPhvFB3FKCPXtXbQG
 p1uA==
X-Forwarded-Encrypted: i=1;
 AL+hErFf0XAJWmwRdp1HrEukzlH63GDcRqpDMwqMsj/StuRqKPN7PfqyMm0FneJrLsilhF9IyPulxiWR4aw=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8rX28RVgptFsJNc4neJaqWSo0oF+i+v4tljdvPkOpnwETLO7FV
 p7qUAHvjiQ8BIqpV7iKRh7fhQO94EZKCwLtvpfQFannyRCoK1UmjEpw45coKQbdPHbERspNu16J
 mxgdj866Jh9FtnL6i5gIlsASW+vBOCjI=
X-Gm-Gg: AZFdTZe+Lk/Agw7ixmn6ah0s2RFBtvw5bZQlWQ9yQAgt/ziFpn+n5pwDxZmtoJtlC0n
 z1w6TEXZXHdynIhUNkpnYa9RDZOuMailSPfQHzHIe/sYKtgYbm7VPvpk14zi73kk7ZPCOwedUKp
 x18np/bVsepJBlHHCKoDN63gloIIy8Y2XbIEu2Z5L6EpuxfNux17zrb/RKTuRd6UsYwZTtLOoqY
 iLO2oFio2x0gaKfZBbIS31zTaUdr49fk0M4ecQ8+IKG8mvYVlU9LZzJTSdhhPbEyXrZfH9u7n6i
 0/raJ+SSKFXxMYWQ1HDmUlesJB903e06SryuYLOUFeIpT9H/YEj7q+GgEI4ShmJVLTZuvxb4H8U
 wL4D+WsQflvj0XAPDo+LqtFasy6LHvEPFGxA=
X-Received: by 2002:a05:690e:1c08:b0:675:5af7:b8d7 with SMTP id
 956f58d0204a3-67df40d0264mr25851357d50.0.1795967099008; Sun, 29 Nov 2026
 07:44:59 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST; 
 Sun, 29 Nov 2026 15:44:58 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: =?UTF-8?B?5a6L5rKb5rO9?= <peisong0528@gmail.com>
Date: Sun, 29 Nov 2026 15:44:58 +0000
X-Gm-Features: Aa3M54oqrnizdtVebpam2y1bZCBtAMkH3ggcxaemwvhX3bsFxqex_ET3YRody5k
Message-ID: <CALbj1i4SvbFbkW9tEnpxg7cVMaq=hJnpDAobiyjdfYhYdLgz7w@mail.gmail.com>
Subject: [PATCH] drm/ttm/tests: Test eviction with the only candidate reserved
To: Natalie Vock <nat@pixelcluster.dev>,
 Arun Pravin <arunpravin.paneerselvam@amd.com>
Cc: Matthew Auld <matthew.auld@intel.com>,
 Matthew Brost <matthew.brost@intel.com>, 
 =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Mon, 30 Nov 2026 15:13:06 +0000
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Cover allocation pressure when the only evictable buffer object's
reservation lock is held by another thread. Fill the mock VRAM manager
with one unpinned BO and initialize the requesting BO in system memory.

Coordinate the lock holder with completions. With no ww acquisition
ticket and the default allocation flags, check that ttm_bo_validate()
returns -ENOMEM while both resources, their memory types, manager usage,
and bytes_moved remain unchanged. Release and join the holder, then
repeat the same validation and check that eviction and allocation
succeed. Join the worker before destroying either BO on every exit path.

This covers reservation-lock contention without changing the mock move
implementation or production behavior.

AI assistance: OpenAI Codex generated this test and description, traced
the existing error and cleanup paths, and orchestrated the build and
KUnit validation. The task was to test a sole busy eviction candidate,
check the public errno and unchanged resources, and verify success after
clearing the busy condition. Human review and DCO certification remain
the submitter's responsibility.
Signed-off-by: =E5=AE=8B=E6=B2=9B=E6=B3=BD <peisong0528@gmail.com>
---
Base: drm-misc-next 5ce32a0c94a827ff44ee60898c28060714dcff75

Validation was performed by Codex through the official kunit.py entry
point with QEMU TCG. The target-tree arm64 configuration used the TTM
.kunitconfig plus CONFIG_COMPILE_TEST=3Dy and no real GPU driver:

- Unmodified target, all ttm*: 102/102 passed.
- Patched target: new test 1/1, validate suite 36/36, all ttm* 103/103.
- Fresh-boot A/B repeats: old async-fence test 10 times per variant,
  and all ttm* 5 times per variant. All passed, with no BUG/Oops.
- Full runs retain two warnings from existing negative tests; these
  were present in both variants. The isolated tests had none.
- checkpatch --strict --no-signoff: 0 errors, warnings, or checks.

Earlier work used mainline 4f069ab1ec243e6b60dc438772905855c60774e8.
On its x86_64 QEMU configuration, four pool tests failed before and
after the patch. Twenty full-suite reruns of each variant retained
exactly those failures. On that same unmodified mainline commit,
the arm64 full suite passed 102/102. This is consistent with the
x86-specific global-pool initialization path in the existing fixture,
not a fix to that path. No failing test was removed or disabled.

One earlier patched full run had a general-protection fault in the
existing dma-resv-signal helper before the new test executed. It has
not reproduced in the paired reruns: 30 isolated async-fence boots
per variant and 20 full boots per variant, plus 50 isolated boots
per variant under KASAN and two virtual CPUs. The new test also
passed 10 KASAN/SMP boots. Its exact cause remains unresolved; these
results do not establish that the original fault has been fixed.
The old helper has an unjoined-worker lifetime gap, but this is a
source-review finding, not a confirmed diagnosis of that one fault.
No existing test or production implementation was changed here.

Reproduction on the target source, before and after applying this patch:

  python3 tools/testing/kunit/kunit.py run --arch=3Darm64 \
    --cross_compile=3Daarch64-linux-gnu- \
    --kunitconfig=3Ddrivers/gpu/drm/ttm/tests/.kunitconfig \
    --kconfig_add CONFIG_COMPILE_TEST=3Dy 'ttm*'

Use 'ttm_bo_validate.ttm_bo_validate_busy_resv_evict' to select the new
case and 'ttm_bo_validate' for its suite. This requires the cross
compiler and qemu-system-aarch64 on PATH. Exact project-local commands,
configs, image hashes, and raw logs are included in the review bundle.

 drivers/gpu/drm/ttm/tests/ttm_bo_validate_test.c | 158 +++++++++++++++++++
 1 file changed, 158 insertions(+)

diff --git a/drivers/gpu/drm/ttm/tests/ttm_bo_validate_test.c
b/drivers/gpu/drm/ttm/tests/ttm_bo_validate_test.c
--- a/drivers/gpu/drm/ttm/tests/ttm_bo_validate_test.c
+++ b/drivers/gpu/drm/ttm/tests/ttm_bo_validate_test.c
@@ -2,8 +2,11 @@
 /*
  * Copyright =C2=A9 2023 Intel Corporation
  */
+#include <linux/completion.h>
 #include <linux/delay.h>
+#include <linux/jiffies.h>
 #include <linux/kthread.h>
+#include <linux/sched/task.h>

 #include <drm/ttm/ttm_resource.h>
 #include <drm/ttm/ttm_placement.h>
@@ -967,6 +970,160 @@

 	ttm_mock_manager_fini(priv->ttm_dev, mem_type);
 	ttm_mock_manager_fini(priv->ttm_dev, mem_multihop);
+}
+
+struct ttm_bo_resv_lock {
+	struct ttm_buffer_object *bo;
+	struct completion locked;
+	struct completion release;
+	int err;
+};
+
+static int ttm_bo_hold_resv(void *arg)
+{
+	struct ttm_bo_resv_lock *lock =3D arg;
+
+	lock->err =3D ttm_bo_reserve(lock->bo, false, false, NULL);
+	complete(&lock->locked);
+	if (lock->err)
+		return lock->err;
+
+	wait_for_completion(&lock->release);
+	ttm_bo_unreserve(lock->bo);
+
+	return 0;
+}
+
+static void ttm_bo_validate_busy_resv_evict(struct kunit *test)
+{
+	struct ttm_operation_ctx ctx_init =3D { }, ctx_val =3D { };
+	struct ttm_test_devices *priv =3D test->priv;
+	struct ttm_place place =3D { .mem_type =3D TTM_PL_VRAM };
+	struct ttm_place sys_place =3D { .mem_type =3D TTM_PL_SYSTEM };
+	struct ttm_placement placement =3D {
+		.num_placement =3D 1,
+		.placement =3D &place,
+	};
+	struct ttm_placement sys_placement =3D {
+		.num_placement =3D 1,
+		.placement =3D &sys_place,
+	};
+	struct ttm_buffer_object *bo, *bo_evictable;
+	struct ttm_resource *old_res, *old_evict_res;
+	struct ttm_resource_manager *man;
+	struct ttm_bo_resv_lock lock;
+	struct task_struct *task;
+	unsigned long timeout;
+	bool retry =3D false;
+	int err;
+
+	bo =3D kunit_kzalloc(test, sizeof(*bo), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, bo);
+	bo_evictable =3D kunit_kzalloc(test, sizeof(*bo_evictable), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, bo_evictable);
+
+	err =3D ttm_mock_manager_init(priv->ttm_dev, TTM_PL_VRAM, MANAGER_SIZE);
+	KUNIT_ASSERT_EQ(test, err, 0);
+	err =3D ttm_mock_manager_init(priv->ttm_dev, TTM_PL_TT, MANAGER_SIZE);
+	KUNIT_EXPECT_EQ(test, err, 0);
+	if (err)
+		goto fini_vram;
+	man =3D ttm_manager_type(priv->ttm_dev, TTM_PL_VRAM);
+
+	/* One unpinned BO fills VRAM, so it is the only eviction candidate. */
+	drm_gem_private_object_init(priv->drm, &bo_evictable->base, MANAGER_SIZE)=
;
+	err =3D ttm_bo_init_reserved(priv->ttm_dev, bo_evictable, ttm_bo_type_dev=
ice,
+				   &placement, PAGE_SIZE, &ctx_init, NULL, NULL,
+				   &dummy_ttm_bo_destroy);
+	KUNIT_EXPECT_EQ(test, err, 0);
+	if (err)
+		goto fini_tt;
+	ttm_bo_unreserve(bo_evictable);
+
+	drm_gem_private_object_init(priv->drm, &bo->base, BO_SIZE);
+	err =3D ttm_bo_init_reserved(priv->ttm_dev, bo, ttm_bo_type_device,
+				   &sys_placement, PAGE_SIZE, &ctx_init, NULL,
+				   NULL, &dummy_ttm_bo_destroy);
+	KUNIT_EXPECT_EQ(test, err, 0);
+	if (err)
+		goto fini_evictable;
+	ttm_bo_unreserve(bo);
+	old_res =3D bo->resource;
+	old_evict_res =3D bo_evictable->resource;
+
+	lock.bo =3D bo_evictable;
+	init_completion(&lock.locked);
+	init_completion(&lock.release);
+	task =3D kthread_create(ttm_bo_hold_resv, &lock, "ttm-resv-lock");
+	KUNIT_EXPECT_FALSE(test, IS_ERR(task));
+	if (IS_ERR(task))
+		goto fini_bo;
+	get_task_struct(task);
+	wake_up_process(task);
+
+	timeout =3D wait_for_completion_timeout(&lock.locked, 5 * HZ);
+	KUNIT_EXPECT_NE(test, timeout, 0UL);
+	if (!timeout)
+		goto stop_thread;
+	KUNIT_EXPECT_EQ(test, lock.err, 0);
+	if (lock.err)
+		goto stop_thread;
+
+	/* Without a ticket, eviction skips the candidate's busy reservation. */
+	err =3D ttm_bo_reserve(bo, false, false, NULL);
+	KUNIT_EXPECT_EQ(test, err, 0);
+	if (err)
+		goto stop_thread;
+	err =3D ttm_bo_validate(bo, &placement, &ctx_val);
+	ttm_bo_unreserve(bo);
+
+	KUNIT_EXPECT_EQ(test, err, -ENOMEM);
+	KUNIT_EXPECT_PTR_EQ(test, bo->resource, old_res);
+	KUNIT_EXPECT_PTR_EQ(test, bo_evictable->resource, old_evict_res);
+	KUNIT_EXPECT_NOT_NULL(test, bo->resource);
+	if (bo->resource)
+		KUNIT_EXPECT_EQ(test, bo->resource->mem_type, TTM_PL_SYSTEM);
+	KUNIT_EXPECT_NOT_NULL(test, bo_evictable->resource);
+	if (bo_evictable->resource)
+		KUNIT_EXPECT_EQ(test, bo_evictable->resource->mem_type, TTM_PL_VRAM);
+	KUNIT_EXPECT_EQ(test, bo_evictable->pin_count, 0);
+	KUNIT_EXPECT_EQ(test, ctx_val.bytes_moved, 0);
+	KUNIT_EXPECT_EQ(test, ttm_resource_manager_usage(man), MANAGER_SIZE);
+	retry =3D true;
+
+stop_thread:
+	complete(&lock.release);
+	err =3D kthread_stop_put(task);
+	KUNIT_EXPECT_EQ(test, err, 0);
+	if (!retry || err)
+		goto fini_bo;
+
+	/* Retry the same placement after releasing only the candidate's lock. */
+	err =3D ttm_bo_reserve(bo, false, false, NULL);
+	KUNIT_EXPECT_EQ(test, err, 0);
+	if (err)
+		goto fini_bo;
+	err =3D ttm_bo_validate(bo, &placement, &ctx_val);
+	ttm_bo_unreserve(bo);
+
+	KUNIT_EXPECT_EQ(test, err, 0);
+	KUNIT_EXPECT_NOT_NULL(test, bo->resource);
+	if (bo->resource)
+		KUNIT_EXPECT_EQ(test, bo->resource->mem_type, TTM_PL_VRAM);
+	KUNIT_EXPECT_NOT_NULL(test, bo_evictable->resource);
+	if (bo_evictable->resource)
+		KUNIT_EXPECT_EQ(test, bo_evictable->resource->mem_type, TTM_PL_SYSTEM);
+	KUNIT_EXPECT_EQ(test, ctx_val.bytes_moved, 2 * MANAGER_SIZE + BO_SIZE);
+	KUNIT_EXPECT_EQ(test, ttm_resource_manager_usage(man), BO_SIZE);
+
+fini_bo:
+	ttm_bo_fini(bo);
+fini_evictable:
+	ttm_bo_fini(bo_evictable);
+fini_tt:
+	ttm_mock_manager_fini(priv->ttm_dev, TTM_PL_TT);
+fini_vram:
+	ttm_mock_manager_fini(priv->ttm_dev, TTM_PL_VRAM);
 }

 static void ttm_bo_validate_deleted_evict(struct kunit *test)
@@ -1197,6 +1354,7 @@
 	KUNIT_CASE(ttm_bo_validate_happy_evict),
 	KUNIT_CASE(ttm_bo_validate_all_pinned_evict),
 	KUNIT_CASE(ttm_bo_validate_allowed_only_evict),
+	KUNIT_CASE(ttm_bo_validate_busy_resv_evict),
 	KUNIT_CASE(ttm_bo_validate_deleted_evict),
 	KUNIT_CASE(ttm_bo_validate_busy_domain_evict),
 	KUNIT_CASE(ttm_bo_validate_evict_gutting),
