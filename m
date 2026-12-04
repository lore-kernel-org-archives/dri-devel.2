Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDE72606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 16:23:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=llP/Zurh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5605E10EBED;
	Fri,  4 Dec 2026 16:23:51 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5E27310E8B3;
 Fri,  4 Dec 2026 16:23:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796401425; x=1827937425;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=qX+ADyFzTqDzkMG4aVGbTTvNngKXNyKvXKVSvmc5w9o=;
 b=llP/Zurh8v5s3sxQ7XD/AoaylRlBGOOgfoUU6W3ZvSNNE77ETdUPgmBI
 5VtujBV14vmV+cjuaUcaxudDMRq4gqH4wA6joS0AGCj9mGeYDda+kNYo9
 tKavV2Pi5ML9X3GTj6pBkuuQyszD+vGoPrWQ4WWUm1IdbhuHpJGh254Hc
 8kc5V0/9cwFZVhopor36zNSVMH5jsVCW9wwQXFgCLcRL8E/fmCHo325AX
 WHUBB04vX1Fy77umAF6xFv5CB9WuCDz+DCLgovIWUW1811UTj+R9iMqVL
 ZipT5h2xSjrIQyGRHCQXH1G6pwr5s2bnZ336dHbj8UT/aMLr2tXMjDxZV A==;
X-CSE-ConnectionGUID: +jn2YGDbTJ+zSlWkkgOfmw==
X-CSE-MsgGUID: ifbh4mz2RdCaMFDs0/n7yw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5398202"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5398202"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 08:23:45 -0800
X-CSE-ConnectionGUID: z9IkaYZgSWOXpY/nYmPemQ==
X-CSE-MsgGUID: +0Ijm/bvSwi7afHREJ98iw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14168945"
Received: from kniemiec-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.244])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 08:23:40 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: Dave Airlie <airlied@gmail.com>, Simona Vetter <simona.vetter@ffwll.ch>
Cc: Jani Nikula <jani.nikula@linux.intel.com>, Joonas Lahtinen
 <joonas.lahtinen@linux.intel.com>, Tvrtko Ursulin <tursulin@ursulin.net>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, Uma Shankar
 <uma.shankar@intel.com>, Thomas Zimmermann <tzimmermann@suse.de>, Maarten
 Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Matthew Brost <matthew.brost@intel.com>, Thomas
 =?utf-8?Q?Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, Oded Gabbay
 <ogabbay@kernel.org>, dri-devel@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dim-tools@lists.freedesktop.org
Subject: [PULL] drm-intel-next
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
Date: Fri, 04 Dec 2026 18:23:36 +0200
Message-ID: <4e697f1b636d2f0ddee0449ac9726015918c0cee@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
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
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


Hi Dave & Sima -

Here's the final drm-intel-next feature pull request towards v7.5.

This also marks my last drm-intel pull request. As you already know, I
have decided to leave Intel and step down as drm/i915 and Intel display
maintainer. I'll still be working at Intel for a few months. The
MAINTAINERS and CREDITS updates are included.

Tvrtko will take care of the v7.5 fixes according to our usual rotation.

Uma is my replacement, and it'll be up to the new maintainer team to
decide when he starts sending pull requests. All the best to Uma in his
new role!

It has been a good run. Thank you for the maintainer collaboration over
the years! I've been privileged to be part of some of the major changes
in how we maintain the drivers and the subsystem, including the
committer/maintainer model, the drm-tip integration tree, and all the
tooling around them.

I'll still be around the graphics and kernel communities in the future,
so you won't get rid of me that easily. But I'll enjoy not being a
maintainer for a while. ;)


BR,
Jani.


drm-intel-next-2026-12-04:
drm/i915 feature pull #2 for v7.5:

Highlights:
- Refactor and separate display MMIO access from i915 and xe, removing one =
of
  the last blockers for converting display support into a dedicate module (=
Ville)
- Fix FRL/TMDS bandwidth checks for HDMI 2.1 PCON (Ankit)
- Replace Jani with Uma in the drm/i915 and Intel display maintainer team

Refactoring and cleanups:
- Fix PSR function and register macro name typos (Micha=C5=82)
- Add and use intel_sbi_rmw() helper (Jani)
- Refactor to reduce i915<->display includes further (Jani)
- Descend to GVT through kbuild, not direct Makefile includes (Jani)
- Hide some private uncore helpers (Jani)
- Gmbus debugfs cleanups (Jani)
- Use str_enable_disable() more (Jani)

