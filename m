Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 578BD606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 15:13:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ImEsvGxj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BCBAC10E102;
	Mon, 21 Dec 2026 15:13:53 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 404C310E3A1
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 15:13:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797866027;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=AKoCUzvPrQdO6P1nD4cdAJSisF+Dr6yZI/1S8EunDtc=;
 b=ImEsvGxjjV0a8MbBXdMF6pks+szxr4BuC0g7Vsd+B2EFrIs/4NwdxgJzXgt80fh9OW8d65
 Y3cNS8r5Y1e70Yu//bdisCVnysO89i/ulC+gnfTnoSEUc++gPbgdOY0YmMaNVKtmpNEUzN
 nOigg13uO/lFBinDSzVe50kgihOy9cc=
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-675-85HgZdIkM3aWxTniPJFbdg-1; Mon, 21 Dec 2026 15:13:45 +0000
X-MC-Unique: 85HgZdIkM3aWxTniPJFbdg-1
X-Mimecast-MFC-AGG-ID: 85HgZdIkM3aWxTniPJFbdg_1797866024
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-9247b11e0f3so40112566d6.1
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 07:13:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797866024; x=1798470824;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=AKoCUzvPrQdO6P1nD4cdAJSisF+Dr6yZI/1S8EunDtc=;
 b=ZLR30bRS3E+eK1B5yoy8ENxUCM+PAFUdHCySdf7mJnt3Ii6gSXFQ8eVo7uFt36zict
 l8qTM2D4fKLhHnd0IeAOveoMhFu/B9VL6r8yAfuOHE0Ef8081sSNnM2dZ0JzUEKOfffY
 XAUQIYzTVh1hc1d0eTeimvrt4rMOUrO6jP/vQprZlwz+SLvFqXpzHyrfgwFO/ZPQKZxY
 wv7ej4Up2OOcdgCNgS2RRwuRCErQZgS2UM+zyoZdw4u/PXaXIMFujHoNQgbc2L1BNmjU
 RzjoIgL/CF+gC+jpVBmCQh3mBWnNB/oBQ7GLmAwc4uI6EAOFtEqkn0jVcSnS0UZoViHt
 7Vuw==
X-Gm-Message-State: AB4q+uHVhBYG0Flfcbc7n/Y2gLno6gq5Uh0a4WfyDt/2IhhSpJyhb2Q6
 7qIkXOZVp7MEr23fBTTJWUO2TfbJzxjfsPU39mvVYhl/clZaD/pVRuV+ce79AiTSc4I9tNs0jLh
 ZOCMEB+yDPpmg2eGRWJS/dgcbJZr9fqpR1tw9tfbjLGjrOlFlKSbnkoSU/60lvRnNPHMGX/UJ/O
 GNcDGjoaRi3aWKbAAR9WYMJeOOtQb4QoWPCyG/FaE63Dp4
X-Gm-Gg: AZFdTZckJMLcDJjJ7b0CG2o07PpVmbeMcE9vARNvYbsHUU8pv6ZTLEifLCwdz2nIfPO
 RzKhrWbNgNz2YLDQdN6R+E+/hte62DRZVJi75Alzoi++WtcyxgKYPAh9anngRcfVXAK4Zl2n7H0
 IkGkvDo1m58MuTPeDdhaPpMhXzWGw+BV5AKjpGPS6m7nYFEyYDY3ih19HB3BiziUVudErO4BGw0
 24+M8+9R32DTScS1lokd7JHLGHvl3wWo8iYzfqSvXzUgqsjxxAAvB5HMg==
X-Received: by 2002:ad4:5ce2:0:b0:924:69e0:1b9c with SMTP id
 6a1803df08f44-92471bc2a89mr143168556d6.28.1797866024139; 
 Mon, 21 Dec 2026 07:13:44 -0800 (PST)
X-Received: by 2002:ad4:5ce2:0:b0:924:69e0:1b9c with SMTP id
 6a1803df08f44-92471bc2a89mr143167486d6.28.1797866023354; Mon, 21 Dec 2026
 07:13:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210170002.2046098-1-dbassey@redhat.com>
 <sashiko-outbox-261743@kernel.org>
