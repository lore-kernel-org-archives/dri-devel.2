Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BACEF606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 06:14:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eaOjjmdL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1A01610FF17;
	Wed, 16 Dec 2026 06:14:46 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2F6C410E322;
 Wed, 16 Dec 2026 06:14:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7A71E60EEA;
 Wed, 16 Dec 2026 06:14:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18D981F01562;
 Wed, 16 Dec 2026 06:14:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797401678;
 bh=KwZPLcGaMG5epWfesF2IYiGZpf1RR9ex89jd/4pnpBw=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=eaOjjmdLAaqWU1fNol8QeY1xvXq8RUxO1Y7kLxI769QcJBq5FviMbYRDy3tUWvNi/
 oq5G5BsHyzmA6MIMEtKd0z5UXfvTLtABrk6X4EHwseePQXY+8ZvpxmRKvtd4M1nlkd
 CthH5NdS7+mJZQMUVBkxueHuAsuhlf8V1eoQjaQfobHQXm2iMuNC7+VaZ+bxsqrd4f
 I0jc4eRKHpwkvqRVhoiaN31nP6qsGUfUVfTtcrSxeXfxUDos3Tw0SEnNa3UcjN+xqB
 4oQXhkRi787hSpJYNOWDTU18fB7/zD/4fY8ZCF9i2Gk605xNlappOlcqTZjbiLcAli
 76bjY3c2GOI3Q==
Message-ID: <sashiko-outbox-272274@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 22/29] drm/xe: Use IOVA-based DMA mapping for
 eligible tt BOs
To: "Matthew Brost" <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261216054429.1443990-23-matthew.brost@intel.com>
References: <20261216054429.1443990-1-matthew.brost@intel.com>
 <20261216054429.1443990-23-matthew.brost@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 06:14:37 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] drm/xe: xe_tt_unmap_iova() use_dma_iommu() check races
  iommu_deinit_device()
- [Medium] drm/xe: xe_tt_unmap_iova() bypasses IOMMU lazy flush queue on
  unmap
- [Medium] drm/xe: xe_tt_unmap_iova() hits per-page IOMMU walk on
  non-coherent devices
- [Medium] drm/xe: xe_tt_map_iova() skips coalescing contiguous folios
  into IOMMU runs
- [Low] drm/xe: iova_dma_pages array doubles struct xe_ttm_tt slab size
  under debugfs
--

commit 2ace22b430b0a18dc6712f9ca41b40e4547506b5
Author: Matthew Brost <matthew.brost@intel.com>

drm/xe: Use IOVA-based DMA mapping for eligible tt BOs

This commit adds an IOVA-based DMA mapping path for eligible ttm_tt buffer
objects using dma_iova_try_alloc(), dma_iova_link(), dma_iova_sync(), and
dma_iova_destroy(), falling back to the scatter-gather path when unavailabl=
e.
It also replaces xe_bo_sg()/xe_tt_sg() cursor users with a new
xe_res_first_tt() helper.

> diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> index 5226fdf22f6b2..f234f89146e24 100644
> --- a/drivers/gpu/drm/xe/xe_bo.c
> +++ b/drivers/gpu/drm/xe/xe_bo.c

[ ... ]

> @@ -443,6 +447,40 @@ struct xe_ttm_tt {
>  	struct ttm_tt ttm;
>  	struct sg_table sgt;
>  	struct sg_table *sg;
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
>  	/** @purgeable: Whether the content of the pages of @ttm is purgeable. =
*/
>  	bool purgeable;
>  };

[Severity: Low]
Can iova_dma_pages[] use u32 instead of unsigned long, and can purgeable be
grouped with the other bool fields?

On 64-bit kernels with CONFIG_DEBUG_FS enabled, the 88-byte unsigned long
array plus trailing bool padding pushes sizeof(struct xe_ttm_tt) from 112 to
224 bytes, doubling every tt allocation from kmalloc-128 to kmalloc-256 even
when IOVA mapping is not used.  Since struct ttm_tt::num_pages is a uint32_=
t,
using u32 and grouping the bools brings it down to 168 bytes (kmalloc-192).

[ ... ]

