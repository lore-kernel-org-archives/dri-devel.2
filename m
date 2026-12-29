Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7907606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 22:13:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hDlfdvBM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1DB4910EA4A;
	Tue, 29 Dec 2026 22:13:36 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D677B10EA4A
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 22:13:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 22A8460114;
 Tue, 29 Dec 2026 22:13:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC18D1F000D9;
 Tue, 29 Dec 2026 22:13:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798582408;
 bh=ZxX6p/Nzz+NSehDsdjLZPWxKGOc4YMNDv7tjWBPJ9Mc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=hDlfdvBM5T98eommpvFPqyKqFkMTSNO7HjdsNWMtaZkLlrdy+lrlXKSSj9Aw/ZwlE
 ZDF0SFJKnEjAzTEHq+u7O9DG0Km6DDJ/uEQne5JcawIfTrDooV2JCTwQwMdxnmA8+J
 C+39D521VZx8jD3AYBvQLubrCFUu5RExIvJxzoMiYeM1Ms89amNDIAJfVTQF+3PNow
 MYhikZMSfbaOgBHDI31F84ANywyweSeFttDuXJELpZ6P+3w8/pxdUWwDRr1RyQ1nJs
 qpR0gBmiZgiKHg2OeP6otebJyt+hRPiAoti83q6vhi7IU9BFHCjEIxQh+MDc3Wubh9
 t4FipORGPB9iQ==
Message-ID: <sashiko-outbox-292129@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/v3d: Throttle clients with too many pending jobs
 per queue
To: =?utf-8?b?TWHDrXJhIENhbmFs?= <mcanal@igalia.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261229220142.953011-1-mcanal@igalia.com>
References: <20261229220142.953011-1-mcanal@igalia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 22:13:28 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] drm/v3d: v3d_job_free() can prematurely clear throttled without
  lock recheck
- [Low] drm/v3d: v3d_submit_add_job() TOCTOU and wakeup race bypass
  pending job limit
--

commit ba046667f24dd911667787de73c0b2129c170a8d
Author: Ma=C3=ADra Canal <mcanal@igalia.com>

drm/v3d: Throttle clients with too many pending jobs per queue

This commit limits each DRM fd to 256 pending jobs per queue, marking the
queue throttled and sleeping new submissions until the pending count drains
to 128.

> diff --git a/drivers/gpu/drm/v3d/v3d_submit.c b/drivers/gpu/drm/v3d/v3d_s=
ubmit.c
> index e45f781a6c858..b7d485f0f67de 100644
> --- a/drivers/gpu/drm/v3d/v3d_submit.c
> +++ b/drivers/gpu/drm/v3d/v3d_submit.c

[ ... ]

> @@ -144,6 +145,16 @@ v3d_job_free(struct kref *ref)
>  	if (job->perfmon)
>  		v3d_perfmon_put(job->perfmon);
> =20
> +	/*
> +	 * Release throttled submissions once the pending jobs have drained to
> +	 * V3D_RESUME_PENDING_JOBS.
> +	 */
> +	if (atomic_dec_return(&stats->pending_jobs) =3D=3D V3D_RESUME_PENDING_J=
OBS) {
> +		guard(spinlock)(&stats->pending_wq.lock);
> +		stats->throttled =3D false;
> +		wake_up_all_locked(&stats->pending_wq);
> +	}
> +
>  	v3d_stats_put(job->client_stats);
>  	v3d_stats_put(job->global_stats);

[Severity: Low]
Can a delayed v3d_job_free() clear stats->throttled while pending_jobs is
already back at V3D_MAX_PENDING_JOBS?

CPU0 (v3d_job_free)               CPU1 (v3d_submit_add_job)
atomic_dec_return() -> 128
  (preempted)
                                  128 submits -> pending_jobs =3D=3D 256
                                  lock(&stats->pending_wq.lock)
                                  stats->throttled =3D true
                                  wait_event_interruptible_locked(...)
lock(&stats->pending_wq.lock)
stats->throttled =3D false
wake_up_all_locked(...)           <-- wakes waiters at 256
                                  !stats->throttled is true, proceeds

Because atomic_dec_return() runs outside stats->pending_wq.lock and the
locked section does not re-check stats->pending_jobs, the stale unthrottle
breaks the drain-to-128 hysteresis and lets waiting submitters queue jobs
past 256.

Re-checking atomic_read(&stats->pending_jobs) <=3D V3D_RESUME_PENDING_JOBS
under stats->pending_wq.lock before clearing stats->throttled avoids this.

> @@ -258,12 +269,27 @@ v3d_submit_add_job(struct v3d_submit *submit, enum =
v3d_queue queue)
>  {
>  	struct v3d_file_priv *v3d_priv =3D submit->file_priv->driver_priv;
>  	struct v3d_dev *v3d =3D submit->v3d;
> +	struct v3d_stats *stats;
>  	struct v3d_job *job;
>  	int ret;
> =20
>  	if (queue >=3D V3D_MAX_QUEUES)
>  		return ERR_PTR(-EINVAL);
> =20
> +	/*
> +	 * Once the client has V3D_MAX_PENDING_JOBS unfinished jobs on this
> +	 * queue, wait until it is drained to V3D_RESUME_PENDING_JOBS.
> +	 */
> +	stats =3D v3d_priv->stats[queue];
> +	scoped_guard(spinlock, &stats->pending_wq.lock) {
> +		if (atomic_read(&stats->pending_jobs) >=3D V3D_MAX_PENDING_JOBS)
> +			stats->throttled =3D true;
> +		ret =3D wait_event_interruptible_locked(stats->pending_wq,
> +						      !stats->throttled);
> +		if (ret)
> +			return ERR_PTR(ret);
> +	}
> +
>  	job =3D kzalloc(v3d_job_types[queue].size, GFP_KERNEL);
>  	if (!job)
>  		return ERR_PTR(-ENOMEM);
> @@ -289,8 +315,9 @@ v3d_submit_add_job(struct v3d_submit *submit, enum v3=
d_queue queue)
> =20
>  	kref_init(&job->refcount);
> =20
> -	job->client_stats =3D v3d_stats_get(v3d_priv->stats[queue]);
> +	job->client_stats =3D v3d_stats_get(stats);
>  	job->global_stats =3D v3d_stats_get(v3d->queue[queue].stats);
> +	atomic_inc(&job->client_stats->pending_jobs);
> =20
>  	submit->jobs[submit->job_count++] =3D job;

[Severity: Low]
Could concurrent threads sharing a DRM fd overshoot V3D_MAX_PENDING_JOBS
here?

v3d_submit_add_job() checks stats->pending_jobs under stats->pending_wq.lock
and drops the lock without reserving a slot, incrementing pending_jobs only
after kzalloc(), drm_sched_job_init(), and v3d_pm_runtime_get().  Multiple
threads arriving at 255 can all pass the check before any increments it.

The same applies on wakeup: wake_up_all_locked() at 128 wakes every sleeping
thread, and wait_event_interruptible_locked() only re-checks
!stats->throttled without re-checking pending_jobs >=3D V3D_MAX_PENDING_JOB=
S,
so N waiting threads can push pending_jobs to 128 + N.

Reserving the pending_jobs slot under stats->pending_wq.lock, re-checking
pending_jobs after wakeup, and rolling back the increment on later errors
would enforce the cap across concurrent submitters.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229220142.9530=
11-1-mcanal@igalia.com?part=3D1