Fixes:
- Fix tCDS multiplier in AUX-less ALPM wake time (Lee Shawn)
- Fix VBT PnP ID matching for DisplayID (Ville)
- Fix locking for PXP component data access (Daniele)
- Fix dbuf bandwidth accounting on hardware readout/sanitization (Hanson Wa=
ng)
- Fix DIP VSC SELECT enabling (Eriksen Xie)
- Fix eDP Panel Replay pipe/transcoder check (Mika)

DRM core:
- Add and improve helpers for EDID/DisplayID product IDs (Ville)

BR,
Jani.

The following changes since commit 1c9c76bbb563020c25e7c88dd6e50d4155df96eb:

  drm/i915/fb: move intel_dumb_fb_max_stride() to intel_fb.[ch] (2026-11-19=
 14:32:28 +0200)

are available in the Git repository at:

  https://gitlab.freedesktop.org/drm/i915/kernel.git tags/drm-intel-next-20=
26-12-04

for you to fetch changes up to 8cb8c8c8a542464b4fdcfac5a4ee7915d3ed36e7:

  CREDITS: Add Jani Nikula (2026-12-04 13:42:05 +0200)

----------------------------------------------------------------
drm/i915 feature pull #2 for v7.5:

Highlights:
- Refactor and separate display MMIO access from i915 and xe, removing one =
of
  the last blockers for converting display support into a dedicate module (=
Ville)
- Fix FRL/TMDS bandwidth checks for HDMI 2.1 PCON (Ankit)
- Replace Jani with Uma in the drm/i915 and Intel display maintainer team

Refactoring and cleanups:
- Fix PSR function and register macro name typos (Micha=C5=82)
- Add and use intel_sbi_rmw() helper (Jani)
- Refactor to reduce i915<->display includes further (Jani)
- Descend to GVT through kbuild, not direct Makefile includes (Jani)
- Hide some private uncore helpers (Jani)
- Gmbus debugfs cleanups (Jani)
- Use str_enable_disable() more (Jani)

Fixes:
- Fix tCDS multiplier in AUX-less ALPM wake time (Lee Shawn)
- Fix VBT PnP ID matching for DisplayID (Ville)
- Fix locking for PXP component data access (Daniele)
- Fix dbuf bandwidth accounting on hardware readout/sanitization (Hanson Wa=
ng)
- Fix DIP VSC SELECT enabling (Eriksen Xie)
- Fix eDP Panel Replay pipe/transcoder check (Mika)

DRM core:
- Add and improve helpers for EDID/DisplayID product IDs (Ville)

----------------------------------------------------------------
Ankit Nautiyal (10):
      drm/i915/dsc: Fix QP table index calculation for bpp selection
      drm/i915/dsc: Fix the helper range_bpg_offset()
      drm/i915/bios: Add quirk to allow eDP joiner on ASUS ROG Strix SCAR 18
      drm/i915/hdmi: Split the intel_hdmi_dsc_get_bpp()
      drm/i915/dp: Fix FRL BW check for HDMI2.1 DFP
      drm/i915/dp: Add a wrapper to check frl/tmds downstream constraints
      drm/i915/dp: Use the common downstream bw check in compute_bpc
      drm/i915/hdmi: Expose DSC min/max bpp helpers
      drm/i915/hdmi: Add helper to check if DSC chunksize fits the sink lim=
its
      drm/i915/hdmi: Pass pixel clock to DSC slice helper

Chaitanya Kumar Borah (1):
      drm/i915/dip: Write the DIP header last

Daniele Ceraolo Spurio (2):
      drm/i915/pxp: access the component data under lock when sending IO me=
ssages
      drm/i915/pxp: access the component data under lock when sending strea=
m messages

Eriksen Xie (1):
      drm/i915/dip: Clear VSC_SELECT before setting it

Frederik Schwan (1):
      drm/i915/dp: Fix source PHY updates for UHBR links with LTTPRs

Hanson Wang (1):
      drm/i915/display: Refresh global state after non-atomic sanitization

