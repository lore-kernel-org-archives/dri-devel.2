Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1ED1606A325
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 02:19:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kDS/ZXQo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 305B3113178;
	Fri, 11 Dec 2026 02:19:50 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1849310E0E3;
 Fri, 11 Dec 2026 02:19:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CF6D944D1D;
 Fri, 11 Dec 2026 02:19:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96DB41F0092B;
 Fri, 11 Dec 2026 02:19:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796955583;
 bh=VP+j3U5KKaPKLbw4SXpXZWtL6dC38ZPlOBqbWReJLJQ=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=kDS/ZXQo4mz/mxJ+UaVq5wVRAku/XL9AgSZkJR4a7vGxzDns6iDJAkKzNUwOzexLL
 B6UXyQyxffMQ6ou9ef0fj9aciJ74oTxv1n7/405WDqTRHI0LyqvoNeCruhV4nshUaX
 Alooet0bQlemDxc2Ldy2Pq/8DAHpK+qiVs75VkoLDRr/BDX3WDkuKXx28ZsLdKNEC/
 iFxUGAOFnmV07lmJMBqUzu1NjCF03AMAKojE4YiCJXw5RtDDinXhs2nstbczrUIzoy
 5wKFLbwT44SjPx07CbjKu/VKgpPrnWqmKPjMk6t27xTH5U1WHRzV0wOsC6BcP4TQ6y
 sABcFif8nEjjg==
Message-ID: <sashiko-outbox-262359@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 14/30] drm/xe: Skip self-copies for borrowed pages on
 defrag copies
To: "Matthew Brost" <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261211015728.724000-15-matthew.brost@intel.com>
References: <20261211015728.724000-1-matthew.brost@intel.com>
 <20261211015728.724000-15-matthew.brost@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 02:19:43 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/ttm: ttm_bo_defrag_release_old_tt() adds container fence
  to ghost resv
- [Medium] drm/xe: __xe_migrate_copy() omits borrowed-page skipping on
  non-packed CCS
--

commit 15147ff3e64e39ef762646592b8812a594152fb0
Author: Matthew Brost <matthew.brost@intel.com>

drm/xe: Skip self-copies for borrowed pages on defrag copies

This commit passes the source ttm_tt into __xe_migrate_copy() so the defrag
data pass can compare source and destination page arrays and skip blitting
borrowed pages.  When all data pages in a chunk are borrowed, it skips batch
submission and returns the BO's existing reservation fences if no job was
emitted.

> diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> index 580d2a47c0b22..352060f0bc295 100644
> --- a/drivers/gpu/drm/xe/xe_bo.c
> +++ b/drivers/gpu/drm/xe/xe_bo.c

[ ... ]

> @@ -1613,8 +1628,7 @@ static int xe_bo_defrag(struct ttm_buffer_object *t=
tm_bo,
>  	else
>  		xe_pm_runtime_get_noresume(xe);
> =20
> -	fence =3D xe_migrate_copy_defrag(migrate, bo, res, res, old_xe_tt->sg,
> -				       need_ccs);
> +	fence =3D xe_migrate_copy_defrag(migrate, bo, res, res, old_tt, need_cc=
s);
>  	xe_pm_runtime_put(xe);
>  	if (IS_ERR(fence))
>  		return PTR_ERR(fence);

[Severity: Medium]
Can ttm_bo_defrag_release_old_tt() trigger WARN_ON(dma_fence_is_container())
in dma_resv_add_fence()?

After xe_bo_defrag() adds the migrate fence to ttm_bo->base.resv with
DMA_RESV_USAGE_KERNEL, ttm_bo_defrag() calls ttm_bo_defrag_release_old_tt()
(added in commit "drm/ttm: Add ttm_bo_defrag()"):

drivers/gpu/drm/ttm/ttm_bo_util.c:ttm_bo_defrag_release_old_tt() {
	...
	ret =3D dma_resv_get_singleton(bo->base.resv, DMA_RESV_USAGE_KERNEL,
				     &fence);
	if (!ret && fence) {
		...
			dma_resv_add_fence(&ghost->base._resv, fence,
					   DMA_RESV_USAGE_KERNEL);
	...
}

If bo->base.resv also holds another unsignaled DMA_RESV_USAGE_KERNEL fence
(for example from xe_pt_update_ops_run()), dma_resv_get_singleton() returns
a dma_fence_array container, hitting WARN_ON(dma_fence_is_container(fence))
in dma_resv_add_fence().

Should ttm_bo_defrag_release_old_tt() use dma_resv_copy_fences() as
ttm_bo_pipeline_gutting() does instead of adding a singleton fence?

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_migrate.c b/drivers/gpu/drm/xe/xe_migr=
ate.c
> index e1ca896c0f310..1516985c93879 100644
> --- a/drivers/gpu/drm/xe/xe_migrate.c
> +++ b/drivers/gpu/drm/xe/xe_migrate.c

[ ... ]

> @@ -1359,6 +1417,14 @@ static struct dma_fence *__xe_migrate_copy(struct =
xe_migrate *m,
>  		!defrag_copy;
>  	bool copy_system_ccs =3D copy_ccs && (!src_is_vram || !dst_is_vram) &&
>  		!defrag_ccs && !defrag_copy;
> +	/*
> +	 * On the defrag data pass the new (destination) tt may have borrowed
> +	 * already beneficial-order pages from the old (source) tt, so skip the
> +	 * self-copy for any page they share. Compare the tt page arrays at the
> +	 * matching offset.
> +	 */
> +	struct ttm_tt *dst_tt =3D dst_bo->ttm.ttm;
> +	bool skip_borrowed =3D defrag_copy;

[Severity: Medium]
Should XE_MIGRATE_COPY_DEFRAG_CCS also skip borrowed pages on the non-IOVA
path?

Because skip_borrowed is only set for defrag_copy, a partial defrag of a
FlatCCS BO on an Xe2+ iGPU without DMA-IOMMU still walks the full BO in
4 MB chunks during the CCS pass, submitting GPU CCS self-copies over all
borrowed pages on every pass.

This also defeats the trailing-CCS-only singleton fallback added below in
__xe_migrate_copy().  Since xe_bo_defrag() only runs on XE_BO_FLAG_SYSTEM
BOs, xe_bo_needs_ccs_pages() is only true when !IS_DGFX(xe), which makes
need_ccs always true in xe_bo_defrag().

As a result, xe_migrate_copy_defrag() always runs the full CCS pass instead
of returning the data pass's singleton fence, discarding it on success or
stalling on unrelated DMA_RESV_USAGE_BOOKKEEP fences in dma_fence_wait() if
the CCS pass fails.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211015728.7240=
00-1-matthew.brost@intel.com?part=3D14
