Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED54F606A32C
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 12:31:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0v5W/bKq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5D11310E449;
	Sun, 13 Dec 2026 12:31:45 +0000 (UTC)
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com
 [209.85.210.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DB24F10E449
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 12:31:39 +0000 (UTC)
Received: by mail-pf1-f170.google.com with SMTP id
 d2e1a72fcca58-8bddb1172a4so407222b3a.1
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 04:31:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797165099; x=1797769899; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=kI2hISZyAMwffMiqYrT+ccelTRxAHQeqSoGXd77cbfg=;
 b=0v5W/bKqwUQW0yZRKogqyoKw+cNAgAtI/EmtN6u2Cwr3g+4Qu3aJWxR9NK/CemqgSA
 CFTlUS+H7jGVWgKaphCy7rhgiMpWRyHbszu4k3QMljCmQzQD6vAmNO5fGxnmNYCVLFyU
 gd/jOl7i9Nrp2w58p6LTFAzJu9kNCJ6IRTqMAjF37y0kKeeNvBBMN/JXwdbCvE4uO3yG
 Mx0tkSGyi09Z55iMNnrIAzheVLugHvnmKzfMiiD+3lM3Y8Uvy3AFa90QkfZ7rKaP81Md
 LWZBjHYuq6xCJro3ZrmDrfGT3KYp44y9TKDFZMcagC5AfblQ7t+K2Pj1lFfAvtNBv9b7
 6GxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797165099; x=1797769899;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kI2hISZyAMwffMiqYrT+ccelTRxAHQeqSoGXd77cbfg=;
 b=aGbn6zQQlj1AmwmTABFlkvGf082BAXF/duYWKin3d9nTaLzLfJ9Rp+QPI8xPdSJSJx
 YV9Y8yT+t0kDInpZeSMeSkqU+LZGeg6IrWHt+fNs9FsFWXRTopQztUTLY6fig/KuORpb
 58ytxyAzaKwdrNZ3amso9jdpYJTP6GoTZ8OD+WMNG3LTTBadDJF55hC25i+GBy7jsEwt
 XzQ0Mifg9DEHPpWwRslcjC9Nbx7XRsenOo2Cu+b8x/6YmzJ8TltUCQgyURXZ2xgQLt9Z
 Go53hSU8Dp1bFjpTJGtgFVd3iY8leRV7XhzGuvT6qxvBTv+KI3pP3715cn5fB6FkhEx1
 AEBA==
X-Forwarded-Encrypted: i=1;
 AL+hErFNQZ01r2d9YkmodHZy0YQ57uH3bvkh3NpguHfPMcfXoJkWdBUdVG544REoFiVg7t3c9sz1h2KN02Y=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE/KCy3xWDtdx50LBCwsZUDuH2MI2Fb1ywoouGrmjkW91wL4krq
 G08u61H6btNi4W3UHSSiFiuGubvW9IQjW3B4KjEKTZwb7KSDaDlaOv/m
X-Gm-Gg: AZFdTZflwi++Dr4sMZ1GwZ+AHq4Z7aB7KeY6xbiZuVGndU1ou+FtYTFJnAAlXpdKwe7
 ZnEf3aXNricWH8Nysoihq4sJ5m69MflBtUoEjOqScTMMs5ceGB/5qfoMVfG6vBkuobuz9ovKJmD
 Rrd1Ht06PTczZ8jYbr/h0bzbSMyQie+3C0mHMCVkNCavV7Xo9tG/OGCFH1CoSzi5aiklk9lZrBi
 tOIfPV5XSG+L65cGBOJfaDyXO77o9jTRRXZNs9xzIggrZmXU50188xT4eRwv82ubNwHJUPlvzP1
 PjYd3cFTyIX86EjsHvKUaL3RmlNoFEGssjwnAt6Lz/0awL3AGJyDBgSDzElIDjgBIwQQJXlqrQt
 58ELgLYkZxqLj6yD4fAyhf9PO7bj1HrvuB0RsIxBSoe7SHi+jkItur3EEAVguitQWI5WI7FOEmg
 rEZiHjxOMIRlvdFxfyfrarhg4upV5B0kfoMEuqi0B9daoyqlsQhoJLndiCG7WhAoXbwewr4LuQY
 DQb+4uoBRC3Sz7OrhNn1q55BFuPPPpq4H68rhzvW/yFCAG+QwmVbFLegQ9I4ycTS2Gh9+bTAzf6
 1iNEMrYtowIeea93fGjLRXOSQ/L/ZAGnwTEBQMC00CJr6u0zq/IVs3g5+c8NExQ2f9qAB21bgHD
 33Co=
X-Received: by 2002:aa7:8203:0:b0:8a0:8282:6462 with SMTP id
 d2e1a72fcca58-8e93ff81fedmr4174878b3a.3.1797165099176; 
 Sun, 13 Dec 2026 04:31:39 -0800 (PST)
Received: from DESKTOP-CJ1L666.localdomain ([211.198.99.62])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ea4536098esm1385671b3a.43.2026.12.13.04.31.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 04:31:38 -0800 (PST)
From: Jiwoo Kim <arpe1618@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>
Cc: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Anna Maniscalco <anna.maniscalco2000@gmail.com>,
 Julius Bairaktaris <julius@bairaktaris.de>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: [PATCH v9 0/7] drm/msm: Fix VM_BIND job, queue and entity lifetimes
Date: Sun, 13 Dec 2026 21:31:23 +0900
Message-ID: <20261213123131.1149-1-arpe1618@gmail.com>
X-Mailer: git-send-email 2.43.0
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These fix what happens to VM_BIND jobs, queues and entities when the
file is closed while jobs are still pending, and make the VM unusable
when a VM_BIND unmap finds part of its range not mapped, e.g. because
VM_BIND jobs of different queues ran out of order.

Rob applied patches 1 and 5 of v4 to msm-next, so this is based on
msm-next and carries the rest.

Patch 1 handles an unmap error like a failed map, and checks and sets
vm->unusable under mmu_lock, so that the maps of all the jobs that run
after the VM was marked unusable are skipped. Patch 2 makes a VM_BIND
job that the scheduler kills before it runs apply its queued unmaps
before it drops its references to the unmapped objects, release its BO
pins, and mark the VM unusable. Patch 3 rejects VM_BIND maps of
_NO_SHARE objects of other VMs before the VM is changed, and patch 4
creates the fence fd only once the job is pushed, so that the ioctl no
longer fails once vm_bind_job_prepare() has succeeded. Patch 5 keeps
the objects of queued unmaps pinned until their unmaps are applied, as
the fence of a killed job no longer keeps them busy by then. Patch 6
has msm_gem_vm_close() destroy the entities of the VM_BIND queues,
closed or not, before it tears down their scheduler, as the final put
of a queue can come after that. Patch 7 has a VM_BIND job take a queue
reference of its own, so that the ioctl can hold its reference until it
no longer uses the queue.

Changes in v9:
- Patch 3 no longer prints op->handle when it rejects a map, as Sashiko
  pointed out in its review of v8 [7]: op->obj, which shares a union
  with it, has overwritten it by then.
- New patch 4, for the first issue in Sashiko's review of v8 patch 4
  [8]: when userspace asked for a fence fd, msm_ioctl_vm_bind() created
  it after vm_bind_job_prepare() and drm_sched_job_arm(), and if that
  failed, which also happens at the system-wide file limit, it freed
  the armed job without pushing it or applying its queued updates, and
  left the VM usable. With the pins of patch 5, the objects of the
  queued unmaps then stayed pinned for good. The fence fd is now created
  once the job is pushed.
- Patch 5 (v8 patch 4): only the commit message changed, for patch 4.
  The second issue in the same review suggests pinning the BOs of the
  job and the objects of the unmaps under a single gem_lru_mutex
  section. That would move the pins that vm_bind_job_pin_objects()
  takes after vm_bind_job_prepare(), which I would rather leave to a
  separate cleanup. Patch 5 only takes the lock a second time when an
  unmap of an object was queued.
- New patch 7: msm_ioctl_vm_bind() handed its queue reference over to
  the job, and unlocked queue->lock after pushing it. If userspace
  closed the queue meanwhile, the free of the job could drop the last
  reference before that. The job now takes a reference of its own. This
  is older than this series, but patch 4 and the vm->last_fence update
  from v4 made that window longer.
- Patches 1, 2 and 6 (v8 patch 5): unchanged.

Changes in v8:
- New patch 3, for the first issue in Sashiko's review of v7 patch 3
  [6]: a VM_BIND map of a _NO_SHARE object of another VM, which another
  file can open through a flink name, only failed in msm_gem_vma_new(),
  after the VMAs that it replaces had been removed from the VM and their
  unmaps queued. With the pins of patch 4, each such failed ioctl left
  the objects of those unmaps pinned for good. Such maps are now
  rejected before the VM is changed, so the ioctl only fails after
  queuing unmaps when a memory allocation fails.
- Patch 4 (v7 patch 3) no longer takes gem_lru_mutex when the job
  queued no unmap of an object, the second issue in the same review.
- Patches 1, 2 and 5 (v7 patch 4): unchanged.

Changes in v7:
- Patch 2 no longer calls msm_gem_vm_unusable() for a killed job, as
  Sashiko pointed out in its review of v6 [4]: vm_bind_job_apply_ops()
  already marks the VM unusable under mmu_lock when given an error, and
  the extra call took mmu_lock again and, with the VM log enabled,
  dumped the log once per killed job.
- Patch 3 pins the objects of the queued unmaps in one go under
  gem_lru_mutex once vm_bind_job_prepare() has returned, while they are
  still locked, instead of taking gem_lru_mutex for each queued unmap
  in vm_op_enqueue(), as Sashiko suggested [5].
- Patches 1 and 4: unchanged.

Changes in v6:
- New patch 3, for what Sashiko pointed out in its review of v5 patch
  3 [3]: between the signalling of a killed job's fence and the free of
  the job, which applies its unmaps, the shrinker could purge or evict
  the unmapped objects while their pages were still mapped.
- Patch 4 (v5 patch 3) reworked after the same review. v5 destroyed the
  entity when userspace closed the queue, so that
  DRM_IOCTL_MSM_SUBMITQUEUE_CLOSE waited for the jobs of the queue, in a
  wait that the freezer cannot interrupt, took queue->lock
  uninterruptibly while msm_ioctl_vm_bind() can hold it across the
  prealloc throttle, and cancelled the remaining jobs on a fatal signal
  while the VM was still in use. Now the VM_BIND queues of a VM are on
  a list, and msm_gem_vm_close() destroys their entities once it has
  waited for the VM_BIND jobs. Closing a queue behaves as in msm-next
  again, and the vm_bind_closed flag is gone.
- Patches 1 and 2: unchanged.

Changes in v5:
- Rebased on msm-next, which has v4 patches 1 and 5.
- Patch 1 (v4 patch 2) reworked as Rob suggested [1]: the tracking of
  whether the map that an unmap undoes has been applied is gone. An
  unmap error now marks the VM unusable, and vm->unusable is checked
  and set under mmu_lock, also in msm_gem_vm_unusable(), which Sashiko
  pointed out in its review of v4 [2]. The ioctl error path is left as
  it is in msm-next.
- Patch 2 (v4 patch 3): rebased on patch 1.
- Patch 3 (v4 patch 4): unchanged.

Not addressed here, and older than this series:
- With three queues, an unmap can run while its range still holds the
  pages of an older mapping whose own unmap is queued on the third
  queue. For example, with R mapped by V0: J1 on queue 1 unmaps V0 and
  waits for a fence, J2 on queue 2 then maps V2 at R, and J3 on queue 3
  unmaps V2. If J3, J2 and J1 run in that order, J3 removes the pages
  of V0 and J2 maps those of V2, both without error, so the pages of V2
  stay mapped with no VMA until J1 runs, and nothing keeps them busy
  after J2 has run: the pin that patch 5 takes for the unmap of V2 is
  released when J3 runs. v4 caught this by tracking whether a map had
  been applied. Attaching the job fence to the VMA, as Rob mentioned,
  would let J3 catch it. I can send that as a follow-up if you want it
  covered.
- From Sashiko's review of v4 [2]: when msm_ioctl_vm_bind() fails after
  queuing an unmap, which with patches 3 and 4 takes a failed memory
  allocation in vm_bind_job_prepare(), the job is freed without
  applying it while its VMA is already closed. With patch 5, the object
  stays pinned along with the
  reference that the op keeps, so the shrinker no longer frees those
  pages, but they stay mapped until the VM is destroyed, and the object
  is leaked. When the ioctl fails after changing job->vm with
  nothing queued, e.g. when vm_op_enqueue() fails for the first op, the
  VM stays usable.
- A signal during the throttle wait in vm_bind_prealloc_count() makes
  it return before job->prealloc.count is added to
  prealloc_throttle.in_flight, but freeing the job still subtracts it.
I can follow up on these separately.

[1] https://lore.kernel.org/r/CACSVV02UtgTT_rySN+pHMF9-U_d2cgD6q-WkUxxGsLJBkwkmNA@mail.gmail.com
[2] https://lore.kernel.org/r/sashiko-outbox-219981@kernel.org
[3] https://lore.kernel.org/r/sashiko-outbox-263197@kernel.org
[4] https://lore.kernel.org/r/sashiko-outbox-263917@kernel.org
[5] https://lore.kernel.org/r/sashiko-outbox-263948@kernel.org
[6] https://lore.kernel.org/r/sashiko-outbox-264827@kernel.org
[7] https://lore.kernel.org/r/sashiko-outbox-265471@kernel.org
[8] https://lore.kernel.org/r/sashiko-outbox-265481@kernel.org

v8: https://lore.kernel.org/r/20261212101152.1472-1-arpe1618@gmail.com
v7: https://lore.kernel.org/r/20261212003423.999-1-arpe1618@gmail.com
v6: https://lore.kernel.org/r/20261211154649.1780-1-arpe1618@gmail.com
v5: https://lore.kernel.org/r/20261211092939.789-1-arpe1618@gmail.com
v4: https://lore.kernel.org/r/20261118020716.1698-1-arpe1618@gmail.com
v3: https://lore.kernel.org/r/20261114141851.134290-1-arpe1618@gmail.com
v2: https://lore.kernel.org/r/20261114081902.1669-1-arpe1618@gmail.com
v1: https://lore.kernel.org/r/20261114062541.2001-1-arpe1618@gmail.com

Jiwoo Kim (7):
  drm/msm: Mark the VM unusable on VM_BIND unmap errors
  drm/msm: Release the pins and ops of a killed VM_BIND job
  drm/msm: Reject VM_BIND maps of _NO_SHARE objects of other VMs early
  drm/msm: Create the VM_BIND fence fd after pushing the job
  drm/msm: Keep the objects of queued VM_BIND unmaps pinned
  drm/msm: Destroy the VM_BIND entities before their scheduler
  drm/msm: Hold the VM_BIND queue until the end of the ioctl

 drivers/gpu/drm/msm/msm_gem.h         |  12 ++
 drivers/gpu/drm/msm/msm_gem_vma.c     | 275 ++++++++++++++++++++++----
 drivers/gpu/drm/msm/msm_gpu.h         |   4 +
 drivers/gpu/drm/msm/msm_submitqueue.c |  58 +++++-
 4 files changed, 307 insertions(+), 42 deletions(-)


base-commit: b1aa8624ea18f29fee8ce2f343071d7f7563c54f
-- 
2.43.0

