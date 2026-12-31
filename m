Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67794606A696
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 22:47:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LptDMHiy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8007210E1A0;
	Thu, 31 Dec 2026 22:47:11 +0000 (UTC)
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com
 [209.85.160.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2812810E1A0
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 22:47:05 +0000 (UTC)
Received: by mail-qt1-f176.google.com with SMTP id
 d75a77b69052e-56078cd1033so126681781cf.3
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 14:47:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798757224; cv=none;
 d=google.com; s=arc-20260327;
 b=SQ5c8+eG71nG8gx0tSnCL4WDzdMZvvBFJsMHgiWZwhdxV72xqn+0vouWi0nYMni7ug
 z9m2ojkS9V9tqNSnA0BujpZHUvvyhp+sWdqL+e0D/cPd1I7CejK/A//U6Efksk+T/0xf
 /2wkRmIzIrHbA/G51t/CyqArEJJL7IT1i/DSBpY3gC1hhB45QuHkNdBxFArMD2M/mWAm
 oPgpGzxu7di9SIhyTxzDPODBHhup4lLHSOf/PqMMMuF2yIoACmKg2+WhLX64BpMcwVLy
 he65fPknX4y5GKXRDwFGG0o4xnRuEyDgkirS92f7svYJBCpRqqbiaCxLr35CwOGfARrm
 cKiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :mime-version:dkim-signature;
 bh=EtKuOg4VgTWqodcUrOfq0qCkbHd6rSdTDdJqxo5ck6c=;
 fh=HQwGS/tgfrjuEQ8NZOhWLiLZo088fJVbEezIgNGsHOo=;
 b=gEdduJoMqf/dEwabWR1w8qEYIHi1QDlsV6p6D+PExSiAufAGWdwyjGEuZx89xSwAlB
 lwua++7vN0CzLxz3gGCVgFSnT4yM4Gl6mFJbCXI/UUwgHjg3y8ljylOY618dn9o1wOQk
 2TH4RliljoZJrs+PtINesoOCjcA9V+njwU22ezlkECSOxV2I02gs0BHEh9koJC/Z+m7b
 wtO8omkhZAFUqHiW5kFy8XoJGGq3VgCTbGiDBFadMIAxFyVuCLZtKjF09UwSAcgfoQnX
 mH1fe/xnXMeof71HmgDG6bw8qwA3uV7End3v9q9FbLW7tD9ByxwMosbqmI0N+tlYOJCg
 7MQw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798757224; x=1799362024; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=EtKuOg4VgTWqodcUrOfq0qCkbHd6rSdTDdJqxo5ck6c=;
 b=LptDMHiyNwTDiRJjWL/cceefOrQcSt9O+kzvwJlD2OXPh9vjOQIRFKuFx+zTtjLYJS
 F1eaGAu0ch34rxqZb3/Q/ThpDTmjomhrW5PQDiCAMa+m3oOiuevL4Yjan5u5fGgcS75x
 YZzqFXvJezEVJ05GPMGBp4ejSkFuLP7zPJJCBDQinu7wQGimOpvsNqu2Ud8uZfMxeECW
 CevFnUu9jFZQkbTijLWLpgmfsWmXgfE9lcP8IIPbSLrs2HVrGF0ePWZ+7ATu17OBdiMK
 A5GB4Kw5MWwoCH8Bh69DoNZYZZPAOfykI5Eyy5/4G6ZY0wAt35ZQe1nnHxRFrotkX7+V
 YRng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798757224; x=1799362024;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=EtKuOg4VgTWqodcUrOfq0qCkbHd6rSdTDdJqxo5ck6c=;
 b=rhBZdFtALXAbOc35I53LC91lRSOztODUQ2v2TRuRaTKPp23NwhzBVwwnphjWLppqOz
 mpJ3otUEZ6dxVxa7l8c3mAd33lrWlIIJuoCqAARNXKlwsvFfH2OmDOA7/GAZn9rPG8Ga
 s8rsfWTH245/bgjPUojkG2Q7qq0G2LnnJKEwvMdkNq5HtHqBNcHOXOpPqz7XjYmWBnXy
 MzNHpMZ9Y0nx8s4V7n01OdKtH0TncZUkz/01j/p5cvuklzUd/HGYMuaiUk3B1h6tRWPQ
 N8Y41Z7397Hgp76caVCLP0Cq9Pu/1+CPtY70lwE/DPs7KnTjgB9xovZ9HTln2pLNnu2L
 uJHw==
X-Gm-Message-State: AB4q+uEfl1O3yGVlleVWfLFKJf43awLQd7EooDRMv7B/+0r4omPAHGFv
 U8PHs9xtBPtSappTeO73wjz80yx58fwYHKn4EI1RNTi6Wcprm1Rp5S2NOrcDaLe/c2el5LCqDOp
 /a5DTR1WZen3wTcL0d4v+hVf5CfpIMW8=
X-Gm-Gg: AZFdTZcfU9/uFA92fl7Hsp1pI070T8jeES3kkRTJ7veM4gUDKYM/7cIFlt4av2ZwGEX
 14UcEij0SAO0bobd8QlijtWWjKnm6OoWvZQRf7KnYzphq9EXDTHacJoCDHuC0y6x2IJ2QwX4V9A
 m4SqpVtkzu2sFTOVfO48BP7X2I244fGurOrrDe4knJlc0H+txQvM4WNwJjMpBsBysVGB28OqdsM
 QXzXms/oSM3IRsT2qkcg97owGwfw9Mhd/gntEnQB/qTAniVOGgmtwovVM4M46quzSDioYQPZbK4
 /TMzAfsuoK8CRWEDjZwa37ggsT2Uf6A2CU3gbNVun7l5ht1MD/WhmI0W6JIT8QQUoFp+RnY4x9A
 p4I/o/iBET6MYGax9Q65CIUFHwdG7jdu5RVgF0a46wDI5VAch3YHwfh47g2FzH1E6nlj8WyriXn
 yuQ9b/Hldc+adZSKv+uiwvZIU7okPko32SigPRNglC2qU=
X-Received: by 2002:a05:622a:560d:b0:533:983b:e53f with SMTP id
 d75a77b69052e-5608f49b108mr433416801cf.59.1798757223860; Thu, 31 Dec 2026
 14:47:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Dave Airlie <airlied@gmail.com>
Date: Fri, 1 Jan 2027 08:46:50 +1000
X-Gm-Features: Aa3M54oSaODc9p0VFJn6nQWdrtDd_vc8v9JpaNFSnHjzEHhgP96GZ9mVdls4NI8
Message-ID: <CAPM=9tyRpr=T7hbpmSwK_6xF3TmPoP1Do2jddb7pp4=rRTxdtQ@mail.gmail.com>
Subject: [git pull] drm next fixes for 7.5-rc1
To: Linus Torvalds <torvalds@linux-foundation.org>, Sima Vetter <sima@ffwll.ch>
Cc: dri-devel <dri-devel@lists.freedesktop.org>,
 LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Linus,

Happy New Year for down under, might not have caught you yet. This is
the I've no idea what day it is pull request for whatever was sitting
in the queue.

It's mostly xe/i915 with a couple of patches to finally enable GV11B
tegra support on nouveau.

I've got a follow up fixes pull from the other timeline, will send it after=
.

Dave.

drm-next-2027-01-01:
drm next fixes for 7.5-rc1

xe:
- dma-buf, prefetch and BO migration fixes
- vm bind/unbind and user fence fixes
- GuC PC frequency bounds fixes
- vm/bo teardown ordering fixes
- VF bo sleep evict fix
- SVM get pages retry limit fix
- parallel WQ snapshot fix
- fix resume racing a pending suspend

i915:
- Sanity check GuC-reported hwconfig table size
- Don't WARN for a missing DPLL0 override bit on SKL/derivatives
- Validate the CPD entry offset before manifest read for huc
- Validate the CPD entry offset before manifest read for gsc
- Fix OOB access of reset_engine_count for compute class
- Bump surface alignment to 32k on MTL for async flips
- Fix error handling onion in intel_framebuffer_init()
- Fix VSC DSP when PSR/PR is enabled
- Avoid out of bounds access in pmdemand port clock readout
- Fix HDR or eDP panels which use Intel AUX HDR

nouveau:
- add fuse clock enable fix for tegra
- final tegra GV11B devicetree enable
The following changes since commit d38fec6627e2e412506457d1c17f38a68e9bce38=
:

  Merge tag 'drm-xe-next-fixes-2026-12-17' of
https://gitlab.freedesktop.org/drm/xe/kernel into drm-next (2026-12-21
07:14:39 +1000)

