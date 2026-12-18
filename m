Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4313606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 10:35:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OHZ38ikO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4CAAD10E4B8;
	Fri, 18 Dec 2026 10:35:42 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8AF6D10E4B8
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 10:35:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A880D61412;
 Fri, 18 Dec 2026 10:35:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 502401F000D9;
 Fri, 18 Dec 2026 10:35:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797590135;
 bh=4JJOQzLvYDGr7uMdcN9ueD0qh0ywcZy0SXa6KdAHqnw=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=OHZ38ikOw2iCCm1kGq7GjBsNQOYCdGftz50r6MwhfV5bWhS4rxtPHQGJq/Y4Nxxpm
 JZSoAbFOfqBcuj6M9VcG/DciuV9cKbRrbruF4zT5NWrHNHkcjdrC2dZb7WyPBYy4Nu
 qNCasvu9MnPW964s2nMFwjIilXGj9i2UckTCoTJeFj4erfvR8aD6MA6xykWPW9WvYa
 xACxJxVWCClWseDjzywI5duDBayjaYGAR7cdSbbQHWccEG6uCGjMlIvfelDaZVr1Um
 wwoy1NoffqDHJdJ1b5vEQrMLDAFBWJW5pj30GMeluOJlU/0wVrqvaI+rO/ZbpSoyHk
 ZiUixDp6lW8kQ==
Message-ID: <sashiko-outbox-277332@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] misc: fastrpc: allocate reserved DMA pool before
 SCM assign
To: "Jialin Yang" <zeshimengxin71453@gmail.com>,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-fastrpc-reusable-cma-v2-1-e7a1a8d46eef@gmail.com>
References: <20261218-fastrpc-reusable-cma-v2-0-e7a1a8d46eef@gmail.com>
 <20261218-fastrpc-reusable-cma-v2-1-e7a1a8d46eef@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 10:35:34 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] misc: fastrpc: no-map shared-dma-pool breaks probe on
  non-power-of-two regions
- [High] misc: fastrpc: full-region DMA alloc starves sid =3D=3D 0 SDSP
  invocations
- [Medium] misc: fastrpc: caching SDSP heap exposes static PD init ioctl
  on SDSP
- [Medium] misc: fastrpc: SDSP remove reassigns shared reserved region
  to HLOS-only
- [Medium] misc: fastrpc: swallowing reserved-mem init errors
  SCM-assigns free CMA pages
- [Medium] misc: fastrpc: DMA_ATTR_NO_KERNEL_MAPPING leaks unzeroed CMA
  pages to DSP
- [Low] misc: fastrpc: full-region CMA alloc fails if
  CONFIG_CMA_ALIGNMENT exceeds DT
- [Low] misc: fastrpc: unlocked read and TOCTOU on remote_heap fields in
  static init
--

commit 615140e3d170c2626b49d672ac42e97d8ba68c23
Author: Jialin Yang <zeshimengxin71453@gmail.com>

misc: fastrpc: allocate reserved DMA pool before SCM assign

This commit allocates a reserved-memory region backed by a DMA pool via
dma_alloc_attrs() before assigning it to the DSP with qcom_scm_assign_mem(),
and caches the region and DMA cookie for release on probe error or remove.

> diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
> index ca5af64f39315..65ab9b8fcd777 100644
> --- a/drivers/misc/fastrpc.c
> +++ b/drivers/misc/fastrpc.c

[ ... ]

