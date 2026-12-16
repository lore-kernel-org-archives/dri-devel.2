Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46678606A326
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 16:05:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dZlb8o1T
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 990C3112A93;
	Wed, 16 Dec 2026 16:05:39 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 89675112AA2;
 Wed, 16 Dec 2026 16:05:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4424B43BA7;
 Wed, 16 Dec 2026 16:05:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07F281F00936;
 Wed, 16 Dec 2026 16:05:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797437133;
 bh=Gcrrg1PwhiX5pa2EJaqMnjuBQ10tIKXQaSJqx0b8lZI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=dZlb8o1Tl3unSzdrc54PiF8T7MQWhYR3oJBiIvxbt9loB4lXSNqZN6lgDNobl6oh1
 IT6XMFHk7kZwMnqHWw5cVRPgBQOdhq5DcCBVPNyoq68rpMJnVXADf0wj37SmDuu517
 qjjzrzFWsgf++4AEDbGWmvncTDQv1Y1g2RGCQPUw0HTgoPujO2QsD+8bOw1IDA+Hab
 mie5R1+lQeIeyJbKSdxrlV/5x7Ysn2oeFhteSqle9QuH+sPcEGZLuDoOLoqPQysczE
 U3Nw48gDBhH1N/ewXhj7m7CEwDLE/ZIAt/qtz614iF9Dlv4/qSo9L0DKs0AIGWG59E
 Dc5V1PChJE0bA==
Message-ID: <sashiko-outbox-273407@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] drm/xe/guc: Replace direct pause_submit access
To: "Nicolas Frattaroli" <nicolas.frattaroli@collabora.com>
Cc: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org
In-Reply-To: <20261216-drm-sched-fini-race-v2-2-ca8319d70f99@collabora.com>
References: <20261216-drm-sched-fini-race-v2-0-ca8319d70f99@collabora.com>
 <20261216-drm-sched-fini-race-v2-2-ca8319d70f99@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 16:05:32 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/xe: direct sched.base.running dec breaks workqueue
  stop/start
- [High] drm/sched: unsynchronized wqueue_stop()/wqueue_start() race and
  UAF
- [Medium] drm/xe: patch order after pause_submit removal breaks XE
  build/bisect
- [Medium] drm/sched: drm_sched_is_stopped() returns false during
  teardown
--

commit 925c74acfbf835e0eb5efeff3323cb372c0f7ba2
Author: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>

drm/xe/guc: Replace direct pause_submit access

This commit replaces Xe's direct write to sched.base.pause_submit in
guc_exec_queue_init() with atomic_dec_if_positive(&q->guc->sched.base.runni=
ng)
after the removal of pause_submit from struct drm_gpu_scheduler.

> diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_g=
uc_submit.c
> index 0b231228bde8b..f968b3e8a056b 100644
> --- a/drivers/gpu/drm/xe/xe_guc_submit.c
> +++ b/drivers/gpu/drm/xe/xe_guc_submit.c
> @@ -2183,7 +2183,7 @@ static int guc_exec_queue_init(struct xe_exec_queue=
 *q)
>  		INIT_LIST_HEAD(&q->multi_queue.link);
>  		mutex_lock(&group->list_lock);
>  		if (group->stopped)
> -			WRITE_ONCE(q->guc->sched.base.pause_submit, true);
> +			atomic_dec_if_positive(&q->guc->sched.base.running);
>  		list_add_tail(&q->multi_queue.link, &group->list);
>  		mutex_unlock(&group->list_lock);
>  	}

[Severity: High]
Does directly decrementing sched.base.running here leave work_run_job and
work_free_job enabled while running is 0?

Commit "drm/sched: Prevent wqueue from restarting during teardown" removed
the drm_sched_is_stopped() checks from drm_sched_run_job_queue() and
drm_sched_run_free_queue(), so stopping submission now relies on
drm_sched_wqueue_stop() pairing the 1 -> 0 transition with
disable_work_sync() on both work items.

