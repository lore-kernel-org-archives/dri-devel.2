Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 402EC606A32C
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 14:36:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=K1oA60fB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 15C5010E8A9;
	Fri,  4 Dec 2026 14:36:45 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 871A2112FCF;
 Fri,  4 Dec 2026 14:36:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796394999; x=1827930999;
 h=message-id:date:mime-version:from:to:cc:subject:
 content-transfer-encoding;
 bh=bFqEf8sji2V9iNkjdZU5VcMZAeFO3h4j/JAlu0q7kBM=;
 b=K1oA60fBl0hgA6NhQ/o0TfsdFqaFtXLUC2Y9pgv3MBHNbzSpPB21c/WR
 ASUPwNdZXQG0qC5xF2Su8/LwPjDyJm8utXVMegTSNKbp+lDKy6b87EefP
 bDK+O8RDXzr7J7OcmubYqJWLcfFRkuKToV3LPSzOFLOvyeLmXgzwV/kq7
 EwgB+kWEa4e8FudQ85OiKjvQRvVJ3cKCKjOeGqqJR5XsvNLh3SnCMubjc
 C83f3OLhO96FHVdCgXInvqw6zj0QSZuYWzHDGf82Icr0oifOc6A2iE40Q
 vBv+ij3uZLe/Iv3VBj4oAvEsHij47i3e0qruuE271lxJ0MC1Ul7ZNMkfi A==;
X-CSE-ConnectionGUID: jgORrGL1RoSLhI0L4zuiDw==
X-CSE-MsgGUID: yLWeOjcGRAWI54FCrjHwLw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5356354"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5356354"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 06:36:38 -0800
X-CSE-ConnectionGUID: iIydlGGrSV2x/v6zQlwI5Q==
X-CSE-MsgGUID: TkObjCiGTuWo/xED0XIutw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="13887922"
Received: from amilburn-desk.amilburn-desk (HELO [10.245.245.72])
 ([10.245.245.72])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 06:36:32 -0800
Message-ID: <2c0e83b2-f2f8-461b-8d87-d90bb23829db@linux.intel.com>
Date: Fri, 4 Dec 2026 15:37:56 +0100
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
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dave, Sima,

Pull request time!

Kind regards,
~Maarten Lankhorst

drm-misc-next-2026-12-04:
drm-misc-next for v7.5:

UAPI Changes:
- Add retired-pages node to drm/ras.

Core Changes:
- Spelling mistake fix for ttm/tests.
- Improve support for high resolutions to drm/log.
- Make the FBIO_WAITFORVSYNC ioctl interruptible.
- Improve -EDEADLK support for drm/bridge helper and tests.
- Add a readable name to each drm_private_obj to distinguish them.
- Add kunit tests for drm_printer.
- Increase performance of drm/log's qrcode generation.

Driver Changes:
- Assorted bugfixes and updates to sun4i, shmobile, panthor, komeda, nouveau.
- Add support for i.MX94 DCIF to imx.
- Add support for hung AIE4 context recovery to amdxdna.
- Add support for mali v15 hardware to panthor.
- Add support for Mingjun MJ070BI30IA2, Ilitek ILI97680A, Samsung AMB630QY01 and AMB577PX01 panels.
- Fix panel sequences for panel/samsung-s6e3ha2 and synaptics-r63353.
- Add enry for VIPPico v3 to etnaviv.
The following changes since commit 5ce32a0c94a827ff44ee60898c28060714dcff75:

  drm/drm_exec: fix kernel-doc string in drm_exec_retry (2026-11-26 13:31:25 +0100)

are available in the Git repository at:

  https://gitlab.freedesktop.org/drm/misc/kernel.git tags/drm-misc-next-2026-12-04

for you to fetch changes up to 92722c4470ba3407aceacbe7ef1a489ae72477d7:

  drm/etnaviv: Add HWDB entry for VIPPico v3 (2026-12-04 10:24:46 +0100)

----------------------------------------------------------------
drm-misc-next for v7.5:

UAPI Changes:
- Add retired-pages node to drm/ras.

