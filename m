Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1C87606A326
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 15:23:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gMh+dVWC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 529B9112034;
	Tue, 15 Dec 2026 15:23:06 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D61ED112034
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 15:23:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A6DDC4162C;
 Tue, 15 Dec 2026 15:23:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0754E1F00936;
 Tue, 15 Dec 2026 15:22:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
 s=korg; t=1797348180;
 bh=gA+zJvoCxBG5kbN9PTz5ggUTUxSrpXduf81QuKtEq0k=;
 h=Subject:To:Cc:From:Date;
 b=gMh+dVWCx0XqZW4uyEE9/IQb1/O+bhHD177ENlwKMo+H7BTyC2Tgj0s2rEtFayYOc
 9i/XxnPfmzI3odAs3KWBG2JTQYO6FKR4HMlbn/l1EOtz7C5ggjjc34QzCCjayNK2k9
 0pAHcU+ROurczPMxS0kV9fIbut/Cop/diFAqUWNs=
Subject: Patch "drm/ttm: Destroy the ttm_tt in ttm_bo_move_null() when it's no
 longer needed" has been added to the 7.3-stable tree
To: arunpravin.paneerselvam@amd.com, dri-devel@lists.freedesktop.org,
 gregkh@linuxfoundation.org, matthew.auld@intel.com, matthew.brost@intel.com,
 nat@pixelcluster.dev, thomas.hellstrom@linux.intel.com
Cc: <stable-commits@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 16:09:11 +0100
Message-ID: <2026121511-unsliced-nebulizer-2285@gregkh>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-stable: commit
X-Patchwork-Hint: ignore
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


This is a note to let you know that I've just added the patch titled

    drm/ttm: Destroy the ttm_tt in ttm_bo_move_null() when it's no longer needed

to the 7.3-stable tree which can be found at:
    http://www.kernel.org/git/?p=linux/kernel/git/stable/stable-queue.git;a=summary

The filename of the patch is:
     drm-ttm-destroy-the-ttm_tt-in-ttm_bo_move_null-when-it-s-no-longer-needed.patch
and it can be found in the queue-7.3 subdirectory.

If you, or anyone else, feels it should not be added to the stable tree,
please let <stable@vger.kernel.org> know about it.


From e950f467b8adbfb2f460d9b9454280cdbf597885 Mon Sep 17 00:00:00 2001
From: =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>
Date: Tue, 24 Nov 2026 20:09:54 +0100
Subject: drm/ttm: Destroy the ttm_tt in ttm_bo_move_null() when it's no longer needed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Thomas Hellström <thomas.hellstrom@linux.intel.com>

commit e950f467b8adbfb2f460d9b9454280cdbf597885 upstream.

The xe kmd uses ttm_bo_move_null() when moving an unpopulated bo to
VRAM. In that case the bo may still carry a ttm_tt that was created
for its deferred placement, and it is left dangling on a bo whose new
resource doesn't use a ttm_tt.

Make ttm_bo_move_null() destroy the bo's ttm_tt when @new_mem is NULL
or its memory type manager doesn't use a ttm_tt.

ttm_bo_tt_destroy() is internal to TTM and not exported. Rather than
exporting it, move ttm_bo_move_null() out to ttm_bo_util.c and
export that instead.

Patch and commit message was drafted using an LLM.

Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")
Cc: Natalie Vock <nat@pixelcluster.dev>
Cc: Arun Pravin <arunpravin.paneerselvam@amd.com>
Cc: Matthew Auld <matthew.auld@intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: dri-devel@lists.freedesktop.org
Cc: <stable@vger.kernel.org> # v6.8+
Signed-off-by: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Reviewed-by: Matthew Brost <matthew.brost@intel.com>
Reviewed-by: Matthew Auld <matthew.auld@intel.com>
Link: https://patch.msgid.link/20261124190954.47690-1-thomas.hellstrom@linux.intel.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/ttm/ttm_bo_util.c |   20 ++++++++++++++++++++
 include/drm/ttm/ttm_bo.h          |   15 ++-------------
 2 files changed, 22 insertions(+), 13 deletions(-)

--- a/drivers/gpu/drm/ttm/ttm_bo_util.c
+++ b/drivers/gpu/drm/ttm/ttm_bo_util.c
@@ -202,6 +202,26 @@ out_src_iter:
 }
 EXPORT_SYMBOL(ttm_bo_move_memcpy);
 
+/**
+ * ttm_bo_move_null() - assign memory for a buffer object.
+ * @bo: The bo to assign the memory to.
+ * @new_mem: The memory to be assigned, or NULL.
+ *
+ * Free the current resource of @bo and assign @new_mem to it. If @new_mem is
+ * NULL or its memory type manager doesn't use a &struct ttm_tt, the bo's
+ * &struct ttm_tt, if any, is unpopulated and destroyed.
+ */
+void ttm_bo_move_null(struct ttm_buffer_object *bo,
+		      struct ttm_resource *new_mem)
+{
+	if (!new_mem || !ttm_manager_type(bo->bdev, new_mem->mem_type)->use_tt)
+		ttm_bo_tt_destroy(bo);
+
+	ttm_resource_free(bo, &bo->resource);
+	ttm_bo_assign_mem(bo, new_mem);
+}
+EXPORT_SYMBOL(ttm_bo_move_null);
+
 static void ttm_transfered_destroy(struct ttm_buffer_object *bo)
 {
 	struct ttm_transfer_obj *fbo;
--- a/include/drm/ttm/ttm_bo.h
+++ b/include/drm/ttm/ttm_bo.h
@@ -356,19 +356,8 @@ static inline void ttm_bo_assign_mem(str
 	bo->resource = new_mem;
 }
 
-/**
- * ttm_bo_move_null - assign memory for a buffer object.
- * @bo: The bo to assign the memory to
- * @new_mem: The memory to be assigned.
- *
- * Assign the memory from new_mem to the memory of the buffer object bo.
- */
-static inline void ttm_bo_move_null(struct ttm_buffer_object *bo,
-				    struct ttm_resource *new_mem)
-{
-	ttm_resource_free(bo, &bo->resource);
-	ttm_bo_assign_mem(bo, new_mem);
-}
+void ttm_bo_move_null(struct ttm_buffer_object *bo,
+		      struct ttm_resource *new_mem);
 
 /**
  * ttm_bo_unreserve


Patches currently in stable-queue which might be from thomas.hellstrom@linux.intel.com are

queue-7.3/drm-xe-irq-always-free-requested-irqs-on-uninstall.patch
queue-7.3/drm-xe-sa-allow-callers-to-specify-interruptible-suballocator-waits.patch
queue-7.3/drm-ttm-destroy-the-ttm_tt-in-ttm_bo_move_null-when-it-s-no-longer-needed.patch
queue-7.3/drm-xe-migrate-fix-pte_update_cmd_size-for-non-4k-page_size.patch
queue-7.3/drm-xe-vf-free-preempt-fences-on-rebind-worker-retry.patch
queue-7.3/drm-xe-vm-restore-userptr-invalidations-on-vma-op-unwind.patch
