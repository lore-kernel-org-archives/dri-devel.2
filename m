Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AADF1606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:20:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=hosting.lv header.i=@hosting.lv header.a=rsa-sha256 header.s=mail header.b=O2jPS7ue
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BC31310EA80;
	Sun, 27 Dec 2026 17:20:04 +0000 (UTC)
Received: from smtp.hosting.lv (smtp.hosting.lv [213.21.217.86])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4823610E7EE
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 20:13:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=hosting.lv; 
 s=mail;
 h=Sender:Content-Transfer-Encoding:MIME-Version:Message-ID:Date:
 Subject:Cc:To:From:Reply-To:Content-Type:Content-ID:Content-Description:
 Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
 In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive;
 bh=wO6lvJ48yzZQfjrjLsSuh5JIZw8P2U7sjS4W1Kc6Nh4=; b=O2jPS7uetXlAxyjLdd1468yECU
 2/JRV9TXFJBg88WyUffYwZnB32ycMxGLQ0KeixqJCuo6tfk8D0SdIfjyboX3q8h39sbQSYWA9ap91
 Xhgfwvxie0NpKJzs2H1CkizYich9FQnX52+8T/2lVvEEDZGJBlwmZ0WFinHs1Ozk+s9s=;
Received: from arkadi by mail.hosting.lv with local id 1xhY8i-000Lai-OR;
 Sat, 26 Dec 2026 22:13:16 +0200
From: Arkadi Shishlov <arkadi@hosting.lv>
To: dri-devel@lists.freedesktop.org
Cc: Natalie Vock <nat@pixelcluster.dev>,
 Arun Pravin <arunpravin.paneerselvam@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Matthew Auld <matthew.auld@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 linux-kernel@vger.kernel.org, Arkadi Shishlov <arkadi.shishlov@gmail.com>,
 stable@vger.kernel.org
Subject: [PATCH v2] drm/ttm: flush highmem pages before write-combined or
 uncached use
Date: Sat, 26 Dec 2026 22:12:47 +0200
Message-ID: <20261226201247.1225231-1-arkadi@hosting.lv>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sun, 27 Dec 2026 17:19:51 +0000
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Arkadi Shishlov <arkadi.shishlov@gmail.com>

On 32-bit x86 the CPU cache is not flushed for highmem pages which TTM
hands out for write-combined or uncached use:

 - set_pages_array_wc()/uc() skip highmem pages, as they have no linear
   mapping, and ttm_pool_page_allocated() does not even call them for
   newly allocated highmem pages;

 - the pages are zeroed through a cached mapping, by __GFP_ZERO or by
   clear_highpage() in ttm_pool_type_give().

The dirty cache lines are written back later, over data which the CPU or
the GPU has written in the meantime.

With AGP this shows as screen corruption, black horizontal dashes in
multiples of the cache line size. Flush once when the pages have been
allocated, which covers both new and recycled pages.

Swapin copies into the pages through a cached mapping afterwards, so flush
again after it.

The issue was diagnosed and fixed with Claude.

Cc: stable@vger.kernel.org
Signed-off-by: Arkadi Shishlov <arkadi.shishlov@gmail.com>
---
v2:
 - flush after ttm_tt_swapin() and on the resumed path of
   ttm_pool_restore_and_alloc() (Sashiko)
 - link: https://lore.kernel.org/all/sashiko-outbox-288410@kernel.org/

Tested on a Radeon 9600 (RV350), AGP 8x, VIA KT880, Athlon XP (no
CLFLUSH), 2 GB of RAM:

 - the original corruption: about 1% wrong pixels without the patch, none
   in 200 rounds with v1, on drm-misc-fixes 7.4-rc1 and 6.18.71.  A 6.18.71
   backport of v2 is clean too (50 rounds).

 - swapin: buffers forced through swapout, then read and written by the
   GPU.  With v1 on 6.18.71 about 21% of the words were read wrong and GPU
   writes were lost; with the v2 backport there were no errors in 80 MiB.

