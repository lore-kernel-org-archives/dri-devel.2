Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 020D7606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 26 Dec 2026 07:11:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ikR7Yzc/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5147E10E012;
	Sat, 26 Dec 2026 07:11:53 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A25F510E06C;
 Sat, 26 Dec 2026 07:11:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id AF16860106;
 Sat, 26 Dec 2026 07:11:45 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798269105;
 b=f7P4ns53V/nkWIkztQqv8sYvXENTWxxPb8JgZLuiS9b2izLgKW9U1vIJl9+uHYMsn8Vt
 uuwx4a6ALw94Aer/VAmU8ZxB2Ta6PJebthnLDhSWjCrenGcQUcCXyWf0lBkGuZvTdEM/R
 5c2QaibPirUg+YnM6Yk48n+KKSguDGnrGvXhScgDCk1fzHZz+QOEqboP/GRiBw+KQrqz9
 z+wqEOWBa6yd6ADLffpwfn1APGO6/tL1wB+j7/BVY40P1AXQdAAfAW6u0kPCs2fnQh5uc
 h9nLDZkhyWpNUzNxR687wnLEyBLX5vF/k8/6NdBhx/cmFNC1s58p/v3kQlVmOvcRxHw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798269105;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=VtvmWDc4Fu5Zph6qYy9eL2P92vHI/rmNMvXrXrB1oZ4=;
 b=Fl2U0Taia83zIatlZAnpwRuUGi2PI7tJ92XOC9B99C0Np+EZkvOSjm/+rr6tAftRSWQL
 LkiQQe2TmcXMY0bKgfyoGuaGccpgR/2B9UzXfiG0wyoZJY3l9KJzvnsnOS9TGDu82/yR0
 55ev/q7i9efgDFWcCey429+GY0vsyywlAma/Fq4FCgqt35CDilOQCF7hHRDHkM1pE2nH5
 pWg8jrZuo1LjhTaEeZHYe9maZvIPfJzLjJRVplu6hKu47soLhs1XOlgRa2fwhpFRsmyrq
 rnXG0l3z6/kOyIbonTVoxFIi1VTx1IL4sJdvLlHGK2lad+oZ1j/0XB4xtNy+m11mNvw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id D94DD1F000D9;
 Sat, 26 Dec 2026 07:11:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798269105;
 bh=VtvmWDc4Fu5Zph6qYy9eL2P92vHI/rmNMvXrXrB1oZ4=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=ikR7Yzc/vQOATxhtCUeiXPt3OWeW75oW5a4hzdDrAqa9hqCD0futFYN/UYp2xQ1uH
 jCgBd14O300f0FLke5C70rlcY/zYboNwt7gcahLPWaPqX2Cs1K+pRBDBb7psHdWjCm
 orJoTDyYY8Zt/B+VCgCqEAEUUDVxaaxA3fGdVl+AptasckUeymMvUA54JGes5js92N
 B6yuwhytvmnusiAlX7ynTJ5N2OcjM2IvaaRguGm73gfnvgdJvKlw8IO4ts2nI070Iv
 kI3j4j/g1MmCWaWOfWWcBxFfzdeeTXL6EnJJPISsjORpD53fOWSWqa+zvBOmPDhbVa
 DvTXx3ZTbHGbA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 3764A57B7B;
 Sat, 26 Dec 2026 07:11:44 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 07:11:43 +0000
Subject: [PATCH] drm/etnaviv: Reject copy-on-write mappings of native GEM
 objects
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261226-etnaviv-cow-v1-1-0d4474ddeeb0@gmail.com>
X-B4-Tracking: v=1; b=H4sIAK5oL2sC/yXMQQ5AMBBA0avIrDVhSBeuIhZag7FopaUkTe+uW
 L7F/xE8OSYPXRHBUWDP1mTUZQF6Hc1CgqdswApljSgFHWYMHIS2l1BSYaOpbecGIRe7o5nv79Y
 Pv/2pNtLHu4CUHkn7E5hvAAAA
X-Change-ID: 20261226-etnaviv-cow-b6b23ce44f32
To: l.stach@pengutronix.de
Cc: linux+etnaviv@armlinux.org.uk, etnaviv@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, christian.gmeiner@gmail.com, simona@ffwll.ch, 
 airlied@gmail.com, dri-devel@lists.freedesktop.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798269103; l=1636;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=/qCkXrohkU8dGHBRiynuIlDCe8giygQB+QjSz4lpDXg=;
 b=zA3DGf4eocsBYEnDvlCYQxdazrDDPlTnHlST8TqqQFI77+ZVAsng82Vga/bEYATnNuB//TuUX
 B8Y8VuNGcCnDJq/bDumzFPMAwN9W9UNrRgY0tJc3w67Bgyn+lGBCSPK
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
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
Reply-To: shyckless@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Suyuan Wang <stevewong@hust.edu.cn>

etnaviv_gem_mmap_obj() sets VM_PFNMAP, and etnaviv_gem_fault()
inserts PFNs with vmf_insert_pfn(). However, the mmap callback does
not reject copy-on-write mappings, which vmf_insert_pfn_prot() does
not support with VM_PFNMAP:

	BUG_ON((vma->vm_flags & VM_PFNMAP) && vma_is_cow_mapping(vma));

So a page fault on a private mapping of a native GEM object can hit
this BUG_ON().

Reject copy-on-write mappings with -EINVAL before setting VM_PFNMAP,
as drm_gem_shmem_mmap() does since commit 39bc27bd6880
("drm/shmem-helper: Fix BUG_ON() on mmap(PROT_WRITE, MAP_PRIVATE)").
Userptr objects can't be mapped, and imported dma-bufs are mapped by
the exporter, so they are not affected.

Found with a static analysis tool and checked by hand.

Fixes: a3b4c2f9b039 ("drm/etnaviv: switch to PFN mappings")
Cc: stable@vger.kernel.org
Reported-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
Compile tested only (arm64, W=1). I don't have the hardware, so I have
not run it.
---
 drivers/gpu/drm/etnaviv/etnaviv_gem.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gem.c b/drivers/gpu/drm/etnaviv/etnaviv_gem.c
index f9c8b7b2bfc7..3744487b2be0 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gem.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gem.c
@@ -131,6 +131,9 @@ static int etnaviv_gem_mmap_obj(struct etnaviv_gem_object *etnaviv_obj,
 {
 	pgprot_t vm_page_prot;
 
+	if (vma_is_cow_mapping(vma))
+		return -EINVAL;
+
 	vm_flags_set(vma, VM_PFNMAP | VM_DONTEXPAND | VM_DONTDUMP);
 
 	vm_page_prot = vma_get_page_prot(vma);




