Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33A0B606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:31:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m2v5u+pD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 98E6210E4F5;
	Fri, 11 Dec 2026 07:31:10 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DD21F10E4F5;
 Fri, 11 Dec 2026 07:31:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5FC3661F23;
 Fri, 11 Dec 2026 07:31:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC7911F0093B;
 Fri, 11 Dec 2026 07:31:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796974264;
 bh=/Jsp8/d3NPEtpFsehXDyw0mo/ozLGYsaF/GCVRxEl0s=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=m2v5u+pDbRZ+0A0k1GGZGb+AwKgpYdx8V0BoM9JChd/xwL/rn1LyFdozlvqniVo2r
 axeO53WiHUGCsLFBiDLmWZDIUxY1y/UTbwXEqI/XqW2AQrpj4llhwF6mW8N8QSo8XI
 54/ZVfHsLbY2J8j/n4IKcgctopUIkFZ7jsH7cyVWvD9zEX8TeQokbTA+X8KqgBqgWu
 NoqmznXhxlrGzL9vmKX+oHL4Lg01tX2qGfCQAj3NtTGOSG4dCoIqoZfNswP1F406oh
 /DMmBcHt5aD2nX/ILAFYoFqESo2soVSCPwnOxgsiNCsI8BYhtwx1Yx4wYAKZ1PzWuz
 jSN7V1bL8ySrw==
Message-ID: <sashiko-outbox-262785@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 22/29] drm/xe: Use IOVA-based DMA mapping for
 eligible tt BOs
To: "Matthew Brost" <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261211065042.961733-23-matthew.brost@intel.com>
References: <20261211065042.961733-1-matthew.brost@intel.com>
 <20261211065042.961733-23-matthew.brost@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 07:31:03 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/xe: xe_tt_unmap_iova() bypasses IOMMU lazy flush queue on
  unmap
- [Medium] drm/xe: xe_tt_unmap_iova() use_dma_iommu() check races
  iommu_deinit_device()
- [Medium] drm/xe: xe_tt_map_iova() skips coalescing contiguous folios
  into IOMMU runs
--

commit b350c7cfb401c39979b20752f58c474b9c8d5d27
Author: Matthew Brost <matthew.brost@intel.com>

drm/xe: Use IOVA-based DMA mapping for eligible tt BOs

This commit adds an IOVA-based DMA mapping backend for eligible ttm_tt
buffer objects as an alternative to scatter-gather lists, and updates
resource cursor callers to dispatch between the IOVA and sg paths.

> diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> index 29d24727e57bd..08a3d242c9194 100644
> --- a/drivers/gpu/drm/xe/xe_bo.c
> +++ b/drivers/gpu/drm/xe/xe_bo.c

[ ... ]

> @@ -536,28 +620,217 @@ static void xe_tt_unmap_sg(struct xe_device *xe, s=
truct ttm_tt *tt)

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
Does calling dma_iova_link() one folio at a time regress IOMMU superpage
usage and page-table walk overhead compared to xe_tt_map_sg()?

The sg path merges adjacent physically contiguous pages across folio
boundaries in sg_alloc_table_from_pages_segment() and iommu_map_sg() before
calling iommu_map_nosync().  Here, dma_iova_link() invokes
iommu_map_nosync() immediately on each folio, capping each call at
PAGE_SIZE << MAX_PAGE_ORDER (4 MiB on x86_64).

That prevents 1 GiB IOMMU superpages on large BOs, prevents 2 MiB
superpages across contiguous sub-2 MiB folios, and turns one page-table
walk per contiguous run into one walk per folio.  Coalescing physically
contiguous adjacent folios before calling dma_iova_link() would preserve
superpages and reduce map overhead.

[ ... ]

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
device removal and cause a NULL pointer dereference or use-after-free?

A scanout BO pinned by __xe_pin_fb_vma() can keep its IOVA mapping past
xe_bo_pci_dev_remove_all() because intel_atomic_cleanup_work() is not
flushed until xe_display_fini().  Once unpinned, a concurrent BO release or
shrinker scan can enter xe_tt_unmap_iova() while device_del() tears down
the IOMMU domain, where iommu_deinit_device() frees group->default_domain
and clears dev->iommu_group before calling dev_clear_dma_iommu():

CPU0                                   CPU1
device_del()
  ...
  iommu_deinit_device()
    iommu_domain_free(default_domain)
    group->default_domain =3D NULL
    dev->iommu_group =3D NULL
                                       xe_tt_unmap_iova()
                                         use_dma_iommu(dev) -> true
                                         dma_iova_destroy()
                                           iommu_get_dma_domain()
                                             <-- NULL pointer deref
    dev_clear_dma_iommu(dev)

If use_dma_iommu() runs slightly earlier, iommu_domain_free() can also free
default_domain while dma_iova_destroy() is still using it, causing a
use-after-free.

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

[Severity: Medium]
Will switching unmaps to dma_iova_destroy() bypass the IOMMU lazy flush
queue and regress unmap latency on x86?

In drivers/iommu/dma-iommu.c, dma_iova_destroy() calls dma_iova_unlink(),
which never sets iotlb_gather.queued for IOMMU_DOMAIN_DMA_FQ domains and
unconditionally executes iommu_iotlb_sync() synchronously.  The previous
dma_unmap_sgtable() path (__iommu_dma_unmap()) sets
iotlb_gather.queued =3D READ_ONCE(cookie->fq_domain) and batches IOTLB
invalidations on the per-CPU flush queue.

Since CONFIG_IOMMU_DEFAULT_DMA_LAZY is the x86 default, every eligible TT
BO unmap on Intel VT-d now acquires domain->cache_lock with IRQs disabled
and busy-spins in qi_submit_sync() waiting for hardware invalidation,
increasing tail latency and lock contention under BO churn.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211065042.9617=
33-1-matthew.brost@intel.com?part=3D22
