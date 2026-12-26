Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C33AA606A320
	for <dri-devel@archiver.kernel.org>; Sat, 26 Dec 2026 19:07:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WvXFnyRF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EA2FB10E77E;
	Sat, 26 Dec 2026 19:07:03 +0000 (UTC)
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com
 [74.125.82.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 125B610E78E
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 19:06:51 +0000 (UTC)
Received: by mail-dy1-f175.google.com with SMTP id
 5a478bee46e88-38d1f92f073so1564396eec.1
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 11:06:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798312010; x=1798916810; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yvWGvUNngoGuXYAyzP+CCaLX5nfaqPU5J+b6A9UUtFU=;
 b=WvXFnyRF/yMRf7Uv44a7uqYtsiOcRyhZikGNccRxU+A09mBrn8kAKVwlp3w+sdgJJh
 4JTkQNAN0tzx6024M3IQkvaNKhCJjm4BMRyNZ7xL3eeIGlpRngzth6k7RlRlFKL/grIo
 Zo/Q2GSUtukp7r8wdS16W53NvxjWfQBxtXaCWpzji4+GJ4fg85cA2/OtdQ0LTnqGDdhM
 m3EVOxuOFXxEaoovbK+AW6okoh8X12c1cnTK2wYwTdEIk0wEahrAI4KUjdLnyx35gRXD
 xjEEJSEIEui3vMVeuPDqPpMNtjUR99J3cYKBUlrS+gev9PCqxq8r03Mr43mCG3RqHbnf
 WQ4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798312010; x=1798916810;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=yvWGvUNngoGuXYAyzP+CCaLX5nfaqPU5J+b6A9UUtFU=;
 b=BqDNVU1lyoqlLrTWAGDGwVKYaebzz4jLVnJ2gLtRWqSYgCL71Z163cCsnqHoikFqHO
 0SaLwdZfkumkz8wD5LAMFz4VGlRVct0BRCaQf3rl/1G/H3OaMaTxSXt/28IP3r6z/nJe
 +sgGG3Wk+qNB95rvguvEJhrXWUp/pz9QCZ1CkAgs3IJc32ksjQGHUh77irF8Q3wx2VnY
 L8S6NrN2Qxn/WiolyIxqGX9XL1G981j/UZSgHjKByx0vnoreS4QQwE1fV06Ig21n9t8V
 EUIuqJW5lnsA9pUs/H36RYuRxsqo2JGvXC9oKjaV6SSlSTVQjzBo1+WP6GO4klDBfrRC
 oySQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGZNu8ideEHac5SRPN5/aFdrUYA5eejTViTnDhQ9w5iAmHb6Yip9qRinFnDiaPOp+OJiVwOLBVWves=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFnBG5k1QdY932hY6gbUIMt/ziKIUCu9O561u0l2UoTa5sdZAZC
 7aJqnWFFx0lZVI7dNxlgBWuzwy9aRJnQBjW2Vs/1e+tQfWDIm9HGLCei
X-Gm-Gg: AZFdTZftbWTrF45vyKPj/suYoze4PJ5iGaVN97+o7Y/MVkDdAmkXC4SWeuXDOz4ePfp
 LWyx+g0NpUZHrfe+9WpdP7V3N/76e1vu1jX/eB+8/5ezd7aMQTd5tEOx2iHHfRndm3z9uNn5kEU
 RlHxerof4OU7kctWDWi4eR/cRZlRKznTL1nUyLgVspyv/WIYS+zne6uCCN7VHz1fegxJgU4eLQG
 WP8Ooyd7MWGO3spkuVBE6IcbCg7DpTexe89O8IQZt3cWclTmsAMfd2tbWNffCZ2/vblskqwvGgR
 AmmWJQcOWMwbOjb6p2aciJPiP/VFZiQW7vfyxiqD1G5WRx+Jrhd20ARNniVpzEYJq+NMWbO2bMH
 48Aqygxql5OJQLRGy2rqoRiPLM+JocxgcAgSpzEa4FVu3BtG/nXqP35MjAq5L5WxT1BOVrbKsSS
 wvDxXLmxPBuattaEHMtmxMwMhz0MwaFYtgktZACRo7BefA4YkeHQVD9yfBut0DcDFdCC+ztoRZX
 9jwZR7VEf9pJMxKRP4bBrnblcEfybjHMYrNefxk/NBnpNe/c+e8gYy5+qPaEs9qq1UiTYNYzmc2
 mSu8uxAM02pr4dQvyWVXdaWFStbnYIYA4dgkGOXuyDq6OKQ=
X-Received: by 2002:a05:7300:fd13:b0:38a:b66c:f8ef with SMTP id
 5a478bee46e88-38b181e8bbbmr27041263eec.2.1798312010297; 
 Sat, 26 Dec 2026 11:06:50 -0800 (PST)
Received: from [127.0.1.1] ([121.125.115.175])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d2cc2384esm19967224eec.9.2026.12.26.11.06.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 11:06:49 -0800 (PST)
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sun, 27 Dec 2026 04:05:40 +0900
Subject: [PATCH v2 5/7] drm/imagination: Split MMU op context init and fini
 from allocation
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261227-pvr-vm-bind-v3-prep-v2-5-fb534da51a76@gmail.com>
References: <20261227-pvr-vm-bind-v3-prep-v2-0-fb534da51a76@gmail.com>
In-Reply-To: <20261227-pvr-vm-bind-v3-prep-v2-0-fb534da51a76@gmail.com>
To: Alessio Belle <alessio.belle@imgtec.com>, 
 Luigi Santivetti <luigi.santivetti@imgtec.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Matt Coster <opensource@mtcoster.net>, 
 Sarah Walker <sarah.walker@imgtec.com>, 
 Donald Robson <donald.robson@imgtec.com>, Sumit Semwal <sumits@kernel.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, Brendan King <Brendan.King@imgtec.com>
Cc: imagination@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Ryan Brue <ryanbrue.dev@gmail.com>, 
 Gyeyoung Baek <gye976@gmail.com>
X-Mailer: b4 0.15.1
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

An MMU op context can only be made with pvr_mmu_op_context_create(), so
it is always allocated on the heap.

The problem is the upcoming change to pvr_vm_unmap_all(). It is a void
function on the VM release path and cannot fail, so it must not
allocate.

Allow an op context to also live on the stack:
- Move the definitions of struct pvr_mmu_op_context and the types it
  embeds to pvr_mmu.h.
- Split initializing and releasing into pvr_mmu_op_context_init() and
  pvr_mmu_op_context_fini(). pvr_mmu_op_context_create() and
  pvr_mmu_op_context_destroy() add the allocation and freeing on top.

No functional change.

Signed-off-by: Gyeyoung Baek <gye976@gmail.com>
Tested-by: Ryan Brue <ryanbrue.dev@gmail.com> # amazon-suez
---
 drivers/gpu/drm/imagination/pvr_mmu.c | 148 +++++++---------------------------
 drivers/gpu/drm/imagination/pvr_mmu.h | 124 +++++++++++++++++++++++++++-
 2 files changed, 152 insertions(+), 120 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_mmu.c b/drivers/gpu/drm/imagination/pvr_mmu.c
index 15d7ec27a9479..1f80336af34c2 100644
--- a/drivers/gpu/drm/imagination/pvr_mmu.c
+++ b/drivers/gpu/drm/imagination/pvr_mmu.c
@@ -57,13 +57,6 @@
 	(ROGUE_MMUCTRL_ENTRIES_PT_VALUE >> \
 	 (PVR_DEVICE_PAGE_SHIFT - __builtin_ctzll(SZ_4K)))
 
-enum pvr_mmu_sync_level {
-	PVR_MMU_SYNC_LEVEL_NONE = -1,
-	PVR_MMU_SYNC_LEVEL_0 = 0,
-	PVR_MMU_SYNC_LEVEL_1 = 1,
-	PVR_MMU_SYNC_LEVEL_2 = 2,
-};
-
 #define PVR_MMU_SYNC_LEVEL_0_FLAGS (ROGUE_FWIF_MMUCACHEDATA_FLAGS_PT | \
 				    ROGUE_FWIF_MMUCACHEDATA_FLAGS_INTERRUPT | \
 				    ROGUE_FWIF_MMUCACHEDATA_FLAGS_TLB)
