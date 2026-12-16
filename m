Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DA9B606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 16:15:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SJ8QuoQz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A2DCC112AA9;
	Wed, 16 Dec 2026 16:15:13 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8DF95112AB3;
 Wed, 16 Dec 2026 16:14:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 642E941AF3;
 Wed, 16 Dec 2026 16:14:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28A3A1F00936;
 Wed, 16 Dec 2026 16:14:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797437669;
 bh=J/kj1NYr+PLueqgjXtXSizuSIqVBkb9iE0MUwQRss+s=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=SJ8QuoQzxahSEDc+HgMdOd7AI37BQdXS6n33BVVMaNyJWm8essYhOUrg/MwSRaDl3
 1IeUoM3k0n15o+mbkVoaPp2ANTmOCQ66RXJbPUMN5Zs4pUF2/rGRSaN/GE/fwCYRwi
 ZexWaGqnHWplawyLda7lSPhhnEobSiHD9jCyYbCm4SBW//ZsI8tw7WZC31OCjWPsEJ
 bDGlTC1i7XhcXynh9kLQUWz5pCPioxMfo86wVFCAb7Dfsm5NUXCcIfj8DsK5yhkaok
 oV8CkfZV+oNt8baz6nazuP0hlnx9XRb75/QfGkQ6ImPscwx9LQXlZypBZ+2bUQ5DEc
 wNDSdYTJjCJtw==
Message-ID: <sashiko-outbox-273435@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] drm/sched: Prevent wqueue from restarting during
 teardown
To: "Nicolas Frattaroli" <nicolas.frattaroli@collabora.com>
Cc: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org
In-Reply-To: <20261216-drm-sched-fini-race-v2-1-ca8319d70f99@collabora.com>
References: <20261216-drm-sched-fini-race-v2-0-ca8319d70f99@collabora.com>
 <20261216-drm-sched-fini-race-v2-1-ca8319d70f99@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 16:14:28 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] drm/sched: stop/start cmpxchg race underflows disable count and
  wedges sched
- [High] drm/sched: concurrent drm_sched_wqueue_stop() returns before
  workers drain
- [High] drm/sched: per-scheduler init_srcu_struct() exhausts
  unaccounted percpu mem
- [High] drm/sched: removing pause_submit breaks xe_guc_submit.c build
  and stop state
- [High] drm/sched: gpu_scheduler.h embeds struct srcu_struct without
  linux/srcu.h
- [Medium] drm/sched: cleanup_srcu_struct() in drm_sched_fini() races
  with wqueue_start
- [Medium] drm/sched: synchronize_srcu() in drm_sched_fini() stalls
  multi-sched teardown
- [Medium] drm/sched: drm_sched_is_stopped() returns false during
  teardown
- [Low] drm/sched: drm_sched_fini() adds per-sched SRCU instead of
  stopping work_tdr
--

commit 9489590a576b912e74d30d89d79fe43a3326933d
Author: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>

drm/sched: Prevent wqueue from restarting during teardown

This commit replaces pause_submit with an atomic running state and a
per-scheduler SRCU domain to synchronize drm_sched_wqueue_start() with
drm_sched_fini(), and switches work cancellation to work disabling.

> diff --git a/drivers/gpu/drm/scheduler/sched_main.c b/drivers/gpu/drm/sch=
eduler/sched_main.c
> index 1a40a3549d7af..60bdc687dccf4 100644
> --- a/drivers/gpu/drm/scheduler/sched_main.c
> +++ b/drivers/gpu/drm/scheduler/sched_main.c

[ ... ]

> @@ -1151,26 +1150,34 @@ int drm_sched_init(struct drm_gpu_scheduler *sche=
d, const struct drm_sched_init_
>  	for (i =3D DRM_SCHED_PRIORITY_KERNEL; i < sched->num_rqs; i++) {
>  		sched->sched_rq[i] =3D kzalloc_obj(*sched->sched_rq[i]);
> -		if (!sched->sched_rq[i])
> +		if (!sched->sched_rq[i]) {
> +			ret =3D -ENOMEM;
>  			goto Out_unroll;
> +		}
>  		drm_sched_rq_init(sched, sched->sched_rq[i]);
>  	}
> =20
> +	ret =3D init_srcu_struct(&sched->srcu);
> +	if (ret)
> +		goto Out_unroll;

[Severity: High]
Can allocating a per-scheduler SRCU domain here exhaust unaccounted per-CPU
memory for drivers that create one scheduler per userspace queue or channel?

init_srcu_struct() calls alloc_percpu(struct srcu_data) with GFP_KERNEL
(without __GFP_ACCOUNT), bypassing memcg accounting, and initializes each
CPU's srcu_data.  Drivers like xe (via DRM_IOCTL_XE_EXEC_QUEUE_CREATE with
DRM_RENDER_ALLOW) and nouveau instantiate a drm_gpu_scheduler per userspace
queue or channel, so an unprivileged render-node user even inside a
memory-constrained cgroup can allocate large amounts of global per-CPU memo=
ry
and degrade queue creation scaling to O(nr_possible_cpus).

