Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 712CA606A325
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 15:55:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dwmjtwz7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D3B2610E076;
	Thu, 10 Dec 2026 15:55:24 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 300DE112C43
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 15:55:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8DB3E62F84;
 Thu, 10 Dec 2026 15:55:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 318841F00A18;
 Thu, 10 Dec 2026 15:55:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796918117;
 bh=Ek0QnSMpNKmIAnkLGsu98Ikzo0wJc1GLyPjdSFtigRg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Dwmjtwz7qjRzuwIEPLmQJZ1dIBvUahiE8Upow+3YG0kR/GAJmGYM6OzDlnneoW4K6
 NWwOKOzbk+g6I+mj/MiYFphYpWZvbFkkb5uNUiuxDZmVNkpwtSyBApeq49DXLhtRGY
 H4HixrxTxTmSp+6J59ihAfJMV5jxdG+lvnKcqdOfrHBGBgOMx8P7N3w0aBZ4fXfks+
 TrVC4ECxpHjz0dXvadKtpNmkV4t2/nu01sT8GCYxmlqz0OuJ4uDEcucwAJkOdy6Hdt
 2dgkz55IV8lFyFHY8lIX6vSb+sEwPRGqG68mo24dSqUFNJiHushqpGwXmxrFSit3Fm
 98phd+eoWf+Jw==
Message-ID: <sashiko-outbox-261523@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] drm/msm/a6xx: Set the GMU up again when
 restoring from hibernation
To: "Abel Vesa" <abel.vesa@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261210-b4-drm-msm-a6xx-rsc-restore-hibernation-v2-2-8926bd171780@oss.qualcomm.com>
References: <20261210-b4-drm-msm-a6xx-rsc-restore-hibernation-v2-0-8926bd171780@oss.qualcomm.com>
 <20261210-b4-drm-msm-a6xx-rsc-restore-hibernation-v2-2-8926bd171780@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 15:55:16 +0000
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

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] drm/msm/a6xx: a6xx_gmu_resume() allows GMU_WARM_BOOT after
  hibernation restore
- [Medium] drm/msm/a6xx: GMU-wrapper and RGMU GPUs skip zap shader
  reload on restore
- [Medium] drm/msm/a6xx: a6xx_gmu_restored() ignores
  a6xx_gmu_acd_notify() failure
- [Medium] drm/msm/a6xx: a6xx_zap_shader_init() skips PAS shutdown if
  zap_loaded is false
- [Medium] drm/msm/a6xx: a6xx_destroy() omits qcom_pas_shutdown() for
  per-GPU zap_loaded
- [Medium] drm/msm/a6xx: zap shader reload races storage resume in
  dpm_resume()
--

commit 5cd06c8c01cb80f0303f3e8763a9e9fd407c98e1
Author: Abel Vesa <abel.vesa@oss.qualcomm.com>

drm/msm/a6xx: Set the GMU up again when restoring from hibernation

This commit adds a hibernation restore callback for Adreno A6xx/A7xx/A8xx
GPUs to re-synchronize the RSC sleep state, re-program RPMH/PDC sequences,
re-run GMU secure init, re-notify AOSS of ACD state, and reload the zap
shader on the next resume.

> diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/=
adreno/a6xx_gmu.c
> index 48f61b62b58a1..2ef02f092bdde 100644
> --- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
> +++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c

[ ... ]

> @@ -1328,6 +1356,55 @@ static int a6xx_gmu_gxpd_put(struct a6xx_gmu *gmu)
>  	return 0;
>  }
> =20
> +static int a6xx_gmu_acd_notify(struct a6xx_gmu *gmu);
> +
> +/*
> + * Restoring a hibernation image usually follows a power cycle, but not =
always:
> + * an aborted hibernation goes through the restore callbacks as well. Se=
t up on
> + * the next resume what may be lost, and check the state of the RSC then.
> + */
> +void a6xx_gmu_restore(struct adreno_gpu *adreno_gpu)
> +{
> +	struct a6xx_gpu *a6xx_gpu =3D to_a6xx_gpu(adreno_gpu);
> +
> +	if (adreno_has_gmu_wrapper(adreno_gpu))
> +		return;
> +
> +	a6xx_gpu->zap_reload =3D true;
> +	set_bit(GMU_STATUS_RESTORED, &a6xx_gpu->gmu.status);
> +}

[Severity: Medium]
As reported by Akhil P Oommen on RFC [1], should GMU-wrapper and RGMU GPUs
still set a6xx_gpu->zap_reload on restore?

GPUs using a6xx_gmuwrapper_funcs (such as A610, A612, and A702) still load a
zap shader and submit CP_SET_SECURE_MODE in hw_init() before the
adreno_has_gmu_wrapper() early return.  Because a6xx_gmuwrapper_funcs omits
.restore and a6xx_gmu_restore() returns early for GMU wrappers before setti=
ng
zap_reload, a6xx_zap_shader_init() leaves zap_loaded true after a power cyc=
le
and skips reloading the wiped zap shader, causing hw_init() to fail or hang.

