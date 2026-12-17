Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 234C2606A336
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 16:53:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=dyMByq1Z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 71ABE113254;
	Thu, 17 Dec 2026 16:53:52 +0000 (UTC)
Received: from sender6-op-o14.zoho.com (sender6-op-o14.zoho.com
 [165.173.180.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B2459113245;
 Thu, 17 Dec 2026 16:53:45 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; t=1797526405; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=Ya/EOPCK/SvuLlwuusN1/BjeXvysQBjpDnvfrVGhY4PnU6PEyJWG+5DR1Jrcn84oqn2OBQUhXg/VB/kNQnrgmsiUxp62yiKcODnmPFt5/lLCZsieFyD/ixGedzYBNRLeLrOEvYg5DHqwviKCeRQQDS7joqJTKxQhSNXOl+wKDRU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1797526405;
 h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=XWFKifV9MfE1cSl9o4QofpDWFzZrBkZAUnrKSzLZIJc=; 
 b=FsD9FKYCixJAh3WNZOWse449tpW2aQovRnEN3g2979jsnW6MM8uz1OUAH62Qy6+dqq500ZYN+izYACMuqU4NEoSnWM2PDyOhYeT8gD/JZOjTrET15ZflWs7zwM5UosKVEjTsJ35RzFn1O51SrARjA2Jd3lNjQQcRoykdB6Y9wRY=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=collabora.com;
 spf=pass  smtp.mailfrom=nicolas.frattaroli@collabora.com;
 dmarc=pass header.from=<nicolas.frattaroli@collabora.com>
DKIM-Signature: a=rsa-sha256;
 b=dyMByq1ZwPlUyzj2655AzMUpKcfO0L7An60cgCabk5w32pmMUDAFklabX8iN8IYAj+ulkH/2I9jrDbxzfWgXd8kfFY/RkXq8hvJlAdomM2x50tbKpJhA6EojJ79jBmiwgZ+lPGPV3EQ41axYX5nOrNdOywGeh9KGwFLtIq514wg=;
 c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1;
 bh=XWFKifV9MfE1cSl9o4QofpDWFzZrBkZAUnrKSzLZIJc=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797526404219499.2942381625868;
 Thu, 17 Dec 2026 08:53:24 -0800 (PST)
From: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
To: Matthew Brost <matthew.brost@intel.com>,
 Danilo Krummrich <dakr@kernel.org>, Philipp Stanner <phasta@kernel.org>,
 Christian =?UTF-8?B?S8O2bmln?= <ckoenig.leichtzumerken@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Boris Brezillon <boris.brezillon@collabora.com>,
 Thomas =?UTF-8?B?SGVsbHN0csO2bQ==?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, phasta@kernel.org
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 kernel@collabora.com, intel-xe@lists.freedesktop.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 1/2] drm/sched: Prevent wqueue from restarting during
 teardown
Date: Thu, 17 Dec 2026 17:53:18 +0100
Message-ID: <LbUgZsVORuuoWKAUIr3UGQ@collabora.com>
In-Reply-To: <6c68cc7bcafc3463aa01aa9d26d6a11d578a356d.camel@mailbox.org>
References: <20261216-drm-sched-fini-race-v2-0-ca8319d70f99@collabora.com>
 <20261216-drm-sched-fini-race-v2-1-ca8319d70f99@collabora.com>
 <6c68cc7bcafc3463aa01aa9d26d6a11d578a356d.camel@mailbox.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thursday, 17 December 2026 13:54:11 Central European Standard Time Phili=
pp Stanner wrote:
> On Wed, 2026-12-16 at 16:51 +0100, Nicolas Frattaroli wrote:
> > a single atomic register does not a mutual exclusion primitive
> > make.
>=20
> Hm, what does that mean?

That making pause_submit alone atomic would not fix the issue with the
approach taken in this patch, and the SRCU is needed to make sure any
concurrent starts that haven't seen the new atomic value are done.

>=20
> > The effect of this is that work_run_job and work_free_job could re-queue
> > each other. More pressingly, work_tdr could restart the wqueue entirely,
> > as it might trigger a drm scheduler reset. This means that during
> > drm_sched_fini, a late running timeout job could re-start the work
>=20
> s/timeout/timedout
>=20
> Important little difference :)
>=20
> Or maybe better "timewout worker"?
>=20
> > queue, queue jobs, and cause a null pointer dereference on sched_rq in
> > the work function.
> >=20
> > To fix this, use SRCU as a handy way to define a critical section during
> > wqueue_start which teardown can synchronise with. pause_submit is
> > replaced with a "running" atomic, which can emulate both the old (but
> > busted on SMP systems) unbalanced starts/stops behaviour, and serve as a
> > teardown flag during drm_sched_fini.
>=20
> I would cut the "emulate" wording. It's a more robust replacement for
> the old mechanism.
>=20
> > To initialise the SRCU, the drm_sched_init function is lightly
> > refactored. Doing a debug print during -ENOMEM is generally agreed to be
> > not very useful as the print itself will also be unable to allocate, so
> > it's removed altogether.
>=20
> The print tries allocate?? O=C3=B4

