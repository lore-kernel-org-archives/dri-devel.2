Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 345D2606A32E
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 19:39:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lx+ksD7x
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 84EB410EA5B;
	Wed, 16 Dec 2026 19:39:17 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D112A10EA5B
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 19:39:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id AA38C621FD;
 Wed, 16 Dec 2026 19:39:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E6111F0156A;
 Wed, 16 Dec 2026 19:39:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797449949;
 bh=TGAVDIIhggxuQelJhCCN5a2ztbq23tBOw8eNmH9YqOA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Lx+ksD7xqEfRAaEUPSwVgJtioPUWLypWcc/RvPgO6u7z1CwnEJ5c/XViRYdAmuO10
 sOzZGraNB2mI+PaV1WejbmHIRBSJ6rFR1zt9wDUoYx7yDalK50sFhr5z71tkO6Ohjq
 S2tYzzFdxPf3DosQvIahQrxjjU9iOuxMF2sibf8xeYEAusvoZ8Ef+WmZ5kolbW77nn
 qAUknqDmV1MdXX635ep8fAy1vCYYyleVrK2iqOae3vNE1KziCeSkA3TcKWmlTKvuIO
 wP49ILBsqcSxNlG4AjR8Pf3xYjzXsNd0hXBVR/NLkbFa7Y2XZUYxTt8PGpudM4Y+yS
 PvjUBxb45b8dQ==
Message-ID: <sashiko-outbox-273749@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/nouveau: zero new dumb buffers
To: =?utf-8?b?QW5kcsOpIFdpbGQ=?= <wild.andre.ae@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261216191851.22355-1-wild.andre.ae@gmail.com>
References: <20261216191851.22355-1-wild.andre.ae@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 19:39:08 +0000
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

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] drm/nouveau: out-of-bounds BAR1 MMIO write in
  nouveau_display_dumb_clear()
- [High] drm/nouveau: missing runtime PM ref in
  nouveau_display_dumb_clear()
- [Medium] drm/nouveau: whole-BO ttm_bo_vmap() breaks large dumb buffer
  creation
- [Medium] drm/nouveau: redundant vmap and clear of GART dumb buffers
- [Medium] drm/nouveau: missing DMA sync after clearing evicted dumb
  buffer
- [Medium] drm/nouveau: unchunked uninterruptible memset_io() in dumb
  buffer clear
- [Medium] drm/nouveau: synchronous BAR1 clear adds global lock and
  map/unmap churn
--

commit ab54c794ea5bec83870992f477d60c905597b2e8
Author: Andr=C3=A9 Wild <wild.andre.ae@gmail.com>

drm/nouveau: zero new dumb buffers

This commit adds nouveau_display_dumb_clear() and calls it from
nouveau_display_dumb_create() to zero-fill newly allocated dumb buffers
via ttm_bo_vmap() and iosys_map_memset().

> diff --git a/drivers/gpu/drm/nouveau/nouveau_display.c b/drivers/gpu/drm/=
nouveau/nouveau_display.c
> index da07acea6a410..137aaa706fbd3 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_display.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_display.c
> @@ -801,6 +801,35 @@ nouveau_display_resume(struct drm_device *dev, bool =
runtime)

[ ... ]

