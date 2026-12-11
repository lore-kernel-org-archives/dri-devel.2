Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA0D1606A69C
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 15:47:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IjJou0Op
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 395851134C4;
	Fri, 11 Dec 2026 15:47:04 +0000 (UTC)
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com
 [74.125.82.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B2E3910E9E0
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 15:46:58 +0000 (UTC)
Received: by mail-dy1-f170.google.com with SMTP id
 5a478bee46e88-3874e580e2cso182446eec.3
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 07:46:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797004018; x=1797608818; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=FyQcUImejWJvq4NsCRxIhhpVA9EXl5FC+TMOCLJEPtM=;
 b=IjJou0Opw5Aof/Xy59Fla/UYCec5+Dezcr1aGahZXnqMvYzKQEk/8LI4ddgbzGpccx
 U79bBEU5B8V6QHuLBOZI2y4eXRSZUy/CeuNI0uqpqtfK46UeZFibfH/waBMcxG/r9MZp
 s4bYMj96SDQrds75tajYmdHjYZ0BIA32GgtYOgMYIYoSW6R4zh7/mqjCgNAlZlYFn+OV
 fBO+ZTm2Ar0hNxhGAXBdjl8nao9IDu13R4Cma2K184MAV9zehRDqkvdOr44ymMWV/3l6
 cjzz2y5eOjSkFS0X2bSJBD2b4VslG1iSgtZ2prAU5/8LJJNvZ/TUwsNQiQ6frVgyrBl5
 Zmvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797004018; x=1797608818;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FyQcUImejWJvq4NsCRxIhhpVA9EXl5FC+TMOCLJEPtM=;
 b=pHcmyTIUSKUElBUTosaCQG22jYFyPS2sP1Y+wsf+p+J5oC5eQcP1EeUNies7UDbjn7
 ykfg/+f3zGWVYd5L5cJykE0rNATmUjc2jEa5UNLcg4LRHW7nJjOJwbo7zb5Kx4aG3FZo
 2dzwSh8xnTiIJgAaqCD6Z51RcUG60+NbwkIqy0Gw3AizI+Xpx68pck6sni5X/rIcmJiY
 SWKlUJmnRfEqdOHZs5zSgXpHio+BGLoBb/dg7iKpUKPVvVTFCtLgzhIhX5hoWH5s+TUw
 nNeiP8xQA8bWGAsaG1D6DOK27vSmZXRS6zbwCaljTxPMjSntQkqfkLQbHIi6nmnCBBvN
 PK5A==
X-Forwarded-Encrypted: i=1;
 AL+hErGzl9yqswYR7CgFk6mNY6SS+DU3i5ky/AtyLid9MENUqcXgQYKQa84ixtL17nqadbKRbqjgZTVkMA4=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/2WaSKNF/cWptaG3xuD01DR5FYavIsURuHeaNjzr0I/CRxq/aH
 RVZewcXDwjdNps3chVqp9c+Q77wHc7nwInNaLuIAiajrBy6GKwcO2tWF
X-Gm-Gg: AZFdTZdVDU+ysmw1EU9t1wHcZUsOs6TJOOPtACr4Fnd8DsT72QfcSFLTIx2NPJioI7k
 +Oq6qqcPjZNjU89Zvjjz/UKI74dlMNOcgLbXxCYOqnaFk6VtXDavptblgSOI+xQcjjPp3WBzIhc
 x7KG00/4vBIGEFd2Zq/gcQCt65P0k5r/FX64LWUu5kg9P1N7ueyGDf+NOO8sEC8QIyNM474iKGb
 EXWD47pYqCUgrtSk+w4XT66SfjMJPGNGabO1lOe8lKpdGA1AQ2zVCqd5rne4+d0UzmAL/4VnffH
 ZaWQouN04GiiVR9tomF9DrNeK5KDFxdXo5QFCjUPOmeiD37VH9b/McAkX7rhPwTEv4hEIGpOTgv
 BbisMKDZ0I98lImvSj7GaHu1s5vw/d8Oi/YxVmMNwZ5OFrocDsT2CCsuFjcss8lPhVd0VOQrhKm
 5p9cMd7unyVItCfT2+fF6BcNFP01u31lsDyZtrG1rzjsy4FecZ6rVNOANw2/WTiQs0PorW48rNk
 XS2zR4jmB1luatqtNBwQiGN6moenz4rPuTuVU0128T0flEPIX/UMQ6Jc2hFv1bKOMGhdgyOczYO
 TS2M3FXtfll/lX040uGd23qtYt7rbmdEuS1mP5pfyY8h5FpNns7Z83hys0z7CkQmJapoVOC53VJ
 SEGI=
X-Received: by 2002:a05:701a:cc0c:10b0:1b5:d170:5b5a with SMTP id
 a92af1059eb24-1b61aa14067mr1874431c88.2.1797004017708; 
 Fri, 11 Dec 2026 07:46:57 -0800 (PST)
Received: from DESKTOP-CJ1L666.localdomain ([211.198.99.62])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b618941205sm7128196c88.1.2026.12.11.07.46.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 07:46:57 -0800 (PST)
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
Subject: [PATCH v6 0/4] drm/msm: Fix VM_BIND job, queue and entity lifetimes
Date: Sat, 12 Dec 2026 00:46:45 +0900
Message-ID: <20261211154649.1780-1-arpe1618@gmail.com>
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
pins, and mark the VM unusable. Patch 3 keeps the objects of queued
unmaps pinned until their unmaps are applied, as the fence of a killed
job no longer keeps them busy by then. Patch 4 has msm_gem_vm_close()
destroy the entities of the VM_BIND queues, closed or not, before it
tears down their scheduler, as the final put of a queue can come after
that.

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
  after J2 has run: the pin that patch 3 takes for the unmap of V2 is
  released when J3 runs. v4 caught this by tracking whether a map had
  been applied. Attaching the job fence to
  the VMA, as Rob mentioned, would let J3 catch it. I can send that as
  a follow-up if you want it covered.
- From Sashiko's review of v4 [2]: when msm_ioctl_vm_bind() fails after
  queuing an unmap, the job is freed without applying it while its VMA
  is already closed. With patch 3, the object stays pinned along with
  the reference that the op keeps, so the shrinker no longer frees
  those pages, but they stay mapped until the VM is destroyed, and the
  object is leaked. When the ioctl fails after changing job->vm with
  nothing queued, e.g. when vm_op_enqueue() fails for the first op, the
  VM stays usable.
- A signal during the throttle wait in vm_bind_prealloc_count() makes
  it return before job->prealloc.count is added to
  prealloc_throttle.in_flight, but freeing the job still subtracts it.
I can follow up on these separately.

[1] https://lore.kernel.org/r/CACSVV02UtgTT_rySN+pHMF9-U_d2cgD6q-WkUxxGsLJBkwkmNA@mail.gmail.com
[2] https://lore.kernel.org/r/sashiko-outbox-219981@kernel.org
[3] https://lore.kernel.org/r/sashiko-outbox-263197@kernel.org

v5: https://lore.kernel.org/r/20261211092939.789-1-arpe1618@gmail.com
v4: https://lore.kernel.org/r/20261118020716.1698-1-arpe1618@gmail.com
v3: https://lore.kernel.org/r/20261114141851.134290-1-arpe1618@gmail.com
v2: https://lore.kernel.org/r/20261114081902.1669-1-arpe1618@gmail.com
v1: https://lore.kernel.org/r/20261114062541.2001-1-arpe1618@gmail.com

Jiwoo Kim (4):
  drm/msm: Mark the VM unusable on VM_BIND unmap errors
  drm/msm: Release the pins and ops of a killed VM_BIND job
  drm/msm: Keep the objects of queued VM_BIND unmaps pinned
  drm/msm: Destroy the VM_BIND entities before their scheduler

 drivers/gpu/drm/msm/msm_gem.h         |  12 ++
 drivers/gpu/drm/msm/msm_gem_vma.c     | 208 +++++++++++++++++++++++---
 drivers/gpu/drm/msm/msm_gpu.h         |   4 +
 drivers/gpu/drm/msm/msm_submitqueue.c |  58 ++++++-
 4 files changed, 257 insertions(+), 25 deletions(-)


base-commit: b1aa8624ea18f29fee8ce2f343071d7f7563c54f
-- 
2.43.0

