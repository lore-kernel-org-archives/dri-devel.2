Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DC24606A33C
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 19:47:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=ZgzgucVd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 74E8910E196;
	Tue, 22 Dec 2026 19:47:20 +0000 (UTC)
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com
 [165.173.182.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9286A10E0B5;
 Tue, 22 Dec 2026 19:47:13 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; t=1797968824; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=lsL2BjLsgLZLcpJpWAG4Nv11+xsOuhlLxsf9epUk6WkoDVdTr4oFzzZ9HSgfKsUb9LQw7lg004tiKxJ8jEm6OGmdyyevp9X/LYcoC776TdGDL4TGIT4eXN2xB0oscRgJ1eYif11V3/7Qqb/dlhPKShAJrFBMPcAXtMqAyQ6A/OY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1797968824;
 h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=Jna05UEuSL7dooeQSm4CkYUW+cpU9OHL1OU09cPv3cc=; 
 b=Q0bP+AmgxFdbd1CLk718pNqp4Uizewiuu0lOO1+HBqe2qjo0wRCOxKPS0RHgJTW+LXfW7Ag5GJt0N/unpJf72ya1k+ekvcLJc5rXf5x/ajrxf5hxsAe5DfCz9+CuRKf+e5x71o8gW2sUVsQPEGSjQPzA3PeO8gLptzfKHZRy9Y8=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=collabora.com;
 spf=pass  smtp.mailfrom=nicolas.frattaroli@collabora.com;
 dmarc=pass header.from=<nicolas.frattaroli@collabora.com>
DKIM-Signature: a=rsa-sha256;
 b=ZgzgucVdNv8SuV85tFK72oYtST84VTIjvvIp/r3ZNGjjbeVLhJ9P7jrvVysfj5jIkInD9AA8reZuFwLZtDnIrF/HAY+5+DD4cackXvk8fOIotZok5bI/+u8uu0tcjH1uqqbJS4yC28Pp969Lz1Dk356ueV4lFuEsP4OwoOXr9PY=;
 c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1;
 bh=Jna05UEuSL7dooeQSm4CkYUW+cpU9OHL1OU09cPv3cc=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797968823468377.147854690995;
 Tue, 22 Dec 2026 11:47:03 -0800 (PST)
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
Date: Tue, 22 Dec 2026 20:46:57 +0100
Message-ID: <dWdUCvx1SzyNCnOz2fM-Zw@collabora.com>
In-Reply-To: <8c5d81f1db2d31428593c8890cf17b9db3dbd446.camel@mailbox.org>
References: <20261216-drm-sched-fini-race-v2-0-ca8319d70f99@collabora.com>
 <LbUgZsVORuuoWKAUIr3UGQ@collabora.com>
 <8c5d81f1db2d31428593c8890cf17b9db3dbd446.camel@mailbox.org>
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
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Monday, 21 December 2026 13:21:54 Central European Standard Time Philipp=
 Stanner wrote:
> On Thu, 2026-12-17 at 17:53 +0100, Nicolas Frattaroli wrote:
> > On Thursday, 17 December 2026 13:54:11 Central European Standard Time P=
hilipp Stanner wrote:
> > > On Wed, 2026-12-16 at 16:51 +0100, Nicolas Frattaroli wrote:
> > > > a single atomic register does not a mutual exclusion primitive
> > > > make.
> > >=20
> > > Hm, what does that mean?
> >=20
> > That making pause_submit alone atomic would not fix the issue with the
> > approach taken in this patch, and the SRCU is needed to make sure any
> > concurrent starts that haven't seen the new atomic value are done.
>=20
> What I was hinting at is that the sentence's grammar is broken /
> confusing ;)

It's a snowclone based on a (calque of a) statement by Aristotle:
https://en.wiktionary.org/wiki/Appendix:Snowclones/X_does_not_a_Y_make
https://en.wiktionary.org/wiki/one_swallow_does_not_a_summer_make#English

So, not broken, just a high-brow cultural reference because I'm a dork.

>=20
> > > The print tries allocate?? O=C3=B4
> >=20
> > AFAIK generally yes, kprint may allocate. I've been told off before for
> > having them as part of -ENOMEM paths for this reason.
>=20
> Who said that? Code?
>=20
> A kprint prints into the statically allocated ringbuffer, always
> overriding the oldest entry. Prints are used all over the place, also
> in interrupt handlers and so on, so=E2=80=A6

I don't have the conversation handy because this was ages ago, but on the
off-chance I'm misremembering/misinterpreted, I'll assume printing on ENOMEM
makes sense and I'll generalise the print to a %pe error print.

=46WIW, I'm fairly sure print behaviour depends on the context it's called
from, which is why print flushing is a thing.

