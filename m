Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75F87606A33C
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 19:45:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aQPgE7o3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DB0F810EEDA;
	Fri, 11 Dec 2026 19:45:32 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ACB0510EEAE;
 Fri, 11 Dec 2026 19:45:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797018326; x=1828554326;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=nZNnK6//rzf/YI8uzjBhT6oCvr9doeuHsoKTc8TeLM8=;
 b=aQPgE7o33X5TIMaNyR0cZoVQZiyexsPsySRiTPfzxr44ZLpbPeM8ocu7
 w+9AP4LLlFQd+Sqa73ciJ6og356lz3wqES8F51gaG/W3/KtWKycqDZE3T
 Wfsv9BpzUPbWmbOt3xcdg4opVRCSbu8X8G3I5JhvXNHzFCKqrEBAwxe0z
 62oK6TC+KE/IKFESezUVq0JUUJpetZVNlQ1kz5AEpBq8QTGIPpjXI4Yjb
 Gqg6ziw/pUnfgFCjRaBqeiHsOAEbTDT+nQOFx2XjwuDmOyNywjQdtG0+K
 qipX3VEEdGjlm8fzTKxMwyoUwZ4SReONyEOVeO8cqoOeDeyiREFQVkV1+ Q==;
X-CSE-ConnectionGUID: C6QVwZK+Ql2/vBVzcTCl0g==
X-CSE-MsgGUID: US0cfZSMT5WulRNiEgR2fA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5898849"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="5898849"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 11:45:26 -0800
X-CSE-ConnectionGUID: Oo0cGihJTUahMaInFYGFDA==
X-CSE-MsgGUID: 2dPd1gW3Qo6kGB6bHwI7uQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15909798"
Received: from gfx-coremm-kmd15.iind.intel.com ([10.223.55.8])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 11:45:25 -0800
From: Sanjay Yadav <sanjay.kumar.yadav@intel.com>
To: dri-devel@lists.freedesktop.org
Cc: intel-xe@lists.freedesktop.org
Subject: [PATCH v4 0/3] drm/xe: Fix device teardown from the final VM put
Date: Sat, 12 Dec 2026 01:11:20 +0530
Message-ID: <cover.1797012992.git.sanjay.kumar.yadav@intel.com>
X-Mailer: git-send-email 2.43.0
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

Since drm_gpuvm holds a device reference, the final VM put can drop the
last device reference and run device teardown in a worker that teardown
itself waits for, like the async BO free worker flushed by
xe_bo_dev_fini(), or the TTM delayed delete worker drained by
ttm_device_fini().

Deferring the VM destroy alone isn't enough, as drm_gpuvm_free() drops
the device reference in the caller after vm_free() returns.

Patch 1 adds drm_gpuvm_set_free_wq(), so a driver can run the whole
final gpuvm teardown, including the device put, from a workqueue.

Patch 2 uses it in xe with the module-lifetime xe_destroy_wq and drops
the VM destroy_work.

Patch 3 does the parent BO and VM puts last in xe_ttm_bo_destroy(), as
the device must not be used after them.

Patch 1 touches drm_gpuvm, so it needs an ack from the drm_gpuvm
maintainer to go through drm-xe.

v4:
- Defer the final free in drm_gpuvm instead of in xe, as holding a
  device reference in the VM destroy worker still lets the caller's
  device put be the last one (Sashiko, Matt).
- Split the xe_ttm_bo_destroy() put reordering into its own patch.
- Drop "drm/xe/bo: Queue async BO free on the module-lifetime destroy
  wq", as the async BO free worker no longer runs device teardown.

Sanjay Yadav (3):
  drm/gpuvm: Allow deferring the final free to a driver workqueue
  drm/xe/vm: Defer the final VM free to xe_destroy_wq
  drm/xe/bo: Put the parent BO and VM last in xe_ttm_bo_destroy()

 drivers/gpu/drm/drm_gpuvm.c      | 55 ++++++++++++++++++++++++++++++--
 drivers/gpu/drm/xe/xe_bo.c       | 13 +++++---
 drivers/gpu/drm/xe/xe_module.c   | 13 ++++++++
 drivers/gpu/drm/xe/xe_module.h   |  2 ++
 drivers/gpu/drm/xe/xe_vm.c       | 27 +++++-----------
 drivers/gpu/drm/xe/xe_vm_types.h |  7 ----
 include/drm/drm_gpuvm.h          | 22 ++++++++++++-
 7 files changed, 105 insertions(+), 34 deletions(-)

-- 
2.43.0

