Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87782606A6B0
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 23:33:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JHP5eYCS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EEFFA11261D;
	Wed,  2 Dec 2026 23:33:34 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 03C6C10EB0A;
 Wed,  2 Dec 2026 23:33:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796254409; x=1827790409;
 h=from:to:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=i51OkoqNdC8Hoq1L04U55T/W6fdH8NP5PWSqzsaFNMk=;
 b=JHP5eYCSQMV76TRprsFKYOigUtlUUzGtT1ODhmUy/kcmNXUY6HUQwW/C
 XpVRL/7jXjicfp0CJDrQVVOVODI4mQpwYFKzMUYN+tLl3i6x5QRUOkbyY
 orxRIkv/CV/97VlNiwCDnDxUxIrXWhgq+RJjOPVE/0ebp8X/7uwL8PcwB
 JdPBzlNQd4KCQxLguqU0RIQW2r5Z0qkRqqsfdGgeRk9NvQHKTnuTzpzPU
 NqvDXXJal5eEoBZe9xns2uKROHTQpCrcjSFfXlu8JO9+joKDwQQrK82l3
 UqUbQDY6QYIth0hgP1uGAQqgLLXQY7QXjkXUDWPpjonN+bbcpq6yTz05o A==;
X-CSE-ConnectionGUID: 8ebEQPuMR7+NA/7DYgEZWg==
X-CSE-MsgGUID: 4vFNJ27XSZS3SxSyFuqoLA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5203069"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5203069"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 15:33:28 -0800
X-CSE-ConnectionGUID: 79N0o/FnRL+AUs8O3wKC4w==
X-CSE-MsgGUID: E1NGseyaRHi/nX29XNw0yw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13484021"
Received: from gsse-cloud1.jf.intel.com ([10.54.39.91])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 15:33:28 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: intel-xe@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Subject: [PATCH v5 00/36] drm/ttm,
 drm/xe: Avoid foreground high-order reclaim and defragment
 sub-optimally backed BOs
Date: Wed,  2 Dec 2026 15:32:47 -0800
Message-Id: <20261202233323.3743190-1-matthew.brost@intel.com>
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Matthew Brost (34):
  drm/ttm/pool: Allow backing off reclaim at the beneficial order
  drm/ttm/pool: Add ttm_pool_page_order_nodma() helper
  drm/ttm: Record sub-optimal page order allocations in ttm_tt
  drm/ttm: Introduce ttm_pool_alloc_iter for __ttm_pool_alloc()
  drm/ttm: Support defragmentation moves
  drm/ttm: Add fault injection for beneficial-order allocation failures
  drm/ttm/pool: Keep chunks self-aligned when resuming an interrupted
    restore
  drm/ttm: Harvest beneficial-order pages on defragmentation moves
  drm/ttm: Bound page (re)allocation per defragmentation move
  drm/ttm: Preallocate beneficial-order defrag pages outside the lock
  drm/ttm: Add full out-of-lock preallocation for ttm_pool_alloc()
  drm/xe: Track BOs backed at a sub-optimal page order
  drm/xe: Add xe_migrate_copy_defrag() for on-GPU defrag copies
  drm/xe: Handle defrag moves in xe_bo_move()
  drm/xe: Skip self-copies for borrowed pages on defrag moves
  drm/xe: Add a page defragmentation worker
  drm/xe: Add defrag GT stats
  drm/xe: Add Kconfig.profile options for BO defrag configuration
  drm/xe: Defrag using out-of-lock page preallocation
  drm/xe: Add defrag profiling tracepoints
  drm/xe: Preallocate system BO backing outside the dma-resv lock
  drm/xe: Add tracepoint for xe_gem_create_ioctl
  drm/xe: Add IOVA-based xe_res_cursor variant
  drm/xe: Don't DMA map tt pages after device unplug
  drm/xe/display: Flush cleanup work on unregister
  drm/xe: Lock the bo in xe_bo_dma_unmap_pinned()
  drm/xe: Use IOVA-based DMA mapping for eligible tt BOs
  drm/xe: Add per-device dependency scheduler for IOVA defrag finalize
  drm/xe: Add packed copy-step IOVA mapping for defrag
  drm/xe: Blit src-natural to dst-packed for defrag-IOVA copies
  drm/xe: Finalize defrag-IOVA moves with post-copy job
  drm/xe: Grow the USM batch pool to 2M and map it via a single PDE
  drm/xe: Add bo_defrag debugfs entry
  drm/xe: Make BO defrag tunables configurable via sysfs

