Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AB06606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 01:27:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RCRJXV3f
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EE62110E6AA;
	Tue, 15 Dec 2026 01:27:05 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A536110E6AA
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 01:26:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2228E44916;
 Tue, 15 Dec 2026 01:26:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3B4A1F00936;
 Tue, 15 Dec 2026 01:26:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797298019;
 bh=8ieTUVw0bQk/FFKM2PWYV8I/9047oWDctdQ9jMIdavI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=RCRJXV3fL9ybWJkp8cD+uy5jmG2vsaeU86Jah+PxYPi6+Cq4uXluLcY/bXsfD+Lc7
 vAPERtRslcGrcyFt5YRsO9gusqHwxYq/vw7u1c14WRwJDTPWtb/VFcGFlpewl42Ikt
 67ni6ALBeZyIKQa5dewkAayDh3gv9SM5hAuplKRs/TC9MGue0ke3IAlsWsspSQ8d0a
 wyeOEoIOHiysB1TAT+62Uyvaf+cM5P4k5QY3tBEphuQPs86AjUpLSTMvh73HlqUZfN
 e0SmlF/3tRTO8EOB9OvNNYhrWRWADwOaFsutApQyyvGSSFAhjJf2muU86Tggfryu30
 C84iLYL6pLzoA==
Message-ID: <sashiko-outbox-269769@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 9/9] drm/tyr: add BO-related ioctls
To: "Alvin Sun" <alvin.sun@linux.dev>
Cc: dri-devel@lists.freedesktop.org, ojeda@kernel.org, gary@garyguo.net
In-Reply-To: <20261215-tyr-ioctls-v8-9-d37cfdea70e6@linux.dev>
References: <20261215-tyr-ioctls-v8-0-d37cfdea70e6@linux.dev>
 <20261215-tyr-ioctls-v8-9-d37cfdea70e6@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 01:26:58 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] drm/tyr: per-BO Devres nodes cause O(N^2) IRQ-off scans on BO
  teardown
- [Medium] drm/tyr: bo_create() accepts WB_MMAP without BO_SYNC under
  Panthor 1.5
- [Medium] drm/tyr: DRM_PANTHOR_BO_NO_MMAP can be bypassed via direct or
  PRIME mmap
- [Medium] drm/tyr: bo_create() eagerly pins and DMA-maps all BO pages
  via sg_table()
- [Medium] drm/tyr: should_map_wc() enables write-combine on
  dma-coherent devices
- [Low] drm/tyr: bo_mmap_offset() takes global vm_lock write lock
  unnecessarily
--

commit 46e2043724aeacbabf2848f3bcf9bc36bf886352
Author: Alvin Sun <alvin.sun@linux.dev>

drm/tyr: add BO-related ioctls

This commit registers and implements the PANTHOR_BO_CREATE and
PANTHOR_BO_MMAP_OFFSET ioctls in Tyr to allow userspace buffer object
allocation and CPU mmap offset queries.

