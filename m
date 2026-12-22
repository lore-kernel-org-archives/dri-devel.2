Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C7E9606A688
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 20:21:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KBa8pjGo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 69CF310FC73;
	Tue, 22 Dec 2026 20:21:07 +0000 (UTC)
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com
 [209.85.128.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 514E210FC53
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 20:20:39 +0000 (UTC)
Received: by mail-yw1-f177.google.com with SMTP id
 00721157ae682-8b8dd58ed59so11440747b3.2
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 12:20:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797970838; x=1798575638; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5xkYu6MIIKYvzxv5nA2hyKWeElt99I1U+wK2I/I6DRE=;
 b=KBa8pjGoWN4ixNGKV8IufboAcYmPv4LQjzcx3cOQTcw/AsMsBpIFEm9aJOz1pO+tkN
 y2QCqpL9hIuIOw1YkPPhTuHEN9SD+1y8DdoacRcTAqal33khFB/IPAagnYpUHqK9D1GG
 tC2KbtFZeGaOjnC8k5hH6iKZCBT3xrktS9EUra22SyZpm+nvsLG+h6lNXC7BRvmZMwUc
 VaIw6d1GvErN4Itbc4Ry+4Pzg73spO4vE86Vc3ZHb/y/GvWbYUwJN9zzbgeaeR3feXMI
 CtP3aJ2LO/BoghCYINRwy64yyhHqw3EIxwaimcpWzFTuSPR6sSk1/zP3lgszz1bSa8NQ
 kmqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797970838; x=1798575638;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5xkYu6MIIKYvzxv5nA2hyKWeElt99I1U+wK2I/I6DRE=;
 b=0RDvA7/BLDVr0x2Q2qQsoxi+3f0rKt927Qap7/kwgJ6Hw2bWtuKUyx+ptWnDgbmOHn
 wEnxh2xgjy9jepBTpFJnpWnHH+NX1nNDqdxa+yw2GRdpuwegYeUlGJJc1pOQQlWNjKH3
 oTak0NRwK+4qJeM0TZOv2XQKKCP7QZSim/0vKR15uiNBWRdQUWy8EAQ8hfy1v1g1nzr/
 VZs/Po9J3ltmb/76mmuxOf3Nna3uCPOgKp9ZZ95qsjqGVH8MW67x4hHpGWr46xKyeNBI
 JHH0cm+dyRvKY3srebaAADj4I915Reg+FNygnDdHPyvIcpP5+mx+NPmzuvbPRBKzAAP4
 Mngw==
X-Forwarded-Encrypted: i=1;
 AL+hErF3Dle9WMFxAvHj3BHadmdZgdsXU+B4p+X838Ym9eG1X8laRJE9KreQHH0svO4A0kT5joruMPkMnZI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uELj3A8hePjPGnu6eUSUb98253ViNzivoW5NRM+lAleX1apY1lX
 zIcxE2y4Aly1M6TS8TTdZHpVHd2sEbxAabLbkhUH3pKjdUFvfiD1E4F4
X-Gm-Gg: AZFdTZeVTm1Df0EXmnghozBQuc2Am2ZN5emrMyXCc2dV7ACAgT5BQ4BeGTrllDuI2l/
 fguoBbcVT2hJoOotl4jjEIBV0zP1Fg5WzaviA0c0s/aV3XhKisU156Wk8hQst9szJzYAHiEjzIJ
 i5G7UGE/G407hlmVBR5SP+w9UaOyBnaBKFxIxWHcpiqrUFmbjPkzlRPgvZdvC2iDcqIrY25ur+r
 vyhPSgY2uGYzaCTwapkehcuiz9BxzOyhg7heh/lN8LvBcsFK666lKRc+hCyz6jfdxsVfxA+ZuWS
 rRhU3uERU/YFv5MGIrFEGmZ+nzTwllTFB+vBH56HNfaJDZVV1XFv4KNvCWJSRhxuEDoYKMKL3mv
 vh5mgPOSyPuLodgq1Uy7nqH+ZFbE86Yv1Fl2xMzQyEEUfRK5x63Nr/6EsG+qcbtTm3f1Y9OJW7V
 CeP8jSOU9kjFMbIAi1sMVQM92jKVkbJH+7la4J/6RMenRiDkcYZTCho3NuVWdsanm5UhjWN8lX+
 dt9IRDU3tWfERh51ckl6p+ou4UuCn9xsZZOPStCw2DHvH53WUXl1DxywHaLm9TSWC+Ua6ESKrJe
 gTuAREf5P0Tr1Ma4++jBwhe1ap7gzafP3Hr+YNJO70C+s5kJkbQ6nG3UL2KU/Wl73qt6rohZ/zP
 G55p/RvZB7hbgCxtpdHpCOiOuUw+byMvkynyjckcwTOVuXMfr8b4TCfDgKDuSg64=
X-Received: by 2002:a05:690c:388:b0:8b4:fc2d:2fbc with SMTP id
 00721157ae682-8b9193229a4mr8417627b3.17.1797970838130; 
 Tue, 22 Dec 2026 12:20:38 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b9236de8cfsm5105897b3.20.2026.12.22.12.20.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 12:20:36 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
 by framework [203.0.113.13] (msmtpd) with ESMTP;
 Tue, 22 Dec 2026 15:20:35 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 22 Dec 2026 15:20:30 -0500
Subject: [PATCH RFC 4/5] drm/radeon: flush userspace aliases of GTT BOs in
 each command stream
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-b4-parisc-radeon-coherency-v1-4-116577b78bd9@gmail.com>
References: <20261222-b4-parisc-radeon-coherency-v1-0-116577b78bd9@gmail.com>
In-Reply-To: <20261222-b4-parisc-radeon-coherency-v1-0-116577b78bd9@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-parisc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3834; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=0+lmigsU+40zzWixB7DsMbHPY111qaf0GQBchcNjj9M=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1bnfnPFPljWN++iFR/RRHwSfhiMthly/naCx+ddb5Q
 WxjmPDpjoksDGJcDJZiiixx6xVZZrXtWOpzWvoXzBxWJpAh0iINDEDAwsCXm5hXaqRjpGeqbahn
 CGToGDFwcQrAVGsdYPjv8WSJs4CSiMTuJ6GV1RV/XKSt54SdLig7czTx04l1G67JMvyPr5HJKc2
 8rqrF937L8bvtKwyrK6dOWVl/0iilTVnp9SMmAA==
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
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
X-Spam-Status: No, score=-14.7 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,RCVD_ILLEGAL_IP,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Userspace maps GTT BOs cached at arbitrary cache colors. On PA-RISC
the GART snoops the cache at the kernel linear-map address, so lines at
the userspace color are not coherent with the GPU in either direction:
Mesa's query buffers read back the values the CPU wrote into them, not
the GPU's results (piglit occlusion-query-discard,
ext_timer_query-time-elapsed). A whole-cache flush on every submission
hides this.