In-Reply-To: <sashiko-outbox-261743@kernel.org>
From: Dorinda Bassey <dbassey@redhat.com>
Date: Mon, 21 Dec 2026 16:13:32 +0100
X-Gm-Features: Aa3M54oXSIXsZEDkT7-5ZwEkfxxeBTXoW31V08ysxx1Q8PpLey_pg2pWiVgBMs0
Message-ID: <CACzuRyxeZoCmR8duJ6HNgQn-yyL-_WV50YGQBnN07MzNh9PsqA@mail.gmail.com>
Subject: Re: [PATCH] drm/virtio: Add DMEM cgroup support
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, virtualization@lists.linux.dev, 
 "Michael S. Tsirkin" <mst@redhat.com>, Eugenio Perez <eperezma@redhat.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: L5SDuqAbfQ_Eh4iRexGZpnBWae9Q_3Ji4IbO6-hryR4_1797866024
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> [Severity: Medium]
> Should this region be exposed under the cgroupfs name "vram" when it only
> accounts for guest host_visible PCI BAR mappings?

the cgroupfs name "vram" is consistent with how nouveau and xe name
their regions, and also from the guest perspective, the host_visible
BAR region is the closet equivalent to VRAM which is a fixed device
memory resource allocated by the user that needs limits.

> dmem_cgroup_try_charge() is called only in virtio_gpu_vram_map(), so
> non-mappable VIRTGPU_BLOB_MEM_HOST3D blobs never get charged and bypass
> dmem.max completely.

yes, this patch tracks only BAR slot usage (the host_visible_mm
range), not host-side object lifetime. Non mappable blobs don't
consume BAR space so they are intentionally not charged here. I
already planned follow up work to track host-side object creation
(charge at resource create and uncharge at unref), this will cover
non-mappable blobs and 2D/3D resources as well.

>  Blobs created with
> DRM_VIRTGPU_BLOB_FLAG_HINT_DEFER_MAPPING are charged lazily in
> virtio_gpu_vram_mmap() to whichever task maps them (potentially a
> different cgroup after DMA-BUF export), and virtio_gpu_vram_evict()
> uncharges dmem after VIRTIO_GPU_CMD_RESOURCE_UNMAP_BLOB even though the
> host3d allocation remains live on the host until
> VIRTIO_GPU_CMD_RESOURCE_UNREF.

The BAR slot is allocated at map time, so by design the charge group
goes to the process that triggers the mapping. Since the DMEM region
tracks the Bar slot usage, uncharging at UNMAP is ok, that way the BAR
slot range is freed and available for reuse. The host-side tracking
will be handled by the follow-up work mentioned above.

> [Severity: Critical]
> Does virtio_gpu_vram_evict() leave vram->map_state at STATE_OK and free
> vram->vram_node before the host finishes unmapping?
>
> virtio_gpu_cmd_unmap() only queues VIRTIO_GPU_CMD_RESOURCE_UNMAP_BLOB
> without calling virtio_gpu_notify() or waiting for host completion, so a
> subsequent MAP_BLOB can reuse the same BAR offset before the host unmaps
> it.
>
> Neither virtio_gpu_vram_evict() nor virtio_gpu_vram_map() resets
> vram->map_state from STATE_OK, and drm_mm_remove_node() leaves the old
> vram_node.start and size intact.  On a later mmap(),
> virtio_gpu_vram_mmap() calls virtio_gpu_vram_map_deferred(), which ignore=
s
> map errors: if remapping fails, vram->map_state =3D=3D STATE_OK still pas=
ses
> and io_remap_pfn_range() maps the stale, potentially reallocated BAR
> range; if remapping succeeds, virtio_gpu_vram_mmap() skips
> virtio_gpu_notify() and wait_event(), mapping the new BAR range before th=
e
> host processes MAP_BLOB.

Added a reset vram->map_state to STATE_INITIALIZING in
virtio_gpu_vram_evict() so that a later mmap doesn't use a stale BAR
range after eviction.

> Additionally, virtio_gpu_vram_map() inserts the BO into vgdev->vram_lru
> while the initial async MAP_BLOB is still in flight with no dma_resv
> fence, so eviction can race with it and have
> virtio_gpu_cmd_resource_map_cb() overwrite vram->map_state to STATE_OK on
> an already-evicted object.

