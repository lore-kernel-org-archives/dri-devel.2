Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF10F606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 10:53:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P9zuBmkN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2A70B10E433;
	Tue, 22 Dec 2026 10:53:12 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A9C4A10E3AE;
 Tue, 22 Dec 2026 10:53:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797936786; x=1829472786;
 h=date:from:to:cc:subject:message-id:mime-version:
 content-transfer-encoding;
 bh=J8izVF4mwwhwJeG7oxtICkc/OBdhsU+XzLQe6D1a7b0=;
 b=P9zuBmkN9H+DIWxEreqt49SqCLfOq6p7B7W5QMao6zFY1aIIrlQVzcue
 8bh38LoWH37Ysk+5fLJzsU3Ugovn/08FMKyxOymboKRnRuIJy3MHX9GzF
 qb6zwSHXusFxu6/fXaORzhIusu5Ukl/VwZGzgfTf/AS8DYlWkW+nVSCEd
 Lig3pIe7FtuSoBWo8gVRk1kS9slJk2QtdSxEDOMByZkvB3o3s0k6J62Ue
 fbjAsNdpDPmRnt+PlnoOLaF1NWDr70kFTZcWmu6BEzPjkvvGMIRUMd4Rs
 cvdvW9KV+agnWnU7905BZu9AwgDUNMQLkxlnnCBifbmkxcsAY7q3XQZqs g==;
X-CSE-ConnectionGUID: TwGLwb1QSmGhE7TA1lEtRw==
X-CSE-MsgGUID: K0OosvzQS8+nZyDa/eRrgg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7065199"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7065199"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 02:53:06 -0800
X-CSE-ConnectionGUID: M6Wq7ZKkT8+YumZ7JOlYag==
X-CSE-MsgGUID: rJShSUNHSp2gYzBtR87Duw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="18905974"
Received: from abityuts-desk1.ger.corp.intel.com (HELO fedora)
 ([10.245.244.55])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 02:53:02 -0800
Date: Tue, 22 Dec 2026 11:52:49 +0100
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
Message-ID: <aypWgVyANwAwCg-w@fedora>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dave, Sima

This week's drm-xe-next-fixes early due to the holidays.
Nevertheless a bunch of fixes:

Series
------

- drm/xe: DMA-buf, prefetch and BO migration fixes (Matthew Auld)
  6 patches pushed (v3 series)
  Fixes placement and pinning handling for dma-buf imports and migration:
  xe_bo_migrate() now checks placement before its early return, non-p2p
  imported buffers stay in system memory, VRAM-pinned BOs are rejected for
  non-p2p importers, and xe_bo_pin_external() errors are propagated. Also makes
  PREFETCH to TT sticky and fixes an off-by-one in the prefetch region assert.
  (Matthew Auld)

- drm/xe: VM bind/unbind and user fence fixes (Baoli Zhang)
  4 patches picked (partial series)
  Rejects binding a VM-private BO into another VM, stops warning when a user
  fence address is not writable, fixes the notifier_lock assert when unbinding
  a never-bound userptr, and no longer adds fences to the BO of a never-bound
  VMA on unbind.
  (Baoli Zhang)

- drm/xe/guc_pc: frequency bounds fixes for CRI (Balasubramani Vivekanandan)
  3 patches picked (partial series)
  Clamps the minimum GuC PC frequency to RP0 after force_probe was dropped for
  CRI. Preparatory cleanups make pc_get_max_freq() return u32 and refactor
  pc_adjust_freq_bounds(). Of these only the clamp patch was marked Fixes:
  but picking only that created conflicts we'd have to carry, so I included
  the two prereq patches as well since they were small.
  (Balasubramani Vivekanandan)

- drm/xe: VM/BO teardown ordering fixes after GPUVM device refcounting
  2 patches picked
  Fixes lifetime issues following "drm/gpuvm: take refcount on DRM device":
  the parent BO and VM are put last in xe_ttm_bo_destroy(), and the final GPUVM
  put is done from the VM destroy worker.
  (Sanjay Yadav)


Single patches
--------------