> +static int
> +nouveau_display_dumb_clear(struct nouveau_bo *nvbo)
> +{
> +	struct ttm_buffer_object *bo =3D &nvbo->bo;
> +	struct iosys_map map;
> +	int ret;
> +
> +	/* The buffer is not pinned: keep it reserved so that it cannot move. */
> +	ret =3D ttm_bo_reserve(bo, false, false, NULL);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D ttm_bo_vmap(bo, &map);

[Severity: High]
Can this write past the end of PCI BAR1 on pre-Tesla GPUs whose VRAM is
larger than the BAR1 aperture?

On pre-Tesla hardware, nouveau_ttm_init_vram() exposes all VRAM to TTM and
nouveau_gem_new() does not constrain fpfn/lpfn to the mappable BAR1 window.
Unlike nouveau_ttm_fault(), which calls nouveau_ttm_fault_reserve_notify()
to migrate the BO into mappable VRAM first, nouveau_display_dumb_clear()
calls ttm_bo_vmap() directly.  In nouveau_ttm_io_mem_reserve(), pre-Tesla
devices compute reg->bus.offset from reg->start plus the BAR1 base without
bounds checking against NVKM_BAR1_FB size.

An unprivileged user with /dev/dri/card0 access can fill mappable VRAM via
DRM_IOCTL_MODE_CREATE_DUMB and force a new dumb buffer above BAR1, causing
ioremap_wc() and iosys_map_memset() to zero out-of-bounds physical bus
addresses and potentially corrupt adjacent PCI MMIO or crash the system.

[Severity: Medium]
Will whole-buffer ttm_bo_vmap() regress large dumb buffer allocations with
-ENOSPC or -ENOMEM?

nouveau_display_create() advertises sizes up to 8192x8192 (256 MiB) on
Tesla and 16384x16384 (1 GiB) on Fermi+, which previously succeeded because
userspace faulted pages on demand without creating a kernel mapping.
ttm_bo_vmap() now requires a single contiguous BAR1 VMM range (failing with
-ENOSPC on GPUs with a 32 to 256 MiB non-Resizable BAR1) and a single
contiguous ioremap_wc() or vmap() range (failing with -ENOMEM on 32-bit
kernels with limited vmalloc space).

> +	if (!ret) {
> +		iosys_map_memset(&map, 0, 0, bo->base.size);

[Severity: Medium]
Can an unprivileged user trigger multi-second unkillable stalls or soft
lockups by requesting a large dumb buffer here?

DRM_IOCTL_MODE_CREATE_DUMB permits sizes up to ~4 GiB without DRM_MASTER or
CAP_SYS_ADMIN, and nouveau_display_dumb_clear() reserves the BO
non-interruptibly and zeroes the whole buffer in one iosys_map_memset()
without cond_resched() or fatal_signal_pending() checks.  On non-preemptible
or voluntary-preemption kernels, especially with NVIF_MEM_UNCACHED BAR1 or
large Resizable BAR1, this can monopolize a CPU while ignoring SIGKILL.  On
x86 guests with CC_ATTR_GUEST_UNROLL_STRING_IO, unrolled_memset_io() also
uses a signed int counter that overflows above 2 GiB.

Clearing in bounded chunks with cond_resched() and fatal_signal_pending()
checks, along with an interruptible ttm_bo_reserve(), would avoid this.

> +		ttm_bo_vunmap(bo, &map);
> +	}

[Severity: Medium]
Does clearing an evicted dumb buffer here miss nouveau_bo_sync_for_device()
on non-coherent platforms?

Because nouveau_bo_init() unreserves the new VRAM BO before
nouveau_display_dumb_clear() runs, TTM can evict it to TTM_PL_TT in the
unreserved window:

CPU0                                 CPU1
nouveau_bo_init()
  allocates TTM_PL_VRAM (stale)
  ttm_bo_unreserve()
                                     TTM eviction under VRAM pressure
                                       moves BO to cached TTM_PL_TT
                                       DMAs stale VRAM into DRAM
nouveau_display_dumb_clear()
  ttm_bo_reserve()
  ttm_bo_vmap() -> cacheable vmap
  iosys_map_memset() -> CPU cache
  ttm_bo_vunmap()  <-- no DMA sync

On CONFIG_ARM PCI GPUs, nvkm_device_pci_new() sets cpu_coherent =3D false, =
so
TTM_PL_TT is bound non-coherently.  Since vunmap() does not flush dirty CPU
cache lines, a later nouveau_bo_validate() runs nouveau_bo_move_m2mf()
before nouveau_bo_sync_for_device(), DMA-copying the stale DRAM contents
back into VRAM and defeating the zeroing.

[Severity: Medium]
Does synchronous BAR1 mapping and immediate unmapping on every VRAM dumb
buffer add significant global lock contention and BAR1 eviction churn?

ttm_bo_vmap() and ttm_bo_vunmap() acquire the device-global
drm->ttm.io_reserve_mutex twice per allocation, serializing all BAR1 maps
and mmap faults across the GPU.  On GPUs with a 256 MiB BAR1 aperture,
nouveau_ttm_io_mem_reserve() can evict unrelated clients' active BAR1
mappings via drm_vma_node_unmap(), and ttm_bo_vunmap() immediately tears
down the BAR1 VMM entry and calls iounmap() (adding kernel TLB shootdown
overhead) right before userspace typically mmaps the dumb buffer.

[ ... ]

> @@ -824,6 +853,12 @@ nouveau_display_dumb_create(struct drm_file *file_pr=
iv, struct drm_device *dev,
>  	if (ret)
>  		return ret;
> =20
> +	ret =3D nouveau_display_dumb_clear(bo);

[Severity: High]
Does nouveau_display_dumb_clear() access BAR1 MMIO without holding a
runtime PM reference when called by in-kernel DRM clients?

Userspace ioctls acquire runtime PM in nouveau_drm_ioctl(), but in-kernel
clients such as drm_fbdev_ttm and drm_log call
drm_client_buffer_create_dumb() -> nouveau_display_dumb_create() directly
(for example from output_poll_execute() or drm_log_write_thread() after
autosuspend).  If nouveau_pmops_runtime_suspend() has already disabled the
PCI device and placed the GPU in PCI_D3cold, mapping and zeroing BAR1 here
risks PCIe errors, NVKM MMIO timeouts, and failed framebuffer setup.

Acquiring a runtime PM reference here would also need to handle
drm_kms_helper_is_poll_worker() to avoid deadlocking with runtime suspend
waiting in drm_kms_helper_poll_disable().

[Severity: Medium]
Is nouveau_display_dumb_clear() redundant for NOUVEAU_GEM_DOMAIN_GART
buffers when ram_size =3D=3D 0?

For newly allocated TTM_PL_TT BOs, ttm_bo_handle_move_mem() passes
zero_alloc =3D true to ttm_tt_create(), setting TTM_TT_FLAG_ZERO_ALLOC so
TTM already zeroes fresh and recycled pages.  Mapping and zeroing GART
buffers again wastes DRAM bandwidth, adds vmap()/vunmap() TLB shootdowns,
and risks -ENOMEM on 32-bit systems such as Tegra K1.

Skipping the clear when domain !=3D NOUVEAU_GEM_DOMAIN_VRAM (rather than
checking bo->resource->mem_type, since an evicted VRAM BO still holds
stale VRAM contents) avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216191851.2235=
5-1-wild.andre.ae@gmail.com?part=3D1
