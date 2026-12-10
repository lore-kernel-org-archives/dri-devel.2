Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6F5A606A32F
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 18:19:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BJSs0RUE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3673B112D94;
	Thu, 10 Dec 2026 18:18:56 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4697D10E64F;
 Thu, 10 Dec 2026 18:18:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796926729; x=1828462729;
 h=date:from:to:cc:subject:message-id:mime-version;
 bh=hJdJ58G25rl8cezr1ryOiz2yCAHqZmfuhHY7RnfDN5Q=;
 b=BJSs0RUEqb3IDY9dj0/GtidozlsLuKnMqQNQzUH12qtzaieGibqVz21m
 IajirJ7rQ756k1HZ1bxWMn2tvl2goGB/yOsTEJKE1398WA0gLRGDhslID
 jAms094c8LDYPHegrcMaYIqikVwb7PM3X7bWWZBoGyTuMndYBf6fuZZqw
 TJV7OFXZOCfDFuoQY+RLqZxq924D7QqEr56IoCvv854TC44EMJ1mTT8cx
 z8qpTI0W1eq97gAakV4/0Gpj7YpcD/gESg79FnXvyoTQurDMDbgRFY+Gt
 t2bGfJtbgEI8xzihbAIt2ddgNL09WY5Sy9kAiaA6KdFGaDSZsFKUasxed g==;
X-CSE-ConnectionGUID: vPKUAXNFQ/Oez6AbXCimrg==
X-CSE-MsgGUID: YHaDrvyNRLKlMc3RcmBj1A==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5813590"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5813590"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 10:18:48 -0800
X-CSE-ConnectionGUID: MM8O0/nfTOiCO9JTskXpQg==
X-CSE-MsgGUID: QZVofVRZSBm8VfgypRjjQA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="17296626"
Received: from ncintean-mobl1.ger.corp.intel.com (HELO fedora)
 ([10.245.245.225])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 10:18:45 -0800
Date: Thu, 10 Dec 2026 19:18:34 +0100
From: Thomas Hellstrom <thomas.hellstrom@linux.intel.com>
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
Subject: [PULL] drm-xe-next-fixes
Message-ID: <axrs-vFKvNkJ8wDo@fedora>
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
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dave, Simona

The first drm-xe-next-fixes towards 7.5.

This is mostly new hardware enabling discussed on IRC plus the retired VRAM patch that
was needing the drm-misc-next backport.
(BTW The "Retired" naming was used by the corresponding drm_ras patches
 when they were merged. This being a follow-up.)

We're lifting the CRI force_probe. There will be a -fixes series coming up
to address its media address bit limitation. Still under review.

Thanks,
Thomas

drm-xe-next-fixes-2026-12-10:
Core Changes:
- drm/xe/nvlp: add new PCI ID (Matt Atwood)

Driver Changes:
- drm/xe/cri: Drop force_probe requirement (Daniel Charles)
- drm/xe: Expose retired VRAM pages via drm-ras (Aravind Iddamsetty)
- drm/xe: Remove the 256G VRAM limit in the identity map (Matthew Brost)
The following changes since commit 32a9c50fa39e6c60860c101cbf3c09a1db12b138:

  Merge tag 'drm-misc-next-2026-12-04' of https://gitlab.freedesktop.org/drm/misc/kernel into drm-next (2026-12-07 14:15:17 +1000)

are available in the Git repository at:

  https://gitlab.freedesktop.org/drm/xe/kernel.git tags/drm-xe-next-fixes-2026-12-10

for you to fetch changes up to 0305271b007d331df4ca0a60ce864aa31bee472f:

  drm/xe/cri: Drop force_probe requirement (2026-12-10 18:29:10 +0100)

----------------------------------------------------------------
Core Changes:
- drm/xe/nvlp: add new PCI ID (Matt Atwood)

Driver Changes:
- drm/xe/cri: Drop force_probe requirement (Daniel Charles)
- drm/xe: Expose retired VRAM pages via drm-ras (Aravind Iddamsetty)
- drm/xe: Remove the 256G VRAM limit in the identity map (Matthew Brost)

----------------------------------------------------------------
Aravind Iddamsetty (1):
      drm/xe: Expose retired VRAM pages via drm-ras

Daniel Charles (1):
      drm/xe/cri: Drop force_probe requirement

Matt Atwood (1):
      drm/xe/nvlp: add new PCI ID

Matthew Brost (1):
      drm/xe: Remove the 256G VRAM limit in the identity map

 drivers/gpu/drm/xe/xe_drm_ras.c      | 78 +++++++++++++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_drm_ras.h      |  1 +
 drivers/gpu/drm/xe/xe_migrate.c      | 83 ++++++++++++++++++++++++++++--------
 drivers/gpu/drm/xe/xe_pci.c          |  1 -
 drivers/gpu/drm/xe/xe_ras.c          |  2 +
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.c | 58 +++++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.h |  2 +
 include/drm/intel/pciids.h           |  1 +
 8 files changed, 207 insertions(+), 19 deletions(-)
