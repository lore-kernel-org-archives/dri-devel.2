Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F0A4606A335
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:32:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YuiZXz9b
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 920E9112DE7;
	Fri, 11 Dec 2026 07:32:22 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A0556112826;
 Fri, 11 Dec 2026 07:32:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9CEB4611E0;
 Fri, 11 Dec 2026 07:32:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 380231F0092B;
 Fri, 11 Dec 2026 07:32:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796974335;
 bh=7i2d9xrcph1nwXcL8VYR0dGcxpYS1yp5llVqLU8Meqg=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=YuiZXz9bw8xnbab94gYY2Qlx531V92jsBgeWM2I8181PtfVd8U6iSZv0x8wZ+HI/M
 dvKyqnEdbBh8VJ/rJluomVmXWDAj5byjNVRgk5T6LRteQPcx90ic0LIuxhUWnCF0zf
 HnNOLPK9LOViIobwmgOIEtjIEiPPz2O/X3/4/Wy/FqboY2GKSEVo8o7gLB7F+a5u4V
 l/zRbH2uRLnUWgC6FyDVZl/vg1Mgmuv21p+vTUcUUv9rij/XwuTRZIi2e1SAeOXJpL
 kWHNllKbIQLuR1H54XaAJFY2r0CtW3zcBowA16QBcw7gwezNmB5o9u/W0iRP0rAMc8
 kyYcIumDZ9dyw==
Message-ID: <sashiko-outbox-262788@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 20/29] drm/xe: Don't DMA map tt pages after device
 unplug
To: "Matthew Brost" <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261211065042.961733-21-matthew.brost@intel.com>
References: <20261211065042.961733-1-matthew.brost@intel.com>
 <20261211065042.961733-21-matthew.brost@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 07:32:14 +0000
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
- [High] drm/xe: xe_bo_move() exempts imported dma-bufs from post-unplug
  TT check
- [Medium] drm/xe: xe_bo_move() eviction exemption permits post-remove
  TT DMA mappings
--

commit 1443f1d9fd093f74eb4a823d3852cafca17fd184
Author: Matthew Brost <matthew.brost@intel.com>

drm/xe: Don't DMA map tt pages after device unplug

This commit rejects non-eviction moves to XE_PL_TT in xe_bo_move() once the
DRM device is unplugged, while exempting imported sg BOs, evictions, and
temporary VRAM-to-TT hops.

> diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> index 0a8352eb098a9..2505d40cdd4cf 100644
> --- a/drivers/gpu/drm/xe/xe_bo.c
> +++ b/drivers/gpu/drm/xe/xe_bo.c
> @@ -1840,6 +1840,25 @@ static int xe_bo_move(struct ttm_buffer_object *tt=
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
Why does this check exempt ttm_bo_type_sg BOs?

Imported dma-bufs bypass this guard and enter xe_bo_move_dmabuf(), which
calls dma_buf_map_sgt() on the unplugged PCI device when moving to XE_PL_TT
without checking drm_dev_is_unplugged().

During xe_bo_pci_dev_remove_all(), evicting an imported dma-buf bound to a
long-running VM triggers xe_bo_trigger_rebind() and schedules
preempt_rebind_work_func().  That worker runs without drm_dev_enter() and
validates the BO back into XE_PL_TT.

That re-establishes a DMA mapping after unplug and causes a NULL pointer
dereference once the PCI device leaves its IOMMU group, either on map or on
unmap in xe_ttm_bo_delete_mem_notify().  Imported BOs never need to move to
XE_PL_TT after unplug, so dropping ttm_bo->type !=3D ttm_bo_type_sg fixes t=
his.

[Severity: Medium]
Can evictions still reach xe_bo_move() after xe_bo_pci_dev_remove_all() has
finished?

If an exported VRAM dma-buf (BO1) is pinned by a P2P importer across
xe_pci_remove(), xe_bo_pci_dev_remove_all() skips it while devm teardown ru=
ns
xe_migrate_fini().  Because exported dma-bufs keep xe->drm alive, the VRAM
and TT resource managers stay marked used.

If the importer later unpins BO1 (returning it to the VRAM LRU) and another
P2P dma-buf triggers VRAM eviction via xe_dma_buf_map() or xe_dma_buf_pin()
(neither guards with drm_dev_enter()), xe_evict_flags() directs BO1 to
XE_PL_TT and the !evict exemption lets xe_bo_move() proceed.

That calls xe_tt_map_sg() on the removed PCI device with no later removal
pass to unmap it, and then calls xe_migrate_copy() after xe_migrate_fini()
has already torn down the migration context, causing a use-after-free or
kernel oops.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211065042.9617=
33-1-matthew.brost@intel.com?part=3D20
