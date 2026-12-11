Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B141460A383C
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 06:51:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iEsLTf3f
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 062A811243E;
	Fri, 11 Dec 2026 06:50:59 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 13F6710E0A5;
 Fri, 11 Dec 2026 06:50:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796971852; x=1828507852;
 h=from:to:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=jk6WTTQpt02CoL4pmqUBgniYjNLizBu7lmarUSmswN0=;
 b=iEsLTf3fFJEOtsxqR3pYwhk4dir8WIMLMlkpC2ABcVQIWvKlHV5nBFXo
 mbTFnsW6MmKq92kbcZdZEKtjYE5Wuc9M4zqVmHTy2yWMNGevADPFIM/dg
 OL3yDK5d68zSscm/tmBMh95cAT4agIZybtiPBKfYR+Vs2rVvIa6aFafnV
 kA9xvIKSDsyxMW5Dugnj4i2uWGzdL328HMSuApK+Sg1R+KdSwscnaDAVB
 iEbUf4MLsDSQtyPHJmZm5LlTvP3qUco7nYfT5KGssl/lU0u8SDsvr2+Yi
 FDg1T/Bq4afegZqw8O/ohi4KkIwBfrcrNSM6UhO2UKXCHLVfLOsvTqehD Q==;
X-CSE-ConnectionGUID: TUrXlmLLQqCBAuceKNntNQ==
X-CSE-MsgGUID: GOCnZ5KUTHSELnQH9z2+3A==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5912671"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5912671"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 22:50:52 -0800
X-CSE-ConnectionGUID: vSympBhUTUSGy/VBYofTMQ==
X-CSE-MsgGUID: Oq8qDdkETNG8UY2/kBvQRA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="16347203"
Received: from gsse-cloud1.jf.intel.com ([10.54.39.91])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 22:50:52 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: intel-xe@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Subject: [PATCH v8 00/29] drm/ttm,
 drm/xe: Avoid foreground high-order reclaim and defragment
 sub-optimally backed BOs
Date: Thu, 10 Dec 2026 22:50:13 -0800
Message-Id: <20261211065042.961733-1-matthew.brost@intel.com>
X-Mailer: git-send-email 2.34.1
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

      The overarching goal of this series is to never enter reclaim for
higher-order allocations in the foreground - i.e., on any user-facing
path (gem_create, BO moves / validation, exec, faults) where a stall
could ultimately delay a page flip. Foreground allocations try the
beneficial order opportunistically and fall back to lower orders rather
than entering direct reclaim / compaction. The aggressive reclaim needed
to obtain high-order pages is pushed into the background (defrag), and
that work is likewise done outside the dma-resv lock, since holding the
reservation while reclaiming could just as easily stall a page flip.
Keeping the dma-resv hold time as short as possible remains desirable
and falls out of the same design.

Two related mechanisms fall out of that goal:

 - Out-of-lock backing. Page allocation and DMA mapping are the dominant
   cost of gem_create and of BO moves, and doing them under the dma-resv
   lock serializes otherwise-independent clients. This series preallocates
   the backing pages (and, where applicable, builds the DMA/IOVA mapping)
   outside the lock, then transfers the result into the BO under a brief
   lock hold. Foreground preallocation backs off reclaim at the beneficial
   order, so the user gets a fast IOCTL return even under memory pressure.

 - Page defragmentation. A BO allocated without high-order reclaim may
   end up with scattered, sub-optimally-ordered backing, costing TLB
   efficiency for its entire lifetime. TTM grows the plumbing to track
   order-failure and to re-back a populated BO in place at the beneficial
   order, and Xe wires up a background delayed worker that is allowed to
   reclaim aggressively for high-order pages - outside the dma-resv lock -
   and then promotes such BOs on the GPU under a brief lock hold, off the
   hot path and without stalling the submitting thread or the display.

Testing
=======

 - 3D benchmarks on Ubuntu and on Android, with memory intentionally
   fragmented by a separate program at launch (plus beneficial-order
   error injection). BOs are initially backed at a sub-optimal order and
   scores start lower; the background defrag worker then promotes the
   backing to the beneficial order and scores climb back in line with the
   unfragmented baseline.
 - IGT:
   https://patchwork.freedesktop.org/patch/739052/?series=170046&rev=2

Matt

v3:
 - Fix valid raised raised by Sashiko on v2
v4:
 - Rebase + address v3 feedback
v5:
 - Address Sashiko feedback, includes 3 standaline fixes flagged
v6:
 - Address Sashiko feedback, drop display fix
v7:
 - Route defrag through new ttm_bo_defrag rather than ttm_bo_validate
 - Drop pre-alloc in IOCTL outside of dma-resv
v8:
 - Address Sashiko feedback