@@ -1341,111 +1334,6 @@ struct pvr_mmu_context {
 	struct pvr_page_table_l2 page_table_l2;
 };
 
-/**
- * struct pvr_page_table_ptr - A reference to a single physical page as indexed
- * by the page table structure.
- *
- * Intended for embedding in a &struct pvr_mmu_op_context.
- */
-struct pvr_page_table_ptr {
-	/**
-	 * @l1_table: A cached handle to the level 1 page table the
-	 * context is currently traversing.
-	 */
-	struct pvr_page_table_l1 *l1_table;
-
-	/**
-	 * @l0_table: A cached handle to the level 0 page table the
-	 * context is currently traversing.
-	 */
-	struct pvr_page_table_l0 *l0_table;
-
-	/**
-	 * @l2_idx: Index into the level 2 page table the context is
-	 * currently referencing.
-	 */
-	u16 l2_idx;
-
-	/**
-	 * @l1_idx: Index into the level 1 page table the context is
-	 * currently referencing.
-	 */
-	u16 l1_idx;
-
-	/**
-	 * @l0_idx: Index into the level 0 page table the context is
-	 * currently referencing.
-	 */
-	u16 l0_idx;
-};
-
-/**
- * struct pvr_mmu_op_context - context holding data for individual
- * device-virtual mapping operations. Intended for use with a VM bind operation.
- */
-struct pvr_mmu_op_context {
-	/** @mmu_ctx: The MMU context associated with the owning VM context. */
-	struct pvr_mmu_context *mmu_ctx;
-
-	/** @map: Data specifically for map operations. */
-	struct {
-		/**
-		 * @sgt: Scatter gather table containing pages pinned for use by
-		 * this context - these are currently pinned when initialising
-		 * the VM bind operation.
-		 */
-		struct sg_table *sgt;
-
-		/** @sgt_offset: Offset into @sgt of the start of the mapping. */
-		u64 sgt_offset;
-
-		/**
-		 * @l1_prealloc_tables: Preallocated l1 page table objects
-		 * use by this context when creating a page mapping. Linked list
-		 * fully created during initialisation.
-		 */
-		struct pvr_page_table_l1 *l1_prealloc_tables;
-
-		/**
-		 * @l0_prealloc_tables: Preallocated l0 page table objects
-		 * use by this context when creating a page mapping. Linked list
-		 * fully created during initialisation.
-		 */
-		struct pvr_page_table_l0 *l0_prealloc_tables;
-	} map;
-
-	/** @unmap: Data specifically for unmap operations. */
-	struct {
-		/**
-		 * @l1_free_tables: Collects page table objects freed by unmap
-		 * ops. Linked list empty at creation.
-		 */
-		struct pvr_page_table_l1 *l1_free_tables;
-
-		/**
-		 * @l0_free_tables: Collects page table objects freed by unmap
-		 * ops. Linked list empty at creation.
-		 */
-		struct pvr_page_table_l0 *l0_free_tables;
-	} unmap;
-
-	/**
-	 * @curr_page: A reference to a single physical page as indexed by the
-	 * page table structure.
-	 */
-	struct pvr_page_table_ptr curr_page;
-
-	/**
-	 * @sync_level_required: The maximum level of the page table tree
-	 * structure which has (possibly) been modified since it was last
-	 * flushed to the device.
-	 *
-	 * This field should only be set with pvr_mmu_op_context_require_sync()
-	 * or indirectly by pvr_mmu_op_context_sync_partial().
-	 */
-	enum pvr_mmu_sync_level sync_level_required;
-};
-
 /**
  * pvr_page_table_l2_insert() - Insert an entry referring to a level 1 page
  * table into a level 2 page table.
@@ -2264,13 +2152,13 @@ pvr_page_destroy(struct pvr_mmu_op_context *op_ctx)
 }
 
 /**
- * pvr_mmu_op_context_destroy() - Destroy an MMU op context.
+ * pvr_mmu_op_context_fini() - Release the resources held by an MMU op context.
  * @op_ctx: Target MMU op context.
  *
  * Only releases what the op context holds. It does not sync the page tables
  * or flush the MMU.
  */
