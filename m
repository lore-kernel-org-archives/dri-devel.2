Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AF6C606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 01:52:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fLzTJ7Ty
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 722E610EF33;
	Thu, 24 Dec 2026 01:52:48 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 96EA110F2A3
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 01:52:42 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 680D641513;
 Thu, 24 Dec 2026 01:52:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 157DF1F000D9;
 Thu, 24 Dec 2026 01:52:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798077162;
 bh=EKSOOB2/I8BZroAFaBV9QkwKfZjM+G976GuRBepcd84=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=fLzTJ7Tyb5kS2wHtn7SxizBzuSXsycuHVwg0/LxNFCqb1cxR07NL++nWYrZPL5OVv
 8N2OACQtkzUTH4SiDCZyil0svwWLL/b/45vIllsj8Jmvl4qiT6KGFMAb5YEiEkZ5ld
 uvG6brJrzZCh7+y/bkCNDKEPSN2VUQxaNSyZKDep/sLj6ECocybq0GXJx1MQh/cDz1
 O+0VNpCsx8xLCFluY4gd9trGX1W7HTjBs3aZMM1k/uZ25dVPqpc/zasXI0QWeyFoPF
 SVv3rj3ty0ib2PseqkjYOh+9Mmd7rGA29uWKXwI68NF04cCWitrzZjfHbUKCzNlo3G
 Hi0UAFdH6QuCg==
Message-ID: <sashiko-outbox-286742@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/3] drm/virtio: Add DMEM cgroup support
To: "Dorinda Bassey" <dbassey@redhat.com>, dri-devel@lists.freedesktop.org
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>,
 "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261224013529.3536069-3-dbassey@redhat.com>
References: <20261224013529.3536069-1-dbassey@redhat.com>
 <20261224013529.3536069-3-dbassey@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 01:52:41 +0000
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

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [Critical] drm/virtio: drm_vma_node_unmap() fails to zap VRAM PTEs on
  eviction
- [Critical] drm/virtio: eviction breaks DMA-BUF mappings and maps stale
  vram_node
- [Critical] drm/virtio: eviction frees vram_node before host unmap and
  races map_state
- [High] drm/virtio: missing vm_ops.fault causes SIGBUS on VRAM eviction
- [High] drm/virtio: virtio_gpu_dmem_reclaim() ignores target cgroup
  pool
- [High] drm/virtio: vram->map_state desync on eviction, map callback,
  and remap retry
- [High] drm/virtio: unvalidated blob size before dmem charge triggers
  eviction/wrap
- [Medium] drm/virtio: virtio_gpu_vram_free() uncharges cgroup before
  vram_node free
- [Medium] drm/virtio: O(N) uninterruptible fence wait per busy BO in
  reclaim scan
- [Medium] drm/virtio: global map_lock held across blocking dmem charge
  and reclaim
--

commit 77ee6b426f871c705a4bbea61661458f5932c53b
Author: Dorinda Bassey <dbassey@redhat.com>

drm/virtio: Add DMEM cgroup support

This commit registers the virtio-gpu host_visible VRAM region with the
DMEM cgroup controller, tracks mapped VRAM objects on a GEM LRU, and
adds charge, uncharge, and eviction paths.

> diff --git a/drivers/gpu/drm/virtio/virtgpu_vram.c b/drivers/gpu/drm/virt=
io/virtgpu_vram.c
> index 8b9674eac027e..94e5a62d3ff7a 100644
> --- a/drivers/gpu/drm/virtio/virtgpu_vram.c
> +++ b/drivers/gpu/drm/virtio/virtgpu_vram.c

[ ... ]

> @@ -20,6 +21,11 @@ static void virtio_gpu_vram_free(struct drm_gem_object=
 *obj)
>  		if (unmap)
>  			virtio_gpu_cmd_unmap(vgdev, bo);
> =20
> +		if (vram->cgroup_pool) {
> +			dmem_cgroup_uncharge(vram->cgroup_pool, obj->size);
> +			vram->cgroup_pool =3D NULL;
> +		}
> +
>  		virtio_gpu_remove_from_restore_list(bo);
>  		virtio_gpu_cmd_unref_resource(vgdev, bo, false);
>  		virtio_gpu_notify(vgdev);

[Severity: Medium]
Does uncharging vram->cgroup_pool here release cgroup quota before
vram->vram_node is actually freed from host_visible_mm?

vram->vram_node is only removed later when the host completes the unref
and virtio_gpu_cmd_unref_cb() calls virtio_gpu_cleanup_object().  In
that window, a concurrent virtio_gpu_vram_map() can pass
dmem_cgroup_try_charge() and then fail in drm_mm_insert_node() with a
spurious -ENOSPC.  Deferring dmem_cgroup_uncharge() to
virtio_gpu_cleanup_object() alongside drm_mm_remove_node() would keep
the two in sync.

