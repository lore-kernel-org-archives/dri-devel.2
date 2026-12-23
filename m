Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CB75606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 16:34:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=N/7BhoX5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A35E910E4B0;
	Wed, 23 Dec 2026 16:34:22 +0000 (UTC)
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C332210E4B0
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 16:34:15 +0000 (UTC)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-5602169ed7bso31322071cf.0
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 08:34:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1798043655; x=1798648455;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=GiyUwvmu41T+VnxY9Y4fkDPUFNXHFYi1YqvjEIkuqtM=;
 b=N/7BhoX5i9KWdLaGUrbOKJr1PsGouHeD/yrsK9qQJ1Uz5CnsGMfvZrANSEcri5e73h
 A6aSBETK8i7Lq18fFFb5gH/0kEKuo3gZU/1PJ1/v7j/ofbbgHdfxwpDj5WYf7uoHAK/B
 3aYqUDFOCC/97xbx/h2B9OncGcZ0S/aG+P5ajdalCgOaNNWa2lip7qna49mX09xbC7wA
 DEapgrLTZ+skcWhDVH8We9t2Rpe7FOPdingOjsx6YWzPXa73PS22FopIV9D/YO5v83b6
 lhNJXvuGEd7h6pXNloDO96dNMTL+bS+ffUDwUWo5rM9u731NBjAlTVm6jRaYvATnZYLP
 eltw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798043655; x=1798648455;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GiyUwvmu41T+VnxY9Y4fkDPUFNXHFYi1YqvjEIkuqtM=;
 b=HMh1GKBCMsMTwtGBL/sCIgVvLXYK3cjySBxnTwCwT9NBYRiZXyCc+/D2uY57ZtGQLD
 IdXl4a6KSRWjEeGIl4Yl06NznpTPosOYBzxcSS9xDZ2wKxRtijXb6xQdPlJxQPy1DSIM
 rpLuCpIp5PGCgegIsvPyV+FIxMFtwYy1mH/iMcytD00l/u2pWMtyZk4BerRIGENMX9rM
 NKi10PKLGJVB6LwK9D6rfXVoOT+CgPHh0WyF5aa+vmXTxonFAkn6ka5mIRUVQ62i1D30
 vNPHTswg18gZYiX1xhhgI2koFe+kj6Ueyhg4DxAKcGW6OQwO1w2gIttZNSAPwpDOYnog
 6bOA==
X-Gm-Message-State: AB4q+uHYP+LG2X3qzOzxHz0zurgsMOwgkfw3nw/4Drk6tld13Vn/Gcuv
 90Wyd3HbZvYBDI8k50xZ6TTWceW4S4HrHQsG8y08vhakdiBMVonV03hKcAHR9WmNMuX7sYyHIkp
 RlLz66ZKJQ96b0EcruQ==
X-Received: from qvre2.prod.google.com ([2002:ad4:42a2:0:b0:924:8347:35f3])
 (user=eagleshaw job=prod-delivery.src-stubby-dispatcher) by
 2002:ac8:6545:0:b0:560:8bda:5b8 with SMTP id
 d75a77b69052e-5608f48d6e8mr106786011cf.54.1798043654311; 
 Wed, 23 Dec 2026 08:34:14 -0800 (PST)
Date: Wed, 23 Dec 2026 16:34:12 +0000
In-Reply-To: <20261117155431.1654298-1-eagleshaw@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261117155431.1654298-1-eagleshaw@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261223163412.2131173-1-eagleshaw@google.com>
Subject: [PATCH v2] dma-buf: heaps: system: zero pages after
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
set_memory_decrypted() succeeds.

Fixes: 78b30c50a7ac ("dma-buf: heaps: system: add system_cc_shared heap for explicitly shared memory")
Signed-off-by: Ying Xiao <eagleshaw@google.com>
---
Changes in v2:
- Drop the `flags &= ~__GFP_ZERO` optimization in alloc_largest_available()
  that skipped encrypted-side zeroing for cc_shared pages; on platforms
  whose set_memory_decrypted() preserves page contents without pre-zeroing
  (arm64 pKVM and s390), skipping __GFP_ZERO exposes unzeroed private guest
  pages to the host between set_memory_decrypted() and memset().
- Drop v1 Reviewed-by/Acked-by tags due to the allocation change.
- Link to v1: https://lore.kernel.org/all/20261117155431.1654298-1-eagleshaw@google.com/

 drivers/dma-buf/heaps/system_heap.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/dma-buf/heaps/system_heap.c b/drivers/dma-buf/heaps/system_heap.c
index c8959eadc71d..08881bf76e74 100644
--- a/drivers/dma-buf/heaps/system_heap.c
+++ b/drivers/dma-buf/heaps/system_heap.c
@@ -72,11 +72,19 @@ static int system_heap_set_page_decrypted(struct page *page)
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

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.98.0.rc2.307.g244b56dba8-goog

