Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 993F7606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 13:38:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jIdOlCiC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EFC8210E9DF;
	Thu, 17 Dec 2026 13:38:05 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E42C610E274;
 Thu, 17 Dec 2026 13:37:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797514680; x=1829050680;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=HS1reKiC9gT6nc+BgCSw1edSoNnBlvWqXOu0xsb6U3k=;
 b=jIdOlCiC8jws5y860iIIgzcGZBp4lSmnDiJrBYTx1P2GOyMxDPQmONGi
 v/6kGpNnhWBiVfdIxMzu1OlN7Oe7ega0Cx05DJJTvxLEPm6GdH4bm2qsC
 ybbqig2MnI7PU9FH1HjT0S6Eofe7NDkvL/o0N8CaokQNc8QUPl8avY1Bu
 R+zNFjU7BeoGnBcJVNyUAJH1hcIOe7aqDnpKt0swBT2fWqjdnvCItleoU
 cxuxdas0iyhXtGMOtc9wVoWT9THrvYjElHbik7fjxb0hq3xCnn7zMyk3D
 HymxT41sH9S8ZnLOaIBhaW06Xwp9DL7FakepdqA3Kb0+2HzQxFuTnECqq A==;
X-CSE-ConnectionGUID: Kr6K7nEESnGcOxQdYIKQwg==
X-CSE-MsgGUID: bNv9AphCTsiRaKj3fumNbA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6594085"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6594085"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 05:38:00 -0800
X-CSE-ConnectionGUID: 0YuWWwk5QkG0E84sln8SnA==
X-CSE-MsgGUID: auFztlVDSoCISUdTYgUNEQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17733973"
Received: from slindbla-desk.ger.corp.intel.com (HELO fedora)
 ([10.245.245.162])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 05:37:58 -0800
From: =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>
To: intel-xe@lists.freedesktop.org
Cc: =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Natalie Vock <nat@pixelcluster.dev>,
 Arun Pravin <arunpravin.paneerselvam@amd.com>,
 Matthew Auld <matthew.auld@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>,
 dri-devel@lists.freedesktop.org
Subject: [PATCH v2 0/6] drm/ttm,
 drm/xe: Rework shrinker backup and fix TTM partial backups
Date: Thu, 17 Dec 2026 14:37:29 +0100
Message-ID: <20261217133735.39501-1-thomas.hellstrom@linux.intel.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the TTM shrinker backs up a ttm_tt, order-0 pages may dip into the
kernel memory reserves to allocate the shmem destination folios, also
when writeback isn't requested. That only exchanges TTM pages for dirty
shmem pages, while shmem metadata memory usage may grow, rather than
relieving the memory pressure the shrinker is trying to relieve.

This series makes backup dip into the kernel reserves only while
requesting writeback of the dirty shmem pages, and never if the
shrinker context doesn't allow writeback, as in direct reclaim. As a
consequence, a backup is more likely to stop part way through when
running out of memory. A failed restore can likewise leave some pages
resident and some backed up. The ttm_tt has no way to represent such a
partially backed-up state, so its status and the driver's shrinker
accounting can become inconsistent, and the expected increase in
partial backups makes that more important to handle.

The series therefore introduces TTM_TT_FLAG_PARTIAL, which allows a tt
to be partially backed up, keeping track of the pages that were
already backed up and the pages that are still resident, and converts
the Xe shrinker accounting to track the number of remaining resident
pages. Finally, the Xe shrinker is made to stop when backup runs out
of memory, and to only defer shrinking work that a more capable
reclaim context might be able to do.

Patch 1 stops marking backed-up shmem folios accessed.
Patch 2 is a pure refactor of the Xe shrinker account helpers.
Patch 3 introduces TTM_TT_FLAG_PARTIAL and the matching Xe accounting.
Patch 4 ensures backup only dips into the kernel reserves while
requesting writeback, splitting the writeback flag into may_writeback
and force_writeback.
Patch 5 makes TTM report -ENOMEM from backup, so that the Xe shrinker
stops rather than trying further bos.
Patch 6 makes the Xe shrinker defer work only when a more capable
reclaim context might do it, avoiding excessive deferred shrinking.

v2:
- Renamed the series from "drm/ttm, drm/xe: Support partially
  backed-up ttm_tts" to reflect the extended scope.
- Patch 1: Add Reviewed-by from Matthew Brost.
- Patch 3: Fix DMA mapping, flag and accounting issues on failed
  backup and restore. (Sashiko, kernel test robot)
- Patch 4: Only dip into the kernel reserves with writeback, and only
  for order-0 pages. (Sashiko, Natalie Vock)
- Patch 5: New patch. Stop the xe shrinker when backup runs out of
  memory.
- Patch 6: New patch. Don't defer xe shrinker work that a more capable
  reclaim context can't do either.

Not addressed: Sashiko noted that xe_bo_shrink() adds a bo's pages to
the scanned count before trying to shrink it, so bos that fail with
-EBUSY in the first, non-writeback, xe shrinker pass may use up the
scan budget and skip the later passes. That behaviour is pre-existing
and not changed by this series, so it's left for a separate fix.

Testing:
- W=1 build, checkpatch and kernel-doc are clean.
- TTM and Xe KUnit tests pass.
- The partial backup and restore paths are exercised by the
  shrink-fault-inject* subtests of the xe_bo_shrink IGT test, posted
  separately, using the TTM backup_fault_inject debugfs attribute. They
  need CONFIG_FAULT_INJECTION and CONFIG_FAULT_INJECTION_DEBUG_FS. The
  may_writeback retry in patch 4 is only hit statistically by that test.

IGT test: https://patchwork.freedesktop.org/series/176563/

Test-with: 20261021123315.10033-1-thomas.hellstrom@linux.intel.com

AI tool use: an AI coding assistant was used for review and for
drafting parts of the implementation and commit messages. The author has
reviewed and takes responsibility for all of the changes.

Thomas Hellström (6):
  drm/ttm: Don't mark backed-up shmem folios accessed
  drm/xe/bo: Pass page and tt counts to the shrinker account helpers
  drm/ttm, drm/xe: Introduce TTM_TT_FLAG_PARTIAL for partially backed-up
    tts
  drm/ttm, drm/xe: Gate reserve-dipping backup on may_writeback
  drm/ttm: Stop shrinking when out of backup memory
  drm/xe: Only defer shrinker work a more capable context might do

 drivers/gpu/drm/ttm/ttm_backup.c        |   1 -
 drivers/gpu/drm/ttm/ttm_bo.c            |   5 +-
 drivers/gpu/drm/ttm/ttm_bo_util.c       |  16 +-
 drivers/gpu/drm/ttm/ttm_pool.c          | 198 +++++++++++++++++++++---
 drivers/gpu/drm/ttm/ttm_pool_internal.h |   4 +
 drivers/gpu/drm/ttm/ttm_tt.c            |  35 ++++-
 drivers/gpu/drm/xe/tests/xe_bo.c        |   6 +-
 drivers/gpu/drm/xe/xe_bo.c              | 122 +++++++++++----
 drivers/gpu/drm/xe/xe_bo.h              |   7 +-
 drivers/gpu/drm/xe/xe_shrinker.c        | 122 ++++++++++++---
 include/drm/ttm/ttm_bo.h                |   7 +-
 include/drm/ttm/ttm_tt.h                |  53 +++++--
 12 files changed, 472 insertions(+), 104 deletions(-)

-- 
2.56.1

