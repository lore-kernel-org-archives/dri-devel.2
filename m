Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DBDC606A330
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 11:57:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EB6YnEzq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8073010E672;
	Fri,  4 Dec 2026 11:57:24 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EDB3610E3DF;
 Fri,  4 Dec 2026 11:57:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796385438; x=1827921438;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=ZlspvSW2E3AwkGdRWJkmuGlQBuy4eRZZCIvGWCInxgI=;
 b=EB6YnEzqOz1rBF0STYLRrKwMOvTVfgARHd2co46/U6N89C8SmkLpENi3
 Eb/qY5bc/wKFjxGovq0IKxDFhr2xcuTF9GJpP1tGSm7wUiWPXJR6Nyzm0
 CmmtFA2QiPuOhSzwOJgkvnXKwE8/9dWl5+iGLjB68p8exbexJ9DFE+ROc
 SNOIR2cHX0LMtgVG2Kt3BrqDOGV5c2EhBCkClFdCYX1bqF0JxYHDmZ++T
 d3yl891Yw51puGWDR3gbdW2AQJg3WyYWNTm+35H1gpXLTKh56bxt+4Qtx
 ijtY7/oo8Lxuu74CuvLqERMuRGj4szdrHKimbDTzyqywuaiO/xNiHNI+h w==;
X-CSE-ConnectionGUID: uMOt+UxJRSa6h9eH2psIQw==
X-CSE-MsgGUID: aiCOVY71Tau+HTlUWmqX6Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5376379"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5376379"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 03:57:17 -0800
X-CSE-ConnectionGUID: Gx3937ClR/OusBJjvpnbMA==
X-CSE-MsgGUID: Ia2u4cr4Tma4w61aBS270g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14256998"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO [10.245.245.12])
 ([10.245.245.12])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 03:57:15 -0800
Message-ID: <e2eb7532-e10b-4b39-b7d4-b0a8542d371e@intel.com>
Date: Fri, 4 Dec 2026 11:57:12 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 28/35] drm/xe: Use IOVA-based DMA mapping for eligible
 tt BOs
To: Matthew Brost <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
Cc: Carlos Santa <carlos.santa@intel.com>, Ryan Neph <ryanneph@google.com>,
 Natalie Vock <nat@pixelcluster.dev>,
 Arun Pravin <arunpravin.paneerselvam@amd.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-kernel@vger.kernel.org,
 =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>
References: <20261203202352.4153159-1-matthew.brost@intel.com>
 <20261203202352.4153159-29-matthew.brost@intel.com>
