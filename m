Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BD24606A31D
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 23:06:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ev7UPmCu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7B87C10F0D4;
	Sat, 12 Dec 2026 23:06:40 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 06D2810EA19;
 Sat, 12 Dec 2026 23:06:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797116794; x=1828652794;
 h=message-id:date:mime-version:from:to:cc:subject:
 content-transfer-encoding;
 bh=BzGN/U3+sEZ9u8Ma9lD+XV6EQeg/wIQSt15z0c1+/HU=;
 b=ev7UPmCu+rYkXFVu/HNLwnJXLZf9RzwR6qbAzyQ+OcelgiMcTnrwsLb+
 39pEjjduS5AL0YrWHoCKy9VCXf2xsJr/SryLxibBPKN2IB20PIxCTxUmc
 ml2O2VPsy7OXZRw3Va01OUyc2TWLL0YkYEfbifOuZ6pjWkLTtm2rf9xDF
 WrowLbmv33RU+qUBF/s6aRIr441q0OatY/l8OwYhClTd22eXVaGDHgXWc
 lTJQRCilU43vVXisRKw48vTWuh5SSiUnG0IQXh1Sn20jBZmV5jjaeWdhz
 efAYeh1OWZW9HnByyYihe8GX+VybJuUFHxlvKhxZj1t7vSjtiiygo2Ag/ g==;
X-CSE-ConnectionGUID: Hodpvo3gSjeBv16p/Br2SQ==
X-CSE-MsgGUID: caO2CvngQSCznc4kTbECrw==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="6088691"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="6088691"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 12 Dec 2026 15:06:34 -0800
X-CSE-ConnectionGUID: UoLRzNWMQZOSEcQt78u8GQ==
X-CSE-MsgGUID: JYY9mv8/TYyQgB+uzI86gA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="16150214"
Received: from kniemiec-mobl1.ger.corp.intel.com (HELO [10.245.245.84])
 ([10.245.245.84])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 12 Dec 2026 15:06:29 -0800
Message-ID: <1f78dabf-590c-4a71-9739-ef5ec4ce613f@linux.intel.com>
Date: Sun, 13 Dec 2026 00:08:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
To: Simona Vetter <simona.vetter@ffwll.ch>, Dave Airlie <airlied@gmail.com>
Cc: dim-tools@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 Oded Gabbay <ogabbay@kernel.org>,
 =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Matthew Brost <matthew.brost@intel.com>, Maxime Ripard <mripard@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, Tvrtko Ursulin
 <tursulin@ursulin.net>, Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Jani Nikula <jani.nikula@linux.intel.com>
Subject: [PULL] drm-misc-next
Content-Language: en-US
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dave, Sima,

A bit late, my apologies!

Kind regards,
~ Maarten Lankhorst

drm-misc-next-2026-12-12:
drm-misc-next for v7.5:

UAPI Changes:
- Document VKMS configfs abi.

Cross-subsystem Changes:
- Update Sumit Semwal's email address.

Core Changes:
- Add helper to get plane type name.
- Handle underflow/overflow in drm/rect better.

Driver Changes:
- Assorted fixes and updates to vc4, gud, nouveau, bridge/tc358762,
  tegra, simple-panel, accel/ivpu, panthor, panfrost,
  bridge/ti-sn65dsi86, bridge/parade-ps8640, vkms, meson, accel/qaic,
  imagination.
- Reorder edp panels, and add SEC LTL101DL02-002.
- Optimize vkms LUT handling to pass a CI test that used to timeout.
- Add support for GV11B devices to nouveau, and tegra fixes.
- Remove V3D 3.3 and 4.1 support from v3d and remove BCM7268 and BCM7278
  support as well.
The following changes since commit 92722c4470ba3407aceacbe7ef1a489ae72477d7:

  drm/etnaviv: Add HWDB entry for VIPPico v3 (2026-12-04 10:24:46 +0100)

are available in the Git repository at:

  https://gitlab.freedesktop.org/drm/misc/kernel.git tags/drm-misc-next-2026-12-12

for you to fetch changes up to a2ed11ba63f14b369c5d52b524e83a796338218f:

  dt-bindings: gpu: v3d: Remove BCM7268 and BCM7278 (2026-12-11 11:36:28 -0300)

----------------------------------------------------------------
drm-misc-next for v7.5:

UAPI Changes:
- Document VKMS configfs abi.

Cross-subsystem Changes:
- Update Sumit Semwal's email address.

Core Changes:
- Add helper to get plane type name.
- Handle underflow/overflow in drm/rect better.

