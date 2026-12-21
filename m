Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46D8C606A339
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 09:33:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OnqGFv7U
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 96D6C10F4A3;
	Mon, 21 Dec 2026 09:33:45 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E9AFF10F4A7
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:33:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0961361CF4;
 Mon, 21 Dec 2026 09:33:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0F2F1F000DA;
 Mon, 21 Dec 2026 09:33:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797845618;
 bh=c5mLF4dnZ3u0ZlXAUgg8OdlIxyubKPfBUSl5ASHy2tE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=OnqGFv7UlXBmaYAay8dlSKQhMYEtSJYosVpo0JNEfgwiqhvFNbGO3RsAIZgflaH7J
 wOEh0j9GOWMx5rwR9QeFJ3och1wN68tFDC0cXY/70D9+qqNv+LA7ksJLIyn8T2ch8o
 /UBdEpSwcCfXqgEE3dQAcD/J4stq/Iho//e0e7h4bJJXeHbvjWmLX8XJ7O2GSueR4P
 UH6pTW6Hwcx0b9qOkcjv3wzUA/57Hxk0KeSI71MdJyb/IY4s6MYUGtvdpnMLRvmKSp
 weXZwKcbFKepk5UEZYpYiO8iiN+ffpNwieGFVTiZqYHmdo4F8pZngEkdr7tIFkl++t
 LhVnCPaa0JUKQ==
Message-ID: <sashiko-outbox-281345@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/9] drm/msm/a6xx: free the ucode BOs when loading
 the GPU fails
To: "Yuanjie Yang" <yuanjie.yang@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261221-dpu_unbind_rebind_display-v3-5-edc3853202f8@oss.qualcomm.com>
References: <20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com>
 <20261221-dpu_unbind_rebind_display-v3-5-edc3853202f8@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 09:33:38 +0000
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/msm/a6xx: adreno_load_gpu() unloads ucode while GPU may
  stay active
- [Medium] drm/msm/a6xx: unlocked a6xx_ucode_unload() races with
  a6xx_get_rptr()
- [Low] drm/msm/a6xx: Fixes trailer cites unrelated pwrup_reglist_bo
  commit
- [Low] drm/msm/adreno: commit message and ucode_unload contract
  mismatch
--

commit 7b071732e7e3b2481179e71484f8f0f56cf71ff5
Author: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>

> drm/msm/a6xx: free the ucode BOs when loading the GPU fails
>
> a6xx_ucode_load() runs on every open of the device until
> adreno_load_gpu() succeeds, so it is called again if anything after it
> fails, e.g. hw_init. The SQE, AQE and shadow BOs are therefore only
> allocated on the first attempt and kept until a6xx_destroy().
>
> Free them on failure instead, through a new optional ucode_unload hook
> that adreno_load_gpu() calls when ucode_load or anything after it
> fails, and use the same helper in a6xx_destroy(). A retry then starts
> from scratch, which prepares for fixing the pwrup_reglist_bo leak.

[Severity: Low]
Does adreno_load_gpu() actually call ucode_unload when ucode_load fails?

In adreno_load_gpu(), a failure from gpu->funcs->ucode_load() returns
NULL directly without calling ucode_unload, relying on a6xx_ucode_load()
to roll back its own allocations.  The new ucode_unload callback in
struct msm_gpu_funcs also lacks a kernel-doc comment specifying that
cleanup contract for future implementations.