Core Changes:
- Spelling mistake fix for ttm/tests.
- Improve support for high resolutions to drm/log.
- Make the FBIO_WAITFORVSYNC ioctl interruptible.
- Improve -EDEADLK support for drm/bridge helper and tests.
- Add a readable name to each drm_private_obj to distinguish them.
- Add kunit tests for drm_printer.
- Increase performance of drm/log's qrcode generation.

Driver Changes:
- Assorted bugfixes and updates to sun4i, shmobile, panthor, komeda, nouveau.
- Add support for i.MX94 DCIF to imx.
- Add support for hung AIE4 context recovery to amdxdna.
- Add support for mali v15 hardware to panthor.
- Add support for Mingjun MJ070BI30IA2, Ilitek ILI97680A, Samsung AMB630QY01 and AMB577PX01 panels.
- Fix panel sequences for panel/samsung-s6e3ha2 and synaptics-r63353.
- Add enry for VIPPico v3 to etnaviv.

----------------------------------------------------------------
Aravind Iddamsetty (1):
      drm/ras: Add retired-pages node type

Chen-Yu Tsai (3):
      drm: Split framebuffer pixel offset calculation from drm_fb_dma_get_gem_addr()
      drm/fb-dma-helper: Add drm_fb_dma_get_gem_clipped_addr()
      drm/sun4i: layers: Fix VI buffer address for clipped offsets

Daniel Drake (1):
      drm/etnaviv: Add HWDB entry for VIPPico v3

David Heidelberg (7):
      dt-bindings: display: panel: s6e3ha8: Adjust to reflect the DDIC and panel used
      dt-bindings: display: panel: s6e3ha8: Add AMB630QY01 panel
      drm/panel: s6e3ha8: Introduce AMB577PX01 panel compatible
      drm/panel: s6e3ha8: Prepare for supporting multiple panels
      drm/panel: s6e3ha8: Correct the polarity logic within
      drm/panel: s6e3ha8: Assert reset GPIO in unprepare
      drm/panel: s6e3ha8: Add Samsung AMB630QY01 (Google Pixel 3 XL) panel

David Zhang (3):
      accel/amdxdna: Add AIE4 async event buffers
      accel/amdxdna: Add AIE4 context recovery
      accel/amdxdna: Recover hung AIE4 contexts

Haoxiang Li (2):
      drm/bridge: ti-sn65dsi86: Fix DSI host node reference leak
      drm/nouveau/iccsense: Free temporary BIOS rail table

Hsieh Hung-En (2):
      drm/panel: samsung-s6e3ha2: Ignore DCS errors in disable()
      drm/panel: samsung-s6e3ha2: Use mipi_dsi_*_multi() functions

Icenowy Zheng (1):
      drm/panel: ilitek-ili9881c: add Mingjun MJ070BI30IA2

Jocelyn Falempe (1):
      drm/log: Add an automatic integer scaling

Karunika Choo (9):
      drm/panthor: Ignore -EOPNOTSUPP for shader-present nvmem lookup
      drm/panthor: Rename neural accelerator feature macro to NX
      drm/panthor: Move register access helpers out of panthor_device.h
      drm/panthor: Parse and store GPU_ID fields
      drm/panthor: Move register base offsets to the HW description
      drm/panthor: Derive MMU AS register addresses from base and stride
      drm/panthor: Skip devfreq when explicitly disabled
      dt-bindings: gpu: mali-gen5-am: Add Mali 5th-Gen AM schema
      drm/panthor: Add Mali v15 hardware support

Laurentiu Palcu (1):
      dt-bindings: display: imx: Add i.MX94 DCIF

Leonhard Hesse (1):
      drm/panel: synaptics-r63353: Set the refresh rate to 60 Hz

Lizhi Hou (2):
      accel/amdxdna: Use mmput_async() in the job run error path
      accel/amdxdna: Downgrade user triggered error messages to debug

Luo Liu (4):
      drm/komeda: Use dev_err_probe() when attaching a bridge
      drm/komeda: Use drmm_mode_config_init()
      drm/komeda: Use the bridge connector
      drm/komeda: Free the IRQ before clearing dev_private

Maxime Ripard (6):
      drm/bridge-helper: Don't unlock the connection mutex after a backoff
      drm/tests: hdmi-state-helper: Handle EDEADLK in the 420-only test
      drm/tests: hdmi-state-helper: Handle EDEADLK in the color format test
      drm/atomic: Add drm_private_obj name
      drm/bridge: Switch print_state to use bridge name
      drm/tests: kunit: Add a drm_printer helper