Driver Changes:
- Assorted fixes and updates to vc4, gud, nouveau, bridge/tc358762,
  tegra, simple-panel, accel/ivpu, panthor, panfrost,
  bridge/ti-sn65dsi86, bridge/parade-ps8640, vkms, meson, accel/qaic,
  imagination.
- Reorder edp panels, and add SEC LTL101DL02-002.
- Optimize vkms LUT handling to pass a CI test that used to timeout.
- Add support for GV11B devices to nouveau, and tegra fixes.
- Remove V3D 3.3 and 4.1 support from v3d and remove BCM7268 and BCM7278
  support as well.

----------------------------------------------------------------
Alexandre Marquet (2):
      drm/panel-edp: put panel delays in lexical order
      drm/panel-edp: Add SEC LTL101DL02-002 panel

Guangshuo Li (3):
      drm/tegra: gr2d: fix autosuspend cleanup during teardown
      drm/tegra: gr3d: fix autosuspend cleanup during teardown
      drm/tegra: nvdec: fix autosuspend cleanup during teardown

Guillaume La Roque (11):
      drm/meson: honor framebuffer offsets for the primary plane
      drm/meson: isolate primary plane scaler setup
      drm/meson: keep RGB scanout state per OSD
      drm/meson: parameterize the G12A OSD color matrix setup
      drm/meson: handle primary plane zpos allocation failure
      drm/meson: select RGB plane registers by OSD index
      drm/meson: serialize OSD state updates with the IRQ
      drm/meson: publish pending plane updates with the flip event
      drm/meson: release canvas slots after stopping scanout
      drm/rect: avoid overflow when clipping distant rectangles
      drm/meson: add a linear RGB overlay on G12A OSD2

Haoming Gao (1):
      drm/panthor: Fix overflow in fdinfo engine time conversion

Haoxiang Li (1):
      accel/qaic: Free the DBC buffer on management transfer errors

Hemanth Selam (1):
      drm: fix typos in comments

Ian Rogers (3):
      drm/nouveau: Handle NVIF_CONN_TV in nouveau_connector_create()
      drm/nouveau: Fix error cleanup in nouveau_connector_create() default case
      drm/nouveau/kms: Initialize primary_crc for RG CRC capture on GB20x

Igor Velkov (1):
      drm/panfrost: Enable GPU_PM_RT for RK3399

Jiawen Liu (1):
      drm/bridge: ti-sn65dsi86: fail PWM probe if runtime PM setup fails

Jonathan Fouquart (1):
      drm/nouveau/fb/ramnv50: Fixed DDR2 reclocking on NV50 architectures

Jozef Wludzik (3):
      accel/ivpu: Avoid taking the context lock when unmapping pages
      accel/ivpu: Separate VA allocator locking from page-table locking
      accel/ivpu: Shorten bo_list_lock hold time in BO free

Karl Mehltretter (1):
      drm/imagination: Fix PowerVR UAPI constant references in kernel-doc

Karthik Sarvan (2):
      drm/vkms: Add DRM_FORMAT_XBGR8888 support to writeback
      drm/vkms: Set preferred_depth to 24 for XRGB8888 default

Louis Chauvet (7):
      Documentation: ABI: vkms: Add current VKMS ABI documentation
      drm/vkms: Reset config->dev when the device creation fails
      drm/vkms: Add error handling in plane config creation
      drm/vkms: Simplify plane_release code
      drm/vkms: Explicitly display plane type
      drm/vkms: Use enabled/disabled instead of 1/0 for debug
      drm/drm_mode_config: Add helper to get plane type name

Maíra Canal (3):
      drm/vc4: Use delayed_work for the BO cache timeout
      drm/v3d: Remove V3D 3.3 and 4.1 support
      dt-bindings: gpu: v3d: Remove BCM7268 and BCM7278

