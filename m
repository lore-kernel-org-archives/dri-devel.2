Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C1FF606A32D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 08:38:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dflUQeuw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 69B4011204D;
	Wed,  9 Dec 2026 08:38:23 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2AD2C112032;
 Wed,  9 Dec 2026 08:38:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796805495; x=1828341495;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=8AMe8ACzf/khvur3fV9jlFHVta24OkS1UmEt0fiU0Xc=;
 b=dflUQeuwlSTYdbI8/i70vKxifq6p+11cU6V9dIJ7RGJuoWHKriIzws0C
 QIDZ3Nipb40yOSWyDbsFHGZeRaiCeBA6osawgP77E3PAYzd8ijnxmiFiR
 uFRX+N7tEkn/+Tf9LviTvfp0vLtxf8na0Bfkyzwb9vwZRviRQv55SUUi8
 DkE+nlZ7uFN98zuptB9y/RQLldwUAu5ukhubz+QPcor0VOvGvGSKUAWa4
 loLIeEJNuPDBj5MoCRezXAqy9/Rpf0/z9eS4DMAigc7M4uZat8bcFs+z5
 OjSlWiFEcoUT0Zw2vwrIUOsxI4bMoUxUTzig/PHCOE71ZY02nyt3e4BjY w==;
X-CSE-ConnectionGUID: tbxdJWUhRvGKQI069+J2MQ==
X-CSE-MsgGUID: WwfNOfmVQD2jLVXHQU3Xnw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5786145"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5786145"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 00:38:14 -0800
X-CSE-ConnectionGUID: dVbSad82S86TjTb+tmEMcg==
X-CSE-MsgGUID: mWgPb3PrREiSMiRDWdfsKw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15311158"
Received: from varungup-desk.iind.intel.com ([10.190.238.71])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 00:38:13 -0800
From: Arvind Yadav <arvind.yadav@intel.com>
To: intel-xe@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Cc: matthew.brost@intel.com, himal.prasad.ghimiray@intel.com,
 thomas.hellstrom@linux.intel.com, rodrigo.vivi@intel.com,
 tejas.upadhyay@intel.com
Subject: [PATCH v2 0/3] drm/xe/svm: Fix VMA lifetime during AUTORESET
Date: Wed,  9 Dec 2026 14:07:52 +0530
Message-ID: <20261209083755.3298600-1-arvind.yadav@intel.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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

Fault service and SVM garbage collection both take vm->lock for read.
AUTORESET can therefore replace and free a VMA while a fault worker
still uses it. This caused a KASAN use-after-free in
__xe_svm_handle_pagefault().

Following Matt's suggestion, add VMA references for fault service and
SVM prefetch. Replace VMAs during AUTORESET instead of changing
attributes that readers may still use. If a fault finds that its VMA
was replaced, look it up again and retry with the new attributes.