are available in the Git repository at:

  https://gitlab.freedesktop.org/drm/kernel.git tags/drm-next-2027-01-01

for you to fetch changes up to 3cdc1429d35b9986c28708010e7d5f432b37286f:

  Merge tag 'drm-intel-next-fixes-2026-12-31' of
https://gitlab.freedesktop.org/drm/i915/kernel into drm-next
(2027-01-01 08:21:14 +1000)

----------------------------------------------------------------
drm next fixes for 7.5-rc1

xe:
- dma-buf, prefetch and BO migration fixes
- vm bind/unbind and user fence fixes
- GuC PC frequency bounds fixes
- vm/bo teardown ordering fixes
- VF bo sleep evict fix
- SVM get pages retry limit fix
- parallel WQ snapshot fix
- fix resume racing a pending suspend

i915:
- Sanity check GuC-reported hwconfig table size
- Don't WARN for a missing DPLL0 override bit on SKL/derivatives
- Validate the CPD entry offset before manifest read for huc
- Validate the CPD entry offset before manifest read for gsc
- Fix OOB access of reset_engine_count for compute class
- Bump surface alignment to 32k on MTL for async flips
- Fix error handling onion in intel_framebuffer_init()
- Fix VSC DSP when PSR/PR is enabled
- Avoid out of bounds access in pmdemand port clock readout
- Fix HDR or eDP panels which use Intel AUX HDR

