Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EDEE606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 18:18:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JgJcimci
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 774DD10E05D;
	Sat,  5 Dec 2026 18:18:15 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B7F9E10E05D;
 Sat,  5 Dec 2026 18:18:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6CC5C40194;
 Sat,  5 Dec 2026 18:18:08 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796494688;
 b=WjzZIQHxLJ2qNG9NrE19dRFihu2mlN3hBKTkOYf6Mgp55KZVtWKijplzGyhWesuunO/j
 1pDm2/RG0Isg4Bab4z/mgwASfhEq142n06bAIYVOCGIsLS1Ep16c6zqmU3jBVzEK5JjUZ
 VJ8ghxvBvUT+qJdfcZ6YInyPfzfntgfas8fZcr2mJM65/CFK9Jlws/2uuv42yOpn8pPey
 mg/Kh5kv+xIxFMcZGaZHg1f9rVFo/3ASd4kgRMxdBJFW1jVBh7kS6zTmi2hSjwLI/V2yp
 eV2EwSFQ2GCr0ScpF5Q/eCyBLSh//xd+DjPQ0anmmibHDw8sIKF5xTHJljwSJ9ZClvg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796494688;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:
 In-Reply-To:References:To:Cc:X-Mailer:X-Developer-Signature:
 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To;
 bh=HiCcIeTsEgcL31syRY2/+hP3QUMzkKqgkWmNsHfcBA4=;
 b=nPAa2OIwfxf8Gh6PqrX/FS3wltYhlZqk/Zg3zmg/zwqH0I80Kt/zf/AN8+bCgYkldeC7
 n8L/Jau1y/OAG5yICX4lAe5JLNlqcuXP9tfWDFB/PnBDwvlPhykdf7zzWSTs7MA8pYvsf
 jd7pNM2QpbuY7K/f1mGn0WfEAeclK4vE6wFMGJ1GfZDKQsI2atXNehywIHZXWeBH8FSpt
 cCq28r6WtOJvERoCI7QbdILcG2TZDaNB4uo2Kk7Hxi7OIVslQ0KxZNP6GMiSj1VxCLgHm
 ow2Wjtc4NSOoFzE/3P81WezujQQehjQ3J3rEkrhx5BTfwBCo40+5GKaZxMnkxzR6dxA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id CAC2E1F0092B;
 Sat,  5 Dec 2026 18:18:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796494688;
 bh=HiCcIeTsEgcL31syRY2/+hP3QUMzkKqgkWmNsHfcBA4=;
 h=From:Date:Subject:In-Reply-To:References:To:Cc:Reply-To;
 b=JgJcimciNk5NHLH2f/PJwOztdiBsFgbpi8vEPi/2nJo9tUON/ZL3F4UrnMRkjkoJ8
 e1IcGBN2BcI75otemZK73J4NdOhK3zsIXNl+4wLmsoDpo1NzcK1D17ASZe7jl4Wc3d
 Dix5XfNIxn6w9RRwsZ/9a1QqCON+lhmOx4bwipfPNYk8YrL7JL5gqLOp45MosE5VPl
 MHcY7TWFDUArje4NWXru0UdRbwa8U0OfRAMZ7JZYcLIqsW/9UlN3/zZUiPBdZ+470j
 9DhLLJ/v//5ABVE1dR95Ic0noI/pawrNa8vNYTC18UM5/oodK41CIZMKJPFK3yFmhK
 7MpVtrK14ICvQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 5EC5F5040F;
 Sat,  5 Dec 2026 18:18:07 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Sat, 05 Dec 2026 18:15:07 +0000
Subject: [PATCH 6.18.y] drm/pagemap: Fix folio allocation fallback and
 use-after-put
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261205-drm-pagemap-618-v1-1-0a898655ff8f@certik.com>
X-B4-Tracking: v=1; b=H4sIAKpUFGsC/12Nyw7CIBREf6W5a28FopT4K8YFj2uLsUCgGk3Tf
 xd053JOZs6sUCh7KnDqVsj09MXHUAPfdWAnHUZC72oGwYTkgh3R5RmTHmnWCSVXaJgcmB4Uk+4
 AdZUyXf3razyD7Lnq33D58fIwN7JL07Wm0YXQZB3s1FCh4JYY79j4/u8Gtu0Dk2MgI6sAAAA=