Michael Trimarchi (2):
      drm/panel: synaptics-r63353: Fix the last line of the display
      drm/panel: synaptics-r63353: Fix the power off sequence

Michał Grzelak (1):
      drm/ttm/tests: s/recrusive/recursive/

Nishad Saraf (1):
      accel/amdxdna: Handle AIE4 firmware notifications

Nizat Mikayilli (3):
      dt-bindings: vendor-prefixes: Add Anapass
      dt-bindings: display: panel: Document Anapass ANA38407 DDIC
      drm/panel: Add driver for Anapass ANA38407 DDIC

Osama Abdelkader (1):
      drm/panthor: Fix race when retrieving the new chunk in panthor_heap_grow()

Peder Bergan (3):
      drm/panic: Check QR alignment centers one axis at a time
      drm/panic: Apply the QR mask while drawing data modules
      drm/panic: Simplify QR error correction exponent reduction

Prike Liang (3):
      drm/vblank: Stop drm_crtc_wait_one_vblank() when vblank is turned off
      drm/vblank: Add drm_crtc_wait_one_vblank_interruptible()
      drm/client: Make the FBIO_WAITFORVSYNC vblank wait interruptible

Rob Herring (Arm) (1):
      dt-bindings: display: nvidia,tegra20-dc: Move 'rgb' node properties

Rodrigo Vivi (1):
      drm/ras: Check the node type in node lookups

Sandor Yu (1):
      drm/imx: Add support for i.MX94 DCIF

Venkat Yadlapati (2):
      dt-bindings: display: panel: Add Ilitek ILI97680A
      drm/panel: Add Ilitek ILI97680A DSC command mode panel driver

Yuho Choi (1):
      drm/nouveau/dispnv04: Fix PCI device reference leaks on nForce