-void pvr_mmu_op_context_destroy(struct pvr_mmu_op_context *op_ctx)
+void pvr_mmu_op_context_fini(struct pvr_mmu_op_context *op_ctx)
 {
 	WARN_ON(op_ctx->sync_level_required != PVR_MMU_SYNC_LEVEL_NONE);
 
@@ -2305,10 +2193,37 @@ void pvr_mmu_op_context_destroy(struct pvr_mmu_op_context *op_ctx)
 			op_ctx->unmap.l1_free_tables->next_free;
 		pvr_page_table_l1_free(tmp);
 	}
+}
 
+/**
+ * pvr_mmu_op_context_destroy() - Destroy an MMU op context.
+ * @op_ctx: Target MMU op context, created by pvr_mmu_op_context_create().
+ *
+ * Calls pvr_mmu_op_context_fini(), then frees the op context itself.
+ */
+void pvr_mmu_op_context_destroy(struct pvr_mmu_op_context *op_ctx)
+{
+	pvr_mmu_op_context_fini(op_ctx);
 	kfree(op_ctx);
 }
 
+/**
+ * pvr_mmu_op_context_init() - Initialize an MMU op context in caller storage.
+ * @op_ctx: Target MMU op context.
+ * @ctx: MMU context of the owning VM context.
+ *
+ * No page tables are preallocated, so it can only be used to unmap. Release
+ * it with pvr_mmu_op_context_fini().
+ */
+void pvr_mmu_op_context_init(struct pvr_mmu_op_context *op_ctx,
+			     struct pvr_mmu_context *ctx)
+{
+	*op_ctx = (struct pvr_mmu_op_context) {
+		.mmu_ctx = ctx,
+		.sync_level_required = PVR_MMU_SYNC_LEVEL_NONE,
+	};
+}
+
 /**
  * pvr_mmu_op_context_create() - Create an MMU op context.
  * @ctx: MMU context associated with owning VM context.
@@ -2329,15 +2244,14 @@ pvr_mmu_op_context_create(struct pvr_mmu_context *ctx, struct sg_table *sgt,
 {
 	int err;
 
-	struct pvr_mmu_op_context *op_ctx = kzalloc_obj(*op_ctx);
+	struct pvr_mmu_op_context *op_ctx = kmalloc_obj(*op_ctx);
 
 	if (!op_ctx)
 		return ERR_PTR(-ENOMEM);
 
-	op_ctx->mmu_ctx = ctx;
+	pvr_mmu_op_context_init(op_ctx, ctx);
 	op_ctx->map.sgt = sgt;
 	op_ctx->map.sgt_offset = sgt_offset;
-	op_ctx->sync_level_required = PVR_MMU_SYNC_LEVEL_NONE;
 
 	if (size) {
 		/*
diff --git a/drivers/gpu/drm/imagination/pvr_mmu.h b/drivers/gpu/drm/imagination/pvr_mmu.h
index 73475578515b8..978917952dfda 100644
--- a/drivers/gpu/drm/imagination/pvr_mmu.h
+++ b/drivers/gpu/drm/imagination/pvr_mmu.h
@@ -12,7 +12,8 @@ struct pvr_device;
 
 /* Forward declaration from "pvr_mmu.c" */
 struct pvr_mmu_context;