> +/* Called with the GMU clocks on, before anything relies on the state be=
low */
> +static void a6xx_gmu_restored(struct a6xx_gpu *a6xx_gpu)
> +{
> +	struct a6xx_gmu *gmu =3D &a6xx_gpu->gmu;
> +	u32 val;
> +
> +	if (!test_and_clear_bit(GMU_STATUS_RESTORED, &gmu->status))
> +		return;
> +
> +	/*
> +	 * The RSC is asleep if it was put to sleep, by us before an aborted
> +	 * hibernation or by the kernel that loaded the image, and then it only
> +	 * needs to be woken up. If it is not, it went through a power cycle
> +	 * and lost its sequence too.
> +	 */
> +	val =3D gmu_read_rscc(gmu, REG_A6XX_GPU_RSCC_RSC_STATUS0_DRV0);
> +	dev_dbg(gmu->dev, "restored, RSC status %#x\n", val);
> +	if (val & a6xx_rsc_sleep_mask(gmu)) {
> +		set_bit(GMU_STATUS_PDC_SLEEP, &gmu->status);
> +	} else {
> +		clear_bit(GMU_STATUS_PDC_SLEEP, &gmu->status);
> +		a6xx_gmu_rpmh_program(gmu);
> +	}
> +
> +	/* Redoing these is harmless if they survived */
> +	clear_bit(GMU_STATUS_SECURE_INIT, &gmu->status);
> +	/* The AOSS assumes ACD to be disabled after a reset */
> +	if (gmu->acd_table.enable_by_level)
> +		a6xx_gmu_acd_notify(gmu);
> +}

[Severity: Medium]
Should a6xx_gmu_restored() propagate an error from a6xx_gmu_acd_notify()
instead of discarding it?

If qmp_send() fails here, a6xx_gmu_resume() continues into a6xx_hfi_start()
-> a6xx_hfi_enable_acd() and enables ACD on the GMU while AOSS still assumes
ACD is disabled after reset.  Because GMU_STATUS_RESTORED was already clear=
ed
at the top of the function, later resumes will not retry the AOSS
notification either.  Returning the error to a6xx_gmu_resume() (and only
clearing GMU_STATUS_RESTORED on success, or tracking ACD state in a separate
status bit) would avoid enabling ACD out of sync with AOSS.

> @@ -1353,6 +1430,8 @@ int a6xx_gmu_resume(struct a6xx_gpu *a6xx_gpu)
>  	if (ret)
>  		goto rpm_put;
> =20
> +	a6xx_gmu_restored(a6xx_gpu);
> +
>  	ret =3D a6xx_gmu_secure_init(a6xx_gpu);
>  	if (ret)
>  		goto disable_clk;

[Severity: High]
Can a6xx_gmu_resume() erroneously pick GMU_WARM_BOOT here when the kernel
that loaded the hibernation image initialized the GPU?

When the loader kernel runs a6xx_gmu_fw_start(), it sets
REG_A7XX_CX_MISC_TCM_RET_CNTL (on A7xx/A8xx) or REG_A6XX_GMU_GENERAL_7 (on
legacy A6xx) to 1.  On the restored kernel's first resume, a6xx_gmu_resume()
reads that register and selects GMU_WARM_BOOT, so a6xx_gmu_fw_start() skips
a6xx_gmu_fw_load():

