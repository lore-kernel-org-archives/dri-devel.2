Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1842F606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 15:18:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d8uv8hfH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7DAE810F715;
	Mon, 21 Dec 2026 15:18:38 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9FEC310F718
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 15:18:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3EE4D40869;
 Mon, 21 Dec 2026 15:18:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E77201F000D9;
 Mon, 21 Dec 2026 15:18:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797866311;
 bh=waPCKJMl3N+yZ7ZSglQC/tDQqsWU3gcWBnPz4ZIPGSw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=d8uv8hfHCmx03ioreGheq5B8lX0kBbBjAh6WUXnpTjGMyKY06jeMOBvOSYUHeie6U
 BWP1DcO1t8+t5hAkO3S/qMbo/h5iKj+faIQWH7YRO8/VP00wBC70hYximi7ZoK6SI/
 0q/6nM3Gk3yOiYtZDLvxLiXpsvyacG5Ezcb2EyaogwSuaxcmwV77hsGNYDPySWM8v3
 yI80r/rckTaHA4bNwA4r4TCDm3f3k08UaxZ5JQVpgpmrUV7RhT098wmkJRAQLRsCpl
 jrbLuEsG0d2itkUUBhKFJ8aZhaluzLmhA+Y7eT9tDY0lcq34BUyeivz0gvKR1GvbTt
 COWaLZRoQfXxA==
Message-ID: <sashiko-outbox-281877@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/virtio: Add DMEM cgroup support
To: "Dorinda Bassey" <dbassey@redhat.com>, dri-devel@lists.freedesktop.org
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>,
 "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261221150245.3362462-2-dbassey@redhat.com>
References: <20261221150245.3362462-1-dbassey@redhat.com>
 <20261221150245.3362462-2-dbassey@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 15:18:30 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Critical] drm/virtio: virtio_gpu_vram_evict() frees BAR range with
  live mappings
- [Critical] drm/virtio: evict/map_cb race corrupts map_state to map
  stale VRAM GPA
- [High] drm/virtio: virtio_gpu_dmem_reclaim() ignores target cgroup
  pool
- [High] drm/virtio: ignored map error hangs virtio_gpu_vram_mmap()
  permanently
- [High] drm/virtio: virtio_gpu_vram_evict() frees vram_node before host
  unmap
- [Medium] drm/virtio: virtio_gpu_vram_map() returns -EAGAIN on retry
  exhaustion
- [Medium] drm/virtio: virtio_gpu_vram_evict() blocks 10 jiffies per
  active buffer
- [Medium] drm/virtio: global map_lock held across dmem reclaim
  serializes mmaps
--

commit 6f5581ae3d103fced3876cf4aa34e175f64422cf
Author: Dorinda Bassey <dbassey@redhat.com>

drm/virtio: Add DMEM cgroup support

This commit registers the virtio-gpu host-visible VRAM region with the
DMEM cgroup controller, charges and uncharges VRAM allocations on map
and free, and adds a reclaim callback using drm_gem_lru_scan() to evict
buffers when a cgroup hits its dmem.max limit.

> diff --git a/drivers/gpu/drm/virtio/virtgpu_vram.c b/drivers/gpu/drm/virt=
io/virtgpu_vram.c
> index 3067c7ea5b680..14c9dd503daa4 100644
> --- a/drivers/gpu/drm/virtio/virtgpu_vram.c
> +++ b/drivers/gpu/drm/virtio/virtgpu_vram.c

[ ... ]

