Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36065606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:44:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J1bbGIfg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 07CA310FC14;
	Tue,  8 Dec 2026 15:44:01 +0000 (UTC)
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com
 [209.85.216.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C603110E0D0
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 03:46:18 +0000 (UTC)
Received: by mail-pj1-f43.google.com with SMTP id
 98e67ed59e1d1-3b53c453402so382166a91.3
 for <dri-devel@lists.freedesktop.org>; Sat, 05 Dec 2026 19:46:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796528778; x=1797133578; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ExvFOAGZj4KVqB13l039WpZhwsLBY37YXDKho4QJyDc=;
 b=J1bbGIfgFAG9D2nVNTvxdQwUg9IBy2RCnE0+8JafmyjRsXz0OPdDpaFGyN8dr7pv+K
 vyyEPnizVvuwCWMDuHZD0UOtyQzqsQmsJD5oNQYbuMnxUKUjp5vmh54DhLmRZXPT2PSU
 won/VD9jGPib1Uw9SDi001zMcemNLODwFY3tFUT4+amCf5VI0H2oe8BZwAPvVXFNZQdv
 a5HaoQlt5xJzXpKHdB62XxkgYSoNj7XzcsKD645C6UhdT7HvkatzOirwEeVR3uOk1gt3
 raW/mw3igiZrnSiweODxluDasX1dYL/sXiy5trX3kW7tlwhkastrZ+CpRIUH8fSYpGf3
 o7Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796528778; x=1797133578;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ExvFOAGZj4KVqB13l039WpZhwsLBY37YXDKho4QJyDc=;
 b=AFPFonvT6x3QNJnDAnmXksOEEYuZ9NXbq3LR64wvble1tIBuqt0B8U60mgoHATscN5
 9Z/yB3XlFS3s3y6L7W4LTGsA9L1R2kCf6kAfvDs7dmqSnw9dAgZDr8ZUoBaC9OsJUxjP
 ymWFejg/kzPZkkooy0OmGFrubhKlOwx4Cg2+kL2XcA1cFczBXEtiIIobGluXVDg4JlFa
 zfqx8PzJkcfl2YBxDpTWjbp91jUOOYUNCwkO984KJl7bJboHokdbCqq13tbFUta/Kfn6
 pH0JaiJ7FqxrfpHYSO6QxX3dHQQCynTFsh8DVj4sWxRV0WVqs9EhaIXll0N/i/+K6LTf
 3pAQ==
X-Gm-Message-State: AB4q+uGKzKM3k9VQI0wCEFYVIzDqXVZgorXzb+95fztSKHpZufZWXxWH
 mNrxvIUJOeQohT4gkxPOngbTdxDfII+FqSyCc41Bc9WJgvBlLfSLj2ei
X-Gm-Gg: AZFdTZd45tFds9jCgakiqMED9HW8LEs1ZB6Ai+TiG4E2Gwjxmkv852qYuuy4HKDe6gl
 U1+Gyp/F79P/En147d8kg2QpqB/rggOaU7sXr4F4eP1uZnyXzAwGJ3f0t92vzmM/GhN0PZr7SYV
 bCrW3JnQ1+BXv7XNou611A0PMCC5iy0WXZhCidJY/DASF4Qj5i4d6BbdJLCFEyN/Of5YHkvvuSQ
 eyFKAJ6/wM321HRmFNvfReL2F/lAcbQhpaiS/9h/lkLDu+rBY+fMvp9uyhuZNbOdkjhN5SBYutl
 30w4jolkkUBUFPm5/LqXZMT+4bW+n0Jaj5xaXuqz7fForOpVJXygtbsDlWyWephjRuJwLfuZ+1c
 +VCgy+DbBqmJ4FgehktkCjULA1lkiqUNi3tzdt4OywGl21TSm5eyrzrjqkkFa0ohYyqwYc2ywEp
 K+/z+ecNPDRGP5ckMWNFCJBri4kDdgMDmLpJEAKx5eRx6apvPGVAccz/fH7w7I9+hBVc+H2eDea
 XKnxSDBYBJwbv6qX1G6oMhPE7zvlzoUyzb2wzIeJKRznBopK9asaWeETmujbT3GQtLCoQThNUMS
 /dP9ydvzuddBDJ+BdKKIn3Jt6Q==
X-Received: by 2002:a17:90b:3889:b0:3a4:c895:570 with SMTP id
 98e67ed59e1d1-3b61177fc20mr7543591a91.4.1796528778217; 
 Sat, 05 Dec 2026 19:46:18 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5ddc54888sm10710410a91.11.2026.12.05.19.46.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 19:46:17 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: intel-xe@lists.freedesktop.org, matthew.brost@intel.com,
 thomas.hellstrom@linux.intel.com, rodrigo.vivi@intel.com
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Li Sheng <wirsbf@gmail.com>
Subject: [PATCH] drm/xe: Lock BO in xe_bo_dma_unmap_pinned()
Date: Sun,  6 Dec 2026 11:46:13 +0800
Message-ID: <20261206034613.558542-1-wirsbf@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

xe_bo_dma_unmap_pinned() is invoked via xe_bo_apply_to_pinned() during
PCI device removal (xe_bo_pci_dev_remove_pinned()) and driver teardown
(xe_bo_pinned_fini()). xe_bo_apply_to_pinned() drops xe->pinned.lock
before calling the callback without holding the BO reservation lock, so
every other xe_bo_*_pinned() callback acquires the BO lock internally.

xe_bo_dma_unmap_pinned() omits xe_bo_lock():

- For pinned external BOs on xe->pinned.late.external (pinned via
  xe_dma_buf_pin() -> xe_bo_pin_external()), reading ttm_bo->ttm and
  freeing xe_tt->sg without the BO lock races with concurrent TTM
  unpopulate/destroy paths (xe_ttm_tt_unpopulate() -> xe_tt_unmap_sg()
  and xe_ttm_tt_destroy()), leading to double-unmap, double-free of
  xe_tt->sg, or use-after-free of tt.
- In the ttm_bo_type_sg branch, calling dma_buf_unmap_sgt() without
  holding the BO reservation lock (aliasing import_attach->dmabuf->resv)
  violates dma_resv_assert_held().

Acquire xe_bo_lock(bo, false) before reading ttm_bo->ttm and unlock
afterwards, matching xe_bo_restore_pinned() and
xe_bo_notifier_unprepare_pinned().

Fixes: 3cbb651117ff ("drm/xe/bo: Add a bo remove callback")
Cc: stable@vger.kernel.org
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
 drivers/gpu/drm/xe/xe_bo.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
index c89b39b50..febfda241 100644
--- a/drivers/gpu/drm/xe/xe_bo.c
+++ b/drivers/gpu/drm/xe/xe_bo.c
@@ -1878,7 +1878,10 @@ int xe_bo_restore_pinned(struct xe_bo *bo)
 int xe_bo_dma_unmap_pinned(struct xe_bo *bo)
 {
 	struct ttm_buffer_object *ttm_bo = &bo->ttm;
-	struct ttm_tt *tt = ttm_bo->ttm;
+	struct ttm_tt *tt;
+
+	xe_bo_lock(bo, false);
+	tt = ttm_bo->ttm;
 
 	if (tt) {
 		struct xe_ttm_tt *xe_tt = container_of(tt, typeof(*xe_tt), ttm);
@@ -1897,6 +1900,7 @@ int xe_bo_dma_unmap_pinned(struct xe_bo *bo)
 			xe_tt->sg = NULL;
 		}
 	}
+	xe_bo_unlock(bo);
 
 	return 0;
 }
-- 
2.56.1

