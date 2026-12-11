Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F17A2606A327
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 06:51:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dTsg6isi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 107071128CE;
	Fri, 11 Dec 2026 06:51:25 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E1DB41126DF;
 Fri, 11 Dec 2026 06:51:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796971878; x=1828507878;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=Ad4zbhMM/v+aW9PTCMjboHs2EQw9CgTB03mLLvYFOrQ=;
 b=dTsg6isicAa5F9FgWCxuIhvouAe6B+V4b5rxItqAIlMeb7oaL/EILKwz
 kZnqvIyWE9wz+ZoNlROBjlPTHYcEiYEeP7yEcR1+RG+UHjkPd7TSJILbz
 eLx56C/kriM47nZwj9dU9mgkKLaeLFdql0CcXAMVPGrmgRC/+Ynof30zA
 py9COANAw0mgs+JezN93+NCotVy1UPUhj6SW5czK2CZitCzPXeWjklPa0
 hZ4SKViA8Ilhk/iiloe8JO4ESqW/wATQkgcsNKaTOnXFyPfuWPgOSMC/p
 16xXnD9/lv9XAxg2uSJgcxqcASmyKNECOVlcXnIk6u2NP5IBZWMHx/cM5 A==;
X-CSE-ConnectionGUID: lVTidE+PTFafRI/Dc9y0WA==
X-CSE-MsgGUID: aZSOOryzQnWPvqzX/GGadg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5912868"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5912868"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 22:50:54 -0800
X-CSE-ConnectionGUID: o1jBgvhfS2qtW4VrBb1HWw==
X-CSE-MsgGUID: acgzQwnuTSqQPEwAjVQdVg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="16347264"
Received: from gsse-cloud1.jf.intel.com ([10.54.39.91])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 22:50:53 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: intel-xe@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Cc: =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Matthew Auld <matthew.auld@intel.com>, stable@vger.kernel.org
Subject: [PATCH v8 20/29] drm/xe: Don't DMA map tt pages after device unplug
Date: Thu, 10 Dec 2026 22:50:33 -0800
Message-Id: <20261211065042.961733-21-matthew.brost@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211065042.961733-1-matthew.brost@intel.com>
References: <20261211065042.961733-1-matthew.brost@intel.com>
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

xe_bo_pci_dev_remove_all() drops all DMA mappings on device removal:
non-exported bos are purged and exported dma-bufs are moved out to
system. However, nothing prevents an exported dma-buf from being moved
back to TT afterwards, e.g. via DMA_BUF_IOCTL_SYNC ->
xe_dma_buf_begin_cpu_access() -> xe_bo_migrate(bo, XE_PL_TT), which
re-establishes a DMA mapping for a device that is going away. Once the
pci device has been removed from its IOMMU group, unmapping that tt on
dma-buf release dereferences a NULL iommu group.

Refuse non-eviction moves to TT once the device is unplugged.
drm_dev_unplug() completes before xe_bo_pci_dev_remove_all() evicts bos
under their dma-resv lock and the move runs under the same lock, so a
mapping created before the unplug is evicted, and any later move to TT
sees the unplugged device. Evictions stay allowed:
xe_bo_pci_dev_remove_all() itself moves exported dma-bufs VRAM -> TT ->
SYSTEM, where the copy out of VRAM needs the TT mapping and the final
TT -> SYSTEM pass drops it. begin_cpu_access() already ignores
migration failures, leaving CPU access in the system placement.

v6:
 - Allow eviction moves to TT after unplug, xe_bo_pci_dev_remove_all()
   needs them to move exported dma-bufs out of VRAM (Sashiko)
v8:
 - Don't reject the temporary TT hop of a VRAM -> SYSTEM eviction
   (Sashiko)

Fixes: 3cbb651117ff ("drm/xe/bo: Add a bo remove callback")
Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Cc: Matthew Auld <matthew.auld@intel.com>
Cc: stable@vger.kernel.org # v6.16+
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Reviewed-by: Matthew Auld <matthew.auld@intel.com>
---
 drivers/gpu/drm/xe/xe_bo.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
index 0a8352eb098a..2505d40cdd4c 100644
--- a/drivers/gpu/drm/xe/xe_bo.c
+++ b/drivers/gpu/drm/xe/xe_bo.c
@@ -1840,6 +1840,25 @@ static int xe_bo_move(struct ttm_buffer_object *ttm_bo, bool evict,
 		return 0;
 	}
 
+	/*
+	 * Once the device is unplugged, xe_bo_pci_dev_remove_all() has dropped
+	 * (or is about to drop, under each bo's lock) all DMA mappings. Don't
+	 * create new ones, e.g. when an exported dma-buf moved out to system
+	 * is migrated back to TT by begin_cpu_access(): such a mapping would
+	 * outlive the device's IOMMU group and crash on unmap. Evictions are
+	 * exempt: xe_bo_pci_dev_remove_all() itself evicts exported dma-bufs
+	 * VRAM -> TT -> SYSTEM, the copy out of VRAM needs the TT mapping and
+	 * the final TT -> SYSTEM pass drops it again. So is the temporary hop
+	 * through TT when such an eviction goes VRAM -> SYSTEM because TT is
+	 * over its limit, which TTM does not flag as an eviction.
+	 */
+	if (ttm_bo->type != ttm_bo_type_sg && new_mem->mem_type == XE_PL_TT &&
+	    !evict &&
+	    !(mem_type_is_vram(old_mem_type) &&
+	      (new_mem->placement & TTM_PL_FLAG_TEMPORARY)) &&
+	    drm_dev_is_unplugged(&xe->drm))
+		return -ENODEV;
+
 	/* Bo creation path, moving to system or TT. */
 	if ((!old_mem && ttm) && !handle_system_ccs) {
 		if (new_mem->mem_type == XE_PL_TT)
-- 
2.34.1

