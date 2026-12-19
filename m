Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76634606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 05:45:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KRxK+lcs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9170A10E358;
	Sat, 19 Dec 2026 05:44:54 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8253F10E358
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 05:44:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 300B3411ED;
 Sat, 19 Dec 2026 05:44:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDBEA1F000D9;
 Sat, 19 Dec 2026 05:44:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797659088;
 bh=VuPkRfRolTpm4VVVaxdUD+13wJyne9urCh2vIQMbFLE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=KRxK+lcsS6qcQFE/yRuIppaGzYZzHsrOiA32ATe+magxwuIrmOKHZyiL6KtvLVmGg
 /FPcJwdh+YQOwedC1wvFMQGleZB6K+Yq0saCrzFdoofr79GdkS+jbQ6Qveg8Bfo+7U
 hIxDyCtJGmA/5h9WqENZ5iTTHZ3F3QT4jHymzQZ6rmKrfIGRp6hd+YEI5jZXY59d15
 wVf12EQ12ynAXy9TaGWXNtbvVYTDRBdNJ6tKoFPzcSxi3stxsPSEfv+0mB633nuCTH
 KIIniFGD/mYcgWpH6A2vgLf7GQbQkQ/tEo6wVi5IhZPURH+3n4BfSJOFLxaBGVENgA
 TCxu8615pXd0Q==
Message-ID: <sashiko-outbox-279060@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/imagination: Let running jobs finish before
 unmapping on file close
To: "Ryan Brue" <ryanbrue.dev@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-rbrue-sheldon-upstreaming-pvr-close-drain-v1-1-f4f3afa696de@gmail.com>
References: <20261218-rbrue-sheldon-upstreaming-pvr-close-drain-v1-1-f4f3afa696de@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 05:44:47 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/imagination: 500 ms close wait still unmaps active jobs
  exceeding timeout
- [Medium] drm/imagination: 1 ms spinlock polling loop and private queue
  access on close
- [Medium] drm/imagination: pvr_context_has_running_jobs() misses
  post-reset jobs
- [Low] drm/imagination: missing lost-device check stalls file close for
  500 ms
--

commit 3536cd308f8c3e527d315e520e8b0d689acaceca
Author: Ryan Brue <ryanbrue.dev@gmail.com>

drm/imagination: Let running jobs finish before unmapping on file close

This patch waits up to 500 ms in pvr_destroy_contexts_for_file() for
in-flight jobs to finish before unmapping VM contexts on file close.

> diff --git a/drivers/gpu/drm/imagination/pvr_context.c b/drivers/gpu/drm/=
imagination/pvr_context.c
> index 406e0758e860f..bcea56104a2b1 100644
> --- a/drivers/gpu/drm/imagination/pvr_context.c
> +++ b/drivers/gpu/drm/imagination/pvr_context.c

[ ... ]