Fixed, added drm_dev_enter()/drm_dev_exit() guards in the reclaim path
to protect against hot-unplug races. The MAP_BLOB-in-flight race is a
pre-existing async pattern in the driver that would need broader
changes to address.

> [Severity: High]
> Can virtio_gpu_vram_evict() race with virtio_gpu_vram_map_deferred() on
> vram->vram_node and vram->cgroup_pool?
>
> drm_gem_lru_scan() calls virtio_gpu_vram_evict() holding obj->resv->lock
> without map_lock, while virtio_gpu_vram_map_deferred() holds map_lock
> without obj->resv->lock and virtio_gpu_vram_mmap() holds neither:
>
> CPU0 (dmem reclaim)           CPU1 (mmap)
> virtio_gpu_vram_evict()
>   drm_mm_remove_node(...)
>   spin_unlock(...)
>                               virtio_gpu_vram_map_deferred()
>                                 mutex_lock(&map_lock)
>                                 !drm_mm_node_allocated(...)
>                                 virtio_gpu_vram_map()
>                                   dmem_cgroup_try_charge(..., &pool2)
>                                   vram->cgroup_pool =3D pool2 <-- leaks p=
ool1
>                                   drm_mm_insert_node(...)
>                                   drm_gem_lru_move_tail(...)
>   dmem_cgroup_uncharge(pool2) <-- uncharges new mapping
>   vram->cgroup_pool =3D NULL
>   drm_gem_lru_remove(obj)     <-- drops new mapping from LRU
>
> If CPU1 fails in virtio_gpu_vram_map() after storing pool2 and jumps to
> err_uncharge without clearing vram->cgroup_pool, CPU0 uncharges pool2 a
> second time, underflowing its CSS and pool refcounts.

Fixed the eviction races with patch "drm/virtio: Hold reservation lock
in vram_mmap"

> virtio_gpu_vram_evict() also calls drm_mm_remove_node() without checking
> drm_mm_node_allocated(), and can evict the BO between
> virtio_gpu_vram_map_deferred() and io_remap_pfn_range() in
> virtio_gpu_vram_mmap().

Added a drm_mm_node_allocated() check in evict.

> [Severity: High]
> Does virtio_gpu_dmem_reclaim() ignore its pool argument and evict buffers
> belonging to unrelated cgroups?
>
> Because it scans the global vgdev->vram_lru without checking pool ancestr=
y
> or dmem_cgroup_state_evict_valuable(), lowering dmem.max in one cgroup
> evicts buffers from other cgroups (including ones protected by dmem.min o=
r
> dmem.low).  Those evictions are counted in freed, so
> virtio_gpu_dmem_reclaim() returns 0 even though pool->cnt did not drop;
> set_resource_max() then loops without decrementing retries until all othe=
r
> cgroups' evictable VRAM buffers on the GPU are drained.
>
> In addition, virtio_gpu_vram_evict() waits uninterruptibly for up to 10
> jiffies per busy buffer from any cgroup on the global LRU while
> dmemcg_srcu is held.

Good point. This is a known limitation as i see that drm_gem_lru
doesn't have per-cgroup filtering, panthor and msm also have thesame
pattern. Adding pool ancestry checks would require extending
drm_gem_lru_scan() or maintaining a per-cgroup LRU lists, which I'd
prefer to do as a follow-up rather than block this initial support. I
think for now the global scan is sufficient for a single-GPU-in-a-VM
use case.

> [Severity: High]
> Can a sub-page target_bytes cause set_resource_max() to spin forever?
>
> dmem.max accepts byte-granular limits.  When 0 < target_bytes < PAGE_SIZE=
,
> target_bytes >> PAGE_SHIFT truncates nr_pages to 0, drm_gem_lru_scan()
> scans nothing and returns 0, and (freed >=3D nr_pages) returns 0.
> set_resource_max() treats 0 as forward progress and never decrements
> retries, spinning infinitely under srcu_read_lock(&dmemcg_srcu) until
> signalled (and blocking dmem_cgroup_unregister_region()).
>
> Two related issues here: returning -ENOSPC when 0 < freed < nr_pages
> violates the dmem_cgroup_ops.reclaim contract (which expects 0 on any
> progress and -ENOSPC only when nothing was freed) and burns retries early=
,
> and passing unsigned long nr_pages to drm_gem_lru_scan()'s unsigned int
> nr_to_scan parameter can truncate large values.  Rounding up with
> DIV_ROUND_UP() and capping to UINT_MAX would avoid the zero-page case.