Jani Nikula (19):
      drm/i915: drop unnecessary display/ includes
      drm/i915: move FBC_RT_BASE register macros to intel_gt_regs.h
      drm/i915/gvt: rename kvmgt.c to kvmgt_module.c
      drm/i915/gvt: Descend to GVT Makefile through kbuild, not include
      drm/i915: use local __VLV_DISPLAY_BASE for i915 registers
      drm/i915/uncore: abstract intel_uncore_fw_domains_show()
      drm/i915/uncore: hide uncore forcewake iterators
      drm/i915/sbi: add and use intel_sbi_rmw()
      drm/i915/backlight: move struct intel_panel_bl_funcs to intel_backlig=
ht.h
      drm/xe/compat: remove leftover intel_uncore_arm_unclaimed_mmio_detect=
ion()
      drm/xe: remove unused fake uncore lock
      drm/i915/gmbus: move debugfs stuff at the end of the file
      drm/i915/gmbus: pass struct i2c_adapter to debugfs functions
      drm/i915/gmbus: remove and open-code intel_gmbus_is_adapter()
      drm/i915/gmbus: deduplicate setting force bit-banging
      drm/i915/display: don't be cute about printing enabling/disabling
      drm/i915/display: use str_enable_disable() more
      MAINTAINERS: Change drm/i915 and Intel display maintainership
      CREDITS: Add Jani Nikula

Jouni H=C3=B6gander (2):
      drm/i915/psr: Adjust Xiaomi Book Pro 14 2026 psr2 disable quirk
      drm/i915/alpm: Track the configured transcoder lifetime

Lee Shawn C (1):
      drm/i915/alpm: Fix tCDS multiplier in AUX-less wake time

Micha=C5=82 Grzelak (2):
      drm/i915/psr: clean function's name from typo
      drm/i915/psr: clean register macro's name from typo

Mika Kahola (1):
      drm/i915/psr: Check the transcoder for eDP Panel Replay

Suraj Kandpal (1):
      drm/i915/pps: Reject eDP ports whose PPS is already in use

Uma Shankar (1):
      drm/i915/cdclk: Fix 2 PPC hscale adjustment for min CDCLK

Ville Syrj=C3=A4l=C3=A4 (18):
      drm/i915/de: Uninline intel_de_{read,write}_fw()
      drm/i915/de: Pimp the intel_de_{read,write}_fw() docs
      drm/i915/de: Flatten the unclaimed mmio code
      drm/i915/de: Make mmio_debug lockless
      drm/i915/de: Optimize the mmio_debug checks in intel_de_{read,write}()
      drm/i915/de: Make display registers unlocked for TGL+ on i915
      drm/i915/de: Move the register tracepoint to display
      drm/i915/de: Pimp the intel_reg_rw tracepoint printf format
      drm/i915/de: Convert intel_de_read_fw() into a vfunc
      drm/i915/de: Use raw readl()/writel()/etc for register access in disp=
lay
      drm/i915/de: Add intel_parent_mmio_regs() interface
      drm/xe: Nuke the compat uncore stuff
      drm/i915/de: Document intel_de_write8()'s usage restrictions
      drm/edid: Introduce drm_edid_get_displayid_product_id()
      drm/i915/bios: Attempt to match the VBT PnP ID against DisplayID first
      drm/edid: Have drm_edid_get_product_id() tell us if it found something
      drm/i915/bios: Skip VBT PnP ID match if there is no EDID product ID
      drm/i915/bios: Use is_panel_type_valid_or_pnp() for the sanity check

 CREDITS                                            |   7 +
 MAINTAINERS                                        |   4 +-
 drivers/gpu/drm/drm_displayid_internal.h           |  11 +
 drivers/gpu/drm/drm_edid.c                         |  73 +++++-
 drivers/gpu/drm/i915/Makefile                      |   4 +-
 drivers/gpu/drm/i915/display/intel_alpm.c          |  15 +-
 drivers/gpu/drm/i915/display/intel_backlight.h     |  11 +
 drivers/gpu/drm/i915/display/intel_bios.c          |  92 +++++--
 drivers/gpu/drm/i915/display/intel_de.c            | 267 ++++++++++++++++-=
