Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07386606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:12:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=E0qVOtoq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4FE2110E7DD;
	Fri, 18 Dec 2026 19:12:10 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9D17610E0DC;
 Fri, 18 Dec 2026 19:11:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797621119; x=1829157119;
 h=message-id:date:mime-version:from:to:cc:subject:
 content-transfer-encoding;
 bh=DOcoEXvDy6TVXShY4YOUZUVmrNC6t3UZz9F21qRk+rc=;
 b=E0qVOtoq58ulFwnxrNFjwPLKoA4VYjOoo8o7vbGu8SvqogVs1Q+xfKmW
 TeyN9Iwao70W11ZxHUMqxld17dwL/fI3eB06WPpg6gkpEIU0CxJUT1X9B
 z4c4MgQqhkAIuGMNQh/dFrpXEVQGvMx/NZorC3MBf8JfswrFjcYWLxTgN
 CT0N9+KCcr9zS4rF0b2r8Dzrk7qytMEyith4Xp67ghUK4lFsFn3KYGFZq
 /ByiifKO8IMHE4cajJpo2rAJ26ssuknhIP5WyCsVKkXf6/txMBt1IZfOc
 5rBkMMYcd6WZQYN2qtTI2iUSMbSL/8QWMNpzOTmw2qE1K4ijeiHokMN/8 A==;
X-CSE-ConnectionGUID: Rkz59h/TSGePA1xU7jDHmg==
X-CSE-MsgGUID: LRXQ0zKLTDCeZ7vPOLbghA==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6800516"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6800516"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 11:11:59 -0800
X-CSE-ConnectionGUID: tjWJJExDTISCk56p3/tElA==
X-CSE-MsgGUID: jZl7TvoBRHKSK8mk1MN40w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; d="scan'208";a="18586374"
Received: from amilburn-desk.amilburn-desk (HELO [10.245.244.239])
 ([10.245.244.239])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 11:11:55 -0800
Message-ID: <bd4b7cdd-a788-4240-bad8-4f5e3f0ad8b6@linux.intel.com>
Date: Fri, 18 Dec 2026 20:11:42 +0100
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
X-Spam-Status: No, score=-16.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dave, Sima,

Likely final pull request for drm-misc-next.

Kind regards,
~Maarten Lankhorst

drm-misc-next-2026-12-18:
drm-misc-next for v7.5:

UAPI Changes:
- Describe Qualcomm UBWC layout.

Cross-subsystem Changes:
- Remove inactive qualcomm reviewers.
- Fix some dma-buf selftests.
- Add scope guards to dma_fence_unwrap_for_each()

Core Changes:
- Kernel-doc fixes.
- Populate monitor_range from a DisplayID v2 timing block.
- Optimize drm/fixed msbset slightly.

Driver Changes:
- Assorted fixes and updates to panel/synaptics-r63353,
  bridge/analogix-dp, panel/novatek-nt37705, panel/raydium-rm69920,
  panel/novatek-nt36672a, nouveau, ivpu, imagination, panthor.
- Add Mi Pad Pro 5G panel.
- Fix omapdrm and vc4 to use the dma-engine calls.
- Fixes for nouveau on iMac G4.
- Add RGB565, RGB332, BGR233 writeback to vkms.
- Add GPU support for Sky1 Orion 06 to panthor.
The following changes since commit a2ed11ba63f14b369c5d52b524e83a796338218f:

  dt-bindings: gpu: v3d: Remove BCM7268 and BCM7278 (2026-12-11 11:36:28 -0300)

are available in the Git repository at:

  https://gitlab.freedesktop.org/drm/misc/kernel.git tags/drm-misc-next-2026-12-18

for you to fetch changes up to 078561e859fc2ad49dd792a5e8a96606664dd236:

  arm64: dts: cix: Add GPU support for Sky1 Orion O6 (2026-12-18 12:53:02 +0000)

----------------------------------------------------------------
drm-misc-next for v7.5:

UAPI Changes:
- Describe Qualcomm UBWC layout.

