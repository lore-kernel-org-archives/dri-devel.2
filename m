Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9D04606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 14:00:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oVr2yJV6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5756910E9DF;
	Tue, 22 Dec 2026 14:00:35 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DD45510E9DF
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 14:00:28 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A885042D5E;
 Tue, 22 Dec 2026 14:00:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A1B81F000DB;
 Tue, 22 Dec 2026 14:00:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797948028;
 bh=lx6QXn1Y1i4exJ9btMcBLmlUBRHhzMc4MeS+QUtkBBc=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=oVr2yJV6UrtGK1xSnGPSE7uXIYtm8TdcTE2TomYEnX5q4tB8L+qkp32e+ZJ5MfMEw
 83MSqDl1KBU0dqbum+L1X3XUFIxa6BdYHudLCZ1RIav3W9xDYlE3S0TGCxGe4sI9NQ
 a7XEPUBGMfVNuMOH7UvUekI2+PPjx7uqiOhcejCo+WpkNWOZsm6gjprbdyAMQ2+WBR
 g1Ht07jLXFTgzQRJLMJL31XwvBzjnq0PpTg3XTir3XxOG3BN/5/zNktvIAsS1zWpdI
 sLtMfP9X+ef2eyyrsQuTTnadTgLeq65ylAT3S8D5LEwLo/UPlQNIE2Xmz42MqwqztP
 dP1gAZ4h5ygmw==
Message-ID: <sashiko-outbox-284437@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 06/08] accel: rocket: Keep GEM buffer pages below 4
 GiB on 32-bit NPU SoCs
To: "Midgy BALON" <midgy971@gmail.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261222134433.120031-7-midgy971@gmail.com>
References: <20261222134433.120031-1-midgy971@gmail.com>
 <20261222134433.120031-7-midgy971@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 14:00:28 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] accel/rocket: totalram_pages() check misses RAM above 4 GiB
  with MMIO holes
- [Low] accel/rocket: rocket_gem_bo_free() accesses private bo->mm.mm
  field
- [Low] accel/rocket: commit message contradicts diff and keeps v11
  changelog text
--

commit 410c881b46fca3ebb9fba856eb8d54803f3adc98
Author: Midgy BALON <midgy971@gmail.com>

accel: rocket: Keep GEM buffer pages below 4 GiB on 32-bit NPU SoCs

This commit constrains GEM shmem page allocations to low memory on SoCs
with a 32-bit NPU AXI master and routes rocket_ioctl_create_bo() error
cleanup through rocket_gem_bo_free().

> Fixes (v11, Sidong Yang review): the create_bo error path put the VM and
> NULLed bo->vm before drm_gem_object_put(), whose release path
> (rocket_gem_bo_free) then dereferenced the NULL vm (oops, and the task di=
ed
> with reset_lock held).  All error labels now funnel to a single err path
> that
> only calls drm_gem_object_put(); rocket_gem_bo_free() skips the unmap when
> the
> map never happened (bo->size is set only after a successful map) and the
> drm_mm removal when the node was never inserted.  Also fixes the hunk
> header
> off-by-one (wrapped drmm_kzalloc line) that made the patch corrupt for git
> am.

[Severity: Low]
Should this revision changelog paragraph be moved below the --- line and
trimmed?  The parent commit's err path calls drm_gem_shmem_object_free()
rather than drm_gem_object_put(), so it never triggered a NULL vm
dereference in rocket_gem_bo_free(), and this patch does not touch
drmm_kzalloc.

> diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/roc=
ket_gem.c
> index 995807250a54e..33142687cb18a 100644
> --- a/drivers/accel/rocket/rocket_gem.c
> +++ b/drivers/accel/rocket/rocket_gem.c

[ ... ]

> @@ -20,18 +23,33 @@ static void rocket_gem_bo_free(struct drm_gem_object =
*obj)

[ ... ]

> -	mutex_lock(&vm->lock);
> -	drm_mm_remove_node(&bo->mm);
> -	mutex_unlock(&vm->lock);
> +		if (bo->mm.mm) {
> +			mutex_lock(&vm->lock);
> +			drm_mm_remove_node(&bo->mm);
> +			mutex_unlock(&vm->lock);
> +		}

[Severity: Low]
Can this use drm_mm_node_allocated(&bo->mm) instead of checking bo->mm.mm
directly?  struct drm_mm_node marks mm as private, and
drm_mm_remove_node() clears DRM_MM_NODE_ALLOCATED_BIT without clearing
node->mm.

[ ... ]

> @@ -91,12 +109,44 @@ int rocket_ioctl_create_bo(struct drm_device *dev, v=
oid *data, struct drm_file *

[ ... ]

> +	if (rdev->soc_data->dma_bits <=3D 32 &&
> +	    totalram_pages() > (1ULL << (32 - PAGE_SHIFT))) {
> +		struct address_space *mapping =3D shmem_obj->base.filp->f_mapping;
> +		gfp_t mask =3D mapping_gfp_mask(mapping);
> +
> +		if (IS_ENABLED(CONFIG_ZONE_DMA32))
> +			mask =3D (mask & ~(__GFP_DMA | __GFP_DMA32 | __GFP_HIGHMEM)) | GFP_DM=
A32;
> +		else if (IS_ENABLED(CONFIG_ZONE_DMA))
> +			mask =3D (mask & ~(__GFP_DMA | __GFP_DMA32 | __GFP_HIGHMEM)) | GFP_DM=
A;
> +		else {
> +			/* No low-memory zone, but RAM can exceed 4 GiB. */
> +			drm_gem_object_put(&shmem_obj->base);
> +			return -ENOMEM;
> +		}
> +
> +		mapping_set_gfp_mask(mapping, mask);
> +	}

[Severity: High]
Can this totalram_pages() check miss physical RAM located above 4 GiB?

totalram_pages() counts usable buddy-allocator pages rather than the
highest physical address.  On a 4 GiB RK3568 board, peripheral and PCIe
MMIO windows occupy 0xf0000000..0xffffffff, pushing upper DRAM above
4 GiB while totalram_pages() remains below 1ULL << (32 - PAGE_SHIFT).

When the check is bypassed, drm_gem_shmem_get_pages_sgt() can allocate
pages above 4 GiB.  iommu_map_sg() maps sg_phys(sg) directly into the
IOMMU, bypassing SWIOTLB, so the 32-bit NPU AXI master truncates the
address and causes DMA errors, a wedged NPU, or low-RAM aliasing.

Checking dma_addressing_limited(dev->dev) instead would compare the
device DMA mask set in rocket_device_init() against max_pfn directly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222134433.1200=
31-1-midgy971@gmail.com?part=3D6