----
 drivers/gpu/drm/i915/display/intel_de.h            |  40 ++-
 drivers/gpu/drm/i915/display/intel_display_core.h  |  19 +-
 .../gpu/drm/i915/display/intel_display_params.c    |   2 +-
 drivers/gpu/drm/i915/display/intel_display_trace.h |  25 ++
 drivers/gpu/drm/i915/display/intel_display_types.h |  12 +-
 drivers/gpu/drm/i915/display/intel_dp.c            |  90 +++++--
 drivers/gpu/drm/i915/display/intel_dp_hdcp.c       |   4 +-
 .../gpu/drm/i915/display/intel_dp_link_training.c  |  16 +-
 .../gpu/drm/i915/display/intel_dsi_dcs_backlight.c |   1 +
 drivers/gpu/drm/i915/display/intel_fbc_regs.h      |   7 -
 drivers/gpu/drm/i915/display/intel_fdi.c           |   3 +-
 drivers/gpu/drm/i915/display/intel_gmbus.c         | 172 +++++++------
 drivers/gpu/drm/i915/display/intel_hdmi.c          | 146 +++++++----
 drivers/gpu/drm/i915/display/intel_hdmi.h          |   5 +
 drivers/gpu/drm/i915/display/intel_hotplug.c       |   4 +-
 drivers/gpu/drm/i915/display/intel_initial_plane.c |   4 +
 drivers/gpu/drm/i915/display/intel_modeset_setup.c |  24 +-
 drivers/gpu/drm/i915/display/intel_modeset_setup.h |   1 +
 drivers/gpu/drm/i915/display/intel_parent.c        |   5 +
 drivers/gpu/drm/i915/display/intel_parent.h        |   1 +
 drivers/gpu/drm/i915/display/intel_pch_refclk.c    | 144 +++--------
 drivers/gpu/drm/i915/display/intel_plane.c         |  42 ++--
 drivers/gpu/drm/i915/display/intel_pps.c           |  59 +++--
 drivers/gpu/drm/i915/display/intel_pps.h           |   2 +-
 drivers/gpu/drm/i915/display/intel_psr.c           |  18 +-
 drivers/gpu/drm/i915/display/intel_psr_regs.h      |   4 +-
 drivers/gpu/drm/i915/display/intel_quirks.c        |  14 ++
 drivers/gpu/drm/i915/display/intel_quirks.h        |   1 +
 drivers/gpu/drm/i915/display/intel_sbi.c           |  12 +
 drivers/gpu/drm/i915/display/intel_sbi.h           |   2 +
 drivers/gpu/drm/i915/display/intel_vdsc.c          |  10 +-
 drivers/gpu/drm/i915/gt/intel_gt_pm_debugfs.c      |  14 +-
 drivers/gpu/drm/i915/gt/intel_gt_regs.h            |   7 +
 drivers/gpu/drm/i915/gt/intel_workarounds.c        |   2 -
 drivers/gpu/drm/i915/gvt/Makefile                  |  48 ++--
 .../gpu/drm/i915/gvt/{kvmgt.c =3D> kvmgt_module.c}   |   0
 drivers/gpu/drm/i915/i915_driver.c                 |   6 +
 drivers/gpu/drm/i915/i915_initial_plane.c          |   1 -
 drivers/gpu/drm/i915/i915_reg.h                    |  19 +-
 drivers/gpu/drm/i915/intel_uncore.c                |  27 ++-
 drivers/gpu/drm/i915/intel_uncore.h                |  10 +-
 drivers/gpu/drm/i915/pxp/intel_pxp_tee.c           |   7 +-
 .../gpu/drm/xe/compat-i915-headers/intel_uncore.h  |  72 ------
 .../xe/compat-i915-headers/intel_uncore_trace.h    |   6 -
 drivers/gpu/drm/xe/display/xe_display.c            |  11 +-
 drivers/gpu/drm/xe/xe_device_types.h               |  15 --
 include/drm/drm_edid.h                             |  14 +-
 include/drm/intel/display_parent_interface.h       |   3 +
 include/drm/intel/intel_gmd_interrupt_regs.h       |  14 +-
 58 files changed, 1013 insertions(+), 636 deletions(-)
 rename drivers/gpu/drm/i915/gvt/{kvmgt.c =3D> kvmgt_module.c} (100%)
 delete mode 100644 drivers/gpu/drm/xe/compat-i915-headers/intel_uncore.h
 delete mode 100644 drivers/gpu/drm/xe/compat-i915-headers/intel_uncore_tra=
ce.h

--=20
Jani Nikula, Intel
