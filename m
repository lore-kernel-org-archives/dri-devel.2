Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6522606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 10:35:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I+iPwMm6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5461710F0DE;
	Fri, 18 Dec 2026 10:35:52 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5FBF210F0DE
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 10:35:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 14F1B43CB9;
 Fri, 18 Dec 2026 10:35:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D97B61F000D9;
 Fri, 18 Dec 2026 10:35:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797590146;
 bh=H9XH/MHW3/hICuld4C+RX2DMwN157joqnAHMuuC4Lp8=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=I+iPwMm6dk2O0L/LvL5RNHIiM+nMzhrDBNZpcw/WRE5ieOQGfjMxGDx0WH8OOXmvB
 swuwXJhYQE2XXDjp2vJniS2eSYVA5comWstwQ24tJaxFkvqhoveqF/zHe+vhpDFUeo
 jqg8yYu0WCQzuOI1+gMFbyTIa5supvuV+c00UHz1o43YvuA4XnFUfKxi7CxNtl3hZj
 QL4MEsc19KCnwvX5VtwR4DZnZCWHi/OYp2KdR+zliKg2PlkUs5CFJDmsnLLlGyitVY
 tjKqydP3LWei6eUXkjf2UpAdTplq/bEmDSf6vzHyw1dPv7Wn5gvUPYMuJRHYR3/tN4
 e+na9Idh568Cg==
Message-ID: <sashiko-outbox-277333@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] misc: fastrpc: release unused remote heap on reboot
To: "Jialin Yang" <zeshimengxin71453@gmail.com>,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-fastrpc-reusable-cma-v2-2-e7a1a8d46eef@gmail.com>
References: <20261218-fastrpc-reusable-cma-v2-0-e7a1a8d46eef@gmail.com>
 <20261218-fastrpc-reusable-cma-v2-2-e7a1a8d46eef@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 10:35:45 +0000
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

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] misc: fastrpc: reboot notifier revokes active SDSP reserved
  memory
- [High] misc: fastrpc: probe fails on non-power-of-2 shared-dma-pool
  regions
- [High] misc: fastrpc: probe exhausts SDSP CMA pool used by non-SMMU
  RPCs
- [Medium] misc: fastrpc: audio_init_mem race/reset breaks reboot heap
  safety
- [Medium] misc: fastrpc: fastrpc_init_create_static_process() lacks
  ADSP check
- [Low] misc: fastrpc: unlocked read of remote_heap fields races with
  release
--

commit 3a1b6da6409198948c11d27542697e085e68eae0
Author: Jialin Yang <zeshimengxin71453@gmail.com>

misc: fastrpc: release unused remote heap on reboot

This commit registers a reboot notifier for channels with a cached
remote heap so that an unused Audio PD reserved-memory region is
returned to the HLOS and freed before a warm reset.  It also rechecks
the cached heap under cctx->lock in fastrpc_init_create_static_process().

> diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
> index 65ab9b8fcd777..2f1a797068c44 100644
> --- a/drivers/misc/fastrpc.c
> +++ b/drivers/misc/fastrpc.c

[ ... ]

