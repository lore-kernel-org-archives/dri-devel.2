Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8E8B606A323
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 13:38:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P/mz7sKt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5557610EFD6;
	Thu, 17 Dec 2026 13:38:30 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 03BD210EFF6;
 Thu, 17 Dec 2026 13:38:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797514691; x=1829050691;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=Pf8xF3hUYwdg5H4CPv9BDXE4TN6brYZk5MmjJtS3+LA=;
 b=P/mz7sKtq2gSnwV0U6WlP4S5h2yUq/zSMlxkVMvYMo5ud4FT4NhTJMx8
 hDsvzN8fCfBmMjzP3FcdKGXOoovoUtPRkv2tQXOM5FQDBqNrIZh0FJsdt
 M6R/24fRPji7I2FmesJZu8H3dpLKK7nCKVbls0iNHspcrPZACx1HDyRNf
 rKhQ3NaMH9bZ50aXKGRMvAiazf8zY6x5Ow9oWOYNJjK91kFIbatOFrU3I
 gKENZHiAssbyDuLyfCYsz9h4QhLy0g6G6AOB52mRVYZ9aLs5vCi2p6W3Q
 6CrE+fOzPktNPJaMHGy4epom1V3DSdxqqDvkPpCNgyOjiY9I8UvZ4pl44 g==;
X-CSE-ConnectionGUID: I+Wrt9hXTcy+LyjFIQzXkQ==
X-CSE-MsgGUID: wmXMYP40Q2SDUihv2hI/kQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6594113"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6594113"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 05:38:11 -0800
X-CSE-ConnectionGUID: Z7o8fQYOR/uFfzao7hloBA==
X-CSE-MsgGUID: 0pqP3iH6QyONBIJkts+OtQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17734028"
Received: from slindbla-desk.ger.corp.intel.com (HELO fedora)
 ([10.245.245.162])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 05:38:09 -0800
From: =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>
To: intel-xe@lists.freedesktop.org
Cc: =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Natalie Vock <nat@pixelcluster.dev>,
 Arun Pravin <arunpravin.paneerselvam@amd.com>,
 Matthew Auld <matthew.auld@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>,
 dri-devel@lists.freedesktop.org
Subject: [PATCH v2 5/6] drm/ttm: Stop shrinking when out of backup memory
Date: Thu, 17 Dec 2026 14:37:34 +0100
Message-ID: <20261217133735.39501-6-thomas.hellstrom@linux.intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217133735.39501-1-thomas.hellstrom@linux.intel.com>
References: <20261217133735.39501-1-thomas.hellstrom@linux.intel.com>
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ttm_bo_shrink() converts all backup errors except -EINTR to -EBUSY,
so the xe shrinker just skips to the next bo when allocating backup
memory fails. That's pointless, since backing up the next bo will
most likely fail as well, and as of the previous patch that's more
likely to happen since kernel reserves are never used without
may_writeback.

Pass -ENOMEM from the backup through ttm_bo_shrink(), which makes the
xe shrinker walk stop, skipping also the remaining passes.

Signed-off-by: Thomas Hellström <thomas.hellstrom@linux.intel.com>
---
 drivers/gpu/drm/ttm/ttm_bo_util.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/ttm/ttm_bo_util.c b/drivers/gpu/drm/ttm/ttm_bo_util.c
index 544ced7cbb14..c970e486966f 100644
--- a/drivers/gpu/drm/ttm/ttm_bo_util.c
+++ b/drivers/gpu/drm/ttm/ttm_bo_util.c
@@ -1123,7 +1123,10 @@ EXPORT_SYMBOL(ttm_bo_lru_cursor_first);
  * moved there.
  *
  * Return: The number of pages shrunken or purged, or
- * negative error code on failure.
+ * negative error code on failure. In particular, -ENOMEM if allocating
+ * backup memory failed before any page could be backed up, indicating
+ * that shrinking further objects is pointless, and -EBUSY for other
+ * failures that shouldn't stop the shrinking.
  */
 long ttm_bo_shrink(struct ttm_operation_ctx *ctx, struct ttm_buffer_object *bo,
 		   const struct ttm_bo_shrink_flags flags)
@@ -1171,7 +1174,7 @@ long ttm_bo_shrink(struct ttm_operation_ctx *ctx, struct ttm_buffer_object *bo,
 		spin_unlock(&bdev->lru_lock);
 	}
 
-	if (lret < 0 && lret != -EINTR)
+	if (lret < 0 && lret != -EINTR && lret != -ENOMEM)
 		return -EBUSY;
 
 	return lret;
-- 
2.56.1