Also flush pending SVM garbage collection before querying VMA
attributes, so queries see resets from completed CPU unmaps

 ==================================================================
 BUG: KASAN: slab-use-after-free in __xe_svm_handle_pagefault+0x297/0x1460 [xe]
 Read of size 8 at addr ffff88813f879b70 by task kworker/u65:3/3115

 CPU: 0 UID: 0 PID: 3115 Comm: kworker/u65:3 Kdump: loaded Tainted: G S      W  O        7.3.0-lgci-xe-svm-22oct #16 PREEMPT(full)
 Tainted: [S]=CPU_OUT_OF_SPEC, [W]=WARN, [O]=OOT_MODULE
 Hardware name: ASUS System Product Name/PRIME Z790-P WIFI, BIOS 1002 03/31/2023
 Workqueue: xe_page_fault_work_queue xe_pagefault_queue_work [xe]
 Call Trace:
  <TASK>
  dump_stack_lvl+0x91/0xf0
  print_report+0xd1/0x610
  ? __xe_svm_handle_pagefault+0x297/0x1460 [xe]
  ? __virt_addr_valid+0x1b2/0x350
  ? kasan_complete_mode_report_info+0x6a/0x210
  ? __xe_svm_handle_pagefault+0x297/0x1460 [xe]
  kasan_report+0xa3/0xe0
  ? __xe_svm_handle_pagefault+0x297/0x1460 [xe]
  __asan_load8+0x8b/0xe0
  __xe_svm_handle_pagefault+0x297/0x1460 [xe]
  ? lock_acquire+0x1b0/0x320
  ? xe_vm_find_overlapping_vma+0x88/0x310 [xe]
  ? __pfx___xe_svm_handle_pagefault+0x10/0x10 [xe]
  ? rcu_is_watching+0x21/0x60
  ? __mutex_lock+0x1172/0x18b0
  ? find_held_lock+0x31/0x90
  ? xe_vm_find_overlapping_vma+0xa1/0x310 [xe]
  ? __kasan_check_write+0x14/0x30
  ? __mutex_unlock_slowpath+0x10f/0x660
  ? __pfx___mutex_unlock_slowpath+0x10/0x10
  ? mutex_unlock+0x12/0x20
  ? xe_vm_find_overlapping_vma+0xa1/0x310 [xe]
  xe_svm_handle_pagefault+0x5c/0x140 [xe]
  xe_pagefault_queue_work+0x19ad/0x2450 [xe]
  process_one_work+0x5ae/0xdd0
  ? __lock_acquire+0x58a/0x2820
  ? __schedule+0x22a6/0x3670
  ? __pfx_process_one_work+0x10/0x10
  ? __pfx_xe_pagefault_queue_work+0x10/0x10 [xe]
  ? assign_work+0xe4/0x1d0
  worker_thread+0x3b4/0x6a0
  ? __pfx_worker_thread+0x10/0x10
  kthread+0x204/0x250
  ? kthread+0xf1/0x250
  ? __pfx_kthread+0x10/0x10
  ret_from_fork+0x465/0x6a0
  ? __pfx_ret_from_fork+0x10/0x10
  ? __switch_to+0x26f/0x740
  ? __pfx_kthread+0x10/0x10
  ret_from_fork_asm+0x1a/0x30
  </TASK>

 Allocated by task 522570:
  kasan_save_stack+0x26/0x60
  kasan_save_track+0x14/0x40
  kasan_save_alloc_info+0x37/0x60
  __kasan_kmalloc+0xc3/0xd0
  __kmalloc_cache_noprof+0x2b4/0x6c0
  xe_vma_create+0xe3/0xe60 [xe]
  new_vma+0x416/0x540 [xe]
  vm_bind_ioctl_ops_parse+0xc3e/0x1110 [xe]
  xe_vm_alloc_vma+0x243/0xd60 [xe]
  xe_vm_alloc_madvise_vma+0x92/0xd0 [xe]
  xe_vm_madvise_ioctl+0x783/0x14f0 [xe]
  drm_ioctl_kernel+0x143/0x200
  drm_ioctl+0x419/0x790
  xe_drm_ioctl+0x9e/0xf0 [xe]
  __x64_sys_ioctl+0xd5/0x130
  x64_sys_call+0x2b5/0x27e0
  do_syscall_64+0xef/0x6c0
  entry_SYSCALL_64_after_hwframe+0x76/0x7e

 Freed by task 17929:
  kasan_save_stack+0x26/0x60
  kasan_save_track+0x14/0x40
  kasan_save_free_info+0x3b/0x60
  __kasan_slab_free+0x6f/0xa0
  kfree+0x2bb/0x600
  xe_vma_free+0x5a/0x70 [xe]
  xe_vma_destroy_late+0xae/0xf0 [xe]
  xe_vma_destroy+0xda/0xf20 [xe]
  xe_vm_alloc_vma+0x304/0xd60 [xe]
  xe_vm_alloc_cpu_addr_mirror_vma+0x8f/0xd0 [xe]
  xe_svm_garbage_collector+0x388/0x5d0 [xe]
  xe_svm_garbage_collector_work_func+0x2a/0x40 [xe]
  process_one_work+0x5ae/0xdd0
  worker_thread+0x3b4/0x6a0
  kthread+0x204/0x250
  ret_from_fork+0x465/0x6a0
  ret_from_fork_asm+0x1a/0x30

Changes in v2:
- Use VMA references instead of taking vm->lock for write. (Matt)
- Replace AUTORESET VMAs and preserve old attributes for readers.
- Recheck the VMA before acquiring an SVM range.
- Hold VMA references for SVM prefetch.
- Avoid the GC mutex for BO and userptr lookup hits.
- Flush pending GC before querying VMA attributes.
- Split the changes into three patches.

Arvind Yadav (3):
  drm/xe: Add reference counting to VMAs
  drm/xe/svm: Fix VMA use-after-free during AUTORESET
  drm/xe/svm: Flush AUTORESET work before querying VMA attributes

 drivers/gpu/drm/xe/xe_pagefault.c |   5 +-
 drivers/gpu/drm/xe/xe_svm.c       |  94 +++++++++++++++------------
 drivers/gpu/drm/xe/xe_svm.h       |   4 +-
 drivers/gpu/drm/xe/xe_vm.c        | 103 +++++++++++++++++++++++++++---
 drivers/gpu/drm/xe/xe_vm.h        |  20 ++++++
 drivers/gpu/drm/xe/xe_vm_types.h  |  17 ++++-
 6 files changed, 186 insertions(+), 57 deletions(-)

-- 
2.43.0

