Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6891C606A329
	for <dri-devel@archiver.kernel.org>; Sat, 26 Dec 2026 19:06:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y0g72OJL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A374910E6B0;
	Sat, 26 Dec 2026 19:06:35 +0000 (UTC)
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com
 [74.125.82.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6279510E6B7
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 19:06:29 +0000 (UTC)
Received: by mail-dy1-f177.google.com with SMTP id
 5a478bee46e88-38431138772so5062408eec.1
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 11:06:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798311988; x=1798916788; darn=lists.freedesktop.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=1dRC3QMunAU1k2w73AzVh/tBFFqb3DsG70w5f7t813g=;
 b=y0g72OJLaRqwyxUlNkJ9E3tx+trOUwmVqGpfoEmv+Y1fw05IED6qA6/Wfsy8KZRqCW
 JATyWPgEXaZTi/zZYlVd2O0hSsxmTQ1ZdS0c8dGp4TF3V8XVNfkGYs052NuL8jbIKqqX
 Ql5Hp9mW42WoYchtMjAW4Spz6X7SWke+YTwXiilcCMpv7XQvvRbrt3206NbOafSy1+TO
 MDw3dlxMqRex161NkKxd3AL2+fSIgOU2vKnzz5uENMTU5D2ZVol7t384pgmGLR1HMawR
 j7mwEk+FCN0oLizJ2ChzLHURxNRzI23Z8vrj9Ss6SewIDr7OCEtKoKkR0O5EQtY30tZg
 0IVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798311988; x=1798916788;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=1dRC3QMunAU1k2w73AzVh/tBFFqb3DsG70w5f7t813g=;
 b=YY45nvdkSAi3P+bB8J/I9GL0/Di0XB572IprCHsLWuN3XGnkJcprZTcbsoC4tRNwhO
 znjI9kSZlx8bRk3wNVLq+5IaO38mKxfbXKF4gDEZxTKSNTNtq5Mb77ebLtLafLBOgVkk
 2vYtyQr7P2FNevTmY629J3xMeRIQ4dhCUi0jOzKkTGVnDNTa26w2KUOi/BshEcCSuJe0
 PzPOfpUxu6zgNhv9ZwImyEB9AlO9aD+4/NHmIzEeaoTc3ERqxV6srLdwetRrZujNdbJU
 RcvS+PW2AkovlvgzNbMphnJtIIXDQLmKMoFnobD+dJ9ZDxuTv2hv0tsCW4Lt9FMr/tjS
 BYXA==
X-Forwarded-Encrypted: i=1;
 AL+hErGOiHsL1uLlmv9T5UCEZswid27KCNp9OIMxb7cKQu3jDipcnTedbkq8xbGxxEaEn9HvLVe7JSGs14M=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHhvszjbey9HfvPFK22HmICM8hi/Hx80+CfnoLRl79h3TUbzgw1
 OOSKKFrrHFxydHuAidwBwQ6nXA3m9f1jHTiFEVPVD5qmM9Gn2M78pTY1
X-Gm-Gg: AZFdTZfDLFMb8tz69aY4LnXaXxbBNFbeEWxhuokwUY2DxGQ1FCaNSOGajWkGRlnYq7n
 kiHnhCv2AGOPH/XGGs2JOglEpnrvRhKT8xUjbqDAiVxUaFc9Sk3VyPPo77+AfzD9Y50XIDu9eJt
 acdixS+ScxHU7+LpiuYopwUdCST+VyF55IY2xZ0yZgHCoyZ1jruT0qWpCKxm+szELEPQY6eRSPo
 We5qM/Ei788iMm4PvwBpVcEVSZufK6FCJMhDrjgu6iZz6ff4VPTw9TlRd2d27H9WJtwKEoTcd2C
 o2tRbBNnHNol4CAXjTHSy3yuDbBv2LckmS1cE0GfzZGzmB4Kx8He5PbnecGl/e2ikOhf6qrMFy7
 isY3a7IG4SsBw84rziJBku2SiU3GHKODq46XXuUCfpzTnT9Vn6bQxY1tyJipzqj0o3iy9BtwUBy
 IAN3wFQMoFazRD5oYYjjgfsHy9jkqDXG5rsnfWwmQblrTRjUqMVebg+A8wSp0+8CXIkfS702qLI
 GDSStevke5UwrXWG/VNBYO24owGdTeocHZJQZ49yfQoaR+DnGJQIn84UVQJN0pJk3i0NySrAfwh
 Elpm/lRUKMcHV04fToIYPUyQTsBhnbLljndMM/upne+3fGIvVCzuHquRIKbHKLt3LOpT
X-Received: by 2002:a05:7300:fd13:b0:386:9b9c:ef1b with SMTP id
 5a478bee46e88-38b181e8086mr24283760eec.3.1798311988370; 
 Sat, 26 Dec 2026 11:06:28 -0800 (PST)
Received: from [127.0.1.1] ([121.125.115.175])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d2cc2384esm19967224eec.9.2026.12.26.11.06.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 11:06:27 -0800 (PST)
From: Gyeyoung Baek <gye976@gmail.com>
Subject: [PATCH v2 0/7] drm/imagination: Fix and consolidate the VM bind paths
Date: Sun, 27 Dec 2026 04:05:35 +0900
Message-Id: <20261227-pvr-vm-bind-v3-prep-v2-0-fb534da51a76@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAQMGsC/32Oyw6CMBBFf4V07SgtBsSV/2FY9DHAGFtIiw2G8
 O9SjFt3c27unNyFBfSEgV2zhXmMFGhwG4hDxnQvXYdAZmMmclFywWsYo4doQZEzEAsYPY6gqlK
 ZtuJlwQ3bPrewpXm33psvh5d6oJ6SKjWUDAjKS6f7FBlvwVLQp98BDucpFXsK0+Df+77Ik/D/l
 Mghh1YLec7ztsZLceuspOdRD5Y167p+AMLt+CXxAAAA
X-Change-ID: 20261219-pvr-vm-bind-v3-prep-b76bdf71631d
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
 Sashiko <sashiko-bot@kernel.org>, Gyeyoung Baek <gye976@gmail.com>, 
 Jiwoo Kim <arpe1618@gmail.com>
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series prepares for asynchronous VM_BIND. However, it fixes bugs
that exist in the driver today, so it stands on its own and can be
reviewed and merged independently.

The current bind paths do not separate allocation, application and
release; the three are mixed together. This causes the following
problems:

- Bugs:
  - pvr_vm_unmap_all() endless loop (hang): it allocates on a path that
    cannot fail, so an allocation failure makes the unmap fail. The same
    VA is then found again, and the loop never terminates.
  - Three UAFs: a page table sync outside the lock, an MMU flush after
    release, and a VA unlink before the flush. In the last two, the GPU
    can reach freed pages through its TLB.
  - Others: a missing flush for maps that overwrite existing mappings,
    and an unlocked GPUVA list update when a map fails.
- No asynchronous VM_BIND: its upcoming run_job() is in the fence
  signalling path, so it cannot allocate, release or take a dma_resv,
  but the current apply stage is mixed with all of these.

This series moves allocation to the front and release to the end,
leaving only the application itself in the apply stage:
- init: does all the allocation up front.
- apply: updates the page tables, syncs them and flushes the MMU if
  needed.
- fini: only releases, after the flush.

Patches 1-6 separate the mixed parts on each path, fixing the bugs
above, and patch 7 makes every path share these three stages.

- Patch 1 separates the sync and the flush from the release and moves
  them under the lock. (two UAFs)
- Patches 2-3 switch the GPUVM to immediate mode, so that map and unmap
  no longer take a dma_resv. This also fixes the unlocked GPUVA list
  update. (taken from [1], which this series supersedes)
- Patch 4 defers unlinking removed VAs until after the flush (UAF), and
  flushes maps that overwrite existing mappings right away as well.
- Patch 5 splits MMU op context init and fini from allocation.
  (no functional change)
- Patch 6 turns pvr_vm_unmap_all() into a single op that does not
  allocate. (endless loop; supersedes [2])
- Patch 7 consolidates every bind path into the three stages.
  The only userspace-visible change: VM_UNMAP returns -EINVAL instead
  of -ENOENT for an invalid address or size.

The VM_BIND ioctl, the asynchronous mode and sparse mappings will be
sent separately on top.

[1] https://lore.kernel.org/r/20261011-pvr-gpuvm-immediate-v2-0-744ddc6644c3@gmail.com
[2] https://lore.kernel.org/r/20261212-pvr-unmap-all-loop-v2-1-e1a86e3d491e@gmail.com

---
Changes in v2:
- Patch 1: Move the sync and the flush after the dma_resv unlock.
  Waiting with it held could deadlock with the IRQ thread. (Sashiko)
- Patch 2: Drop a redundant deferred cleanup call, as
  pvr_vm_unmap_all() already does it. No functional change, so Luigi's
  Reviewed-by is kept.
- Patch 4: Flush only if a VA was actually removed. VM_UNMAP on a range
  with no mapping and unmap_all on an empty VM no longer flush.
  (Ryan, Sashiko)
- Patch 7:
  - Keep the op on the caller's stack instead of allocating it. Unmaps
    could fail at the memcg limit. (Sashiko)
  - Flush the MMU once per batch instead of once per op. (Sashiko)
  - Do not claim that apply meets all the rules of the signalling path:
    a failed flush leads to a GPU reset. (Sashiko)
  - Fix the pvr_vm_bind_ops_fini() doc and drop an unused include.
    (Sashiko)
  - Rename pvr_vm_bind() to pvr_vm_bind_ops_run() and make it static.
    Rename the create stage to init.
- Add Ryan's Tested-by to patches 1-6. Patch 7 does not carry it, as
  its code changed substantially since the tested v1.
- Link to v1: https://patch.msgid.link/20261219-pvr-vm-bind-v3-prep-v1-0-fc2a400f9e83@gmail.com

---
Gyeyoung Baek (7):
      drm/imagination: Sync and flush the MMU before releasing bind resources
      drm/imagination: Switch the GPUVM to immediate mode
      drm/imagination: Stop locking reservations around map and unmap
      drm/imagination: Fix UAF of GEMs freed before the MMU flush
      drm/imagination: Split MMU op context init and fini from allocation
      drm/imagination: Fix pvr_vm_unmap_all() hang on unmap failure
      drm/imagination: Consolidate map and unmap into one bind path

 drivers/gpu/drm/imagination/pvr_fw_meta.c  |   6 +-
 drivers/gpu/drm/imagination/pvr_fw_riscv.c |   6 +-
 drivers/gpu/drm/imagination/pvr_mmu.c      | 165 +++-------
 drivers/gpu/drm/imagination/pvr_mmu.h      | 123 +++++++-
 drivers/gpu/drm/imagination/pvr_vm.c       | 466 +++++++++++++++++------------
 drivers/gpu/drm/imagination/pvr_vm.h       |   3 -
 6 files changed, 438 insertions(+), 331 deletions(-)
---
base-commit: 5eb3613c6c87bfb44d8c5758d021aee28320622b
change-id: 20261219-pvr-vm-bind-v3-prep-b76bdf71631d

Best regards,
--  
Gyeyoung Baek <gye976@gmail.com>