> Fixes: e7ae83da4a28 ("drm/msm/a6xx: Implement preemption for a7xx targets=
")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>

[Severity: Low]
Does the Fixes tag point to the right commit?

Commit e7ae83da4a28 ("drm/msm/a6xx: Implement preemption for a7xx
targets") only added the pwrup_reglist_bo allocation, which
a6xx_ucode_unload() does not free here.  If this is a preparatory patch,
the Fixes tag can be dropped; if it is meant to fix ucode_load()
retaining BOs after adreno_load_gpu() fails, commit 8ead96783163
("drm/msm/gpu: Move BO allocation out of hw_init") introduced that
split.

> diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/=
adreno/a6xx_gpu.c
> index 32d09626d379d..d419287c53f6b 100644
> --- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
> +++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
> @@ -1058,47 +1058,65 @@ static bool a6xx_ucode_check_version(struct a6xx_=
gpu *a6xx_gpu,
>  	return ret;
>  }
> =20
> -static int a6xx_ucode_load(struct msm_gpu *gpu)
> +static void a6xx_ucode_unload(struct msm_gpu *gpu)
>  {
>  	struct adreno_gpu *adreno_gpu =3D to_adreno_gpu(gpu);
>  	struct a6xx_gpu *a6xx_gpu =3D to_a6xx_gpu(adreno_gpu);
> =20
> -	if (!a6xx_gpu->sqe_bo) {
> -		a6xx_gpu->sqe_bo =3D adreno_fw_create_bo(gpu,
> -			adreno_gpu->fw[ADRENO_FW_SQE], &a6xx_gpu->sqe_iova);
> +	if (a6xx_gpu->sqe_bo) {
> +		msm_gem_unpin_iova(a6xx_gpu->sqe_bo, gpu->vm);
> +		drm_gem_object_put(a6xx_gpu->sqe_bo);
> +		a6xx_gpu->sqe_bo =3D NULL;
> +	}
> =20
> -		if (IS_ERR(a6xx_gpu->sqe_bo)) {
> -			int ret =3D PTR_ERR(a6xx_gpu->sqe_bo);
> +	if (a6xx_gpu->aqe_bo) {
> +		msm_gem_unpin_iova(a6xx_gpu->aqe_bo, gpu->vm);
> +		drm_gem_object_put(a6xx_gpu->aqe_bo);
> +		a6xx_gpu->aqe_bo =3D NULL;
> +	}
> =20
> -			a6xx_gpu->sqe_bo =3D NULL;
> -			DRM_DEV_ERROR(&gpu->pdev->dev,
> -				"Could not allocate SQE ucode: %d\n", ret);
> +	msm_gem_kernel_put(a6xx_gpu->shadow_bo, gpu->vm);
> +	a6xx_gpu->shadow_bo =3D NULL;
> +	a6xx_gpu->shadow =3D NULL;
> +}

[Severity: Medium]
Can a6xx_ucode_unload() race with a6xx_get_rptr() and cause a NULL
pointer dereference or use-after-free on a6xx_gpu->shadow?

If an SMMU context fault fires during msm_gpu_hw_init() after SQE
starts, the threaded fault handler blocks on gpu->lock in
msm_gpu_fault_crashstate_capture().  When hw_init() fails,
adreno_load_gpu() unlocks gpu->lock and calls a6xx_ucode_unload()
without holding it:

CPU0                                CPU1 (SMMU fault IRQ thread)
adreno_load_gpu()
  mutex_lock(&gpu->lock)
  msm_gpu_hw_init()
    /* SQE starts, SMMU fault */    msm_gpu_fault_crashstate_capture()
    ...                               mutex_lock(&gpu->lock)  /* blocks */
    return -EINVAL
  mutex_unlock(&gpu->lock)
                                      /* acquires gpu->lock */
  pm_runtime_put_sync_suspend(...)
  pm_runtime_disable(...)
  a6xx_ucode_unload()
    msm_gem_kernel_put(shadow_bo)
    a6xx_gpu->shadow =3D NULL
                                      msm_gpu_crashstate_capture()
                                        ...
                                        a6xx_get_rptr()
                                          a6xx_gpu->shadow[ring->id]
                                            <-- NULL pointer dereference

a6xx_get_rptr() checks hw_apriv and has_whereami rather than whether
a6xx_gpu->shadow is valid:

drivers/gpu/drm/msm/adreno/a6xx_gpu.c:a6xx_get_rptr() {
    ...
	if (adreno_gpu->base.hw_apriv || a6xx_gpu->has_whereami)
		return a6xx_gpu->shadow[ring->id];
    ...
}

Because msm_gpu_fault_crashstate_capture() still captures state when
submit is NULL and a6xx_ucode_unload() leaves hw_apriv and has_whereami
set, this causes a NULL pointer dereference (or a use-after-free if
msm_gem_kernel_put() runs concurrently).  Holding gpu->lock across
ucode_unload() and checking a6xx_gpu->shadow in a6xx_get_rptr() would
avoid the race.

[ ... ]

> diff --git a/drivers/gpu/drm/msm/adreno/adreno_device.c b/drivers/gpu/drm=
/msm/adreno/adreno_device.c
> index eb96a2b35518b..f3e4395b4e142 100644
> --- a/drivers/gpu/drm/msm/adreno/adreno_device.c
> +++ b/drivers/gpu/drm/msm/adreno/adreno_device.c
> @@ -133,6 +133,8 @@ struct msm_gpu *adreno_load_gpu(struct drm_device *de=
v)
>  	pm_runtime_put_sync_suspend(&pdev->dev);
>  err_disable_rpm:
>  	pm_runtime_disable(&pdev->dev);
> +	if (gpu->funcs->ucode_unload)
> +		gpu->funcs->ucode_unload(gpu);
> =20
>  	return NULL;
>  }

[Severity: Medium]
Can adreno_load_gpu() unload the ucode BOs while the GPU is still
powered on and running?

If runtime suspend is blocked on the GPU device (for example via sysfs
power/control set to "on", which increments usage_count),
pm_runtime_put_sync_suspend() returns 0 without suspending and
pm_runtime_disable() leaves the GPU active.

When msm_gpu_hw_init() fails after starting SQE, a6xx_ucode_unload()
then unmaps sqe_bo, aqe_bo and shadow_bo from gpu->vm and sets
a6xx_gpu->shadow to NULL while hardware is still running.  A live GPU
access to those unmapped IOVAs triggers an SMMU fault, which runs
msm_gpu_fault_crashstate_capture() -> a6xx_get_rptr() and hits a NULL
pointer dereference on a6xx_gpu->shadow[ring->id].  Ensuring the GPU is
actually suspended or halted before calling ucode_unload() would prevent
unmapping active buffers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-dpu_unbind=
_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com?part=3D5