-struct pvr_mmu_op_context;
+struct pvr_page_table_l0;
+struct pvr_page_table_l1;
 
 /* Forward declaration from "pvr_vm.c" */
 struct pvr_vm_context;
@@ -96,11 +97,128 @@ void pvr_mmu_context_destroy(struct pvr_mmu_context *ctx);
 
 dma_addr_t pvr_mmu_get_root_table_dma_addr(struct pvr_mmu_context *ctx);
 
-void pvr_mmu_op_context_destroy(struct pvr_mmu_op_context *op_ctx);
-void pvr_mmu_op_context_sync(struct pvr_mmu_op_context *op_ctx);
+enum pvr_mmu_sync_level {
+	PVR_MMU_SYNC_LEVEL_NONE = -1,
+	PVR_MMU_SYNC_LEVEL_0 = 0,
+	PVR_MMU_SYNC_LEVEL_1 = 1,
+	PVR_MMU_SYNC_LEVEL_2 = 2,
+};
+
+/**
+ * struct pvr_page_table_ptr - A reference to a single physical page as indexed
+ * by the page table structure.
+ *
+ * Intended for embedding in a &struct pvr_mmu_op_context.
+ */
+struct pvr_page_table_ptr {
+	/**
+	 * @l1_table: A cached handle to the level 1 page table the
+	 * context is currently traversing.
+	 */
+	struct pvr_page_table_l1 *l1_table;
+
+	/**
+	 * @l0_table: A cached handle to the level 0 page table the
+	 * context is currently traversing.
+	 */
+	struct pvr_page_table_l0 *l0_table;
+
+	/**
+	 * @l2_idx: Index into the level 2 page table the context is
+	 * currently referencing.
+	 */
+	u16 l2_idx;
+
+	/**
+	 * @l1_idx: Index into the level 1 page table the context is
+	 * currently referencing.
+	 */
+	u16 l1_idx;
+
+	/**
+	 * @l0_idx: Index into the level 0 page table the context is
+	 * currently referencing.
+	 */
+	u16 l0_idx;
+};
+
+/**
+ * struct pvr_mmu_op_context - context holding data for individual
+ * device-virtual mapping operations. Intended for use with a VM bind operation.
+ */
+struct pvr_mmu_op_context {
+	/** @mmu_ctx: The MMU context associated with the owning VM context. */
+	struct pvr_mmu_context *mmu_ctx;
+
+	/** @map: Data specifically for map operations. */
+	struct {
+		/**
+		 * @sgt: Scatter gather table containing pages pinned for use by
+		 * this context - these are currently pinned when initialising
+		 * the VM bind operation.
+		 */
+		struct sg_table *sgt;
+
+		/** @sgt_offset: Offset into @sgt of the start of the mapping. */
+		u64 sgt_offset;
+
+		/**
+		 * @l1_prealloc_tables: Preallocated l1 page table objects
+		 * use by this context when creating a page mapping. Linked list
+		 * fully created during initialisation.
+		 */
+		struct pvr_page_table_l1 *l1_prealloc_tables;
+
+		/**
+		 * @l0_prealloc_tables: Preallocated l0 page table objects
+		 * use by this context when creating a page mapping. Linked list
+		 * fully created during initialisation.
+		 */
+		struct pvr_page_table_l0 *l0_prealloc_tables;
+	} map;
+
+	/** @unmap: Data specifically for unmap operations. */
+	struct {
+		/**
+		 * @l1_free_tables: Collects page table objects freed by unmap
+		 * ops. Linked list empty at creation.
+		 */
+		struct pvr_page_table_l1 *l1_free_tables;
+
+		/**
+		 * @l0_free_tables: Collects page table objects freed by unmap
+		 * ops. Linked list empty at creation.
+		 */
+		struct pvr_page_table_l0 *l0_free_tables;
+	} unmap;
+
+	/**
+	 * @curr_page: A reference to a single physical page as indexed by the
+	 * page table structure.
+	 */
+	struct pvr_page_table_ptr curr_page;
+
+	/**
+	 * @sync_level_required: The maximum level of the page table tree
+	 * structure which has (possibly) been modified since it was last
+	 * flushed to the device.
+	 *
+	 * This field should only be set with pvr_mmu_op_context_require_sync()
+	 * or indirectly by pvr_mmu_op_context_sync_partial().
+	 */
+	enum pvr_mmu_sync_level sync_level_required;
+};
+
+void pvr_mmu_op_context_init(struct pvr_mmu_op_context *op_ctx,
+			     struct pvr_mmu_context *ctx);
+void pvr_mmu_op_context_fini(struct pvr_mmu_op_context *op_ctx);
+
 struct pvr_mmu_op_context *
 pvr_mmu_op_context_create(struct pvr_mmu_context *ctx,
 			  struct sg_table *sgt, u64 device_addr, u64 sgt_offset, u64 size);
+void pvr_mmu_op_context_destroy(struct pvr_mmu_op_context *op_ctx);
+
+void pvr_mmu_op_context_sync(struct pvr_mmu_op_context *op_ctx);
 
 int pvr_mmu_map(struct pvr_mmu_op_context *op_ctx, u64 size, u64 flags,
 		u64 device_addr);

-- 
2.43.0

