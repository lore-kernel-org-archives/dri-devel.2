Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9397A606A327
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 00:47:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TM/QQHi9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 02F7910E182;
	Tue, 15 Dec 2026 00:47:29 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B243C10E182
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 00:47:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8842E60CF6;
 Tue, 15 Dec 2026 00:47:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16B761F01564;
 Tue, 15 Dec 2026 00:47:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797295641;
 bh=pJ+67ZoRC3ryD/SijQRWIgbYCL0nINvFgkoHBDtN6Fs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=TM/QQHi9KsWraU4XIFK2nnEN257DOrt2WkfYxeIY7LtHRz9Z57Hidi/q2nvY7To9Z
 2OOwh6FfbhjtYXkPsokBJdfmtDiPY179z+NFVzrBeSuEFmHxtgRWXciE/ZDcq0WRWS
 SRkLg9ePLnKpzFbIqj2hUrbk54hv6Bf6wJ4TwVZOGP6Asnf5T5LWj+V6TAB9fE5RMD
 3orZwR3Ru41MRcNJTJkv3yCCNVZUUkPYYOtaoyz0Gx0f0P4mbUJTvyP3ecvoY+F4gJ
 Wdb+hDt+eYp+XOpC7iX/gifbwUFHcabPFe9X0c667xpv62JXuut7gD3++SBLl6Oy9X
 rSZGPeLj8ypbw==
Message-ID: <sashiko-outbox-269724@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 6/9] drm/tyr: add BO creation and lookup helpers
To: "Alvin Sun" <alvin.sun@linux.dev>
Cc: dri-devel@lists.freedesktop.org, ojeda@kernel.org, gary@garyguo.net
In-Reply-To: <20261215-tyr-ioctls-v8-6-d37cfdea70e6@linux.dev>
References: <20261215-tyr-ioctls-v8-0-d37cfdea70e6@linux.dev>
 <20261215-tyr-ioctls-v8-6-d37cfdea70e6@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 00:47:20 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/tyr: per-BO Devres in sg_table() causes O(N^2) IRQ-off
  teardown
- [Medium] drm/tyr: DRM_PANTHOR_BO_NO_MMAP bypassable via direct
  drm_gem_mmap()
- [Medium] drm/tyr: new_object() sets map_wc on DMA-coherent devices
  without flush
- [Medium] drm/tyr: eager bo.sg_table() in new_object() pins all BOs at
  creation
- [Low] drm/tyr: commit message omits 4096-to-PAGE_SIZE fix in
  new_dummy_object()
--

commit 2db13d7cc46b88cf932285cf9c76060b9b84732e
Author: Alvin Sun <alvin.sun@linux.dev>

drm/tyr: add BO creation and lookup helpers

This commit adds new_object(), lookup_handle(), and BoData::flags() in
drivers/gpu/drm/tyr/gem.rs for the BO ioctls, and updates new_dummy_object()
to use PAGE_SIZE instead of 4096.

> diff --git a/drivers/gpu/drm/tyr/gem.rs b/drivers/gpu/drm/tyr/gem.rs
> index a1840ae810946..a4ee354cf3945 100644
> --- a/drivers/gpu/drm/tyr/gem.rs
> +++ b/drivers/gpu/drm/tyr/gem.rs

[ ... ]

> @@ -54,11 +69,49 @@ fn create_imported(_dev: &TyrDrmDevice, _size: usize)=
 -> impl PinInit<Self, Erro
