Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13579606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 10:26:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LNG4xbhW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F3FB110F515;
	Tue, 29 Dec 2026 10:25:50 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3304F10E96F;
 Tue, 29 Dec 2026 10:24:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798539870; x=1830075870;
 h=from:subject:date:message-id:mime-version:
 content-transfer-encoding:to:cc;
 bh=85WbMDzesdgiPuFmoYHS+lxHumE+/FR+CLcJvZoCBFo=;
 b=LNG4xbhWP+H9h8XZWKTnc1M5rCnT5u4AfeFNXYd2imkOD8VGjBJUcBwR
 J2+TRr/xh7ouINbCoioV3rwb83Hn4ln4W9ckgPHR452nsMoX/39eqtRMf
 8oxW2gheg+Jm0T+xhd7TSavRX80j3APMAMW/hIn/nWZnYaVTiI6AwkNmz
 j0ihfKLYhUv8x1vjYm4wxBqOkB65EKAqcHhf6oST2Es12Kwli9/VrJ2rA
 OINhVEycDTsuDbY/YuMeXeAkS52k80nnKCXggLfO3NYfBeai8k2b58s8e
 1+dJq+vHuNE9O8o8s0NmPBUWeDrO7jC1G4TIJurDY7FImydYaNKZoP7yj g==;
X-CSE-ConnectionGUID: mrR9AJM7RbGevU4txggRAA==
X-CSE-MsgGUID: XoCLJxf+QFmyhD0JMSx8xw==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7366909"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7366909"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 02:24:29 -0800
X-CSE-ConnectionGUID: Ei78JTZdSXu7kbrIPyFksg==
X-CSE-MsgGUID: fwrvvTKBSOKVdfie0qRTaw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="20488480"
Received: from srr4-3-linux-106-armuthy.iind.intel.com ([10.190.238.56])
 by fmviesa005.fm.intel.com with ESMTP; 29 Dec 2026 02:24:26 -0800
From: Arun R Murthy <arun.r.murthy@intel.com>
Subject: [PATCH v9 00/19] drm/i915/dp: Add support for the DP symbol based
 timing generator
Date: Tue, 29 Dec 2026 15:48:25 +0530
Message-Id: <20261229-vlk-64036-dp-symbol-tg-v9-0-b7226080d648@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAPKIM2sC/4XRzW7DIAwH8FepOI8JjDGw095j2iHho0VrkyqJo
 lVV3n2kl0ap0I5/S/xs7Dsb45DjyD4OdzbEOY+570pwbwfmT013jDyHkhkIICnA8Pn8wwmFIh6
 ufLxd2v7MpyMPBjwCgNUUWXl8HWLKvw/467vkUx6nfrg9+sxyrf5LzpIL7pESxjaRieEzd1M8v
 /v+wlZyhi1jqwwUBpVF5xXooGDPqC3jqowqDDkBgIAxSbNn8MlIgVUGCxMEpUjla9S4PaM3DIg
 qowvTJpuMbRUY8cLQlqEqQ4WxSjeYtBeNfNmNeTIg69OYwihNOukmuDapPWM3DNR3Y9eDS6ekU
 Z5A6i2zLMsfnBVekq0CAAA=
X-Change-ID: 20261027-vlk-64036-dp-symbol-tg-d72c4222856e
To: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org
Cc: Jani Nikula <jani.nikula@linux.intel.com>, 
 chaitanya.kumar.borah@intel.com, uma.shankar@intel.com, 
 suraj.kandpal@intel.com, Arun R Murthy <arun.r.murthy@intel.com>
X-Mailer: b4 0.15-dev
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Xe3p adds a DP link layer (LL) symbol based timing generator, as an
alternative to the pixel clock based one. It generates the transcoder
timings in LL symbol cycles instead of pixels, which makes the per-line
symbol insertion for 8b/10b MST and 128b/132b SST/MST compliant with
the DP 2.1 hblank symbol cycle count. This reduces the line-to-line
hblank jitter that some sinks can't handle, and the Min Hblank
mechanism can't be used together with it.

This series adds support for the symbol based timing generator, split by
feature to ease the review. The BW model is added first, so that streams
whose LL symbol timings or Data M/N don't fit the timing generator are
rejected in the mode validation and the link config search. There is no
fallback to the pixel based timing generator once it is enabled, with the
exception of the per connector debugfs knob that disables it for testing.

Known limitation: with the per connector debugfs knob disabling the symbol
based timing generator, switching a stream from the symbol based to the
pixel based timing generator in a single modeset can log a pipe FIFO
underrun on the first frame, seen on a UHBR10 MST stream using DSC with
the joiner. The transition is not done outside of the debugfs knob, and
the default symbol based timing generator path is not affected.

