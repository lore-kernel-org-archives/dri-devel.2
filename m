Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54696606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 06:13:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WQJ5NRDv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B5DB710E492;
	Wed, 16 Dec 2026 06:13:08 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7A6A410E322;
 Wed, 16 Dec 2026 06:13:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0050960E18;
 Wed, 16 Dec 2026 06:13:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 903751F00936;
 Wed, 16 Dec 2026 06:13:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797401581;
 bh=EnPGXcV0p0jUV2ZhQ5HeZVp84uBILYQyED4ehydokfs=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=WQJ5NRDvT5RDEmrPf4uPmjxXbYpESBG2eXuDK/CKnVKiUZTepNldC3cI/gSrqJ1Qg
 DNNO1RNK9HlZFr8C64ZppVc7pqVA35yVd9wwsAQC2nnHaosQEMC+HRx4NnX9N5mE4v
 cyA9vNlUZcPD8Cs+f3rJoGqUxAgblUmI9T7ivpOk9RWrOqW3AIESQxklaObttpEtCI
 cuQ6iI/Tx1JDVxKPFWq3ZeZAI+8D30mIY6tz8pQc9LSwxQ8OddR9ZkyfV1x/Gfk4fV
 Xr344+5r56dAx1r+jLdsXl1sRinp+qdEx9xBZqkuNXAZnE5btVfsFp3rbrTVhdjB1I
 zSLQbsGQPMTOw==
Message-ID: <sashiko-outbox-272270@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 20/29] drm/xe: Don't DMA map tt pages after device
 unplug
To: "Matthew Brost" <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261216054429.1443990-21-matthew.brost@intel.com>
References: <20261216054429.1443990-1-matthew.brost@intel.com>
 <20261216054429.1443990-21-matthew.brost@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 06:13:01 +0000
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
- [High] drm/xe: xe_bo_move() exempts imported dma-bufs from post-unplug
  TT guard
- [Medium] drm/xe: xe_bo_move() eviction exemption permits post-remove
  TT DMA maps
--

commit d6489da56c0f0b3b426e266caf0640f1c97ef455
Author: Matthew Brost <matthew.brost@intel.com>

drm/xe: Don't DMA map tt pages after device unplug

This commit rejects non-eviction moves into XE_PL_TT in xe_bo_move() once
the DRM device is unplugged, while exempting evictions, temporary
VRAM-to-TT hops, and imported ttm_bo_type_sg BOs.

> diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> index 3602d33e24a8e..892e995b0e54c 100644
> --- a/drivers/gpu/drm/xe/xe_bo.c
> +++ b/drivers/gpu/drm/xe/xe_bo.c
> @@ -1865,6 +1865,25 @@ static int xe_bo_move(struct ttm_buffer_object *tt=
m_bo, bool evict,
>  		return 0;
>  	}
> =20
> +	/*
> +	 * Once the device is unplugged, xe_bo_pci_dev_remove_all() has dropped
> +	 * (or is about to drop, under each bo's lock) all DMA mappings. Don't
> +	 * create new ones, e.g. when an exported dma-buf moved out to system
> +	 * is migrated back to TT by begin_cpu_access(): such a mapping would
> +	 * outlive the device's IOMMU group and crash on unmap. Evictions are
> +	 * exempt: xe_bo_pci_dev_remove_all() itself evicts exported dma-bufs
> +	 * VRAM -> TT -> SYSTEM, the copy out of VRAM needs the TT mapping and
> +	 * the final TT -> SYSTEM pass drops it again. So is the temporary hop
> +	 * through TT when such an eviction goes VRAM -> SYSTEM because TT is
> +	 * over its limit, which TTM does not flag as an eviction.
> +	 */
> +	if (ttm_bo->type !=3D ttm_bo_type_sg && new_mem->mem_type =3D=3D XE_PL_=
TT &&
> +	    !evict &&
> +	    !(mem_type_is_vram(old_mem_type) &&
> +	      (new_mem->placement & TTM_PL_FLAG_TEMPORARY)) &&
> +	    drm_dev_is_unplugged(&xe->drm))
> +		return -ENODEV;

[Severity: High]
Should imported dma-bufs (ttm_bo_type_sg) also be rejected here instead of
exempted?

During xe_bo_pci_dev_remove_all(), evicting an imported dma-buf to
XE_PL_SYSTEM calls xe_bo_move_notify() -> xe_bo_trigger_rebind(), queueing
preempt_rebind_work_func() for LR VMs.  That worker runs without
drm_dev_enter() and re-validates the imported BO back into XE_PL_TT.

Because ttm_bo->type =3D=3D ttm_bo_type_sg bypasses this check, xe_bo_move()
proceeds to xe_bo_move_dmabuf() and calls dma_buf_map_sgt() on the unplugged
device.  That creates a DMA mapping outliving the PCI device's IOMMU group,
causing a NULL pointer dereference on map or in dma_buf_unmap_sgt().

[Severity: Medium]
Can the !evict exemption still allow new TT DMA mappings after
xe_bo_pci_dev_remove_all() has finished?

If an exported VRAM BO is P2P-pinned via xe_dma_buf_pin() during device
removal, ttm_resource_manager_evict_all() skips it as unevictable.  After
xe_pci_remove() finishes and devm runs xe_migrate_fini(), xe_dma_buf_unpin()
can return that BO to the VRAM LRU.

A later P2P xe_dma_buf_map() on another exported BO lacks a drm_dev_enter()
guard while the VRAM manager remains active until final drm_device release,
so VRAM pressure can evict the first BO.  xe_evict_flags() routes it to
XE_PL_TT, bypassing this guard with no removal pass left to drop the map.

That reaches xe_tt_map_sg() and xe_migrate_copy() on the removed device,
risking a NULL IOMMU group dereference or use-after-free.  Scoping the
eviction exemption to xe_bo_pci_dev_remove_all() would prevent post-removal
evictions into TT.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216054429.1443=
990-1-matthew.brost@intel.com?part=3D20