drivers/gpu/drm/msm/adreno/a6xx_gmu.c:a6xx_gmu_resume() {
	...
	if (adreno_is_a7xx(adreno_gpu) || adreno_is_a8xx(adreno_gpu)) {
		status =3D a6xx_cx_misc_read(a6xx_gpu, REG_A7XX_CX_MISC_TCM_RET_CNTL) =3D=
=3D 1 ?
			GMU_WARM_BOOT : GMU_COLD_BOOT;
	} else if (gmu->legacy) {
		status =3D gmu_read(gmu, REG_A6XX_GMU_GENERAL_7) =3D=3D 1 ?
			GMU_WARM_BOOT : GMU_COLD_BOOT;
	...
}

That leaves the loader kernel's ITCM/DTCM state paired with the restored
kernel's DRAM buffers (icache, dcache, dummy, hfi).  If the hibernated kern=
el
never opened DRM before hibernating, its gmu->icache and gmu->dummy BOs are
still zero-filled, leading to GMU firmware faults and GPU lockups.  Forcing
GMU_COLD_BOOT when GMU_STATUS_RESTORED was set would reload both TCM and the
DRAM firmware regions.

[ ... ]

> diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/=
adreno/a6xx_gpu.c
> index b28874ef95769..49464a015de92 100644
> --- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
> +++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c

[ ... ]

> @@ -1134,15 +1135,28 @@ static int a6xx_ucode_load(struct msm_gpu *gpu)
> =20
>  int a6xx_zap_shader_init(struct msm_gpu *gpu)
>  {
> -	static bool loaded;
> +	struct a6xx_gpu *a6xx_gpu =3D to_a6xx_gpu(to_adreno_gpu(gpu));
>  	int ret;
> =20
> -	if (loaded)
> +	/*
> +	 * After a hibernation restore the zap shader is gone if the hardware
> +	 * was power cycled, but not if hibernation was aborted. Shut it down
> +	 * either way, so that it can be loaded again.
> +	 */
> +	if (a6xx_gpu->zap_reload) {
> +		a6xx_gpu->zap_reload =3D false;
> +		if (a6xx_gpu->zap_loaded) {
> +			qcom_pas_shutdown(GPU_PAS_ID);
> +			a6xx_gpu->zap_loaded =3D false;
> +		}
> +	}

[Severity: Medium]
Does gating qcom_pas_shutdown(GPU_PAS_ID) on a6xx_gpu->zap_loaded miss the
case where the loader kernel authenticated the zap shader?

If the system hibernated after adreno_bind() but before any DRM client open=
ed
the GPU, zap_loaded is false in the hibernation image.  If the boot kernel
opened the GPU while restoring the image, GPU_PAS_ID is still authenticated
and XPU-locked in TrustZone, so skipping qcom_pas_shutdown() causes
adreno_zap_shader_load() -> zap_shader_load_mdt() -> qcom_mdt_load() to wri=
te
into XPU-protected memory and fail or trigger an XPU violation.

> +
> +	if (a6xx_gpu->zap_loaded)
>  		return 0;
> =20
>  	ret =3D adreno_zap_shader_load(gpu, GPU_PAS_ID);
> =20
> -	loaded =3D !ret;
> +	a6xx_gpu->zap_loaded =3D !ret;
>  	return ret;
>  }

[Severity: Medium]
Now that zap_loaded lives on struct a6xx_gpu instead of a static variable,
should a6xx_destroy() call qcom_pas_shutdown(GPU_PAS_ID) when zap_loaded is
true?

On a component unbind/rebind cycle, adreno_unbind() frees struct a6xx_gpu v=
ia
a6xx_destroy() without shutting down GPU_PAS_ID in TrustZone.  The newly
bound struct a6xx_gpu starts with zap_loaded =3D=3D false and zap_reload =
=3D=3D false,
so the next hw_init() tries to reload the zap shader while GPU_PAS_ID is
still authenticated in TrustZone.

[ ... ]

> diff --git a/drivers/gpu/drm/msm/adreno/adreno_device.c b/drivers/gpu/drm=
/msm/adreno/adreno_device.c
> index eb96a2b35518b..becce6f239302 100644
> --- a/drivers/gpu/drm/msm/adreno/adreno_device.c
> +++ b/drivers/gpu/drm/msm/adreno/adreno_device.c
> @@ -403,8 +403,28 @@ static int adreno_system_resume(struct device *dev)
>  	return pm_runtime_force_resume(dev);
>  }
> =20
> +static int adreno_system_restore(struct device *dev)
> +{
> +	struct msm_gpu *gpu =3D dev_to_gpu(dev);
> +	struct adreno_gpu *adreno_gpu;
> +
> +	if (!gpu)
> +		return 0;
> +
> +	adreno_gpu =3D to_adreno_gpu(gpu);
> +	if (adreno_gpu->funcs->restore)
> +		adreno_gpu->funcs->restore(adreno_gpu);
> +
> +	return adreno_system_resume(dev);
> +}

[Severity: Medium]
Can reloading the zap shader here race with storage resume during
dpm_resume(PMSG_RESTORE)?

adreno_system_resume() restarts drm_sched's submit_wq, which is not
WQ_FREEZABLE.  If any GPU job remained queued in a scheduler entity across
hibernation, a kworker can immediately run it while backing storage devices
are still suspended:

dpm_resume(PMSG_RESTORE)             kworker (sched->submit_wq)
adreno_system_restore()
  a6xx_gmu_restore()
    zap_reload =3D true
  adreno_system_resume()
    drm_sched_wqueue_start()
                                     msm_job_run() -> msm_gpu_submit()
                                       ... -> a6xx_zap_shader_init()
                                         qcom_mdt_load()
                                           request_firmware_into_buf()
                                             <-- uncached rootfs read before
                                                 storage has resumed

For split-MDT zap shaders (.mdt plus .bXX segments), mdt_load_split_segment=
()
calls request_firmware_into_buf(), which passes FW_OPT_NOCACHE and bypasses
the suspend firmware cache.  If that filesystem read fails, hw_init() retur=
ns
early without releasing GMU_OOB_GPU_SET, and msm_gpu_submit() ignores the
msm_gpu_hw_init() error and submits commands to a GPU still in secure mode.

[1] https://lore.kernel.org/r/4d591c0a-8488-4293-b2f2-fb77d87a5d5b@oss.qual=
comm.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-b4-drm-msm=
-a6xx-rsc-restore-hibernation-v2-0-8926bd171780@oss.qualcomm.com?part=3D2
