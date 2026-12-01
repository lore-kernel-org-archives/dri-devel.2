Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEBBE606A320
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 15:09:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QJ5s19bo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4549410F9CD;
	Tue,  1 Dec 2026 15:09:01 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CE28B10F9CD
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 15:08:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796137735; x=1827673735;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=VpLVO2u2enRrL1KbNDiYcRV89jvh4n5IoVYZ4rzd0fQ=;
 b=QJ5s19boGhzH5822qEjiv4wcdjknAebRS7tLW9cwuityzHcftAV514Ne
 0LJVYhDGRc/Kl3AXaoZsdV/HA53YsbCMatIoNteYVcuMlQhT3CSutkUKG
 2o7zvYWh634xiAEJKhHpQ6Q7AQju3q5G6SOCKpjVlTE3TP2mqHO/Xd6XX
 +s9kjOVRRAvcjBxnw872pxSPU/GF3wD2nlE3ksVr5813TPQwWCaswAdnr
 EqoK5iaT26+bqisIWteunNdpWhBhoCDKJcnRp7iIG3Mzn0+hBNUAz6wIt
 XaZoTIS3lEu1Dfol8PVP0+e2npIbmMBONqqCJSD+AEVKA4PxtXoSX1Lbv Q==;
X-CSE-ConnectionGUID: tpiaYg3aTAefjDVPeOIYYA==
X-CSE-MsgGUID: Z7EvATZBQ26ye/j/4B7F8A==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4928273"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4928273"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 07:08:55 -0800
X-CSE-ConnectionGUID: pSCkkCrMSjW4WT9pvDrQrA==
X-CSE-MsgGUID: +ixHNG5/T7G189NpFj0dTA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; d="scan'208";a="13078353"
Received: from try2-8594.igk.intel.com ([10.91.220.58])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 07:08:54 -0800
From: Dawid Osuchowski <dawid.osuchowski@linux.intel.com>
To: dri-devel@lists.freedesktop.org
Cc: oded.gabbay@gmail.com, jeff.hugo@oss.qualcomm.com,
 karol.wachowski@linux.intel.com, lizhi.hou@amd.com,
 andrzej.kacprowski@linux.intel.com, dawid.osuchowski@linux.intel.com,
 Jozef Wludzik <jozef.wludzik@linux.intel.com>
Subject: [PATCH 3/3] accel/ivpu: Shorten bo_list_lock hold time in BO free
Date: Tue,  1 Dec 2026 16:01:50 +0100
Message-ID: <20261201150150.653061-4-dawid.osuchowski@linux.intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201150150.653061-1-dawid.osuchowski@linux.intel.com>
References: <20261201150150.653061-1-dawid.osuchowski@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Organization: Intel Technology Poland sp. z o.o. - ul. Slowackiego 173,
 80-298 Gdansk - KRS 101882 - NIP 957-07-52-31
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jozef Wludzik <jozef.wludzik@linux.intel.com>

ivpu_gem_bo_free() held bo_list_lock across the whole BO unbind,
including MMU unmapping, TLB invalidation and DMA unmapping.

Unbind the BO under its reservation lock first, and take bo_list_lock
only around list_del() at the end. Context teardown can still find the
BO on the list until it is unbound, and the reservation lock serializes
the two unbind paths, so the context outlives any unbind in progress in
the free path.

Signed-off-by: Jozef Wludzik <jozef.wludzik@linux.intel.com>
Signed-off-by: Dawid Osuchowski <dawid.osuchowski@linux.intel.com>
---
 drivers/accel/ivpu/ivpu_gem.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/accel/ivpu/ivpu_gem.c b/drivers/accel/ivpu/ivpu_gem.c
index 276f2a04aeda..d4250d8d576a 100644
--- a/drivers/accel/ivpu/ivpu_gem.c
+++ b/drivers/accel/ivpu/ivpu_gem.c
@@ -311,9 +311,6 @@ static void ivpu_gem_bo_free(struct drm_gem_object *obj)
 
 	drm_WARN_ON(&vdev->drm, list_empty(&bo->bo_list_node));
 
-	mutex_lock(&vdev->bo_list_lock);
-	list_del(&bo->bo_list_node);
-
 	drm_WARN_ON(&vdev->drm, !drm_gem_is_imported(&bo->base.base) &&
 		    !dma_resv_test_signaled(obj->resv, DMA_RESV_USAGE_READ));
 	drm_WARN_ON(&vdev->drm, ivpu_bo_size(bo) == 0);
@@ -323,6 +320,8 @@ static void ivpu_gem_bo_free(struct drm_gem_object *obj)
 	ivpu_bo_unbind_locked(bo);
 	ivpu_bo_unlock(bo);
 
+	mutex_lock(&vdev->bo_list_lock);
+	list_del(&bo->bo_list_node);
 	mutex_unlock(&vdev->bo_list_lock);
 
 	drm_WARN_ON(&vdev->drm, bo->mmu_mapped);
-- 
2.43.0

