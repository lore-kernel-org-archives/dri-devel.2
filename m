Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8F47606A325
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 01:58:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VWtSOHdj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 06AE8113145;
	Fri, 11 Dec 2026 01:58:16 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DF424113137;
 Fri, 11 Dec 2026 01:58:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796954283; x=1828490283;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=Ne3v4B6AwNWQTiwjjMitGaIoUq6CP8hIppu72YImczE=;
 b=VWtSOHdjtdQ+yON5kxts3TytyOVGkz5MIrEvKe/17WmDFXyYGOiVr+U9
 RCE7iucraOS2koq30o7qG+xscws4aMZMOCwm3+G4lRblrwTevPEb+4m41
 0iSBaSvXZxhb7ZNlg0UtjKwArrA1x6G0/qzGMa/9WbJ/vwOqqbhDNXs6g
 1TW1xlA3/3VnW9Pi0EpHkAUlUs4k82ydk9kJGrCKgXbgYMMvOz8YukIB/
 7y8uPiIzNqYgshz1UsB1TP/ifinenpqMNrD0DGXX/J1lVWSWkaOBXdR1q
 l8w6p08cRnsUTwpKAJksYPOVSW3Io+Tiqy6VO/CWuy1lCcgy4iwd6hc49 g==;
X-CSE-ConnectionGUID: z89PnxZ9Qhm5EczAg1PoDw==
X-CSE-MsgGUID: 81oeolkrSwKvi22MihLPOA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5958294"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5958294"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 17:57:38 -0800
X-CSE-ConnectionGUID: LAxv+q34TWC/o5xbVpqIoA==
X-CSE-MsgGUID: 6d/oipJvQduiY41WLlEn9A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="7228858"
Received: from gsse-cloud1.jf.intel.com ([10.54.39.91])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 17:57:35 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: intel-xe@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Cc: =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Matthew Auld <matthew.auld@intel.com>, stable@vger.kernel.org
Subject: [PATCH v7 22/30] drm/xe: Lock the bo in xe_bo_dma_unmap_pinned()
Date: Thu, 10 Dec 2026 17:57:20 -0800
Message-Id: <20261211015728.724000-23-matthew.brost@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211015728.724000-1-matthew.brost@intel.com>
References: <20261211015728.724000-1-matthew.brost@intel.com>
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

xe_bo_apply_to_pinned() drops xe->pinned.lock before invoking the
callback with only a bo reference held. Unlike the other pinned
callbacks, xe_bo_dma_unmap_pinned() does not take the bo's dma-resv lock,
so on device removal it can race with an importer unpinning an exported
bo (xe_bo_unpin_external()) followed by an eviction that unmaps the same
tt, resulting in a double DMA unmap and sg table free. The imported-bo
branch also calls dma_buf_unmap_sgt(), which asserts that the dma-resv
lock is held.

Take the bo lock around the unmap.

Fixes: 3cbb651117ff ("drm/xe/bo: Add a bo remove callback")
Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Cc: Matthew Auld <matthew.auld@intel.com>
Cc: stable@vger.kernel.org # v6.16+
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Reviewed-by: Matthew Auld <matthew.auld@intel.com>
---
 drivers/gpu/drm/xe/xe_bo.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
index 5b7bb9f2c3fe..eb6eaadb02a8 100644
--- a/drivers/gpu/drm/xe/xe_bo.c
+++ b/drivers/gpu/drm/xe/xe_bo.c
@@ -2654,8 +2654,15 @@ int xe_bo_restore_pinned(struct xe_bo *bo)
 int xe_bo_dma_unmap_pinned(struct xe_bo *bo)
 {
 	struct ttm_buffer_object *ttm_bo = &bo->ttm;
-	struct ttm_tt *tt = ttm_bo->ttm;
+	struct ttm_tt *tt;
 
+	/*
+	 * The caller only holds a reference: without the lock, a concurrent
+	 * unpin followed by eviction or destruction may unmap, or free, the
+	 * same tt.
+	 */
+	xe_bo_lock(bo, false);
+	tt = ttm_bo->ttm;
 	if (tt) {
 		struct xe_ttm_tt *xe_tt = container_of(tt, typeof(*xe_tt), ttm);
 
@@ -2670,6 +2677,7 @@ int xe_bo_dma_unmap_pinned(struct xe_bo *bo)
 				       &xe_tt->ttm);
 		}
 	}
+	xe_bo_unlock(bo);
 
 	return 0;
 }
-- 
2.34.1

