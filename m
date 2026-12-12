Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93C6C60A260D
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 10:12:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lrVCeSBx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E9FA410E4D9;
	Sat, 12 Dec 2026 10:12:10 +0000 (UTC)
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AAA3B10E4D9
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 10:12:04 +0000 (UTC)
Received: by mail-dl1-f46.google.com with SMTP id
 a92af1059eb24-1b265399b07so148421c88.0
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 02:12:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797070324; x=1797675124; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Xk1IJB/xIjjy3hxowncKCyIPHgdJ1Vu2oT/Y7JBAVkY=;
 b=lrVCeSBxv+2riwQ8RdjUK9kqkL/xmfBjcRdI+HFwn9wMoemDW/6a19IgQ8xiZGexto
 IPQee9Aqndwy8Dq8rqRwmqFsmvJEn9bNZePUbunrpvKn0vkbBjioC1btvVIyGIE4KJ8W
 EC6AuHGtLqNXDtTqn27V3aW+3DBOvXEkkF0yAcuzEDxlCRML+YXBfLsYYUuUltv6Jbk+
 cne4uHqxZvyxcWXjToiY/l3XWmuSYD0b7amHgbB5MQWF88HC9VgnsND5IHywCANH4Hoy
 YgQZ2Qz6anjeQGcViaeOoJle9idLpl6smsabI4pHdXc5mr/+qpuGNxEYNX/ql/tBbERP
 y9Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797070324; x=1797675124;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Xk1IJB/xIjjy3hxowncKCyIPHgdJ1Vu2oT/Y7JBAVkY=;
 b=OvV081mqTAVgkAB8XyJ18aFXFVHPKQvtCeJIZV/PnbsvDofPdZyvGIoWc26jqVu/Y3
 UFPWkZOvPcpiY/y1CXEfrUl9yxx78CFpoQLMUoHeg13PybGpmp0PJTL9nzVYvm2vzbai
 4J5fzpGmGSfA6owLqfSg2TInqVfELWt/e8r95ILhIZoEBkYOG8qFIl/xgTfZ8s49JKKz
 YpvCH4BPmLF+GAWy3M+Jmvnj0RCsI+Ts6MdPn2pPjFM0Mn8zwQAKN9tFlOTOQBCygYa+
 +Wf53Mjvh+P/tXFIZs/QU+Tva7SDPBPl/TNcDach40lMBLF9q1mX2Dru1h1ARinu6Jdx
 9Dpw==
X-Forwarded-Encrypted: i=1;
 AL+hErHMJJOwIDQsXI5+TQVkBY4GMmFivDEzsfGwxNhfslFCjyYSGCB2MzHXewrLMAkoseAJ0AtMi0okziY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGsaLXU7YsugriHq4FzCTF8HOQQNgPYg39XG/2Ks8nhwWKapPSE
 FelAQE6W3gzTb4KYMPrw1kdAZF3JJfLp5DqANkX7HI6gSKxi75hnUTrb
X-Gm-Gg: AZFdTZdbZS0gs88HeCbVZf6oEi+c7UP2RnHiM/Z5RHbYdV/3AR8bi9JcUoAiPbEn2VB
 h7Tr6GI3nZevW3eeRKwXFVejhC5OCn7XReZ/tpz3iepZxnGgU/uTvoRrChooL1QgzSv025BLLmK
 VJI53eQUuRlfFTE11KGiR6G6q0wwauGsWbWeH0HSxvcm9Ghd8RBvl/wd1zJsGgwV9mtynuA+zb/
 8b6ArLHaEnpaptge17KBKt3AlDzsxLrIJJ8p2giQi9OFBLWVOH8kJsulOIjqYvCKyBXLiTfA+2w
 RpdzgdUMIROMP4VUkGb1w7OSYobCAciOt5vFl6UtaVh7G2nsLEUEsm/lwbSvw2TlTMjSulgINGq
 07vDjCIC9FaiX7wByJrrIDa8wKkfx1d/dBs30GdcGoj/dLEuuYyxO+0/vezmlIoz+fC1U71tGv5
 DmsgONltDKmsF5EUiSFj4gOQ/3e9t5ClPrLdPbignA5kUpJw5/8DyNmSchm6v8xKV49BeWPLtso
 UkpgXqMTdhU7Zt5+FYk7E7VLSfdZ7mI2Saj/digOiuo8nmKpJv6AUZlfE6c2EYezUUNw1yg906W
 lmJp2e5KMsu760gHCOVFnR5uvEBO8AcWNmHThNuIp2a3Os+tuhoN6FBdbym/+bgRrBytzjvlmK3
 EpoUUgEBNOhQJVmoj9mJZSeNl
