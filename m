Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84B84606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 19:47:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=g/WDGDGI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B1E0810EEAE;
	Fri, 11 Dec 2026 19:47:02 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 83D2D10EA35;
 Fri, 11 Dec 2026 19:46:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797018414; x=1828554414;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=NbQEHCZuXTmQwyAqGUSkCH2lNdGWdMglHzBe1+GoN+Q=;
 b=g/WDGDGIKehMpkO2c8FMJ6VdrZMybfHWq4QN6n4ktd/IPgqtEQI+5TPU
 +HGcf0pu4f2gEUw8gJJBCe6nQ14CgdCDrRe4XsnfaLZFkDwQYMZlh2D44
 hbzuOnKka9lcJpSGe4oCJST4ut0g5OSVg5+rPB/Mkar6gA+4meQlfR2Hq
 0FwS+x063R8GHHlzoDX57u5alNWLFqVLWGPYVCJIyDWEIaBiNMgAQM18X
 fszQurJoK/8xsysswDi+xGPJOCKJAxtFfhQpsZv9zm4HCu2joXNj1ppOr
 OyX/w15e1rUjeuHgq72U7VscvL6zsoClUARD+JB2Qm0qdxk/CZEmFppCc w==;
X-CSE-ConnectionGUID: cGv9fJQ0Q4Wg2+FHXLBl/Q==
X-CSE-MsgGUID: T2xBinCiSbSPabRIul9ipQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5898949"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="5898949"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 11:46:54 -0800
X-CSE-ConnectionGUID: 1edgt28ASC6hTzXQElb3nQ==
X-CSE-MsgGUID: +xYe0+1+Sri4/7MXcUa3KQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15910100"
Received: from gfx-coremm-kmd15.iind.intel.com ([10.223.55.8])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 11:46:53 -0800
From: Sanjay Yadav <sanjay.kumar.yadav@intel.com>
To: dri-devel@lists.freedesktop.org
Cc: intel-xe@lists.freedesktop.org, Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>,
 Tejas Upadhyay <tejas.upadhyay@intel.com>
Subject: [PATCH v4 3/3] drm/xe/bo: Put the parent BO and VM last in
 xe_ttm_bo_destroy()
Date: Sat, 12 Dec 2026 01:11:23 +0530
Message-ID: <4fdbce1aca4e0fcc31f99255366e5ed9705e7254.1797012992.git.sanjay.kumar.yadav@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797012992.git.sanjay.kumar.yadav@intel.com>
References: <cover.1797012992.git.sanjay.kumar.yadav@intel.com>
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

xe_ttm_bo_destroy() puts the VM and the parent BO before it is done with
the device. Since drm_gpuvm holds a device reference, either put can
lead to the last device put, possibly from another context such as the
deferred VM free, while xe_ttm_bo_destroy() still uses the device for
the vram_userfault lock.

Do both puts last.

v4:
- Split out from the VM put fix.

Fixes: c2d72717e0a9 ("drm/gpuvm: take refcount on DRM device")
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Cc: Tejas Upadhyay <tejas.upadhyay@intel.com>
Signed-off-by: Sanjay Yadav <sanjay.kumar.yadav@intel.com>
---
 drivers/gpu/drm/xe/xe_bo.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
index c89b39b503fe..c098407286b9 100644
--- a/drivers/gpu/drm/xe/xe_bo.c
+++ b/drivers/gpu/drm/xe/xe_bo.c
@@ -2097,6 +2097,8 @@ static void xe_ttm_bo_destroy(struct ttm_buffer_object *ttm_bo)
 {
 	struct xe_bo *bo = ttm_to_xe_bo(ttm_bo);
 	struct xe_device *xe = ttm_to_xe_device(ttm_bo->bdev);
+	struct xe_bo *parent = bo->parent_obj;
+	struct xe_vm *vm = NULL;
 	struct xe_tile *tile;
 	u8 id;
 
@@ -2118,10 +2120,7 @@ static void xe_ttm_bo_destroy(struct ttm_buffer_object *ttm_bo)
 #endif
 
 	if (bo->vm && (xe_bo_is_user(bo) || bo->flags & XE_BO_FLAG_PAGETABLE))
-		xe_vm_put(bo->vm);
-
-	if (bo->parent_obj)
-		xe_bo_put(bo->parent_obj);
+		vm = bo->vm;
 
 	mutex_lock(&xe->mem_access.vram_userfault.lock);
 	if (!list_empty(&bo->vram_userfault_link))
@@ -2129,6 +2128,12 @@ static void xe_ttm_bo_destroy(struct ttm_buffer_object *ttm_bo)
 	mutex_unlock(&xe->mem_access.vram_userfault.lock);
 
 	kfree(bo);
+
+	/* Either put may lead to the last device put, so don't use @xe after */
+	if (parent)
+		xe_bo_put(parent);
+	if (vm)
+		xe_vm_put(vm);
 }
 
 static void xe_gem_object_free(struct drm_gem_object *obj)
-- 
2.43.0