nouveau:
- add fuse clock enable fix for tegra
- final tegra GV11B devicetree enable

----------------------------------------------------------------
Alan Previn (1):
      drm/i915: Fix OOB access of reset_engine_count for compute class

Ankit Nautiyal (1):
      drm/i915/dp: Compute VSC SDP late

Arun R Murthy (1):
      drm/i915/display: Use crtc->pipe for pmdemand port clock readout

Balasubramani Vivekanandan (3):
      drm/xe/guc_pc: Make pc_get_max_freq return u32
      drm/xe/guc_pc: Refactor pc_adjust_freq_bounds
      drm/xe/guc_pc: Clamp the minimum frequency to RP0

Baoli Zhang (4):
      drm/xe: Reject binding a VM-private BO into another VM
      drm/xe/sync: Do not WARN when a user fence address is not writable
      drm/xe: Fix notifier_lock assert when unbinding a never bound userptr
      drm/xe: Don't add fences to the BO of a never bound VMA on unbind

Bommu Krishnaiah (1):
      drm/xe/hw_engine_group: Fix resume racing a pending suspend

Dave Airlie (4):
      Merge tag 'drm-xe-next-fixes-2026-12-22' of
https://gitlab.freedesktop.org/drm/xe/kernel into drm-next
      Merge tag 'drm-intel-next-fixes-2026-12-24' of
https://gitlab.freedesktop.org/drm/i915/kernel into drm-next
      Merge tag 'drm-misc-next-fixes-2026-12-30' of
https://gitlab.freedesktop.org/drm/misc/kernel into drm-next
      Merge tag 'drm-intel-next-fixes-2026-12-31' of
https://gitlab.freedesktop.org/drm/i915/kernel into drm-next

Himal Prasad Ghimiray (3):
      drm/xe/guc: Skip unallocated LRCs in exec queue snapshot
      drm/xe/guc: Skip parallel WQ snapshot when LRC is unallocated
      drm/xe/svm: Limit get_pages retries in the SVM page fault handler

Jesus Narvaez (2):
      drm/i915/huc: Validate the CPD entry offset before manifest read
      drm/i915/gsc: Validate the CPD entry offset before manifest read

Matthew Auld (6):
      drm/xe/bo: check placement before early return in xe_bo_migrate()
      drm/xe/dma-buf: keep non-p2p imported buffers in system memory
      drm/xe/vm: make PREFETCH to TT sticky
      drm/xe/dma-buf: propagate xe_bo_pin_external() errors
      drm/xe/dma-buf: reject mapping VRAM-pinned BOs for non-p2p importers
      drm/xe/vm: fix off-by-one in prefetch region assert

