Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 705CD606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 01:00:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=joxma5DY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BB2A410EAD6;
	Thu, 17 Dec 2026 00:59:57 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6C09710EF78
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 00:59:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5505A45271;
 Thu, 17 Dec 2026 00:59:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24E761F01566;
 Thu, 17 Dec 2026 00:59:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797469191;
 bh=LItZWENAyMYnWrz8TUzv+citu+mfHF8eKQQcSKEHTmI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=joxma5DYjUoTIp5PDXtFqZAalQTvpynSeg6fHx0GIbpjrwHwgLJ64BeEv67RUalru
 gxBJl+paEjB4d8Y8Vf/uI60WK+owS020jK6rxyP9xmwc3A1921a1gz2+S2wDT0JIS3
 IUO0ijLeOfrf3sSXWQUEhMxS466vKHZIgu7cy2DkqvrlZN/Pheps+4XX5o00alO6ge
 LxdTtNMfInHbWE6jd7RrHooxDJchadg1zyLHJTPCClC555dfvWiMnAz8U5SocWkvyt
 COTNNb1YTQnZOAa2wOoz2k1hM2MeNUXhYx34U/RkzAWtb7tWOn0PJ3cbP/Ovphq2xG
 TT4C04m8+J3iQ==
Message-ID: <sashiko-outbox-274296@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/v3d: Throttle clients with too many pending jobs
 per queue
To: =?utf-8?b?TWHDrXJhIENhbmFs?= <mcanal@igalia.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261217004553.3028638-1-mcanal@igalia.com>
References: <20261217004553.3028638-1-mcanal@igalia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 00:59:50 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/v3d: waiter starvation in v3d_submit_add_job() with
  concurrent threads
- [Low] drm/v3d: TOCTOU race in v3d_submit_add_job() overshoots pending
  job limit
--

commit 30183a15042c12b057ad24285382b6bbbe3e7aa1
Author: Ma=C3=ADra Canal <mcanal@igalia.com>

drm/v3d: Throttle clients with too many pending jobs per queue

This commit caps per-fd pending jobs on each V3D queue by waiting in
v3d_submit_add_job() once pending_jobs reaches V3D_MAX_PENDING_JOBS until
v3d_job_free() drains it to V3D_RESUME_PENDING_JOBS.

> diff --git a/drivers/gpu/drm/v3d/v3d_submit.c b/drivers/gpu/drm/v3d/v3d_s=
ubmit.c
> index e45f781a6c858..5bf8f0d543ac2 100644
> --- a/drivers/gpu/drm/v3d/v3d_submit.c
> +++ b/drivers/gpu/drm/v3d/v3d_submit.c
> @@ -144,6 +144,13 @@ v3d_job_free(struct kref *ref)
>  	if (job->perfmon)
>  		v3d_perfmon_put(job->perfmon);
> =20
> +	/*
> +	 * Wake up throttled submissions only if the number of pending jobs
> +	 * has drained to V3D_RESUME_PENDING_JOBS.
> +	 */
> +	if (atomic_dec_return(&job->client_stats->pending_jobs) =3D=3D V3D_RESU=
ME_PENDING_JOBS)
> +		wake_up(&job->client_stats->pending_wq);
> +
>  	v3d_stats_put(job->client_stats);
>  	v3d_stats_put(job->global_stats);
> =20
> @@ -258,12 +265,26 @@ v3d_submit_add_job(struct v3d_submit *submit, enum =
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
> +	 * queue, wait until they drain to V3D_RESUME_PENDING_JOBS.
> +	 */
> +	stats =3D v3d_priv->stats[queue];
> +	if (atomic_read(&stats->pending_jobs) >=3D V3D_MAX_PENDING_JOBS) {
> +		ret =3D wait_event_interruptible(stats->pending_wq,
> +					       atomic_read(&stats->pending_jobs) <=3D
> +					       V3D_RESUME_PENDING_JOBS);
> +		if (ret)
> +			return ERR_PTR(ret);
> +	}

[Severity: Medium]
Can a thread sleeping on stats->pending_wq be starved indefinitely when
other threads share the same DRM fd?

Submission ioctls do not serialize across v3d_submit_add_job(), and there
is no shared draining flag on struct v3d_stats:

CPU0 (thread A)              CPU1 (thread B)
v3d_submit_add_job()
  pending_jobs =3D=3D 256
  wait_event_interruptible()
                             /* job completes: pending_jobs -> 255 */
                             v3d_submit_add_job()
                               pending_jobs =3D=3D 255 < 256
                               atomic_inc(&pending_jobs)  /* -> 256 */
  /* still waiting for <=3D 128 */  <-- starved

While peer threads keep pending_jobs in the 129..255 range, v3d_job_free()
never reaches V3D_RESUME_PENDING_JOBS and never calls wake_up().  In
multi-job ioctls like v3d_submit_cl_ioctl(), the stalled thread also holds
earlier unsubmitted jobs, BOs, and PM runtime references.

Tracking a shared throttling state on struct v3d_stats so peer submitters
also wait until the queue drains to V3D_RESUME_PENDING_JOBS would prevent
starvation.

[ ... ]

> @@ -289,8 +310,9 @@ v3d_submit_add_job(struct v3d_submit *submit, enum v3=
d_queue queue)
> =20
>  	kref_init(&job->refcount);
> =20
> -	job->client_stats =3D v3d_stats_get(v3d_priv->stats[queue]);
> +	job->client_stats =3D v3d_stats_get(stats);
>  	job->global_stats =3D v3d_stats_get(v3d->queue[queue].stats);
> +	atomic_inc(&job->client_stats->pending_jobs);

[Severity: Low]
Can concurrent submissions on the same fd overshoot V3D_MAX_PENDING_JOBS?

v3d_submit_add_job() checks stats->pending_jobs once without reserving a
slot, then runs kzalloc(), drm_sched_job_init(), and v3d_pm_runtime_get()
before incrementing pending_jobs.  Multiple threads observing 255 (or
waking together at 128) can all pass the check and overshoot the cap.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217004553.3028=
638-1-mcanal@igalia.com?part=3D1
