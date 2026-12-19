Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3D85606A331
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 07:51:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kIGTrJWm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EE1A910E40C;
	Sat, 19 Dec 2026 07:51:17 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D8BF710E40C
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 07:51:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E6B3F6014A;
 Sat, 19 Dec 2026 07:51:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8022E1F000D9;
 Sat, 19 Dec 2026 07:51:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797666670;
 bh=Ggji51v73T7soJvDxjF1BtHplVsLchplMh5xqqHEXBE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=kIGTrJWmSWGgBOzjqGJAVXgeJ2/s8qdmolA9spQYStco5FpKJkLrTwW3gcZgn/D8G
 ato4OrORshGUBopyE9cqV0D6Yo/jAGzuKhr8hAh0c+0aj/MDiTgaO4aj762e/UDiMf
 +4aQ+hTWEScTKUZZ4B4sMSu9yu/dWtu2VAK9Kv2Ukqs/zJp3cUbvysurZTmp08SWhf
 8zImAnzI+9adJT3SMxuNkflpsRsK0DC6pUFy8qaLtwuNwv9RsnRfJz3RSXucSDugWn
 4VesqZbtTzDwFFU61pp85kX+ia5p0YRFnhMPmBcWZsnTDeiUbMrl1XKbPohx5lZ0GH
 QxwYNwawAjHNw==
Message-ID: <sashiko-outbox-279207@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/7] drm/imagination: Fix pvr_vm_unmap_all() hang on
 unmap failure
To: "Gyeyoung Baek" <gye976@gmail.com>
Cc: dri-devel@lists.freedesktop.org, media-ci@linuxtv.org
In-Reply-To: <20261219-pvr-vm-bind-v3-prep-v1-6-fc2a400f9e83@gmail.com>
References: <20261219-pvr-vm-bind-v3-prep-v1-0-fc2a400f9e83@gmail.com>
 <20261219-pvr-vm-bind-v3-prep-v1-6-fc2a400f9e83@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 07:51:10 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/imagination: pvr_vm_unmap_all() flushes MMU
  unconditionally on empty VMs
--

commit 9fadd98bdb595d93cf184ab5df38d965a17165ba
Author: Gyeyoung Baek <gye976@gmail.com>

drm/imagination: Fix pvr_vm_unmap_all() hang on unmap failure

This commit replaces the per-VA unmap loop in pvr_vm_unmap_all() with a
single PVR_VM_BIND_TYPE_UNMAP operation spanning the entire VM address
range.

> diff --git a/drivers/gpu/drm/imagination/pvr_vm.c b/drivers/gpu/drm/imagi=
nation/pvr_vm.c
> index 286934e294da4..43f0f5786a23f 100644
> --- a/drivers/gpu/drm/imagination/pvr_vm.c
> +++ b/drivers/gpu/drm/imagination/pvr_vm.c
> @@ -881,32 +881,32 @@ pvr_vm_unmap(struct pvr_vm_context *vm_ctx, u64 dev=
ice_addr, u64 size)
>   * pvr_vm_unmap_all() - Unmap all mappings associated with a VM context.
>   * @vm_ctx: Target VM context.
>   *
> - * This function ensures that no mappings are left dangling by unmapping=
 them
> - * all in order of ascending device-virtual address.
> + * Unmaps the whole device-virtual address space at once.
>   */
>  void
>  pvr_vm_unmap_all(struct pvr_vm_context *vm_ctx)
>  {
> -	mutex_lock(&vm_ctx->lock);
> -
> -	for (;;) {
> -		struct pvr_gem_object *pvr_obj;
> -		struct drm_gpuva *va;
> -
> -		va =3D drm_gpuva_find_first(&vm_ctx->gpuvm_mgr,
> -					  vm_ctx->gpuvm_mgr.mm_start,
> -					  vm_ctx->gpuvm_mgr.mm_range);
> -		if (!va)
> -			break;
> -
> -		pvr_obj =3D gem_to_pvr_gem(va->gem.obj);
> -
> -		WARN_ON(pvr_vm_unmap_obj_locked(vm_ctx, pvr_obj,
> -						va->va.addr, va->va.range));
> -	}
> +	struct pvr_mmu_op_context mmu_op_ctx;
> +	struct pvr_vm_bind_op bind_op =3D {
> +		.type =3D PVR_VM_BIND_TYPE_UNMAP,
> +		.vm_ctx =3D vm_ctx,
> +		.mmu_op_ctx =3D &mmu_op_ctx,
> +		.device_addr =3D vm_ctx->gpuvm_mgr.mm_start,
> +		.size =3D vm_ctx->gpuvm_mgr.mm_range,
> +		.unlink_vas =3D LIST_HEAD_INIT(bind_op.unlink_vas),
> +	};
> +
> +	/* The full VM range cannot split a VA or require new page tables. */
> +	pvr_mmu_op_context_init(&mmu_op_ctx, vm_ctx->mmu_ctx);
> =20
> +	mutex_lock(&vm_ctx->lock);
> +	WARN_ON(pvr_vm_bind_op_exec(&bind_op));
> +	pvr_vm_bind_op_sync(&bind_op);

[Severity: Medium]
Does calling pvr_vm_bind_op_sync() unconditionally trigger an MMU flush even
when the VM is empty?

Previously, the loop exited when drm_gpuva_find_first() returned NULL.  Now,
because bind_op.type is PVR_VM_BIND_TYPE_UNMAP, pvr_vm_bind_op_sync() calls
pvr_mmu_flush_exec(pvr_dev, true) even when bind_op.unlink_vas is empty.

This happens routinely on teardown, for instance when
pvr_destroy_contexts_for_file() calls pvr_vm_unmap_all() for multiple
contexts sharing a VM.

If another VM has pending deferred map flush flags in
pvr_dev->mmu_flush_cache_flags, pvr_mmu_flush_exec() consumes them, wakes a
runtime-suspended GPU via pvr_kccb_send_cmd() -> pvr_power_get(), and waits
synchronously for the KCCB flush while holding vm_ctx->lock.

Guarding pvr_vm_bind_op_sync() with !list_empty(&bind_op.unlink_vas) would
avoid the spurious flush on empty VMs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-pvr-vm-bin=
d-v3-prep-v1-0-fc2a400f9e83@gmail.com?part=3D6
