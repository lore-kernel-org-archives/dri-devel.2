Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9198606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 13:12:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WHHinRSA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3DEE210E058;
	Thu, 10 Dec 2026 13:12:26 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1CCFE10E058
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 13:12:20 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4712D612D0;
 Thu, 10 Dec 2026 13:12:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E06F51F0092B;
 Thu, 10 Dec 2026 13:12:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796908339;
 bh=m1pPmePhFVDRyuK7z9eonqELx5Y86CtHVKIjbPttBK0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=WHHinRSA9yXuQyX6KVxkVUGVu0wyEcOm0o9MDyANsnYlUGptYeHyuv/rsel93kicV
 7tJ6EOz5GET2RQFti9hNo6kcQCYR1WPfxuqnXJ5qFjjLjCwTXaaVBfP3ybZIW0cSEQ
 tLVFyE9tDbC5w9PZby6GbMeMzW6Px6L0tmttyBheKbHkwzk+dKe6x2ask8S+5hC9ns
 WIEL+deDOMUJQfgt5eQeqN7qNEVtaRTR899aQmSiPm4E7zWl1JVzDUWh7SpSpi7f38
 Suo/77//VWVRIcrIqIyqT5fLMOqeh8GQNqcNeWPxdHy7SpKjoOAxeqvCU4uaimD//t
 wz+519W/Nwjtw==
Message-ID: <sashiko-outbox-261124@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] misc: fastrpc: Sync mapped buffers around invocations
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261210-fix-fastrpc-v1-1-66a78df488c9@oss.qualcomm.com>
References: <20261210-fix-fastrpc-v1-1-66a78df488c9@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 13:12:18 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [Critical] misc: fastrpc: dma_sync_single_range on coalesced sg in
  fastrpc_map_sync()
- [High] misc: fastrpc: u64 overflow in fastrpc_map_sync() underflows
  sync size
- [High] misc: fastrpc: UAF on CB device map->attach->dev in
  fastrpc_map_sync()
- [Medium] misc: fastrpc: direct DMA sync on imported dma-buf in
  fastrpc_map_sync()
- [Medium] misc: fastrpc: TOCTOU VMA lookup in fastrpc_put_args() syncs
  wrong offset
- [Medium] misc: fastrpc: DMA_FROM_DEVICE before input sync in
  fastrpc_get_args()
- [Medium] misc: fastrpc: unconditional mmap_read_lock and sg walk on
  coherent devices
- [Medium] misc: fastrpc: redundant cache sync on dma_alloc_coherent
  buffers
- [Low] misc: fastrpc: copy_to_user() error skips DMA sync in
  fastrpc_put_args()
--

commit dfd4d69ae359226708e8b958f8b3418cb37b3363
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

misc: fastrpc: Sync mapped buffers around invocations

This commit adds cache maintenance around FastRPC invocations for mapped
dma-buf arguments by syncing each argument's range for the device in
fastrpc_get_args() and syncing output ranges back for the CPU in
fastrpc_put_args().

> diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
> index ea0adc8f8d750..b97d09259b5c5 100644
> --- a/drivers/misc/fastrpc.c
> +++ b/drivers/misc/fastrpc.c
> @@ -1157,6 +1157,56 @@ static struct fastrpc_phy_page *fastrpc_phy_page_s=
tart(struct fastrpc_invoke_buf

[ ... ]

> +static void fastrpc_map_sync(struct fastrpc_map *map, u64 start, u64 len,
> +			     enum dma_data_direction dir, bool for_device)
> +{
> +	struct device *dev =3D map->attach->dev;
> +	struct scatterlist *sg;
> +	u64 end, pos =3D 0;
> +	unsigned int i;

[Severity: Medium]
Should a dma-buf importer call DMA-API sync primitives directly on an
imported sg_table instead of delegating to the exporter?

Calling dma_sync_*() on map->table bypasses exporter locking, skips kernel
vmap cache maintenance (such as flush_kernel_vmap_range() in system_heap),
breaks peer-to-peer or non-RAM exporters, and is incompatible with
CONFIG_DMABUF_DEBUG where dma_buf_wrap_sg_table() clears page_link, offset,
and length.  Delegating via dma_buf_end_cpu_access() and
dma_buf_begin_cpu_access() lets the exporter sync its own unwrapped table.

> +
> +	if (map->attr & FASTRPC_ATTR_SECUREMAP)
> +		return;

[Severity: Medium]
Does this also run full-range cache maintenance on buffers allocated via
FASTRPC_IOCTL_ALLOC_DMA_BUFF?

Buffers exported with fastrpc_dma_buf_ops in fastrpc_dmabuf_alloc() are
allocated with dma_alloc_coherent() and mapped to userspace with
dma_mmap_coherent(), which maps them uncached (MT_NORMAL_NC) on non-coherent
arm64 SoCs.  Syncing them on every invocation adds unnecessary cache
maintenance proportional to buffer size; skipping sync when
map->buf->ops =3D=3D &fastrpc_dma_buf_ops and the exporting buf->dev is
non-coherent avoids this regression.

> +
> +	if (start >=3D map->size)
> +		return;
> +	end =3D min(start + len, map->size);

[Severity: High]
Can start + len overflow u64 and cause b - a to underflow?

When fastrpc_map_create() hits a cached entry in fl->maps, it returns witho=
ut
checking len <=3D map->size, so userspace can pass an arbitrary u64 len to
fastrpc_map_sync().  If 0 < start < map->size and start + len wraps below
start, then end < start, and in a segment covering both, b < a causes b - a
to underflow to near U64_MAX.

Passing that size to dma_sync_single_range_for_{device,cpu}() performs
out-of-bounds cache maintenance below the buffer, causing a kernel data abo=
rt
on arm64 across a DRAM bank boundary or crashing while walking mem_map on
32-bit ARM.  Computing end =3D start + min(len, map->size - start) avoids t=
he
wraparound.

> +
> +	for_each_sgtable_dma_sg(map->table, sg, i) {
> +		u64 seg_start =3D pos, seg_end =3D pos + sg_dma_len(sg);
> +		u64 a, b;
> +
> +		pos =3D seg_end;
> +		if (seg_end <=3D start)
> +			continue;
> +		if (seg_start >=3D end)
> +			break;
> +
> +		a =3D max(seg_start, start);
> +		b =3D min(seg_end, end);
> +		if (for_device)
> +			dma_sync_single_range_for_device(dev, sg_dma_address(sg),
> +							 a - seg_start, b - a, dir);
> +		else
> +			dma_sync_single_range_for_cpu(dev, sg_dma_address(sg),
> +						      a - seg_start, b - a, dir);
> +	}

[Severity: Critical]
Can passing IOMMU-coalesced scatterlist segments to
dma_sync_single_range_for_{device,cpu}() corrupt unrelated physical memory?

When dma_buf_map_sgt_unlocked() maps a multi-page discontiguous dma-buf (su=
ch
as a system_heap buffer) through iommu_dma_map_sg(), __finalise_sg()
coalesces disjoint physical pages into fewer DMA segments in table->nents
with sg_dma_len(sg) spanning multiple non-contiguous pages.  Unlike
iommu_dma_sync_sg_for_{cpu,device}(), iommu_dma_sync_single_for_{cpu,device=
}()
translates only the starting IOVA once via iommu_iova_to_phys() and calls
arch_sync_dma_for_{cpu,device}(phys, size, dir) assuming physical contiguit=
y.

On non-coherent arm64 and ARM SoCs, arch_sync_dma_for_cpu() then invalidates
D-cache lines linearly across [phys, phys + size), discarding dirty data in
unrelated adjacent physical pages (or faulting on an unmapped physical hole)
while leaving the remaining discontiguous pages of the dma-buf unsynced.

[ ... ]

> @@ -1213,17 +1263,15 @@ static int fastrpc_get_args(u32 kernel, struct fa=
strpc_invoke_ctx *ctx)
>  			continue;
> =20
>  		if (ctx->maps[i]) {
> -			struct vm_area_struct *vma =3D NULL;
> +			u64 off =3D fastrpc_map_offset(ctx->args[i].ptr);
> =20
>  			rpra[i].buf.pv =3D (u64) ctx->args[i].ptr;
> -			pages[i].addr =3D ctx->maps[i]->dma_addr;
> +			pages[i].addr =3D ctx->maps[i]->dma_addr + off;
> =20
> -			mmap_read_lock(current->mm);
> -			vma =3D vma_lookup(current->mm, ctx->args[i].ptr);
> -			if (vma)
> -				pages[i].addr +=3D (ctx->args[i].ptr & PAGE_MASK) -
> -						 vma->vm_start;
> -			mmap_read_unlock(current->mm);
> +			fastrpc_map_sync(ctx->maps[i],
> +					 off + (ctx->args[i].ptr & ~PAGE_MASK), len,
> +					 i < inbufs ? DMA_TO_DEVICE : DMA_FROM_DEVICE,
> +					 true);

[Severity: Medium]
Can syncing output buffers with DMA_FROM_DEVICE in ctx->olaps order discard
dirty input data when buffers overlap?

fastrpc_get_buff_overlaps() sorts input and output arguments together by
ascending start address and descending end address via olaps_cmp().  If an
output buffer starts before or encloses an overlapping input buffer, its
DMA_FROM_DEVICE sync runs before the input buffer's DMA_TO_DEVICE sync.

On 32-bit ARM, arch_sync_dma_for_device(..., DMA_FROM_DEVICE) invalidates L1
and outer caches without cleaning (v7_dma_inv_range and outer_inv_range),
discarding the overlapping CPU input data before it is cleaned to RAM.  Usi=
ng
DMA_TO_DEVICE or DMA_BIDIRECTIONAL for the pre-invoke sync avoids this and
matches the commit message.

[ ... ]

> @@ -1313,7 +1361,15 @@ static int fastrpc_put_args(struct fastrpc_invoke_=
ctx *ctx,
>  	inbufs =3D REMOTE_SCALARS_INBUFS(ctx->sc);
> =20
>  	for (i =3D inbufs; i < ctx->nbufs; ++i) {
> -		if (!ctx->maps[i]) {
> +		if (ctx->maps[i]) {
> +			u64 ptr =3D ctx->args[i].ptr;
> +
> +			if (ctx->args[i].length)
> +				fastrpc_map_sync(ctx->maps[i],
> +						 fastrpc_map_offset(ptr) + (ptr & ~PAGE_MASK),
> +						 ctx->args[i].length,
> +						 DMA_FROM_DEVICE, false);

[Severity: High]
Can fastrpc_map_sync() dereference a freed context-bank device during DSP
subsystem restart or rpmsg removal?

dma_buf_attach() stores sess->dev in attach->dev without taking a
get_device() reference, and fastrpc_internal_invoke() calls fastrpc_put_arg=
s()
before checking ctx->retval =3D=3D -EPIPE:

CPU0                            CPU1
fastrpc_rpmsg_remove()
  fastrpc_notify_users()
    ctx->retval =3D -EPIPE
    complete(&ctx->work)
  fastrpc_cb_devices_destroy()
    platform_device_unregister()
                                fastrpc_internal_invoke()
                                  fastrpc_wait_for_completion()
                                  fastrpc_put_args()
                                    fastrpc_map_sync()
                                      dma_sync_single_range_for_cpu()
                                        iommu_get_dma_domain(dev)
                                          <-- use-after-free

Once platform_device_unregister() runs, dev is freed and dev->iommu_group is
cleared, causing a use-after-free or NULL pointer dereference in
iommu_get_dma_domain().

[Severity: Medium]
Can calling fastrpc_map_offset(ptr) a second time in fastrpc_put_args()
invalidate the wrong offset in the dma-buf?

While fastrpc_internal_invoke() waits for DSP completion, another thread in
current->mm can unmap, remap, or split the VMA at ptr.  Re-querying
current->mm then returns 0 or a shifted offset, leaving the DSP's actual
output range stale in CPU caches and invalidating an unrelated range of the
dma-buf.  Saving the offset computed in fastrpc_get_args() in kernel-private
ctx state avoids the second lookup.

[Severity: Medium]
Are the syncs actually no-ops on cache-coherent devices, as the commit
message states?

fastrpc_put_args() unconditionally calls fastrpc_map_offset(ptr) before
fastrpc_map_sync(), acquiring mmap_read_lock(current->mm) on every mapped
output buffer even on coherent SoCs (such as SM8550) and on
FASTRPC_ATTR_SECUREMAP mappings, doubling mmap_lock read contention on the
invoke path.

In addition, fastrpc_map_sync() enters for_each_sgtable_dma_sg() without an
early dma_dev_need_sync(dev) check; since fastrpc_cb_init() leaves
max_segment_size at the 64 KiB default, large buffers are walked across
hundreds or thousands of segments twice per invocation even on coherent
devices.

> +		} else {
>  			void *src =3D (void *)(uintptr_t)rpra[i].buf.pv;
>  			void *dst =3D (void *)(uintptr_t)ctx->args[i].ptr;
>  			u64 len =3D rpra[i].buf.len;

[Severity: Low]
If copy_to_user() fails for an unmapped output buffer and jumps to
cleanup_fdlist, are later mapped output buffers left unsynced for the CPU?

Exiting the loop early skips fastrpc_map_sync(..., DMA_FROM_DEVICE, false)
for any remaining mapped output buffers that the DSP has already written to,
leaving their CPU cache lines stale.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-fix-fastrp=
c-v1-1-66a78df488c9@oss.qualcomm.com?part=3D1
