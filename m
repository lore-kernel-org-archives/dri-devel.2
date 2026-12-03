Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9A7F606A32C
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 10:21:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JM496LlY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 25CAF11265D;
	Thu,  3 Dec 2026 10:21:00 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5752711265A;
 Thu,  3 Dec 2026 10:20:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796293254; x=1827829254;
 h=date:from:to:cc:subject:message-id:mime-version;
 bh=NIc2sUX3krDzm/2Li0GTladFNFAkhY6LM8LxNBgJwDs=;
 b=JM496LlYqRQib7x2UUdkaP0r02tQiK3+AWFnq7m82xU7YhWCAcALiDfL
 nMaj4z+ZHw2KersPm+WWoKtLr6yecas9op4lLnDd4a5gxIMk4zNLIeEB/
 ozDw0dH3rLGqq2Le0eDQ+l56DvU5qnk9YHlFdfWT5iYK7kFsXmemb2XEZ
 sHV8QvNkHsRlSCouvn9K9a/01deZZ1cBNJFcXbL3CyNWDfHuTLt5Y+0Lk
 tAjzbELrmEjo2K+Pd7MmfqT4iP0/hV1RduR1+DwA98J/SYrYTilopjrOB
 N/TtfUMD3Nv1ITS815k7YmC9SV4/JXC4TXdMms6qk2MpuqmOUCyvePNc4 Q==;
X-CSE-ConnectionGUID: Uun2Be7BTDejErm7UJckAg==
X-CSE-MsgGUID: GT6qkw1CSxGYSTyjJTbvoQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5352866"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5352866"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 02:20:53 -0800
X-CSE-ConnectionGUID: Xyrncna7SK+b0c9SxSHe4g==
X-CSE-MsgGUID: 2RRA2OkqQlCjb2KtgxC+9w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; d="scan'208";a="14332881"
Received: from hrotuna-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.244.60])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 02:20:49 -0800
Date: Thu, 3 Dec 2026 12:20:46 +0200
From: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
To: Dave Airlie <airlied@gmail.com>, Simona Vetter <simona.vetter@ffwll.ch>
Cc: Jani Nikula <jani.nikula@linux.intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Tvrtko Ursulin <tursulin@ursulin.net>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Matthew Brost <matthew.brost@intel.com>,
 Thomas =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>,
 Oded Gabbay <ogabbay@kernel.org>, dri-devel@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dim-tools@lists.freedesktop.org
Subject: [PULL] drm-intel-fixes
Message-ID: <axFCflK68DchxFAL@jlahtine-mobl>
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dave & Sima,

Here goes the PR towards v7.4-rc6.

Most importantly a fix for RO userptr relocations, then display
fixes including two for blank screens and one refcounting fix
for folio handling.

Regards, Joonas

***

drm-intel-fixes-2026-12-03:

- Reject relocation writes to RO userptr
- Fix GitLab #17232: eDP panel stays black after s2idle
- Fix GitLab #17848: No signal on DP on ThinkPad TB5 dock
- Fix 2 PPC hscale adjustment for min CDCLK
- Refcount fixes to folio handling

The following changes since commit fe6ff8d5d675c01793b9f051d16055dd4aa75244:

  Linux 7.4-rc5 (2026-11-29 14:20:14 -0800)

are available in the Git repository at:

  https://gitlab.freedesktop.org/drm/i915/kernel.git tags/drm-intel-fixes-2026-12-03

for you to fetch changes up to 5e42db3b6a25a91d8361af84705a835f710a9c64:

  drm/i915/cdclk: Fix 2 PPC hscale adjustment for min CDCLK (2026-12-01 14:34:10 +0200)

----------------------------------------------------------------
- Reject relocation writes to RO userptr
- Fix GitLab #17232: eDP panel stays black after s2idle
- Fix GitLab #17848: No signal on DP on ThinkPad TB5 dock
- Fix 2 PPC hscale adjustment for min CDCLK
- Refcount fixes to folio handling

----------------------------------------------------------------
Frederik Schwan (1):
      drm/i915/dp: Fix source PHY updates for UHBR links with LTTPRs

Joonas Lahtinen (1):
      drm/i915: Reject relocation writes to RO userptr

Krzysztof Karas (2):
      drm/i915/gem: Count mapped pages in a folio
      drm/i915/gem: Free sg table on failure to acquire second folio

Suraj Kandpal (1):
      drm/i915/pps: Reject eDP ports whose PPS is already in use

Uma Shankar (1):
      drm/i915/cdclk: Fix 2 PPC hscale adjustment for min CDCLK

 drivers/gpu/drm/i915/display/intel_dp.c            |  12 ++-
 .../gpu/drm/i915/display/intel_dp_link_training.c  |  16 +++-
 drivers/gpu/drm/i915/display/intel_plane.c         |  42 ++++++---
 drivers/gpu/drm/i915/display/intel_pps.c           |  59 +++++++++---
 drivers/gpu/drm/i915/display/intel_pps.h           |   2 +-
 drivers/gpu/drm/i915/gem/i915_gem_execbuffer.c     |   4 +
 drivers/gpu/drm/i915/gem/i915_gem_shmem.c          | 103 ++++++++++++---------
 7 files changed, 160 insertions(+), 78 deletions(-)
