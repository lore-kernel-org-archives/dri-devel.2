Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8393E606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 12:54:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=U/JQOTFZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BF9BC10E435;
	Thu, 17 Dec 2026 12:54:26 +0000 (UTC)
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C267410E435;
 Thu, 17 Dec 2026 12:54:19 +0000 (UTC)
Received: from smtp202.mailbox.org (smtp202.mailbox.org
 [IPv6:2001:67c:2050:b231:465::202])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jqrMX5BnGzKqc1;
 Thu, 17 Dec 2026 13:54:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; 
 t=1797512056; h=from:from:reply-to:reply-to:subject:subject:date:date:
 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
 content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=woVbXboeMLJu0S09eXk0riIqDVc221JodCjShQJV4Rs=;
 b=U/JQOTFZmPXZMrp1y3qHPbE3u64UweS9uQEyqUgelwJn6IC1SffgfimvL8coeiI9eDv0wp
 MZOxOmovTW7w++CcWAQsJnHKP2YrZ8jKrJK8VZvW0HzXLqIwALYDOxP8eZHYOrjHCm4x+e
 BZKXQ69qkRqHRbpR6FwcC4NgwYVgQCJPrVsq1Ucnsx+mnTR63GUIklq/iiyvPK16i7ClUO
 wut8v084lf8zY2BBnyY7mj5KqqPeLmpulwbLgIeTBf6nE4rzeW1U4w8ZsvNQsM/8+47fpc
 RQMnK8UvROjWh0qbSGosI/Zse8Q/wCGtpNjtC16v2acXvybCYoIvUvTkH0mpmQ==
Message-ID: <6c68cc7bcafc3463aa01aa9d26d6a11d578a356d.camel@mailbox.org>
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
Date: Thu, 17 Dec 2026 13:54:11 +0100
In-Reply-To: <20261216-drm-sched-fini-race-v2-1-ca8319d70f99@collabora.com>
References: <20261216-drm-sched-fini-race-v2-0-ca8319d70f99@collabora.com>
 <20261216-drm-sched-fini-race-v2-1-ca8319d70f99@collabora.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MBO-RS-ID: 64f79b2958a0e3ad949
X-MBO-RS-META: mzhajh4d7xwtjkdhsucc55pn7jziss5s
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2026-12-16 at 16:51 +0100, Nicolas Frattaroli wrote:
> a single atomic register does not a mutual exclusion primitive
> make.

Hm, what does that mean?

> The effect of this is that work_run_job and work_free_job could re-queue
> each other. More pressingly, work_tdr could restart the wqueue entirely,
> as it might trigger a drm scheduler reset. This means that during
> drm_sched_fini, a late running timeout job could re-start the work

s/timeout/timedout

Important little difference :)

Or maybe better "timewout worker"?

> queue, queue jobs, and cause a null pointer dereference on sched_rq in
> the work function.
>=20
> To fix this, use SRCU as a handy way to define a critical section during
> wqueue_start which teardown can synchronise with. pause_submit is
> replaced with a "running" atomic, which can emulate both the old (but
> busted on SMP systems) unbalanced starts/stops behaviour, and serve as a
> teardown flag during drm_sched_fini.

I would cut the "emulate" wording. It's a more robust replacement for
the old mechanism.

> To initialise the SRCU, the drm_sched_init function is lightly
> refactored. Doing a debug print during -ENOMEM is generally agreed to be
> not very useful as the print itself will also be unable to allocate, so
> it's removed altogether.

The print tries allocate?? O=C3=B4

Maybe this could be a separate cleanup patch. Tvrtko has sent a few of
these in the past.

>=20
> @@ -1223,13 +1230,17 @@ void drm_sched_fini(struct drm_gpu_scheduler *sch=
ed)
> =C2=A0{
> =C2=A0	int i;
> =C2=A0
> +	atomic_set(&sched->running, -1);

The semantic meaning of -1 did not get clear to me.

What do you need the third state for? Shouldn't true and false be
sufficient?

> +	/* Wait for all concurrent starts that haven't seen the teardown flag *=
/
> +	synchronize_srcu(&sched->srcu);

I think the comment would be unnecessary if 'srcu' had a better name.
'is_running_srcu_syncer' or sth, and running -> is_running?


> =C2=A0	drm_sched_wqueue_stop(sched);
> =C2=A0
> =C2=A0	/* Wakeup everyone stuck in drm_sched_entity_flush for this schedu=
ler */
> =C2=A0	wake_up_all(&sched->job_scheduled);
> =C2=A0
> =C2=A0	/* Confirm no work left behind accessing device structures */
> -	cancel_delayed_work_sync(&sched->work_tdr);
> +	disable_delayed_work_sync(&sched->work_tdr);

Is that change for performance reasons? Has the comment above to be
adjusted?

>=20
> @@ -1314,9 +1327,14 @@ EXPORT_SYMBOL(drm_sched_wqueue_ready);
> =C2=A0 */
> =C2=A0void drm_sched_wqueue_stop(struct drm_gpu_scheduler *sched)
> =C2=A0{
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

In JobQueue we do a synchronize_srcu() here to ensure that everyone has
seen the update. Only this way you know that all workers have really
stopped once this function returns. Why is that not done here?

> =C2=A0}
> =C2=A0EXPORT_SYMBOL(drm_sched_wqueue_stop);
> =C2=A0
> @@ -1331,9 +1349,13 @@ EXPORT_SYMBOL(drm_sched_wqueue_stop);
> =C2=A0 */
> =C2=A0void drm_sched_wqueue_start(struct drm_gpu_scheduler *sched)
> =C2=A0{
> -	WRITE_ONCE(sched->pause_submit, false);
> -	queue_work(sched->submit_wq, &sched->work_run_job);
> -	queue_work(sched->submit_wq, &sched->work_free_job);
> +	guard(srcu)(&sched->srcu);

What does the guard achieve here?

> +
> +	if (atomic_cmpxchg(&sched->running, 0, 1))
> +		return;
> +
> +	enable_and_queue_work(sched->submit_wq, &sched->work_run_job);
> +	enable_and_queue_work(sched->submit_wq, &sched->work_free_job);

If you unconditionally queue the workers, as we used to do, then they
will always see the flag in the right state. workqueue ensures
ordering.

Right?

> =C2=A0}
> =C2=A0EXPORT_SYMBOL(drm_sched_wqueue_start);
> =C2=A0
> @@ -1345,7 +1367,7 @@ EXPORT_SYMBOL(drm_sched_wqueue_start);
> =C2=A0 */
> =C2=A0bool drm_sched_is_stopped(struct drm_gpu_scheduler *sched)
> =C2=A0{
> -	return READ_ONCE(sched->pause_submit);
> +	return !atomic_read(&sched->running);

So how do you interpret -1 here? 0 and -1 are both just "stopped =3D=3D
true", aren't they?




But in general we're going to the right direction here, thx for working on =
it


Philipp
