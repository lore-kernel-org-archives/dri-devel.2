Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 489C3606A33C
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 17:36:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ay+56nZP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 722C11132A4;
	Thu, 17 Dec 2026 17:36:51 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3860F113278;
 Thu, 17 Dec 2026 17:36:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797529003; x=1829065003;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=SoSsGADUQ9W5u07QS2yrkDAi5XzYmPsWwhwOV17K9Qs=;
 b=Ay+56nZPDrCd01joYaS8SQdnwwPr4siqOreoGpReLSTxZtgOQLyFSXwz
 WvZvXerhkUhj49AIxofYWHif4XHVThl7U0aRFYaQOcv6WenSqO2m93ShS
 XNHAKMlXEC4kZbyav+ZA1o1ibSFml1KTexHbNgVUYBQ+Bn4gm7Vvvoju+
 AK1sd5z/a26/OD2ndwVgQt2orLdgs8J4idl7wqVLK/+VGe6iZ+AFRcNYs
 xZ31iW4v3CKbheTunvCn+Ka02GMXuiYWXcW7I85SKA2aJMtbtww1vvq2L
 jAngDQ+MFVAAG2GRQczkvUDLBT9a5ub1Wx3pskBOCfrLw0yol9F2mJbHe w==;
X-CSE-ConnectionGUID: PIrS1wSeReCtadjcsrHkjA==
X-CSE-MsgGUID: 1WwYaSzpQ4645SgZMl6TaQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="1425032"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="1425032"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 09:36:22 -0800
X-CSE-ConnectionGUID: Rpjgi1TvQzeTYa6EZLVWUg==
X-CSE-MsgGUID: Vyf7t1VIRFOgyr7vnSC5Rg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17830136"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.39])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 09:36:20 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, jani.nikula@intel.com, jeevan.b@intel.com
Subject: [PATCH v4 0/4] drm/intel: add intel-display.ko kernel module
Date: Thu, 17 Dec 2026 19:36:12 +0200
Message-ID: <cover.1797528775.git.jani.nikula@intel.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert drm/i915 and drm/xe shared display code into a dedicated
intel-display.ko kernel module. Most of the details and rationale are in
patch 3 commit message.

There are still missing pieces here, including some stuff from Sashiko
reviews. Kconfig cleanups, hda, what happens on rmmod i915 or xe,
tracing on RT, etc.

But a lot could be reviewed already.

BR,
Jani.

Jani Nikula (4):
  drm/xe/display: remove xe display kunit tests
  drm: Add Kconfig.transitional for transitional Kconfig symbols
  drm/intel-display: introduce new kernel module for Intel display
  drm/i915/display: remove ifdef I915

 drivers/gpu/drm/Kconfig                       |   1 +
 drivers/gpu/drm/Kconfig.transitional          |  22 +++
 drivers/gpu/drm/Makefile                      |   1 +
 drivers/gpu/drm/i915/Kconfig                  |  15 +-
 drivers/gpu/drm/i915/Kconfig.debug            |  32 +---
 drivers/gpu/drm/i915/Makefile                 | 165 -----------------
 drivers/gpu/drm/i915/display/Kconfig          |  37 ++++
 drivers/gpu/drm/i915/display/Kconfig.debug    |  41 +++++
 drivers/gpu/drm/i915/display/Makefile         | 172 ++++++++++++++++++
 drivers/gpu/drm/i915/display/g4x_dp.h         |  18 --
 drivers/gpu/drm/i915/display/g4x_hdmi.h       |  13 --
 drivers/gpu/drm/i915/display/hsw_ips.h        |  35 ----
 .../gpu/drm/i915/display/i9xx_display_sr.c    |   2 +
 drivers/gpu/drm/i915/display/i9xx_plane.h     |  27 ---
 drivers/gpu/drm/i915/display/i9xx_wm.h        |  17 --
 drivers/gpu/drm/i915/display/intel_crt.h      |  14 --
 drivers/gpu/drm/i915/display/intel_crtc.c     |   3 +-
 drivers/gpu/drm/i915/display/intel_de.c       |   2 +-
 drivers/gpu/drm/i915/display/intel_display.c  |   2 +
 .../drm/i915/display/intel_display_debugfs.c  |   2 +-
 .../drm/i915/display/intel_display_device.c   |   4 +
 .../drm/i915/display/intel_display_driver.c   |  29 +++
 .../gpu/drm/i915/display/intel_display_irq.c  |   8 +
 .../drm/i915/display/intel_display_power.c    |   3 +
 .../drm/i915/display/intel_display_reset.c    |   4 +
 .../gpu/drm/i915/display/intel_display_rps.c  |   2 +
 .../drm/i915/display/intel_display_snapshot.c |   3 +
 .../drm/i915/display/intel_display_trace.h    |   6 +-
 .../drm/i915/display/intel_display_types.h    |   2 +-
 drivers/gpu/drm/i915/display/intel_dmc.c      |   2 +
 drivers/gpu/drm/i915/display/intel_dmc_wl.c   |   1 +
 .../drm/i915/display/intel_dp_aux_backlight.c |   2 +-
 .../gpu/drm/i915/display/intel_dp_link_caps.c |  10 -
 .../gpu/drm/i915/display/intel_dp_link_caps.h |   4 -
 .../drm/i915/display/intel_dp_link_training.c |  10 -
 .../drm/i915/display/intel_dp_link_training.h |   4 -
 .../gpu/drm/i915/display/intel_dp_tunnel.h    |   5 +-
 drivers/gpu/drm/i915/display/intel_dpio_phy.h | 104 -----------
 drivers/gpu/drm/i915/display/intel_dpt.c      |   2 +
 drivers/gpu/drm/i915/display/intel_dvo.h      |   6 -
 drivers/gpu/drm/i915/display/intel_fb.c       |   8 +
 drivers/gpu/drm/i915/display/intel_fbc.c      |   6 +-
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
 drivers/gpu/drm/i915/intel_gvt.c              |   2 +
 drivers/gpu/drm/xe/.gitignore                 |   1 -
 drivers/gpu/drm/xe/.kunitconfig-display       |  11 --
 drivers/gpu/drm/xe/Kconfig                    |  18 +-
 drivers/gpu/drm/xe/Makefile                   | 138 --------------
 drivers/gpu/drm/xe/display/tests/Makefile     |  13 --
 drivers/gpu/drm/xe/display/xe_display.c       |   2 +
 drivers/video/Kconfig                         |   3 +
 75 files changed, 397 insertions(+), 871 deletions(-)
 create mode 100644 drivers/gpu/drm/Kconfig.transitional
 create mode 100644 drivers/gpu/drm/i915/display/Kconfig
 create mode 100644 drivers/gpu/drm/i915/display/Kconfig.debug
 create mode 100644 drivers/gpu/drm/i915/display/Makefile
 delete mode 100644 drivers/gpu/drm/xe/.kunitconfig-display
 delete mode 100644 drivers/gpu/drm/xe/display/tests/Makefile


base-commit: 8edd09dce60210eccc19c11e1842f281183027a3
-- 
2.47.3