[ ... ]

> @@ -1223,13 +1230,17 @@ void drm_sched_fini(struct drm_gpu_scheduler *sch=
ed)
>  {
>  	int i;
> =20
> +	atomic_set(&sched->running, -1);
> +	/* Wait for all concurrent starts that haven't seen the teardown flag */
> +	synchronize_srcu(&sched->srcu);

[Severity: Medium]
Will waiting on synchronize_srcu() and cleanup_srcu_struct() in every
drm_sched_fini() significantly stall multi-scheduler teardown?

Drivers such as nouveau (nouveau_abi16_fini()) and xe tear down one schedul=
er
per userspace channel or exec queue sequentially on client close or queue
destruction.  Each drm_sched_fini() now blocks on an SRCU grace period and
runs srcu_defer_flush() and per-CPU timer/work flushes across all possible
CPUs, multiplying teardown latency by O(N_schedulers * nr_possible_cpus).

> +
>  	drm_sched_wqueue_stop(sched);
> =20
>  	/* Wakeup everyone stuck in drm_sched_entity_flush for this scheduler */
>  	wake_up_all(&sched->job_scheduled);
> =20
>  	/* Confirm no work left behind accessing device structures */
> -	cancel_delayed_work_sync(&sched->work_tdr);
> +	disable_delayed_work_sync(&sched->work_tdr);

[Severity: Low]
Can drm_sched_fini() avoid the per-scheduler SRCU domain altogether by
calling disable_delayed_work_sync(&sched->work_tdr) before
drm_sched_wqueue_stop(sched)?

Every re-arm site for work_tdr uses mod_delayed_work(), which will not
re-queue a disabled delayed work.  Disabling and draining work_tdr first
prevents a late timeout handler from calling drm_sched_wqueue_start() during
teardown without adding SRCU to every scheduler.

> =20
>  	/* Avoid memory leaks if supported by the driver. */
>  	if (sched->ops->cancel_job)
> @@ -1244,6 +1255,8 @@ void drm_sched_fini(struct drm_gpu_scheduler *sched)
>  	kfree(sched->sched_rq);
>  	sched->sched_rq =3D NULL;
> =20
> +	cleanup_srcu_struct(&sched->srcu);

[Severity: Medium]
Can cleanup_srcu_struct(&sched->srcu) race with a concurrent
drm_sched_wqueue_start() from a multi-queue reset path?

synchronize_srcu() only waits for readers that entered before it started, a=
nd
drm_sched_wqueue_start() enters guard(srcu)(&sched->srcu) before checking
sched->running.  In multi-queue drivers like panfrost (where
panfrost_jm_fini() tears down all slots before stopping pfdev->reset.work) =
or
v3d, a reset worker or sibling queue timeout can still call drm_sched_start=
()
on a scheduler being torn down:

CPU0                                  CPU1
drm_sched_fini()
  atomic_set(&sched->running, -1)
  synchronize_srcu(&sched->srcu)
  ...
  cleanup_srcu_struct(&sched->srcu)
    free_percpu(ssp->sda)
                                      panfrost_reset()
                                        drm_sched_start()
                                          drm_sched_wqueue_start()
                                            guard(srcu)(&sched->srcu)
                                              __srcu_read_lock()
                                                <-- use-after-free

Entering guard(srcu) during cleanup_srcu_struct() hits
WARN_ON(srcu_readers_active(ssp)) and leaks the SRCU allocations, while
entering after cleanup_srcu_struct() completes causes a use-after-free on
ssp->srcu_ctrp followed by a NULL pointer dereference in __srcu_read_unlock=
().

[ ... ]

> @@ -1314,9 +1327,14 @@ EXPORT_SYMBOL(drm_sched_wqueue_ready);
>   */
>  void drm_sched_wqueue_stop(struct drm_gpu_scheduler *sched)
>  {
> -	WRITE_ONCE(sched->pause_submit, true);
> -	cancel_work_sync(&sched->work_run_job);
> -	cancel_work_sync(&sched->work_free_job);
> +	int ret;
> +
> +	ret =3D atomic_cmpxchg(&sched->running, 1, 0);
> +	if (!ret)
> +		return;
> +
> +	disable_work_sync(&sched->work_run_job);
> +	disable_work_sync(&sched->work_free_job);
>  }
>  EXPORT_SYMBOL(drm_sched_wqueue_stop);

[Severity: High]
Can a concurrent caller of drm_sched_wqueue_stop() return before work_run_j=
ob
and work_free_job have finished executing?

When two callers enter drm_sched_wqueue_stop() concurrently, the first flips
sched->running from 1 to 0 and blocks in disable_work_sync(), while the
second observes ret =3D=3D 0 and returns immediately.  Callers like
drm_sched_stop() and guc_exec_queue_pause_prepare() rely on both workers
having drained before mutating sched->pending_list without job_list_lock or
modifying hardware ring state, which can cause list or state corruption.

> @@ -1331,9 +1349,13 @@ EXPORT_SYMBOL(drm_sched_wqueue_stop);
>   */
>  void drm_sched_wqueue_start(struct drm_gpu_scheduler *sched)
>  {
> -	WRITE_ONCE(sched->pause_submit, false);
> -	queue_work(sched->submit_wq, &sched->work_run_job);
> -	queue_work(sched->submit_wq, &sched->work_free_job);
> +	guard(srcu)(&sched->srcu);
> +
> +	if (atomic_cmpxchg(&sched->running, 0, 1))
> +		return;
> +
> +	enable_and_queue_work(sched->submit_wq, &sched->work_run_job);
> +	enable_and_queue_work(sched->submit_wq, &sched->work_free_job);
>  }
>  EXPORT_SYMBOL(drm_sched_wqueue_start);

[Severity: High]
Can a race between drm_sched_wqueue_stop() and drm_sched_wqueue_start()
underflow the work disable count and permanently wedge the scheduler?

SRCU only synchronizes with drm_sched_fini(), so nothing serializes stop
against start.  Paths such as amdgpu_debugfs_ib_preempt() (holding only a
shared reader lock on reset_domain->sem) and amdgpu_job_timedout() can call
them concurrently on the same scheduler:

CPU0                                  CPU1
drm_sched_wqueue_stop()
  atomic_cmpxchg(&running, 1, 0)
  [preempted]
                                      drm_sched_wqueue_start()
                                        atomic_cmpxchg(&running, 0, 1)
                                        enable_and_queue_work(...)
                                          work_offqd_enable()
                                            <-- disable underflow WARN
  disable_work_sync(&work_run_job)
  disable_work_sync(&work_free_job)

work_offqd_enable() warns and clamps the disable count at 0, so CPU0's
disable_work_sync() leaves both work items disabled (count 1) while
sched->running is 1.  Subsequent queue_work() calls are silently dropped and
drm_sched_wqueue_start() returns early, permanently wedging the scheduler.

> @@ -1345,7 +1367,7 @@ EXPORT_SYMBOL(drm_sched_wqueue_start);
>   */
>  bool drm_sched_is_stopped(struct drm_gpu_scheduler *sched)
>  {
> -	return READ_ONCE(sched->pause_submit);
> +	return !atomic_read(&sched->running);
>  }

[Severity: Medium]
Should drm_sched_is_stopped() return true when sched->running is negative
during teardown?

drm_sched_fini() sets sched->running to -1 before disabling work_tdr and
clearing sched->ready, which makes !atomic_read(&sched->running) evaluate to
false.  An in-flight timeout or reset handler calling
drm_sched_for_each_pending_job() or drm_sched_job_is_signaled() will then h=
it
WARN_ON(!drm_sched_is_stopped(...)), and guards such as
amdgpu_gfx_pipe_reset_prepare() and xe_sched_process_msg_queue() will treat=
 a
tearing-down scheduler as active.  Checking atomic_read(&sched->running) <=
=3D 0
preserves the existing contract.

> diff --git a/include/drm/gpu_scheduler.h b/include/drm/gpu_scheduler.h
> index 3b0978fa8cf08..4a20fd5715519 100644
> --- a/include/drm/gpu_scheduler.h
> +++ b/include/drm/gpu_scheduler.h

[ ... ]

> @@ -623,10 +624,11 @@ struct drm_gpu_scheduler {
>  	int				hang_limit;
>  	atomic_t                        *score;
>  	atomic_t                        _score;
> +	atomic_t			running;
>  	bool				ready;
>  	bool				free_guilty;
> -	bool				pause_submit;

[Severity: High]
Does removing pause_submit in this commit break compilation with
CONFIG_DRM_XE=3Dy?

guc_exec_queue_init() in drivers/gpu/drm/xe/xe_guc_submit.c still writes
q->guc->sched.base.pause_submit directly at this commit, breaking bisect
until follow-up commit "drm/xe/guc: Replace direct pause_submit access".
That follow-up commit also only decrements sched->running without disabling
work_run_job and work_free_job, so work can still be queued while the group
is stopped and a later drm_sched_wqueue_start() will underflow enable_work(=
).

>  	bool				own_submit_wq;
> +	struct srcu_struct		srcu;
>  	struct device			*dev;
>  };

[Severity: High]
Does embedding struct srcu_struct here without #include <linux/srcu.h> break
standalone header inclusion?

linux/srcu.h was only added to drivers/gpu/drm/scheduler/sched_main.c, and
none of the headers included by include/drm/gpu_scheduler.h pull it in,
causing an incomplete type build failure under CONFIG_DRM_HEADER_TEST and in
drivers/gpu/drm/xe/xe_gpu_scheduler.c.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-drm-sched-=
fini-race-v2-0-ca8319d70f99@collabora.com?part=3D1