> diff --git a/drivers/gpu/drm/tyr/file.rs b/drivers/gpu/drm/tyr/file.rs
> index e5a12c9a7ee72..fc2e811e332a0 100644
> --- a/drivers/gpu/drm/tyr/file.rs
> +++ b/drivers/gpu/drm/tyr/file.rs
> @@ -280,6 +280,94 @@ pub(crate) fn vm_get_state(
>              Ok(0)
>          })
>      }
> +
> +    pub(crate) fn bo_create(
> +        ddev: &TyrDrmDevice<Registered>,
> +        _reg_data: &TyrDrmRegistrationData<'_>,
> +        bocreate: &mut uapi::drm_panthor_bo_create,
> +        file: &TyrDrmFile,
> +    ) -> Result<u32> {

[ ... ]

> +        let no_mmap =3D uapi::drm_panthor_bo_flags_DRM_PANTHOR_BO_NO_MMA=
P;
> +        let wb_mmap =3D uapi::drm_panthor_bo_flags_DRM_PANTHOR_BO_WB_MMA=
P;
> +        let valid_flags =3D no_mmap | wb_mmap;

[Severity: Medium]
Should bo_create() reject DRM_PANTHOR_BO_WB_MMAP until PANTHOR_BO_SYNC and
GPU coherency are implemented?

Tyr advertises Panthor version 1.5 in TyrDrmDriver::INFO, whereas
DRM_PANTHOR_BO_WB_MMAP was introduced in Panthor 1.7 alongside
DRM_IOCTL_PANTHOR_BO_SYNC.  Because GpuInfo::new() hardcodes
selected_coherency to DRM_PANTHOR_GPU_COHERENCY_NONE and Tyr does not
register PANTHOR_BO_SYNC, userspace on 32-bit ARM (or any client relying on
BO_SYNC) has no way to clean or invalidate CPU caches for a write-back
mapped BO against GPU DMA, leading to stale reads and lost writes.

[ ... ]

> +        let bo =3D file.inner_with(|pfile| {
> +            crate::gem::new_object(ddev, pfile.reg.pdev.as_ref(), size, =
bocreate.flags)
> +        })?;

[Severity: Medium]
Should bo_create() avoid eagerly pinning and DMA-mapping all backing pages
via gem::new_object() -> bo.sg_table(pdev)?

Object::sg_table() calls drm_gem_shmem_get_pages_sgt(), which synchronously
allocates all shmem pages, marks them unevictable, and DMA-maps the entire
buffer for the BO's lifetime, even if the buffer is never mapped to the CPU
or GPU or uses DRM_PANTHOR_BO_NO_MMAP.  This adds O(size) latency to
PANTHOR_BO_CREATE, prevents demand paging and reclaim, and lets an
unprivileged render-node client exhaust physical RAM or DMA/IOMMU mappings
through BO creation alone.

[Severity: High]
Can attaching a per-BO Devres node to pdev->devres_head via
bo.sg_table(pdev) cause O(N^2) IRQ-off lock contention when a client frees
many BOs?

Object::sg_table() wraps the sg_table in Devres::new(dev, ...), appending a
node to the parent platform device's devres_head for every userspace BO.
When a DRM fd closes, drm_gem_release() destroys handles in ascending order
via idr_for_each(), and each BO's Devres::drop() calls devres_node_remove(),
which walks dev->devres_head in reverse under
spin_lock_irqsave(&dev->devres_lock).

An unprivileged render-node client that allocates many small BOs and closes
the fd forces O(N^2) list traversal with local IRQs disabled, risking soft
or hard lockups and stalling concurrent GPU clients.

[ ... ]

> +    pub(crate) fn bo_mmap_offset(
> +        ddev: &TyrDrmDevice<Registered>,
> +        _reg_data: &TyrDrmRegistrationData<'_>,
> +        bommap: &mut uapi::drm_panthor_bo_mmap_offset,
> +        file: &TyrDrmFile,
> +    ) -> Result<u32> {

[ ... ]

> +        if bo.flags() & uapi::drm_panthor_bo_flags_DRM_PANTHOR_BO_NO_MMA=
P !=3D 0 {
> +            dev_dbg!(ddev.as_ref(), "BO mmap offset on NO_MMAP object\n"=
);
> +            return Err(EPERM);
> +        }

[Severity: Medium]
Can userspace bypass the DRM_PANTHOR_BO_NO_MMAP check here by exporting the
BO via PRIME and calling mmap() on the dma-buf fd?

drm_gem_shmem_init() unconditionally allocates a VMA offset for every shmem
BO, and shmem::Object::VTABLE.mmap invokes drm_gem_shmem_object_mmap()
directly without checking BoData::flags (unlike panthor_gem_mmap()).
Because bo_mmap_offset() is the only place enforcing DRM_PANTHOR_BO_NO_MMAP,
drm_gem_prime_mmap() -> obj->funcs->mmap() succeeds on NO_MMAP buffers, and
direct DRM fd mmap() is also authorized via drm_vma_node_allow() during
handle creation.

> +        bommap.offset =3D bo.create_mmap_offset().inspect_err(|_| {
> +            dev_err!(
> +                ddev.as_ref(),
> +                "Failed to create mmap offset for handle {}\n",
> +                bommap.handle
> +            );
> +        })?;

[Severity: Low]
Does calling bo.create_mmap_offset() here unnecessarily acquire the
device-global write_lock(&mgr->vm_lock) on every PANTHOR_BO_MMAP_OFFSET
ioctl?

drm_gem_shmem_init() already allocates obj->vma_node when the BO is created
or imported, so drm_vma_offset_add() takes write_lock(&mgr->vm_lock) only to
see the node is allocated and unlock.  Reading the pre-allocated offset
directly (as panthor_ioctl_bo_mmap_offset() does via
drm_vma_node_offset_addr()) avoids serializing concurrent mmap and BO
lifecycle operations across clients.

> diff --git a/drivers/gpu/drm/tyr/gem.rs b/drivers/gpu/drm/tyr/gem.rs
> index 211b088be1273..d313294f991e9 100644
> --- a/drivers/gpu/drm/tyr/gem.rs
> +++ b/drivers/gpu/drm/tyr/gem.rs

[ ... ]

> @@ -76,7 +75,6 @@ pub(crate) fn should_map_wc(flags: u32) -> bool {
>  }
> =20
>  /// Create a new GEM buffer object.
> -#[expect(dead_code)]
>  pub(crate) fn new_object(
>      ddev: &TyrDrmDevice,
>      pdev: &Device<Bound>,

[Severity: Medium]
Can should_map_wc() silently corrupt BO data on dma-coherent devices by
enabling write-combine mappings when the DMA API skips cache cleaning?

The arm,mali-valhall-csf DT binding allows dma-coherent nodes, and Tyr binds
to that compatible without rejecting them.  On a dma-coherent device,
bo.sg_table(pdev) -> dma_map_sgtable() skips arch_sync_dma_for_device(),
leaving dirty zero cache lines from shmem page allocation in the CPU caches;
when userspace later writes through the write-combine mapping, eviction of
those stale zero lines overwrites the buffer in RAM.

Disabling write-combine when the device is DMA-coherent (as panthor's
should_map_wc() does) or rejecting dma-coherent devices at probe would avoid
this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-tyr-ioctls=
-v8-0-d37cfdea70e6@linux.dev?part=3D9
