Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DD62606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 18:55:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nDdOJ1a4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AA02510E4B1;
	Wed,  9 Dec 2026 18:55:02 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 165D010E4B1
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 18:54:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2EB3A61924;
 Wed,  9 Dec 2026 18:54:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA2051F00A06;
 Wed,  9 Dec 2026 18:54:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796842494;
 bh=jl6PXOZxAFSH5lsJW66FkhEDOMpO8p/aD8+EYC2A708=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=nDdOJ1a4MmEVbMumaMfOLQ7dE4bdm7d0667vxeY1zs4Q5sFPMtABeSGuTZQMIBlLB
 K5U6D3jr7B1skGGKBEs32B8N6nuS0SM9fulJcRlsMP3jX2ORLfJ764LU7wkF+VR75H
 +WM3cQItU10qa6vxgC0aDBaPLRU0vcvqfVSEoEpFn3oYBLjEGSs4Cq5aMJUK+FUHbw
 Y5QhoX2JxIGqFkreG6QLFpO+lrEegRdLQWTAVuX7KXVqpnJir0NQDGh78Iid5Y49KE
 O5gNvYFPBJ2axt03iJ4kHB0tggOzKLLnEFcs8FSoV3bNKYdp/WrsdPLSpl3DMBgcjY
 4UYYMKQzM5znA==
Message-ID: <sashiko-outbox-259395@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/msm/adreno: Initialise the GPU when
 MSM_PARAM_TIMESTAMP resumes it
To: =?utf-8?b?UmFtw7NuIEplc8O6cyBNaXJhbmRh?= <ramonjesusmiranda@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261209183511.320372-1-ramonjesusmiranda@gmail.com>
References: <20261209183511.320372-1-ramonjesusmiranda@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 18:54:54 +0000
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/msm/adreno: lock/RPM inversion in adreno_get_param() breaks
  GPU recovery
- [High] drm/msm: runtime PM/gpu->lock inversion in adreno_get_param()
  breaks recovery
- [Medium] drm/msm/adreno: unchecked resume and hw_init errors in
  adreno_get_param()
- [Medium] drm/msm: unconditional gpu->lock in adreno_get_param()
  timestamp query
- [Low] drm/msm/adreno: missing Fixes trailer for IFPC suspend
  regression fix
--

commit 8dd1cb8ae5b338e37e538285c963b572ef47e5de
Author: Ram=C3=B3n Jes=C3=BAs Miranda <ramonjesusmiranda@gmail.com>

> drm/msm/adreno: Initialise the GPU when MSM_PARAM_TIMESTAMP resumes it
>
> Mesa asks for MSM_PARAM_TIMESTAMP when it creates a screen, before its
> first submit. adreno_get_param() resumes the GPU for that, reads the GMU
> always-on counter and lets it autosuspend again, so the GMU is booted but
> hw_init never runs. If the first submit comes more than the 66 ms
> autosuspend delay later, the GPU is suspended from that half-booted state.
>
> On a7xx with IFPC that suspend can never be graceful:
>
> - a6xx_gmu_shutdown() waits for the IFPC idle level, but with the GPU
>   never started the GMU stays in ACTIVE with GX on, so the wait always
>   runs for its full second;
> - sending PREPARE_SLUMBER in that state is rejected by the firmware
>   (error 1002);
>
> and every such power-down ends in a6xx_gmu_force_off(). On an Adreno X1-85
> (X1E80100, Microsoft Surface Pro 11, GMU firmware 4.3.17) this happened
> on almost every new GL client. About one forced power-off in 1900 was
> followed by a GMU cold boot that never answered its first
> GX_BW_PERF_VOTE ("HAL_clk_ValidateRegTimeout" in the GMU debug queue),
> hanging the GPU; the recovery path, which also forces the GMU off,
> re-hung the same way.
>
> Run hw_init right after the resume, as a submit would, so that the GMU is
> never left booted without the GPU started. The downstream kgsl driver
> does the same: it always boots the GPU together with the GMU. The cost is
> one hw_init (~0.2 ms here) when the query finds the GPU suspended.
>
> Tested on the Surface Pro 11 with a loop that starts a new offscreen GL
> client every fourth iteration and lets the GPU runtime suspend between
> iterations, counting a6xx_gmu_resume() and a6xx_gmu_force_off() with the
> function profiler:
>
> - without this patch, 4 of 8 suspends after a new client were forced;
> - with it, 0 of 8; and over one hour (5768 clients, 11541 GMU boots)
>   there was 1 forced power-off, in the first minute, and no GMU errors.
>
> The problem was found and the fix written with an AI coding assistant
> (Claude), working on the reporter's machine.
>
> Signed-off-by: Ram=C3=B3n Jes=C3=BAs Miranda <ramonjesusmiranda@gmail.com>