Patch overview:
 - Patch 1 factors out the DSC slice count and link bpp lookup, to be
   shared with the Min Hblank computation.
 - Patch 2 adds the symbol based timing generator registers.
 - Patch 3 adds the symbol based timing generator state to the crtc
   state, with its state dump and state checker comparison.
 - Patch 4 adds HAS_DP_SYMBOL_TG().
 - Patch 5 adds a DRM helper for the SSC/FEC margin of the DP BW overhead.
 - Patch 6 passes the stream timings, the output format, the DSC slice
   count and the connector to the BW calculations, without functional
   change.
 - Patch 7 accounts for the symbol based timing generator in the SST BW
   model used by the mode validation and the link config search.
 - Patch 8 checks the timing generator fit in the remaining SST paths:
   the eDP DSC shortcut, the eDP link training fallback and the initial
   DP tunnel BW.
 - Patch 9 does the same for the MST BW calculations.
 - Patch 10 computes the timing generator parameters and the 128 bit
   Data M/N.
 - Patch 11 skips the Min Hblank computation when the timing generator is
   used.
 - Patch 12 adds a DPLL hook to query if a DPLL state has SSC enabled.
 - Patch 13 selects the Data M/N matching the SSC state of the active PLL.
 - Patch 14 keeps the Data M/N across fastsets.
 - Patch 15 programs and enables the timing generator, including the
   state readout.
 - Patch 16 programs the audio Hblank Early count paired with the timing
   generator.
 - Patch 17 lifts the Link M/N ratio limit when the symbol based timing
   generator is used.
 - Patch 18 enables the symbol based timing generator.
 - Patch 19 adds the per connector debugfs knob to disable it.

Cc: Jani Nikula <jani.nikula@linux.intel.com>
Cc: chaitanya.kumar.borah@intel.com
Cc: uma.shankar@intel.com
Cc: suraj.kandpal@intel.com
To: intel-gfx@lists.freedesktop.org
To: intel-xe@lists.freedesktop.org
To: dri-devel@lists.freedesktop.org

Bspec: 68922
Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
---
Changes in v9:
- Patch 1: Return void from intel_dp_compute_min_hblank() and drop its
  unused conn_state argument and the redundant dsc_slices initialization.
- Patch 3: Undefine PIPE_CONF_CHECK_LLX after use, and compare the symbol
  TG parameters only if enabled in both the old and the new state.
- Patch 6: Calculate the MST mode validation BW per joiner candidate with
  its own DSC slice count. Use the connector driving the stream for the
  initial DP tunnel BW of active MST streams, and get the intel_dp with
  intel_attached_dp().
- Patch 7: Drop the unused struct drm_display_mode forward declaration.
- Patch 8: Check the symbol TG fit also in the eDP DSC mode validation
  shortcut, step down the eDP DSC bpp until it fits, and halve the
  YCbCr 4:2:0 bpp of uncompressed streams in the required rate.
- Patch 9: Reject the bpp candidates not fitting the local link before
  computing the Data M/N, calculate the remote TU in 64 bit, and fix the
  SSC margin description.
- Patch 12: Document that the DPLL SSC state query is valid only on
  platforms tracking it.
- Patch 15: Clear also TRANS_LLSYM_CHUNK_SIZE when disabling the symbol
  TG.
- Patch 16: Calculate the audio samples room in 64 bit.
- Patch 17: Derive is_mst from the connector when there is no crtc
  state, drop the duplicate symbol TG check in the MST mode validation
  and log the pixel TG Link M/N limit.
- Patch 18: Don't use the symbol TG with eDP MSO (TODO to revisit), and
  validate the modes with the max 8b/10b config if the UHBR one doesn't
  fit with the symbol TG, e.g. with a DP tunnel BW limit.
- Patch 19: Create the knob only on platforms with the symbol TG, write
  it under the connection mutex and use the timing generator of the
  stream, not the knob state, for the initial DP tunnel BW.
- Rebase on the latest drm-tip.
- Link to v8: https://lore.kernel.org/r/20261224-vlk-64036-dp-symbol-tg-v8-0-c193173c6215@intel.com

Changes in v8:
- Restructure the series so that each patch does one thing, and nothing
  is added and later removed within the series.
- Account for the symbol TG in the BW calculations before computing the
  timing generator parameters, replacing the mode pruning patch. Streams
  not fitting the timing generator are rejected in the link config search.
- Split the BW accounting into the SST BW model, the remaining SST paths
  (eDP DSC shortcut, eDP link training fallback, initial tunnel BW) and
  the MST BW calculations.
- Reserve the SSC BW margin also for SST, as the Data M/N has to fit with
  the SSC spread.
- Select the Data M/N matching the active PLL, keep it across fastsets
  and drop the default selection at compute time.
- Don't use the Rx minimum Hblank DPCD, same as the Windows driver.
- Run the audio Hblank Early programming also for MST and clear the
  per-transcoder audio state on audio disable.
- Make the debugfs knob per connector and add it as a separate patch.
- Fix the 64 bit and u16 overflows of the BW and Link M/N calculations for
  modes with a tiny Htotal, the DSC slice count of the initial tunnel BW
  and of the MST link config search, and the eDP DSC and link training
  fallback paths.
