Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC440606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 15:37:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q+zcjVxU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3F33410E01F;
	Fri, 25 Dec 2026 15:37:30 +0000 (UTC)
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 710F310E01F
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 15:37:24 +0000 (UTC)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-9534bc86563so311132485a.1
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 07:37:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1798213043; x=1798817843;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=fwdAkLejEqTT0fycxYECHVJlseqdIkRBh2tgo3tJEV0=;
 b=Q+zcjVxU/G1nb+QHbXds7huaYGzuZ98JzJnZNHj1MNvc4Ej2ogbfuryOkLhoaXrvOj
 8pIVF749Rl/8c5La5rYhyVcuwuUaonxbJ7edRdSjC8XyfYkMpQ2FVK2Sf7cUPRyVlQtK
 DOnPRkaaAFg419KzIZ3dkacnt/BwIQ8OZNhejjnToovms2w0fEIksumayp/tKoOjFDHn
 wp+j3+skSx5AqE0P5uST/9fHassQuvvv1T/ghD5EFJNeQpX7zQnsWdNpUod8V8c3AwAw
 OSJsxpIEi6fd0Hf+/Y2ZKWh7VYYjYDJV26YUpRdcut1qM68yAGIJS+6pGEcg3a253Hf7
 dGIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798213043; x=1798817843;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=fwdAkLejEqTT0fycxYECHVJlseqdIkRBh2tgo3tJEV0=;
 b=tiK8lmcMeom+6Ry2Vmu/xhMvAtv4c45ZhBq6KQCWqflFTn/eYAScdpK1NL1CSIZ25E
 HDRf/Onc8XO7uhRnGvPKx4glNqJCLpJQohRqXaMjMIiy8cKGWVaKGyjC9OzGWaoe6j91
 Fn/zvr8yeE2Z9rpnBL74j+cFLf5ffN5+g0zyiaKUdalqEcgRgznP6NNDrHF5R4p2iiMI
 H+Qahr8dLQMeVzju0AvR/aGAqKzQ6LS1ZQNTAtoomMATY2xl76XvNcu3Bp7PTFv5EOQV
 9z5HLit9TiL87rAWLt6gaBJwORBiktfypqqHvhxI68MRSk1MgBblDMJOcREha6jJQIBK
 ioLA==
X-Gm-Message-State: AB4q+uFn2tGsjHwBTZcrt3sEl/N1qHEj0+z/tpT9+WP8nnZS+B+wQyeD
 Fhys5lwvMn4viWy7rGIF3yHSvMQs+zatjKQShFbIcNx2uFhyISHbJWEt28+aSqvAPTJ149zU4Jg
 +xydA5470hMmb+jfZ9g==
X-Received: from qkkd28.prod.google.com ([2002:a05:620a:159c:b0:94c:9602:f48b])
 (user=eagleshaw job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:258f:b0:94c:9f1b:829e with SMTP id
 af79cd13be357-9562983dfbemr2072197685a.4.1798213042965; 
 Fri, 25 Dec 2026 07:37:22 -0800 (PST)
Date: Fri, 25 Dec 2026 15:37:21 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261225153721.3142512-1-eagleshaw@google.com>
Subject: [PATCH v3] dma-buf: heaps: system: zero pages after
 set_memory_decrypted()
From: Ying Xiao <eagleshaw@google.com>
To: Sumit Semwal <sumit.semwal@linaro.org>, 
 "=?UTF-8?q?Christian=20K=C3=B6nig?=" <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>
Cc: dri-devel@lists.freedesktop.org, linux-mm@kvack.org, 
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
 linux-kernel@vger.kernel.org, "T . J . Mercier" <tjmercier@google.com>, 
 John Stultz <jstultz@google.com>,
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Brian Starkey <Brian.Starkey@arm.com>,
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Jiri Pirko <jiri@nvidia.com>, Jason Gunthorpe <jgg@nvidia.com>,
 Jacob Moroni <jmoroni@google.com>, 
 Xuehao Hu <xuehaohu@google.com>, Ying Xiao <eagleshaw@google.com>
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-27.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

system_heap_allocate() allocates pages via order_flags[] with __GFP_ZERO
while the direct map still has the memory encryption bit set. For the
system_cc_shared heap, set_memory_decrypted() subsequently clears the
encryption bit without re-zeroing, leaving ciphertext in DRAM on
confidential computing (CoCo) guests instead of plaintext zeros.

Keep __GFP_ZERO during alloc_pages() so private guest memory is zeroed
before becoming visible to the host on platforms whose
set_memory_decrypted() preserves page contents (e.g. arm64 pKVM and
s390), and zero the pages in system_heap_set_page_decrypted() after
set_memory_decrypted() succeeds. Call cond_resched() in the decryption
and zeroing loop to avoid soft lockups or RCU stalls on large
allocations.

Fixes: 78b30c50a7ac ("dma-buf: heaps: system: add system_cc_shared heap for explicitly shared memory")
Signed-off-by: Ying Xiao <eagleshaw@google.com>
---
Changes in v3:
- Call cond_resched() in the system_heap_allocate() decryption/zeroing loop
  to avoid soft lockups or RCU stalls on large allocations under cooperative
  preemption (reported by Sashiko AI review on v2).
- Link to v2: https://lore.kernel.org/all/20261223163412.2131173-1-eagleshaw@google.com/

Changes in v2:
- Drop the `flags &= ~__GFP_ZERO` optimization in alloc_largest_available()
  that skipped encrypted-side zeroing for cc_shared pages; on platforms
  whose set_memory_decrypted() preserves page contents without pre-zeroing
  (arm64 pKVM and s390), skipping __GFP_ZERO exposes unzeroed private guest
  pages to the host between set_memory_decrypted() and memset().
- Drop v1 Reviewed-by/Acked-by tags due to the allocation change.
- Link to v1: https://lore.kernel.org/all/20261117155431.1654298-1-eagleshaw@google.com/

 drivers/dma-buf/heaps/system_heap.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/dma-buf/heaps/system_heap.c b/drivers/dma-buf/heaps/system_heap.c
index c8959eadc71d..611d00ae5361 100644
--- a/drivers/dma-buf/heaps/system_heap.c
+++ b/drivers/dma-buf/heaps/system_heap.c
@@ -22,6 +22,7 @@
 #include <linux/module.h>
 #include <linux/pgtable.h>
 #include <linux/scatterlist.h>
+#include <linux/sched.h>
 #include <linux/slab.h>
 #include <linux/vmalloc.h>
 
@@ -72,11 +73,19 @@ static int system_heap_set_page_decrypted(struct page *page)
 	int ret;
 
 	ret = set_memory_decrypted(addr, nr_pages);
-	if (ret)
+	if (ret) {
 		pr_warn_ratelimited("dma-buf system heap: failed to decrypt page at %p\n",
 				    page_address(page));
+		return ret;
+	}
 
-	return ret;
+	/*
+	 * Clearing the encryption bit does not clear DRAM, leaving ciphertext
+	 * from when the page was encrypted. Zero it now that it is decrypted.
+	 */
+	memset((void *)addr, 0, (size_t)nr_pages << PAGE_SHIFT);
+
+	return 0;
 }
 
 static int system_heap_set_page_encrypted(struct page *page)
@@ -464,6 +473,7 @@ static struct dma_buf *system_heap_allocate(struct dma_heap *heap,
 			ret = system_heap_set_page_decrypted(sg_page(sg));
 			if (ret)
 				goto free_pages;
+			cond_resched();
 		}
 	}
 

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.98.0.rc2.307.g244b56dba8-goog