[Severity: Low]
This looks like a bug fix for the IFPC suspend regression.  Should this
include:

  Fixes: 365075b7d0b9 ("drm/msm: Add support for IFPC")

> diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.c b/drivers/gpu/drm/ms=
m/adreno/adreno_gpu.c
> index f527ea1aaab90..6adea333532dc 100644
> --- a/drivers/gpu/drm/msm/adreno/adreno_gpu.c
> +++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
> @@ -401,6 +401,14 @@ int adreno_get_param(struct msm_gpu *gpu, struct msm=
_context *ctx,
>  	case MSM_PARAM_TIMESTAMP:
>  		if (adreno_gpu->funcs->get_timestamp) {
>  			pm_runtime_get_sync(&gpu->pdev->dev);
> +			/*
> +			 * Don't leave the GPU resumed without hw_init: if it
> +			 * autosuspends before the first submit, the GMU can't
> +			 * reach the IFPC idle level and is forced off.
> +			 */
> +			mutex_lock(&gpu->lock);
> +			msm_gpu_hw_init(gpu);

[Severity: Medium]
Can this run msm_gpu_hw_init() on unclocked hardware if
pm_runtime_get_sync() fails, or silently return 0 if msm_gpu_hw_init()
fails?

a6xx_gmu_pm_resume() sets gpu->needs_hw_init =3D true before calling
a6xx_gmu_resume(), which powers down GMU clocks and power domains on
error.  Without checking resume, execution falls through into
msm_gpu_hw_init() with clocks and power domains off, causing unclocked
MMIO accesses.

Similarly, discarding a negative return from msm_gpu_hw_init() lets
get_timestamp() read registers on an uninitialized GPU and still returns
0 to userspace.  Using pm_runtime_resume_and_get() and checking both
return values, as adreno_load_gpu() does, would propagate these failures
cleanly.

> +			mutex_unlock(&gpu->lock);

[Severity: Medium]
Does taking gpu->lock unconditionally on every MSM_PARAM_TIMESTAMP query
add unnecessary contention when the GPU is already active?

When gpu->needs_hw_init is false, msm_gpu_hw_init() returns immediately
and get_timestamp() does not need gpu->lock.  Acquiring gpu->lock anyway
contends with msm_job_run() and stalls read-only timestamp queries behind
long-running holders such as msm_gpu_open() state dumps, adding jitter to
calibrated timestamps.

Checking READ_ONCE(gpu->needs_hw_init) after runtime resume avoids
touching gpu->lock on the active-GPU fast path.

>  			*value =3D adreno_gpu->funcs->get_timestamp(gpu);
>  			pm_runtime_put_autosuspend(&gpu->pdev->dev);

[Severity: High]
Can taking a runtime PM reference before mutex_lock(&gpu->lock) invert
the driver's lock ordering and break GPU hang recovery?

Every other path that combines gpu->lock with runtime PM (such as
msm_gpu_open(), msm_context_set_sysprof(), and recover_worker()) acquires
gpu->lock outside runtime PM.  Because recover_worker() holds gpu->lock
across crashstate capture and a6xx_recover() / a8xx_recover(), a
concurrent MSM_PARAM_TIMESTAMP ioctl can pin the runtime PM refcount
while blocked on gpu->lock:

CPU0 (recover_worker)               CPU1 (MSM_PARAM_TIMESTAMP)
---------------------               --------------------------
mutex_lock(&gpu->lock)
  ... crashstate capture ...
  a6xx_recover()
    /* halts SQE */
                                    pm_runtime_get_sync(&gpu->pdev->dev)
                                    mutex_lock(&gpu->lock)  <-- blocks
    pm_runtime_put_sync(...)
    /* usage_count >=3D 1, no suspend */
    wait_for_completion_timeout(&gmu->pd_gate, ...)
      <-- 1000 ms timeout ("cx gdsc didn't collapse")
    pm_runtime_get_sync(...)  /* no-op, needs_hw_init stays false */
    msm_gpu_hw_init(gpu)  /* returns 0 without reset */

Because runtime suspend never runs, CX GDSC does not collapse and
a6xx_gmu_pm_resume() never sets gpu->needs_hw_init =3D true.  Recovery then
skips msm_gpu_hw_init() and replays queued submits onto a still-hung GPU
with SQE halted.

Acquiring gpu->lock outside pm_runtime_get_sync() through
pm_runtime_put_autosuspend() (or, with a lockless needs_hw_init check,
dropping the runtime PM reference before locking gpu->lock and
re-acquiring it inside) avoids this inversion.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209183511.3203=
72-1-ramonjesusmiranda@gmail.com?part=3D1