> @@ -1623,6 +1625,11 @@ static int fastrpc_init_create_static_process(stru=
ct fastrpc_user *fl,
>  	 * initialized memory pool.
>  	 */
>  	spin_lock_irqsave(&cctx->lock, flags);
> +	if (!cctx->remote_heap_addr || !cctx->remote_heap_size) {
> +		spin_unlock_irqrestore(&cctx->lock, flags);
> +		err =3D -ENOMEM;
> +		goto err_invoke;
> +	}
>  	if (!cctx->audio_init_mem) {
>  		pages[0].addr =3D cctx->remote_heap_addr;
>  		pages[0].size =3D cctx->remote_heap_size;

[Severity: Medium]
Should fastrpc_init_create_static_process() also verify
cctx->domain_id =3D=3D ADSP_DOMAIN_ID?

Previously, fastrpc_init_reserved_mem() only cached remote_heap_addr and
remote_heap_size for ADSP_DOMAIN_ID, which implicitly rejected this ioctl
on SDSP channels.  Since commit "misc: fastrpc: allocate reserved DMA
pool before SCM assign" started caching those fields for SDSP_DOMAIN_ID
as well, userspace on /dev/fastrpc-sdsp can now invoke
FASTRPC_IOCTL_INIT_CREATE_STATIC, pass the SDSP reserved pool in an
ADSP-only RPC, and mutate cctx->audio_init_mem.

[Severity: Low]
Does the initial check at the top of fastrpc_init_create_static_process()
still have a data race with fastrpc_release_reserved_mem()?

This hunk adds a locked recheck under cctx->lock, but the earlier check
reads cctx->remote_heap_addr and cctx->remote_heap_size without holding
cctx->lock while fastrpc_release_reserved_mem() concurrently zeroes them
during reboot or rpmsg removal.  Dropping the unlocked check or guarding
it with cctx->lock would avoid KCSAN warnings and torn 64-bit reads on
32-bit architectures.

[ ... ]

> @@ -2635,6 +2643,10 @@ static void fastrpc_release_reserved_mem(struct fa=
strpc_channel_ctx *cctx,
>  	u64 size;
> =20
>  	spin_lock_irqsave(&cctx->lock, flags);
> +	if (skip_if_used && cctx->audio_init_mem) {
> +		spin_unlock_irqrestore(&cctx->lock, flags);
> +		return;
> +	}
>  	addr =3D cctx->remote_heap_addr;
>  	size =3D cctx->remote_heap_size;
>  	cookie =3D cctx->remote_heap_cookie;

[Severity: Medium]
Is cctx->audio_init_mem a reliable indicator that the DSP never received
the remote heap?

fastrpc_init_create_static_process() sets cctx->audio_init_mem =3D true
before calling fastrpc_internal_invoke(), and its err_invoke path
unconditionally resets cctx->audio_init_mem =3D false on any error.  If
fastrpc_invoke_send() already delivered remote_heap_addr to the DSP and
fastrpc_wait_for_response() then returns -ETIMEDOUT, a later reboot sees
audio_init_mem =3D=3D false and revokes XPU permissions and frees pages the
live Audio PD may already own.

In the opposite direction, a concurrent reboot can observe the
optimistic audio_init_mem =3D true before a pre-send invoke failure:

CPU0                                  CPU1
fastrpc_init_create_static_process()
  cctx->audio_init_mem =3D true
  spin_unlock_irqrestore(&cctx->lock)
                                      fastrpc_reboot_notify()
                                        fastrpc_release_reserved_mem()
                                          sees audio_init_mem =3D=3D true
                                          returns without releasing  <--
  fastrpc_internal_invoke() fails
  cctx->audio_init_mem =3D false

That leaves the unused XPU-protected region behind across a warm reset.

[ ... ]

> @@ -2676,6 +2688,29 @@ static void fastrpc_release_reserved_mem(struct fa=
strpc_channel_ctx *cctx,

[ ... ]

>  static int fastrpc_init_reserved_mem(struct fastrpc_channel_ctx *cctx,
>  				     struct device *rdev, u32 domain_id,
>  				     bool has_dma_pool)

[Severity: High]
Does fastrpc_init_reserved_mem() from commit "misc: fastrpc: allocate
reserved DMA pool before SCM assign" break probe on non-power-of-2
shared-dma-pool no-map regions?

On platforms like arch/arm64/boot/dts/qcom/sm8750.dtsi,
adsp_rpc_remote_heap_mem is a 12 MiB (0xc00000) shared-dma-pool with
no-map.  devm_of_reserved_mem_device_init() succeeds on such regions via
rmem_dma_ops, so has_dma_pool becomes true and dma_alloc_attrs() calls
__dma_alloc_from_coherent(), which rounds 12 MiB up with get_order() to
16 MiB (4096 pages) against a 3072-page bitmap and always fails with
-ENOMEM.

[Severity: High]
Does allocating the entire reserved region in fastrpc_init_reserved_mem()
from commit "misc: fastrpc: allocate reserved DMA pool before SCM assign"
exhaust the SDSP CMA pool used by non-SMMU RPCs?

On arch/arm64/boot/dts/qcom/sdm845.dtsi, the SDSP fastrpc node uses a
16 MiB reusable shared-dma-pool (fastrpc_mem) for its non-SMMU
compute-cb@0 context bank (sctx->sid =3D=3D 0).  Pinning all 16 MiB at probe
leaves rdev->cma_area empty, so per-invoke fastrpc_remote_heap_alloc()
calls fall back in __dma_direct_alloc_pages() to generic system RAM
outside the SCM-assigned pool, causing DSP DMA or XPU faults.

[ ... ]

> @@ -2889,6 +2924,16 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device=
 *rpdev)
>  		goto err_depopulate;
>  	}
> =20
> +	if (data->remote_heap_size) {
> +		data->reboot_nb.notifier_call =3D fastrpc_reboot_notify;
> +		err =3D register_reboot_notifier(&data->reboot_nb);
> +		if (err) {
> +			dev_err(rdev,
> +				"failed to register reboot notifier: %d\n", err);
> +			goto err_deregister_fdev;
> +		}
> +	}
> +
>  	return 0;

[Severity: High]
Does registering reboot_nb whenever data->remote_heap_size is non-zero
revoke active SDSP reserved memory on every reboot or shutdown?

fastrpc_init_reserved_mem() populates remote_heap_size for both
ADSP_DOMAIN_ID and SDSP_DOMAIN_ID, but fastrpc_release_reserved_mem()
only skips release when cctx->audio_init_mem is true.  On SDSP platforms
such as arch/arm64/boot/dts/qcom/sdm845.dtsi, normal SDSP operation never
sets audio_init_mem, and remoteproc drivers like qcom_q6v5_pas do not
stop the DSPs during reboot notification.

As a result, fastrpc_reboot_notify() revokes remote VMID XPU permissions
via qcom_scm_assign_mem() and frees the CMA pool while the DSPs are still
running, risking XPU violations, DMA corruption, or SoC hangs.
Restricting reboot_nb registration to ADSP_DOMAIN_ID would avoid touching
SDSP pools.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-fastrpc-re=
usable-cma-v2-0-e7a1a8d46eef@gmail.com?part=3D2
