Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7E0F606A327
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 09:30:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=se6W5SCg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 22FA2113276;
	Fri, 11 Dec 2026 09:30:05 +0000 (UTC)
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com
 [74.125.82.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 22C2D113276
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 09:29:49 +0000 (UTC)
Received: by mail-dy1-f179.google.com with SMTP id
 5a478bee46e88-3875618ad88so44533eec.3
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 01:29:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796981388; x=1797586188; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=tCk47kcgMGYuoKTko0aSB21jHJAjwTwS+g//5gH/S2c=;
 b=se6W5SCgYZIULJJ/KjkXSb49IaqOA+BEIjbzyKIeSLkl626eVVHnT5HG5hV78a2Ym6
 I+IZUnO4fWgzzgsfQ9S1EgtR5ye/oV1wXpotMG8jEEpgDNN2YeMJJ+sF+J0K0CosEi4L
 einzcqYtL4zuXJUDhR2e1QnqfCVNI/ZZ3yLbUvJfKzqnRfiZJWqYNeg3SwIe+8H04doV
 9HiRDE59Kw91U2B/qNQKIwcv7edhYzIS/Ahba+H7B0ZgczZTkK3FOuVgLUYqF+McgKFy
 ux7bQ3ieg64LUo2GJ2Ioau3hkbepOM4Fg7z2P2E2XpCcy27DYvd1bMHuTpt1L4CbmMvM
 tx3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796981388; x=1797586188;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tCk47kcgMGYuoKTko0aSB21jHJAjwTwS+g//5gH/S2c=;
 b=t0r5oVwedeCI9Wny258SBP0ti1PFM2plVjXMuIYVwpYkWzbR8n8t6CVIWGMkNFxrf/
 DkN2eOm3VRtMgCU5giu5geyfMQajJrgn0oAlLr3xNVanoSkaeNqe75JPDFZfXRCsRF+/
 Oiyilv21F4+BNWjNko9aksKBCqTEYwch8v/tbSj++oWvhaedRQquJVbdlcd8c/ZwsqC4
 A8NgTa0w1wDsC/UFJkWkfkvSalSTaAH+UugcM3hMZdf/RXiBWP9rwMMsHNvyrhQ+0WYY
 bRXXMRlKwm42wo55Bullv4kL49pqszI37rE6xCLFqcW+ZIcGK00XGG02hlZpCuO90r+H
 RN5w==
X-Forwarded-Encrypted: i=1;
 AL+hErED1r8DKQ87PY3zpWWxWU6waP2kubMlnkIOH8pw2gspiPROIsyScQjo74X1D19DBkAlo/RSeHNzwfQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE4A5kJRpxvqtgCemV1Nw9vIbG79rRfRZa3zzFFgZ4vmWVXWXjh
 TOoJy9GowQJD11Z5Of87npXJGF4CoVWUoZS69KGrB01UHRJsiR+KVS/h
X-Gm-Gg: AZFdTZcObCMKlCbIYghadK8wNVIhwPSfFgSdK4ib1JBcJA9rV3D29khkSAdwEYfMJsv
 Y3qL+W1d8zSv/ih75vUxXkwG1/kp2fklYblA6587P5+DSRaoGBgzCVLh4PTEmKjcAat2GiKVd+S
 41NBxzZO6jirdN9nbTR5T36tleBypIOMuhGFI/385koP6nvHrrInt4ZqtFwimBDPWKKPhbYX1aq
 Ya20PrrpBOODiugK1+Tz7H2+GQrBAlhF9wSq0C4qkQCZbpBKsrWS7B0btUbkYaOgCq29cnhq2fx
 szbnPtSjdn8+25uAoe+czvSQe4XBnwq6UMP0TGB3eVsw40F9ocaD/3qmEX6TaRJ/W07GTnhYUtd
 zw3xk3w9Le0tOrjktHEvGv3Yx4qasacmoySe+N8ncNDh+iPlT1eo6DvCzf8opJcnw9SOYO940jV
 9Hubgi3laN/czRohGXg1xdVHuOD2kDnjpoIq4RUArTZg0P1godEqDrXGvzJiRYWDRK2nJnYBPhO
 qkVTaV/wsYgIPkNbymsLneEJeRXI6iiFCcziMweiPHw1bagod0ZcKOlmYsOsmjHIVnbxhIaxOSf
 J9I1V9ONSoq6+cZQ4e7VxLJxze6pnTskiwaPaZlNX3/5R1AUWEjqqrnsGgY5t3vViDx51knYLky
 ySh2tfc95rN8HNd+CKdUrtm9Q
X-Received: by 2002:a05:7301:144c:b0:385:1a45:47b3 with SMTP id
 5a478bee46e88-389e35d0af1mr2614514eec.1.1796981388259; 
 Fri, 11 Dec 2026 01:29:48 -0800 (PST)
Received: from DESKTOP-CJ1L666.localdomain ([211.198.99.62])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389e773cf81sm3862109eec.7.2026.12.11.01.29.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 01:29:47 -0800 (PST)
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
Subject: [PATCH v5 0/3] drm/msm: Fix VM_BIND job, queue and entity lifetimes
Date: Fri, 11 Dec 2026 18:29:36 +0900
Message-ID: <20261211092939.789-1-arpe1618@gmail.com>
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
file or a VM_BIND queue is closed while jobs are still pending, and
make the VM unusable when a VM_BIND unmap finds part of its range not
mapped, e.g. because VM_BIND jobs of different queues ran out of order.

Rob applied patches 1 and 5 of v4 to msm-next, so this is based on
msm-next and carries the remaining three.

Patch 1 handles an unmap error like a failed map, and checks and sets
vm->unusable under mmu_lock, so that the maps of all the jobs that run
after the VM was marked unusable are skipped. Patch 2 makes a VM_BIND
job that the scheduler kills before it runs apply its queued unmaps
before it drops its references to the unmapped objects, release its BO
pins, and mark the VM unusable. Patch 3 destroys the VM_BIND entity
when its queue is closed, instead of on the final put, which can come
after the VM's scheduler has been torn down.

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
  after J2 has run. v4 caught this by tracking whether a map had been
  applied. Attaching the job fence to the VMA, as Rob mentioned, would
  let J3 catch it. I can send that as a follow-up if you want it
  covered.
- From Sashiko's review of v4 [2]: when msm_ioctl_vm_bind() fails after
  queuing an unmap, the job is freed without applying it while its VMA
  is already closed, and nothing keeps the object busy, so the shrinker
  can free the pages while they are still mapped. When it fails after
  changing job->vm with nothing queued, e.g. when vm_op_enqueue() fails
  for the first op, the VM stays usable. v4 marked the VM unusable when
  the ioctl failed after queuing updates; that went with the tracking.
- A signal during the throttle wait in vm_bind_prealloc_count() makes
  it return before job->prealloc.count is added to
  prealloc_throttle.in_flight, but freeing the job still subtracts it.
I can follow up on these separately.

[1] https://lore.kernel.org/r/CACSVV02UtgTT_rySN+pHMF9-U_d2cgD6q-WkUxxGsLJBkwkmNA@mail.gmail.com
[2] https://lore.kernel.org/r/sashiko-outbox-219981@kernel.org

Changes in v4:
- New patch 1, as Rob suggested: VM_BIND jobs add their fences to
  vm->last_fence, keeping the previous fence if the merge fails. Patch
  4 is still needed for killed jobs, which the scheduler frees only
  after it has signalled their fences.
- New patch 2, for the ordering problem across VM_BIND queues that
  Sashiko found in v3 patch 2, and that v3 patch 1 also made reachable
  through killed jobs. Unmap errors are now handled like map errors, as
  Rob suggested, and so is an unmap that comes before the map it undoes.
  A job that fails in the ioctl after updating the VMAs now marks the
  VM unusable as well.
- Patch 3 (v3 patch 1): uses the checks of patch 2, and describes the
  window that Sashiko pointed out in v3, where a job that waits for a
  killed job applies its updates before the killed job's unmaps.
- Patch 4 (v3 patch 2): changelog updated for patch 1, and a second
  Fixes tag, for the commit that added VM_BIND jobs.

Changes in v3:
- Patch 1: only apply the queued ops of a job that the scheduler frees
  after killing it, once its dependencies and the previous job of its
  entity are done. The error path of msm_ioctl_vm_bind() frees the job
  right away, so v2 could apply its unmaps too early and out of order
  (Sashiko). That path is left as it is in mainline, and the title now
  says which jobs the patch is about.
- Patch 3: rebased on patch 1, title adjusted.

Changes in v2:
- New patch 1, for an issue that Sashiko reported on v1 patch 1, which
  that patch makes easier to hit.
- Patch 2: changelog refers to patch 1.

v4: https://lore.kernel.org/r/20261118020716.1698-1-arpe1618@gmail.com
v3: https://lore.kernel.org/r/20261114141851.134290-1-arpe1618@gmail.com
v2: https://lore.kernel.org/r/20261114081902.1669-1-arpe1618@gmail.com
v1: https://lore.kernel.org/r/20261114062541.2001-1-arpe1618@gmail.com

Jiwoo Kim (3):
  drm/msm: Mark the VM unusable on VM_BIND unmap errors
  drm/msm: Release the pins and ops of a killed VM_BIND job
  drm/msm: Destroy the VM_BIND entity when its queue is closed

 drivers/gpu/drm/msm/msm_gem_vma.c     | 146 ++++++++++++++++++++++----
 drivers/gpu/drm/msm/msm_gpu.h         |   6 ++
 drivers/gpu/drm/msm/msm_submitqueue.c |  50 ++++++---
 3 files changed, 165 insertions(+), 37 deletions(-)


base-commit: b1aa8624ea18f29fee8ce2f343071d7f7563c54f
-- 
2.43.0

