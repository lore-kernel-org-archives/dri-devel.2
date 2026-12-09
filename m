Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95B22606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 09:35:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OjvF12cV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E76C810FC70;
	Wed,  9 Dec 2026 09:35:52 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F1B3E10FC6E;
 Wed,  9 Dec 2026 09:35:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796808947; x=1828344947;
 h=message-id:subject:from:to:cc:date:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=XuhHJbP2ylNyz1pM2hgrUujobgajEqiyEuWy+VcbAx0=;
 b=OjvF12cVp2ysIU/U5Ypq1zmMZsfy3VJUgdWDTb12LRyI77p8AtPDVsVp
 NG2Zpmz2OXNnN6QrmrmDf+j6zS4O46rd6MoPiArz6p/iDTwEh958BvsuY
 u8oyAt+F7YV2+S4ml7B5NKVD6yb9uSa/x9Rra4wTF2x7NEd0KE1U9VVT7
 jo7nUOnzpjCkB1wsnq4j5iSnTEK/6XRcdSD1/riE/EseaZsemkFFdgp+8
 Qt4bbTLZzN+dtoWZhBs+BGcxL3gvwLVBMNrdGdznRLxR0LkABAiQwPHrT
 ptto98hLSo8VhGiQYvhor2m8hxsw1gYc2cvgGA1PFxbc8NL+7HhoIg+jM g==;
X-CSE-ConnectionGUID: QQrSaag+TDWQiKxocDlwYg==
X-CSE-MsgGUID: wKI9Lkp5SWK+6KBQzc/RkQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5756073"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5756073"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 01:35:46 -0800
X-CSE-ConnectionGUID: USEmIYLZRmqUz9V7S6HITQ==
X-CSE-MsgGUID: tUhPQZU9SOiwBmR/UbcSRw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="16853614"
Received: from mkosciow-mobl1.ger.corp.intel.com (HELO [10.245.245.60])
 ([10.245.245.60])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 01:35:45 -0800
Message-ID: <b061dd184948a562c85eddb86eaf6dcdbc8e702b.camel@linux.intel.com>
Subject: Re: [PATCH v2 0/3] drm/xe/svm: Fix VMA lifetime during AUTORESET
From: Thomas =?ISO-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>
To: Arvind Yadav <arvind.yadav@intel.com>, intel-xe@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org
Cc: matthew.brost@intel.com, himal.prasad.ghimiray@intel.com, 
 rodrigo.vivi@intel.com, tejas.upadhyay@intel.com
Date: Wed, 09 Dec 2026 10:35:42 +0100
In-Reply-To: <20261209083755.3298600-1-arvind.yadav@intel.com>
References: <20261209083755.3298600-1-arvind.yadav@intel.com>
Organization: Intel Sweden AB, Registration Number: 556189-6027
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 (3.58.3-2.fc43) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2026-12-09 at 14:07 +0530, Arvind Yadav wrote:
> Fault service and SVM garbage collection both take vm->lock for read.
> AUTORESET can therefore replace and free a VMA while a fault worker
> still uses it. This caused a KASAN use-after-free in
> __xe_svm_handle_pagefault().

Wait, we shouldn't be modifying VMAs under a read VM lock and then
patch over that with a refcount?

Wouldn't a VM lock in write mode fix this?

Refcounts in the VM is generally bad because IIRC vma refcounts vm
which refcounts xef, which the drm core typically expects to be freed
after close completes because then the drm core drops the module
refcount. Extending the refcount chain further will make this hard to
follow and fragile.

Thanks,
Thomas



