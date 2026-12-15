Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F938606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 08:33:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jURikmIv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E87AB10E6B0;
	Tue, 15 Dec 2026 08:33:32 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 00FA210E6B0
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 08:33:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id AF95E441B8;
 Tue, 15 Dec 2026 08:33:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 816401F00936;
 Tue, 15 Dec 2026 08:33:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797323605;
 bh=1rdYpDYvcHQky8nVzZWw81IzulfBW9PfnGI3pFReuOQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=jURikmIvSB7ENZgcjFAQoxMR3XkBgI2Ky14jCpNfzhk/1U27yBQKtj1gEDzEcTkqW
 64mMgwGE4YUa1Xo4tuZmvufQHH+duV99l/2BRqKeS3bpdh2NTp/cbu1gmZGbJgN0Q4
 m+PHhPb0yeU1Oxmgo0XqMMx51qL2DO+KfvX50AEnM1gOdPrhtWU1wiikUD7zR4K9oQ
 iw+IglASLRfNe0tg0+KDCpdIs5F1vcmO2vzVjRAG8Fikng+HN8rvEvecAqHjizXPvU
 hxFfxBWXY4iNzcEXTYkah0rsWaPwQ/Uu3uooBmfRewyElrooSjienjOgELYVrxB2c8
 HK5YTBm2M5UHQ==
Message-ID: <sashiko-outbox-270217@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/6] drm/msm/a6xx: free the preemption and
 pwrup_reglist buffers on destroy
To: "Yuanjie Yang" <yuanjie.yang@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261215-dpu_unbind_rebind_display-v2-4-c54133fdf882@oss.qualcomm.com>
References: <20261215-dpu_unbind_rebind_display-v2-0-c54133fdf882@oss.qualcomm.com>
 <20261215-dpu_unbind_rebind_display-v2-4-c54133fdf882@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 08:33:25 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/msm/a6xx: a6xx_destroy() frees BOs while worker and IRQ
  are still active
--

commit 98e6962edbf79e0cae21d36d98f3aeef899f82b1
Author: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>

drm/msm/a6xx: free the preemption and pwrup_reglist buffers on destroy

This commit frees all preemption buffers and shuts down preempt_timer in
a6xx_preempt_fini(), calls it alongside releasing pwrup_reglist_bo in
a6xx_destroy(), and avoids re-allocating pwrup_reglist_bo in
a6xx_ucode_load().

> diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/=
adreno/a6xx_gpu.c
> index 32d09626d379d..dfdcf6c99f0b4 100644
> --- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
> +++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c

[ ... ]

> @@ -2364,6 +2367,8 @@ static void a6xx_destroy(struct msm_gpu *gpu)
>  	struct adreno_gpu *adreno_gpu =3D to_adreno_gpu(gpu);
>  	struct a6xx_gpu *a6xx_gpu =3D to_a6xx_gpu(adreno_gpu);
> =20
> +	a6xx_preempt_fini(gpu);
> +
>  	if (a6xx_gpu->sqe_bo) {
>  		msm_gem_unpin_iova(a6xx_gpu->sqe_bo, gpu->vm);
>  		drm_gem_object_put(a6xx_gpu->sqe_bo);
> @@ -2376,6 +2381,8 @@ static void a6xx_destroy(struct msm_gpu *gpu)
> =20
>  	msm_gem_kernel_put(a6xx_gpu->shadow_bo, gpu->vm);
> =20
> +	msm_gem_kernel_put(a6xx_gpu->pwrup_reglist_bo, gpu->vm);
> +
>  	a6xx_llc_slices_destroy(a6xx_gpu);
> =20
>  	adreno_gpu_cleanup(adreno_gpu);
> diff --git a/drivers/gpu/drm/msm/adreno/a6xx_preempt.c b/drivers/gpu/drm/=
msm/adreno/a6xx_preempt.c
> index 1ce224a347cc2..35f6204f47619 100644
> --- a/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
> +++ b/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
> @@ -368,8 +368,18 @@ void a6xx_preempt_fini(struct msm_gpu *gpu)
>  	struct a6xx_gpu *a6xx_gpu =3D to_a6xx_gpu(adreno_gpu);
>  	int i;
> =20
> -	for (i =3D 0; i < gpu->nr_rings; i++)
> +	if (a6xx_gpu->preempt_timer.function)
> +		timer_shutdown_sync(&a6xx_gpu->preempt_timer);
> +
> +	for (i =3D 0; i < gpu->nr_rings; i++) {
>  		msm_gem_kernel_put(a6xx_gpu->preempt_bo[i], gpu->vm);
> +		a6xx_gpu->preempt_bo[i] =3D NULL;
> +		msm_gem_kernel_put(a6xx_gpu->preempt_smmu_bo[i], gpu->vm);
> +		a6xx_gpu->preempt_smmu_bo[i] =3D NULL;
> +	}
> +
> +	msm_gem_kernel_put(a6xx_gpu->preempt_postamble_bo, gpu->vm);
> +	a6xx_gpu->preempt_postamble_bo =3D NULL;
>  }
> =20
>  void a6xx_preempt_init(struct msm_gpu *gpu)

[Severity: Medium]
Can recover_worker() still access the freed preemption and pwrup_reglist
BOs while a6xx_destroy() is tearing them down?

When a preemption is in flight at unbind, adreno_unbind() calls
adreno_system_suspend(), which times out with -EBUSY, resumes the DRM
scheduler, and still proceeds into a6xx_destroy() with the GPU active.
timer_shutdown_sync() prevents preempt_timer from re-arming, but it does
not flush gpu->recover_work or stop gpu->worker, which is only destroyed
later in adreno_gpu_cleanup() -> msm_gpu_cleanup().

CPU0                              CPU1
adreno_unbind()
  adreno_system_suspend() -> -EBUSY
                                  <softirq: a6xx_preempt_timer()>
                                    msm_trigger_recovery()
                                      kthread_queue_work(recover_work)
  a6xx_destroy()
    a6xx_preempt_fini()
      timer_shutdown_sync(...)
      msm_gem_kernel_put(...)
      preempt_bo[i] =3D NULL
                                  recover_worker()
                                    a6xx_recover()
                                      ...
                                      a6xx_preempt_record_reset()
                                        preempt_bo[i]->size <-- NULL deref
    adreno_gpu_cleanup()
      msm_gpu_cleanup()
        kthread_destroy_worker(...)

This causes a NULL pointer dereference on a6xx_gpu->preempt_bo[i]->size
and use-after-free writes through the unmapped vmap pointers.

In addition, gpu->irq is registered with devm_request_irq() and stays
enabled throughout a6xx_destroy(), so a6xx_preempt_irq() ->
a6xx_preempt_trigger() can still dereference unmapped BO vmaps and
program unmapped IOVAs into active CP hardware.  Because
adreno_system_suspend() calls resume_scheduler() on -EBUSY, the DRM
schedulers and ring hangcheck timers also remain active until
msm_gpu_cleanup() tears down the rings.

Disabling gpu->irq and draining gpu->worker and the ring schedulers
before freeing the BOs would close this teardown race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-dpu_unbind=
_rebind_display-v2-0-c54133fdf882@oss.qualcomm.com?part=3D4
