Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F5AF606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:08:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eIxXa1hS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DC2AD10E0F2;
	Wed,  2 Dec 2026 08:08:34 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 41C4810E433;
 Wed,  2 Dec 2026 08:08:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796198908; x=1827734908;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=5bm5WRAcirpQwBSPlf+C10zSfnTrp8P47N2idkvJMFM=;
 b=eIxXa1hSYyZlccDY5DwXs2GDdOquSxKz2tnbRDxPBxEXAzm+bldx57fO
 3URY4wUd1mLfDfIjuZ7pHuKE4aX8aZF+J7rWSSNIR/TMl+uyCI3EWCOpz
 1flMeL9GMIfZjWipGoLuRYtqfNxOUCDcpqsaVFuNK1lB11pATypSY/lil
 bEsp3ewUfnBDV3rzWVy5W4H7GocW1AlLIGB8UQ/1yixP0Z2Xm42kjii1d
 wr24Nplp/NEsm0lHaQhNad0UfBq6p5wiMDlt7Jd+VTKrsPnndtlK3BG3H
 KNWKBzuU/aFqahTiUr447cKGV6qBkm2LQMETt0FIPy5t1iS1HOYFboYji g==;
X-CSE-ConnectionGUID: +AAo+rMCQs6sjHd3uvUwhg==
X-CSE-MsgGUID: stVf93coSmW5WcWRxDDjuw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5016275"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5016275"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 00:08:27 -0800
X-CSE-ConnectionGUID: ISKjUucWSu+1UBVJYBKNog==
X-CSE-MsgGUID: oLvI6Yo8RAaG5IhCOc8rng==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13827176"
Received: from varungup-desk.iind.intel.com ([10.190.238.71])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 00:08:25 -0800
From: Arvind Yadav <arvind.yadav@intel.com>
To: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Cc: matthew.brost@intel.com, thomas.hellstrom@linux.intel.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, himal.prasad.ghimiray@intel.com
Subject: [PATCH] drm/gpusvm: Retry invalid inline DMA mappings after HMM faults
Date: Wed,  2 Dec 2026 13:38:17 +0530
Message-ID: <20261202080817.55658-1-arvind.yadav@intel.com>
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a devmem callback is present, drm_gpusvm_get_pages() continues
through HMM even if the existing DMA mapping is valid. Invalidation
during this window can unmap the DMA mapping while leaving its inline
storage intact.

HMM refreshes notifier_seq internally, so the later sequence check
can pass. The inline entry causes DMA array allocation to be skipped,
but the mapper then treats the stored DMA address as an array pointer.
This results in:

  BUG: KASAN: user-memory-access in drm_gpusvm_get_pages+0xe12/0x1380 [drm_gpusvm_helper]
  Write of size 16 at addr 000000027abfd000 by task kworker/u64:71/693678
  Workqueue: xe_prefetch_work_queue prefetch_work_func [xe]

Before mapping, check for invalid inline storage under the notifier
lock. Clear it and retry so a DMA array is allocated before the mapper
writes to it. The retry uses the existing timeout.

Fixes: 8d242e452ed7 ("drm/gpusvm: keep a single DMA mapping inline for THP")
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Signed-off-by: Arvind Yadav <arvind.yadav@intel.com>
---
 drivers/gpu/drm/drm_gpusvm.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/gpu/drm/drm_gpusvm.c b/drivers/gpu/drm/drm_gpusvm.c
index de2fa2684e84..fd071eb85e24 100644
--- a/drivers/gpu/drm/drm_gpusvm.c
+++ b/drivers/gpu/drm/drm_gpusvm.c
@@ -1888,6 +1888,17 @@ int drm_gpusvm_get_pages(struct drm_gpusvm *gpusvm,
 			if (drm_gpusvm_pages_valid(gpusvm, &svm_pages[p]))
 				continue;
 
+			/*
+			 * HMM may refresh notifier_seq after invalidation, leaving stale
+			 * inline storage. Clear it and retry to allocate a DMA array.
+			 */
+			if (svm_pages[p].flags.inline_dma_mapping) {
+				__drm_gpusvm_free_pages(gpusvm, &svm_pages[p]);
+				drm_gpusvm_notifier_unlock(gpusvm);
+				kvfree(pfns);
+				goto retry;
+			}
+
 			err = drm_gpusvm_dma_map_pages(gpusvm, &svm_pages[p], pfns,
 						       npages, ctx, dma_dir);
 			if (err) {
-- 
2.43.0

