Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64346606A32D
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 05:46:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Coh9UaL5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BD9D910E357;
	Sat, 19 Dec 2026 05:46:53 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 335E810E5E2
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 05:46:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A9889600FD;
 Sat, 19 Dec 2026 05:46:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DFA91F000D9;
 Sat, 19 Dec 2026 05:46:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797659206;
 bh=22MGh3IywZRhBfJ+6YW6K8V/VXZP7HMoavldDTu0uiA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Coh9UaL5V6QBwbSuvsD9xjdvQFVXUYA9I4otjNINuDBRkMv2kNTNxAJsnmnYpfI6j
 5IQwFT1S0e1O+mZuYW2e0n0160Xur0gV6K3NQ4dGql9IGQXCvr4uTQJiUSKuZek3hc
 sLDaIK8/6hwueZwRB8X5sVnRWtCc2rVmf0bLFCS3Z6Ry82PFbi+LhGHWm81Afl5qft
 /RHqtwH5+LopGtfeAQENCFRyOCmovKC35iId4MWf7bG0kFkS8V7zGyR4maYbmOv8ik
 MDhFOa3tIkJYnv2nohCD4rwAsZ4Hwy3iRpUrXBDOvLqrew1rJJtES6Jz2V8e6l8dex
 0KEhR7qzTXtJQ==
Message-ID: <sashiko-outbox-279065@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/4] drm/imagination: Serialise the job timeout
 handler with hard resets
To: "Ryan Brue" <ryanbrue.dev@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-rbrue-suez-pvr-pre-reset-lock-v2-2-eb74ddfaa7a7@gmail.com>
References: <20261218-rbrue-suez-pvr-pre-reset-lock-v2-0-eb74ddfaa7a7@gmail.com>
 <20261218-rbrue-suez-pvr-pre-reset-lock-v2-2-eb74ddfaa7a7@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 05:46:45 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/imagination: pvr_queue_timedout_job() still races with hard
  resets
- [Medium] drm/imagination: leaked in_flight_job_count in
  pvr_queue_timedout_job()
- [Medium] drm/imagination: reset_count data race with newly created
  queues
--

commit 47056b486c7c169c07ce308a3d282a00c2f8b7bf
Author: Ryan Brue <ryanbrue.dev@gmail.com>

drm/imagination: Serialise the job timeout handler with hard resets

This commit adds a reset_count field to pvr_device and pvr_job, takes
reset_sem for reading in pvr_queue_timedout_job(), and fails the timed-out
job with -ECANCELED if a hard reset ran before the semaphore was acquired.

> diff --git a/drivers/gpu/drm/imagination/pvr_queue.c b/drivers/gpu/drm/im=
agination/pvr_queue.c
> index 15eb42326fd57..6cf8081e2a1b8 100644
> --- a/drivers/gpu/drm/imagination/pvr_queue.c
> +++ b/drivers/gpu/drm/imagination/pvr_queue.c

[ ... ]

> @@ -875,6 +877,22 @@ pvr_queue_timedout_job(struct drm_sched_job *s_job)
> =20
>  	dev_err(sched->dev, "Job timeout\n");
> =20
> +	/* Keep a hard reset from stopping or starting the queue meanwhile. */
> +	down_read(&pvr_dev->reset_sem);
> +
> +	if (bad_job->reset_count !=3D pvr_dev->reset_count) {
> +		/*
> +		 * The job is lost, but the reset didn't see it: the scheduler
> +		 * had already taken it off pending_list.
> +		 */
> +		atomic_set(&queue->ctx->faulty, 1);
> +		dma_fence_set_error(bad_job->done_fence, -ECANCELED);
> +		dma_fence_signal(bad_job->done_fence);

[Severity: Medium]
Does this path leak queue->in_flight_job_count?

pvr_queue_submit_job_to_cccb() increments in_flight_job_count and adds the
queue to pvr_dev->queues.active.  pvr_queue_signal_done_fences() only
decrements it for jobs whose done_fence is not yet signaled.

Signaling bad_job->done_fence here without decrementing in_flight_job_count
or calling pvr_queue_update_active_state() pins the queue on queues.active
until context destruction, so every GPU IRQ re-processes it under
queues.lock and a later timeout trips the in_flight_job_count WARN_ON.

> +		up_read(&pvr_dev->reset_sem);
> +
> +		return DRM_GPU_SCHED_STAT_NO_HANG;
> +	}

[Severity: High]
Can pvr_queue_timedout_job() still race with a hard reset before taking
reset_sem and after dropping it?

drm_sched_stop(sched, NULL) walks pending_list without job_list_lock,
clears s_fence->parent or frees signaled jobs, and only calls non-sync
cancel_delayed_work(&sched->work_tdr) afterward, so work_tdr can pop
bad_job concurrently before pvr_queue_timedout_job() takes reset_sem:

CPU0 (hard reset)                 CPU1 (work_tdr)
pvr_queue_device_pre_reset()
  drm_sched_stop(sched, NULL)     drm_sched_job_timedout()
    walk pending_list (unlocked)    list_del_init(&job->list)
    free_job(s_job) -> kfree()
                                    pvr_queue_timedout_job(s_job)
                                      dma_fence_is_signaled(
                                        s_job->s_fence->parent)
                                        <-- use-after-free

If drm_sched_stop() clears s_fence->parent and detaches s_job->cb instead
of freeing s_job, pvr_queue_timedout_job() either dereferences NULL before
down_read() or signals done_fence with no callback attached, leaving
s_fence->finished unsignaled and bad_job leaked.

Dropping reset_sem before returning DRM_GPU_SCHED_STAT_NO_HANG also lets
drm_sched_job_timedout() reinsert bad_job onto pending_list unlocked.  A
hard reset in that window makes pvr_queue_start() overwrite the non-NULL
s_fence->parent (leaking done_fence) and double-complete bad_job.

[ ... ]

> @@ -1410,6 +1430,8 @@ void pvr_queue_device_pre_reset(struct pvr_device *=
pvr_dev)
>  	list_for_each_entry(queue, &pvr_dev->queues.active, node)
>  		pvr_queue_stop(queue, NULL);
>  	mutex_unlock(&pvr_dev->queues.lock);
> +
> +	pvr_dev->reset_count++;
>  }

[Severity: Medium]
Can pvr_dev->reset_count++ race with a newly created queue submitting a
job?

pvr_queue_create() does not hold reset_sem, so a concurrent context
creation can add a running queue to queues.idle after
pvr_queue_device_pre_reset() drops queues.lock:

CPU0 (hard reset)                 CPU1 (create_context + submit)
pvr_queue_device_pre_reset()
  stop queues; unlock(queues.lock)
                                  pvr_queue_create()
                                    add running queue to queues.idle
  pvr_dev->reset_count++          pvr_queue_submit_job_to_cccb()
                                    job->reset_count =3D
                                      pvr_dev->reset_count  <-- data race

Besides the data race on reset_count, a job submitted before
pvr_fw_hard_reset() can capture the post-reset reset_count, defeating the
mismatch check in pvr_queue_timedout_job().  Taking reset_sem for reading
in pvr_queue_create() would prevent new queues from starting mid-reset.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-rbrue-suez=
-pvr-pre-reset-lock-v2-0-eb74ddfaa7a7@gmail.com?part=3D2
