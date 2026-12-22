Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27AC2606A339
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 13:17:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fPfsiYZB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ACBD710FAF0;
	Tue, 22 Dec 2026 13:17:19 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7375410FAE7;
 Tue, 22 Dec 2026 13:17:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797945433; x=1829481433;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=JAGLDFQZCh1tcdoy1R3SrA1IkM/8dqIBhLu3QjTKu1Q=;
 b=fPfsiYZBopMMGwmAnEyRVRlCPiyL2m5dx+qy02qFt0ZS0Ell+si+5u1I
 H+wiRuF8F7d4+kyM2VKW67Bx2Chvyby4JpMFkTwt2g0sc2nd8v991dLrQ
 kSTZ3jKfSbb5ufq+wrngH1nWNW/jrPqB4JG4qGgzoBqG7j6wfxrSuYmeB
 Pi0rivgn0rxg+lHm9huic4NSGe9h9dnfKv8uAuigY4KH9KGfdaofeSxjy
 haiR25Kg+zpG5pKjWZcaJ0joebUId6Us8orVoXrJsdcsWvtheFcpJibpv
 TGJ52vkUdoil4gYXlZTCITQ96jVZNQfPGfOjEqIxTg8+SZ6dGyk715Gb4 w==;
X-CSE-ConnectionGUID: kg9JlmdYR2yxhQfqewV9Pg==
X-CSE-MsgGUID: koIrYOtmTymFp9Vlg1cTBA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7055096"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7055096"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 05:17:13 -0800
X-CSE-ConnectionGUID: dARbKB0MRrWAhMFdUlSBIQ==
X-CSE-MsgGUID: yuNYIrYESLOeYqsF4SXVVg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="20992961"
Received: from abityuts-desk1.ger.corp.intel.com (HELO fedora)
 ([10.245.244.55])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 05:17:11 -0800
From: =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>
To: intel-xe@lists.freedesktop.org
Cc: =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Natalie Vock <nat@pixelcluster.dev>,
 Arun Pravin <arunpravin.paneerselvam@amd.com>,
 Matthew Auld <matthew.auld@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>,
 dri-devel@lists.freedesktop.org
Subject: [PATCH v3 6/7] drm/ttm: Stop shrinking when out of backup memory
Date: Tue, 22 Dec 2026 14:16:32 +0100
Message-ID: <20261222131633.187645-7-thomas.hellstrom@linux.intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222131633.187645-1-thomas.hellstrom@linux.intel.com>
References: <20261222131633.187645-1-thomas.hellstrom@linux.intel.com>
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ttm_bo_shrink() converts all backup errors except -EINTR to -EBUSY,
so the xe shrinker just skips to the next bo when allocating backup
memory fails. That's pointless, since backing up the next bo will
most likely fail as well, and as of the previous patch that's more
likely to happen since kernel reserves are never used without
may_writeback.

Pass -ENOMEM from the backup through ttm_bo_shrink(), also if some
pages of the bo were backed up before the failure, which makes the xe
shrinker walk stop, skipping also the remaining passes.

With may_writeback, only order-0 pages may use the kernel reserves, so
a high-order compound failing before any of its subpages are backed up
would then stop the shrinking although order-0 pages might still be
backed up. Split such a compound and retry at order 0 instead.

v3:
- Split a high-order compound and retry at order 0 rather than
  returning -ENOMEM when kernel reserves may be used. (Sashiko)
- Pass -ENOMEM through also after partial progress, using the new
  ttm_bo_shrink() interface. (Sashiko)
- List all error codes ttm_bo_shrink() may return in its kernel-doc.
  (Sashiko)

Signed-off-by: Thomas Hellström <thomas.hellstrom@linux.intel.com>
---
 drivers/gpu/drm/ttm/ttm_bo_util.c |  9 +++++++--
 drivers/gpu/drm/ttm/ttm_pool.c    | 13 +++++++++++++
 2 files changed, 20 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/ttm/ttm_bo_util.c b/drivers/gpu/drm/ttm/ttm_bo_util.c
index 92db138f8b07..0e0bd2e170cc 100644
--- a/drivers/gpu/drm/ttm/ttm_bo_util.c
+++ b/drivers/gpu/drm/ttm/ttm_bo_util.c
@@ -1126,7 +1126,12 @@ EXPORT_SYMBOL(ttm_bo_lru_cursor_first);
  *
  * Return: 0 on success, negative error code on failure. Shrinking may
  * fail after shrinking some of the pages, in which case @nr_shrunk is
- * non-zero.
+ * non-zero. -ENOMEM is returned if allocating backup memory failed,
+ * indicating that shrinking further objects is pointless, and -EBUSY
+ * for other backup failures and for failures to move the bo or wait for
+ * it that shouldn't stop the shrinking. -EINTR or -ERESTARTSYS may be
+ * returned if interrupted by a signal, and other errors from
+ * ttm_bo_validate() or ttm_bo_wait_ctx() are passed on.
  */
 int ttm_bo_shrink(struct ttm_operation_ctx *ctx, struct ttm_buffer_object *bo,
 		  const struct ttm_bo_shrink_flags flags, pgoff_t *nr_shrunk)
@@ -1176,7 +1181,7 @@ int ttm_bo_shrink(struct ttm_operation_ctx *ctx, struct ttm_buffer_object *bo,
 		spin_unlock(&bdev->lru_lock);
 	}
 
-	if (ret && ret != -EINTR)
+	if (ret && ret != -EINTR && ret != -ENOMEM)
 		return -EBUSY;
 
 	return ret;
diff --git a/drivers/gpu/drm/ttm/ttm_pool.c b/drivers/gpu/drm/ttm/ttm_pool.c
index 8a9dab30047a..d6c4db7d9471 100644
--- a/drivers/gpu/drm/ttm/ttm_pool.c
+++ b/drivers/gpu/drm/ttm/ttm_pool.c
@@ -1369,6 +1369,19 @@ int ttm_pool_backup(struct ttm_pool *pool, struct ttm_tt *tt,
 			goto retry;
 		}
 
+		/*
+		 * A high-order compound failing before backing up even its
+		 * first subpage would otherwise stop the shrinking, although
+		 * order-0 pages may still use the reserves. Split it and
+		 * retry at order 0.
+		 */
+		if (unlikely(handle == -ENOMEM && order && !nr_backed &&
+			     flags->may_writeback)) {
+			ttm_pool_split_for_swap(pool, page);
+			npages = 0;
+			continue;
+		}
+
 		/*
 		 * Zero progress on this compound (whether order 0 or a
 		 * high-order compound that failed before backing up even
-- 
2.56.1

