Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8A59606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 06:10:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OPD1W+Z1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1047F10FA1D;
	Wed, 16 Dec 2026 06:10:07 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7B40710FA1D;
 Wed, 16 Dec 2026 06:10:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 00EB160BFB;
 Wed, 16 Dec 2026 06:10:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 919D31F00936;
 Wed, 16 Dec 2026 06:09:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797401399;
 bh=pDGMj4w3yMdZSpQwaxttEjrEiXLCHg4mPKYgvszsjtY=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=OPD1W+Z1JnVvS5w+oZytA0qh2QAbgEg3RcKoFc0UYCP2WCJIA/3rFgUyMyyyH5MMW
 2v0w1z4Kk0T7WRIV/vTmj5ME5tokGnRCmzvUJzGruadAgioCLoIDEC0bTY4LBP4eiB
 F5P00+K+ub8SRHJ95UtyATeg18U5ragcD35GCp72p6UMuvZWxU6GQF0HnG0iANnsXU
 CyejBLqbGiT5/2HoNCkj4G+wZo8bySINBL9LlO+QyMenTzs1ZQzY0FZk8EkDQplG6L
 ecG5dACJkl++zSZqHQXbaorfIHoHZ0qkvwA3DWVou1goA8MGAENqJdWDjvjCtOO3Wb
 gmBIhcNBaQwxw==
Message-ID: <sashiko-outbox-272259@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 13/29] drm/xe: Implement the ttm_device_funcs.defrag
 callback
To: "Matthew Brost" <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261216054429.1443990-14-matthew.brost@intel.com>
References: <20261216054429.1443990-1-matthew.brost@intel.com>
 <20261216054429.1443990-14-matthew.brost@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 06:09:59 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/xe: xe_bo_defrag() defers old sg unmap past page lifetime
  and PCI unbind
- [High] drm/xe: xe_bo_defrag() double-maps borrowed pages with unsynced
  sg unmap
--

commit e9303d1e67404d9e05ff74993595dcef2fd1c4ff
Author: Matthew Brost <matthew.brost@intel.com>

drm/xe: Implement the ttm_device_funcs.defrag callback

This commit implements the ttm_device_funcs.defrag callback in xe to
DMA-map the replacement ttm_tt, invalidate BO mappings, copy replaced
chunks on the GPU, and account only owned pages in the shrinker and
global page totals.

> diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> index 3d8d251992a13..3a5c50263c008 100644
> --- a/drivers/gpu/drm/xe/xe_bo.c
> +++ b/drivers/gpu/drm/xe/xe_bo.c

[ ... ]

> @@ -1551,6 +1552,112 @@ static int xe_bo_move(struct ttm_buffer_object *t=
tm_bo, bool evict,

[ ... ]

> +static int xe_bo_defrag(struct ttm_buffer_object *ttm_bo,
> +			struct ttm_tt *old_tt,
> +			struct ttm_operation_ctx *ctx)
> +{

[ ... ]

> +	/*
> +	 * TTM populated the new tt without xe_ttm_tt_populate(), and frees it
> +	 * without xe_ttm_tt_unpopulate() if this fails, so mapping, unmapping
> +	 * and accounting it is done here.
> +	 */
> +	ret =3D xe_tt_map_sg(xe, ttm_bo->ttm);
> +	if (ret)
> +		return ret;

[Severity: High]
Can DMA-mapping all of ttm_bo->ttm here corrupt borrowed pages when old_tt
is later unmapped?

ttm_bo_defrag() borrows unchanged beneficial-order pages from old_tt into
ttm_bo->ttm, so xe_tt_map_sg() creates a second DMA_BIDIRECTIONAL mapping
while old_xe_tt->sg still maps them.  After the copy fence signals, writes
to a borrowed page can race with the ghost BO unmapping old_tt.

Because xe_tt_unmap_sg() calls dma_unmap_sgtable() with attrs 0 instead of
DMA_ATTR_SKIP_CPU_SYNC, SWIOTLB bounces old_tt's stale bounce buffer back
over the live physical page, silently overwriting newer writes, and
non-coherent DMA hosts invalidate dirty CPU cachelines.

The err_unmap path hits the same unsynced xe_tt_unmap_sg() on borrowed pages
still owned by old_tt.  Under CONFIG_DMA_API_DEBUG, overlapping
DMA_BIDIRECTIONAL mappings also trigger WARN_ONCE in
active_cacheline_inc_overlap() once more than 7 partial passes overlap.

[ ... ]

> +	dma_resv_add_fence(ttm_bo->base.resv, fence, DMA_RESV_USAGE_KERNEL);
> +	dma_fence_put(fence);

[Severity: High]
Does deferring old_tt teardown behind this fence allow old_xe_tt->sg to be
unmapped after borrowed pages are freed or after PCI DMA teardown?

After xe_bo_defrag() returns 0, ttm_bo_defrag() transfers ownership of the
borrowed pages to the new tt and hands old_tt to a resource-less ghost BO
queued on xe->ttm.wq without pinning the borrowed pages:

CPU0 (close / shrink)             kworker (xe->ttm.wq)
----                              ----
copy fence signals
xe_ttm_tt_unpopulate(new_tt)
  ttm_pool_free(new_tt)
  borrowed pages freed / reused
                                  ttm_bo_delayed_delete(ghost)
                                    xe_ttm_tt_unpopulate(old_tt)
                                      xe_tt_unmap_sg(xe, old_tt)
                                        dma_unmap_sgtable(..., 0)
                                          <-- unmaps freed/reused pages

Once the copy fence signals, closing, shrinking, or moving the BO to VRAM
can free the borrowed pages back to the buddy allocator before the ghost BO
runs.  Calling dma_unmap_sgtable() with attrs 0 on old_xe_tt->sg can then
corrupt reallocated pages via SWIOTLB bounce-back or cache invalidation.

During PCI unbind in __device_release_driver(), xe_bo_pci_dev_remove_all()
skips resource-less defrag ghosts and never flushes xe->ttm.wq, so
pci_dma_cleanup() tears down the IOMMU domain before pending ghosts run
xe_tt_unmap_sg().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216054429.1443=
990-1-matthew.brost@intel.com?part=3D13