> @@ -161,6 +167,66 @@ bool virtio_gpu_is_vram(struct virtio_gpu_object *bo)
>  	return bo->base.base.funcs =3D=3D &virtio_gpu_vram_funcs;
>  }
> =20
> +static bool virtio_gpu_vram_evict(struct drm_gem_object *obj)
> +{
> +	struct virtio_gpu_object *bo =3D gem_to_virtio_gpu_obj(obj);
> +	struct virtio_gpu_object_vram *vram =3D to_virtio_gpu_vram(bo);
> +	struct virtio_gpu_device *vgdev =3D obj->dev->dev_private;
> +
> +	if (dma_resv_wait_timeout(obj->resv, DMA_RESV_USAGE_BOOKKEEP,
> +				   false, 10) <=3D 0)
> +		return false;

[Severity: Medium]
Can this 10-jiffy wait stall reclaim on every busy buffer in vram_lru?

vram_lru is only appended to in virtio_gpu_vram_map() and never bumped on
submission or mmap, so long-lived active buffers remain at the head of
the list.  Because virtio_gpu_dmem_reclaim() does not run a non-blocking
idle-first pass before waiting, each scan sleeps uninterruptibly for up
to 10 jiffies per active buffer before reaching idle ones, and
set_resource_max() retries -ENOSPC up to 16 times under dmemcg_srcu.

> +
> +	spin_lock(&vgdev->host_visible_lock);
> +	if (!drm_mm_node_allocated(&vram->vram_node)) {
> +		spin_unlock(&vgdev->host_visible_lock);
> +		return false;
> +	}
> +	spin_unlock(&vgdev->host_visible_lock);
> +
> +	virtio_gpu_cmd_unmap(vgdev, bo);
> +
> +	spin_lock(&vgdev->host_visible_lock);
> +	drm_mm_remove_node(&vram->vram_node);
> +	vram->map_state =3D STATE_INITIALIZING;
> +	spin_unlock(&vgdev->host_visible_lock);

[Severity: Critical]
Does removing vram->vram_node here recycle the BAR range while userspace
still holds live CPU mappings to it?

virtio_gpu_vram_mmap() installs direct PFNMAP PTEs via
io_remap_pfn_range(), and virtio_gpu_vram_vm_ops has no .fault handler
or active-mapping tracking.  Evicting a mapped buffer returns its guest
physical range to vgdev->host_visible_mm while the original process
retains live read/write PTEs, allowing cross-user or cross-cgroup access
to another process's VRAM buffer once the range is reused.

virtio_gpu_vram_map_dma_buf() has a similar problem: it maps
vram->vram_node.start with dma_map_resource() without pinning the object
out of vram_lru or checking drm_mm_node_allocated(&vram->vram_node), so
eviction can recycle the range under active peer DMA or leave later
DMA-BUF mappings using the stale address.

[Severity: High]
Should drm_mm_remove_node() wait for the host to finish unmapping
vram->vram_node before returning it to host_visible_mm?

virtio_gpu_cmd_unmap() only enqueues VIRTIO_GPU_CMD_RESOURCE_UNMAP_BLOB
without calling virtio_gpu_notify() or waiting for completion.  When
reclaim runs from set_resource_max(), the unmap command is left
un-notified in ctrlq while the guest has already released the aperture
range; even once ctrlq is kicked, another virtio_gpu_vram_map() can
reallocate the same SHM offset and issue MAP_BLOB before the host has
processed the unmap.

[ ... ]

> +static int virtio_gpu_dmem_reclaim(struct dmem_cgroup_pool_state *pool,
> +				   u64 target_bytes, void *priv)
> +{
> +	struct virtio_gpu_device *vgdev =3D priv;
> +	unsigned long nr_pages =3D DIV_ROUND_UP(target_bytes, PAGE_SIZE);
> +	unsigned int nr_to_scan =3D min_t(unsigned long, nr_pages, UINT_MAX);
> +	unsigned long remaining =3D 0;
> +	unsigned long freed;
> +	int idx;
> +
> +	if (!drm_dev_enter(vgdev->ddev, &idx))
> +		return -ENODEV;
> +
> +	freed =3D drm_gem_lru_scan(vgdev->ddev, &vgdev->vram_lru,
> +				 nr_to_scan, &remaining,
> +				 virtio_gpu_vram_evict);
> +
> +	drm_dev_exit(idx);
> +
> +	return freed ? 0 : -ENOSPC;
> +}

[Severity: High]
Should virtio_gpu_dmem_reclaim() filter eviction to the target pool
instead of evicting globally?

The pool parameter is unused and virtio_gpu_vram_evict() never checks
dmem_cgroup_state_evict_valuable(), so hitting or lowering dmem.max in
one cgroup evicts buffers charged to unrelated cgroups and ignores
dmem.min/dmem.low protection.  Because returning 0 signals progress to
set_resource_max(), which only decrements retries on -ENOSPC, evicting
other cgroups' buffers causes set_resource_max() to loop until every
evictable VRAM buffer on the device is drained.

[ ... ]

> @@ -168,17 +234,43 @@ static int virtio_gpu_vram_map(struct virtio_gpu_ob=
ject *bo)
>  	struct virtio_gpu_object_array *objs;
>  	struct virtio_gpu_device *vgdev =3D bo->base.base.dev->dev_private;
>  	struct virtio_gpu_object_vram *vram =3D to_virtio_gpu_vram(bo);
> +	struct dmem_cgroup_pool_state *pool =3D NULL;
> =20
>  	if (!vgdev->has_host_visible)
>  		return -EINVAL;
> =20
> +	if (vgdev->cg_region) {
> +		struct dmem_cgroup_pool_state *limit =3D NULL;
> +		unsigned int retries =3D 16;
> +
> +		do {
> +			ret =3D dmem_cgroup_try_charge(vgdev->cg_region,
> +						     bo->base.base.size,
> +						     &pool, &limit);
> +			if (ret !=3D -EAGAIN || !retries--)
> +				break;
> +
> +			ret =3D virtio_gpu_dmem_reclaim(limit,
> +						     bo->base.base.size,
> +						     vgdev);
> +			dmem_cgroup_pool_state_put(limit);
> +			limit =3D NULL;
> +		} while (!ret);

[Severity: Medium]
Won't running this reclaim loop inside virtio_gpu_vram_map() serialize
all VRAM mmaps behind the module-global map_lock?

virtio_gpu_vram_mmap() unconditionally calls virtio_gpu_vram_map_deferred(),
which takes map_lock before checking drm_mm_node_allocated() and holds it
across virtio_gpu_vram_map().  When one cgroup hits dmem.max during a
deferred or post-eviction mmap, unrelated processes across all cgroups
and virtio-gpu devices block on map_lock even for already-mapped buffers.

> +
> +		if (limit)
> +			dmem_cgroup_pool_state_put(limit);
> +		if (ret)
> +			return ret;
> +		vram->cgroup_pool =3D pool;
> +	}

[Severity: Medium]
Should -EAGAIN be translated to -ENOSPC when retries are exhausted?

If all 16 reclaim attempts return 0 and the final dmem_cgroup_try_charge()
still fails with -EAGAIN, this returns -EAGAIN to userspace from
DRM_IOCTL_VIRTGPU_RESOURCE_CREATE_BLOB instead of -ENOSPC as described in
the commit message.  Userspace wrappers such as libdrm's drmIoctl() loop
on EAGAIN and will spin retrying the allocation.

[Severity: High]
Can a charge failure here hang virtio_gpu_vram_mmap() permanently?

virtio_gpu_vram_map_deferred() discards the error from
virtio_gpu_vram_map(), and virtio_gpu_vram_mmap() then waits
uninterruptibly in wait_event(vgdev->resp_wq, vram->map_state !=3D
STATE_INITIALIZING) while holding mm->mmap_lock and obj->resv.  Because
virtio_gpu_vram_evict() resets map_state to STATE_INITIALIZING, a
subsequent mmap() of an evicted or deferred buffer that fails the cgroup
charge never queues MAP_BLOB and blocks forever.

[ ... ]

> @@ -196,12 +288,19 @@ static int virtio_gpu_vram_map(struct virtio_gpu_ob=
ject *bo)
>  		goto err_remove_node;
>  	}
> =20
> +	drm_gem_lru_move_tail(&vgdev->vram_lru, &bo->base.base);
> +
>  	return 0;

