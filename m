Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E135606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:47:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=opr6ltqm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D9AC810FC58;
	Tue,  8 Dec 2026 15:44:44 +0000 (UTC)
X-Greylist: delayed 393 seconds by postgrey-1.36 at gabe;
 Tue, 08 Dec 2026 10:07:24 UTC
Received: from mail-proxy25234.mail.163.com (mail-proxy25234.mail.163.com
 [103.129.252.34])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EC88F10E497;
 Tue,  8 Dec 2026 10:07:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=MT
 RLJEetZOx6skZCnKs5oHkTIPmK0bEDPlCpUtQmurg=; b=opr6ltqmvRUslHSkYN
 1IQOZbqqfqJ3+VwpTVo7VSMSpXP3QNHZpCyWwReZd08x4/dRJ0yBkeker2xEIyL/
 OS0B7zWVSWtGFZsMfmEJktFDG5UTNbt/Q+XB7kQsmj+Soq8bntrFah0RktW1Emwz
 f7QyR+ruPShrlWjq3LjCetEYA=
Received: from localhost.localdomain (unknown [])
 by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id
 _____wDnz+qh1BdrmhoROQ--.58792S2; 
 Tue, 08 Dec 2026 17:57:55 +0800 (CST)
From: GuangFei Luo <luogf2025@163.com>
To: intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, Jani Nikula <jani.nikula@linux.intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Tvrtko Ursulin <tursulin@ursulin.net>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, GuangFei Luo <luogf2025@163.com>
Subject: [PATCH] drm/i915: fix slab UAF when unloading the module
Date: Tue,  8 Dec 2026 17:57:37 +0800
Message-Id: <20261208095737.1872-1-luogf2025@163.com>
X-Mailer: git-send-email 2.37.3.windows.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wDnz+qh1BdrmhoROQ--.58792S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ZFyfur1kJw45CFWDGw48WFg_yoW8AF48p3
 93W3W5tr4kJr1xK3yfAa1jgr1rCanxta15WasF9343ur45G3yqyFWDAFyYqayrCrs3AFnF
 v3sxK3srGw1DJrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0piPEf5UUUUU=
X-CM-SenderInfo: poxrwwisqskqqrwthudrp/xtbC9gP9l2sX1KO4dwAA3b
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:16 +0000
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

i915_vma_free() releases the vma with kfree_rcu(), so the release is
deferred to an RCU callback.  i915_vma_module_exit() destroys the cache
the vma was allocated from without waiting for those callbacks, so a
pending callback can still free a vma into a cache which no longer
exists.

kmem_cache_destroy() does not cover this: it only waits for kvfree_rcu()
objects and, under CONFIG_SLUB_RCU_DEBUG, for SLAB_TYPESAFE_BY_RCU
slabs.  slab_vmas is neither, so the rcu_barrier() in
kmem_cache_destroy() is never reached for it.

The device release path does not reliably cover this either:
i915_gem_drain_freed_objects() only calls rcu_barrier() while
i915->mm.free_count is non-zero, so the grace period is not waited for
when no object happens to be on the deferred free list.

Wait for the pending RCU callbacks before destroying the cache.

Fixes: 4cd3c5bdf167 ("i915/vma: use kfree_rcu to make sure vma are freed after a rcu grace period")
Signed-off-by: GuangFei Luo <luogf2025@163.com>
---
diff --git a/drivers/gpu/drm/i915/i915_vma.c b/drivers/gpu/drm/i915/i915_vma.c
index cbaab48..eb67ce2 100644
--- a/drivers/gpu/drm/i915/i915_vma.c
+++ b/drivers/gpu/drm/i915/i915_vma.c
@@ -2309,6 +2309,14 @@ void i915_vma_make_purgeable(struct i915_vma *vma)
 
 void i915_vma_module_exit(void)
 {
+	/*
+	 * i915_vma_free() releases the vma from an RCU callback, which may
+	 * still be pending when we get here.  kmem_cache_destroy() only knows
+	 * about kvfree_rcu() and about SLAB_TYPESAFE_BY_RCU slabs, so it would
+	 * free the cache while the callback still has to release the vma into
+	 * it.  Wait for the pending callbacks to complete first.
+	 */
+	rcu_barrier();
 	kmem_cache_destroy(slab_vmas);
 }
 

