Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDC01606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 08:58:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=pyawhM0B
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2B53810E0DA;
	Thu, 31 Dec 2026 08:58:24 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1BFE110E1C9;
 Thu, 31 Dec 2026 08:58:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:
 Subject:Cc:To:From:Date:From:Reply-To;
 bh=dq2v9oe2mWuPAjKK/ZljUEwpNr7fEoFNFUwTHceO8TI=; t=1798707497; x=2114067497; 
 b=pyawhM0BLjQY/sMfMJyFQSngqHmk743E2z2+rjMmDLidDb+LyG7+MccEck5Xh1t/hFPzA4JbYT8
 G+SovslLuE5Iv0fOHhULxHDOYM71hJckjx/Y0Sl9ZVVPLJDZ7Wvg98/qjUFrSAq4i4QbPu/oETXPM
 LJ+fHw2iqmwFYPUIU8+gSA0ISJ86NAVKZ+/J9/DTWR8nZ+QKrvsBfj2rzGpKvq4xkLICVgBdm7GqH
 YVGXFv2zN1dQ2vgV4yqTKGoqULpyQYNGChwUHlNJz+ymm1quVDpofD3euxKtxjkEcf/891Yp2TiEL
 XIX77Ogyf+Hrz6KbRwcKGCVBcfFdwmPFrxhg==;
Received: from [81.79.79.1] (helo=localhost)
 by fanzine2.igalia.com with utf8esmtpsa 
 (Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
 (envelope-from <tursulin@igalia.com>) id 1xjBzA-0000000Bf6X-41sY;
 Thu, 31 Dec 2026 09:58:13 +0100
Date: Thu, 31 Dec 2026 08:58:11 +0000
From: Tvrtko Ursulin <tursulin@igalia.com>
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
Subject: [PULL] drm-intel-next-fixes
Message-ID: <azYZI2qQyHUucAHY@localhost.localdomain>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


Hi Dave, Sima,

Some more changes on top of drm-intel-next-fixes-2026-12-24 which hasn't
been pulled yet.

In this batch only some display fixes for things like VSC DSP when
PSR/PR is enabled, fixing out of bound access in pmdemand port clock
readout and fix for HDR panels using Intel AUX HDR.

Tvrtko

drm-intel-next-fixes-2026-12-31:
- Fix VSC DSP when PSR/PR is enabled [dp] (Ankit Nautiyal)
- Avoid out of bounds access in pmdemand port clock readout [display] (Arun R Murthy)
- Fix HDR or eDP panels which use Intel AUX HDR (Yitian Shao)
The following changes since commit d38fec6627e2e412506457d1c17f38a68e9bce38:

  Merge tag 'drm-xe-next-fixes-2026-12-17' of https://gitlab.freedesktop.org/drm/xe/kernel into drm-next (2026-12-21 07:14:39 +1000)

are available in the Git repository at:

  https://gitlab.freedesktop.org/drm/i915/kernel.git tags/drm-intel-next-fixes-2026-12-31

for you to fetch changes up to 7fb62c6b1121482d6ccbaac9e7209f16739bb14a:

  drm/i915/dp: Compute VSC SDP late (2026-12-29 09:34:55 +0000)

----------------------------------------------------------------
- Fix VSC DSP when PSR/PR is enabled [dp] (Ankit Nautiyal)
- Avoid out of bounds access in pmdemand port clock readout [display] (Arun R Murthy)
- Fix HDR or eDP panels which use Intel AUX HDR (Yitian Shao)

----------------------------------------------------------------
Alan Previn (1):
      drm/i915: Fix OOB access of reset_engine_count for compute class

Ankit Nautiyal (1):
      drm/i915/dp: Compute VSC SDP late

Arun R Murthy (1):
      drm/i915/display: Use crtc->pipe for pmdemand port clock readout

Jesus Narvaez (2):
      drm/i915/huc: Validate the CPD entry offset before manifest read
      drm/i915/gsc: Validate the CPD entry offset before manifest read

Umesh Nerlige Ramappa (1):
      drm/i915/guc: Sanity check GuC-reported hwconfig table size

Ville Syrjälä (3):
      drm/i915/cdclk: Don't WARN for a missing DPLL0 override bit on SKL/derivatives
      drm/i915: Bump surface alignment to 32k on MTL for async flips
      drm/i915/fb: Fix error handling onion in intel_framebuffer_init()

Yitian Shao (5):
      drm/i915/dp: Drop LSPCON check from intel_dp_has_gamut_metadata_dip()
      drm/i915/dp: Attach HDR_OUTPUT_METADATA on eDP with TCON HDR support
      drm/i915/display: Check gamut metadata DIP support in LSPCON HDR detection
      drm/i915/dp: Always write the HDR content luminance
      drm/i915/display: Force a full modeset on HDR metadata change

 drivers/gpu/drm/i915/display/intel_atomic.c        | 19 ++++++++-
 drivers/gpu/drm/i915/display/intel_cdclk.c         | 16 ++++++--
 drivers/gpu/drm/i915/display/intel_dp.c            | 48 ++++++++++++++++++----
 .../gpu/drm/i915/display/intel_dp_aux_backlight.c  |  9 ++--
 .../gpu/drm/i915/display/intel_dp_aux_backlight.h  |  3 ++
 drivers/gpu/drm/i915/display/intel_fb.c            |  2 +-
 drivers/gpu/drm/i915/display/intel_lspcon.c        |  5 +++
 drivers/gpu/drm/i915/display/intel_modeset_setup.c |  6 +--
 drivers/gpu/drm/i915/display/skl_universal_plane.c |  9 ++++
 drivers/gpu/drm/i915/gt/uc/intel_gsc_fw.c          | 27 +++++++++---
 drivers/gpu/drm/i915/gt/uc/intel_guc_hwconfig.c    | 18 ++++++++
 drivers/gpu/drm/i915/gt/uc/intel_huc_fw.c          | 14 ++++++-
 drivers/gpu/drm/i915/i915_gpu_error.h              |  2 +-
 13 files changed, 147 insertions(+), 31 deletions(-)