bui duc phuc (1):
      drm: shmobile: Fix white screen after resume when LCDC is stopped

 .../bindings/display/imx/nxp,imx94-dcif.yaml       |  90 +++
 .../bindings/display/panel/anapass,ana38407.yaml   |  68 ++
 .../bindings/display/panel/ilitek,ili97680a.yaml   |  74 +++
 .../bindings/display/panel/samsung,s6e3ha8.yaml    |  52 +-
 .../bindings/display/tegra/nvidia,tegra20-dc.yaml  |  43 +-
 .../devicetree/bindings/gpu/arm,mali-gen5-am.yaml  |  63 ++
 .../devicetree/bindings/vendor-prefixes.yaml       |   2 +
 Documentation/gpu/drm-ras.rst                      |  23 +-
 Documentation/netlink/specs/drm_ras.yaml           |  78 ++-
 MAINTAINERS                                        |  22 +
 drivers/accel/amdxdna/Makefile                     |   1 +
 drivers/accel/amdxdna/aie2_ctx.c                   |  16 +-
 drivers/accel/amdxdna/aie2_message.c               |   8 +-
 drivers/accel/amdxdna/aie2_pci.c                   |  24 +-
 drivers/accel/amdxdna/aie4_ctx.c                   | 354 +++++++---
 drivers/accel/amdxdna/aie4_error.c                 | 560 ++++++++++++++++
 drivers/accel/amdxdna/aie4_message.c               |  59 +-
 drivers/accel/amdxdna/aie4_msg_priv.h              | 111 ++++
 drivers/accel/amdxdna/aie4_pci.c                   | 172 ++---
 drivers/accel/amdxdna/aie4_pci.h                   |  69 +-
 drivers/accel/amdxdna/amdxdna_ctx.c                |  16 +-
 drivers/accel/amdxdna/amdxdna_ctx.h                |   1 +
 drivers/accel/amdxdna/amdxdna_error.h              |  10 +
 drivers/accel/amdxdna/amdxdna_gem.c                |  16 +-
 drivers/accel/amdxdna/amdxdna_mailbox.c            |  18 +
 drivers/accel/amdxdna/amdxdna_mailbox.h            |  17 +
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c  |   1 +
 drivers/gpu/drm/arm/display/Kconfig                |   2 +
 drivers/gpu/drm/arm/display/komeda/komeda_crtc.c   |  17 +-
 drivers/gpu/drm/arm/display/komeda/komeda_kms.c    |  41 +-
 drivers/gpu/drm/arm/display/komeda/komeda_kms.h    |   2 +-
 .../drm/arm/display/komeda/komeda_private_obj.c    |  31 +-
 drivers/gpu/drm/bridge/ti-sn65dsi86.c              |   1 +
 drivers/gpu/drm/clients/drm_log.c                  |  36 +-
 drivers/gpu/drm/display/drm_dp_mst_topology.c      |   2 +-
 drivers/gpu/drm/display/drm_dp_tunnel.c            |  15 +-
 drivers/gpu/drm/drm_atomic.c                       |  13 +
 drivers/gpu/drm/drm_bridge.c                       |  14 +-
 drivers/gpu/drm/drm_bridge_helper.c                |  31 +-
 drivers/gpu/drm/drm_client_modeset.c               |  10 +-
 drivers/gpu/drm/drm_fb_dma_helper.c                |  78 ++-
 drivers/gpu/drm/drm_framebuffer.c                  |  46 ++
 drivers/gpu/drm/drm_internal.h                     |   1 +
 drivers/gpu/drm/drm_panic_helper_qr.rs             |  59 +-
 drivers/gpu/drm/drm_ras.c                          | 282 +++++++-
 drivers/gpu/drm/drm_ras_nl.c                       |  26 +
 drivers/gpu/drm/drm_ras_nl.h                       |   6 +
 drivers/gpu/drm/drm_vblank.c                       |  70 +-
 drivers/gpu/drm/etnaviv/etnaviv_hwdb.c             |  32 +
 drivers/gpu/drm/imx/Kconfig                        |   1 +
 drivers/gpu/drm/imx/Makefile                       |   1 +
 drivers/gpu/drm/imx/dcif/Kconfig                   |  15 +
 drivers/gpu/drm/imx/dcif/Makefile                  |   5 +
 drivers/gpu/drm/imx/dcif/dcif-crc.c                | 238 +++++++
 drivers/gpu/drm/imx/dcif/dcif-crc.h                |  54 ++
 drivers/gpu/drm/imx/dcif/dcif-crtc.c               | 710 +++++++++++++++++++++
 drivers/gpu/drm/imx/dcif/dcif-drv.c                | 250 ++++++++
 drivers/gpu/drm/imx/dcif/dcif-drv.h                |  90 +++
 drivers/gpu/drm/imx/dcif/dcif-kms.c                | 181 ++++++
 drivers/gpu/drm/imx/dcif/dcif-plane.c              | 300 +++++++++
 drivers/gpu/drm/imx/dcif/dcif-reg.h                | 270 ++++++++
 drivers/gpu/drm/ingenic/ingenic-drm-drv.c          |   1 +
 drivers/gpu/drm/ingenic/ingenic-ipu.c              |   1 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c            |   1 +
 drivers/gpu/drm/msm/disp/mdp5/mdp5_kms.c           |   1 +
 drivers/gpu/drm/nouveau/dispnv04/arb.c             |   6 +-
 drivers/gpu/drm/nouveau/dispnv04/hw.c              |  13 +-
 .../gpu/drm/nouveau/nvkm/subdev/iccsense/base.c    |   5 +-
 drivers/gpu/drm/omapdrm/omap_drv.c                 |   1 +
 drivers/gpu/drm/panel/Kconfig                      |  31 +
 drivers/gpu/drm/panel/Makefile                     |   2 +
 drivers/gpu/drm/panel/panel-anapass-ana38407.c     | 320 ++++++++++
 drivers/gpu/drm/panel/panel-ilitek-ili97680a.c     | 495 ++++++++++++++
 drivers/gpu/drm/panel/panel-ilitek-ili9881c.c      | 222 +++++++
 drivers/gpu/drm/panel/panel-samsung-s6e3ha2.c      | 286 ++++-----
 drivers/gpu/drm/panel/panel-samsung-s6e3ha8.c      | 304 +++++++--
 drivers/gpu/drm/panel/panel-synaptics-r63353.c     |  11 +-
 drivers/gpu/drm/panthor/panthor_devfreq.c          |   9 +-
 drivers/gpu/drm/panthor/panthor_device.h           | 105 +--
 drivers/gpu/drm/panthor/panthor_device_io.h        |  83 +++
 drivers/gpu/drm/panthor/panthor_drv.c              |  14 +-
 drivers/gpu/drm/panthor/panthor_fw.c               |   7 +-
 drivers/gpu/drm/panthor/panthor_fw_regs.h          |   2 -
 drivers/gpu/drm/panthor/panthor_gpu.c              |   9 +-
 .../gpu/drm/panthor/panthor_gpu_discover_regs.h    |  42 ++
 drivers/gpu/drm/panthor/panthor_gpu_regs.h         |   4 +-
 drivers/gpu/drm/panthor/panthor_heap.c             |  42 +-
 drivers/gpu/drm/panthor/panthor_hw.c               | 203 +++++-
 drivers/gpu/drm/panthor/panthor_hw.h               |  61 +-
 drivers/gpu/drm/panthor/panthor_mmu.c              |  47 +-
 drivers/gpu/drm/panthor/panthor_mmu_regs.h         |  23 +-
 drivers/gpu/drm/panthor/panthor_pwr.c              |   2 +-
 drivers/gpu/drm/panthor/panthor_pwr_regs.h         |   2 -
 drivers/gpu/drm/renesas/shmobile/shmob_drm_plane.c |  17 +-
 drivers/gpu/drm/sun4i/sun8i_ui_layer.c             |   2 +-
 drivers/gpu/drm/sun4i/sun8i_vi_layer.c             |  16 +-
 drivers/gpu/drm/tegra/hub.c                        |   1 +
 drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c |  30 +-
 drivers/gpu/drm/tests/drm_kunit_helpers.c          |  78 +++
 drivers/gpu/drm/ttm/tests/ttm_bo_validate_test.c   |   4 +-
 drivers/gpu/drm/vc4/vc4_kms.c                      |   3 +
 include/drm/drm_atomic.h                           |   7 +
 include/drm/drm_bridge.h                           |   2 +
 include/drm/drm_fb_dma_helper.h                    |   4 +
 include/drm/drm_framebuffer.h                      |   3 +
 include/drm/drm_kunit_helpers.h                    |   4 +
 include/drm/drm_ras.h                              |  68 ++
 include/uapi/drm/drm_ras.h                         |  34 +-
 include/uapi/drm/panthor_drm.h                     |  23 +-
 109 files changed, 6756 insertions(+), 793 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/display/imx/nxp,imx94-dcif.yaml
 create mode 100644 Documentation/devicetree/bindings/display/panel/anapass,ana38407.yaml
 create mode 100644 Documentation/devicetree/bindings/display/panel/ilitek,ili97680a.yaml
 create mode 100644 Documentation/devicetree/bindings/gpu/arm,mali-gen5-am.yaml
 create mode 100644 drivers/accel/amdxdna/aie4_error.c
 create mode 100644 drivers/gpu/drm/imx/dcif/Kconfig
 create mode 100644 drivers/gpu/drm/imx/dcif/Makefile
 create mode 100644 drivers/gpu/drm/imx/dcif/dcif-crc.c
 create mode 100644 drivers/gpu/drm/imx/dcif/dcif-crc.h
 create mode 100644 drivers/gpu/drm/imx/dcif/dcif-crtc.c
 create mode 100644 drivers/gpu/drm/imx/dcif/dcif-drv.c
 create mode 100644 drivers/gpu/drm/imx/dcif/dcif-drv.h
 create mode 100644 drivers/gpu/drm/imx/dcif/dcif-kms.c
 create mode 100644 drivers/gpu/drm/imx/dcif/dcif-plane.c
 create mode 100644 drivers/gpu/drm/imx/dcif/dcif-reg.h
 create mode 100644 drivers/gpu/drm/panel/panel-anapass-ana38407.c
 create mode 100644 drivers/gpu/drm/panel/panel-ilitek-ili97680a.c
 create mode 100644 drivers/gpu/drm/panthor/panthor_device_io.h
 create mode 100644 drivers/gpu/drm/panthor/panthor_gpu_discover_regs.h