> @@ -2625,11 +2626,63 @@ static const struct of_device_id fastrpc_poll_sup=
ported_machines[] __maybe_unuse
>  	{},
>  };
> =20
> +static void fastrpc_release_reserved_mem(struct fastrpc_channel_ctx *cct=
x,
> +					 struct device *rdev)
> +{
> +	unsigned long flags;
> +	void *cookie;
> +	phys_addr_t addr;
> +	u64 size;
> +
> +	spin_lock_irqsave(&cctx->lock, flags);
> +	addr =3D cctx->remote_heap_addr;
> +	size =3D cctx->remote_heap_size;
> +	cookie =3D cctx->remote_heap_cookie;
> +	cctx->remote_heap_addr =3D 0;
> +	cctx->remote_heap_size =3D 0;
> +	cctx->remote_heap_cookie =3D NULL;
> +	spin_unlock_irqrestore(&cctx->lock, flags);

[Severity: Low]
Does clearing cctx->remote_heap_addr and cctx->remote_heap_size here race
with fastrpc_init_create_static_process()?

misc_deregister() only prevents new opens, so an existing file descriptor c=
an
still invoke FASTRPC_IOCTL_INIT_CREATE_STATIC while fastrpc_rpmsg_remove()
runs:

CPU0                                CPU1
fastrpc_rpmsg_remove()              fastrpc_init_create_static_process()
  ...                                 if (!cctx->remote_heap_addr ||
                                          !cctx->remote_heap_size)
  fastrpc_release_reserved_mem()        <-- unlocked read (data race)
    spin_lock_irqsave(&cctx->lock)
    cctx->remote_heap_addr =3D 0;
    cctx->remote_heap_size =3D 0;
    spin_unlock_irqrestore(...)
                                      spin_lock_irqsave(&cctx->lock)
                                      pages[0].addr =3D cctx->remote_heap_a=
ddr;
                                      cctx->audio_init_mem =3D true;  <-- 0=
/0

This creates a KCSAN data race (and possible torn 64-bit load on 32-bit
platforms) on the initial unlocked check, and lets the locked section copy
0/0 into pages[0] before fastrpc_internal_invoke() fails with -EPIPE and
rolls back audio_init_mem.  Note that commit "misc: fastrpc: release unused
remote heap on reboot" later in the series adds the locked re-check, but the
initial unlocked read remains.

[ ... ]

> @@ -2647,21 +2700,58 @@ static int fastrpc_init_reserved_mem(struct fastr=
pc_channel_ctx *cctx,
>  	}
> =20
>  	/*
> -	 * Audio PD (ADSP) is a static PD: cache the region so its lifetime
> -	 * is tied to the rpmsg channel instead of being controlled by
> -	 * userspace.
> +	 * If the region is backed by a DMA pool, allocate it before assigning
> +	 * it to remote processors. Reusable CMA pages are still in the buddy
> +	 * allocator as MIGRATE_CMA until allocated, so assigning them to
> +	 * another VMID while they remain allocatable lets the HLOS touch
> +	 * memory owned by the DSP and hangs the CPU.
>  	 */
> -	if (domain_id =3D=3D ADSP_DOMAIN_ID) {
> -		cctx->remote_heap_addr =3D res.start;
> -		cctx->remote_heap_size =3D resource_size(&res);
> +	if (has_dma_pool) {
> +		dma_addr_t dma_addr;
> +
> +		cookie =3D dma_alloc_attrs(rdev, resource_size(&res), &dma_addr,
> +					 GFP_KERNEL,
> +					 DMA_ATTR_NO_KERNEL_MAPPING);
> +		if (!cookie) {
> +			dev_err(rdev, "failed to allocate reserved heap %pR\n",
> +				&res);
> +			return -ENOMEM;
> +		}
> +
> +		if (dma_addr !=3D res.start) {
> +			dev_err(rdev,
> +				"reserved heap allocated at %pad, expected %pa\n",
> +				&dma_addr, &res.start);
> +			dma_free_attrs(rdev, resource_size(&res), cookie,
> +				       dma_addr, DMA_ATTR_NO_KERNEL_MAPPING);
> +			return -ENOMEM;
> +		}
>  	}

[Severity: High]
Won't allocating the entire reserved DMA pool at probe time starve SDSP
invocations on sessions with sctx->sid =3D=3D 0?

On SDM845 (arch/arm64/boot/dts/qcom/sdm845.dtsi), the SDSP fastrpc node
attaches a 16 MiB reusable fastrpc_mem pool and defines compute-cb@0 with
sess->sid =3D=3D 0.  Every invocation on that session calls fastrpc_get_arg=
s()
-> fastrpc_remote_heap_alloc() -> dma_alloc_coherent(rdev, ...) to allocate
packet buffers from rdev's CMA pool.

Once fastrpc_init_reserved_mem() pins 100% of rdev->cma_area at probe time,
those per-invocation allocations fail dma_alloc_contiguous() and silently
fall back in __dma_direct_alloc_pages() to general HLOS buddy pages outside
fastrpc_mem that were never SCM-assigned to the DSP VMIDs, causing XPU
access faults or RPC failures.

[Severity: Low]
Can this full-region CMA allocation fail with -ENOMEM when
CONFIG_CMA_ALIGNMENT exceeds the DT reserved-memory alignment?

Both in-tree reusable regions (sdm630.dtsi at 8 MiB and sdm845.dtsi at
16 MiB) specify a 4 MiB (order 10) alignment, while dma_alloc_attrs() calls
cma_alloc_aligned() with align =3D min(get_order(size), CONFIG_CMA_ALIGNMEN=
T).
If CONFIG_CMA_ALIGNMENT is 11 or 12 and memblock places the region at a
4 MiB boundary not aligned to 8 MiB or 16 MiB, cma_range_alloc() sees a
non-zero alignment offset and cannot fit a full-region allocation in the
CMA bitmap, failing probe.

> -	if (!cctx->vmcount)
> -		return 0;
> +	if (cctx->vmcount) {
> +		src_perms =3D BIT(QCOM_SCM_VMID_HLOS);
> +		err =3D qcom_scm_assign_mem(res.start, resource_size(&res),
> +					  &src_perms, cctx->vmperms,
> +					  cctx->vmcount);
> +		if (err) {
> +			if (cookie)
> +				dma_free_attrs(rdev, resource_size(&res),
> +					       cookie, res.start,
> +					       DMA_ATTR_NO_KERNEL_MAPPING);
> +			return err;
> +		}
> +	}

[Severity: Medium]
Does passing DMA_ATTR_NO_KERNEL_MAPPING leak unzeroed CMA pages to the DSP
VMIDs?

For reusable CMA regions on arm64, dma_alloc_attrs() enters
dma_direct_alloc_no_mapping(), which strips __GFP_ZERO, skips memset(), and
only cleans dirty cache lines via arch_dma_prep_coherent()
(dcache_clean_poc()).  qcom_scm_assign_mem() then transfers up to 8-16 MiB
of stale HLOS userspace or page-cache data across the VMID boundary to the
remote processors.

> +	/*
> +	 * Cache the region so its lifetime is tied to the rpmsg channel
> +	 * instead of being controlled by userspace. Both ADSP and SDSP
> +	 * regions are cached for teardown.
> +	 */
> +	cctx->remote_heap_addr =3D res.start;
> +	cctx->remote_heap_size =3D resource_size(&res);
> +	cctx->remote_heap_cookie =3D cookie;

[Severity: Medium]
Removing the ADSP_DOMAIN_ID check populates cctx->remote_heap_addr and
cctx->remote_heap_size for SDSP as well; does that expose
FASTRPC_IOCTL_INIT_CREATE_STATIC on /dev/fastrpc-sdsp?

fastrpc_init_create_static_process() does not check cctx->domain_id and
gates solely on (!cctx->remote_heap_addr || !cctx->remote_heap_size).  On
SDSP platforms with a memory-region (such as sdm845.dtsi), userspace on
/dev/fastrpc-sdsp can now pass that check, set cctx->audio_init_mem, and
issue the kernel-mode FASTRPC_INIT_HANDLE static-process init RPC with
SDSP's reserved range instead of getting -ENOMEM.  This behavior change is
also not mentioned in the commit message.

[Severity: Medium]
Caching remote_heap_addr and remote_heap_size for SDSP also makes
fastrpc_rpmsg_remove() -> fastrpc_release_reserved_mem() call
qcom_scm_assign_mem() on SDSP teardown.  Is it safe to reassign SDSP's
reserved region exclusively back to QCOM_SCM_VMID_HLOS?

On SDM845 (sdm845.dtsi), SDSP's fastrpc_mem is shared with HLOS, MSS_MSA,
SSC_Q6, and ADSP_Q6.  Reassigning it to HLOS-only when SDSP unbinds or
restarts revokes XPU permissions from other active subsystems (such as the
modem and ADSP), risking XPU access faults, and this teardown change is not
disclosed in the commit message.

[ ... ]

> @@ -2727,6 +2815,22 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device=
 *rpdev)
>  	if (!data)
>  		return -ENOMEM;
> =20
> +	rdev->dma_mask =3D &data->dma_mask;
> +	dma_set_mask_and_coherent(rdev, DMA_BIT_MASK(32));
> +	spin_lock_init(&data->lock);
> +
> +	err =3D devm_of_reserved_mem_device_init(rdev);
> +	if (err)
> +		dev_dbg(rdev, "no reserved DMA memory for FASTRPC\n");
> +
> +	/*
> +	 * A successful init means the region has usable reserved-memory
> +	 * DMA pool ops; no-map or unsupported regions fail with an error.
> +	 * A disabled memory-region is rejected later when looking up the
> +	 * resource.
> +	 */
> +	has_dma_pool =3D !err;

[Severity: High]
Does devm_of_reserved_mem_device_init() really fail for no-map regions, or
will this break probe on shared-dma-pool no-map platforms like SM8750?

In kernel/dma/coherent.c, RESERVEDMEM_OF_DECLARE(dma, "shared-dma-pool",
&rmem_dma_ops) matches shared-dma-pool regions without reusable, including
those with no-map, so rmem_dma_device_init() succeeds and sets
has_dma_pool =3D true (contradicting the comment and commit message).

On SM8750 (arch/arm64/boot/dts/qcom/sm8750.dtsi), adsp_rpc_remote_heap_mem
is a 12 MiB (3072-page) shared-dma-pool with no-map.  dma_alloc_attrs()
enters __dma_alloc_from_coherent(), which rounds up to get_order(0xc00000)
=3D 12 (4096 pages) and unconditionally fails bitmap_find_free_region(),
breaking ADSP probe with -ENOMEM.

Even on power-of-two shared-dma-pool no-map SoCs (such as sm8250.dtsi),
no-map memory is already out of the buddy allocator, yet
__dma_alloc_from_coherent() ignores DMA_ATTR_NO_KERNEL_MAPPING and zeroes
the MEMREMAP_WC mapping with memset().

[Severity: Medium]
Can swallowing transient errors from devm_of_reserved_mem_device_init()
cause qcom_scm_assign_mem() to run on unallocated CMA pages?

In drivers/of/of_reserved_mem.c, devres_alloc() or
kmalloc_obj(struct rmem_assigned_device) can return -ENOMEM even for a valid
reusable CMA region.  Treating that error as has_dma_pool =3D false skips
dma_alloc_attrs() and transfers unallocated MIGRATE_CMA buddy pages to the
DSP, reintroducing the CPU hang this patch fixes.  Probe should fail on
unexpected errors such as -ENOMEM rather than continuing with
has_dma_pool =3D false.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-fastrpc-re=
usable-cma-v2-0-e7a1a8d46eef@gmail.com?part=3D1