- Fix the build of patch 1.
- Link to v7: https://lore.kernel.org/r/20261210-vlk-64036-dp-symbol-tg-v7-0-3565f5ad9bf3@intel.com

Changes in v7:
- See the changelogs of the individual patches.
- Link to v6: https://lore.kernel.org/r/20261126-vlk-64036-dp-symbol-tg-v6-0-835a4f5c0a12@intel.com

Changes in v6:
- See the changelogs of the individual patches.
- Link to v5: https://lore.kernel.org/r/20261120-vlk-64036-dp-symbol-tg-v5-0-bf8f78b32709@intel.com

Changes in v5:
- See the changelogs of the individual patches.
- Link to v4: https://lore.kernel.org/r/20261104-vlk-64036-dp-symbol-tg-v4-0-d06fe6c466a9@intel.com

Changes in v4:
- See the changelogs of the individual patches.
- Link to v3: https://lore.kernel.org/r/20261029-vlk-64036-dp-symbol-tg-v3-0-69022424ef17@intel.com

Changes in v3:
- See the changelogs of the individual patches.
- Link to v2: https://lore.kernel.org/r/20261028-vlk-64036-dp-symbol-tg-v2-0-43849c325d32@intel.com

Changes in v2:
- See the changelogs of the individual patches.
- Link to v1: https://lore.kernel.org/r/20261027-vlk-64036-dp-symbol-tg-v1-0-c46f4ebf67ed@intel.com

---
Arun R Murthy (19):
      drm/i915/dp: Factor out the DSC slice count and link bpp lookup
      drm/i915/display: Add the DP link layer symbol timing generator registers
      drm/i915/display: Add the DP symbol timing generator crtc state
      drm/i915/display: Add HAS_DP_SYMBOL_TG()
      drm/dp: Add a helper for the DP BW margin overhead
      drm/i915/dp: Pass the stream timings to the BW calculations
      drm/i915/dp: Account for the symbol TG in the SST BW calculations
      drm/i915/dp: Check the symbol TG fit in the remaining SST BW paths
      drm/i915/dp: Account for the symbol TG in the MST BW calculations
      drm/i915/dp: Compute the DP symbol based timing generator parameters
      drm/i915/dp: Don't compute the Min Hblank with the symbol TG
      drm/i915/dpll: Add a hook to query if a DPLL state has SSC enabled
      drm/i915/dp: Select the symbol TG Data M/N matching the active PLL
      drm/i915/display: Keep the symbol TG Data M/N across fastsets
      drm/i915/display: Program the DP symbol based timing generator
      drm/i915/audio: Program the Hblank Early count for the symbol TG
      drm/i915/dp: Don't limit the Link M/N ratio with the symbol TG
      drm/i915/dp: Enable the DP symbol TG
      drm/i915/dp: Add a connector debugfs knob to disable the DP symbol TG

 drivers/gpu/drm/display/drm_dp_helper.c            |  94 +--
 drivers/gpu/drm/i915/display/intel_audio.c         |  67 ++-
 .../gpu/drm/i915/display/intel_crtc_state_dump.c   |  11 +
 drivers/gpu/drm/i915/display/intel_ddi.c           |   2 +
 drivers/gpu/drm/i915/display/intel_display.c       | 151 ++++-
 drivers/gpu/drm/i915/display/intel_display.h       |   1 +
 .../gpu/drm/i915/display/intel_display_debugfs.c   |  42 ++
 .../gpu/drm/i915/display/intel_display_device.h    |   1 +
 drivers/gpu/drm/i915/display/intel_display_regs.h  |  38 ++
 drivers/gpu/drm/i915/display/intel_display_types.h |  25 +
 drivers/gpu/drm/i915/display/intel_dp.c            | 657 +++++++++++++++++++--
 drivers/gpu/drm/i915/display/intel_dp.h            |  38 +-
 .../gpu/drm/i915/display/intel_dp_link_training.c  |  11 +-
 drivers/gpu/drm/i915/display/intel_dp_mst.c        | 159 ++++-
 drivers/gpu/drm/i915/display/intel_dp_tunnel.c     |  39 +-
 drivers/gpu/drm/i915/display/intel_dp_tunnel.h     |   4 +-
 drivers/gpu/drm/i915/display/intel_dpll_mgr.c      |  35 ++
 drivers/gpu/drm/i915/display/intel_dpll_mgr.h      |   2 +
 include/drm/display/drm_dp_helper.h                |   1 +
 19 files changed, 1221 insertions(+), 157 deletions(-)
---
base-commit: 78c966a2e7f0bd843a462099370be13a308bee17
change-id: 20261027-vlk-64036-dp-symbol-tg-d72c4222856e

Best regards,
-- 
Arun R Murthy <arun.r.murthy@intel.com>