Fixed. Using `DIV_ROUND_UP(target_bytes, PAGE_SIZE)` to avoid the
zero-page truncation, capping with `min_t(unsigned long, nr_pages,
UINT_MAX)` for the unsigned int parameter, and returning `freed ? 0 :
-ENOSPC` to match the reclaim contract.

> [Severity: High]
> Does virtio_gpu_dmem_reclaim() need drm_dev_enter()/drm_dev_exit() to
> prevent use-after-free on vgdev->vbufs during device unplug?

Added drm_dev_enter()/drm_dev_exit() around drm_gem_lru_scan()

> [Severity: High]
> Does dmem_cgroup_try_charge() actually trigger eviction here, or does thi=
s
> return -EAGAIN directly when dmem.max is exceeded?
> dmem_cgroup_try_charge() never invokes ops->reclaim (which is only called
> from set_resource_max() when userspace lowers dmem.max); on limit
> exhaustion it populates ret_limit_pool and returns -EAGAIN so the driver
> can evict and retry.  Passing NULL here skips eviction and propagates
> -EAGAIN instead of -ENOSPC.

> On the immediate-mapping path, standard userspace drmIoctl() wrappers
> retry -EAGAIN in a tight loop, flooding the host with CREATE_BLOB and
> RESOURCE_UNREF commands.  On the deferred-mapping path,
> virtio_gpu_vram_map_deferred() discards the -EAGAIN error while leaving
> vram->map_state =3D=3D STATE_INITIALIZING, so wait_event() in
> virtio_gpu_vram_mmap() hangs forever in uninterruptible sleep.

Added a retry loop with 16 retries in virtio_gpu_dmem_reclaim()

> [Severity: Critical]
> Does err_uncharge leave a stale pointer in vram->cgroup_pool and cause a
> double dmem_cgroup_uncharge()?
> vram->cgroup_pool is assigned before drm_mm_insert_node(),
> virtio_gpu_array_alloc(), and virtio_gpu_cmd_map().  If any of those fail=
,
> err_uncharge uncharges pool without clearing vram->cgroup_pool =3D NULL.
> virtio_gpu_vram_create() (with bo->created already true) then calls
> virtio_gpu_vram_free(), which sees vram->cgroup_pool !=3D NULL and calls
> dmem_cgroup_uncharge() a second time on the already-released pool,
> underflowing page_counter and the CSS/pool refcounts and causing a
> use-after-free.

Fixed by setting `vram->cgroup_pool =3D NULL` in error path

BR,
Dorinda