When a secondary queue is created while group->stopped is true (for example
during job timeout handling), leaving the work items enabled causes three
regressions.  Jobs submitted to the new queue still run and send GuC
commands while the group is supposed to be stopped.

Later, xe_guc_exec_queue_group_start() calls drm_sched_wqueue_start(), which
transitions running 0 -> 1 and calls enable_and_queue_work() on work items
with a disable count of 0, triggering the disable count underflow
WARN_ONCE() in work_offqd_enable().

In addition, a subsequent drm_sched_wqueue_stop() such as
guc_exec_queue_stop() during a reset observes running =3D=3D 0 and returns =
early
without draining work_run_job or work_free_job, allowing lockless
pending_list traversal via xe_sched_first_pending_job() to race with
drm_sched_free_job_work() for a use-after-free.

Should Xe use a DRM scheduler helper that keeps sched->running and the work
item disable counts synchronized rather than mutating sched->running
directly?

[Severity: Medium]
Does updating Xe in a separate commit after commit "drm/sched: Prevent
wqueue from restarting during teardown" break CONFIG_DRM_XE builds and
bisectability?

That earlier commit removes pause_submit from struct drm_gpu_scheduler
without updating guc_exec_queue_init(), so CONFIG_DRM_XE fails to compile at
that commit and cannot be backported standalone via its stable tag.

Migrating Xe off direct pause_submit access before removing the field (or
combining both changes in one commit) would keep the tree buildable at every
step.

[Severity: High]
In commit "drm/sched: Prevent wqueue from restarting during teardown" earli=
er
in this series, can concurrent drm_sched_wqueue_stop() and
drm_sched_wqueue_start() calls race on sched->running and permanently wedge
the scheduler?

In Xe, guc_exec_queue_timedout_job() schedules xe_gt_reset_async() (which
runs xe_guc_submit_stop() -> drm_sched_wqueue_stop() on gt->reset.worker)
and immediately jumps to rearm calling xe_sched_submission_start() ->
drm_sched_wqueue_start() on gt->ordered_wq:

CPU0 (gt->reset.worker)           CPU1 (gt->ordered_wq)
drm_sched_wqueue_stop()
  cmpxchg(&sched->running, 1, 0)
                                  drm_sched_wqueue_start()
                                    cmpxchg(&sched->running, 0, 1)
                                    enable_and_queue_work(...)
                                      <-- WARN_ONCE: disable underflow
  disable_work_sync(...)          <-- disable =3D=3D 1 while running =3D=3D=
 1

Because there is no mutual exclusion around the state transition and
disable_work_sync() / enable_and_queue_work(), work_run_job and
work_free_job end up with a disable count of 1 while sched->running is 1, so
subsequent drm_sched_wqueue_start() calls return early and the scheduler
stays stalled.

Concurrent drm_sched_wqueue_stop() callers also race: if CPU0 transitions
running 1 -> 0 and blocks in disable_work_sync(), a second caller sees
cmpxchg return 0 and returns immediately while work_run_job or work_free_job
is still executing, allowing guc_exec_queue_stop() to walk pending_list
locklessly while drm_sched_free_job_work() frees jobs (use-after-free).

[Severity: Medium]
Also in commit "drm/sched: Prevent wqueue from restarting during teardown",
should drm_sched_is_stopped() check atomic_read(&sched->running) <=3D 0
instead of !atomic_read(&sched->running)?

During teardown, drm_sched_fini() sets sched->running to -1 and leaves it
negative, so !(-1) evaluates to false.  Callers such as
xe_sched_process_msg_queue() then treat the tearing-down scheduler as active
and can still queue work_process_msg, while drm_sched_job_is_signaled() can
trigger a spurious WARN_ON(!drm_sched_is_stopped(job->sched)).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-drm-sched-=
fini-race-v2-0-ca8319d70f99@collabora.com?part=3D2
