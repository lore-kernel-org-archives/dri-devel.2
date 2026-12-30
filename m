Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7123B606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 19:06:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VuKhlO1S
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D705210E7DF;
	Wed, 30 Dec 2026 19:06:34 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BCE5E10E7DF
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 19:06:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 22DFE6182B;
 Wed, 30 Dec 2026 19:06:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B26461F000DB;
 Wed, 30 Dec 2026 19:06:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798657586;
 bh=arGc1EQ++ph1uJofcM8YiLtQ2wkFbkoF34enmIA+01k=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=VuKhlO1SOUBeSwn5no5R3cUEupDP/HZCrR2yZfBKEoaqciw7bdyLToiXassUk6/2l
 fJ5M0+PShfmSyx1F5VvxxXdnve1jzWzmDgJwGpUsS6B+2TFxhX8HUHpljPWWq+EelT
 1pvXF/wM4fcp7SyLmMJz0DYN6M1jKHXwcGxufEZeOhNqeG2ab3cKxNNWa5rkqxJNDO
 IsVYQmWV7bQVfJuto7I8P6baWwSahUTUPr/UPXvxFlt1cXxm9ndOZacNf01ROoMywN
 PzS4B3E/ctM9hbexsfnNrOTbrAOaHPD1SqzyJnu4dLHXKL4I8Ta/N2Bvw9xPoZE7+h
 BCfYz4EPJqR0g==
Message-ID: <sashiko-outbox-293238@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/msm: Restart hangcheck after a recovery
To: "Mike Lothian" <mike@fireburn.co.uk>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261230185123.155823-3-mike@fireburn.co.uk>
References: <20261230185123.155823-1-mike@fireburn.co.uk>
 <20261230185123.155823-3-mike@fireburn.co.uk>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 19:06:26 +0000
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
- [High] drm/msm: arming idle ring hangcheck timers in recover_worker()
--

commit 3104702b570bdeee3b7312aadfae54d3a8bd1be8
Author: Mike Lothian <mike@fireburn.co.uk>

drm/msm: Restart hangcheck after a recovery

This commit restarts the hangcheck timer for every ring at the end of
recover_worker() so remaining submits are still monitored after
msm_trigger_recovery() stops the timers.

> diff --git a/drivers/gpu/drm/msm/msm_gpu.c b/drivers/gpu/drm/msm/msm_gpu.c
> index 2b4c760e138e2..7981ea909df62 100644
> --- a/drivers/gpu/drm/msm/msm_gpu.c
> +++ b/drivers/gpu/drm/msm/msm_gpu.c
> @@ -606,6 +606,13 @@ static void recover_worker(struct kthread_work *work)
>  	pm_runtime_put(&gpu->pdev->dev);
> =20
>  out_unlock:
> +	/*
> +	 * msm_trigger_recovery() may have stopped the timers, and nothing else
> +	 * starts them again for the submits which are still pending.
> +	 */
> +	for (i =3D 0; i < gpu->nr_rings; i++)
> +		hangcheck_ring_timer_reset(gpu, gpu->rb[i]);
> +
>  	mutex_unlock(&gpu->lock);
> =20
>  	msm_gpu_retire(gpu);

[Severity: High]
Can arming ring->hangcheck_timer on idle rings here cause
hangcheck_worker() to access GPU registers while the device is
runtime-suspended?

On an idle ring where ring->hangcheck_fence already matches
ring->memptrs->fence (such as an unused ring or the !submit exit path),
the GPU can autosuspend before hangcheck_period elapses.  A new job in
msm_job_run() then advances fctx->last_fence before resuming the GPU:

CPU0 (drm_sched)                  CPU1 (gpu->worker)
msm_job_run()
  msm_fence_init()
    ++fctx->last_fence
  mutex_lock(&dev->gem_lru_mutex)
                                  hangcheck_worker()
                                    fence =3D=3D ring->hangcheck_fence
                                    fence_before(fence, fctx->last_fence)
                                    check_ring_timeout()
                                      a6xx_get_ctx_timestamp()
                                        a6xx_gmu_ifpc_update()
                                          <-- GMU MMIO while suspended
  ...
  msm_gpu_submit()
    pm_runtime_get_sync()
    msm_gpu_hw_init()

hangcheck_worker() runs without gpu->lock or a runtime PM reference.  On
A7xx, a6xx_get_ctx_timestamp() calls a6xx_gmu_ifpc_update() and issues
GMU OOB MMIO while suspended; on older GPUs, gpu->funcs->progress() reads
unclocked CP registers, which can cause a bus hang or SError.

Even if the GPU is awake on A7xx, check_ring_timeout() can compare the
live context timestamp against a stale last_job_start_ctx before the new
submit's preamble updates it, falsely recovering the new job and marking
its VM unusable.

Only restarting the hangcheck timer on rings with pending submits (for
example, checking !list_empty(&ring->submits) under ring->submit_lock)
would avoid arming timers on idle rings.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230185123.1558=
23-1-mike@fireburn.co.uk?part=3D2