Mikko Perttunen (16):
      drm/nouveau/fault: Mask off instance aperture bits in GV100 fault-buffer entries
      drm/nouveau: Add helpers for getting memory target's aperture
      drm/nouveau: Supply aperture to FECS context methods
      drm/nouveau: Allocate Volta USERD in host memory on VRAM-less GPUs
      drm/nouveau/mmu: Set cpu_coherent flag at runtime for Tegra
      drm/nouveau/instmem: Use the coherent aperture for DMA-coherent Tegra allocations
      drm/nouveau: Use coherent firmware mappings on coherent Tegra devices
      drm/nouveau/fifo: Allow coherent host pages for USERD
      drm/nouveau/bar: Add a GPU-only BAR2 address space for GV11B
      drm/nouveau/fifo: Map Volta copy-engine method buffers in GPU-only BAR2
      drm/nouveau/fault: Support physical addresses for GV100 fault buffers
      drm/nouveau: Add GV11B chipset/MMU/devfreq configuration data
      drm/nouveau: Add ACR loader and PMU firmware boot on GV11B
      drm/nouveau/gr: Wait for FECS watchdog timeout init completion
      drm/nouveau: Add GR firmware and context support for GV11B
      drm/nouveau/tegra: Separate DMA mask width from the IOMMU address bit

Oarora Etimis (5):
      drm/vkms: init vblank after modeset
      drm/vkms: use the gamma LUT of the state being composed
      drm/vkms: precompute the gamma LUT for every channel value
      drm/vkms: add a KUnit test for the precomputed LUT table
      drm/ci: drop the kms_plane pixel-format xfails for vkms

Pengpeng Hou (1):
      drm/bridge: parade-ps8640: select REGMAP_I2C

Ruben Wauters (1):
      drm/gud: move format init from gud_probe()

Sumit Semwal (2):
      mailmap: Update Sumit Semwal's email address
      MAINTAINERS: Update Sumit Semwal's email address and cleanup

Thierry Reding (2):
      drm/nouveau: Program aperture field where necessary
      drm/nouveau/fault: Widen engine field

