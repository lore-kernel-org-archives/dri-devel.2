Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53EEA606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 12:22:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=FzLHHj9e
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B595610E636;
	Mon, 21 Dec 2026 12:22:07 +0000 (UTC)
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 72F1710E093;
 Mon, 21 Dec 2026 12:22:01 +0000 (UTC)
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jtHSQ2xg4z8vWl;
 Mon, 21 Dec 2026 13:21:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; 
 t=1797855718; h=from:from:reply-to:reply-to:subject:subject:date:date:
 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
 content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=NHvCOg4RndY4bUzNn+G6fb+v9xhnTL7aCWajYnWqagY=;
 b=FzLHHj9eaxNWiGmaBCi6AGbpa1KJ29ZPUB9AwGKscF609k+wd46PgWPRRCngUfcvPOA9pJ
 yF9w242rywleRk/SZE1rJrdzIHTi7cRb6AXKlZddOm2BCv8uzLlzbs5Hls2ruTz7a/Fm5m
 LODg+YGSR0msdY0Xwd6vWXwDzhCa/92JGNmuqxwIlh4esFWDHR+iya+6SeX1gflfso+ZFX
 IocwVcu32UHvTNzyVilUl19jgCzHqfXfWe5gxlRgOtL95LsKCbnPHDVcMI+2+8lcezcEo/
 WuKMWy2ekiH4IueJTQrbNaTgb2k/XWGIHdrdM2GTMCsW1ahRuEvthYhyJv/qWw==
Message-ID: <8c5d81f1db2d31428593c8890cf17b9db3dbd446.camel@mailbox.org>
Subject: Re: [PATCH v2 1/2] drm/sched: Prevent wqueue from restarting during
 teardown
From: Philipp Stanner <phasta@mailbox.org>
To: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, Matthew Brost	
 <matthew.brost@intel.com>, Danilo Krummrich <dakr@kernel.org>, Philipp
 Stanner	 <phasta@kernel.org>, Christian =?ISO-8859-1?Q?K=F6nig?=	
 <ckoenig.leichtzumerken@gmail.com>, Maarten Lankhorst	
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Boris Brezillon
 <boris.brezillon@collabora.com>, Thomas =?ISO-8859-1?Q?Hellstr=F6m?=	
 <thomas.hellstrom@linux.intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 kernel@collabora.com, intel-xe@lists.freedesktop.org, stable@vger.kernel.org
Date: Mon, 21 Dec 2026 13:21:54 +0100
In-Reply-To: <LbUgZsVORuuoWKAUIr3UGQ@collabora.com>
References: <20261216-drm-sched-fini-race-v2-0-ca8319d70f99@collabora.com>
 <20261216-drm-sched-fini-race-v2-1-ca8319d70f99@collabora.com>
 <6c68cc7bcafc3463aa01aa9d26d6a11d578a356d.camel@mailbox.org>
 <LbUgZsVORuuoWKAUIr3UGQ@collabora.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MBO-RS-ID: 33908ff67c5add6a441
X-MBO-RS-META: 9ai5eqgbr3f5gou9h65ct48ejtnjyxne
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
Reply-To: phasta@kernel.org
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 2026-12-17 at 17:53 +0100, Nicolas Frattaroli wrote:
> On Thursday, 17 December 2026 13:54:11 Central European Standard Time Phi=
lipp Stanner wrote:
> > On Wed, 2026-12-16 at 16:51 +0100, Nicolas Frattaroli wrote:
> > > a single atomic register does not a mutual exclusion primitive
> > > make.
> >=20
> > Hm, what does that mean?
>=20
> That making pause_submit alone atomic would not fix the issue with the
> approach taken in this patch, and the SRCU is needed to make sure any
> concurrent starts that haven't seen the new atomic value are done.

What I was hinting at is that the sentence's grammar is broken /
confusing ;)

> > The print tries allocate?? O=C3=B4
>=20
> AFAIK generally yes, kprint may allocate. I've been told off before for
> having them as part of -ENOMEM paths for this reason.

Who said that? Code?

A kprint prints into the statically allocated ringbuffer, always
overriding the oldest entry. Prints are used all over the place, also
in interrupt handlers and so on, so=E2=80=A6

>=20
> > Maybe this could be a separate cleanup patch. Tvrtko has sent a few of
> > these in the past.
>=20
> In my opinion, it would not make sense to change the wording of the print
> in this patch to not assume ENOMEM, just to then get rid of it altogether
> in a subsequent patch.

My point is that your removal of the print is unrelated to the bug
you're addressing.

> > The semantic meaning of -1 did not get clear to me.
> >=20
> > What do you need the third state for? Shouldn't true and false be
> > sufficient?
>=20
> No. We need to ensure wqueue_start does not see running=3D=3D0 and decide
> to restart it, we need to have a state other than 1 and 0 for the
> cmpxchg to do its job and return early on starts where it's already
> started as well as starts where teardown is indicated, but *not*
> return early on stops where teardown is indicated (but return early
> when it's already stopped).
>=20
> So, for wqueue_stop:
> - Entering with running=3D=3D0=C2=A0 -> exit early without touching queue=
s
> - Entering with running=3D=3D1=C2=A0 -> normal, disable the queues
> - Entering with running=3D=3D-1 -> normal, disable the queues
>=20
> and for wqueue_start:
> - Entering with running=3D=3D0=C2=A0 -> normal, re-enable and queue
> - Entering with running=3D=3D1=C2=A0 -> exit early without touching queue=
s
> - Entering with running=3D=3D-1 -> exit early without touching queues

Let's take a step back here. The bug you're addressing, where does it
occur?


>=20
> >=20
> > > +	/* Wait for all concurrent starts that haven't seen the teardown fl=
ag */
> > > +	synchronize_srcu(&sched->srcu);
> >=20
> > I think the comment would be unnecessary if 'srcu' had a better name.
> > 'is_running_srcu_syncer' or sth, and running -> is_running?
> >=20
>=20
> It allows drm_sched_fini to synchronise_srcu() to ensure that no
> drm_sched_wqueue_starts are occurring that still operate based on
> running !=3D -1. It is *the* mutual exclusion primitive used to make
> this entire thing sound.

I don't like the sound of this. Are you saying that the driver is
trying to kick a scheduler which itself has terminated?

// Thread A
drm_sched_wqueue_start(sched);

// Thread B
drm_sched_fini(sched);
kfree(sched);


Then the srcu would not only address a work item being restarted, but
also work around the driver having broken lifetime handling.

> > But in general we're going to the right direction here, thx for working=
 on it
>=20
> Fwiw Boris disagrees with the direction, he pointed out that since wqueue=
_start
> can never make the queue disables less than 0, a reordering to disable wo=
rk_tdr
> before then disabling the other two work items such that we know we're on=
e
> disable above whatever the driver is doing with wqueue_start/stop is enou=
gh.
> This would rid us of the need for srcu entirely. That's an alternate appr=
oach
> that may ultimately be simpler.


Is there a link or was this an off-list discussion?


P.