> +static int xe_tt_map_iova(struct xe_device *xe, struct ttm_tt *tt)
> +{
> +	struct xe_ttm_tt *xe_tt =3D container_of(tt, struct xe_ttm_tt, ttm);
> +	struct device *dev =3D xe->drm.dev;
> +	unsigned long num_pages =3D tt->num_pages;
> +	unsigned long i =3D 0;
> +	size_t mapped =3D 0;
> +	int ret;
> +
> +	if (xe_tt->iova_linked)
> +		return 0;
> +
> +	while (i < num_pages) {
> +		struct page *page =3D tt->pages[i];
> +		unsigned int order =3D ttm_pool_page_order_nodma(page);
> +		size_t len =3D PAGE_SIZE << order;
> +
> +		ret =3D dma_iova_link(dev, &xe_tt->iova, page_to_phys(page),
> +				    mapped, len, DMA_BIDIRECTIONAL,
> +				    DMA_ATTR_SKIP_CPU_SYNC);
> +		if (ret)
> +			goto err_unlink;
> +
> +		xe_tt_account_iova_add(xe, xe_tt, order);
> +		mapped +=3D len;
> +		i +=3D 1UL << order;
> +	}

[Severity: Medium]
Should this loop coalesce adjacent physically contiguous folios before
calling dma_iova_link()?

Unlike the sg path, where iommu_map_sg() merges adjacent physically
contiguous segments before calling iommu_map_nosync(), calling
dma_iova_link() once per folio bounds iommu_pgsize() by each folio's order.
That prevents 1 GiB IOMMU superpages, stops adjacent sub-2 MiB folios from
promoting to 2 MiB IOMMU superpages, and turns one page-table walk per
contiguous run into one per folio.

[ ... ]

> +static void xe_tt_unmap_iova(struct xe_device *xe, struct ttm_tt *tt)
> +{
> +	struct xe_ttm_tt *xe_tt =3D container_of(tt, struct xe_ttm_tt, ttm);
> +
> +	if (!xe_tt->use_iova)
> +		return;
> +
> +	/*
> +	 * A mapping can survive device removal, e.g. on a bo that was still
> +	 * pinned for scanout when the device was unplugged. By then the device
> +	 * has left its IOMMU group and the domain, with its IOVA space, is
> +	 * gone: there is nothing left to tear down and any dma_iova_*() call
> +	 * would dereference a NULL iommu group. Just drop the state, as the sg
> +	 * unmap path implicitly does.
> +	 */
> +	if (!use_dma_iommu(xe->drm.dev)) {
> +		if (xe_tt->iova_linked)
> +			xe_tt_unaccount_iova(xe, xe_tt);
> +		xe_tt->iova_linked =3D false;
> +		xe_tt->use_iova =3D false;
> +		return;
> +	}

[Severity: Medium]
Can this use_dma_iommu() check race with iommu_deinit_device() during PCI
hot-unplug?

An IOVA-eligible scanout BO pinned by __xe_pin_fb_vma() is not on
xe->pinned.late.external, so its mapping can survive
xe_bo_pci_dev_remove_all() into device_del().  Nothing serializes
xe_tt_unmap_iova() against iommu_deinit_device(), which frees
group->default_domain and clears dev->iommu_group before
dev_clear_dma_iommu() clears the flag checked by use_dma_iommu():

CPU0 (hot-unplug)                     CPU1 (fd close / shrinker)
device_del()
  ...
  iommu_deinit_device()
    iommu_domain_free(default_domain)
    group->default_domain =3D NULL
                                      xe_tt_unmap_iova()
                                        use_dma_iommu(dev) =3D=3D true
    dev->iommu_group =3D NULL
                                        dma_iova_destroy()
                                          dma_iova_unlink()
                                            iommu_get_dma_domain()
                                              <-- NULL deref / UAF
    dev_clear_dma_iommu(dev)

Depending on the interleaving, CPU1 either dereferences a NULL
dev->iommu_group or default_domain in iommu_get_dma_domain(), or hits a
use-after-free on the freed domain and its iova_cookie inside
dma_iova_destroy().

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

[Severity: Medium]
Does switching eligible TT BO unmaps to dma_iova_destroy() regress unmap
latency in the default x86 lazy IOMMU mode?

The sg path goes through __iommu_dma_unmap(), which sets
iotlb_gather.queued from cookie->fq_domain and defers IOTLB invalidations to
per-CPU flush queues under CONFIG_IOMMU_DEFAULT_DMA_LAZY.  By contrast,
dma_iova_unlink() never queues onto the flush queue and calls
iommu_iotlb_sync() synchronously on every unmap.

On Intel VT-d, every BO unpopulate, TT-to-system eviction, or shrinker purge
will now take domain->cache_lock and qi->q_lock with interrupts disabled and
busy-wait in qi_submit_sync(), causing tail-latency spikes and cross-CPU lo=
ck
contention under BO churn.

[ ... ]

> @@ -775,6 +1048,11 @@ static struct ttm_tt *xe_ttm_tt_create(struct ttm_b=
uffer_object *ttm_bo,
>  		}
>  	}
> =20
> +	xe_tt->iova_eligible =3D ttm_bo->type !=3D ttm_bo_type_sg &&
> +		!(bo->flags & (XE_BO_FLAG_GGTT | XE_BO_FLAG_GGTT_ALL |
> +			       XE_BO_FLAG_PINNED)) &&
> +		use_dma_iommu(xe->drm.dev);
> +
>  	return tt;
>  }

[Severity: Medium]
Should iova_eligible also require dev_is_dma_coherent(xe->drm.dev)?

Because xe_tt_unmap_iova() calls dma_iova_destroy() with attrs 0,
non-coherent IOMMU hosts (such as non-coherent ARM64 or RISC-V systems with
a discrete Xe GPU) enter iommu_dma_iova_unlink_range_slow() in
dma_iova_unlink().  That loop steps by iovad->granule (4 KiB even for 2 MiB
folios) and runs a full iommu_iova_to_phys() page-table walk plus
swiotlb_tbl_unmap_single() on every granule.

On the sg path, iommu_dma_sync_sg_for_cpu() walks the coalesced sg segments
directly with no IOMMU page-table walks, so unmapping a large BO on a
non-coherent host becomes much slower unless IOVA eligibility is gated on
dev_is_dma_coherent().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216054429.1443=
990-1-matthew.brost@intel.com?part=3D22
