Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7E64606A32F
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 03:25:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cm3KBaGL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2A06310EE01;
	Fri, 11 Dec 2026 03:25:51 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7CED610E863;
 Fri, 11 Dec 2026 03:25:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796959545; x=1828495545;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=32dQyxGmbYYsPMPDXeefcmUPvy3oeBMJ66M4GEEwAOY=;
 b=cm3KBaGL3kgz995Sa7tTJKYU0D809kizhg1GWZ7FvxfguwQTSOcCee8q
 d0mEEd68xOEEYp/5WIiaTD9S58Xb3SbAeoLCnyugFRzmWVqP8JJz9kfzT
 IbxWaT7ZsC4rCydeK+5Ftwxwkxsjuc/w3jJLOl0OqXsrwl0M5Sq6RSpVI
 q6W8UVW28m9BdJBwxUck47ipchV/L+MK+YGSEcYZbpX1cLVf1la4Ya6mO
 Lm73bWhm6tqnIJHdANeX64hIo7Az5Xv2T0SLCwIY5DSvEX4A9k1MqFyzY
 0VJPMaOZFt7fGCT4n2/w7kNNWjozwyzZKGJ2YQQoanr/LcVdRP+qnYRZB Q==;
X-CSE-ConnectionGUID: uFPlYyUSQ663SY3eyWFGzg==
X-CSE-MsgGUID: 4MfR0dpJQceZmhTQlpErMw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="415145"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="415145"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 19:25:44 -0800
X-CSE-ConnectionGUID: BM1Fx6DKT4+How9k4IySog==
X-CSE-MsgGUID: T1IMKM4gRBax+VJWSzLA3A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15912938"
Received: from emr-371.sh.intel.com ([10.112.106.129])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 19:25:40 -0800
From: Baoli Zhang <baoli.zhang@linux.intel.com>
To: intel-xe@lists.freedesktop.org,
	intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 matthew.brost@intel.com, thomas.hellstrom@linux.intel.com,
 matthew.auld@intel.com, rodrigo.vivi@intel.com,
 himal.prasad.ghimiray@intel.com, honghuan@amd.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch,
 Baoli Zhang <baoli.zhang@linux.intel.com>
Subject: [PATCH 0/4] drm/xe: Fix issues found by syzkaller in VM bind
Date: Fri, 11 Dec 2026 11:25:32 +0800
Message-ID: <20261211032536.115470-1-baoli.zhang@linux.intel.com>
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

We have been running syzkaller against xe on an NVL-S machine
(8086:d742), on an internal instance. It found four issues in the VM
bind paths. Each one can be triggered by any process that can open the
render node:

1. A BO created with a vm_id can be bound into another VM of the same
   file, although the uAPI says it must only ever be bound to its VM.
   Closing the file then destroys the VMA without holding the BO's
   dma-resv, which warns in xe_vma_destroy(), drm_gpuva_unlink() and
   drm_gpuvm_bo_destroy() and can race with other users of the BO.
   Patch 1 rejects such a bind with -EINVAL. Cc stable.

2. user_fence_worker() warns when it cannot write the fence value, but
   the address comes from user space and may be read-only or unmapped
   by then. Patch 2 prints a debug message instead.

3. The size of a userptr bind is only checked against the size of the
   VM, so a large one makes drm_gpusvm_get_pages() allocate more than
   INT_MAX bytes, and kvmalloc() warns. Patch 3 adds
   __GFP_NOWARN, the bind still fails with -ENOMEM.

4. Unbinding a userptr that was never bound, in the same bind ioctl as
   an operation that does update the page tables, hits the lockdep
   assert in unbind_op_commit(), because unbind_op_prepare() skipped the
   VMA and did not ask for the svm notifier_lock. Patch 4 only touches
   the userptr state when the VMA was bound.

The traces in the commit messages come from the syzkaller instance,
which runs a v7.3-based kernel. The patches are on drm-xe-next.

Testing, on the NVL-S machine, drm-xe-next 7f95ee3475af with KASAN and
PROVE_LOCKING, with and without the series:

- A small reproducer for each issue (raw xe uAPI): without the series
  each one gives the warnings above, and the private BO bind into the
  other VM succeeds. With it there are no warnings, that bind fails
  with -EINVAL and the huge userptr bind with -ENOMEM.
- IGT (be3d4e258) xe_vm and xe_waitfence, and the userptr and basic
  subtests of xe_exec_basic, xe_exec_fault_mode, xe_exec_compute_mode
  and xe_exec_threads, 408 subtests: the same results with and without
  the series (340 pass, 66 skip for multi-GPU or multi-queue, and
  bind-array-enobufs and bind-array-conflict-error-inject fail in both,
  as the kernel has no xe error injection).

No i915 code is touched. I can send the reproducers as IGT tests if
that helps.

Thanks,
Baoli

Baoli Zhang (4):
  drm/xe: Reject binding a VM-private BO into another VM
  drm/xe/sync: Do not WARN when a user fence address is not writable
  drm/gpusvm: Do not WARN when a user-sized pages array cannot be
    allocated
  drm/xe: Fix notifier_lock assert when unbinding a never bound userptr

 drivers/gpu/drm/drm_gpusvm.c |  5 +++--
 drivers/gpu/drm/xe/xe_pt.c   | 10 +++++++++-
 drivers/gpu/drm/xe/xe_sync.c |  2 +-
 drivers/gpu/drm/xe/xe_vm.c   |  6 ++++++
 4 files changed, 19 insertions(+), 4 deletions(-)


base-commit: 7f95ee3475af00d483be128a238e737e251dc446
-- 
2.43.0