>=20
> Following Matt's suggestion, add VMA references for fault service and
> SVM prefetch. Replace VMAs during AUTORESET instead of changing
> attributes that readers may still use. If a fault finds that its VMA
> was replaced, look it up again and retry with the new attributes.
>=20
> Also flush pending SVM garbage collection before querying VMA
> attributes, so queries see resets from completed CPU unmaps
>=20
> =C2=A0=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> =C2=A0BUG: KASAN: slab-use-after-free in
> __xe_svm_handle_pagefault+0x297/0x1460 [xe]
> =C2=A0Read of size 8 at addr ffff88813f879b70 by task kworker/u65:3/3115
>=20
> =C2=A0CPU: 0 UID: 0 PID: 3115 Comm: kworker/u65:3 Kdump: loaded Tainted: =
G
> S=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 W=C2=A0 O=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 7.3.0-lgci-xe-svm-22oct #16 PREEMPT(full)
> =C2=A0Tainted: [S]=3DCPU_OUT_OF_SPEC, [W]=3DWARN, [O]=3DOOT_MODULE
> =C2=A0Hardware name: ASUS System Product Name/PRIME Z790-P WIFI, BIOS 100=
2
> 03/31/2023
> =C2=A0Workqueue: xe_page_fault_work_queue xe_pagefault_queue_work [xe]
> =C2=A0Call Trace:
> =C2=A0 <TASK>
> =C2=A0 dump_stack_lvl+0x91/0xf0
> =C2=A0 print_report+0xd1/0x610
> =C2=A0 ? __xe_svm_handle_pagefault+0x297/0x1460 [xe]
> =C2=A0 ? __virt_addr_valid+0x1b2/0x350
> =C2=A0 ? kasan_complete_mode_report_info+0x6a/0x210
> =C2=A0 ? __xe_svm_handle_pagefault+0x297/0x1460 [xe]
> =C2=A0 kasan_report+0xa3/0xe0
> =C2=A0 ? __xe_svm_handle_pagefault+0x297/0x1460 [xe]
> =C2=A0 __asan_load8+0x8b/0xe0
> =C2=A0 __xe_svm_handle_pagefault+0x297/0x1460 [xe]
> =C2=A0 ? lock_acquire+0x1b0/0x320
> =C2=A0 ? xe_vm_find_overlapping_vma+0x88/0x310 [xe]
> =C2=A0 ? __pfx___xe_svm_handle_pagefault+0x10/0x10 [xe]
> =C2=A0 ? rcu_is_watching+0x21/0x60
> =C2=A0 ? __mutex_lock+0x1172/0x18b0
> =C2=A0 ? find_held_lock+0x31/0x90
> =C2=A0 ? xe_vm_find_overlapping_vma+0xa1/0x310 [xe]
> =C2=A0 ? __kasan_check_write+0x14/0x30
> =C2=A0 ? __mutex_unlock_slowpath+0x10f/0x660
> =C2=A0 ? __pfx___mutex_unlock_slowpath+0x10/0x10
> =C2=A0 ? mutex_unlock+0x12/0x20
> =C2=A0 ? xe_vm_find_overlapping_vma+0xa1/0x310 [xe]
> =C2=A0 xe_svm_handle_pagefault+0x5c/0x140 [xe]
> =C2=A0 xe_pagefault_queue_work+0x19ad/0x2450 [xe]
> =C2=A0 process_one_work+0x5ae/0xdd0
> =C2=A0 ? __lock_acquire+0x58a/0x2820
> =C2=A0 ? __schedule+0x22a6/0x3670
> =C2=A0 ? __pfx_process_one_work+0x10/0x10
> =C2=A0 ? __pfx_xe_pagefault_queue_work+0x10/0x10 [xe]
> =C2=A0 ? assign_work+0xe4/0x1d0
> =C2=A0 worker_thread+0x3b4/0x6a0
> =C2=A0 ? __pfx_worker_thread+0x10/0x10
> =C2=A0 kthread+0x204/0x250
> =C2=A0 ? kthread+0xf1/0x250
> =C2=A0 ? __pfx_kthread+0x10/0x10
> =C2=A0 ret_from_fork+0x465/0x6a0
> =C2=A0 ? __pfx_ret_from_fork+0x10/0x10
> =C2=A0 ? __switch_to+0x26f/0x740
> =C2=A0 ? __pfx_kthread+0x10/0x10
> =C2=A0 ret_from_fork_asm+0x1a/0x30
> =C2=A0 </TASK>
>=20
> =C2=A0Allocated by task 522570:
> =C2=A0 kasan_save_stack+0x26/0x60
> =C2=A0 kasan_save_track+0x14/0x40
> =C2=A0 kasan_save_alloc_info+0x37/0x60
> =C2=A0 __kasan_kmalloc+0xc3/0xd0
> =C2=A0 __kmalloc_cache_noprof+0x2b4/0x6c0
> =C2=A0 xe_vma_create+0xe3/0xe60 [xe]
> =C2=A0 new_vma+0x416/0x540 [xe]
> =C2=A0 vm_bind_ioctl_ops_parse+0xc3e/0x1110 [xe]
> =C2=A0 xe_vm_alloc_vma+0x243/0xd60 [xe]
> =C2=A0 xe_vm_alloc_madvise_vma+0x92/0xd0 [xe]
> =C2=A0 xe_vm_madvise_ioctl+0x783/0x14f0 [xe]
> =C2=A0 drm_ioctl_kernel+0x143/0x200
> =C2=A0 drm_ioctl+0x419/0x790
> =C2=A0 xe_drm_ioctl+0x9e/0xf0 [xe]
> =C2=A0 __x64_sys_ioctl+0xd5/0x130
> =C2=A0 x64_sys_call+0x2b5/0x27e0
> =C2=A0 do_syscall_64+0xef/0x6c0
> =C2=A0 entry_SYSCALL_64_after_hwframe+0x76/0x7e
>=20
> =C2=A0Freed by task 17929:
> =C2=A0 kasan_save_stack+0x26/0x60
> =C2=A0 kasan_save_track+0x14/0x40
> =C2=A0 kasan_save_free_info+0x3b/0x60
> =C2=A0 __kasan_slab_free+0x6f/0xa0
> =C2=A0 kfree+0x2bb/0x600
> =C2=A0 xe_vma_free+0x5a/0x70 [xe]
> =C2=A0 xe_vma_destroy_late+0xae/0xf0 [xe]
> =C2=A0 xe_vma_destroy+0xda/0xf20 [xe]
> =C2=A0 xe_vm_alloc_vma+0x304/0xd60 [xe]
> =C2=A0 xe_vm_alloc_cpu_addr_mirror_vma+0x8f/0xd0 [xe]
> =C2=A0 xe_svm_garbage_collector+0x388/0x5d0 [xe]
> =C2=A0 xe_svm_garbage_collector_work_func+0x2a/0x40 [xe]
> =C2=A0 process_one_work+0x5ae/0xdd0
> =C2=A0 worker_thread+0x3b4/0x6a0
> =C2=A0 kthread+0x204/0x250
> =C2=A0 ret_from_fork+0x465/0x6a0
> =C2=A0 ret_from_fork_asm+0x1a/0x30
>=20
> Changes in v2:
> - Use VMA references instead of taking vm->lock for write. (Matt)
> - Replace AUTORESET VMAs and preserve old attributes for readers.
> - Recheck the VMA before acquiring an SVM range.
> - Hold VMA references for SVM prefetch.
> - Avoid the GC mutex for BO and userptr lookup hits.
> - Flush pending GC before querying VMA attributes.
> - Split the changes into three patches.
>=20
> Arvind Yadav (3):
> =C2=A0 drm/xe: Add reference counting to VMAs
> =C2=A0 drm/xe/svm: Fix VMA use-after-free during AUTORESET
> =C2=A0 drm/xe/svm: Flush AUTORESET work before querying VMA attributes
>=20
> =C2=A0drivers/gpu/drm/xe/xe_pagefault.c |=C2=A0=C2=A0 5 +-
> =C2=A0drivers/gpu/drm/xe/xe_svm.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=
=C2=A0 94 +++++++++++++++------------
> =C2=A0drivers/gpu/drm/xe/xe_svm.h=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=
=C2=A0=C2=A0 4 +-
> =C2=A0drivers/gpu/drm/xe/xe_vm.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0 | 103 +++++++++++++++++++++++++++-
> --
> =C2=A0drivers/gpu/drm/xe/xe_vm.h=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0 |=C2=A0 20 ++++++
> =C2=A0drivers/gpu/drm/xe/xe_vm_types.h=C2=A0 |=C2=A0 17 ++++-
> =C2=A06 files changed, 186 insertions(+), 57 deletions(-)
