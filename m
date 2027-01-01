Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46BF8606A688
	for <dri-devel@archiver.kernel.org>; Fri,  1 Jan 2027 00:00:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ifeyFXSS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 76A4A10E91B;
	Fri,  1 Jan 2027 00:00:28 +0000 (UTC)
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com
 [209.85.160.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3EDB210E8E2
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 00:00:20 +0000 (UTC)
Received: by mail-qt1-f175.google.com with SMTP id
 d75a77b69052e-55eafee7931so121079351cf.3
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 16:00:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798761619; x=1799366419; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=DY5wIlwPqUs35Svg8kg8GlEcTUFE6ymbjMChJyxT8Q0=;
 b=ifeyFXSSa/FIp6iyEpontWRoCqRC5iW/SjfT7VSXaVn16yF2QHlrAWEokYbJn5xoVz
 9l2g4vsN9Uetd8Ks2WStYbkFhZixICNO59JIBMBKs4IJ6T/UF0d/nExaxuZupWJasyyH
 /enqhcD21rC5+tIUVSpJyoQQ3SWyTYG0Lu9Q31UQDF2UHCacAz+QZhPo5xHypQX8IX4D
 s5hae6dmp+lmMR5Z3+AQOlhwQs5npnDLte6B6vP+spD3CU6OR/wSd5PyTtY131ztJ+rd
 GeR8HAhJiFffSt/FF0Y+KfaEfxkW3vLDvYBd35bzjCjEzeovhRWfz27ULK53ZP+UA7CD
 56wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798761619; x=1799366419;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=DY5wIlwPqUs35Svg8kg8GlEcTUFE6ymbjMChJyxT8Q0=;
 b=HioOpq0eDgloXbp7HmZw0P5VuxmSXt1c0UOYYDNPIKejwkBM3OnbI85Hc6jclTYE8k
 FzDqrQPwdsoaL4tiveN1c4TZwxjZh8dlhGEliqy9cUD6N7xIIlPsjrXPYx66BKVyJTly
 5khciBsWGpSh8mn+yybAv7a4bkLp6H44YuDoQoQZarV/Rw84ET89IOvBi9/PfZfrb1XJ
 m7sMXVV/P7bOYMQV7YKzJcjZtw6NMkjus+Qc3WqaGw6SHMPkbq/prvG3Ngfxz5ghgJbq
 njwCOkmOEcM/oELccrH+lqlApaiPF8jsQ8OTVsOEpd36yI5DkLXuYYlNfvq1+2IBqiic
 s2Yw==
X-Forwarded-Encrypted: i=1;
 AL+hErE2AuNAXOAvpXeTgpLJSUJB9470cIyBtSgWwrJDO7srtaW2jgWSMQljLX8WK4oMmKAkGQf0GnRnthw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uELckLdssfKINnfo8453pI8uwa3eFu6XvIqWV0M2/P4oV904A3d
 6FlLbnnfE62qC2hgnyU2UfeKMhubRFNQmXMe91k1h9qRik2udXlQBeMX
X-Gm-Gg: AZFdTZf8bAYGIerz1f55M+SOaSgUPJ0hVu4p4bnwOT/dIounjv4eRIZLnQkZkAo5Pwd
 fe8XK+Jac0lnSmvbLcWILMlbFtAyxkrUbB8dhS7kY8aMID8Vis7kP+itPDr7zeylsdSpNrxhnEr
 qTy6LH8tG+6bL4mZ5T4lYXD4q9TE12WIluF5pZSkISGjawhl0vXAV8kXHIPdWE/2PKQFDPYQk5e
 Gyr6O2q/G0j/bbyb2rDiNQE5hwFHts6RGR/tMeWrpobdBXh15/S1ZIqiaSnsc/l04YuJqIW7gK+
 8StsY6CIIeR0O662g9NW4G6c7W+FXTKezoYd3GLsBGpPLJS0xoLWbtWpOXnzFFjwPCH+R2kOvnD
 wx2OSts8GDAR8pjZz7s++dIcujw3fKxYehMp7SEHTvPW0BQ0/AjURhKzyMgWnLKhZP9HmEKjK9J
 x4JtJ5fCQC8XBtnnQsh3EhYh0Y5qyVJiXIOjm3sBscGFY1IhDcEanVfhUy7jrsvn2Icny2ZSFQ4
 +54P1WS0v461Qk/PSJTjziiNYZ/vylY4uY1vN6F4L0Pxhs4iE6w1npZkeqQjLD3TdXOoaqeSW5W
 rRBHSlKcDxtZtRdIbFZg1FmVRvK/swNZw5DqICuLhysl3LcGWV8i9oe3DDlqyipufvfnt48Cbri
 uclOcgs/+JXIz3XsIQtagctjVlTmbuSa0KFV6JlOFYneIVemIqLvdUsk=
X-Received: by 2002:a05:622a:44c:b0:560:20a9:723f with SMTP id
 d75a77b69052e-5608f5142aemr531511371cf.73.1798761618445; 
 Thu, 31 Dec 2026 16:00:18 -0800 (PST)
Received: from server01.dyck.services
 (hlfxns016cw-156-57-141-101.dhcp-dynamic.fibreop.ns.bellaliant.net.
 [156.57.141.101]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5606a68193fsm305529521cf.24.2026.12.31.16.00.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 16:00:17 -0800 (PST)
From: Aaron Dyck <aaron.p.dyck@gmail.com>
To: alexander.deucher@amd.com, christian.koenig@amd.com,
 amd-gfx@lists.freedesktop.org
Cc: harry.wentland@amd.com, sunpeng.li@amd.com, siqueira@igalia.com,
 matthew.brost@intel.com, phasta@kernel.org, dakr@kernel.org,
 dri-devel@lists.freedesktop.org, Aaron Dyck <aaron.p.dyck@gmail.com>
Subject: [RFC PATCH v3 0/5] drm/amdgpu: fix the state left behind by a failed
 GPU recovery
Date: Thu, 31 Dec 2026 20:00:11 -0400
Message-ID: <20270101000016.2000279-1-aaron.p.dyck@gmail.com>
X-Mailer: git-send-email 2.52.1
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series changes what amdgpu does after a GPU recovery fails. I
started on it after drm/amd issue 6292
(https://gitlab.freedesktop.org/drm/amd/-/issues/6292): on a Raphael
iGPU, a VCN job timeout led to a MODE2 reset whose VCN ring test
failed, and the next recovery blocked. A failed recovery leaves, among
other things, this state behind:

 - asic_reset_res keeps the error, and the next successful recovery
   reports it as a failure.
 - dc_lock, taken by dm_suspend(), stays held when dm_resume() does not
   run. The next recovery and display commits block on it.
 - The schedulers stopped for the recovery stay stopped, and their jobs
   never complete.
 - User work keeps reaching the device, every job timeout starts
   another reset on it, and an unbind or a suspend waits for kernel jobs
   that nothing completes.
 - A VRAM clear that does not run leaves the old contents in a buffer
   that relies on it.

 1. Report and clear asic_reset_res on the failure path, in the GPU
    recovery and in the PCI slot reset.
 2. Release dc_lock on the failure path and keep the saved display
    state for the next reset. Until a reset succeeds, commits that
    leave a CRTC active are rejected, and a page flip that waited for
    the lock writes its framebuffer address into the saved state.
 3. Keep user work off a device whose last recovery failed: command
    submission returns -ENODEV, queued user jobs complete with
    -ECANCELED, a job timeout starts no reset, and a wedged uevent is
    sent after the locks are released: rebind or bus reset for a dGPU,
    no method (WEDGED=unknown) for an APU. Kernel jobs still run.
    Unbind, suspend and the suspend preparation complete the kernel jobs
    of the failed device instead of waiting for them. A failed PCI slot
    reset stores its error, and a permanent PCI failure releases the
    reset lock.
 4. Restart the stopped schedulers on the failure path, except the
    buffer move and page table rings that are not ready. Those stay
    stopped until a recovery or a teardown, and are stopped again after
    a failed suspend and at the end of a resume while still not ready.
 5. Clear VRAM with the CPU when a clear job is cancelled, skipped or
    rejected, and wait for the buffer's fences before the CPU copy in
    amdgpu_bo_move() and before amdgpu_ttm_access_memory() reads it.

Patch 3 needs patch 1, patch 4 needs patch 3, and patch 5 needs patch
3. Patch 4 carries the Fixes tag of the refactor that removed the
restart, but patches 3 and 4 do not apply to kernels up to v7.0 as they
are: there the recovery uses drm_sched_stop() and drm_sched_start().

After a failed MODE2 reset of the Raphael iGPU, a rebind fails the VCN
ring test again, so an APU gets WEDGED=unknown. A change that lets a
rebind work in that case will follow separately.

Changes since v2, which is at
https://lore.kernel.org/amd-gfx/20261218202232.1584120-1-aaron.p.dyck@gmail.com/

 - v2 patch 3 (do not fail a recovery for an error before the ASIC
   reset) is dropped: such an error leaves the device reset but not
   reinitialized, so the stored error is correct. v2 patches 4 and 5
   are now patches 3 and 4. Patch 5 is new.
 - Patch 1: the error is also cleared per device when a reset is
   retried.
 - Patch 2: commits that leave a CRTC active are rejected while the
   display is not resumed, and the ISM stays disabled. A flip that
   waited for dc_lock updates the saved plane address and skips the DC
   call; the native cursor keeps the saved state. The stream status in
   the connector loop is read with dc_lock held.
 - Patch 3: the teardown completion
   (amdgpu_device_complete_failed_work()) is new; without it, an unbind
   after a failed recovery hung. Queued user jobs complete with
   -ECANCELED. The wedged event is sent after the locks are released.
   GTT pages of moves made while the device is failed are allocated
   zeroed. Freed VRAM whose wipe was cancelled is no longer handed out
   as cleared. The health check path stores its error under the reset
   lock. The PCI error recovery stores a failed slot reset and releases
   the reset lock at a permanent failure. An APU gets no wedged method
   (WEDGED=unknown) instead of rebind.
 - Patch 4: the flag that keeps a ring stopped is cleared only when the
   ring is ready again, the teardown starts these schedulers, and a
   failed suspend, the end of a resume and a vga_switcheroo switch-on
   stop them again while the ring is not ready.
 - The kernel-doc claim in the v2 cover letter was wrong: kernel-doc
   reported warnings for the functions I added. They are fixed.

Testing (more in the patches): one machine with a Ryzen 5 7600X (Raphael
iGPU, VCN 3.1.2) and an RX 5700 XT (Navi 10), on amd-staging-drm-next at
the base commit below (built as 7.2.0) and on a backport to RHEL 9
(5.14.0-741.29.1.el9_9), with the series and with subsets of it. Most
failures were injected or forced by test-only patches; the forced real
failure skips the per-ring reset so that the MODE2 reset runs and fails
in the VCN ring test (-110). Most results are from an earlier version of
patch 3; the tests that reach the code changed since then were repeated
once per kernel with the same results. After these repeats, patch 3
changed only in the wedged method of an APU.

 - With each patch, the failure it addresses did not occur, and without
   it, it did (patch 1: the next recovery reported -110; patch 2: a
   later recovery blocked in dm_suspend(); patch 3: further resets
   after the failure; patch 4: a process that hit the failure stayed
   stuck on RHEL; patches 3 and 5: new buffers held the contents of a
   freed one).
 - With patches 2 to 4, an unbind after the forced failure with a
   kernel job pending returned in 20-22 s on both kernels.
 - Real workload, series only, no test code (VA-API transcodes): on
   amd-staging, 624 sessions had 11 GPU resets and all succeeded, so the
   failure paths did not run there; the run ended with a platform reset
   during a VCN ring reset. On RHEL a MODE2 reset failed by itself in
   the VCN ring test as in the report, in two runs with versions that
   differed from this one only in the wedged method of an APU: -ENODEV,
   one wedged event, no hung task, and the unbind returned. In the
   first (rebind sent), the rebind failed the VCN ring test again and
   only a reboot restored the iGPU. In the second (vendor-specific
   sent), an unbind, a suspend to RAM and a bind restored it with
   working VA-API transcodes.
 - This version (patches 1 to 5 with the test-only patches), forced
   failure, one run per kernel: the iGPU sent WEDGED=unknown, gfx, SDMA
   and compute submissions returned -ENODEV, an unbind returned within
   0.2 s (with WARNINGs from amdgpu_irq_put() and gpu_buddy_fini(), see
   patch 3), and a suspend to RAM followed by a bind restored the iGPU
   (vainfo with 15 profiles, two VA-API transcodes of 300 frames each).
   An injected health check failure of the RX 5700 XT sent
   WEDGED=rebind,bus-reset.
 - In an earlier run, with the change that is to follow also applied,
   a failure of the iGPU that the change does not handle (injected
   after the MODE2 reset of a gfx job timeout) sent WEDGED=unknown,
   one run per kernel.

Not shown or not tested:

 - On amd-staging the RX 5700 XT did not runtime suspend after a failed
   recovery. On both kernels the healthy device did not runtime suspend
   a second time after a runtime resume. I did not find why. The
   runtime PM paths of the series ran only on RHEL.
 - The PCI error callbacks ran only through a test-only stand-in, with
   no link loss and no slot reset. An unbind during it printed "Memory
   manager not clean during takedown" for GTT on amd-staging, also on a
   healthy device; from the code this is base behavior, not confirmed by
   a run without the series.
 - A display commit that waited for dc_lock and runs dc_commit_streams()
   after the release, the connector loop change and the ISM changes.
 - The CPU clear of a clear job that is already on a ring at the
   teardown completion, and VRAM beyond the CPU-visible aperture.
 - XGMI, SR-IOV, user queues and partitions (compiled only), KFD,
   vga_switcheroo, a real PCI error, a real failed bus check, weakly
   ordered CPUs and lockdep.
 - The CPU clear of patch 5 runs inside amdgpu_job_run() and counts
   against the job timeout; a test-only 3 s delay before it made the 2 s
   SDMA timeout fire and the machine reset. A 64 MiB CPU clear took 2.1
   ms on the iGPU (system memory); it was not timed on the RX 5700 XT.
 - On the RHEL 9 kernel, whose amdgpu lacks amdgpu_vcn_early_fini(),
   the third failed probe in one boot was followed by a general
   protection fault, so a consumer that retries a rebind there is at
   risk; amd-staging has the cancel.
 - After 1 of 15 amd-staging test boots that reset the RX 5700 XT, its
   SMU did not respond in the stock kernel booted next. I could not
   attribute it.

Recovery of the iGPU after the failure, which the series does not
document or advertise: with the driver bound, a suspend to RAM brought
VCN back on RHEL (6 of 6 runs) but not on amd-staging (0 of 10, over
several versions of the series); that step runs only with patches 2, 3
and 4, so I could not show that this is independent of them. Stopping
the users of the iGPU, unbinding amdgpu, suspending to RAM (S3) and
resuming, and binding it again restored the iGPU with VCN where a rebind
did not (forced: 5 of 5 runs on amd-staging, 4 of 4 on RHEL; natural: 1
of 1 on RHEL; in one forced RHEL run two VCN timeouts followed, which a
MODE2 reset recovered). All of these were a VCN ring test failure after
a MODE2 reset, on one APU, with S3 available. Otherwise a reboot is
needed.

Known limit: after a failed bus check, the jobs on the hardware stay
pending until a recovery succeeds or the device is unbound or suspended.
A signal ends a wait for them, but a process that releases the device
file can still wait: at exit up to the 1 s entity flush budget, after a
close without exit until a fatal signal, and in the RHEL backport in
amdgpu_vm_fini() until an unbind.

A separate, pre-existing problem that I plan to fix after this series:
amdgpu_device_gpu_recover() adds adev->reset_list to its device list
before it takes the reset lock, while amdgpu_pci_slot_reset() and
amdgpu_pci_resume() add the same node to a list on their own stack. A
recovery that waits for the lock during a PCI error recovery then
follows a pointer into a stack frame that no longer exists; with the
PCI stand-in on the RHEL backport this caused a page fault in two
boots, one without patch 3. The code is the same in
amd-staging-drm-next. The tests above did not run into it.

Build: on amd-staging-drm-next, each patch builds with W=1 without new
warnings in the touched objects, with DRM_AMD_DC on and off (x86_64, gcc
11.5.0), and checkpatch --strict is clean.

I would like review of the approach in patches 3 to 5, in particular
of the teardown completion, of leaving kernel jobs pending on a failed
engine, of the CPU clear inside amdgpu_job_run(), and of WEDGED=unknown
for an APU.

Aaron Dyck (5):
  drm/amdgpu: clear asic_reset_res when a GPU reset fails
  drm/amdgpu: release the display lock when a GPU recovery fails
  drm/amdgpu: keep user work off a device whose GPU recovery failed
  drm/amdgpu: restart the schedulers of a failed GPU recovery
  drm/amdgpu: clear VRAM with the CPU when a clear does not run

 drivers/gpu/drm/amd/amdgpu/amdgpu.h           |   5 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c        |   5 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c    | 647 ++++++++++++++++--
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c       |   6 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c     |  38 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_job.c       |  82 ++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_job.h       |   2 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_object.c    |   6 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_reset.h     |   3 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c      |   8 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h      |  17 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c       |  88 ++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h       |   4 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c     |   8 +
 .../gpu/drm/amd/amdgpu/amdgpu_userq_fence.c   |   4 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.c  |  99 +++
 drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.h  |  10 +-
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c | 350 +++++++++-
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h |  34 +
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c |   9 +
 20 files changed, 1349 insertions(+), 76 deletions(-)


base-commit: e7b61e848adbfe70a19a9505852d853cd9c8ffde
-- 
2.52.1

