Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E8F3606A333
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 13:17:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EouMh5yf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7257310FADF;
	Tue, 22 Dec 2026 13:17:07 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D8EF710E563;
 Tue, 22 Dec 2026 13:17:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797945421; x=1829481421;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=Fie8n4m/U8ijbhEm4hf9/Te3eNQ9FgvrEEqS9QwVBnk=;
 b=EouMh5yfhAepbm3apyuywDR0USWGefp9IQegKSO+/SwwZDLn2F71fjrc
 YFCJ+LjTHnJ/LMpYvfVKYf+Vu4vbZPngamNbRv1tJVGHaLJtZ7e+Bmyx9
 HSe4+x/a01eaGQOrkRsOyNLNOY2Z0YeCpxZPd4wl3KaY3x5if/dc6jgA2
 yAoPAKo2+rXZ39lALE9JtSE/MIPSaj0fihGbQXrFhttfxeks/RHXUyxq+
 EtIuwWpy8+ecMBkgyC+8NFPE425qd6rf0JsvKT9yC+1047rbUEHns19FH
 BwmiUHv0IJRq9//8YB2bkWBDlLKGTDdjiJNNeyHu0jVOInYwj+XfhEPTO w==;
X-CSE-ConnectionGUID: uXVNjEWMSGOqtc50y+wAPg==
X-CSE-MsgGUID: a5KTp7JyTQ+rYl0wT+OuUg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7055069"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7055069"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 05:17:00 -0800
X-CSE-ConnectionGUID: aKj85j3NSe+o1BY51nlRNA==
X-CSE-MsgGUID: h2/IaZmoQkaGWLb4BO3Dag==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="20992914"
Received: from abityuts-desk1.ger.corp.intel.com (HELO fedora)
 ([10.245.244.55])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 05:16:58 -0800
From: =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>
To: intel-xe@lists.freedesktop.org
Cc: =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Natalie Vock <nat@pixelcluster.dev>,
 Arun Pravin <arunpravin.paneerselvam@amd.com>,
 Matthew Auld <matthew.auld@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>,
 dri-devel@lists.freedesktop.org
Subject: [PATCH v3 0/7] drm/ttm,
 drm/xe: Rework shrinker backup and fix TTM partial backups
Date: Tue, 22 Dec 2026 14:16:26 +0100
Message-ID: <20261222131633.187645-1-thomas.hellstrom@linux.intel.com>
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
Patch 5 makes the TTM and Xe backup interfaces report the number of
pages shrunk separately from errors, so that an error after partial
progress isn't lost.
Patch 6 makes TTM report -ENOMEM from backup, so that the Xe shrinker
stops rather than trying further bos.
Patch 7 makes the Xe shrinker defer work only when a more capable
reclaim context might do it, avoiding excessive deferred shrinking.

v3:
- P1: Add Fixes: and Cc: stable (Sashiko).
- P3: Count a partially backed-up bo as resident in fdinfo, and count
  only its resident pages in the NUMA debug dump. Document that a tt is
  marked partial also if no page could be backed up (Sashiko).
- P4: Also gate __GFP_HIGH reserve access, avoid a redundant backup
  attempt with forced writeback, and document that writeout failures
  aren't detected (Sashiko).
- P5: New patch. Report backup progress separately from errors, so
  that an -ENOMEM after partial progress reaches the Xe shrinker
  (Sashiko).
- P6: Split high-order pages rather than stopping the shrinking when
  they fail but order-0 pages may still use the reserves, and list all
  error codes of ttm_bo_shrink() in its kernel-doc (Sashiko).
- P7: Keep the progress of a deferring walk, don't defer for bos
  that can't be shrunk anyway, on -ENOMEM while purging (also from the
  regular shrinker) or on other fatal errors, act on -ENOMEM also
  after partial progress, note that the scanned statistics are
  intentionally inflated, fix a misleading runtime PM comment, and say
  that reporting all shrinkable pages normally, rather than always,
  ends the core's scan loop (Sashiko).

v2:
- Renamed the series from "drm/ttm, drm/xe: Support partially
  backed-up ttm_tts" to reflect the extended scope.
- Patch 1: Add Reviewed-by from Matthew Brost.
- Patch 3: Fix DMA mapping, flag and accounting issues on failed
  backup and restore. (Sashiko, kernel test robot)
- Patch 4: Only dip into the kernel reserves with writeback, and only
  for order-0 pages. (Sashiko, Natalie Vock)
- Patch 6 (v2 patch 5): New patch. Stop the xe shrinker when backup runs out of
  memory.
- Patch 7 (v2 patch 6): New patch. Don't defer xe shrinker work that a more capable
  reclaim context can't do either.

Not addressed: Sashiko noted that xe_bo_shrink() adds a bo's pages to
the scanned count before trying to shrink it, so bos that fail with
-EBUSY in the first, non-writeback, xe shrinker pass may use up the
scan budget and skip the later passes. That behaviour is pre-existing
and not changed by this series, so it's left for a separate fix.

Sashiko also flagged that when a walk ends early without deferring, the
xe shrinkers report the remaining shrinkable (or purgeable) population as
scanned, which may not cover the core's full scan target, so
do_shrink_slab() may call them again. Since at least nr_to_scan is always
reported, the number of calls is bounded by the core's normal batching,
and fully shrunk and purged bos are moved to the unevictable list, so
the additional walks are cheap. This is left as is.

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

Thomas Hellström (7):
  drm/ttm: Don't mark backed-up shmem folios accessed
  drm/xe/bo: Pass page and tt counts to the shrinker account helpers
  drm/ttm, drm/xe: Introduce TTM_TT_FLAG_PARTIAL for partially backed-up
    tts
  drm/ttm, drm/xe: Gate reserve-dipping backup on may_writeback
  drm/ttm, drm/xe: Report backup progress separately from errors
  drm/ttm: Stop shrinking when out of backup memory
  drm/xe: Only defer shrinker work a more capable context might do

 drivers/gpu/drm/ttm/ttm_backup.c        |   1 -
 drivers/gpu/drm/ttm/ttm_bo.c            |   5 +-
 drivers/gpu/drm/ttm/ttm_bo_util.c       |  45 +++--
 drivers/gpu/drm/ttm/ttm_pool.c          | 246 ++++++++++++++++++++---
 drivers/gpu/drm/ttm/ttm_pool_internal.h |   4 +
 drivers/gpu/drm/ttm/ttm_tt.c            |  54 +++--
 drivers/gpu/drm/xe/tests/xe_bo.c        |   6 +-
 drivers/gpu/drm/xe/xe_bo.c              | 256 +++++++++++++++++-------
 drivers/gpu/drm/xe/xe_bo.h              |  20 +-
 drivers/gpu/drm/xe/xe_shrinker.c        | 150 +++++++++++---
 include/drm/ttm/ttm_bo.h                |  11 +-
 include/drm/ttm/ttm_pool.h              |   4 +-
 include/drm/ttm/ttm_tt.h                |  61 +++++-
 13 files changed, 678 insertions(+), 185 deletions(-)

-- 
2.56.1