Cross-subsystem Changes:
- Remove inactive qualcomm reviewers.
- Fix some dma-buf selftests.
- Add scope guards to dma_fence_unwrap_for_each()

Core Changes:
- Kernel-doc fixes.
- Populate monitor_range from a DisplayID v2 timing block.
- Optimize drm/fixed msbset slightly.

Driver Changes:
- Assorted fixes and updates to panel/synaptics-r63353,
  bridge/analogix-dp, panel/novatek-nt37705, panel/raydium-rm69920,
  panel/novatek-nt36672a, nouveau, ivpu, imagination, panthor.
- Add Mi Pad Pro 5G panel.
- Fix omapdrm and vc4 to use the dma-engine calls.
- Fixes for nouveau on iMac G4.
- Add RGB565, RGB332, BGR233 writeback to vkms.
- Add GPU support for Sky1 Orion 06 to panthor.

----------------------------------------------------------------
Adriano Vero (1):
      drm/edid: populate monitor_range from DisplayID v2r0 Dynamic Video Timing block

Alexey Minnekhanov (1):
      drm/panel: novatek-nt36672a: Make use of prepare_prev_first

Christian König (1):
      dma-buf: improve robustness of dma_fence_unwrap_for_each v2

Cunyuan Liu (5):
      drm/panthor: Add optional external reset support
      drm/panthor: Support disabling system cache allocation
      dt-bindings: gpu: Add CIX Sky1 Mali support
      drm/panthor: Add CIX Sky1 compatible
      arm64: dts: cix: Add GPU support for Sky1 Orion O6

Damon Ding (1):
      drm/bridge: analogix_dp: Drop the redundant plat_data NULL checks

Dario Binacchi (1):
      drm/panel: synaptics-r63353: Fix the reset GPIO polarity

Dawid Wróbel (1):
      dt-bindings: display: panel: novatek,nt36523: add the Mi Pad 5 Pro 5G panel

Dmitry Baryshkov (1):
      drm/fourcc: describe the Qualcomm UBWC layout

Frank Li (1):
      drm: use dmaengine API instead of raw function pointers

Guillaume La Roque (1):
      drm/imagination: drop redundant zeroing of new GEM objects

Haoxiang Li (1):
      accel/ivpu: Unmap partially mapped pages on error

Hsieh Hung-En (3):
      drm/panel: novatek-nt37705: Fix prepare error cleanup
      drm/panel: novatek-nt37705: Use mipi_dsi_*_multi() in prepare()
      drm/panel: raydium-rm69220: Use mipi_dsi_*_multi() in prepare()

Jani Nikula (1):
      drm: fix kernel-doc issues in include/drm

Konrad Dybcio (1):
      MAINTAINERS: Move inactive qcom driver reviewers to CREDITS

Liu Zhenlong (1):
      accel/ivpu: Drop redundant XArray lookup in ivpu_job_signal()

Liviu Dudau (1):
      drm/panthor: Don't disclose the fault physical address.

Mary Guillemard (3):
      drm/nouveau/chan: Store channel allocation details in nouveau_channel
      drm/nouveau: Unify GPFIFO ring buffer max count query
      drm/nouveau: Increase GPFIFO ring buffer size on Maxwell+

Matheus Alves de Almeida (5):
      drm/vkms: make argb_u16_to_RGB565 round resulting values
      drm/vkms: support BGR565 writeback
      drm/vkms: add a helper for channel to argb_u16 conversion
      drm/vkms: add support for RGB332
      drm/vkms: add support for BGR233

Matt Turner (2):
      drm/nouveau/dispnv04: Restore Apple backlight PWM on resume
      drm/nouveau/dispnv04: Allow PMU sleep on iMac G4 with NV34M

Oarora Etimis (1):
      drm/fixed: use fls64() in drm_fixp_msbset()

WenTao Liang (1):
      dma-buf/selftests: fix dma_fence_get_stub reference leak v2

Wentao Liang (1):
      dma-buf: Release input fences in the unwrap merge order test