[ ... ]

> @@ -161,6 +167,67 @@ bool virtio_gpu_is_vram(struct virtio_gpu_object *bo)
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
Can waiting uninterruptibly for 10 jiffies on every busy buffer stall
reclaim when active buffers sit at the head of vgdev->vram_lru?

Buffers are only added to vram_lru at map time and never bumped on
submission, so long-lived render targets stay at the front of the list.
Unlike msm_gem_shrinker_scan(), there is no non-blocking pass to evict
idle buffers first.

When set_resource_max() lowers dmem.max, it retries up to 16 times on
-ENOSPC while holding dmemcg_srcu, turning N busy buffers into up to
170 * N jiffies of uninterruptible stalls and blocking
synchronize_srcu() during device teardown.

> +
> +	spin_lock(&vgdev->host_visible_lock);
> +	if (!drm_mm_node_allocated(&vram->vram_node)) {
> +		spin_unlock(&vgdev->host_visible_lock);
> +		return false;
> +	}
> +	spin_unlock(&vgdev->host_visible_lock);
> +
> +	drm_vma_node_unmap(&obj->vma_node, obj->dev->anon_inode->i_mapping);

[Severity: Critical]
Does drm_vma_node_unmap() actually zap any userspace PTEs for mapped
VRAM buffers?

virtio_gpu_vram_mmap() subtracts drm_vma_node_start(&obj->vma_node)
from vma->vm_pgoff before __mmap_new_vma() calls vma_link_file(), so
the VMA is indexed in anon_inode->i_mapping->i_mmap at offset 0 instead
of the fake vma_node offset.  drm_vma_node_unmap() searches at the fake
offset and misses every DRM-fd mapping.

Exported DMA-BUF mappings are also missed because they are linked into
dma_buf->file->f_mapping rather than obj->dev->anon_inode->i_mapping.
In addition, virtio_gpu_vram_mmap() runs io_remap_pfn_range() and drops
obj->resv before vma_link_file() runs, allowing eviction to miss a VMA
that is still being linked.

Because the PTEs remain live when drm_mm_remove_node() returns the BAR
range to host_visible_mm, an evicted process keeps read/write access to
the physical PFNs after they are reassigned to another user's buffer.

[Severity: High]
Once userspace PTEs are actually zapped on eviction, will subsequent
CPU accesses to the mapping crash the process with SIGBUS?

virtio_gpu_vram_vm_ops only defines .open and .close, with .fault left
NULL.  When userspace touches a zapped PTE on a VMA without a .fault
handler, do_fault() returns VM_FAULT_SIGBUS.

Safe eviction of mapped buffers requires either a .fault callback that
re-charges, re-maps, and inserts PFNs on demand, or refusing to evict
buffers with active userspace mappings.

> +	virtio_gpu_cmd_unmap(vgdev, bo);
> +
> +	spin_lock(&vgdev->host_visible_lock);
> +	drm_mm_remove_node(&vram->vram_node);
> +	vram->map_state =3D STATE_INITIALIZING;
> +	spin_unlock(&vgdev->host_visible_lock);

[Severity: Critical]
Can evicting an exported VRAM object leave active DMA-BUF mappings
pointing at freed BAR space, and let later imports map a stale
vram_node?

virtgpu_dmabuf_ops has no .pin/.unpin callbacks or dma_buf_move_notify(),
and virtio_gpu_vram_map_dma_buf() maps vram->vram_node.{start,size} via
dma_map_resource() without removing the object from vram_lru.  Eviction
then returns that BAR range to host_visible_mm while the importing
device can still DMA to it after it is reallocated to another user.

drm_mm_remove_node() also leaves vram_node.start and vram_node.size
populated, and virtio_gpu_vram_map_dma_buf() never checks
drm_mm_node_allocated(&vram->vram_node), so an import mapped after
eviction will blindly create a DMA mapping to the stale BAR address.

[Severity: Critical]
Is it safe to remove vram->vram_node from host_visible_mm before the
host has processed VIRTIO_GPU_CMD_RESOURCE_UNMAP_BLOB?

virtio_gpu_cmd_unmap() only queues an asynchronous unmap without a
completion callback, discards queue errors, and neither it nor
virtio_gpu_dmem_reclaim() calls virtio_gpu_notify().  Unlike the free
path, which waits for virtio_gpu_cmd_unref_cb() before calling
drm_mm_remove_node(), eviction immediately frees the GPA window back to
host_visible_mm while the host still maps the evicted resource there.