Thomas Hellström (2):
  drm/gpusvm: Add a DMA-mapping accounting callback
  drm/xe: Add debugfs stats for DMA-mapped pages per order

 drivers/gpu/drm/drm_gpusvm.c            |   41 +-
 drivers/gpu/drm/ttm/ttm_bo.c            |  108 +-
 drivers/gpu/drm/ttm/ttm_bo_util.c       |   23 +-
 drivers/gpu/drm/ttm/ttm_pool.c          | 1020 +++++++-
 drivers/gpu/drm/ttm/ttm_tt.c            |   67 +
 drivers/gpu/drm/xe/Kconfig.profile      |   36 +
 drivers/gpu/drm/xe/display/xe_display.c |    8 +
 drivers/gpu/drm/xe/tests/xe_bo.c        |   12 +-
 drivers/gpu/drm/xe/tests/xe_dma_buf.c   |    4 +-
 drivers/gpu/drm/xe/tests/xe_migrate.c   |   15 +-
 drivers/gpu/drm/xe/xe_bo.c              | 3077 +++++++++++++++++++----
 drivers/gpu/drm/xe/xe_bo.h              |   35 +-
 drivers/gpu/drm/xe/xe_bo_types.h        |    6 +
 drivers/gpu/drm/xe/xe_debugfs.c         |   35 +
 drivers/gpu/drm/xe/xe_device.c          |   46 +-
 drivers/gpu/drm/xe/xe_device_sysfs.c    |  122 +
 drivers/gpu/drm/xe/xe_device_types.h    |   78 +
 drivers/gpu/drm/xe/xe_dma_buf.c         |    3 +-
 drivers/gpu/drm/xe/xe_ggtt.c            |    2 +-
 drivers/gpu/drm/xe/xe_gt.c              |    4 +-
 drivers/gpu/drm/xe/xe_gt_stats.c        |    5 +
 drivers/gpu/drm/xe/xe_gt_stats_types.h  |   21 +
 drivers/gpu/drm/xe/xe_migrate.c         |  491 +++-
 drivers/gpu/drm/xe/xe_migrate.h         |   17 +
 drivers/gpu/drm/xe/xe_pm.c              |   12 +
 drivers/gpu/drm/xe/xe_pt.c              |    2 +-
 drivers/gpu/drm/xe/xe_res_cursor.h      |   52 +-
 drivers/gpu/drm/xe/xe_sriov_vf_ccs.c    |   17 +-
 drivers/gpu/drm/xe/xe_sriov_vf_ccs.h    |   23 +
 drivers/gpu/drm/xe/xe_svm.c             |    8 +-
 drivers/gpu/drm/xe/xe_svm.h             |    4 +-
 drivers/gpu/drm/xe/xe_trace_bo.h        |   87 +
 drivers/gpu/drm/xe/xe_userptr.c         |   63 +
 drivers/gpu/drm/xe/xe_userptr.h         |    7 +
 include/drm/drm_gpusvm.h                |   19 +
 include/drm/ttm/ttm_bo.h                |   66 +
 include/drm/ttm/ttm_pool.h              |   46 +
 include/drm/ttm/ttm_tt.h                |   44 +-
 38 files changed, 5044 insertions(+), 682 deletions(-)

-- 
2.34.1