X-Received: by 2002:a05:693c:8210:b0:386:c9b4:86e9 with SMTP id
 5a478bee46e88-389f483b28fmr2343574eec.2.1797070323580; 
 Sat, 12 Dec 2026 02:12:03 -0800 (PST)
Received: from DESKTOP-CJ1L666.localdomain ([211.198.99.62])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f76dcca8sm5482714eec.20.2026.12.12.02.11.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 02:12:03 -0800 (PST)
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
Subject: [PATCH v8 0/5] drm/msm: Fix VM_BIND job, queue and entity lifetimes
Date: Sat, 12 Dec 2026 19:11:47 +0900
Message-ID: <20261212101152.1472-1-arpe1618@gmail.com>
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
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
_NO_SHARE objects of other VMs before the VM is changed. Patch 4 keeps
the objects of queued unmaps pinned until their unmaps are applied, as
the fence of a killed job no longer keeps them busy by then. Patch 5
has msm_gem_vm_close() destroy the entities of the VM_BIND queues,
closed or not, before it tears down their scheduler, as the final put
of a queue can come after that.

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
  after J2 has run: the pin that patch 4 takes for the unmap of V2 is
  released when J3 runs. v4 caught this by tracking whether a map had
  been applied. Attaching the job fence to the VMA, as Rob mentioned,
  would let J3 catch it. I can send that as a follow-up if you want it
  covered.
- From Sashiko's review of v4 [2]: when msm_ioctl_vm_bind() fails after
  queuing an unmap, which with patch 3 takes a failed memory
  allocation, the job is freed without applying it while its VMA is
  already closed. With patch 4, the object stays pinned along with the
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

v7: https://lore.kernel.org/r/20261212003423.999-1-arpe1618@gmail.com
v6: https://lore.kernel.org/r/20261211154649.1780-1-arpe1618@gmail.com
v5: https://lore.kernel.org/r/20261211092939.789-1-arpe1618@gmail.com
v4: https://lore.kernel.org/r/20261118020716.1698-1-arpe1618@gmail.com
v3: https://lore.kernel.org/r/20261114141851.134290-1-arpe1618@gmail.com
v2: https://lore.kernel.org/r/20261114081902.1669-1-arpe1618@gmail.com
v1: https://lore.kernel.org/r/20261114062541.2001-1-arpe1618@gmail.com

Jiwoo Kim (5):
  drm/msm: Mark the VM unusable on VM_BIND unmap errors
  drm/msm: Release the pins and ops of a killed VM_BIND job
  drm/msm: Reject VM_BIND maps of _NO_SHARE objects of other VMs early
  drm/msm: Keep the objects of queued VM_BIND unmaps pinned
  drm/msm: Destroy the VM_BIND entities before their scheduler

 drivers/gpu/drm/msm/msm_gem.h         |  12 ++
 drivers/gpu/drm/msm/msm_gem_vma.c     | 238 +++++++++++++++++++++++---
 drivers/gpu/drm/msm/msm_gpu.h         |   4 +
 drivers/gpu/drm/msm/msm_submitqueue.c |  58 ++++++-
 4 files changed, 287 insertions(+), 25 deletions(-)


base-commit: b1aa8624ea18f29fee8ce2f343071d7f7563c54f
-- 
2.43.0