Tomi Valkeinen (13):
      drm/bridge: tc358762: Clean up register defines
      drm/bridge: tc358762: Improve SYSCTRL register defines
      drm/bridge: tc358762: Improve LCDCTRL defines
      drm/bridge: tc358762: Configure SYSCTRL first
      drm/bridge: tc358762: Drop SPICMR write
      drm/bridge: tc358762: Improve DPI enable handling
      drm/bridge: tc358762: Update comment about the number of lanes
      drm/bridge: tc358762: Support VTG
      drm/bridge: tc358762: Fix sync polarities
      drm/bridge: tc358762: Move tc358762_init() into tc358762_enable()
      drm/bridge: tc358762: Drop drm_bridge_funcs.mode_set
      drm/bridge: tc358762: Set DE_POL and DCLK_POL properly
      drm/panel-simple: Fix powertip,ph800480t013-idf02 timings

 .mailmap                                           |   3 +-
 Documentation/ABI/testing/configfs-vkms            | 123 ++++++
 .../devicetree/bindings/gpu/brcm,bcm-v3d.yaml      |  87 ++---
 MAINTAINERS                                        |   6 +-
 drivers/accel/ivpu/ivpu_gem.c                      |   5 +-
 drivers/accel/ivpu/ivpu_mmu_context.c              |  22 +-
 drivers/accel/ivpu/ivpu_mmu_context.h              |   5 +-
 drivers/accel/qaic/qaic_control.c                  |   2 +
 drivers/gpu/drm/bridge/Kconfig                     |   1 +
 drivers/gpu/drm/bridge/tc358762.c                  | 209 +++++++----
 drivers/gpu/drm/bridge/ti-sn65dsi86.c              |   5 +-
 drivers/gpu/drm/ci/xfails/vkms-none-fails.txt      |   2 -
 drivers/gpu/drm/drm_gem_framebuffer_helper.c       | 116 +++---
 drivers/gpu/drm/drm_mode_config.c                  |  16 +
 drivers/gpu/drm/drm_rect.c                         |  19 +-
 drivers/gpu/drm/gud/gud_drv.c                      | 186 +++++----
 drivers/gpu/drm/meson/meson_crtc.c                 | 208 ++++++++---
 drivers/gpu/drm/meson/meson_drv.c                  | 138 ++++++-
 drivers/gpu/drm/meson/meson_drv.h                  |  46 ++-
 drivers/gpu/drm/meson/meson_encoder_cvbs.c         |   3 +
 drivers/gpu/drm/meson/meson_encoder_dsi.c          |   2 +
 drivers/gpu/drm/meson/meson_osd_afbcd.c            |  36 +-
 drivers/gpu/drm/meson/meson_overlay.c              |   5 +-
 drivers/gpu/drm/meson/meson_plane.c                | 416 +++++++++++++--------
 drivers/gpu/drm/meson/meson_plane.h                |   2 +-
 drivers/gpu/drm/meson/meson_registers.h            |   5 +
 drivers/gpu/drm/meson/meson_viu.c                  |  57 ++-
 drivers/gpu/drm/meson/meson_vpp.c                  |   3 +-
 drivers/gpu/drm/nouveau/dispnv50/crcca7d.c         |   1 +
 drivers/gpu/drm/nouveau/include/nvkm/core/device.h |   2 +-
 drivers/gpu/drm/nouveau/include/nvkm/core/memory.h |   6 +
 drivers/gpu/drm/nouveau/include/nvkm/core/tegra.h  |   1 +
 drivers/gpu/drm/nouveau/include/nvkm/engine/gr.h   |   1 +
 drivers/gpu/drm/nouveau/include/nvkm/subdev/acr.h  |   1 +
 drivers/gpu/drm/nouveau/include/nvkm/subdev/bar.h  |   1 +
 .../gpu/drm/nouveau/include/nvkm/subdev/fault.h    |   2 +-
 drivers/gpu/drm/nouveau/include/nvkm/subdev/mmu.h  |   1 +
 drivers/gpu/drm/nouveau/include/nvkm/subdev/pmu.h  |   1 +
 drivers/gpu/drm/nouveau/nouveau_chan.c             |   4 +-
 drivers/gpu/drm/nouveau/nouveau_connector.c        |   5 +-
 drivers/gpu/drm/nouveau/nouveau_platform.c         |   3 +
 drivers/gpu/drm/nouveau/nvkm/core/firmware.c       |   4 +-
 drivers/gpu/drm/nouveau/nvkm/core/memory.c         |  25 ++
 drivers/gpu/drm/nouveau/nvkm/engine/device/base.c  |  28 +-
 drivers/gpu/drm/nouveau/nvkm/engine/device/pci.c   |   2 +-
 drivers/gpu/drm/nouveau/nvkm/engine/device/tegra.c |  11 +-
 drivers/gpu/drm/nouveau/nvkm/engine/fifo/cgrp.c    |   4 +
 drivers/gpu/drm/nouveau/nvkm/engine/fifo/cgrp.h    |   1 +
 drivers/gpu/drm/nouveau/nvkm/engine/fifo/gf100.c   |   8 +-
 drivers/gpu/drm/nouveau/nvkm/engine/fifo/gk104.c   |  15 +-
 drivers/gpu/drm/nouveau/nvkm/engine/fifo/gv100.c   |  28 +-
 drivers/gpu/drm/nouveau/nvkm/engine/gr/Kbuild      |   1 +
 drivers/gpu/drm/nouveau/nvkm/engine/gr/ctxgf100.c  |   5 +-
 drivers/gpu/drm/nouveau/nvkm/engine/gr/ctxgf100.h  |   1 +
 drivers/gpu/drm/nouveau/nvkm/engine/gr/ctxgv100.c  |   2 +-
 drivers/gpu/drm/nouveau/nvkm/engine/gr/gf100.c     |  15 +-
 drivers/gpu/drm/nouveau/nvkm/engine/gr/gf100.h     |   1 +
 drivers/gpu/drm/nouveau/nvkm/engine/gr/gv11b.c     | 113 ++++++
 drivers/gpu/drm/nouveau/nvkm/falcon/gm200.c        |  11 +-
 drivers/gpu/drm/nouveau/nvkm/subdev/acr/Kbuild     |   1 +
 drivers/gpu/drm/nouveau/nvkm/subdev/acr/gp102.c    |  11 +-
 drivers/gpu/drm/nouveau/nvkm/subdev/acr/gv11b.c    |  71 ++++
 drivers/gpu/drm/nouveau/nvkm/subdev/acr/priv.h     |   1 +
 drivers/gpu/drm/nouveau/nvkm/subdev/bar/gf100.c    |  15 +-
 drivers/gpu/drm/nouveau/nvkm/subdev/bar/gf100.h    |   2 +
 drivers/gpu/drm/nouveau/nvkm/subdev/bar/gm107.c    |   2 +-
 drivers/gpu/drm/nouveau/nvkm/subdev/bar/gm20b.c    |  28 ++
 drivers/gpu/drm/nouveau/nvkm/subdev/bar/priv.h     |   1 +
 .../drm/nouveau/nvkm/subdev/clk/gk20a_devfreq.c    |  12 +-
 drivers/gpu/drm/nouveau/nvkm/subdev/fault/base.c   |   1 -
 drivers/gpu/drm/nouveau/nvkm/subdev/fault/gv100.c  |  19 +-
 drivers/gpu/drm/nouveau/nvkm/subdev/fb/ramnv50.c   |   3 +
 .../gpu/drm/nouveau/nvkm/subdev/instmem/gk20a.c    |  17 +-
 drivers/gpu/drm/nouveau/nvkm/subdev/mmu/base.c     |   3 +-
 drivers/gpu/drm/nouveau/nvkm/subdev/mmu/gv100.c    |  17 +
 drivers/gpu/drm/nouveau/nvkm/subdev/mmu/mem.c      |  63 ++++
 drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmmgf100.c |  35 +-
 drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmmnv50.c  |  42 +--
 drivers/gpu/drm/nouveau/nvkm/subdev/pmu/Kbuild     |   1 +
 drivers/gpu/drm/nouveau/nvkm/subdev/pmu/gm20b.c    |   6 +-
 drivers/gpu/drm/nouveau/nvkm/subdev/pmu/gp10b.c    |   3 +-
 drivers/gpu/drm/nouveau/nvkm/subdev/pmu/gv11b.c    | 185 +++++++++
 drivers/gpu/drm/nouveau/nvkm/subdev/pmu/priv.h     |   5 +
 drivers/gpu/drm/panel/panel-edp.c                  | 204 +++++-----
 drivers/gpu/drm/panel/panel-simple.c               |  14 +-
 drivers/gpu/drm/panfrost/panfrost_drv.c            |   1 +
 drivers/gpu/drm/panthor/panthor_drv.c              |   5 +-
 drivers/gpu/drm/tegra/gr2d.c                       |   1 +
 drivers/gpu/drm/tegra/gr3d.c                       |   1 +
 drivers/gpu/drm/tegra/hdmi.c                       |   2 +-
 drivers/gpu/drm/tegra/nvdec.c                      |   1 +
 drivers/gpu/drm/tests/drm_rect_test.c              |  29 ++
 drivers/gpu/drm/v3d/Kconfig                        |   6 +-
 drivers/gpu/drm/v3d/v3d_debugfs.c                  | 150 +++-----
 drivers/gpu/drm/v3d/v3d_drv.c                      |  46 +--
 drivers/gpu/drm/v3d/v3d_drv.h                      |  17 -
 drivers/gpu/drm/v3d/v3d_gem.c                      | 120 +-----
 drivers/gpu/drm/v3d/v3d_irq.c                      |  17 +-
 drivers/gpu/drm/v3d/v3d_perfmon.c                  |  10 +-
 drivers/gpu/drm/v3d/v3d_power.c                    |   1 -
 drivers/gpu/drm/v3d/v3d_regs.h                     |  43 +--
 drivers/gpu/drm/v3d/v3d_sched.c                    |  18 +-
 drivers/gpu/drm/v3d/v3d_submit.c                   |  13 -
 drivers/gpu/drm/vc4/vc4_bo.c                       |  24 +-
 drivers/gpu/drm/vc4/vc4_drv.h                      |   3 +-
 drivers/gpu/drm/vkms/tests/vkms_color_test.c       |  54 +++
 drivers/gpu/drm/vkms/vkms_composer.c               |  47 ++-
 drivers/gpu/drm/vkms/vkms_composer.h               |   3 +
 drivers/gpu/drm/vkms/vkms_config.c                 |  20 +-
 drivers/gpu/drm/vkms/vkms_config.h                 |   2 +-
 drivers/gpu/drm/vkms/vkms_configfs.c               |   8 +-
 drivers/gpu/drm/vkms/vkms_crtc.c                   |  24 ++
 drivers/gpu/drm/vkms/vkms_drv.c                    |  17 +-
 drivers/gpu/drm/vkms/vkms_drv.h                    |   6 +
 drivers/gpu/drm/vkms/vkms_formats.c                |  10 +
 drivers/gpu/drm/vkms/vkms_writeback.c              |   1 +
 drivers/gpu/host1x/hw/intr_hw.c                    |   2 +-
 include/drm/drm_gem_framebuffer_helper.h           |   3 +
 include/drm/drm_mode_config.h                      |   3 +
 include/uapi/drm/pvr_drm.h                         |   8 +-
 120 files changed, 2312 insertions(+), 1198 deletions(-)
 create mode 100644 Documentation/ABI/testing/configfs-vkms
 create mode 100644 drivers/gpu/drm/nouveau/nvkm/engine/gr/gv11b.c
 create mode 100644 drivers/gpu/drm/nouveau/nvkm/subdev/acr/gv11b.c
 create mode 100644 drivers/gpu/drm/nouveau/nvkm/subdev/pmu/gv11b.c