>=20
> >=20
> > > Maybe this could be a separate cleanup patch. Tvrtko has sent a few of
> > > these in the past.
> >=20
> > In my opinion, it would not make sense to change the wording of the pri=
nt
> > in this patch to not assume ENOMEM, just to then get rid of it altogeth=
er
> > in a subsequent patch.
>=20
> My point is that your removal of the print is unrelated to the bug
> you're addressing.
>=20
> > > The semantic meaning of -1 did not get clear to me.
> > >=20
> > > What do you need the third state for? Shouldn't true and false be
> > > sufficient?
> >=20
> > No. We need to ensure wqueue_start does not see running=3D=3D0 and deci=
de
> > to restart it, we need to have a state other than 1 and 0 for the
> > cmpxchg to do its job and return early on starts where it's already
> > started as well as starts where teardown is indicated, but *not*
> > return early on stops where teardown is indicated (but return early
> > when it's already stopped).
> >=20
> > So, for wqueue_stop:
> > - Entering with running=3D=3D0  -> exit early without touching queues
> > - Entering with running=3D=3D1  -> normal, disable the queues
> > - Entering with running=3D=3D-1 -> normal, disable the queues
> >=20
> > and for wqueue_start:
> > - Entering with running=3D=3D0  -> normal, re-enable and queue
> > - Entering with running=3D=3D1  -> exit early without touching queues
> > - Entering with running=3D=3D-1 -> exit early without touching queues
>=20
> Let's take a step back here. The bug you're addressing, where does it
> occur?

drm_sched_fini(). work_tdr can reset the drm_sched, which calls
drm_sched_wqueue_start. This means work_free/work_run are running
during drm_sched_fini()'s remainder, and will Oops once drm_sched_fini
starts NULLing things. The NULL pointer dereference occurs in
drm_sched_run_job_work, but since the scheduler is undergoing teardown
at that time, adding more checks to drm_sched_run_job_work is a fruitless
and racey endeavour since it should not be running at all during that time.

work_tdr isn't the only theoretical culprit though: on SMP systems,
pause_submit simply does not work as intended, so any other unlucky kthread
running on a different CPU core can still drm_sched_wakeup() and requeue the
work items because it didn't see the new state of pause_submit. Those cases
could theoretically be classified as driver bugs because they're the ones w=
ho
called drm_sched_fini(), but ideally drm_sched_fini() managed to actually
stop its work items correctly without relying on the driver to synchronise
this, so that we can avoid bugs like this in the future.

>=20
> > the idea is. The core idea though is that we preserve the
> > >=20
> > > > +	/* Wait for all concurrent starts that haven't seen the teardown =
flag */
> > > > +	synchronize_srcu(&sched->srcu);
> > >=20
> > > I think the comment would be unnecessary if 'srcu' had a better name.
> > > 'is_running_srcu_syncer' or sth, and running -> is_running?
> > >=20
> >=20
> > It allows drm_sched_fini to synchronise_srcu() to ensure that no
> > drm_sched_wqueue_starts are occurring that still operate based on
> > running !=3D -1. It is *the* mutual exclusion primitive used to make
> > this entire thing sound.
>=20
> I don't like the sound of this. Are you saying that the driver is
> trying to kick a scheduler which itself has terminated?
>=20
> // Thread A
> drm_sched_wqueue_start(sched);
>=20
> // Thread B
> drm_sched_fini(sched);
> kfree(sched);
>=20
>=20
> Then the srcu would not only address a work item being restarted, but
> also work around the driver having broken lifetime handling.

The drm sched core does this thanks to work_tdr.
drm_sched_fini() does:
1. drm_sched_wqueue_stop(); // doesn't actually guarantee it's stopped,
                            // because work items cancelled, not disabled
2. wake_up_all(&sched->job_scheduled); // presumably before work_tdr for a =
reason
3. cancel_delayed_work_sync(&sched->work_tdr);

If work_tdr's work function runs after drm_sched_wqueue_stop() (or, even, d=
uring)
then drm_sched_wqueue_stop(); was entirely ineffective, because work_tdr's =
work
function just restarted it.

I don't think we can reorder work_tdr's cancellation to before wake_up_all()
because I suspect the woken up jobs will still need to time out properly if
they're stuck.

>=20
> > > But in general we're going to the right direction here, thx for worki=
ng on it
> >=20
> > Fwiw Boris disagrees with the direction, he pointed out that since wque=
ue_start
> > can never make the queue disables less than 0, a reordering to disable =
work_tdr
> > before then disabling the other two work items such that we know we're =
one
> > disable above whatever the driver is doing with wqueue_start/stop is en=
ough.
> > This would rid us of the need for srcu entirely. That's an alternate ap=
proach
> > that may ultimately be simpler.
>=20
>=20
> Is there a link or was this an off-list discussion?

This was off-list, sorry.
I can submit an implementation of that in January to more clearly
demonstrate what the idea is. The core idea though is that we use disables,=
 but
preserve the drm_sched_wqueue_start/drm_sched_wqueue_stop behaviour of allo=
wing
unbalanced starts/stops by having a check to ensure disable depth of 1 isn't
exceeded, then in drm_sched_fini deliberately exceed disable depth of 1 by
using the disable_work_sync functions directly without checking the counter.

Kind regards,
Nicolas Frattaroli

>=20
>=20
> P.
>=20