On Thu, Dec 10, 2026 at 6:31=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 9 potential
> issues to consider:
> - [Critical] drm/virtio: double dmem_cgroup_uncharge() on
>   virtio_gpu_vram_map() error
> - [Critical] drm/virtio: virtio_gpu_vram_evict() frees BAR with active
>   mmaps/dma-buf
> - [Critical] drm/virtio: virtio_gpu_vram_evict() skips host sync and
>   leaves map_state OK
> - [High] drm/virtio: no alloc reclaim and -EAGAIN return in
>   virtio_gpu_vram_map()
> - [High] drm/virtio: virtio_gpu_dmem_reclaim() ignores target cgroup
>   pool
> - [High] drm/virtio: sub-page target_bytes causes infinite loop in dmem
>   reclaim
> - [High] drm/virtio: eviction races with virtio_gpu_vram_map_deferred()
> - [High] drm/virtio: missing drm_dev_enter() in
>   virtio_gpu_dmem_reclaim()
> - [Medium] drm/virtio: vram dmem cgroup only charges host_visible BAR
>   mappings
> --
>
> commit fa3dfee3810a370dc094212319bdffe50bed328d
> Author: Dorinda Bassey <dbassey@redhat.com>
>
> drm/virtio: Add DMEM cgroup support
>
> This commit registers the virtio-gpu host_visible memory region with the
> DMEM cgroup controller, tracks mapped VRAM objects on a DRM GEM LRU, and
> charges/uncharges them with a reclaim callback.
>
> > diff --git a/drivers/gpu/drm/virtio/virtgpu_kms.c b/drivers/gpu/drm/vir=
tio/virtgpu_kms.c
> > index 1d4d3bf46a202..03b58906af9c2 100644
> > --- a/drivers/gpu/drm/virtio/virtgpu_kms.c
> > +++ b/drivers/gpu/drm/virtio/virtgpu_kms.c
>
> [ ... ]
>
> > @@ -237,6 +238,19 @@ int virtio_gpu_init(struct virtio_device *vdev, st=
ruct drm_device *dev)
> >               drm_mm_init(&vgdev->host_visible_mm,
> >                           (unsigned long)vgdev->host_visible_region.add=
r,
> >                           (unsigned long)vgdev->host_visible_region.len=
);
> > +             drm_gem_lru_init(&vgdev->vram_lru);
> > +
> > +             vgdev->cg_region =3D drmm_cgroup_register_region(dev, "vr=
am",
> > +                                      &(struct dmem_cgroup_init){
> > +                                             .size =3D vgdev->host_vis=
ible_region.len,
> > +                                             .ops =3D &virtio_gpu_dmem=
_ops,
> > +                                             .reclaim_priv =3D vgdev,
> > +                                      });
> > +             if (IS_ERR(vgdev->cg_region)) {
> > +                     DRM_WARN("Failed to register dmem cgroup region: =
%ld\n",
> > +                              PTR_ERR(vgdev->cg_region));
> > +                     vgdev->cg_region =3D NULL;
> > +             }
> >       }
>
> [Severity: Medium]
> Should this region be exposed under the cgroupfs name "vram" when it only
> accounts for guest host_visible PCI BAR mappings?
>
> dmem_cgroup_try_charge() is called only in virtio_gpu_vram_map(), so
> non-mappable VIRTGPU_BLOB_MEM_HOST3D blobs never get charged and bypass
> dmem.max completely.  Blobs created with
> DRM_VIRTGPU_BLOB_FLAG_HINT_DEFER_MAPPING are charged lazily in
> virtio_gpu_vram_mmap() to whichever task maps them (potentially a
> different cgroup after DMA-BUF export), and virtio_gpu_vram_evict()
> uncharges dmem after VIRTIO_GPU_CMD_RESOURCE_UNMAP_BLOB even though the
> host3d allocation remains live on the host until
> VIRTIO_GPU_CMD_RESOURCE_UNREF.
>
> > diff --git a/drivers/gpu/drm/virtio/virtgpu_vram.c b/drivers/gpu/drm/vi=
rtio/virtgpu_vram.c
> > index 01241ce4d07cd..67b33b98dc064 100644
> > --- a/drivers/gpu/drm/virtio/virtgpu_vram.c
> > +++ b/drivers/gpu/drm/virtio/virtgpu_vram.c
>
> [ ... ]
>
> > @@ -149,6 +155,51 @@ bool virtio_gpu_is_vram(struct virtio_gpu_object *=
bo)
> >       return bo->base.base.funcs =3D=3D &virtio_gpu_vram_funcs;
> >  }
> >
> > +static bool virtio_gpu_vram_evict(struct drm_gem_object *obj)
> > +{
> > +     struct virtio_gpu_object *bo =3D gem_to_virtio_gpu_obj(obj);
> > +     struct virtio_gpu_object_vram *vram =3D to_virtio_gpu_vram(bo);
> > +     struct virtio_gpu_device *vgdev =3D obj->dev->dev_private;
> > +
> > +     if (dma_resv_wait_timeout(obj->resv, DMA_RESV_USAGE_BOOKKEEP,
> > +                                false, 10) <=3D 0)
> > +             return false;
> > +
> > +     virtio_gpu_cmd_unmap(vgdev, bo);
> > +
> > +     spin_lock(&vgdev->host_visible_lock);
> > +     drm_mm_remove_node(&vram->vram_node);
> > +     spin_unlock(&vgdev->host_visible_lock);
>
> [Severity: Critical]
> Can virtio_gpu_vram_evict() free vram->vram_node while userspace CPU mmap=
s
> or DMA-BUF mappings still point at that PCI BAR range?
>
> virtio_gpu_vram_mmap() installs direct PFN entries with
> io_remap_pfn_range() and has no .fault handler, and
> virtio_gpu_vram_map_dma_buf() maps vram->vram_node.start via
> dma_map_resource() without pinning against eviction.  Once
> drm_mm_remove_node() returns that range to vgdev->host_visible_mm, anothe=
r
> user's allocation can reuse the same BAR address while the evicted proces=
s
> keeps live writable PTEs (and DMA-BUF importers keep stale DMA addresses)=
,
> allowing cross-user VRAM read/write corruption and memory disclosure.
>
> [Severity: Critical]
> Does virtio_gpu_vram_evict() leave vram->map_state at STATE_OK and free
> vram->vram_node before the host finishes unmapping?
>
> virtio_gpu_cmd_unmap() only queues VIRTIO_GPU_CMD_RESOURCE_UNMAP_BLOB
> without calling virtio_gpu_notify() or waiting for host completion, so a
> subsequent MAP_BLOB can reuse the same BAR offset before the host unmaps
> it.
>
> Neither virtio_gpu_vram_evict() nor virtio_gpu_vram_map() resets
> vram->map_state from STATE_OK, and drm_mm_remove_node() leaves the old
> vram_node.start and size intact.  On a later mmap(),
> virtio_gpu_vram_mmap() calls virtio_gpu_vram_map_deferred(), which ignore=
s
> map errors: if remapping fails, vram->map_state =3D=3D STATE_OK still pas=
ses
> and io_remap_pfn_range() maps the stale, potentially reallocated BAR
> range; if remapping succeeds, virtio_gpu_vram_mmap() skips
> virtio_gpu_notify() and wait_event(), mapping the new BAR range before th=
e
> host processes MAP_BLOB.
>
> Additionally, virtio_gpu_vram_map() inserts the BO into vgdev->vram_lru
> while the initial async MAP_BLOB is still in flight with no dma_resv
> fence, so eviction can race with it and have
> virtio_gpu_cmd_resource_map_cb() overwrite vram->map_state to STATE_OK on
> an already-evicted object.
>
> > +     if (vram->cgroup_pool) {
> > +             dmem_cgroup_uncharge(vram->cgroup_pool, obj->size);
> > +             vram->cgroup_pool =3D NULL;
> > +     }
> > +
> > +     drm_gem_lru_remove(obj);
> > +
> > +     return true;
> > +}
>
> [Severity: High]
> Can virtio_gpu_vram_evict() race with virtio_gpu_vram_map_deferred() on
> vram->vram_node and vram->cgroup_pool?
>
> drm_gem_lru_scan() calls virtio_gpu_vram_evict() holding obj->resv->lock
> without map_lock, while virtio_gpu_vram_map_deferred() holds map_lock
> without obj->resv->lock and virtio_gpu_vram_mmap() holds neither:
>
> CPU0 (dmem reclaim)           CPU1 (mmap)
> virtio_gpu_vram_evict()
>   drm_mm_remove_node(...)
>   spin_unlock(...)
>                               virtio_gpu_vram_map_deferred()
>                                 mutex_lock(&map_lock)
>                                 !drm_mm_node_allocated(...)
>                                 virtio_gpu_vram_map()
>                                   dmem_cgroup_try_charge(..., &pool2)
>                                   vram->cgroup_pool =3D pool2 <-- leaks p=
ool1
>                                   drm_mm_insert_node(...)
>                                   drm_gem_lru_move_tail(...)
>   dmem_cgroup_uncharge(pool2) <-- uncharges new mapping
>   vram->cgroup_pool =3D NULL
>   drm_gem_lru_remove(obj)     <-- drops new mapping from LRU
>
> If CPU1 fails in virtio_gpu_vram_map() after storing pool2 and jumps to
> err_uncharge without clearing vram->cgroup_pool, CPU0 uncharges pool2 a
> second time, underflowing its CSS and pool refcounts.
> virtio_gpu_vram_evict() also calls drm_mm_remove_node() without checking
> drm_mm_node_allocated(), and can evict the BO between
> virtio_gpu_vram_map_deferred() and io_remap_pfn_range() in
> virtio_gpu_vram_mmap().
>
> > +static int virtio_gpu_dmem_reclaim(struct dmem_cgroup_pool_state *pool=
,
> > +                                u64 target_bytes, void *priv)
> > +{
> > +     struct virtio_gpu_device *vgdev =3D priv;
> > +     unsigned long nr_pages =3D target_bytes >> PAGE_SHIFT;
> > +     unsigned long remaining =3D 0;
> > +     unsigned long freed;
> > +
> > +     freed =3D drm_gem_lru_scan(vgdev->ddev, &vgdev->vram_lru,
> > +                              nr_pages, &remaining,
> > +                              virtio_gpu_vram_evict);
> > +
> > +     return (freed >=3D nr_pages) ? 0 : -ENOSPC;
> > +}
>
> [Severity: High]
> Does virtio_gpu_dmem_reclaim() ignore its pool argument and evict buffers
> belonging to unrelated cgroups?
>
> Because it scans the global vgdev->vram_lru without checking pool ancestr=
y
> or dmem_cgroup_state_evict_valuable(), lowering dmem.max in one cgroup
> evicts buffers from other cgroups (including ones protected by dmem.min o=
r
> dmem.low).  Those evictions are counted in freed, so
> virtio_gpu_dmem_reclaim() returns 0 even though pool->cnt did not drop;
> set_resource_max() then loops without decrementing retries until all othe=
r
> cgroups' evictable VRAM buffers on the GPU are drained.
>
> In addition, virtio_gpu_vram_evict() waits uninterruptibly for up to 10
> jiffies per busy buffer from any cgroup on the global LRU while
> dmemcg_srcu is held.
>
> [Severity: High]
> Can a sub-page target_bytes cause set_resource_max() to spin forever?
>
> dmem.max accepts byte-granular limits.  When 0 < target_bytes < PAGE_SIZE=
,
> target_bytes >> PAGE_SHIFT truncates nr_pages to 0, drm_gem_lru_scan()
> scans nothing and returns 0, and (freed >=3D nr_pages) returns 0.
> set_resource_max() treats 0 as forward progress and never decrements
> retries, spinning infinitely under srcu_read_lock(&dmemcg_srcu) until
> signalled (and blocking dmem_cgroup_unregister_region()).
>
> Two related issues here: returning -ENOSPC when 0 < freed < nr_pages
> violates the dmem_cgroup_ops.reclaim contract (which expects 0 on any
> progress and -ENOSPC only when nothing was freed) and burns retries early=
,
> and passing unsigned long nr_pages to drm_gem_lru_scan()'s unsigned int
> nr_to_scan parameter can truncate large values.  Rounding up with
> DIV_ROUND_UP() and capping to UINT_MAX would avoid the zero-page case.
>
> [Severity: High]
> Does virtio_gpu_dmem_reclaim() need drm_dev_enter()/drm_dev_exit() to
> prevent use-after-free on vgdev->vbufs during device unplug?
>
> drm_dev_release() runs virtio_gpu_release() before drm_managed_release()
> unregisters vgdev->cg_region and calls synchronize_srcu(&dmemcg_srcu).
> Because struct drm_gem_object does not hold a drm_device reference, a
> reclaim racing with hot-unplug and the last fd close can proceed after
> vgdev->vbufs is destroyed:
>
> CPU0 (dmem.max write)          CPU1 (unplug / last fd close)
>                                virtio_gpu_remove()
>                                  drm_dev_unplug()
>                                  drm_dev_put(dev)  /* ref: 2 -> 1 */
> set_resource_max()
>   srcu_read_lock(&dmemcg_srcu)
>   virtio_gpu_dmem_reclaim()
>     drm_gem_lru_scan()
>       kref_get_unless_zero(obj)
>       virtio_gpu_vram_evict()
>         dma_resv_wait_timeout()
>                                drm_release()
>                                  drm_gem_release() /* obj ref: 2 -> 1 */
>                                  drm_dev_put(dev)  /* ref: 1 -> 0 */
>                                  drm_dev_release()
>                                    virtio_gpu_release()
>                                      kmem_cache_destroy(vgdev->vbufs)
>                                      vgdev->vbufs =3D NULL
>                                      drm_mm_takedown(&host_visible_mm)
>                                    drm_managed_release()
>                                      synchronize_srcu(&dmemcg_srcu)
>         virtio_gpu_cmd_unmap()
>           virtio_gpu_get_vbuf()
>             kmem_cache_zalloc(vgdev->vbufs, ...)  <-- NULL deref
>
> Even if eviction bails out early, the final drm_gem_object_put() in
> drm_gem_lru_scan() invokes virtio_gpu_vram_free(), which hits the same
> NULL vgdev->vbufs in virtio_gpu_get_vbuf().  Guarding
> virtio_gpu_dmem_reclaim() with drm_dev_enter()/drm_dev_exit() and
> returning -ENODEV when unplugged serializes against drm_dev_unplug() and
> also avoids 16 wasted retries in set_resource_max().
>
> [ ... ]
>
> > @@ -156,17 +207,27 @@ static int virtio_gpu_vram_map(struct virtio_gpu_=
object *bo)
> >       struct virtio_gpu_object_array *objs;
> >       struct virtio_gpu_device *vgdev =3D bo->base.base.dev->dev_privat=
e;
> >       struct virtio_gpu_object_vram *vram =3D to_virtio_gpu_vram(bo);
> > +     struct dmem_cgroup_pool_state *pool =3D NULL;
> >
> >       if (!vgdev->has_host_visible)
> >               return -EINVAL;
> >
> > +     if (vgdev->cg_region) {
> > +             ret =3D dmem_cgroup_try_charge(vgdev->cg_region,
> > +                                          bo->base.base.size,
> > +                                          &pool, NULL);
> > +             if (ret)
> > +                     return ret;
> > +             vram->cgroup_pool =3D pool;
> > +     }
>
> [Severity: High]
> Does dmem_cgroup_try_charge() actually trigger eviction here, or does thi=
s
> return -EAGAIN directly when dmem.max is exceeded?
>
> dmem_cgroup_try_charge() never invokes ops->reclaim (which is only called
> from set_resource_max() when userspace lowers dmem.max); on limit
> exhaustion it populates ret_limit_pool and returns -EAGAIN so the driver
> can evict and retry.  Passing NULL here skips eviction and propagates
> -EAGAIN instead of -ENOSPC.
>
> On the immediate-mapping path, standard userspace drmIoctl() wrappers
> retry -EAGAIN in a tight loop, flooding the host with CREATE_BLOB and
> RESOURCE_UNREF commands.  On the deferred-mapping path,
> virtio_gpu_vram_map_deferred() discards the -EAGAIN error while leaving
> vram->map_state =3D=3D STATE_INITIALIZING, so wait_event() in
> virtio_gpu_vram_mmap() hangs forever in uninterruptible sleep.
>
> [ ... ]
>
> > @@ -184,12 +245,17 @@ static int virtio_gpu_vram_map(struct virtio_gpu_=
object *bo)
> >               goto err_remove_node;
> >       }
> >
> > +     drm_gem_lru_move_tail(&vgdev->vram_lru, &bo->base.base);
> > +
> >       return 0;
> >
> >  err_remove_node:
> >       spin_lock(&vgdev->host_visible_lock);
> >       drm_mm_remove_node(&vram->vram_node);
> >       spin_unlock(&vgdev->host_visible_lock);
> > +err_uncharge:
> > +     if (pool)
> > +             dmem_cgroup_uncharge(pool, bo->base.base.size);
> >       return ret;
> >  }
>
> [Severity: Critical]
> Does err_uncharge leave a stale pointer in vram->cgroup_pool and cause a
> double dmem_cgroup_uncharge()?
>
> vram->cgroup_pool is assigned before drm_mm_insert_node(),
> virtio_gpu_array_alloc(), and virtio_gpu_cmd_map().  If any of those fail=
,
> err_uncharge uncharges pool without clearing vram->cgroup_pool =3D NULL.
> virtio_gpu_vram_create() (with bo->created already true) then calls
> virtio_gpu_vram_free(), which sees vram->cgroup_pool !=3D NULL and calls
> dmem_cgroup_uncharge() a second time on the already-released pool,
> underflowing page_counter and the CSS/pool refcounts and causing a
> use-after-free.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210170002.20=
46098-1-dbassey@redhat.com?part=3D1
>