The resumed restore path was not exercised.

 drivers/gpu/drm/ttm/ttm_pool.c          | 27 +++++++++++++++++++++++++++
 drivers/gpu/drm/ttm/ttm_pool_internal.h |  3 +++
 drivers/gpu/drm/ttm/ttm_tt.c            |  2 ++
 3 files changed, 32 insertions(+)

diff --git a/drivers/gpu/drm/ttm/ttm_pool.c b/drivers/gpu/drm/ttm/ttm_pool.c
index 0076594b0..0d7c2f4ee 100644
--- a/drivers/gpu/drm/ttm/ttm_pool.c
+++ b/drivers/gpu/drm/ttm/ttm_pool.c
@@ -42,6 +42,7 @@
 #include <asm/set_memory.h>
 #endif
 
+#include <drm/drm_cache.h>
 #include <drm/ttm/ttm_backup.h>
 #include <drm/ttm/ttm_pool.h>
 #include <drm/ttm/ttm_tt.h>
@@ -781,6 +782,28 @@ static unsigned int ttm_pool_alloc_find_order(unsigned int highest,
 	return min_t(unsigned int, highest, __fls(alloc->remaining_pages));
 }
 
+/*
+ * Highmem pages have no linear mapping, so nothing has flushed the CPU cache
+ * for them, neither after zeroing nor when changing the caching attributes.
+ * Flush before they are used write-combined or uncached, or the dirty lines
+ * are written back over newer data.
+ */
+void ttm_pool_flush_highmem(struct ttm_tt *tt)
+{
+	pgoff_t i;
+
+	if (!IS_ENABLED(CONFIG_X86) || !IS_ENABLED(CONFIG_HIGHMEM) ||
+	    tt->caching == ttm_cached)
+		return;
+
+	for (i = 0; i < tt->num_pages; ++i) {
+		if (PageHighMem(tt->pages[i])) {
+			drm_clflush_pages(tt->pages, tt->num_pages);
+			return;
+		}
+	}
+}
+
 static int __ttm_pool_alloc(struct ttm_pool *pool, struct ttm_tt *tt,
 			    const struct ttm_operation_ctx *ctx,
 			    struct ttm_pool_alloc_state *alloc,
@@ -859,6 +882,8 @@ static int __ttm_pool_alloc(struct ttm_pool *pool, struct ttm_tt *tt,
 	if (r)
 		goto error_free_all;
 
+	ttm_pool_flush_highmem(tt);
+
 	kfree(tt->restore);
 	tt->restore = NULL;
 
@@ -958,6 +983,8 @@ int ttm_pool_restore_and_alloc(struct ttm_pool *pool, struct ttm_tt *tt,
 			if (ret)
 				return ret;
 
+			ttm_pool_flush_highmem(tt);
+
 			kfree(tt->restore);
 			tt->restore = NULL;
 
diff --git a/drivers/gpu/drm/ttm/ttm_pool_internal.h b/drivers/gpu/drm/ttm/ttm_pool_internal.h
index cbb17a212..cfcf1d7b4 100644
--- a/drivers/gpu/drm/ttm/ttm_pool_internal.h
+++ b/drivers/gpu/drm/ttm/ttm_pool_internal.h
@@ -30,4 +30,7 @@ static inline unsigned int ttm_pool_beneficial_order(struct ttm_pool *pool)
  */
 bool ttm_backup_fault_inject_folio(void);
 
+/* Implemented in ttm_pool.c, also used by ttm_tt.c after swapin. */
+void ttm_pool_flush_highmem(struct ttm_tt *tt);
+
 #endif
diff --git a/drivers/gpu/drm/ttm/ttm_tt.c b/drivers/gpu/drm/ttm/ttm_tt.c
index b645a1818..c735ed272 100644
--- a/drivers/gpu/drm/ttm/ttm_tt.c
+++ b/drivers/gpu/drm/ttm/ttm_tt.c
@@ -411,6 +411,8 @@ int ttm_tt_populate(struct ttm_device *bdev,
 			ttm_tt_unpopulate(bdev, ttm);
 			return ret;
 		}
+		/* The copy from swap went through the CPU cache. */
+		ttm_pool_flush_highmem(ttm);
 	}
 
 	return 0;
