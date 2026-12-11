Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA5D3606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 22:31:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pQrqhAjT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4FDF810E3E9;
	Fri, 11 Dec 2026 22:31:07 +0000 (UTC)
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com
 [209.85.222.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F418910E3E9
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 22:31:00 +0000 (UTC)
Received: by mail-qk1-f179.google.com with SMTP id
 af79cd13be357-949664ee41cso159223785a.3
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 14:31:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797028260; cv=none;
 d=google.com; s=arc-20260327;
 b=HfpYC+zQm9iZzTnG12xn12rI/lzRUgzkWRqRGkwE8D856WOl803gywqxQgSgnFvPdr
 seXEOHtWwWZem1KJPEhyXdS1ckGzEvWgblEiW99nkeviQj9ZAc7H6r9+tSScuqYCe5gR
 eUVARHBtxHfoTnNNlkLLKmpIDwsM9YNizak00p+lqkpeREZ7oNp6TcT2w3ZajzA89aXy
 3Oc9dHbcnz+Z+2sg3ZoZlAoetqmG3fty8mDUz6hqv5wRb2SpI3CcWEGCcCXEpazr6OJf
 xU0p5grBmYCFfICIrJSapVvMIU/mApBQHj9G/f0UPo+ub74cS8dmu6wVcDxew6d4Tau0
 lg6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :mime-version:dkim-signature;
 bh=v7DHEKxt12xSW7qoNKpzgwxc5iZBNgKixa3elqe9t1M=;
 fh=HQwGS/tgfrjuEQ8NZOhWLiLZo088fJVbEezIgNGsHOo=;
 b=R0o8vhI8oCY1zQRpD2CyDcsO18rrAjiz+iPHc3gwq2d5kfE//CgVvFlyNXlpVouy3R
 iK3xlm8s/K2pz8BQW3jScdi9JNIwxUc0kgiJ6q8MU8LhljGQwubFREgNgorYoaKjkpv3
 6PkEUvVa4eSB6b0RJKnLGMvQYotkkCA+wAud2tk+mdq9LpeZ3U4aSk3P+DopSGR89ShI
 PFIXiu1aXVZzYNpjzglXQCYRPZBRiyiYTU/KC84j1VrodYyIvJtuISjZA2hNRq9FEuuo
 i1ZTPRE6rSrb3PjZPoFHTQW6aSBPgBQkn48c61bTRQTQ1FE5p15t0xZKYhISn3P2XJxK
 c/4A==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797028260; x=1797633060; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=v7DHEKxt12xSW7qoNKpzgwxc5iZBNgKixa3elqe9t1M=;
 b=pQrqhAjTn2QHC6m4AJJpwaDSZBJzx1V/bcXI67gQPRCWoO4rwqSctUGFoLzsCDR7Gf
 vb6+kod6gOJ8tVTnFUF76g206CE0vCu7uT9S2VQeIsyv1lnDeJIzdv00iUq3wVgp75VO
 WNbbpCLsDLNvp64oP/r2SaoPdQ1RzKTLmiLQTP4C+f1WDdsIEmaPfz6X+y/a84EBdCr5
 q+vVxdMmarXQiD6GUWeKJfY21JU9nnK4DPeUVncAge8Cpggn1/ugXSvA4/Zuvt0LHKiS
 mj89NZmR3RfFMkjDeuW24pNeJ/+SKUrtdp5JJF5Yd4is2gssOaKE6z4FebLn5BIHNvVX
 D+FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797028260; x=1797633060;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=v7DHEKxt12xSW7qoNKpzgwxc5iZBNgKixa3elqe9t1M=;
 b=hPDI5VfcGQ1QndYg1wcCoCAac1btueK3ey8ET96NFu8byaQVacVAngvnqwc4dzgUka
 ot6JoCCm5FWqW6ZrG8zKbV+zQbWs3s3LDLY+Ggs/+49JAp0eIXV5VaJLK1dnmrs4n+I/
 J5aTKMaz18hy9hgmDJJZyA4UYfxXF8Ra3n4z51onKKrqBpVKBygxt/aix1521Y1y14K/
 RLzImZ5lkzZaploHUoWyib9+8ffrrb6SdC2hEeK+nyt7WKdm/ghO8RZ1z/IXS+jZE0av
 UqWQ5ES0EV6+A+NB+rk1fRSc6NK0gk8JBy3s+cHb2iPtev6hawEcZVnpFUHGmZ1eBsQk
 +CXA==
X-Gm-Message-State: APuU4Z8fuItxBdoe5j0aLKA/dBoXIN0m7/dkj3JCcSvexhZXVCcYsqNs
 IRHP+LqNWmNGz0QkX13kNR803pfL+VDpuVYnRxRurlA9FTFnz8XaVX6/1iS3eW072Knx82kQhjn
 e8gIL5IXaljYEx1g1vsuack3Xxzzcatc=
X-Gm-Gg: AZFdTZdlj1LDJJZgkOXsycWggAInAetsV9cPHS0uwowUNJ6ChFkgK+sv5+qE/80mudr
 NyQugrGWOUrkWuL9vadqeHD7tqgQ8Ji1tyQOjFOlj2y8Nm6m41/eSIvib2bNlgPztPNzfH461vm
 QYj9y8705Dj969QYMH/eZKe2x8jw3CQtEGTgWUwjwVYIuFQqJCr5If153yBdEle4fkWDbyFpeRh
 DcwZ+pQIqkmXl7gw4qlAjqYlt+JLyd8pjWBXYGP2cmyqOoh8rtsqbfFtDc6ZQEEcELiPlcrRVuz
 JKeeBgt+tsXluYDFb2iCD7ROuwaFRuQDJdzAxkKZEwSxb/4dwCmn6L8T8WWQN3qx4qnN3GxHpXx
 ojLMWZWlzKY9xvd6Qxn4swoqv2sbks7POcXhERGrNZ2S5vtV3m3mtBjKHX2pT2gPS4NfryWih5L
 vTDS161/Eo53W1LoID5NAaxp4Teh/32z6SAiwfupmFQCw=
X-Received: by 2002:a05:620a:4624:b0:949:76ed:591f with SMTP id
 af79cd13be357-94ae6aa7f9cmr579085885a.8.1797028259624; Fri, 11 Dec 2026
 14:30:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Dave Airlie <airlied@gmail.com>
Date: Sat, 12 Dec 2026 08:30:47 +1000
X-Gm-Features: Aa3M54oIvTo3bNDBHwOkAbZZ4n02U9VCkC-UIX72JjUjfQnFhdMbwQb3zrbBiHg
Message-ID: <CAPM=9tx4sHob9bXoguoALmxSCP9qAeMQbRwpcd_KZsf0MVXdOw@mail.gmail.com>
Subject: [git pull] drm fixes for 7.4-rc7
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Linus,

Weekly fixes, usual i915/xe and amdgpu leading the way, and a bunch of
small fixes across the others, I suppose this is calming down in the
current way of things,

Regards,
Dave.

drm-fixes-2026-12-12:
drm-fixes for 7.4-rc7

core:
- atomic: Reject colorop updates in async flips

i915:
- Fix GitLab #16984: Kernel deadlock during PMU use
- Fix GitLab #15671: Black screen during plymouth
- Fix panel flickering on some panels with Panel Replay
- Guard GuC code against rogue firmware
- Guard PXP component access against rmmod
- Refresh global display state after non-atomic sanitization

xe:
- Delay preempt fence retries during VF migration recovery
- Don't send the multi-queue disable KLV to the media GT
- PM fixes

amdgpu:
- UserQ fix
- Runtime PM fix
- Suspend fixes
- ACP error path cleanup fix
- Cursor fix
- UALink fixes
- PCI slot reset fix
- GPUVM fix
- Hibernation fix

amdkfd:
- CRIU fix
- SVM fixes
- PTL fixes
- Event lifetime fixes

etnaviv:
- Handle scheduler entity errors
- Reset core during PM

meson:
- Limit regmap range to available registers

msm:
- Handle scheduler errors

nouveau:
- Do not unmask hardware interrupts while unarmed
- Replace incorrect divisions
- Resolve Kconfig dependencies

stm:
- Add plane blend-mode property
- Select REGMAP_MMIO

verisilicon:
- Fix plane atomic-state handling
The following changes since commit 292ac9b693fa0ccb541abb54c60a8507507ce364=
:

  Linux 7.4-rc6 (2026-12-06 14:33:56 -0800)

are available in the Git repository at:

  https://gitlab.freedesktop.org/drm/kernel.git tags/drm-fixes-2026-12-12

for you to fetch changes up to 4f7ab90b08577a26e6b31ba4e1786b3afd7bb81c:

  Merge tag 'drm-misc-fixes-2026-12-11' of
https://gitlab.freedesktop.org/drm/misc/kernel into drm-fixes
(2026-12-12 08:09:17 +1000)

----------------------------------------------------------------
drm-fixes for 7.4-rc7

core:
- atomic: Reject colorop updates in async flips

i915:
- Fix GitLab #16984: Kernel deadlock during PMU use
- Fix GitLab #15671: Black screen during plymouth
- Fix panel flickering on some panels with Panel Replay
- Guard GuC code against rogue firmware
- Guard PXP component access against rmmod
- Refresh global display state after non-atomic sanitization

xe:
- Delay preempt fence retries during VF migration recovery
- Don't send the multi-queue disable KLV to the media GT
- PM fixes

amdgpu:
- UserQ fix
- Runtime PM fix
- Suspend fixes
- ACP error path cleanup fix
- Cursor fix
- UALink fixes
- PCI slot reset fix
- GPUVM fix
- Hibernation fix

amdkfd:
- CRIU fix
- SVM fixes
- PTL fixes
- Event lifetime fixes

etnaviv:
- Handle scheduler entity errors
- Reset core during PM

meson:
- Limit regmap range to available registers

msm:
- Handle scheduler errors

nouveau:
- Do not unmask hardware interrupts while unarmed
- Replace incorrect divisions
- Resolve Kconfig dependencies

stm:
- Add plane blend-mode property
- Select REGMAP_MMIO

verisilicon:
- Fix plane atomic-state handling

----------------------------------------------------------------
Armin Wolf (1):
      drm/nouveau: Fix Kconfig issue with CONFIG_ACPI_WMI

Beomseok Kim (1):
      drm/nouveau: Clear fence channel in no-signaling path

Changyul Lee (1):
      drm/amdkfd: lock event_mutex while counting events for CRIU

Christian K=C3=B6nig (1):
      drm/amdgpu: switch vm->tlb_seq to dma_fence_chain handling v4

Claudio Forain (1):
      drm/amd/display: Disallow idle on cursor update during ISM hysteresis

Daniele Ceraolo Spurio (2):
      drm/i915/pxp: access the component data under lock when sending
IO messages
      drm/i915/pxp: access the component data under lock when sending
stream messages

Dario Binacchi (1):
      drm/stm: ltdc: create blend mode property

Dave Airlie (4):
      Merge tag 'drm-intel-fixes-2026-12-10' of
https://gitlab.freedesktop.org/drm/i915/kernel into drm-fixes
      Merge tag 'drm-xe-fixes-2026-12-10' of
https://gitlab.freedesktop.org/drm/xe/kernel into drm-fixes
      Merge tag 'amd-drm-fixes-7.4-2026-12-10' of
https://gitlab.freedesktop.org/drm/amdgpu/kernel into drm-fixes
      Merge tag 'drm-misc-fixes-2026-12-11' of
https://gitlab.freedesktop.org/drm/misc/kernel into drm-fixes

Dmitriy Chumachenko (1):
      drm/amd/display: guard NULL secondary pipe in dcn_validate_bandwidth(=
)

Felix Kuehling (1):
      drm/amdkfd: Check ownership of device pages for DMA mapping

Fr=C3=A9d=C3=A9ric Mah=C3=A9 (1):
      drm/nouveau/disp/nv50-: don't divide by zero when the DP link is
not trained

Guangshuo Li (1):
      drm/amdgpu: Fix potential stale ACP domain on initialization failure

Hanson Wang (1):
      drm/i915/display: Refresh global state after non-atomic sanitization

Icenowy Zheng (4):
      drm/verisilicon: disable the output before enabling it
      drm/verisilicon: nuke planes' atomic_enable hooks
      drm/verisilicon: check old state CRTC in plane atomic_disable
      drm/verisilicon: nuke planes' atomic_disable hooks

Jerome Brunet (1):
      drm/etnaviv: hold the core in reset while runtime suspended

Joey Lu (1):
      drm/verisilicon: fix DC8200 primary plane disable clearing FB_EN

Kevin Wang (1):
      drm/amdgpu: preserve userqueue WPTR BO relative offset

Lee Shawn C (1):
      drm/i915/alpm: Fix tCDS multiplier in AUX-less wake time

Logatharshan Thothiralingam (1):
      drm/amdgpu: wait for queued user submissions at suspend

Lud=C4=9Bk Habarta (1):
      drm/nouveau: fix 64-bit divisor truncation in DP SST calculation

Lyude Paul (2):
      Revert "drm/nouveau/intr: do not unmask hardware interrupts while una=
rmed"
      drm/nouveau: Update my email in MAINTAINERS

Mario Limonciello (2):
      drm/amd: Apply the suspend state guard to dGPUs
      drm/amdgpu: run prepare-phase eviction for hibernation on APUs

Melissa Wen (1):
      drm/atomic: reject colorop property changes in async flips

Mukul Joshi (2):
      drm/amdgpu: allow sparse UALink accelerator IDs in pPod validation
      drm/amdgpu: reject errored peers in UALink local vPod integrity check

Pengpeng Hou (1):
      drm/stm: select REGMAP_MMIO

Perry Yuan (2):
      drm/amdgpu: keep PTL disable requests across GPU reset and resume
      drm/amdkfd: Fix leaked PTL disable request on process exit

Piotr Pi=C3=B3rkowski (1):
      drm/xe/guc: Don't send the multi-queue disable KLV to the media GT

Pufan Jin (1):
      drm/nouveau/intr: do not unmask hardware interrupts while unarmed

Risto Pajula (1):
      drm/nouveau/fifo: use global nonstall event on legacy FIFO

Shahyan Soltani (1):
      Revert "drm/amdgpu: get rid of amdgpu_drm_ioctl"

Suraj Kandpal (1):
      drm/i915/backlight: Convert GOP PWM level to nits for VESA luminance

Thadeu Lima de Souza Cascardo (1):
      drm/amdgpu: pass job id as part of amdgpu_vm_update_params

Tomasz Lis (1):
      drm/xe: Delay preempt fence retries during VF migration recovery

Tvrtko Ursulin (3):
      drm/msm: Check drm_sched_entity_init() return value
      drm/etnaviv: Release context id on failure
      drm/etnaviv: Check drm_sched_entity_init() return value

Umesh Nerlige Ramappa (4):
      drm/i915/guc: Use a delayed wakeref put in guc_engine_busyness()
      drm/i915/pmu: Use a delayed wakeref put in get_rc6()
      drm/i915/guc: Range check GuC-provided engine class and instance
      drm/i915/guc: Reject unsolicited deregister-done G2H

Vinod Govindapillai (2):
      drm/xe/pm: update pme flag on GT C6 state poll failure on runtime sus=
pend
      drm/xe/pm: update the platforms supported for PM PME

Yaohan Li (1):
      drm/amdkfd: invalidate destroyed events and track all active waiters

Yifan Zhang (1):
      drm/amdgpu: skip PCI slot reset and resume if the device was not prep=
ared

Zhu Lingshan (1):
      drm/amdkfd: don't give a GPU access to SVM ranges when no VM

Zinan Zhou (1):
      drm/meson: constrain the DW-HDMI regmap range

 MAINTAINERS                                        |   2 +-
 drivers/gpu/drm/amd/amdgpu/Makefile                |   1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu.h                |   5 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_acp.c            |   6 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c         |  53 +++++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c            |  55 ++++--
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.h            |   6 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_ioc32.c          |  45 +++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c         |  32 +++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c          |   2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h          |   2 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c             | 186 +++++++++++------=
----
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h             |  32 +---
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm_cpu.c         |  10 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm_internal.h    |   7 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c          |   4 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm_sdma.c        |  15 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm_tlb_fence.c   |   2 +-
 drivers/gpu/drm/amd/amdgpu/gfx_v9_4_3.c            |   6 +-
 drivers/gpu/drm/amd/amdgpu/mes_userqueue.c         |   4 +-
 drivers/gpu/drm/amd/amdkfd/kfd_chardev.c           |  18 +-
 drivers/gpu/drm/amd/amdkfd/kfd_events.c            | 122 +++++++++-----
 drivers/gpu/drm/amd/amdkfd/kfd_events.h            |   6 +-
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h              |   3 +-
 drivers/gpu/drm/amd/amdkfd/kfd_process.c           |   2 +-
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c               |  41 ++++-
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c  |  17 ++
 .../display/amdgpu_dm/tests/amdgpu_dm_ism_test.c   | 110 ++++++++++++
 .../gpu/drm/amd/display/dc/dml/calcs/dcn_calcs.c   |   6 +-
 drivers/gpu/drm/drm_atomic_uapi.c                  |   8 +
 drivers/gpu/drm/etnaviv/etnaviv_drv.c              |  26 ++-
 drivers/gpu/drm/etnaviv/etnaviv_gpu.c              |  15 +-
 drivers/gpu/drm/i915/display/intel_alpm.c          |   4 +-
 .../gpu/drm/i915/display/intel_dp_aux_backlight.c  |  23 ++-
 drivers/gpu/drm/i915/display/intel_initial_plane.c |   4 +
 drivers/gpu/drm/i915/display/intel_modeset_setup.c |  24 ++-
 drivers/gpu/drm/i915/display/intel_modeset_setup.h |   1 +
 drivers/gpu/drm/i915/gt/intel_gt_pm.h              |  24 +++
 drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c  |  31 +++-
 drivers/gpu/drm/i915/i915_pmu.c                    |  11 +-
 drivers/gpu/drm/i915/pxp/intel_pxp_tee.c           |   7 +-
 drivers/gpu/drm/meson/meson_dw_hdmi.c              |   4 +-
 drivers/gpu/drm/msm/msm_submitqueue.c              |   9 +-
 drivers/gpu/drm/nouveau/Kconfig                    |   2 +-
 drivers/gpu/drm/nouveau/dispnv50/disp.c            |   2 +-
 drivers/gpu/drm/nouveau/nouveau_fence.c            |   1 +
 drivers/gpu/drm/nouveau/nvkm/core/intr.c           |   5 +-
 drivers/gpu/drm/nouveau/nvkm/engine/disp/nv50.c    |  10 ++
 drivers/gpu/drm/nouveau/nvkm/engine/fifo/uchan.c   |   3 +-
 drivers/gpu/drm/stm/Kconfig                        |   1 +
 drivers/gpu/drm/stm/ltdc.c                         |   1 +
 drivers/gpu/drm/verisilicon/vs_bridge.c            |   8 +
 drivers/gpu/drm/verisilicon/vs_cursor_plane.c      |  42 ++---
 drivers/gpu/drm/verisilicon/vs_primary_plane.c     |  50 +++---
 drivers/gpu/drm/xe/xe_device_types.h               |   2 +
 drivers/gpu/drm/xe/xe_guc_ads.c                    |   5 +-
 drivers/gpu/drm/xe/xe_pci.c                        |  28 +++-
 drivers/gpu/drm/xe/xe_pci_types.h                  |   1 +
 drivers/gpu/drm/xe/xe_pm.c                         |   4 +-
 drivers/gpu/drm/xe/xe_preempt_fence.c              |  19 ++-
 drivers/gpu/drm/xe/xe_preempt_fence_types.h        |   4 +-
 61 files changed, 842 insertions(+), 337 deletions(-)
 create mode 100644 drivers/gpu/drm/amd/amdgpu/amdgpu_ioc32.c
