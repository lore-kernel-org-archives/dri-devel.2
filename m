Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3492E606A331
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 06:51:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PaKWzNk0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4BF0C1125B8;
	Fri, 11 Dec 2026 06:51:18 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ABD431128D0;
 Fri, 11 Dec 2026 06:51:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796971869; x=1828507869;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=g9xsgwJtJpcEYq96lwTECtEO6INQWwyaeAEpHaPg5pk=;
 b=PaKWzNk0eSRUtpJt5FYZp+POoRBnxMNJ53+/kLoxpa3xhzjC0IPmwNpo
 rJ12UI8J+I25uO3b5LKtPt/wMD2m+T69DfTeoWI5RF2hm+HoTkbPUg4OJ
 fvcaoAFapF5IIOUXutb7Lqqk7eEdL+R7NI+nOcOo0OHBBM+e7lBBvrUrm
 TKbK7P+I6t9okPPUEVt78dGAV1zTquvu4kcpY23vL6QhPwYThjorRBeoW
 Rgo+cJJoGemCTr63FbkSV41z/Ivo3xMe604nseXskF2pLHVr0RNWIHZAn
 ccQ9sk0vuVnsKJ94j+vZdoiXtYG2nJaiWLKPR8P7pocIz8fA3uWqseaKv w==;
X-CSE-ConnectionGUID: Upo2bxHeRMeRcy5u1inygg==
X-CSE-MsgGUID: 64vz/oEvRa+rKKpThsSWgQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5912796"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5912796"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 22:50:53 -0800
X-CSE-ConnectionGUID: elwkNNr9TRSEcObCbvgbAg==
X-CSE-MsgGUID: s7TgwsOrSpuSm5HJ/Fn6ag==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="16347243"
Received: from gsse-cloud1.jf.intel.com ([10.54.39.91])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 22:50:52 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: intel-xe@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Cc: Carlos Santa <carlos.santa@intel.com>, Ryan Neph <ryanneph@google.com>,
 Natalie Vock <nat@pixelcluster.dev>,
 Arun Pravin <arunpravin.paneerselvam@amd.com>,
 Matthew Auld <matthew.auld@intel.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, linux-kernel@vger.kernel.org,
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>
Subject: [PATCH v8 13/29] drm/xe: Implement the ttm_device_funcs.defrag
 callback
Date: Thu, 10 Dec 2026 22:50:26 -0800
Message-Id: <20261211065042.961733-14-matthew.brost@intel.com>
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

Implement &ttm_device_funcs.defrag so ttm_bo_defrag() can re-back Xe BOs
with beneficial-order pages.

TTM hands the callback the BO already pointing at the new tt, which shares
every chunk it did not replace with the old, still populated tt. DMA map
the new tt, invalidate the BO's VMAs so they rebind to it, and relocate
the contents on the GPU via xe_migrate_copy_defrag(), reading the old
pages through the old tt's sg table. The copy fence is added to the BO's
kernel fences, behind which TTM releases the old tt, so the callback need
not block.

Only BOs with system placement are defragged, so the tt never carries
DGFX FlatCCS backup pages the copy would drop. On a wedged device fail
rather than commit uncopied backing.

v7:
 - New patch (Natalie)
v8:
 - Document that the wedged check is best effort (Sashiko)

Cc: Carlos Santa <carlos.santa@intel.com>
Cc: Ryan Neph <ryanneph@google.com>
Cc: Natalie Vock <nat@pixelcluster.dev>
Cc: Arun Pravin <arunpravin.paneerselvam@amd.com>
Cc: Matthew Auld <matthew.auld@intel.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
Cc: Maxime Ripard <mripard@kernel.org>
Cc: Thomas Zimmermann <tzimmermann@suse.de>
Cc: David Airlie <airlied@gmail.com>
Cc: Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org
Cc: linux-kernel@vger.kernel.org
Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
---
 drivers/gpu/drm/xe/xe_bo.c | 92 ++++++++++++++++++++++++++++++++++++--
 1 file changed, 89 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