> @@ -433,6 +435,44 @@ pvr_context_destroy(struct pvr_file *pvr_file, u32 h=
andle)
>  	return 0;
>  }
> =20
> +#define PVR_CONTEXT_CLOSE_TIMEOUT_MS 500
> +
> +static bool pvr_context_has_running_jobs(struct pvr_context *ctx)
> +{
> +	/* A hard reset has stopped its jobs. */
> +	if (atomic_read(&ctx->faulty))
> +		return false;

[Severity: Medium]
Does ctx->faulty guarantee no jobs are still running on the GPU for this
context?

After a hard reset, pvr_queue_start() sets ctx->faulty and restarts the
scheduler via drm_sched_start().  For any job still queued in queue->entity,
drm_sched_entity_pop_job() sets -ECANCELED on s_fence->finished but still
returns the job to drm_sched_run_job_work().

pvr_queue_run_job() does not check finished.error or ctx->faulty, so those
jobs are still submitted to the CCCB and kicked to the restarted firmware,
including jobs drained by pvr_context_destroy() -> drm_sched_entity_destroy=
()
right before this wait.

Returning false on ctx->faulty skips waiting for those post-reset jobs, so
pvr_vm_unmap_all() can unmap their memory while they execute and trigger
another GPU reset.

> +	switch (ctx->type) {
> +	case DRM_PVR_CTX_TYPE_RENDER:
> +		return atomic_read(&ctx->queues.geometry->in_flight_job_count) ||
> +		       atomic_read(&ctx->queues.fragment->in_flight_job_count);
> +	case DRM_PVR_CTX_TYPE_COMPUTE:
> +		return atomic_read(&ctx->queues.compute->in_flight_job_count);
> +	case DRM_PVR_CTX_TYPE_TRANSFER_FRAG:
> +		return atomic_read(&ctx->queues.transfer->in_flight_job_count);
> +	}
> +
> +	return false;
> +}
> +
> +static bool pvr_file_has_running_jobs(struct pvr_file *pvr_file)
> +{
> +	struct pvr_device *pvr_dev =3D pvr_file->pvr_dev;
> +	struct pvr_context *ctx;
> +	bool running =3D false;
> +
> +	spin_lock(&pvr_dev->ctx_list_lock);
> +	list_for_each_entry(ctx, &pvr_file->contexts, file_link) {
> +		running =3D pvr_context_has_running_jobs(ctx);
> +		if (running)
> +			break;
> +	}
> +	spin_unlock(&pvr_dev->ctx_list_lock);
> +
> +	return running;
> +}

[Severity: Low]
Should this also return false when pvr_dev->lost is set or the DRM device is
unplugged?

If pvr_mmu_flush_exec() fails its retry after pvr_power_reset(), it calls
pvr_device_lost(), which sets pvr_dev->lost and calls drm_dev_unplug()
without setting ctx->faulty.  Jobs submitted after pvr_power_reset() leave
in_flight_job_count non-zero, stalling each closing file for the full 500 m=
s.

[ ... ]

> @@ -449,6 +490,11 @@ void pvr_destroy_contexts_for_file(struct pvr_file *=
pvr_file)
>  	xa_for_each(&pvr_file->ctx_handles, handle, ctx)
>  		pvr_context_destroy(pvr_file, handle);
> =20
> +	/* Contexts can share a VM, so wait for all of them before unmapping. */
> +	timeout =3D jiffies + msecs_to_jiffies(PVR_CONTEXT_CLOSE_TIMEOUT_MS);
> +	while (pvr_file_has_running_jobs(pvr_file) && time_before(jiffies, time=
out))
> +		fsleep(USEC_PER_MSEC);

[Severity: Medium]
Will a hardcoded 500 ms cap still unmap active jobs that run longer?

pvr_queue.c permits jobs up to MAX_DEADLINE_MS (30 s) and
SCHED_TIMEOUT_PERIOD (60 s), and pvr_context_destroy() flushes queued jobs
onto the GPU right before this wait.  After 500 ms, pvr_vm_unmap_all()
flushes GPU MMU caches and causes remaining jobs to fault and reset the GPU.

The reference loop from b04ce1e718bd ("drm/imagination: Break an object
reference loop") exists because pvr_queue_fence_init() holds the context
reference until fence release rather than signaling.  Dropping it on fence
signaling or deferring pvr_vm_unmap_all() would avoid the timeout limit.

[Severity: Medium]
Can this wait be event-driven in pvr_queue.c instead of polling under
ctx_list_lock every 1 ms?

fsleep(USEC_PER_MSEC) maps to usleep_range(1000, 1250), adding a 1 ms floor
even for short jobs and up to ~500 hrtimer wakeups per closing file.  Each
tick acquires the device-wide pvr_dev->ctx_list_lock and walks
pvr_file->contexts, contending with context creation and release.

pvr_context_has_running_jobs() also reaches into struct
pvr_queue::in_flight_job_count, otherwise internal to pvr_queue.c.  A
pvr_queue helper waiting on job->done_fence or a completion signaled from
pvr_queue_signal_done_fences() would wake immediately without polling.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-rbrue-shel=
don-upstreaming-pvr-close-drain-v1-1-f4f3afa696de@gmail.com?part=3D1