- drm/xe/pm: Keep BO eviction for VFs on non-hibernation sleep (Łukasz Sobala)
- drm/xe/svm: Limit get_pages retries in the SVM page fault handler (Himal Prasad Ghimiray)
- drm/xe/guc: Skip parallel WQ snapshot when LRC is unallocated (Himal Prasad Ghimiray)
- drm/xe/guc: Skip unallocated LRCs in exec queue snapshot (Himal Prasad Ghimiray)
- drm/xe/hw_engine_group: Fix resume racing a pending suspend (Bommu Krishnaiah)

Thanks,
Thomas

drm-xe-next-fixes-2026-12-22:
Driver Changes:
- drm/xe/guc_pc: Clamp the minimum frequency to RP0 (Balasubramani Vivekanandan)
- drm/xe/guc_pc: Refactor pc_adjust_freq_bounds (Balasubramani Vivekanandan)
- drm/xe/guc_pc: Make pc_get_max_freq return u32 (Balasubramani Vivekanandan)
- drm/xe/bo: Put the parent BO and VM last in xe_ttm_bo_destroy() (Sanjay Yadav)
- drm/xe/vm: Do the final GPUVM put from the VM destroy worker (Sanjay Yadav)
- drm/xe/pm: Keep BO eviction for VFs on non-hibernation sleep (Łukasz Sobala)
- drm/xe/vm: fix off-by-one in prefetch region assert (Matthew Auld)
- drm/xe/dma-buf: reject mapping VRAM-pinned BOs for non-p2p importers (Matthew Auld)
- drm/xe/dma-buf: propagate xe_bo_pin_external() errors (Matthew Auld)
- drm/xe/vm: make PREFETCH to TT sticky (Matthew Auld)
- drm/xe/dma-buf: keep non-p2p imported buffers in system memory (Matthew Auld)
- drm/xe/bo: check placement before early return in xe_bo_migrate() (Matthew Auld)
- drm/xe: Don't add fences to the BO of a never bound VMA on unbind (Baoli Zhang)
- drm/xe: Fix notifier_lock assert when unbinding a never bound userptr (Baoli Zhang)
- drm/xe/sync: Do not WARN when a user fence address is not writable (Baoli Zhang)
- drm/xe: Reject binding a VM-private BO into another VM (Baoli Zhang)
- drm/xe/svm: Limit get_pages retries in the SVM page fault handler (Himal Prasad Ghimiray)
- drm/xe/guc: Skip parallel WQ snapshot when LRC is unallocated (Himal Prasad Ghimiray)
- drm/xe/guc: Skip unallocated LRCs in exec queue snapshot (Himal Prasad Ghimiray)
- drm/xe/hw_engine_group: Fix resume racing a pending suspend (Bommu Krishnaiah)
The following changes since commit 364c28ac3339f03c87cea4f22a672d9f45cb8a4e:

  drm/xe/ras: Skip page offline processing if page offline policy is disabled (2026-12-17 16:14:41 +0100)

are available in the Git repository at:

  https://gitlab.freedesktop.org/drm/xe/kernel.git tags/drm-xe-next-fixes-2026-12-22

for you to fetch changes up to f0ad060d268cc7d3df10baea4a0ea6d2241e7a15:

  drm/xe/guc_pc: Clamp the minimum frequency to RP0 (2026-12-22 09:28:40 +0100)