index 3d8d251992a1..f7a9d041f7f1 100644
--- a/drivers/gpu/drm/xe/xe_bo.c
+++ b/drivers/gpu/drm/xe/xe_bo.c
@@ -1541,9 +1541,8 @@ static int xe_bo_move(struct ttm_buffer_object *ttm_bo, bool evict,
 		bo->lru_stamp = jiffies;
 
 	/*
-	 * On failure TTM restores the BO's previous backing (for a defrag move
-	 * only after we return, while bo->ttm is still the new tt), so leave
-	 * the defrag list membership untouched.
+	 * On failure TTM restores the BO's previous backing, so leave the
+	 * defrag list membership untouched.
 	 */
 	if (!ret)
 		xe_bo_defrag_update(bo);
@@ -1551,6 +1550,92 @@ static int xe_bo_move(struct ttm_buffer_object *ttm_bo, bool evict,
 	return ret;
 }
 
+/*
+ * xe_bo_defrag() - &ttm_device_funcs.defrag callback
+ * @ttm_bo: The buffer object, now backed by the new tt.
+ * @old_tt: The previous, still populated tt.
+ * @ctx: The operation context.
+ *
+ * Relocate the contents of the chunks ttm_bo_defrag() replaced from @old_tt
+ * into @ttm_bo's new tt entirely on the GPU and switch the device mappings
+ * over: the new tt is DMA mapped, VMAs are invalidated so they rebind to it,
+ * and the copy fence is added to the BO's kernel fences, behind which TTM
+ * releases @old_tt.
+ *
+ * Return: 0 on success, negative error code on failure, in which case nothing
+ * references or writes the new tt.
+ */
+static int xe_bo_defrag(struct ttm_buffer_object *ttm_bo,
+			struct ttm_tt *old_tt,
+			struct ttm_operation_ctx *ctx)
+{
+	struct xe_device *xe = ttm_to_xe_device(ttm_bo->bdev);
+	struct xe_bo *bo = ttm_to_xe_bo(ttm_bo);
+	struct xe_ttm_tt *old_xe_tt = container_of(old_tt, struct xe_ttm_tt, ttm);
+	struct ttm_resource *res = ttm_bo->resource;
+	bool need_ccs = !IS_DGFX(xe) && xe_bo_needs_ccs_pages(bo);
+	struct xe_migrate *migrate;
+	struct dma_fence *fence;
+	int ret;
+
+	xe_bo_assert_held(bo);
+
+	/*
+	 * Only BOs with system placement are defragged (see
+	 * xe_bo_needs_defrag()), so the tt never carries DGFX FlatCCS backup
+	 * pages the copy would drop.
+	 */
+	xe_assert(xe, bo->flags & XE_BO_FLAG_SYSTEM);
+	xe_assert(xe, res->mem_type == XE_PL_TT);
+
+	if (!xe_bo_defrag_supported(xe))
+		return -EOPNOTSUPP;
+
+	/*
+	 * Wedged queues skip submission, don't commit uncopied backing. Best
+	 * effort only: if the device is wedged or reset once the copy is
+	 * queued, the copy is skipped and the replaced chunks read back as
+	 * zeroes, as TTM zeroes the preallocated chunks.
+	 */
+	if (xe_wedged(xe))
+		return -ENODEV;
+
+	ret = dma_resv_reserve_fences(ttm_bo->base.resv, 1);
+	if (ret)
+		return ret;
+
+	/* TTM unmaps the new tt when it unpopulates it on failure. */
+	ret = xe_tt_map_sg(xe, ttm_bo->ttm);
+	if (ret)
+		return ret;
+
+	ret = xe_bo_move_notify(bo, ctx);
+	if (ret)
+		return ret;
+
+	migrate = bo->tile ? bo->tile->migrate : xe->tiles[0].migrate;
+	xe_assert(xe, migrate);
+
+	trace_xe_bo_move(bo, XE_PL_TT, XE_PL_TT, false);
+	if (xe_rpm_reclaim_safe(xe))
+		xe_pm_runtime_get(xe);
+	else
+		xe_pm_runtime_get_noresume(xe);
+
+	fence = xe_migrate_copy_defrag(migrate, bo, res, res, old_xe_tt->sg,
+				       need_ccs);
+	xe_pm_runtime_put(xe);
+	if (IS_ERR(fence))
+		return PTR_ERR(fence);
+
+	dma_resv_add_fence(ttm_bo->base.resv, fence, DMA_RESV_USAGE_KERNEL);
+	dma_fence_put(fence);
+
+	xe_bo_defrag_update(bo);
+
+	return 0;
+}
+
 /**
  * xe_bo_bump_lru_locked() - Bump a BO on the LRU and stamp its last use
  * @bo: The buffer object, reserved by the caller.
@@ -2271,6 +2356,7 @@ const struct ttm_device_funcs xe_ttm_funcs = {
 	.ttm_tt_destroy = xe_ttm_tt_destroy,
 	.evict_flags = xe_evict_flags,
 	.move = xe_bo_move,
+	.defrag = xe_bo_defrag,
 	.io_mem_reserve = xe_ttm_io_mem_reserve,
 	.io_mem_pfn = xe_ttm_io_mem_pfn,
 	.access_memory = xe_ttm_access_memory,
-- 
2.34.1