Content-Language: en-GB
From: Matthew Auld <matthew.auld@intel.com>
In-Reply-To: <20261203202352.4153159-29-matthew.brost@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 03/12/2026 20:23, Matthew Brost wrote:
> Add support for mapping a ttm_tt's pages using the IOVA-based DMA API
> (dma_iova_try_alloc()/link()/sync()/unlink()/free()) as an alternative
> to the scatter-gather list. An IOVA mapping is a single contiguous DMA
> range, which is cheaper to walk and program than an sg list.
> 
> Whether the IOVA API can be used depends on the IOMMU mode, so
> eligibility is decided once per tt at xe_ttm_tt_create() time and
> recorded in struct xe_ttm_tt::iova_eligible. To keep the scope limited,
> only device BOs that are neither GGTT-mapped nor pinned
> (XE_BO_FLAG_PINNED) are eligible: dma-buf imports manage their own
> mapping, GGTT BOs are mostly pinned kernel BOs, and pinned BOs are not
> evicted by xe_bo_pci_dev_remove_all(), so their IOVA state could
> outlive the device's IOMMU group on hot-unplug.
> 
> The IOVA reservation is taken when the tt is DMA mapped and released
> when it is unmapped, so it never outlives the device. xe_tt_map() calls
> xe_tt_iova_reserve(), which allocates the range with
> dma_iova_try_alloc() and sets xe_ttm_tt::use_iova, then
> xe_tt_map_iova() links the tt pages (one folio at a time) and syncs the
> IOTLB. xe_tt_unmap_iova() destroys both the mapping and the reservation.
> If dma_iova_try_alloc() fails, the tt transparently falls back to the sg
> list, which remains the default. xe_tt_map()/xe_tt_unmap() dispatch
> between the IOVA and sg backends, and xe_bo_dma_unmap_pinned() learns
> about the IOVA case.
> 
> Consumers that walked the sg list via xe_res_first_sg(xe_bo_sg()),
> including xe_ggtt_map_bo(), now go through the new xe_res_first_tt()
> helper, which initializes either an IOVA cursor (xe_res_first_iova()) or
> an sg cursor depending on the tt's mapping mode.
> 
> v4:
>   - Shuffle around dma_iova_try_iova/link/sync/unlink/free to be unplug
>     safe (Auld)
> v5:
>   - Reword commit message (Sashiko)
>   - Rebase on 3 unrelated fixes flagged by Sashiko
> 
> Cc: Carlos Santa <carlos.santa@intel.com>
> Cc: Ryan Neph <ryanneph@google.com>
> Cc: Natalie Vock <nat@pixelcluster.dev>
> Cc: Arun Pravin <arunpravin.paneerselvam@amd.com>
> Cc: Matthew Auld <matthew.auld@intel.com>
> Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
> Cc: Maxime Ripard <mripard@kernel.org>
> Cc: Thomas Zimmermann <tzimmermann@suse.de>
> Cc: David Airlie <airlied@gmail.com>
> Cc: Simona Vetter <simona@ffwll.ch>
> Cc: dri-devel@lists.freedesktop.org
> Cc: linux-kernel@vger.kernel.org
> Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
> Signed-off-by: Matthew Brost <matthew.brost@intel.com>
> ---
>   drivers/gpu/drm/xe/tests/xe_migrate.c |   6 +-
>   drivers/gpu/drm/xe/xe_bo.c            | 323 ++++++++++++++++++++++++--
>   drivers/gpu/drm/xe/xe_bo.h            |  18 +-
>   drivers/gpu/drm/xe/xe_ggtt.c          |   2 +-
>   drivers/gpu/drm/xe/xe_migrate.c       |  14 +-
>   drivers/gpu/drm/xe/xe_pt.c            |   2 +-
>   6 files changed, 323 insertions(+), 42 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/tests/xe_migrate.c b/drivers/gpu/drm/xe/tests/xe_migrate.c
> index eba991e28af0..045629c6d6da 100644
> --- a/drivers/gpu/drm/xe/tests/xe_migrate.c
> +++ b/drivers/gpu/drm/xe/tests/xe_migrate.c
> @@ -255,7 +255,7 @@ static void xe_migrate_sanity_test(struct xe_migrate *m, struct kunit *test,
>   	if (xe_bo_is_vram(pt))
>   		xe_res_first(pt->ttm.resource, 0, xe_bo_size(pt), &src_it);
>   	else
> -		xe_res_first_sg(xe_bo_sg(pt), 0, xe_bo_size(pt), &src_it);
> +		xe_res_first_tt(pt->ttm.ttm, 0, xe_bo_size(pt), &src_it);
>   
>   	emit_pte(m, bb, NUM_KERNEL_PDE - 1, xe_bo_is_vram(pt), false,
>   		 &src_it, XE_PAGE_SIZE, pt->ttm.resource);
> @@ -387,12 +387,12 @@ static struct dma_fence *blt_copy(struct xe_tile *tile,
>   	bool dst_is_vram = mem_type_is_vram(dst->mem_type);
>   
>   	if (!src_is_vram)
> -		xe_res_first_sg(xe_bo_sg(src_bo), 0, size, &src_it);
> +		xe_res_first_tt(src_bo->ttm.ttm, 0, size, &src_it);
>   	else
>   		xe_res_first(src, 0, size, &src_it);
>   
>   	if (!dst_is_vram)
> -		xe_res_first_sg(xe_bo_sg(dst_bo), 0, size, &dst_it);
> +		xe_res_first_tt(dst_bo->ttm.ttm, 0, size, &dst_it);
>   	else
>   		xe_res_first(dst, 0, size, &dst_it);
>   
> diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> index 8549a3157716..06922c386c28 100644
> --- a/drivers/gpu/drm/xe/xe_bo.c
> +++ b/drivers/gpu/drm/xe/xe_bo.c
> @@ -6,6 +6,8 @@
>   #include "xe_bo.h"
>   
>   #include <linux/dma-buf.h>
> +#include <linux/dma-mapping.h>
> +#include <linux/iommu-dma.h>
>   #include <linux/nodemask.h>
>   #include <linux/nospec.h>
>   
> @@ -17,6 +19,7 @@
>   #include <drm/ttm/ttm_backup.h>
>   #include <drm/ttm/ttm_device.h>
>   #include <drm/ttm/ttm_placement.h>
> +#include <drm/ttm/ttm_pool.h>
>   #include <drm/ttm/ttm_tt.h>
>   #include <uapi/drm/xe_drm.h>
>   
> @@ -442,6 +445,40 @@ struct xe_ttm_tt {
>   	struct ttm_tt ttm;
>   	struct sg_table sgt;
>   	struct sg_table *sg;
> +	/**
> +	 * @iova: IOVA state describing the single contiguous IOVA mapping of
> +	 * the tt pages. Only valid when @use_iova is true.
> +	 */
> +	struct dma_iova_state iova;
> +	/**
> +	 * @iova_eligible: Whether this tt may use the IOVA-based DMA API
> +	 * instead of a scatter-gather list. A policy decision taken once at tt
> +	 * creation time and stable for the lifetime of the tt.
> +	 */
> +	bool iova_eligible;
> +	/**
> +	 * @use_iova: Whether this tt currently holds an IOVA reservation and
> +	 * is therefore DMA mapped using the IOVA-based DMA API instead of a
> +	 * scatter-gather list. The reservation is taken when the tt is DMA
> +	 * mapped and released when it is unmapped, so that it never outlives
> +	 * the device's IOMMU domain (see xe_bo_pci_dev_remove_all()).
> +	 */
> +	bool use_iova;
> +	/**
> +	 * @iova_linked: Whether the tt pages are currently linked into the
> +	 * IOVA mapping. Only meaningful when @use_iova is true.
> +	 */
> +	bool iova_linked;
> +#if IS_ENABLED(CONFIG_DEBUG_FS)
> +	/**
> +	 * @iova_dma_pages: Per-order count of DMA-mapped pages this tt
> +	 * accounted into xe->mem.dma_mapped_pages[] for its IOVA mapping,
> +	 * recorded at link time so the unlink can apply an exactly matching
> +	 * decrement without re-walking tt->pages (which TTM may mutate, e.g.
> +	 * during defrag). Counter ownership stays isolated in xe_bo.c.
> +	 */
> +	unsigned long iova_dma_pages[NR_PAGE_ORDERS];
> +#endif
>   	/** @purgeable: Whether the content of the pages of @ttm is purgeable. */
>   	bool purgeable;
>   };
> @@ -490,6 +527,52 @@ static void xe_tt_account_dma_pages(struct xe_device *xe,
>   }
>   #endif
>   
> +/*
> + * xe_tt_account_iova_add - account one freshly linked IOVA folio
> + * @xe: the xe device
> + * @xe_tt: the xe_ttm_tt being mapped
> + * @order: page order of the linked folio
> + *
> + * Add the folio's 2^order pages to xe->mem.dma_mapped_pages[order] and record
> + * the same amount in @xe_tt so xe_tt_unaccount_iova() can later subtract an
> + * exactly matching count without re-walking tt->pages.
> + */
> +#if IS_ENABLED(CONFIG_DEBUG_FS)
> +static void xe_tt_account_iova_add(struct xe_device *xe,
> +				   struct xe_ttm_tt *xe_tt, unsigned int order)
> +{
> +	unsigned long chunk = 1UL << order;
> +
> +	xe_tt->iova_dma_pages[order] += chunk;
> +	atomic_long_add(chunk, &xe->mem.dma_mapped_pages[order]);
> +}
> +
> +static void xe_tt_unaccount_iova(struct xe_device *xe,
> +				 struct xe_ttm_tt *xe_tt)
> +{
> +	unsigned int order;
> +
> +	for (order = 0; order < NR_PAGE_ORDERS; order++) {
> +		unsigned long pages = xe_tt->iova_dma_pages[order];
> +
> +		if (pages) {
> +			atomic_long_sub(pages, &xe->mem.dma_mapped_pages[order]);
> +			xe_tt->iova_dma_pages[order] = 0;
> +		}
> +	}
> +}
> +#else
> +static void xe_tt_account_iova_add(struct xe_device *xe,
> +				   struct xe_ttm_tt *xe_tt, unsigned int order)
> +{
> +}
> +
> +static void xe_tt_unaccount_iova(struct xe_device *xe,
> +				 struct xe_ttm_tt *xe_tt)
> +{
> +}
> +#endif
> +
>   static int xe_tt_map_sg(struct xe_device *xe, struct ttm_tt *tt)
>   {
>   	struct xe_ttm_tt *xe_tt = container_of(tt, struct xe_ttm_tt, ttm);
> @@ -536,28 +619,197 @@ static void xe_tt_unmap_sg(struct xe_device *xe, struct ttm_tt *tt)
>   	}
>   }
>   
> -struct sg_table *xe_bo_sg(struct xe_bo *bo)
> +/*
> + * xe_tt_iova_reserve - Reserve the IOVA range backing a tt's DMA mapping.
> + *
> + * The reservation is taken when the tt is DMA mapped rather than when it is
> + * created, so that it is always released by xe_tt_unmap_iova() while the
> + * device's IOMMU domain is still alive. A tt whose reservation outlived
> + * pci device removal would hit a NULL iommu group in dma_iova_free().
> + *
> + * Return: true if @xe_tt holds a reservation on return, false if the caller
> + * should fall back to the scatter-gather path.
> + */
> +static bool xe_tt_iova_reserve(struct xe_device *xe, struct ttm_tt *tt)
>   {
> -	struct ttm_tt *tt = bo->ttm.ttm;
>   	struct xe_ttm_tt *xe_tt = container_of(tt, struct xe_ttm_tt, ttm);
>   
> -	return xe_tt->sg;
> +	if (xe_tt->use_iova)
> +		return true;
> +
> +	if (!xe_tt->iova_eligible)
> +		return false;
> +
> +	if (!dma_iova_try_alloc(xe->drm.dev, &xe_tt->iova, 0,
> +				(size_t)tt->num_pages << PAGE_SHIFT))
> +		return false;
> +
> +	xe_tt->use_iova = true;
> +	return true;
> +}
> +
> +/*
> + * xe_tt_map_iova - DMA map a tt using the IOVA-based DMA API.
> + *
> + * Link all of the tt's pages into the IOVA range reserved by
> + * xe_tt_iova_reserve(), one folio at a time, and sync the IOTLB once at the
> + * end.
> + */
> +static int xe_tt_map_iova(struct xe_device *xe, struct ttm_tt *tt)
> +{
> +	struct xe_ttm_tt *xe_tt = container_of(tt, struct xe_ttm_tt, ttm);
> +	struct device *dev = xe->drm.dev;
> +	unsigned long num_pages = tt->num_pages;
> +	unsigned long i = 0;
> +	size_t mapped = 0;
> +	int ret;
> +
> +	if (xe_tt->iova_linked)
> +		return 0;
> +
> +	while (i < num_pages) {
> +		struct page *page = tt->pages[i];
> +		unsigned int order = ttm_pool_page_order_nodma(page);
> +		size_t len = PAGE_SIZE << order;
> +
> +		ret = dma_iova_link(dev, &xe_tt->iova, page_to_phys(page),
> +				    mapped, len, DMA_BIDIRECTIONAL,
> +				    DMA_ATTR_SKIP_CPU_SYNC);
> +		if (ret)
> +			goto err_unlink;
> +
> +		xe_tt_account_iova_add(xe, xe_tt, order);
> +		mapped += len;
> +		i += 1UL << order;
> +	}
> +
> +	ret = dma_iova_sync(dev, &xe_tt->iova, 0, mapped);
> +	if (ret)
> +		goto err_unlink;
> +
> +	xe_tt->iova_linked = true;
> +	return 0;
> +
> +err_unlink:
> +	if (mapped) {
> +		dma_iova_unlink(dev, &xe_tt->iova, 0, mapped,
> +				DMA_BIDIRECTIONAL, DMA_ATTR_SKIP_CPU_SYNC);
> +		xe_tt_unaccount_iova(xe, xe_tt);
> +	}
> +	/*
> +	 * Drop the reservation as well: a failed map leaves no DMA mapping
> +	 * behind, and the reservation must not outlive the device's IOMMU
> +	 * domain on a teardown path that never calls xe_tt_unmap().
> +	 */
> +	dma_iova_free(dev, &xe_tt->iova);
> +	xe_tt->use_iova = false;
> +	return ret;
> +}
> +
> +/*
> + * xe_tt_unmap_iova - Unlink a tt's pages and release its IOVA reservation.
> + *
> + * Both the mapping and the reservation are torn down here so that no IOMMU
> + * state survives beyond the tt's DMA mapping. The eviction performed by
> + * xe_bo_pci_dev_remove_all() therefore drains every reservation while the
> + * device is still bound to its IOMMU domain.
> + */
> +static void xe_tt_unmap_iova(struct xe_device *xe, struct ttm_tt *tt)
> +{
> +	struct xe_ttm_tt *xe_tt = container_of(tt, struct xe_ttm_tt, ttm);
> +
> +	if (!xe_tt->use_iova)
> +		return;
> +
> +	if (xe_tt->iova_linked) {
> +		/*
> +		 * Unmap with attrs 0 (matching the sg unmap path) so that the
> +		 * CPU copy-back sync is performed for non-coherent or bounced
> +		 * (SWIOTLB) mappings, even though the link was done with
> +		 * DMA_ATTR_SKIP_CPU_SYNC.
> +		 */
> +		dma_iova_destroy(xe->drm.dev, &xe_tt->iova,
> +				 dma_iova_size(&xe_tt->iova),
> +				 DMA_BIDIRECTIONAL, 0);
> +		xe_tt_unaccount_iova(xe, xe_tt);
> +		xe_tt->iova_linked = false;
> +	} else {
> +		dma_iova_free(xe->drm.dev, &xe_tt->iova);
> +	}
> +
> +	xe_tt->use_iova = false;
> +}
> +
> +/*
> + * xe_tt_map - DMA map a tt, using IOVA when available and sg otherwise.
> + */
> +static int xe_tt_map(struct xe_device *xe, struct ttm_tt *tt)
> +{
> +	struct xe_ttm_tt *xe_tt = container_of(tt, struct xe_ttm_tt, ttm);
> +
> +	/*
> +	 * An already sg-mapped tt keeps its sg mapping: taking an IOVA
> +	 * reservation here would establish a second, redundant mapping.
> +	 */
> +	if (!xe_tt->sg && xe_tt_iova_reserve(xe, tt))
> +		return xe_tt_map_iova(xe, tt);
> +
> +	return xe_tt_map_sg(xe, tt);
> +}
> +
> +/*
> + * xe_tt_unmap - Undo xe_tt_map().
> + */
> +static void xe_tt_unmap(struct xe_device *xe, struct ttm_tt *tt)
> +{
> +	struct xe_ttm_tt *xe_tt = container_of(tt, struct xe_ttm_tt, ttm);
> +
> +	if (xe_tt->use_iova)
> +		xe_tt_unmap_iova(xe, tt);
> +	else
> +		xe_tt_unmap_sg(xe, tt);
>   }
>   
>   /**
> - * xe_tt_sg() - Return the DMA scatter-gather table backing a ttm_tt.
> - * @tt: The ttm_tt to query.
> + * xe_res_first_tt() - Initialize a resource cursor over a ttm_tt's DMA mapping.
> + * @tt: The ttm_tt to walk.
> + * @start: Start of the range, in bytes.
> + * @size: Size of the range, in bytes.
> + * @cur: The cursor to initialize.
>    *
> - * Like xe_bo_sg(), but takes the ttm_tt directly. Used by the defrag copy
> - * path which needs the old (source) tt's sg table without a backing xe_bo.
> + * Initialize @cur to walk the DMA addresses backing @tt, transparently
> + * handling both the IOVA-based mapping (single contiguous range) and the
> + * scatter-gather list fallback.
> + */
> +void xe_res_first_tt(struct ttm_tt *tt, u64 start, u64 size,
> +		     struct xe_res_cursor *cur)
> +{
> +	struct xe_ttm_tt *xe_tt = container_of(tt, struct xe_ttm_tt, ttm);
> +
> +	if (xe_tt->use_iova)
> +		xe_res_first_iova(&xe_tt->iova, start, size, cur);
> +	else
> +		xe_res_first_sg(xe_tt->sg, start, size, cur);
> +}
> +
> +/**
> + * xe_bo_sg_is_contiguous() - Check if a BO's DMA address space is contiguous.
> + * @bo: the BO to check (must have a valid tt mapping, i.e. !xe_bo_is_vram())
> + * @len: required contiguous length in bytes
>    *
> - * Return: The sg table, or NULL if the tt is not currently mapped.
> + * Returns true if the first @len bytes of the BO are mapped to a contiguous
> + * DMA address range. An IOVA-mapped tt is a single contiguous range by
> + * construction, so only the sg fallback has to be walked.
>    */
> -struct sg_table *xe_tt_sg(struct ttm_tt *tt)
> +bool xe_bo_sg_is_contiguous(struct xe_bo *bo, size_t len)
>   {
> +	struct ttm_tt *tt = bo->ttm.ttm;
>   	struct xe_ttm_tt *xe_tt = container_of(tt, struct xe_ttm_tt, ttm);
>   
> -	return xe_tt->sg;
> +	if (xe_tt->use_iova)
> +		return xe_tt->iova_linked && xe_bo_size(bo) >= len;
> +
> +	return drm_prime_get_contiguous_size(xe_tt->sg) >= len;
>   }
>   
>   /*
> @@ -772,6 +1024,30 @@ static struct ttm_tt *xe_ttm_tt_create(struct ttm_buffer_object *ttm_bo,
>   		}
>   	}
>   
> +	/*
> +	 * Eligible BOs are DMA mapped using the IOVA-based DMA API, which
> +	 * yields a single contiguous IOVA range instead of a scatter-gather
> +	 * list. Only evictable device BOs that are not GGTT-mapped qualify:
> +	 * dma-buf imports manage their own mapping and GGTT bindings are
> +	 * programmed directly from the sg list.
> +	 *
> +	 * Pinned BOs are excluded because they are invisible to the eviction
> +	 * done by xe_bo_pci_dev_remove_all(): a BO pinned in XE_PL_TT (e.g. a
> +	 * page table on integrated) keeps its mapping until the BO is
> +	 * destroyed, which may happen long after the pci device was removed
> +	 * (an open drm file outliving a hot-unplug). Releasing IOVA state at
> +	 * that point would dereference a NULL iommu group.

This sounds like pre-existing bug? Whether its IOVA or other api I don't 
think iommu mappings are meant to survive the pci unplug? I think 
page-tables not being unmapped was a miss.

Otherwise,
Reviewed-by: Matthew Auld <matthew.auld@intel.com>

> +	 *
> +	 * The IOVA range itself is reserved when the tt is DMA mapped and
> +	 * released when it is unmapped, so it never outlives the device;
> +	 * dma_iova_try_alloc() may still fail there, in which case we
> +	 * transparently fall back to the sg list.
> +	 */
> +	xe_tt->iova_eligible = ttm_bo->type != ttm_bo_type_sg &&
> +		!(bo->flags & (XE_BO_FLAG_GGTT | XE_BO_FLAG_GGTT_ALL |
> +			       XE_BO_FLAG_PINNED)) &&
> +		use_dma_iommu(xe->drm.dev);
> +
>   	return tt;
>   }
>   
> @@ -820,7 +1096,7 @@ static void xe_ttm_tt_unpopulate(struct ttm_device *ttm_dev, struct ttm_tt *tt)
>   	    !(tt->page_flags & TTM_TT_FLAG_EXTERNAL_MAPPABLE))
>   		return;
>   
> -	xe_tt_unmap_sg(xe, tt);
> +	xe_tt_unmap(xe, tt);
>   
>   	ttm_pool_free(&ttm_dev->pool, tt);
>   	xe_ttm_tt_account_subtract(xe, tt);
> @@ -829,6 +1105,19 @@ static void xe_ttm_tt_unpopulate(struct ttm_device *ttm_dev, struct ttm_tt *tt)
>   
>   static void xe_ttm_tt_destroy(struct ttm_device *ttm_dev, struct ttm_tt *tt)
>   {
> +	struct xe_ttm_tt *xe_tt = container_of(tt, struct xe_ttm_tt, ttm);
> +	struct xe_device *xe = ttm_to_xe_device(ttm_dev);
> +
> +	/*
> +	 * No IOVA state may survive until here: a tt can be destroyed long
> +	 * after the pci device was removed (e.g. an open drm file outliving a
> +	 * hot-unplug), at which point the device has no IOMMU domain left and
> +	 * any dma_iova_*() call would dereference a NULL iommu group. The
> +	 * reservation is instead released by xe_tt_unmap_iova().
> +	 */
> +	xe_assert(xe, !xe_tt->use_iova);
> +	xe_assert(xe, !xe_tt->iova_linked);
> +
>   	ttm_tt_fini(tt);
>   	kfree(tt);
>   }
> @@ -1861,7 +2150,7 @@ static int xe_bo_move(struct ttm_buffer_object *ttm_bo, bool evict,
>   	/* Bo creation path, moving to system or TT. */
>   	if ((!old_mem && ttm) && !handle_system_ccs) {
>   		if (new_mem->mem_type == XE_PL_TT)
> -			ret = xe_tt_map_sg(xe, ttm);
> +			ret = xe_tt_map(xe, ttm);
>   		if (!ret)
>   			ttm_bo_move_null(ttm_bo, new_mem);
>   		goto out;
> @@ -1901,7 +2190,7 @@ static int xe_bo_move(struct ttm_buffer_object *ttm_bo, bool evict,
>   		(!ttm && ttm_bo->type == ttm_bo_type_device);
>   
>   	if (new_mem->mem_type == XE_PL_TT) {
> -		ret = xe_tt_map_sg(xe, ttm);
> +		ret = xe_tt_map(xe, ttm);
>   		if (ret)
>   			goto out;
>   	}
> @@ -2091,7 +2380,7 @@ static int xe_bo_move(struct ttm_buffer_object *ttm_bo, bool evict,
>   		if (IS_VF_CCS_READY(xe))
>   			xe_sriov_vf_ccs_detach_bo(bo);
>   
> -		xe_tt_unmap_sg(xe, ttm_bo->ttm);
> +		xe_tt_unmap(xe, ttm_bo->ttm);
>   	}
>   
>   	/*
> @@ -2212,7 +2501,7 @@ static long xe_bo_shrink_purge(struct ttm_operation_ctx *ctx,
>   		if (lret)
>   			return lret;
>   
> -		xe_tt_unmap_sg(xe, bo->ttm);
> +		xe_tt_unmap(xe, bo->ttm);
>   		ttm_bo_move_null(bo, new_resource);
>   	}
>   
> @@ -2647,6 +2936,8 @@ int xe_bo_dma_unmap_pinned(struct xe_bo *bo)
>   					  DMA_BIDIRECTIONAL);
>   			ttm_bo->sg = NULL;
>   			xe_tt->sg = NULL;
> +		} else if (xe_tt->use_iova) {
> +			xe_tt_unmap_iova(ttm_to_xe_device(ttm_bo->bdev), tt);
>   		} else if (xe_tt->sg) {
>   			xe_tt_unmap_sg(ttm_to_xe_device(ttm_bo->bdev),
>   				       &xe_tt->ttm);
> @@ -4366,7 +4657,7 @@ dma_addr_t __xe_bo_addr(struct xe_bo *bo, u64 offset, size_t page_size)
>   	if (!xe_bo_is_vram(bo) && !xe_bo_is_stolen(bo)) {
>   		xe_assert(xe, bo->ttm.ttm);
>   
> -		xe_res_first_sg(xe_bo_sg(bo), page << PAGE_SHIFT,
> +		xe_res_first_tt(bo->ttm.ttm, page << PAGE_SHIFT,
>   				page_size, &cur);
>   		return xe_res_dma(&cur) + offset;
>   	} else {
> diff --git a/drivers/gpu/drm/xe/xe_bo.h b/drivers/gpu/drm/xe/xe_bo.h
> index 48298a372e70..871d1aa1425c 100644
> --- a/drivers/gpu/drm/xe/xe_bo.h
> +++ b/drivers/gpu/drm/xe/xe_bo.h
> @@ -573,21 +573,11 @@ void xe_bo_dev_init(struct xe_bo_dev *bo_device);
>   
>   void xe_bo_dev_fini(struct xe_bo_dev *bo_device);
>   
> -struct sg_table *xe_bo_sg(struct xe_bo *bo);
> -struct sg_table *xe_tt_sg(struct ttm_tt *tt);
> +struct xe_res_cursor;
> +void xe_res_first_tt(struct ttm_tt *tt, u64 start, u64 size,
> +		     struct xe_res_cursor *cur);
>   
> -/**
> - * xe_bo_sg_is_contiguous() - Check if a BO's DMA address space is contiguous.
> - * @bo: the BO to check (must have a valid sg table, i.e. !xe_bo_is_vram())
> - * @len: required contiguous length in bytes
> - *
> - * Returns true if the first @len bytes of the BO are mapped to a contiguous
> - * DMA address range.
> - */
> -static inline bool xe_bo_sg_is_contiguous(struct xe_bo *bo, size_t len)
> -{
> -	return drm_prime_get_contiguous_size(xe_bo_sg(bo)) >= len;
> -}
> +bool xe_bo_sg_is_contiguous(struct xe_bo *bo, size_t len);
>   
>   /*
>    * xe_sg_segment_size() - Provides upper limit for sg segment size.
> diff --git a/drivers/gpu/drm/xe/xe_ggtt.c b/drivers/gpu/drm/xe/xe_ggtt.c
> index c24b7814c3ab..9c86bd086323 100644
> --- a/drivers/gpu/drm/xe/xe_ggtt.c
> +++ b/drivers/gpu/drm/xe/xe_ggtt.c
> @@ -1012,7 +1012,7 @@ static void xe_ggtt_map_bo(struct xe_ggtt *ggtt, struct xe_ggtt_node *node,
>   	if (!xe_bo_is_vram(bo) && !xe_bo_is_stolen(bo)) {
>   		xe_assert(xe_bo_device(bo), bo->ttm.ttm);
>   
> -		for (xe_res_first_sg(xe_bo_sg(bo), 0, xe_bo_size(bo), &cur);
> +		for (xe_res_first_tt(bo->ttm.ttm, 0, xe_bo_size(bo), &cur);
>   		     cur.remaining; xe_res_next(&cur, XE_PAGE_SIZE))
>   			ggtt->pt_ops->ggtt_set_pte(ggtt, end - cur.remaining,
>   						   pte | xe_res_dma(&cur));
> diff --git a/drivers/gpu/drm/xe/xe_migrate.c b/drivers/gpu/drm/xe/xe_migrate.c
> index 1516985c9387..6f88aa210ec3 100644
> --- a/drivers/gpu/drm/xe/xe_migrate.c
> +++ b/drivers/gpu/drm/xe/xe_migrate.c
> @@ -1452,16 +1452,16 @@ static struct dma_fence *__xe_migrate_copy(struct xe_migrate *m,
>   		return ERR_PTR(-EINVAL);
>   
>   	if (!src_is_vram && src->mem_type != XE_PL_STOLEN)
> -		xe_res_first_sg(src_tt ? xe_tt_sg(src_tt) : xe_bo_sg(src_bo), 0, size, &src_it);
> +		xe_res_first_tt(src_tt ? src_tt : src_bo->ttm.ttm, 0, size, &src_it);
>   	else
>   		xe_res_first(src, 0, size, &src_it);
>   	if (!dst_is_vram && dst->mem_type != XE_PL_STOLEN)
> -		xe_res_first_sg(xe_bo_sg(dst_bo), 0, size, &dst_it);
> +		xe_res_first_tt(dst_bo->ttm.ttm, 0, size, &dst_it);
>   	else
>   		xe_res_first(dst, 0, size, &dst_it);
>   
>   	if (copy_system_ccs)
> -		xe_res_first_sg(src_tt ? xe_tt_sg(src_tt) : xe_bo_sg(src_bo),
> +		xe_res_first_tt(src_tt ? src_tt : src_bo->ttm.ttm,
>   				xe_bo_ccs_pages_start(src_bo),
>   				PAGE_ALIGN(xe_device_ccs_bytes(xe, size)),
>   				&ccs_it);
> @@ -1845,9 +1845,9 @@ int xe_migrate_ccs_rw_copy(struct xe_tile *tile, struct xe_exec_queue *q,
>   
>   	ctx = &xe->sriov.vf.ccs.contexts[read_write];
>   
> -	xe_res_first_sg(xe_bo_sg(src_bo), 0, size, &src_it);
> +	xe_res_first_tt(src_bo->ttm.ttm, 0, size, &src_it);
>   
> -	xe_res_first_sg(xe_bo_sg(src_bo), xe_bo_ccs_pages_start(src_bo),
> +	xe_res_first_tt(src_bo->ttm.ttm, xe_bo_ccs_pages_start(src_bo),
>   			PAGE_ALIGN(xe_device_ccs_bytes(xe, size)),
>   			&ccs_it);
>   
> @@ -2054,7 +2054,7 @@ struct dma_fence *xe_migrate_vram_copy_chunk(struct xe_bo *vram_bo, u64 vram_off
>   	xe_assert(xe, !range_overflows(sysmem_offset, size, (u64)sysmem_bo->ttm.base.size));
>   
>   	xe_res_first(vram, vram_offset, size, &vram_it);
> -	xe_res_first_sg(xe_bo_sg(sysmem_bo), sysmem_offset, size, &sysmem_it);
> +	xe_res_first_tt(sysmem_bo->ttm.ttm, sysmem_offset, size, &sysmem_it);
>   
>   	while (size) {
>   		u32 pte_flags = PTE_UPDATE_FLAG_IS_VRAM;
> @@ -2265,7 +2265,7 @@ struct dma_fence *xe_migrate_clear(struct xe_migrate *m,
>   		clear_only_system_ccs = true;
>   
>   	if (!clear_vram && dst->mem_type != XE_PL_STOLEN)
> -		xe_res_first_sg(xe_bo_sg(bo), 0, xe_bo_size(bo), &src_it);
> +		xe_res_first_tt(bo->ttm.ttm, 0, xe_bo_size(bo), &src_it);
>   	else
>   		xe_res_first(src, 0, xe_bo_size(bo), &src_it);
>   
> diff --git a/drivers/gpu/drm/xe/xe_pt.c b/drivers/gpu/drm/xe/xe_pt.c
> index 0e0bf428df0f..42b3fb544861 100644
> --- a/drivers/gpu/drm/xe/xe_pt.c
> +++ b/drivers/gpu/drm/xe/xe_pt.c
> @@ -887,7 +887,7 @@ xe_pt_stage_bind(struct xe_tile *tile, struct xe_vma *vma,
>   			xe_res_first(bo->ttm.resource, xe_vma_bo_offset(vma),
>   				     xe_vma_size(vma), &curs);
>   		else
> -			xe_res_first_sg(xe_bo_sg(bo), xe_vma_bo_offset(vma),
> +			xe_res_first_tt(bo->ttm.ttm, xe_vma_bo_offset(vma),
>   					xe_vma_size(vma), &curs);
>   	} else if (!range) {
>   		curs.size = xe_vma_size(vma);

