Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13105606A320
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 09:26:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=WwGcA5Ot
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3042A10FE52;
	Thu, 24 Dec 2026 09:26:50 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EBC7A10FE51;
 Thu, 24 Dec 2026 09:26:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:
 Subject:Cc:To:From:Date:From:Reply-To;
 bh=Q5NoQeMgj3mjhvtCdaxy7wOpXJ7fqBACk7EP9LJRwSo=; t=1798104403; x=2113464403; 
 b=WwGcA5Ot5b1c6PHNY7r5MltDXgrnl2xvVGS0GbzAVrGPoIkiJ69uVwRiNAVA9AOJzoGsOBxvndy
 iJjGXzrDpve1U14ucZH/Kjau6/NbQeSTZE5LqBXsm1JvvanV59ysohay/pjZjgMhqhBmFC+CyPX2r
 VF3RlAyJ/3OHwivLJXybCYyu41Fx8hoDB/O4Gmiy0a1ZO4atvNIEdoLalhvbXtJOF92APS59BANyM
 lfem/6dUgdPSgH7SGAPmBMfEn/1+D+vyyHro01CgWe3rHWgWaqAC16OlKUb+w+FNIN/WGPqMMWt9U
 TzSvV5BlzKYcNGQceZKvDh9o+GTMGpfrXzNQ==;
Received: from [81.79.79.1] (helo=localhost)
 by fanzine2.igalia.com with utf8esmtpsa 
 (Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
 (envelope-from <tursulin@igalia.com>) id 1xgf5o-00000009kZP-28AG;
 Thu, 24 Dec 2026 10:26:36 +0100
Date: Thu, 24 Dec 2026 09:26:35 +0000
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
Message-ID: <ayzlSyIkZ1RIC2pt@localhost.localdomain>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


Hi Dave, Sima,

A misc collection of fixes for the merge window, mostly security stuff
and two in display.

Thanks,

Tvrtko

drm-intel-next-fixes-2026-12-24:
- Sanity check GuC-reported hwconfig table size [guc] (Umesh Nerlige Ramappa)
- Don't WARN for a missing DPLL0 override bit on SKL/derivatives [cdclk] (Ville Syrjälä)
- Validate the CPD entry offset before manifest read [huc] (Jesus Narvaez)
- Validate the CPD entry offset before manifest read [gsc] (Jesus Narvaez)
- Fix OOB access of reset_engine_count for compute class (Alan Previn)
- Bump surface alignment to 32k on MTL for async flips (Ville Syrjälä)
- Fix error handling onion in intel_framebuffer_init() [fb] (Ville Syrjälä)
The following changes since commit d38fec6627e2e412506457d1c17f38a68e9bce38:

  Merge tag 'drm-xe-next-fixes-2026-12-17' of https://gitlab.freedesktop.org/drm/xe/kernel into drm-next (2026-12-21 07:14:39 +1000)

are available in the Git repository at:

  https://gitlab.freedesktop.org/drm/i915/kernel.git tags/drm-intel-next-fixes-2026-12-24

for you to fetch changes up to 360a577d91c4c9e46d4b4d1de6952186819c95ac:

  drm/i915/fb: Fix error handling onion in intel_framebuffer_init() (2026-12-22 09:23:29 +0000)

----------------------------------------------------------------
- Sanity check GuC-reported hwconfig table size [guc] (Umesh Nerlige Ramappa)
- Don't WARN for a missing DPLL0 override bit on SKL/derivatives [cdclk] (Ville Syrjälä)
- Validate the CPD entry offset before manifest read [huc] (Jesus Narvaez)
- Validate the CPD entry offset before manifest read [gsc] (Jesus Narvaez)
- Fix OOB access of reset_engine_count for compute class (Alan Previn)
- Bump surface alignment to 32k on MTL for async flips (Ville Syrjälä)
- Fix error handling onion in intel_framebuffer_init() [fb] (Ville Syrjälä)

----------------------------------------------------------------
Alan Previn (1):
      drm/i915: Fix OOB access of reset_engine_count for compute class

Jesus Narvaez (2):
      drm/i915/huc: Validate the CPD entry offset before manifest read
      drm/i915/gsc: Validate the CPD entry offset before manifest read

Umesh Nerlige Ramappa (1):
      drm/i915/guc: Sanity check GuC-reported hwconfig table size

Ville Syrjälä (3):
      drm/i915/cdclk: Don't WARN for a missing DPLL0 override bit on SKL/derivatives
      drm/i915: Bump surface alignment to 32k on MTL for async flips
      drm/i915/fb: Fix error handling onion in intel_framebuffer_init()

 drivers/gpu/drm/i915/display/intel_cdclk.c         | 16 +++++++++----
 drivers/gpu/drm/i915/display/intel_fb.c            |  2 +-
 drivers/gpu/drm/i915/display/skl_universal_plane.c |  9 ++++++++
 drivers/gpu/drm/i915/gt/uc/intel_gsc_fw.c          | 27 ++++++++++++++++++----
 drivers/gpu/drm/i915/gt/uc/intel_guc_hwconfig.c    | 18 +++++++++++++++
 drivers/gpu/drm/i915/gt/uc/intel_huc_fw.c          | 14 +++++++++--
 drivers/gpu/drm/i915/i915_gpu_error.h              |  2 +-
 7 files changed, 75 insertions(+), 13 deletions(-)