[Severity: Critical]
Can putting the BO on vram_lru before MAP_BLOB completes race with
virtio_gpu_cmd_resource_map_cb() and map a freed BAR address?

virtio_gpu_cmd_map() attaches no dma_resv fence and does not kick ctrlq,
so virtio_gpu_vram_evict() can remove vram->vram_node while MAP_BLOB is
still in flight.  drm_mm_remove_node() leaves vram_node.start and .size
intact, and virtio_gpu_cmd_resource_map_cb() unconditionally sets
map_state =3D STATE_OK:

CPU0                              CPU1
virtio_gpu_vram_map()
  virtio_gpu_cmd_map()
  drm_gem_lru_move_tail(...)
                                  virtio_gpu_vram_evict()
                                    virtio_gpu_cmd_unmap()
                                    drm_mm_remove_node(&vram->vram_node)
                                    vram->map_state =3D STATE_INITIALIZING
                                  virtio_gpu_cmd_resource_map_cb()
                                    vram->map_state =3D STATE_OK
virtio_gpu_vram_mmap()
  virtio_gpu_vram_map_deferred()
    /* remap fails, ignored */
  if (vram->map_state !=3D STATE_OK)  /* sees stale STATE_OK */
  io_remap_pfn_range(...,
    vram->vram_node.start, ...)   <-- maps freed/reused BAR GPA

If host_visible_mm has reassigned that range, userspace gets direct
read/write access to another user's VRAM buffer.  Even when deferred
remap succeeds, virtio_gpu_vram_map() does not reset map_state to
STATE_INITIALIZING, so stale STATE_OK lets virtio_gpu_vram_mmap() skip
virtio_gpu_notify() and wait_event() before the host processes the new
MAP_BLOB.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221150245.3362=
462-1-dbassey@redhat.com?part=3D2