AFAIK generally yes, kprint may allocate. I've been told off before for
having them as part of -ENOMEM paths for this reason.

> Maybe this could be a separate cleanup patch. Tvrtko has sent a few of
> these in the past.

In my opinion, it would not make sense to change the wording of the print
in this patch to not assume ENOMEM, just to then get rid of it altogether
in a subsequent patch.
=20
> >=20
> > @@ -1223,13 +1230,17 @@ void drm_sched_fini(struct drm_gpu_scheduler *s=
ched)
> >  {
> >  	int i;
> > =20
> > +	atomic_set(&sched->running, -1);
>=20
> The semantic meaning of -1 did not get clear to me.
>=20
> What do you need the third state for? Shouldn't true and false be
> sufficient?

No. We need to ensure wqueue_start does not see running=3D=3D0 and decide
to restart it, we need to have a state other than 1 and 0 for the
cmpxchg to do its job and return early on starts where it's already
started as well as starts where teardown is indicated, but *not*
return early on stops where teardown is indicated (but return early
when it's already stopped).

So, for wqueue_stop:
=2D Entering with running=3D=3D0  -> exit early without touching queues
=2D Entering with running=3D=3D1  -> normal, disable the queues
=2D Entering with running=3D=3D-1 -> normal, disable the queues

and for wqueue_start:
=2D Entering with running=3D=3D0  -> normal, re-enable and queue
=2D Entering with running=3D=3D1  -> exit early without touching queues
=2D Entering with running=3D=3D-1 -> exit early without touching queues

>=20
> > +	/* Wait for all concurrent starts that haven't seen the teardown flag=
 */
> > +	synchronize_srcu(&sched->srcu);
>=20
> I think the comment would be unnecessary if 'srcu' had a better name.
> 'is_running_srcu_syncer' or sth, and running -> is_running?
>=20
>=20
> >  	drm_sched_wqueue_stop(sched);
> > =20
> >  	/* Wakeup everyone stuck in drm_sched_entity_flush for this scheduler=
 */
> >  	wake_up_all(&sched->job_scheduled);
> > =20
> >  	/* Confirm no work left behind accessing device structures */
> > -	cancel_delayed_work_sync(&sched->work_tdr);
> > +	disable_delayed_work_sync(&sched->work_tdr);
>=20
> Is that change for performance reasons? Has the comment above to be
> adjusted?

A remaining job that has been woken up in the line above might call
drm_sched_fault asynchronously, which mod_delayed_work's the work_tdr,
which in turn re-queues it. We do not need work_tdr after this point
and most definitely do not want it running, so disabling it rather
than cancelling it is the safest option.

>=20
> >=20
> > @@ -1314,9 +1327,14 @@ EXPORT_SYMBOL(drm_sched_wqueue_ready);
> >   */
> >  void drm_sched_wqueue_stop(struct drm_gpu_scheduler *sched)
> >  {
> > -	WRITE_ONCE(sched->pause_submit, true);
> > -	cancel_work_sync(&sched->work_run_job);
> > -	cancel_work_sync(&sched->work_free_job);
> > +	int ret;
> > +
> > +	ret =3D atomic_cmpxchg(&sched->running, 1, 0);
> > +	if (!ret)
> > +		return;
> > +
> > +	disable_work_sync(&sched->work_run_job);
> > +	disable_work_sync(&sched->work_free_job);
>=20
> In JobQueue we do a synchronize_srcu() here to ensure that everyone has
> seen the update. Only this way you know that all workers have really
> stopped once this function returns. Why is that not done here?

It's not a strict requirement for fixing the bug. A start that is
concurrently running with a stop will either cause a bailout on
one of the two at the cmpxchg stage, or it'll find a sequential
point at the queue-internal enable/disable accounting. Knowing
whether all workers have stopped when exiting the function
requires mutual exclusion outside of the stop, e.g. the
synchronise_srcu() the drm_sched_fini does after setting a flag.
Even if you synchronise_srcu() here, doing

drm_sched_wqueue_stop()
if (!atomic_read(&sched->running))
  do_something_assuming_stopped();

is a potential TOCTOU bug. Similarly, omitting the if condition
and assuming it's stopped also doesn't fly. In both cases, you
either need to guarantee that nothing can concurrently call a
sched_wqueue_start(), or do what drm_sched_fini does, which is set a
running state start can't undo and then synchronise_srcu().

>=20
> >  }
> >  EXPORT_SYMBOL(drm_sched_wqueue_stop);
> > =20
> > @@ -1331,9 +1349,13 @@ EXPORT_SYMBOL(drm_sched_wqueue_stop);
> >   */
> >  void drm_sched_wqueue_start(struct drm_gpu_scheduler *sched)
> >  {
> > -	WRITE_ONCE(sched->pause_submit, false);
> > -	queue_work(sched->submit_wq, &sched->work_run_job);
> > -	queue_work(sched->submit_wq, &sched->work_free_job);
> > +	guard(srcu)(&sched->srcu);
>=20
> What does the guard achieve here?

It allows drm_sched_fini to synchronise_srcu() to ensure that no
drm_sched_wqueue_starts are occurring that still operate based on
running !=3D -1. It is *the* mutual exclusion primitive used to make
this entire thing sound.

>=20
> > +
> > +	if (atomic_cmpxchg(&sched->running, 0, 1))
> > +		return;
> > +
> > +	enable_and_queue_work(sched->submit_wq, &sched->work_run_job);
> > +	enable_and_queue_work(sched->submit_wq, &sched->work_free_job);
>=20
> If you unconditionally queue the workers, as we used to do, then they
> will always see the flag in the right state. workqueue ensures
> ordering.
>=20
> Right?

The cmpxchg here is to make sure enable_and_queue_work isn't run during
the teardown when running =3D=3D -1. In sched_wqueue_stop, the cmpxchg is
for making sure we don't reach a disable depth higher than 1, which would
change the semantics of these two functions if we allowed that.

>=20
> >  }
> >  EXPORT_SYMBOL(drm_sched_wqueue_start);
> > =20
> > @@ -1345,7 +1367,7 @@ EXPORT_SYMBOL(drm_sched_wqueue_start);
> >   */
> >  bool drm_sched_is_stopped(struct drm_gpu_scheduler *sched)
> >  {
> > -	return READ_ONCE(sched->pause_submit);
> > +	return !atomic_read(&sched->running);
>=20
> So how do you interpret -1 here? 0 and -1 are both just "stopped =3D=3D
> true", aren't they?

I don't think anyone should be using drm_sched_is_stopped for any purpose
other than personal amusement due to its inherently race-y nature. If I
change this to "return atomic_read(&sched->running) !=3D 1", that's equally
incorrect, because during teardown the scheduler may either still be
running (we set running=3D=3D-1, but wqueue_stop() hasn't been called yet) =
or
we are actually already stopped (after wqueue_stop() has executed).

>=20
>=20
>=20
>=20
> But in general we're going to the right direction here, thx for working o=
n it

=46wiw Boris disagrees with the direction, he pointed out that since wqueue=
_start
can never make the queue disables less than 0, a reordering to disable work=
_tdr
before then disabling the other two work items such that we know we're one
disable above whatever the driver is doing with wqueue_start/stop is enough.
This would rid us of the need for srcu entirely. That's an alternate approa=
ch
that may ultimately be simpler.

>=20
> Philipp
>=20




