Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2F67606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 12:48:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S7LNjfGO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0816B112F39;
	Fri,  4 Dec 2026 12:48:24 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0C08A10EBE1;
 Fri,  4 Dec 2026 12:48:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796388497; x=1827924497;
 h=date:from:to:cc:subject:message-id:mime-version:
 content-transfer-encoding;
 bh=om9fH8cUsgiaInsCeC4WVTCIPfaONXrN12eIBByD7jo=;
 b=S7LNjfGOAZRzpcbCDFWoI12ZFuqb5MAHMSo7FIWHBAZD/UAaSmK+ne/D
 Fav8v43CZUTndJLHsiFIVBa2nCGgFBSHG5mCyNQwB5Nrt5YSpFhj0hzvp
 wn27zWor6gtamg7hJGJaKDmeUTsIteslJEivVJ4DKByiVgd64ZgSf5OQh
 wa/ZrHobJn2aovjQudDQJloL2m4WIfQhavMASbJRBRdJk+LFymqvZpxnz
 Iu5/i7mVkJdomQtI55U2g7NepzaR5uX/NLmLK2PMkKQvvzvjzMXWbAx9W
 aM2VFQ4ium8PWzC21nGt7xIcNChbvYwmoSJYrptugPrd8KGE9Ab7OXi/P g==;
X-CSE-ConnectionGUID: hAaWNFIlQBWDeukDcXAmcg==
X-CSE-MsgGUID: UpEfBIp1S2CqrsRdBMaByA==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5375061"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5375061"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 04:45:45 -0800
X-CSE-ConnectionGUID: I/QM26KUTJWAWdOSpgxIlw==
X-CSE-MsgGUID: 2UEz4XajTSyfDkgW0f83MA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14276896"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO fedora)
 ([10.245.245.50])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 04:45:42 -0800
Date: Fri, 4 Dec 2026 13:45:30 +0100
From: Thomas Hellstrom <thomas.hellstrom@linux.intel.com>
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
Subject: [PULL] drm-xe-next
Message-ID: <axK16j37m9KchjXJ@fedora>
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
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dave, Sima!

Here's the second PR this week towards 7.5, as discussed on #xe IRC

It's the series mentioned, and a force-probe lift of NVL-P,
plus some fixes.

Highlights:

Series
------

- Apply Wa_14028597154 to SR-IOV VF (v3)
  5/5 patches pushed
  Extends Wa_14028597154 (dummy-page backing of the low-4MB GGTT PTEs for
  each 4MB GGTT chunk) from native to SR-IOV PF and VF. Shareable GGTT nodes
  are now aligned by GGTT address rather than drm_mm offset (with a KUnit
  test), the PF provisions VF GGTT ranges in 4MB-aligned chunks, and the VF
  maps its own dummy page at probe, resume and migration. The VF also stops
  using multi-queue when the PF has disabled it in GuC.
  (Piotr Piórkowski, Varun Gupta)


Single patches
--------------

- drm/xe: Register display as the last step of probe (Nitin Gote)
- drm/xe/nvlp: Drop force_probe requirement (Gustavo Sousa)
- drm/xe/guc: Don't send the multi-queue disable KLV to the media GT (Piotr Piórkowski)
- drm/xe: Delay preempt fence retries during VF migration recovery (Tomasz Lis)

Thanks,
Thomas

The following changes since commit d2d544ad2d8c0c0edc344e7f49d774c4f68dc9b1:

  drm/xe/debugfs: Fix the indentation of a return statement (2026-12-03 10:00:36 -0500)

are available in the Git repository at:

  https://gitlab.freedesktop.org/drm/xe/kernel.git tags/drm-xe-next-2026-12-04

for you to fetch changes up to 8b89a8e9b003fce11009009b1a3be677969a6f54:

  drm/xe/pf: Extract helper to reset VFs provisioning (2026-12-04 12:32:36 +0100)

----------------------------------------------------------------
Driver Changes:
- drm/xe: Register display as the last step of probe (Nitin Gote)
- drm/xe/nvlp: Drop force_probe requirement (Gustavo Sousa)
- drm/xe/guc: Don't send the multi-queue disable KLV to the media GT (Piotr Piórkowski)
- drm/xe/xe3p_lpg: Apply Wa_14028597154 to SR-IOV VF (Varun Gupta)
- drm/xe/xe3p_lpg: Apply Wa_14028597154 to SR-IOV PF (Varun Gupta)
- drm/xe/tests: Test shareable GGTT alignment by GGTT address (Piotr Piórkowski)
- drm/xe/ggtt: Align shareable GGTT nodes by GGTT address (Piotr Piórkowski)
- drm/xe/vf: Don't use multi-queue if it is disabled in GuC (Piotr Piórkowski)
- drm/xe: Delay preempt fence retries during VF migration recovery (Tomasz Lis)

----------------------------------------------------------------
Gustavo Sousa (1):
      drm/xe/nvlp: Drop force_probe requirement

Nitin Gote (1):
      drm/xe: Register display as the last step of probe

Piotr Piórkowski (8):
      drm/xe/vf: Don't use multi-queue if it is disabled in GuC
      drm/xe/ggtt: Align shareable GGTT nodes by GGTT address
      drm/xe/tests: Test shareable GGTT alignment by GGTT address
      drm/xe/guc: Don't send the multi-queue disable KLV to the media GT
      drm/xe/pf: Share SR-IOV config unit helpers
      drm/xe/pf: Allow to configure execution quantum for range of VFs
      drm/xe/pf: Allow to configure preemption timeout for range of VFs
      drm/xe/pf: Extract helper to reset VFs provisioning

Tomasz Lis (1):
      drm/xe: Delay preempt fence retries during VF migration recovery

Varun Gupta (2):
      drm/xe/xe3p_lpg: Apply Wa_14028597154 to SR-IOV PF
      drm/xe/xe3p_lpg: Apply Wa_14028597154 to SR-IOV VF

 drivers/gpu/drm/xe/tests/xe_ggtt_kunit.c    |  24 ++
 drivers/gpu/drm/xe/xe_device.c              |  16 +-
 drivers/gpu/drm/xe/xe_ggtt.c                | 428 +++++++++++++++++++++++++---
 drivers/gpu/drm/xe/xe_ggtt.h                |   3 +-
 drivers/gpu/drm/xe/xe_gt.h                  |  10 +
 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c  |  99 +++++--
 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h  |   5 +
 drivers/gpu/drm/xe/xe_gt_sriov_vf.c         |  75 ++++-
 drivers/gpu/drm/xe/xe_gt_sriov_vf.h         |   1 +
 drivers/gpu/drm/xe/xe_guc.c                 |   2 +
 drivers/gpu/drm/xe/xe_guc_ads.c             |   5 +-
 drivers/gpu/drm/xe/xe_pci.c                 |   3 +-
 drivers/gpu/drm/xe/xe_preempt_fence.c       |  19 +-
 drivers/gpu/drm/xe/xe_preempt_fence_types.h |   4 +-
 drivers/gpu/drm/xe/xe_sriov_pf_helpers.h    |  37 +++
 drivers/gpu/drm/xe/xe_sriov_pf_provision.c  |  24 +-
 16 files changed, 653 insertions(+), 102 deletions(-)