Xiangwu Lai (1):
      drm/bridge: analogix_dp: Drop dead error check for analogix_dp_init_analog_func()

 CREDITS                                            |   8 ++
 .../bindings/display/panel/novatek,nt36523.yaml    |   4 +
 .../bindings/gpu/arm,mali-valhall-csf.yaml         |  51 ++++++++
 MAINTAINERS                                        |   3 -
 arch/arm64/boot/dts/cix/sky1-orion-o6.dts          |   4 +
 arch/arm64/boot/dts/cix/sky1.dtsi                  |  16 +++
 drivers/accel/ivpu/ivpu_job.c                      |   4 +-
 drivers/accel/ivpu/ivpu_mmu_context.c              |  24 ++--
 drivers/dma-buf/dma-buf.c                          |   5 +-
 drivers/dma-buf/dma-fence-unwrap.c                 |  47 +++----
 drivers/dma-buf/st-dma-fence-unwrap.c              |  35 ++---
 drivers/dma-buf/sync_file.c                        |   5 +-
 drivers/gpio/gpiolib-of.c                          |   8 ++
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.c    |   6 +-
 drivers/gpu/drm/bridge/analogix/analogix_dp_core.c |   4 +-
 drivers/gpu/drm/bridge/analogix/analogix_dp_core.h |   2 +-
 drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c  |  21 ++-
 drivers/gpu/drm/drm_displayid_internal.h           |  14 ++
 drivers/gpu/drm/drm_edid.c                         |  67 +++++++++-
 drivers/gpu/drm/imagination/pvr_gem.c              |  34 -----
 drivers/gpu/drm/imagination/pvr_sync.c             |  14 +-
 drivers/gpu/drm/nouveau/dispnv04/dfp.c             |   6 +-
 drivers/gpu/drm/nouveau/dispnv04/disp.c            |  41 ++++++
 drivers/gpu/drm/nouveau/dispnv04/disp.h            |   2 +
 drivers/gpu/drm/nouveau/nouveau_abi16.c            |  37 +++++-
 drivers/gpu/drm/nouveau/nouveau_chan.c             |  23 ++--
 drivers/gpu/drm/nouveau/nouveau_chan.h             |  19 +++
 drivers/gpu/drm/nouveau/nouveau_dma.h              |   3 -
 drivers/gpu/drm/omapdrm/omap_dmm_tiler.c           |   2 +-
 drivers/gpu/drm/panel/panel-novatek-nt36672a.c     |   2 +
 drivers/gpu/drm/panel/panel-novatek-nt37705.c      |  28 ++--
 drivers/gpu/drm/panel/panel-raydium-rm69220.c      |  21 +--
 drivers/gpu/drm/panel/panel-synaptics-r63353.c     |   8 +-
 drivers/gpu/drm/panthor/panthor_device.c           |  11 ++
 drivers/gpu/drm/panthor/panthor_device.h           |  11 ++
 drivers/gpu/drm/panthor/panthor_drv.c              |   6 +
 drivers/gpu/drm/panthor/panthor_gpu.c              |  33 ++++-
 drivers/gpu/drm/panthor/panthor_gpu_regs.h         |  12 ++
 drivers/gpu/drm/panthor/panthor_hw.h               |  23 ++++
 drivers/gpu/drm/tegra/submit.c                     |  21 +--
 drivers/gpu/drm/vc4/vc4_dsi.c                      |   8 +-
 drivers/gpu/drm/virtio/virtgpu_submit.c            |   7 +-
 drivers/gpu/drm/vkms/vkms_formats.c                | 142 ++++++++++++++++-----
 drivers/gpu/drm/vkms/vkms_plane.c                  |   2 +
 drivers/gpu/drm/vkms/vkms_writeback.c              |   5 +-
 include/drm/drm_connector.h                        |   4 +-
 include/drm/drm_fixed.h                            |   9 +-
 include/drm/drm_pagemap_util.h                     |   1 -
 include/drm/drm_ras.h                              |   4 +-
 include/linux/dma-fence-unwrap.h                   |  54 +++++---
 include/uapi/drm/drm_fourcc.h                      |  62 ++++++++-
 51 files changed, 697 insertions(+), 286 deletions(-)