Flush the userspace aliases of every GTT BO in a command stream once it
is validated, with flush_mapping_user_aliases().

This finds only mappings made through the DRM device. It misses a BO
that is mmap()ed through its dma-buf, and userptr BOs, whose pages
userspace mapped before radeon saw them. Mesa's r600 driver does not
expose userptr on big-endian.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/radeon/radeon_cs.c     |  3 +++
 drivers/gpu/drm/radeon/radeon_object.c | 29 +++++++++++++++++++++++++++++
 drivers/gpu/drm/radeon/radeon_object.h |  5 +++++
 3 files changed, 37 insertions(+)

diff --git a/drivers/gpu/drm/radeon/radeon_cs.c b/drivers/gpu/drm/radeon/radeon_cs.c
index 2b3a2e3377ff..1bbd7db63e19 100644
--- a/drivers/gpu/drm/radeon/radeon_cs.c
+++ b/drivers/gpu/drm/radeon/radeon_cs.c
@@ -203,6 +203,9 @@ static int radeon_cs_parser_relocs(struct radeon_cs_parser *p)
 	if (need_mmap_lock)
 		mmap_read_unlock(current->mm);
 
+	for (i = 0; !r && i < p->nrelocs; i++)
+		radeon_bo_flush_user_aliases(p->relocs[i].robj);
+
 	return r;
 }
 
diff --git a/drivers/gpu/drm/radeon/radeon_object.c b/drivers/gpu/drm/radeon/radeon_object.c
index b8975895e6bd..ef7ed80d5cf4 100644
--- a/drivers/gpu/drm/radeon/radeon_object.c
+++ b/drivers/gpu/drm/radeon/radeon_object.c
@@ -30,6 +30,7 @@
  *    Dave Airlie
  */
 
+#include <linux/cacheflush.h>
 #include <linux/io.h>
 #include <linux/list.h>
 #include <linux/slab.h>
@@ -288,6 +289,34 @@ void radeon_bo_kunmap(struct radeon_bo *bo)
 	ttm_bo_kunmap(&bo->kmap);
 }
 
+#ifdef CONFIG_PARISC
+/**
+ * radeon_bo_flush_user_aliases - write back and invalidate userspace's
+ * cached mappings of a GTT buffer object
+ * @bo: buffer object, reserved
+ *
+ * Call this before the GPU uses @bo; see flush_mapping_user_aliases().
+ */
+void radeon_bo_flush_user_aliases(struct radeon_bo *bo)
+{
+	struct ttm_buffer_object *tbo = &bo->tbo;
+	struct address_space *mapping = tbo->bdev->dev_mapping;
+	struct ttm_tt *ttm = tbo->ttm;
+	pgoff_t first;
+
+	if (!mapping || !ttm || !ttm_tt_is_populated(ttm) ||
+	    ttm->caching != ttm_cached || !tbo->resource ||
+	    tbo->resource->mem_type != TTM_PL_TT)
+		return;
+
+	/* 0 if the BO has no mmap offset, so userspace cannot map it */
+	first = drm_vma_node_start(&tbo->base.vma_node);
+	if (!first)
+		return;
+	flush_mapping_user_aliases(mapping, first, ttm->num_pages, false);
+}
+#endif
+
 struct radeon_bo *radeon_bo_ref(struct radeon_bo *bo)
 {
 	if (bo == NULL)
diff --git a/drivers/gpu/drm/radeon/radeon_object.h b/drivers/gpu/drm/radeon/radeon_object.h
index d7bbb52db546..ac4eac949a2f 100644
--- a/drivers/gpu/drm/radeon/radeon_object.h
+++ b/drivers/gpu/drm/radeon/radeon_object.h
@@ -141,6 +141,11 @@ extern int radeon_bo_create(struct radeon_device *rdev,
 			    struct radeon_bo **bo_ptr);
 extern int radeon_bo_kmap(struct radeon_bo *bo, void **ptr);
 extern void radeon_bo_kunmap(struct radeon_bo *bo);
+#ifdef CONFIG_PARISC
+void radeon_bo_flush_user_aliases(struct radeon_bo *bo);
+#else
+static inline void radeon_bo_flush_user_aliases(struct radeon_bo *bo) { }
+#endif
 extern struct radeon_bo *radeon_bo_ref(struct radeon_bo *bo);
 extern void radeon_bo_unref(struct radeon_bo **bo);
 extern int radeon_bo_pin(struct radeon_bo *bo, u32 domain, u64 *gpu_addr);

-- 
2.56.1

