Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA04F606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 19:08:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YW6C9Ce0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4DA3A10E805;
	Wed, 30 Dec 2026 19:08:53 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8E09810E7D8
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 19:08:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4A81B43B11;
 Wed, 30 Dec 2026 19:08:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11C6A1F000DA;
 Wed, 30 Dec 2026 19:08:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798657726;
 bh=D83oqHpZd/dGvJX3SNMW5ZsUJjTWcrSoLZPs0t4//t4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=YW6C9Ce0vz7TuIun4j8HQiUdW0WS7cQMVrIUpLil8UzcuueBoQfsaA70Sdcm0PZ3B
 3HAJNEgU0c+yZTUgAX7d2ZXR8VT30ZlZeWENJqpHPAe4mhkOqFjCIosA4up3p/BPiv
 slMYkwL4v7K0REUken5lw/fhHYRctJnTSUMs7sz2IkyEUmAdCJrIIeiXYKohf0qW5v
 Eu+Gf2ThwcbTxATpa63WqITfq58vjKL5XaovlDxWJ0ARgZd045e7iWlJx2SuhPq4Z8
 qiGp9xue9F1VeLR48N/SOsNqVeWN+BcYpDqLk3q10enPWjnTLfBTynWbG6pyKXapQf
 /oupUykuVv8fg==
Message-ID: <sashiko-outbox-293242@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] drm/msm: Restart hangcheck after capturing a GPU fault
To: "Mike Lothian" <mike@fireburn.co.uk>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261230185123.155823-2-mike@fireburn.co.uk>
References: <20261230185123.155823-1-mike@fireburn.co.uk>
 <20261230185123.155823-2-mike@fireburn.co.uk>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 19:08:45 +0000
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
- [High] drm/msm: re-arming idle ring hangcheck timers races with
  msm_job_run()
- [Medium] drm/msm: fault handler timer reset can postpone hangcheck
  indefinitely
--

commit 58e4aba0fa0f47b375e5e6ca3d0d923c0da72b7f
Author: Mike Lothian <mike@fireburn.co.uk>

drm/msm: Restart hangcheck after capturing a GPU fault

This commit moves hangcheck_ring_timer_reset() earlier in msm_gpu.c and
calls it for every ring at the end of msm_gpu_fault_crashstate_capture()
so hangcheck timers are restarted after fault state capture.

> diff --git a/drivers/gpu/drm/msm/msm_gpu.c b/drivers/gpu/drm/msm/msm_gpu.c
> index 1fa22d3d185ad..2b4c760e138e2 100644
> --- a/drivers/gpu/drm/msm/msm_gpu.c
> +++ b/drivers/gpu/drm/msm/msm_gpu.c

[ ... ]

> @@ -642,14 +649,15 @@ void msm_gpu_fault_crashstate_capture(struct msm_gp=
u *gpu, struct msm_gpu_fault_
>  	kfree(comm);
> =20
>  resume_smmu:
> -	mutex_unlock(&gpu->lock);
> -}
> +	/*
> +	 * The fault handler stopped the timers.  The fault may have left the G=
PU
> +	 * stuck, and no other submit need come to start them again, as every
> +	 * submitter can be waiting for this one.
> +	 */
> +	for (int i =3D 0; i < gpu->nr_rings; i++)
> +		hangcheck_ring_timer_reset(gpu, gpu->rb[i]);

[Severity: High]
Can re-arming hangcheck_timer on idle rings race with msm_job_run() and
access GPU MMIO while the GPU is runtime-suspended?

Neither retire_submit() nor adreno_runtime_suspend() deletes
ring->hangcheck_timer, so an idle ring's timer stays armed after the GPU
autosuspends.  When a new job enters msm_job_run(), msm_fence_init()
advances ring->fctx->last_fence before msm_gpu_submit() resumes PM:

CPU0 (submitter)                 CPU1 (gpu->worker)
msm_job_run()
  msm_fence_init()
    /* last_fence++ */
  mutex_lock(&dev->gem_lru_mutex)
                                 hangcheck_worker()
                                   check_ring_timeout()
                                     a6xx_progress() <-- MMIO while suspend=
ed
  mutex_lock(&gpu->lock)
  msm_gpu_submit()
    pm_runtime_get_sync()

On a5xx/a6xx this performs unclocked GPU MMIO reads in a5xx_progress() or
a6xx_progress(), risking bus hangs or SErrors.  On a7xx,
a6xx_get_ctx_timestamp() -> a6xx_gmu_ifpc_update() trips its runtime-PM
and needs_hw_init warnings while accessing GMU registers.

Only restarting timers on rings with pending submits, as
hangcheck_worker() does, would avoid arming idle rings.  The follow-up
commit "drm/msm: Restart hangcheck after a recovery" repeats this same
unconditional loop in recover_worker().

[Severity: Medium]
Can repeated faulting submits postpone hangcheck_timer indefinitely on a
hung ring?

When gpu->crashstate stays NULL (with CONFIG_DEV_COREDUMP=3Dn or a daemon
clearing devcoredumps), adreno_check_and_reenable_stall() re-enables
stall-on-fault after 500ms.  Since hangcheck_ring_timer_reset() uses
round_jiffies_up(), each fault pushes every ring's timer over 1s ahead.

On a multi-ring GPU, a local user can submit a small faulting job on a
higher-priority ring roughly once a second to repeatedly hit
adreno_fault_handler() and reset all timers at resume_smmu:.  That keeps
hangcheck_worker() from recovering a hung ring and blocks system suspend.

Restoring each ring's remaining timer deadline instead of resetting to a
fresh rounded-up period would prevent fault storms from starving hangcheck.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230185123.1558=
23-1-mike@fireburn.co.uk?part=3D1
