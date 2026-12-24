Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DBDE606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 01:51:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fWkjj8V9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2F79110EB3C;
	Thu, 24 Dec 2026 01:51:21 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 822B510EB3C
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 01:51:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id CECB2605EF;
 Thu, 24 Dec 2026 01:51:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50D451F000D9;
 Thu, 24 Dec 2026 01:51:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798077074;
 bh=3snRYxj7kHjcS0j2Cv0zLlY1SYMsxjG29DZm+0KuPnE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=fWkjj8V9tnpNWfJiyuFQHF4uQV1atWk0SgdCq1cp5qtYH5GFflmqDaW8mQjp0HEW6
 ySJJ9roXEenNoh5aoYh2RqVQNdiZojt9jrWPItE5YeKmY7G8824xpwhtYmHUdNbPwr
 UnSzJnWBhIfb9ND4jOwp3V4aDchtaN/GZjwbA0JMqMfJHw2k6C5QqppEQW4oLwBgqU
 NgFOWdRbM1VMmcoCNGGh7DcKReCbK+qsUN288PfvYgy/b+zjLaNIVK8XwDg2kV2xdq
 PeihrQfPcd9xksUfLDckxqrtm6d8B+bmDiEAIuq7wKTiJJUQw1LQjixC99oRgwdN7h
 GQ1FojdLQyMoA==
Message-ID: <sashiko-outbox-286740@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/3] drm/virtio: Hold reservation lock in vram_mmap
To: "Dorinda Bassey" <dbassey@redhat.com>, dri-devel@lists.freedesktop.org
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>,
 "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261224013529.3536069-2-dbassey@redhat.com>
References: <20261224013529.3536069-1-dbassey@redhat.com>
 <20261224013529.3536069-2-dbassey@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 01:51:13 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/virtio: virtio_gpu_vram_mmap() propagates EINTR to
  mmap(2) on signals
- [Medium] drm/virtio: stale STATE_ERR in virtio_gpu_vram_map_deferred()
  breaks mmap retry
- [Medium] drm/virtio: holding obj->resv across map_lock and wait_event
  stalls submissions
--

commit 2d3209679c4ca059544c2ac078c1b651e9245a87
Author: Dorinda Bassey <dbassey@redhat.com>

drm/virtio: Hold reservation lock in vram_mmap

This commit acquires the GEM object's dma_resv lock across the deferred
mapping and io_remap_pfn_range() sequence in virtio_gpu_vram_mmap() to
serialize against concurrent vram_node modifications.

> diff --git a/drivers/gpu/drm/virtio/virtgpu_vram.c b/drivers/gpu/drm/virt=
io/virtgpu_vram.c
> index 20bba087e8f5f..8b9674eac027e 100644
> --- a/drivers/gpu/drm/virtio/virtgpu_vram.c
> +++ b/drivers/gpu/drm/virtio/virtgpu_vram.c
> @@ -45,14 +45,20 @@ static int virtio_gpu_vram_mmap(struct drm_gem_object=
 *obj,
>  	if (!(bo->blob_flags & VIRTGPU_BLOB_FLAG_USE_MAPPABLE))
>  		return -EINVAL;
> =20
> +	ret =3D dma_resv_lock_interruptible(obj->resv, NULL);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Can dma_resv_lock_interruptible() leak -EINTR back to mmap(2) on a
non-fatal signal?

ww_mutex_lock_interruptible() returns -EINTR rather than -ERESTARTSYS
when a signal is pending, and drm_gem_mmap_obj() propagates that return
value unchanged to userspace, bypassing SA_RESTART.  Core mmap uses
mmap_write_lock_killable() and helpers like drm_gem_shmem_mmap() use
dma_resv_lock() so non-fatal signals do not cause spurious mmap(2)
failures, and virtio_gpu_vram_mmap() sleeps uninterruptibly in
wait_event() immediately afterward anyway.  Using dma_resv_lock() (or
converting -EINTR to -ERESTARTSYS) would avoid spurious EINTR errors
from mmap(2).

> =20
>  	virtio_gpu_vram_map_deferred(vram);
> =20
>  	if (vram->map_state =3D=3D STATE_INITIALIZING)
>  		virtio_gpu_notify(vgdev);
> =20
>  	wait_event(vgdev->resp_wq, vram->map_state !=3D STATE_INITIALIZING);
> -	if (vram->map_state !=3D STATE_OK)
> +	if (vram->map_state !=3D STATE_OK) {
> +		dma_resv_unlock(obj->resv);
>  		return -EINVAL;
> +	}

[Severity: Medium]
Can a transient mapping failure leave vram->map_state stuck at STATE_ERR
on subsequent mmap() retries?

In commit "drm/virtio: Fix silent error in vram_map_deferred()",
virtio_gpu_vram_map_deferred() sets STATE_ERR on error without resetting
map_state to STATE_INITIALIZING before a retry:

drivers/gpu/drm/virtio/virtgpu_vram.c:virtio_gpu_vram_map_deferred() {
    ...
	if (!drm_mm_node_allocated(&vram->vram_node)) {
		ret =3D virtio_gpu_vram_map(&vram->base);
		if (ret)
			vram->map_state =3D STATE_ERR;
	}
    ...
}

After a transient error such as -ENOSPC leaves vram_node unallocated, a
later mmap() retry succeeds in virtio_gpu_vram_map(), allocating
vram_node and queuing VIRTIO_GPU_CMD_RESOURCE_MAP_BLOB, while map_state
stays STATE_ERR.  virtio_gpu_vram_mmap() then skips virtio_gpu_notify()
and wait_event() and returns -EINVAL; further mmap() calls see vram_node
already allocated and keep failing with -EINVAL, leaving the BAR slot
and queued command's GEM reference stuck until an unrelated command
kicks ctrlq.  Resetting vram->map_state to STATE_INITIALIZING before
calling virtio_gpu_vram_map() would fix the retry path.

[ ... ]

>  	ret =3D io_remap_pfn_range(vma, vma->vm_start,
>  				 (vram->vram_node.start >> PAGE_SHIFT) + vma->vm_pgoff,
>  				 vm_size, vma->vm_page_prot);
> +
> +	dma_resv_unlock(obj->resv);
>  	return ret;
>  }

[Severity: Medium]
Does holding obj->resv across virtio_gpu_vram_map_deferred(),
wait_event(), and io_remap_pfn_range() create cross-BO contention and
stall command submission?

Even when a VRAM BO is already mapped, every partial mmap() holds
obj->resv while unconditionally taking the global map_lock inside
virtio_gpu_vram_map_deferred().  If an unrelated BO is sleeping under
map_lock (for example waiting for virtqueue space in
virtio_gpu_queue_ctrl_sgs()), this BO holds obj->resv while blocked on
map_lock, stalling virtio_gpu_execbuffer_ioctl() and transfer ioctls
referencing it.

Holding obj->resv across the host round-trip in wait_event() and
io_remap_pfn_range() also blocks concurrent submissions on that BO, and
blocking on obj->resv under write mmap_lock stalls sibling threads' page
faults and mmap/munmap calls whenever obj->resv is held across long
waits such as dma_resv_wait_timeout() in virtgpu_dma_buf_import_sgt().
Checking whether vram_node is already mapped before taking map_lock (or
dropping map_lock once obj->resv serializes per-BO mapping) would avoid
cross-BO convoying on already-mapped BOs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224013529.3536=
069-1-dbassey@redhat.com?part=3D2