----------------------------------------------------------------
Driver Changes:
- drm/xe/guc_pc: Clamp the minimum frequency to RP0 (Balasubramani Vivekanandan)
- drm/xe/guc_pc: Refactor pc_adjust_freq_bounds (Balasubramani Vivekanandan)
- drm/xe/guc_pc: Make pc_get_max_freq return u32 (Balasubramani Vivekanandan)
- drm/xe/bo: Put the parent BO and VM last in xe_ttm_bo_destroy() (Sanjay Yadav)
- drm/xe/vm: Do the final GPUVM put from the VM destroy worker (Sanjay Yadav)
- drm/xe/pm: Keep BO eviction for VFs on non-hibernation sleep (Łukasz Sobala)
- drm/xe/vm: fix off-by-one in prefetch region assert (Matthew Auld)
- drm/xe/dma-buf: reject mapping VRAM-pinned BOs for non-p2p importers (Matthew Auld)
- drm/xe/dma-buf: propagate xe_bo_pin_external() errors (Matthew Auld)
- drm/xe/vm: make PREFETCH to TT sticky (Matthew Auld)
- drm/xe/dma-buf: keep non-p2p imported buffers in system memory (Matthew Auld)
- drm/xe/bo: check placement before early return in xe_bo_migrate() (Matthew Auld)
- drm/xe: Don't add fences to the BO of a never bound VMA on unbind (Baoli Zhang)
- drm/xe: Fix notifier_lock assert when unbinding a never bound userptr (Baoli Zhang)
- drm/xe/sync: Do not WARN when a user fence address is not writable (Baoli Zhang)
- drm/xe: Reject binding a VM-private BO into another VM (Baoli Zhang)
- drm/xe/svm: Limit get_pages retries in the SVM page fault handler (Himal Prasad Ghimiray)
- drm/xe/guc: Skip parallel WQ snapshot when LRC is unallocated (Himal Prasad Ghimiray)
- drm/xe/guc: Skip unallocated LRCs in exec queue snapshot (Himal Prasad Ghimiray)
- drm/xe/hw_engine_group: Fix resume racing a pending suspend (Bommu Krishnaiah)

----------------------------------------------------------------
Balasubramani Vivekanandan (3):
      drm/xe/guc_pc: Make pc_get_max_freq return u32
      drm/xe/guc_pc: Refactor pc_adjust_freq_bounds
      drm/xe/guc_pc: Clamp the minimum frequency to RP0

Baoli Zhang (4):
      drm/xe: Reject binding a VM-private BO into another VM
      drm/xe/sync: Do not WARN when a user fence address is not writable
      drm/xe: Fix notifier_lock assert when unbinding a never bound userptr
      drm/xe: Don't add fences to the BO of a never bound VMA on unbind

Bommu Krishnaiah (1):
      drm/xe/hw_engine_group: Fix resume racing a pending suspend

Himal Prasad Ghimiray (3):
      drm/xe/guc: Skip unallocated LRCs in exec queue snapshot
      drm/xe/guc: Skip parallel WQ snapshot when LRC is unallocated
      drm/xe/svm: Limit get_pages retries in the SVM page fault handler

Matthew Auld (6):
      drm/xe/bo: check placement before early return in xe_bo_migrate()
      drm/xe/dma-buf: keep non-p2p imported buffers in system memory
      drm/xe/vm: make PREFETCH to TT sticky
      drm/xe/dma-buf: propagate xe_bo_pin_external() errors
      drm/xe/dma-buf: reject mapping VRAM-pinned BOs for non-p2p importers
      drm/xe/vm: fix off-by-one in prefetch region assert

Sanjay Yadav (2):
      drm/xe/vm: Do the final GPUVM put from the VM destroy worker
      drm/xe/bo: Put the parent BO and VM last in xe_ttm_bo_destroy()

Łukasz Sobala (1):
      drm/xe/pm: Keep BO eviction for VFs on non-hibernation sleep

 drivers/gpu/drm/xe/xe_bo.c              | 132 ++++++++++++++++++++++++++++++--
 drivers/gpu/drm/xe/xe_bo.h              |   7 ++
 drivers/gpu/drm/xe/xe_bo_types.h        |   7 ++
 drivers/gpu/drm/xe/xe_dma_buf.c         |  42 ++++++----
 drivers/gpu/drm/xe/xe_guc_pc.c          |  38 +++++----
 drivers/gpu/drm/xe/xe_guc_submit.c      |  64 ++++++++++++----
 drivers/gpu/drm/xe/xe_hw_engine_group.c |   4 +-
 drivers/gpu/drm/xe/xe_pm.c              |   6 +-
 drivers/gpu/drm/xe/xe_pt.c              |  17 +++-
 drivers/gpu/drm/xe/xe_svm.c             |   5 +-
 drivers/gpu/drm/xe/xe_sync.c            |   2 +-
 drivers/gpu/drm/xe/xe_vm.c              |  89 +++++++++++++++++----
 drivers/gpu/drm/xe/xe_vm.h              |   6 +-
 drivers/gpu/drm/xe/xe_vm_types.h        |  15 +++-
 14 files changed, 352 insertions(+), 82 deletions(-)
