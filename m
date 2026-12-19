Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B786C606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 21:56:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=avyN5V4f
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2A03B10F47D;
	Sat, 19 Dec 2026 21:56:06 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BDBC210F47D
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 21:55:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 775B844614;
 Sat, 19 Dec 2026 21:55:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4708C1F000D9;
 Sat, 19 Dec 2026 21:55:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797717359;
 bh=qoJrBPVQGPd6HneZwtGjGWe9ip0JmyECpVv94ONv+Wc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=avyN5V4fjaBCbMcwN3LZ4ss8IBkrcuPqkHsYkmkuw/gXaG6XJCDFqFxw8r3UXTIlU
 09e5jRRFoxObD4u0PzIzT1alLa0ht8vfsmTsrEogFfCQXZTfpLUg1rzx1V/QP2Tkw+
 pcibPyiziWdClEi/2Vrx5qMlEBxKM7XYEPwiajFK7Mati7vMC1gCjB9IC+B1SXqPhe
 pMC/p7e/aKa6B7ZNHeFtZ3KjANiFD7oeoZ00f9hrpEblyPg8BsGwZyDFJvvXtIXWQR
 XLqnHtr9mUHZCd6KWKfucnKdsSnm+K5wwyP4XW+LVNiAINBJ6Guh15b4ViDIxH94NY
 D8yrECIYEwvpQ==
Message-ID: <sashiko-outbox-279849@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/7] drm/etnaviv: Don't change the clock of a
 suspended GPU
To: "Christian Gmeiner" <christian.gmeiner@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261219-etnaviv-gpu-freq-trace-v2-4-3cbae1b35172@igalia.com>
References: <20261219-etnaviv-gpu-freq-trace-v2-0-3cbae1b35172@igalia.com>
 <20261219-etnaviv-gpu-freq-trace-v2-4-3cbae1b35172@igalia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 21:55:58 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/etnaviv: irq_handler() fault write races with
  etnaviv_gpu_rpm_suspend()
- [Medium] drm/etnaviv: unlocked state check in rpm_resume() races with
  gpu_unbind()
--

commit 4c61a8e22c82a9f92720b7f4b5432fe14f639831
Author: Christian Gmeiner <cgmeiner@igalia.com>

drm/etnaviv: Don't change the clock of a suspended GPU

This commit replaces the pm_runtime_suspended() check in
etnaviv_gpu_cooling_set_cur_state() with a gpu->state >=3D ETNA_GPU_STATE_R=
ESET
check under gpu->lock, and extends gpu->lock coverage across
etnaviv_gpu_init(), etnaviv_gpu_unbind(), and etnaviv_gpu_rpm_suspend().

> diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etna=
viv/etnaviv_gpu.c
> index 3e35516c870e5..eacc497e6b363 100644
> --- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
> +++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c

[ ... ]

