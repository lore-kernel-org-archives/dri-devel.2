Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C894D606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 22:28:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jfxi1MD5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4293F10ED4D;
	Sun, 20 Dec 2026 22:28:16 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A965C10ED4D
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 22:28:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A1D82601EE;
 Sun, 20 Dec 2026 22:28:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38DF71F000D9;
 Sun, 20 Dec 2026 22:28:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797805688;
 bh=rLPDVOBwXH89q4EHshjheBwlcoIqRqKb0OYsHt6tYzc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=jfxi1MD5G+qPD3p7p3F5NdOaoGo4VpA/lKz4WmagmgMZASIcyx2vHWN6NKB2+wmGg
 +qMIMq7Pb0zP6vBdp84MkBzu9nx0tLYnYiZ30/QtsJELH4gV7zdc2vTRv3JMA1wA1V
 Sur4YRj9AW/yVg+NxAofg7DcwFZNPZf7Ce7QVykWA6DxVyLyINdMsQ+yTX0zuwWGa2
 0qrQhtK0fefwMugy4uaHhlWMQoYdd/dtFJ5qqE2XF6Vt6HvYBp4AcEHTFKxfDZBg/+
 3/OwHKFbXLDvf2R5n4sMNrtNBn+S0hmzx2Vrc9b01d8N/ng3ZuhQev8k0kuONY/3HS
 dWFKkIZFO4f6Q==
Message-ID: <sashiko-outbox-280686@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 6/9] drm/etnaviv: Don't change the clock of a
 suspended GPU
To: "Christian Gmeiner" <christian.gmeiner@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261220-etnaviv-gpu-freq-trace-v3-6-87db5bb351af@igalia.com>
References: <20261220-etnaviv-gpu-freq-trace-v3-0-87db5bb351af@igalia.com>
 <20261220-etnaviv-gpu-freq-trace-v3-6-87db5bb351af@igalia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 22:28:07 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/etnaviv: unlocked state check in rpm_resume() races with
  gpu_unbind()
- [Medium] drm/etnaviv: irq_handler() fault write races with
  etnaviv_gpu_rpm_suspend()
--

commit 017e121775d75c7e59b366ed8a773fb881bf577f
Author: Christian Gmeiner <cgmeiner@igalia.com>

drm/etnaviv: Don't change the clock of a suspended GPU

This commit replaces the pm_runtime_suspended() check in
etnaviv_gpu_cooling_set_cur_state() with a gpu->state >=3D ETNA_GPU_STATE_R=
ESET
check under gpu->lock, and extends gpu->lock coverage across
etnaviv_gpu_init(), etnaviv_gpu_unbind(), and etnaviv_gpu_rpm_suspend().

> diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etna=
viv/etnaviv_gpu.c
> index 872e0cb61c9e7..fb7013609ea04 100644
> --- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
> +++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c

[ ... ]

> @@ -1877,7 +1881,11 @@ static void etnaviv_gpu_unbind(struct device *dev,=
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
> @@ -1893,6 +1901,8 @@ static void etnaviv_gpu_unbind(struct device *dev, =
struct device *master,
> =20
>  	gpu->drm =3D NULL;
>  	xa_destroy(&gpu->user_fences);
> +
> +	mutex_unlock(&gpu->lock);
>  }
> =20
>  static const struct component_ops gpu_ops =3D {

[Severity: Medium]
Can etnaviv_gpu_rpm_resume() still race with etnaviv_gpu_unbind() and
re-initialize an already unbound GPU?

Runtime PM stays enabled until etnaviv_gpu_platform_remove(), so
pm_runtime_put_sync_suspend() leaves the device suspended in
ETNA_GPU_STATE_IDENTIFIED before gpu->lock is acquired.

A concurrent resume (for example via sysfs power/control) reads gpu->state
unlocked in etnaviv_gpu_rpm_resume(), and etnaviv_gpu_hw_resume() never
re-checks it after taking gpu->lock:

CPU0                              CPU1
etnaviv_gpu_unbind()
  pm_runtime_put_sync_suspend()
                                  etnaviv_gpu_rpm_resume()
                                    etnaviv_gpu_clk_enable()
                                    if (gpu->state =3D=3D ...IDENTIFIED)
                                      etnaviv_gpu_hw_resume()
                                        mutex_lock_killable(&gpu->lock)
  mutex_lock(&gpu->lock)
  gpu->state =3D ...UNKNOWN
  etnaviv_cmdbuf_free()
  gpu->drm =3D NULL
  mutex_unlock(&gpu->lock)
                                        etnaviv_gpu_update_clock()
                                        etnaviv_gpu_hw_init()  <-- WARN_ON

etnaviv_gpu_hw_init() then hits its WARN_ON on ETNA_GPU_STATE_UNKNOWN,
re-enables GPU interrupts on the unbound device, and sets gpu->state back
to ETNA_GPU_STATE_INITIALIZED.  Moving the ETNA_GPU_STATE_IDENTIFIED check
under gpu->lock in etnaviv_gpu_hw_resume() closes this window.

> @@ -2024,10 +2034,11 @@ static int etnaviv_gpu_rpm_suspend(struct device =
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
Can an in-flight MMU fault interrupt overwrite gpu->state after
etnaviv_gpu_rpm_suspend() lowers it and disables the clocks?

Neither etnaviv_gpu_hw_suspend() nor etnaviv_gpu_rpm_suspend() masks
VIVS_HI_INTR_ENBL or calls synchronize_irq(gpu->irq).  Because irq_handler()
writes ETNA_GPU_STATE_FAULT without gpu->lock, it can interleave with
runtime suspend:

CPU0                              CPU1 (<hardirq>)
etnaviv_gpu_rpm_suspend()
  mutex_lock(&gpu->lock)
  etnaviv_gpu_hw_suspend()
  gpu->state =3D ...IDENTIFIED
  mutex_unlock(&gpu->lock)
  etnaviv_gpu_clk_disable()
                                  irq_handler()
                                    dump_mmu_fault()
                                    gpu->state =3D ...FAULT  <-- clocks off

That leaves the suspended, clock-gated GPU in ETNA_GPU_STATE_FAULT, so
etnaviv_gpu_cooling_set_cur_state() sees gpu->state >=3D ETNA_GPU_STATE_RES=
ET
and writes VIVS_HI_CLOCK_CONTROL with clocks off, risking a bus abort or
SoC hang.

On the next resume, etnaviv_gpu_rpm_resume() also skips
etnaviv_gpu_hw_resume() because gpu->state is not ETNA_GPU_STATE_IDENTIFIED.

Later commit "drm/etnaviv: Change the GPU clock between jobs" narrows the
cooling check to ETNA_GPU_STATE_INITIALIZED, but irq_handler() still races
with clock disable and leaves the state at ETNA_GPU_STATE_FAULT.  Masking
interrupts and calling synchronize_irq(gpu->irq) before suspend avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-etnaviv-gp=
u-freq-trace-v3-0-87db5bb351af@igalia.com?part=3D6