Mikko Perttunen (1):
      drm/nouveau/tegra: Add device tree compatible for GV11B

Sanjay Yadav (2):
      drm/xe/vm: Do the final GPUVM put from the VM destroy worker
      drm/xe/bo: Put the parent BO and VM last in xe_ttm_bo_destroy()

Sasha Levin (1):
      drm/nouveau/tegra: Keep the fuse clock enabled while the GPU is power=
ed

Umesh Nerlige Ramappa (1):
      drm/i915/guc: Sanity check GuC-reported hwconfig table size

Ville Syrj=C3=A4l=C3=A4 (3):
      drm/i915/cdclk: Don't WARN for a missing DPLL0 override bit on
SKL/derivatives
      drm/i915: Bump surface alignment to 32k on MTL for async flips
      drm/i915/fb: Fix error handling onion in intel_framebuffer_init()

Yitian Shao (5):
      drm/i915/dp: Drop LSPCON check from intel_dp_has_gamut_metadata_dip()
      drm/i915/dp: Attach HDR_OUTPUT_METADATA on eDP with TCON HDR support
      drm/i915/display: Check gamut metadata DIP support in LSPCON HDR dete=
ction
      drm/i915/dp: Always write the HDR content luminance
      drm/i915/display: Force a full modeset on HDR metadata change

=C5=81ukasz Sobala (1):
      drm/xe/pm: Keep BO eviction for VFs on non-hibernation sleep

 drivers/gpu/drm/i915/display/intel_atomic.c        |  19 ++-
 drivers/gpu/drm/i915/display/intel_cdclk.c         |  16 ++-
 drivers/gpu/drm/i915/display/intel_dp.c            |  48 ++++++--
 .../gpu/drm/i915/display/intel_dp_aux_backlight.c  |   9 +-
 .../gpu/drm/i915/display/intel_dp_aux_backlight.h  |   3 +
 drivers/gpu/drm/i915/display/intel_fb.c            |   2 +-
 drivers/gpu/drm/i915/display/intel_lspcon.c        |   5 +
 drivers/gpu/drm/i915/display/intel_modeset_setup.c |   6 +-
 drivers/gpu/drm/i915/display/skl_universal_plane.c |   9 ++
 drivers/gpu/drm/i915/gt/uc/intel_gsc_fw.c          |  27 ++++-
 drivers/gpu/drm/i915/gt/uc/intel_guc_hwconfig.c    |  18 +++
 drivers/gpu/drm/i915/gt/uc/intel_huc_fw.c          |  14 ++-
 drivers/gpu/drm/i915/i915_gpu_error.h              |   2 +-
 drivers/gpu/drm/nouveau/include/nvkm/core/tegra.h  |   1 +
 drivers/gpu/drm/nouveau/nouveau_platform.c         |   8 ++
 drivers/gpu/drm/nouveau/nvkm/engine/device/tegra.c |  22 +++-
 drivers/gpu/drm/xe/xe_bo.c                         | 132 +++++++++++++++++=
++--
 drivers/gpu/drm/xe/xe_bo.h                         |   7 ++
 drivers/gpu/drm/xe/xe_bo_types.h                   |   7 ++
 drivers/gpu/drm/xe/xe_dma_buf.c                    |  42 ++++---
 drivers/gpu/drm/xe/xe_guc_pc.c                     |  38 +++---
 drivers/gpu/drm/xe/xe_guc_submit.c                 |  64 +++++++---
 drivers/gpu/drm/xe/xe_hw_engine_group.c            |   4 +-
 drivers/gpu/drm/xe/xe_pm.c                         |   6 +-
 drivers/gpu/drm/xe/xe_pt.c                         |  17 ++-
 drivers/gpu/drm/xe/xe_svm.c                        |   5 +-
 drivers/gpu/drm/xe/xe_sync.c                       |   2 +-
 drivers/gpu/drm/xe/xe_vm.c                         |  89 +++++++++++---
 drivers/gpu/drm/xe/xe_vm.h                         |   6 +-
 drivers/gpu/drm/xe/xe_vm_types.h                   |  15 ++-
 30 files changed, 524 insertions(+), 119 deletions(-)