> @@ -1873,7 +1877,11 @@ static void etnaviv_gpu_unbind(struct device *dev,=
 struct device *master,
>  	if (IS_ENABLED(CONFIG_PM)) {
>  		pm_runtime_get_sync(gpu->dev);
>  		pm_runtime_put_sync_suspend(gpu->dev);
> -	} else {
> +	}
> +
> +	mutex_lock(&gpu->lock);
> +
> +	if (!IS_ENABLED(CONFIG_PM)) {
>  		etnaviv_gpu_hw_suspend(gpu);
>  		etnaviv_gpu_clk_disable(gpu);
>  	}
> @@ -1889,6 +1897,8 @@ static void etnaviv_gpu_unbind(struct device *dev, =
struct device *master,
> =20
>  	gpu->drm =3D NULL;
>  	xa_destroy(&gpu->user_fences);
> +
> +	mutex_unlock(&gpu->lock);
>  }

[Severity: Medium]
Can etnaviv_gpu_rpm_resume() race with etnaviv_gpu_unbind() and re-initiali=
ze
an unbound GPU?

Runtime PM stays enabled across component unbind (pm_runtime_disable() only
runs later in etnaviv_gpu_platform_remove()), so a sysfs write to
power/control can trigger etnaviv_gpu_rpm_resume() right after
pm_runtime_put_sync_suspend() returns.

etnaviv_gpu_rpm_resume() checks gpu->state =3D=3D ETNA_GPU_STATE_IDENTIFIED
without holding gpu->lock, and etnaviv_gpu_hw_resume() acquires gpu->lock
without re-checking gpu->state:

CPU0                                  CPU1
etnaviv_gpu_unbind()
  pm_runtime_put_sync_suspend()
                                      etnaviv_gpu_rpm_resume()
                                        if (gpu->state =3D=3D
                                            ETNA_GPU_STATE_IDENTIFIED)
  mutex_lock(&gpu->lock)
  gpu->state =3D ETNA_GPU_STATE_UNKNOWN
  ... (tear down resources) ...
  mutex_unlock(&gpu->lock)
                                        etnaviv_gpu_hw_resume()
                                          mutex_lock_killable(&gpu->lock)
                                          etnaviv_gpu_hw_init()  <-- WARN_ON

etnaviv_gpu_hw_init() then hits WARN_ON on ETNA_GPU_STATE_UNKNOWN, re-enabl=
es
interrupts via VIVS_HI_INTR_ENBL, and sets gpu->state back to
ETNA_GPU_STATE_INITIALIZED after GPU resources have been torn down.  Taking
gpu->lock before checking gpu->state in etnaviv_gpu_rpm_resume() (or
re-checking it inside etnaviv_gpu_hw_resume() under gpu->lock) would close
this race.

[ ... ]

> @@ -2020,10 +2030,11 @@ static int etnaviv_gpu_rpm_suspend(struct device =
*dev)
>  		return -EBUSY;
>  	}
> =20
> +	mutex_lock(&gpu->lock);
>  	etnaviv_gpu_hw_suspend(gpu);
> -
>  	if (gpu->state > ETNA_GPU_STATE_IDENTIFIED)
>  		gpu->state =3D ETNA_GPU_STATE_IDENTIFIED;
> +	mutex_unlock(&gpu->lock);
> =20
>  	return etnaviv_gpu_clk_disable(gpu);
>  }

[Severity: Medium]
Can an in-flight irq_handler() overwrite gpu->state to ETNA_GPU_STATE_FAULT
after etnaviv_gpu_rpm_suspend() lowers it and disables clocks?

Neither etnaviv_gpu_hw_suspend() nor etnaviv_gpu_rpm_suspend() masks
VIVS_HI_INTR_ENBL or calls synchronize_irq(gpu->irq), and irq_handler() sets
gpu->state =3D ETNA_GPU_STATE_FAULT without holding gpu->lock:

CPU0                                  CPU1 (<hardirq>)
etnaviv_gpu_rpm_suspend()             irq_handler()
  mutex_lock(&gpu->lock)                dump_mmu_fault(gpu)
  etnaviv_gpu_hw_suspend(gpu)
  gpu->state =3D ETNA_GPU_STATE_IDENTIFIED
  mutex_unlock(&gpu->lock)
  etnaviv_gpu_clk_disable(gpu)
                                        gpu->state =3D ETNA_GPU_STATE_FAULT
                                          <-- clocks off, state >=3D RESET

Because ETNA_GPU_STATE_FAULT is >=3D ETNA_GPU_STATE_RESET, a subsequent
etnaviv_gpu_cooling_set_cur_state() calls etnaviv_gpu_update_clock() on a
clock-gated GPU, which can cause a bus abort or hang.  On the next resume,
etnaviv_gpu_rpm_resume() also skips etnaviv_gpu_hw_resume() because
gpu->state is no longer ETNA_GPU_STATE_IDENTIFIED.

Commit "drm/etnaviv: Change the GPU clock between jobs" later removes the
cooling clock write in ETNA_GPU_STATE_FAULT, but the unlocked state overwri=
te
and skipped resume remain.  Masking VIVS_HI_INTR_ENBL and calling
synchronize_irq(gpu->irq) before lowering gpu->state and disabling clocks
would prevent irq_handler() from racing with suspend.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-etnaviv-gp=
u-freq-trace-v2-0-3cbae1b35172@igalia.com?part=3D4