Matthew Brost (27):
  drm/ttm/pool: Allow backing off reclaim at the beneficial order
  drm/ttm/pool: Add ttm_pool_page_order_nodma() helper
  drm/ttm: Record sub-optimal page order allocations in ttm_tt
  drm/ttm: Introduce ttm_pool_alloc_iter for __ttm_pool_alloc()
  drm/ttm: Add fault injection for beneficial-order allocation failures
  drm/ttm/pool: Keep chunks self-aligned when resuming an interrupted
    restore
  drm/ttm/pool: Add beneficial-order page preallocation
  drm/ttm: Add ttm_bo_defrag()
  drm/xe: Track BOs backed at a sub-optimal page order
  drm/xe: Add xe_migrate_copy_defrag() for on-GPU defrag copies
  drm/xe: Implement the ttm_device_funcs.defrag callback
  drm/xe: Skip self-copies for borrowed pages on defrag copies
  drm/xe: Add a page defragmentation worker
  drm/xe: Add defrag GT stats
  drm/xe: Add Kconfig.profile options for BO defrag configuration
  drm/xe: Add defrag profiling tracepoints
  drm/xe: Add IOVA-based xe_res_cursor variant
  drm/xe: Don't DMA map tt pages after device unplug
  drm/xe: Lock the bo in xe_bo_dma_unmap_pinned()
  drm/xe: Use IOVA-based DMA mapping for eligible tt BOs
  drm/xe: Add per-device dependency scheduler for IOVA defrag finalize
  drm/xe: Add packed copy-step IOVA mapping for defrag
  drm/xe: Blit src-natural to dst-packed for defrag-IOVA copies
  drm/xe: Finalize defrag-IOVA copies with post-copy job
  drm/xe: Grow the USM batch pool to 2M and map it via a single PDE
  drm/xe: Add bo_defrag debugfs entry
  drm/xe: Make BO defrag tunables configurable via sysfs

Thomas Hellström (2):
  drm/gpusvm: Add a DMA-mapping accounting callback
  drm/xe: Add debugfs stats for DMA-mapped pages per order

 drivers/gpu/drm/drm_gpusvm.c            |   46 +-
 drivers/gpu/drm/ttm/ttm_bo_util.c       |  164 ++
 drivers/gpu/drm/ttm/ttm_pool.c          |  633 ++++-
 drivers/gpu/drm/ttm/ttm_pool_internal.h |    2 +
 drivers/gpu/drm/ttm/ttm_tt.c            |    4 +
 drivers/gpu/drm/xe/Kconfig.profile      |   36 +
 drivers/gpu/drm/xe/tests/xe_migrate.c   |    6 +-
 drivers/gpu/drm/xe/xe_bo.c              | 3112 +++++++++++++++++++----
 drivers/gpu/drm/xe/xe_bo.h              |   31 +-
 drivers/gpu/drm/xe/xe_bo_types.h        |    6 +
 drivers/gpu/drm/xe/xe_debugfs.c         |   35 +
 drivers/gpu/drm/xe/xe_device.c          |  107 +-
 drivers/gpu/drm/xe/xe_device.h          |    4 +
 drivers/gpu/drm/xe/xe_device_sysfs.c    |  166 ++
 drivers/gpu/drm/xe/xe_device_types.h    |  113 +
 drivers/gpu/drm/xe/xe_ggtt.c            |    2 +-
 drivers/gpu/drm/xe/xe_gt.c              |    4 +-
 drivers/gpu/drm/xe/xe_gt_stats.c        |    5 +
 drivers/gpu/drm/xe/xe_gt_stats_types.h  |   21 +
 drivers/gpu/drm/xe/xe_migrate.c         |  512 +++-
 drivers/gpu/drm/xe/xe_migrate.h         |   17 +
 drivers/gpu/drm/xe/xe_pm.c              |   12 +
 drivers/gpu/drm/xe/xe_pt.c              |    2 +-
 drivers/gpu/drm/xe/xe_res_cursor.h      |   52 +-
 drivers/gpu/drm/xe/xe_sriov_vf_ccs.c    |   17 +-
 drivers/gpu/drm/xe/xe_sriov_vf_ccs.h    |   23 +
 drivers/gpu/drm/xe/xe_svm.c             |    8 +-
 drivers/gpu/drm/xe/xe_svm.h             |    4 +-
 drivers/gpu/drm/xe/xe_trace_bo.h        |   52 +
 drivers/gpu/drm/xe/xe_userptr.c         |   65 +
 drivers/gpu/drm/xe/xe_userptr.h         |    7 +
 include/drm/drm_gpusvm.h                |   30 +
 include/drm/ttm/ttm_bo.h                |    9 +
 include/drm/ttm/ttm_device.h            |   35 +
 include/drm/ttm/ttm_pool.h              |   50 +
 include/drm/ttm/ttm_tt.h                |   41 +
 36 files changed, 4799 insertions(+), 634 deletions(-)

-- 
2.34.1

