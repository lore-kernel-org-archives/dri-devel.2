Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CCCF606A323
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 07:47:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VmKSAdFg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AC76F10E4D5;
	Thu, 10 Dec 2026 07:47:30 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E791910E15C;
 Thu, 10 Dec 2026 07:47:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796888845; x=1828424845;
 h=date:from:to:cc:subject:message-id:mime-version;
 bh=1kTlm25nl5c6E9m92jbldyMuV+IVeVKmYbu4NqsupjE=;
 b=VmKSAdFgYxqZJ48z++oI5OSEiLWH21Xnz+toKI2NeoxLLx2UT8dtaMzA
 dYlHaQIyZXk4xO/LXLfTdFE8fvdoPglT8ZpGnk/UElqzbi52YftntUF/z
 nWdW3uNfxdRF3GVfocT8KUxFbGyXIPzwl7VIXNXRJ1AaGPaN9wDe8y9do
 3gRHUDaHrS53Pp9bonpnELCA1WoTer4w0p6+0Z47+7NH6IaWhSZBFW5Cv
 +OFFNYKipXuN3oPKo4qMtLHgQSg22ShzoshjmJhrLgpZE6YNgdsI7cNzw
 gAS+iqtbUlGz+kPoMVyA0kaH5KFG6OsiIFw0n6p8S2pNP3R7bo4VJMpNv A==;
X-CSE-ConnectionGUID: x/v0r9wSS06K7thK3AD93w==
X-CSE-MsgGUID: Krg3d0DhRKqkBD2SEhVNtg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5902992"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5902992"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 23:47:24 -0800
X-CSE-ConnectionGUID: RF0nZ6eIT5GWNA8qnY6i+A==
X-CSE-MsgGUID: mXOPmKH2RJWVkraXM2X8Pg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="17465552"
Received: from hrotuna-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.245.215])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 23:47:20 -0800
Date: Thu, 10 Dec 2026 09:47:18 +0200
From: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
To: Dave Airlie <airlied@gmail.com>, Simona Vetter <simona.vetter@ffwll.ch>
Cc: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Tvrtko Ursulin <tursulin@ursulin.net>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, Uma Shankar <uma.shankar@intel.com>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Matthew Brost <matthew.brost@intel.com>,
 Thomas =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>,
 Oded Gabbay <ogabbay@kernel.org>, dri-devel@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dim-tools@lists.freedesktop.org
Subject: [PULL] drm-intel-fixes
Message-ID: <axpZBoAxf2l7d99J@jlahtine-mobl>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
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
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dave & Sima,

Here goes drm-intel-fixes PR towards v7.4-rc7.

Most importantly a kernel deadlock fix for PMU, then couple of
display blank/flickering fixes and non-atomic sanitization fix.
The rest is AI security scanning fixes.

Regards, Joonas

***

drm-intel-fixes-2026-12-10:

- Fix GitLab #16984: Kernel deadlock during PMU use
- Fix GitLab #15671: Black screen during plymouth
- Fix panel flickering on some panels with Panel Replay
- Guard GuC code against rogue firmware
- Guard PXP component access against rmmod
- Refresh global display state after non-atomic sanitization

The following changes since commit 292ac9b693fa0ccb541abb54c60a8507507ce364:

  Linux 7.4-rc6 (2026-12-06 14:33:56 -0800)

are available in the Git repository at:

  https://gitlab.freedesktop.org/drm/i915/kernel.git tags/drm-intel-fixes-2026-12-10

for you to fetch changes up to a36b5f39809d551ff3443c1b49179f6090b1bb37:

  drm/i915/guc: Reject unsolicited deregister-done G2H (2026-12-09 09:33:57 +0200)

----------------------------------------------------------------

- Fix GitLab #16984: Kernel deadlock during PMU use
- Fix GitLab #15671: Black screen during plymouth
- Fix panel flickering on some panels with Panel Replay
- Guard GuC code against rogue firmware
- Guard PXP component access against rmmod
- Refresh global display state after non-atomic sanitization

----------------------------------------------------------------
Daniele Ceraolo Spurio (2):
      drm/i915/pxp: access the component data under lock when sending IO messages
      drm/i915/pxp: access the component data under lock when sending stream messages

Hanson Wang (1):
      drm/i915/display: Refresh global state after non-atomic sanitization

Lee Shawn C (1):
      drm/i915/alpm: Fix tCDS multiplier in AUX-less wake time

Suraj Kandpal (1):
      drm/i915/backlight: Convert GOP PWM level to nits for VESA luminance

Umesh Nerlige Ramappa (4):
      drm/i915/guc: Use a delayed wakeref put in guc_engine_busyness()
      drm/i915/pmu: Use a delayed wakeref put in get_rc6()
      drm/i915/guc: Range check GuC-provided engine class and instance
      drm/i915/guc: Reject unsolicited deregister-done G2H

 drivers/gpu/drm/i915/display/intel_alpm.c          |  4 +--
 .../gpu/drm/i915/display/intel_dp_aux_backlight.c  | 23 ++++++++++++++--
 drivers/gpu/drm/i915/display/intel_initial_plane.c |  4 +++
 drivers/gpu/drm/i915/display/intel_modeset_setup.c | 24 ++++++++++++++---
 drivers/gpu/drm/i915/display/intel_modeset_setup.h |  1 +
 drivers/gpu/drm/i915/gt/intel_gt_pm.h              | 24 +++++++++++++++++
 drivers/gpu/drm/i915/gt/uc/intel_guc_submission.c  | 31 +++++++++++++++++++---
 drivers/gpu/drm/i915/i915_pmu.c                    | 11 +++++++-
 drivers/gpu/drm/i915/pxp/intel_pxp_tee.c           |  7 +++--
 9 files changed, 115 insertions(+), 14 deletions(-)
