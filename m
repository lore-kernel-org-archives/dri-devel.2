Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D906606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 12:41:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GQdxfHfS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6ACF410E974;
	Fri, 11 Dec 2026 12:41:16 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4E97A10E974
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 12:41:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6C02662A1E;
 Fri, 11 Dec 2026 12:41:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1001F1F0092B;
 Fri, 11 Dec 2026 12:41:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796992868;
 bh=EKIiy5dAEHOd5Dd/3c780iRbdsAhzDVA8P/HddX1NXY=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=GQdxfHfSnxQHvPJUBYxIi2BeYZYmxC1kpaj+XwRnwqm0ls8rh0EUqeWZWuhNk9Sx7
 VLEcCfVs/vYOUy7IFVQlh6PDK4IgByEQwvN7GKfFPg9osYVZbcJ3gFTuRzR+ohp9Wm
 FiV3hR+3+3TihEn8FehVPHdvbkIBXUdJW5MBGM4psfU6SftWuKPzw+hnIH5/YL3dNj
 J41HrEShAzOrEKwkYXUHwYR3vlz5eHvAJgK2hjsRrjYZP7OTS0d0KuIKwUqNqyvuNa
 rkW5deEH4X7BoC0MBRZgiWjCs+9tboU23y/ZlUhmfmlBLKiON+3bF+2RLuu8lMESnK
 YznLliPpKPavw==
Message-ID: <sashiko-outbox-263416@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/v3d: initialize the core count before the IRQs
 are armed
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261211122527.1170941-1-yuanfuxie@stu.pku.edu.cn>
References: <sashiko-outbox-263053@kernel.org>
 <20261211122527.1170941-1-yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 12:41:07 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/v3d: cancel_work_sync() on uninitialized work on probe
  error
- [Medium] drm/v3d: devm IRQ handlers stay active after suspend on probe
  error
--

commit 86a53fce1d212f9f6903e1aa86d6e00c1d48925b
Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

drm/v3d: initialize the core count before the IRQs are armed

This commit moves v3d_irq_init() in v3d_platform_drm_probe() after reading
the identification registers and re-running v3d_irq_enable(), and calls
v3d_power_suspend() on the error path when CONFIG_PM is disabled.

Link: https://lore.kernel.org/r/20261211091933.557855-1-yuanfuxie@stu.pku.e=
du.cn

> diff --git a/drivers/gpu/drm/v3d/v3d_drv.c b/drivers/gpu/drm/v3d/v3d_drv.c
> index b790be8a7face..c2a5508892500 100644
> --- a/drivers/gpu/drm/v3d/v3d_drv.c
> +++ b/drivers/gpu/drm/v3d/v3d_drv.c
> @@ -371,10 +371,6 @@ static int v3d_platform_drm_probe(struct platform_de=
vice *pdev)
>  	if (IS_ERR(v3d->clk))
>  		return dev_err_probe(dev, PTR_ERR(v3d->clk), "Failed to get V3D clock\=
n");
> =20
> -	ret =3D v3d_irq_init(v3d);
> -	if (ret)
> -		return ret;
> -
>  	v3d_perfmon_init(v3d);
> =20
>  	v3d->mmu_scratch =3D dma_alloc_wc(dev, 4096, &v3d->mmu_scratch_paddr,

[ ... ]

> @@ -439,6 +435,12 @@ static int v3d_platform_drm_probe(struct platform_de=
vice *pdev)
>  	ident3 =3D V3D_READ(V3D_HUB_IDENT3);
>  	v3d->rev =3D V3D_GET_FIELD(ident3, V3D_HUB_IDENT3_IPREV);
> =20
> +	v3d_irq_enable(v3d);
> +
> +	ret =3D v3d_irq_init(v3d);
> +	if (ret)
> +		goto runtime_pm_put;

[Severity: Medium]
Can moving v3d_irq_init() here cause cancel_work_sync() to run on an
uninitialized v3d->overflow_mem_work if dma_set_mask_and_coherent() fails?

v3d->overflow_mem_work is only initialized via INIT_WORK() inside
v3d_irq_init().  If dma_set_mask_and_coherent() fails, runtime_pm_put runs
v3d_power_suspend() -> v3d_irq_disable() -> cancel_work_sync() on the
zeroed work_struct, hitting WARN_ON(!work->func) in __flush_work().

On the same error path, v3d->cores is also still zero, so v3d_irq_disable()
skips masking and clearing core interrupts.  Initializing overflow_mem_work
before powering on the device would avoid the uninitialized work teardown.

[ ... ]

> @@ -459,6 +461,8 @@ static int v3d_platform_drm_probe(struct platform_dev=
ice *pdev)
>  	drm_dev_unregister(drm);
>  runtime_pm_put:
>  	pm_runtime_put_sync_suspend(dev);
> +	if (!IS_ENABLED(CONFIG_PM))
> +		v3d_power_suspend(dev);
>  gem_destroy:
>  	v3d_gem_destroy(drm);
>  dma_free:

[Severity: Medium]
Can the devm_request_irq() handlers still run after v3d_power_suspend()
powers off the GPU on the probe error path?

v3d_irq_init() uses devm_request_irq() with IRQF_SHARED, so free_irq() does
not run until devres_release_all() after v3d_platform_drm_probe() returns.
If probe fails after an IRQ is registered (for example in v3d_irq_init() or
drm_dev_register()), runtime_pm_put suspends the GPU while IRQs stay armed:

v3d_platform_drm_probe()
  v3d_irq_init()            /* devm_request_irq(..., IRQF_SHARED) */
  ...
  runtime_pm_put:
    v3d_power_suspend()     /* cancel_work_sync(), SMS off, clk off */
    <hardirq>
      v3d_irq()
        V3D_CORE_READ(...)  <-- unpowered MMIO access
        schedule_work(&v3d->overflow_mem_work)
  v3d_gem_destroy()
  return ret
devres_release_all()        /* free_irq(), frees v3d */

A shared interrupt in this window (or free_irq() under CONFIG_DEBUG_SHIRQ)
runs v3d_irq() against unclocked hardware, risking a bus fault.

If the unpowered read returns non-zero, v3d_irq() also reschedules
v3d->overflow_mem_work after cancel_work_sync() (causing a use-after-free
once v3d is freed) and dereferences NULL queue->active_job.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211122527.1170=
941-1-yuanfuxie@stu.pku.edu.cn?part=3D1