>  /// Type alias for Tyr GEM buffer objects.
>  pub(crate) type Bo =3D gem::shmem::Object<BoData>;
> =20
> +/// Create a new GEM buffer object.
> +#[expect(dead_code)]
> +pub(crate) fn new_object(
> +    ddev: &TyrDrmDevice,
> +    pdev: &Device<Bound>,
> +    size: usize,
> +    flags: u32,
> +) -> Result<ARef<Bo>> {
> +    if size =3D=3D 0 {
> +        return Err(EINVAL);
> +    }
> +
> +    let aligned_size =3D size.checked_next_multiple_of(PAGE_SIZE).ok_or(=
EINVAL)?;
> +
> +    let bo =3D Bo::new(
> +        ddev,
> +        aligned_size,
> +        shmem::ObjectConfig {
> +            map_wc: true,
> +            parent_resv_obj: None,
> +        },
> +        BoCreateArgs { flags },
> +    )?;

[Severity: Medium]
Can userspace bypass DRM_PANTHOR_BO_NO_MMAP by calling mmap(2) directly on
the DRM fd?

Bo::new() calls drm_gem_shmem_init() -> drm_gem_create_mmap_offset(), which
assigns a sequential fake VMA offset regardless of flags, and handle
creation authorizes the file with drm_vma_node_allow().  Because
gem::shmem::Object::VTABLE sets mmap to drm_gem_shmem_object_mmap without
checking BoData::flags(), a process can bracket the offset and CPU-map a
NO_MMAP buffer directly.  panthor rejects DRM_PANTHOR_BO_NO_MMAP in
panthor_gem_mmap() as well as in BO_MMAP_OFFSET.

> +
> +    // The pages are zeroed through write-back mappings, leaving stale z=
ero
> +    // lines in the CPU caches; a later eviction would clobber write-com=
bine
> +    // data. sg_table() lets the DMA API clean them on non-coherent devi=
ces.
> +    bo.sg_table(pdev)?;

[Severity: Medium]
Can setting map_wc unconditionally corrupt buffers on DMA-coherent
platforms?

bo.sg_table(pdev) calls dma_map_sgtable(), which skips
arch_sync_dma_for_device() when dev_is_dma_coherent(dev) is true.  The
arm,mali-valhall-csf binding permits dma-coherent devices and probe() does
not reject them, so dirty zero cache lines from shmem page allocation are
left in the CPU caches and a later eviction can overwrite write-combine
writes with zeros.  Checking dev_is_dma_coherent() and disabling map_wc on
coherent devices (as panthor's should_map_wc() does) would avoid this.

[Severity: Medium]
Should bo.sg_table(pdev) be deferred instead of pinning every BO at
creation time?

drm_gem_shmem_get_pages_sgt_locked() synchronously allocates, zeroes, pins,
and DMA-maps all pages across aligned_size, which breaks lazy allocation
and adds O(size) stalls to BO creation.  This runs even for
DRM_PANTHOR_BO_NO_MMAP or unmapped BOs that will not be CPU-mapped, while
GPU mapping in GpuVmData::sm_step_map() already fetches sg_table() lazily.

[Severity: High]
Can calling bo.sg_table(pdev) per userspace BO cause O(N^2) IRQ-disabled
stalls on teardown?

Object::sg_table() registers a Devres node on pdev->devres_head for each
BO.  When a BO is freed, Devres::drop() -> devres_node_remove() takes
pdev->devres_lock with IRQs disabled and walks dev->devres_head in reverse:

drivers/base/devres.c:devres_node_remove() {
    ...
	guard(spinlock_irqsave)(&dev->devres_lock);
	list_for_each_entry_reverse(__node, &dev->devres_head, entry) {
		if (__node =3D=3D node) {
			list_del_init(&node->entry);
    ...
}

On fd close, drm_gem_release() destroys handles in ascending ID order
(oldest BO first, at the head of devres_head), hitting the O(N^2) worst
case.  An unprivileged render-node client that allocates many small BOs and
closes the fd can hold pdev->devres_lock with IRQs off long enough to cause
severe interrupt latency or lockups.

[ ... ]

>  /// Creates a dummy GEM object to serve as the root of a GPUVM.
>  pub(crate) fn new_dummy_object(ddev: &TyrDrmDevice) -> Result<ARef<Bo>> {
>      let bo =3D Bo::new(
>          ddev,
> -        4096,
> +        PAGE_SIZE,

[Severity: Low]
Should this change to new_dummy_object() be mentioned in the commit message
or split into a separate patch?

Because drm_gem_private_object_init() enforces PAGE_SIZE alignment with
BUG_ON(), changing 4096 to PAGE_SIZE is a functional fix for 16 KiB and
64 KiB page-size kernels rather than a cosmetic cleanup.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-tyr-ioctls=
-v8-0-d37cfdea70e6@linux.dev?part=3D6
