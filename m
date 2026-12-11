Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53E3E606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 03:26:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TtczBRbn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7893411217C;
	Fri, 11 Dec 2026 03:26:12 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3EF9E10FA1D;
 Fri, 11 Dec 2026 03:26:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796959567; x=1828495567;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=07vgHWU3BW8Ok4CEgVUJolf89mLcoyWzX2WTXso0WYo=;
 b=TtczBRbnpoMGQk6NpllLl53nvMqHaVxk0vm63KSID8xIxSUynPoyatQO
 4Zpef2hTGZ3ZRqa8ytx9pF/UBnYhUGjpKkHMy7Do8eeSak/GJM3MQqCXu
 n/QawdC6gzXd2IOqayAFy3dLhyRqf2yoUY7hPRke9Iir7ARzvbN/XSDsF
 Eu6FmeUuumEvQjnxdwM51BLviQuMHJRR2U8sM82gaZs2QvkpT3WYvcd0c
 MMYhUBtZ64hpzqGQAxecBQmbRVDaJY5mwRNHyM8Y36SAPnWrIkqOOYvBe
 PvFvDNqBtVfNjbFOGzxb46ryheWg7r9bSISx/gFXt1aZkhmvrLEJjOkpw g==;
X-CSE-ConnectionGUID: ipH1rZKPQ9OFyxPBkTGsWg==
X-CSE-MsgGUID: WQSBBBYyTa+vE9UNpXdJrA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="415181"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="415181"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 19:26:06 -0800
X-CSE-ConnectionGUID: 7iXUL+WxRFKADtYi8ydtOg==
X-CSE-MsgGUID: yxaTj/NuSRSoaYunpD1qVQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15913083"
Received: from emr-371.sh.intel.com ([10.112.106.129])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 19:26:02 -0800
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
Subject: [PATCH 4/4] drm/xe: Fix notifier_lock assert when unbinding a never
 bound userptr
Date: Fri, 11 Dec 2026 11:25:36 +0800
Message-ID: <20261211032536.115470-5-baoli.zhang@linux.intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211032536.115470-1-baoli.zhang@linux.intel.com>
References: <20261211032536.115470-1-baoli.zhang@linux.intel.com>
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Syzkaller hit a lockdep assertion on a kernel with CONFIG_PROVE_LOCKING:

  WARNING: drivers/gpu/drm/xe/xe_pt.c:2570 at unbind_op_commit+0x5bc/0x6d0 drivers/gpu/drm/xe/xe_pt.c:2570 [xe], CPU#8: syz.3.6/2788
  ...
   op_commit+0x796/0xa30 drivers/gpu/drm/xe/xe_pt.c:2630 [xe]
   xe_pt_update_ops_run+0xfcf/0x1de0 drivers/gpu/drm/xe/xe_pt.c:2841 [xe]
   ...
   xe_vm_bind_ioctl+0x1e81/0x2440 drivers/gpu/drm/xe/xe_vm.c:4105 [xe]

unbind_op_prepare() skips a VMA that isn't bound on the tile, so for a
userptr it doesn't set needs_svm_lock, and the svm notifier_lock may not
be taken. But op_commit() calls unbind_op_commit() for the VMA anyway.
tile_present is already zero there, so it goes on to remove the userptr
from the invalidated list and asserts that the notifier_lock is held.
This can happen, for example, when a userptr in a fault mode VM is
bound without DRM_XE_VM_BIND_FLAG_IMMEDIATE and then unbound, before the
GPU faults it in, in the same bind ioctl as an operation that does
update the page tables.

Fix this by touching the userptr state only if the VMA was bound on one
of the tiles being unbound, which is when unbind_op_prepare() asked for
the lock. A userptr is only put on the invalidated list in non-fault
mode, where it is always bound, and xe_userptr_destroy() removes it from
that list anyway.

Fixes: e8babb280b5e ("drm/xe: Convert multiple bind ops into single job")
Signed-off-by: Baoli Zhang <baoli.zhang@linux.intel.com>
---
 drivers/gpu/drm/xe/xe_pt.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_pt.c b/drivers/gpu/drm/xe/xe_pt.c
index 0e0bf428df0f7..b35c4901d77e0 100644
--- a/drivers/gpu/drm/xe/xe_pt.c
+++ b/drivers/gpu/drm/xe/xe_pt.c
@@ -2625,6 +2625,8 @@ static void unbind_op_commit(struct xe_vm *vm, struct xe_vma *vma,
 			     struct dma_fence **fences, int fence_count,
 			     enum dma_resv_usage usage, u8 tile_mask)
 {
+	bool was_present = vma->tile_present & tile_mask;
+
 	xe_assert(vm->xe, !xe_vma_is_cpu_addr_mirror(vma));
 
 	vma_add_fences(vma, fences, fence_count, usage);
@@ -2632,7 +2634,13 @@ static void unbind_op_commit(struct xe_vm *vm, struct xe_vma *vma,
 	vma->tile_present &= ~tile_mask;
 	if (!vma->tile_present) {
 		list_del_init(&vma->combined_links.rebind);
-		if (xe_vma_is_userptr(vma)) {
+		/*
+		 * If the VMA wasn't bound on any of these tiles,
+		 * unbind_op_prepare() skipped it and the svm notifier_lock may
+		 * not be held. A userptr that isn't bound has nothing to
+		 * remove here.
+		 */
+		if (was_present && xe_vma_is_userptr(vma)) {
 			xe_svm_assert_held_read_or_inject_write(vm);
 
 			spin_lock(&vm->userptr.invalidated_lock);
-- 
2.43.0