If a second buffer allocates that recycled GPA window while its own
map_state is still stale STATE_OK from an earlier in-flight MAP_BLOB,
virtio_gpu_vram_mmap() skips virtio_gpu_notify() and wait_event() and
maps the recycled GPA directly while the host still backs it with the
evicted user's VRAM.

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
Why does virtio_gpu_dmem_reclaim() ignore its pool argument and evict
from the device-wide vgdev->vram_lru?

Because virtio_gpu_vram_evict() never checks vram->cgroup_pool or
dmem_cgroup_state_evict_valuable(), a constrained cgroup evicts buffers
belonging to unrelated and dmem.min/dmem.low-protected cgroups.

When set_resource_max() lowers dmem.max, returning 0 after evicting an
unrelated cgroup's buffer looks like progress without lowering the
target pool's usage, so set_resource_max() loops without decrementing
retries until it drains the entire device-wide vram_lru.  Similarly,
virtio_gpu_vram_map() can burn all 16 retries evicting other cgroups
and still fail with -ENOSPC even when the target cgroup has evictable
buffers later in the list.

[ ... ]

> @@ -168,17 +235,43 @@ static int virtio_gpu_vram_map(struct virtio_gpu_ob=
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

[Severity: High]
Should bo->base.base.size be checked against host_visible_region.len
before passing it to dmem_cgroup_try_charge() and
virtio_gpu_dmem_reclaim()?

verify_blob() accepts arbitrary userspace sizes up to
DRM_FILE_PAGE_OFFSET_SIZE (~8 TiB on 64-bit, ~4 GiB on 32-bit).  On
64-bit, an impossible size triggers full-LRU eviction when dmem.max is
set, or permanently inflates dmem.peak before drm_mm_insert_node()
rejects it.

On 32-bit, DRM_FILE_PAGE_OFFSET_SIZE exceeds PAGE_COUNTER_MAX
(LONG_MAX), so an oversized blob can trigger eviction even with no
cgroup limit set or wrap page_counter usage modulo 2^32 to 0, bypassing
dmem.max and causing page_counter underflow warnings.

[Severity: Medium]
Can running up to 16 blocking reclaim passes here while holding the
file-scope map_lock stall unrelated cgroups and virtio-gpu devices?

virtio_gpu_vram_map_deferred() holds the global map_lock across the
entire virtio_gpu_vram_map() call.  When one constrained cgroup enters
reclaim with fence waits, drm_vma_node_unmap() TLB shootdowns, and
ctrlq unmaps, all deferred VRAM mmap() calls across every other cgroup
and virtio-gpu instance are serialized behind it.

[ ... ]

>  	ret =3D virtio_gpu_cmd_map(vgdev, objs, offset);
>  	if (ret) {
>  		virtio_gpu_array_put_free(objs);
>  		goto err_remove_node;
>  	}
> =20
> +	drm_gem_lru_move_tail(&vgdev->vram_lru, &bo->base.base);

[Severity: High]
Can publishing the object to vram_lru while MAP_BLOB is still in flight
desynchronize vram->map_state on eviction and remap retries?

virtio_gpu_cmd_map() attaches no fence to obj->resv and does not notify
the host, so virtio_gpu_vram_evict() can evict the object before the
earlier MAP_BLOB completes:

CPU0 (mmap / map)                 CPU1 (reclaim / irq)
virtio_gpu_vram_map()
  virtio_gpu_cmd_map()
  drm_gem_lru_move_tail()
                                  virtio_gpu_vram_evict()
                                    drm_mm_remove_node()
                                    vram->map_state =3D STATE_INITIALIZING
                                  virtio_gpu_cmd_resource_map_cb()
                                    vram->map_state =3D STATE_OK
virtio_gpu_vram_mmap()
  virtio_gpu_vram_map_deferred()
    virtio_gpu_vram_map()
  sees stale STATE_OK             <-- maps unmapped BAR offset

In addition, if virtio_gpu_vram_map_deferred() fails transiently with
-ENOSPC, it sets vram->map_state =3D STATE_ERR (returning -EINVAL from
virtio_gpu_vram_mmap() instead of -ENOSPC), and a later successful
virtio_gpu_vram_map() never resets map_state to STATE_INITIALIZING,
leaving the newly mapped and charged object stuck failing with -EINVAL.

vram->map_state is also accessed inconsistently: virtio_gpu_vram_mmap()
reads it and virtio_gpu_vram_map_deferred() writes STATE_ERR without
holding host_visible_lock, racing with virtio_gpu_cmd_resource_map_cb().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224013529.3536=
069-1-dbassey@redhat.com?part=3D3
