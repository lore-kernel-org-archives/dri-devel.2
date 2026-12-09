Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66DAB606A32F
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 11:19:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UVU06ZpS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C17D410E582;
	Wed,  9 Dec 2026 11:19:12 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0ED8410E582;
 Wed,  9 Dec 2026 11:19:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796815148; x=1828351148;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=Ve4rKj9AxTFBJQ1Mginb/U8tBa+kx8OMjRh86X6jTDU=;
 b=UVU06ZpSG9Kat6FSUFwDy6AisO13hC9NxiPHlsbhtk7yiolnkDNCanTq
 HS6BEr8+4sVrNH1fp3xrCtf7e7UJOOhtEZ9g48uD8hpFMY99HWjfLHGeS
 6YRK3Y35Y1xe2pYM5VkeM3CN1cKwoZvcXylneuDGukykz0Bz3fLrhx96y
 nj+Ti6SByUgSOwvNa2FlqohQwhIykbPobc7PxlXZ3SKNHgAnaU59DecpG
 81IhY1NpLVn/94bQN0XONX7xRFoJJl/Epx+XVwxj5Xr1TeCzBm/D8Zhel
 vIQ58A56GNt0cedhErbFTHE4FEJiXFqMAmdqWUNFvsAbyDXUZW9MtMzFu w==;
X-CSE-ConnectionGUID: s2Xh0GaSSLGa9eQ5ufiuaA==
X-CSE-MsgGUID: eERl4boSTQqH4zFYCs59Ow==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="537550"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="537550"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 03:19:07 -0800
X-CSE-ConnectionGUID: rqS5qMa9TwGo0tKvh8+cQA==
X-CSE-MsgGUID: KZK2Y7j9Q+mtJPvVuQ1K9g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15032345"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.245.42])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 03:19:05 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org,
	jani.nikula@intel.com
Subject: [PATCH 0/9] drm/intel: add intel-display.ko kernel module (v2)
Date: Wed,  9 Dec 2026 13:18:51 +0200
Message-ID: <cover.1796814624.git.jani.nikula@intel.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert drm/i915 and drm/xe shared display code into a dedicated
intel-display.ko kernel module.

The first four patches have been sent separately, and should be reviewed
in their own threads [1] and [2]. They're included here only because
they make this series easier.

The details are still a little bit in of a flux, and there wasn't really
any review the last time around, so I haven't bothered with all the
changelogs. But seems like we could start review pretty soon.

Something not included here is a cleanup of all the kconfig options. For
example, i915 and xe select and depend on all kinds of display stuff
that should be moved under display.

BR,
Jani.


[1] https://lore.kernel.org/r/20261203124025.3616-1-ville.syrjala@linux.intel.com
[2] https://lore.kernel.org/r/20261209105209.1546943-1-jani.nikula@intel.com

Test-with: 20261124044559.897167-1-jeevan.b@intel.com

Jani Nikula (7):
  drm/i915: add shared register definition file
  drm/xe: remove final compat i915 header
  drm/xe/display: remove xe display kunit tests
  drm: Add Kconfig.transitional for transitional Kconfig symbols
  drm/intel-display: introduce new kernel module for Intel display
  drm/intel-display: use intel_display for TRACE_SYSTEM
  drm/i915/display: remove ifdef I915