X-Change-ID: 20261205-drm-pagemap-618-b0670a7806d4
In-Reply-To: <2026090916-glamour-directive-2a74@gregkh>
References: <2026090916-glamour-directive-2a74@gregkh>
To: stable@vger.kernel.org
Cc: Matthew Brost <matthew.brost@intel.com>, 
 Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>, 
 dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796494506; l=3936;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=St8o7os1YQZQOjRlayr8oAQxEvL8sy3/4aF3MTV9R5M=;
 b=+7e8udLTms9ZBMyRtAE5mkAC+Omirrs89KbHWxf/6kPCcCN+0Dz1+e1rZZ2GPsx+rXdmZIOod
 cUkLj+td0XPCTRnQrUQJDKHI2OE7+fW8AmmgESerdsaxEFpbqDXvFyw
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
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
Reply-To: dickson.wu@certik.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Matthew Brost <matthew.brost@intel.com>

commit df72e55e754c8d449321ddddad19a8bd3cb8d032 upstream.

drm_pagemap_migrate_populate_ram_pfn() had two issues when populating
RAM PFNs with higher-order folios:

1. The higher-order vma_alloc_folio()/folio_alloc() calls did not pass
   __GFP_NOWARN, so a THP allocation failure under memory pressure
   would spam the kernel log, and there was no fallback path despite a
   TODO comment stating one was needed. Add __GFP_NOWARN to the
   higher-order allocation and, on failure, fall back to order-0
   allocations for the entire range originally covered by the failed
   higher-order allocation, leaving MIGRATE_PFN_COMPOUND unset for
   those PFNs.

2. In the free_pages error path, order was computed via
   folio_order(page_folio(page)) *after* put_page(page) had already
   dropped the reference, resulting in a use-after-free/put when that
   was the last reference on the page. Compute order before releasing
   the page.

Introducing the fallback in 1. also requires the source page array
handed to ->copy_to_ram() to be built differently. Both callers only
populated the entry at the head of each source folio, relying on the
copy callback to derive the rest of the folio from the order recorded
in the matching drm_pagemap_addr. Once the destination has been demoted
to order-0 folios the drm_pagemap_addr entries are per-page, so a source
page is needed for every one of them; leaving them NULL makes the copy
callback stop after the first page and the remainder of the range is
never copied.

The source folio is only split later, by migrate_vma_pages() /
migrate_device_pages(), so its order cannot be used to detect the
demotion - test the destination for MIGRATE_PFN_COMPOUND instead. Factor
the array population out into drm_pagemap_migrate_populate_src_pages()
and use it from both drm_pagemap_evict_to_ram() and
__drm_pagemap_migrate_to_ram().

Fixes: ddeda6136038 ("drm/pagemap: Allocate folios when possible")
Cc: stable@vger.kernel.org
Assisted-by: GitHub_Copilot:claude-opus-5
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Reviewed-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Link: https://patch.msgid.link/20260902063504.3024362-2-matthew.brost@intel.com
[ adapted to 6.18.y: only the use-after-put hunk; no large device folios ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
6.18.y has no large device-private folios (no MIGRATE_PFN_COMPOUND
collection), so the order-0 fallback and the source page array rework
have nothing to demote here. Only the hunk that reads the folio order
before put_page() applies.

Tested on v6.18.66:
- x86_64 allmodconfig W=1 build of drivers/gpu/drm/drm_pagemap.o, base
  vs patched, no new warnings
- booted base and patched kernels under QEMU/KVM with Xe, GPU SVM and
  DEVICE_PRIVATE built in; the xe_migrate KUnit suite ran on both with
  the same two skips (no Xe GPU in the guest). The allocation failure
  path itself was not exercised at runtime.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.
---
 drivers/gpu/drm/drm_pagemap.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/drm_pagemap.c b/drivers/gpu/drm/drm_pagemap.c
index 4cd5182f8205..59459adf84cc 100644
--- a/drivers/gpu/drm/drm_pagemap.c
+++ b/drivers/gpu/drm/drm_pagemap.c
@@ -532,11 +532,11 @@ static int drm_pagemap_migrate_populate_ram_pfn(struct vm_area_struct *vas,
 		if (!page)
 			goto next_put;
 
+		order = folio_order(page_folio(page));
+
 		put_page(page);
 		mpfn[i] = 0;
 
-		order = folio_order(page_folio(page));
-
 next_put:
 		i += NR_PAGES(order);
 	}

---
base-commit: 2c7bb1d0212c23234a9f85123eb7a36eecc76776
change-id: 20261205-drm-pagemap-618-b0670a7806d4

Best regards,
--  
Dickson Wu <dickson.wu@certik.com>