Ville Syrjälä (2):
  drm/xe: Enable unclaimed register detection on xe for pre-LNL
  drm/i915/de: Nuke driver_is_i915()

 MAINTAINERS                                   |   1 -
 drivers/gpu/drm/Kconfig                       |   1 +
 drivers/gpu/drm/Kconfig.transitional          |  14 ++
 drivers/gpu/drm/Makefile                      |   1 +
 drivers/gpu/drm/i915/Kconfig                  |  15 +-
 drivers/gpu/drm/i915/Makefile                 | 165 -----------------
 drivers/gpu/drm/i915/display/Kconfig          |  44 +++++
 drivers/gpu/drm/i915/display/Makefile         | 172 ++++++++++++++++++
 drivers/gpu/drm/i915/display/g4x_dp.h         |  18 --
 drivers/gpu/drm/i915/display/g4x_hdmi.h       |  13 --
 drivers/gpu/drm/i915/display/hsw_ips.h        |  35 ----
 .../gpu/drm/i915/display/i9xx_display_sr.c    |   2 +
 drivers/gpu/drm/i915/display/i9xx_plane.h     |  27 ---
 drivers/gpu/drm/i915/display/i9xx_wm.h        |  17 --
 drivers/gpu/drm/i915/display/intel_crt.h      |  14 --
 drivers/gpu/drm/i915/display/intel_crtc.c     |   1 +
 drivers/gpu/drm/i915/display/intel_de.c       |  49 ++---
 drivers/gpu/drm/i915/display/intel_display.c  |   2 +
 .../drm/i915/display/intel_display_device.c   |   4 +
 .../drm/i915/display/intel_display_driver.c   |  29 +++
 .../gpu/drm/i915/display/intel_display_irq.c  |   8 +
 .../drm/i915/display/intel_display_power.c    |   3 +
 .../drm/i915/display/intel_display_reg_defs.h |   7 +-
 .../drm/i915/display/intel_display_reset.c    |   4 +
 .../gpu/drm/i915/display/intel_display_rps.c  |   2 +
 .../drm/i915/display/intel_display_snapshot.c |   3 +
 .../drm/i915/display/intel_display_trace.h    |   6 +-
 drivers/gpu/drm/i915/display/intel_dmc.c      |   2 +
 drivers/gpu/drm/i915/display/intel_dmc_wl.c   |   1 +
 .../gpu/drm/i915/display/intel_dp_link_caps.c |  10 -
 .../gpu/drm/i915/display/intel_dp_link_caps.h |   4 -
 .../drm/i915/display/intel_dp_link_training.c |  10 -
 .../drm/i915/display/intel_dp_link_training.h |   4 -
 .../gpu/drm/i915/display/intel_dp_tunnel.h    |   5 +-
 drivers/gpu/drm/i915/display/intel_dpio_phy.h | 104 -----------
 drivers/gpu/drm/i915/display/intel_dpt.c      |   2 +
 drivers/gpu/drm/i915/display/intel_dvo.h      |   6 -
 drivers/gpu/drm/i915/display/intel_fb.c       |   8 +
 drivers/gpu/drm/i915/display/intel_fbdev.c    |   1 +
 .../gpu/drm/i915/display/intel_frontbuffer.c  |   6 +
 drivers/gpu/drm/i915/display/intel_gmbus.c    |   1 +
 drivers/gpu/drm/i915/display/intel_hotplug.c  |   3 +
 .../gpu/drm/i915/display/intel_lpe_audio.h    |  18 --
 drivers/gpu/drm/i915/display/intel_lvds.h     |  19 --
 drivers/gpu/drm/i915/display/intel_opregion.c |   3 +
 drivers/gpu/drm/i915/display/intel_overlay.c  |   4 +
 .../gpu/drm/i915/display/intel_pch_display.h  |  53 ------
 .../gpu/drm/i915/display/intel_pch_refclk.c   |   1 +
 .../gpu/drm/i915/display/intel_pch_refclk.h   |  23 ---
 drivers/gpu/drm/i915/display/intel_pps.c      |   1 +
 drivers/gpu/drm/i915/display/intel_sbi.c      |   2 +
 drivers/gpu/drm/i915/display/intel_sdvo.h     |  13 --
 drivers/gpu/drm/i915/display/intel_sprite.h   |   8 -
 .../gpu/drm/i915/display/intel_sprite_uapi.c  |   1 +
 drivers/gpu/drm/i915/display/intel_tv.h       |   6 -
 drivers/gpu/drm/i915/display/intel_vblank.c   |  10 -
 drivers/gpu/drm/i915/display/tests/Makefile   |   2 +-
 .../i915/display/tests/intel_dp_link_test.c   |   5 -
 drivers/gpu/drm/i915/display/vlv_clock.c      |   2 +
 drivers/gpu/drm/i915/display/vlv_clock.h      |  23 ---
 drivers/gpu/drm/i915/display/vlv_dsi.h        |  13 --
 drivers/gpu/drm/i915/display/vlv_dsi_pll.h    |  14 --
 drivers/gpu/drm/i915/i915_module.c            |   2 +
 drivers/gpu/drm/i915/i915_reg_defs.h          |   8 +-
 drivers/gpu/drm/i915/intel_gvt.c              |   2 +
 drivers/gpu/drm/xe/Kconfig                    |  18 +-
 drivers/gpu/drm/xe/Makefile                   | 141 +-------------
 .../xe/compat-i915-headers/i915_reg_defs.h    |   6 -
 drivers/gpu/drm/xe/display/tests/Makefile     |  13 --
 drivers/gpu/drm/xe/display/xe_display.c       |   2 +
 drivers/video/Kconfig                         |   3 +
 include/drm/intel/reg_type.h                  |  15 ++
 72 files changed, 384 insertions(+), 871 deletions(-)
 create mode 100644 drivers/gpu/drm/Kconfig.transitional
 create mode 100644 drivers/gpu/drm/i915/display/Kconfig
 create mode 100644 drivers/gpu/drm/i915/display/Makefile
 delete mode 100644 drivers/gpu/drm/xe/compat-i915-headers/i915_reg_defs.h
 delete mode 100644 drivers/gpu/drm/xe/display/tests/Makefile
 create mode 100644 include/drm/intel/reg_type.h


base-commit: bc7ec1641229ac438a8fdd182c26f538d53b2b0b
-- 
2.47.3

