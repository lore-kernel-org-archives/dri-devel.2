Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99ECB606A320
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 16:32:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=JHmZNQNK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EED0D10E2F4;
	Mon, 30 Nov 2026 16:32:07 +0000 (UTC)
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AF53410E2E2
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 16:32:01 +0000 (UTC)
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jdV0Z3zTjzKvms;
 Mon, 30 Nov 2026 17:31:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; 
 t=1796056318; h=from:from:reply-to:reply-to:subject:subject:date:date:
 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
 content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=i9+x9kUjaQb6ipSZkthC+fwW4zFvCbyzeWd6qtL7IOs=;
 b=JHmZNQNKLjZnVJCPTSooMX/QLzspjkxOhNVsOOvzObzF4qsYE9+tWSgsa4kJwLYJDv34oa
 vUyUZUchDiwfjBIBNRlYP1tiafdjfCpRo1HH+cGRhl0ZlJD2+xfVgWNXmXK06KPP486ODo
 Jhd6T97WdfpseginDUJ2xIQg67KXYM/KNu+bfOoSiGyKFwvfCXWYj6/1fjly94KJMn1u9R
 vKfvwu28oM1m7sB5+cBaTpUvN6j+uXhiIh1gWmZNyHEyES30I963zOkjxvd7/rYQAxMrVb
 WRgI6ohf4it5CC9ngvdvrcMqdI8F/r7XziHSIwvyc7f3fWl4H3jy0QLzgb7WqQ==
Message-ID: <649a3337c3a51bd5d8fc677e531aba4fd0a0afe9.camel@mailbox.org>
Subject: Re: [PATCH] drm/sched: Sanitise wqueue_start/wqueue_stop/is_stopped
 interleavings
From: Philipp Stanner <phasta@mailbox.org>
To: Boris Brezillon <boris.brezillon@collabora.com>, Nicolas Frattaroli
 <nicolas.frattaroli@collabora.com>
Cc: Matthew Brost <matthew.brost@intel.com>, Danilo Krummrich
 <dakr@kernel.org>,  Philipp Stanner <phasta@kernel.org>, Christian
 =?ISO-8859-1?Q?K=F6nig?= <ckoenig.leichtzumerken@gmail.com>,  Maarten
 Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann	 <tzimmermann@suse.de>, David
 Airlie <airlied@gmail.com>, Simona Vetter	 <simona@ffwll.ch>, Luben Tuikov
 <luben.tuikov@amd.com>, 	dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, 	kernel@collabora.com, stable@vger.kernel.org
Date: Mon, 30 Nov 2026 17:31:56 +0100
In-Reply-To: <20261130102418.68ed62fd@fedora1.home>
References: <20261128-drm-sched-fini-race-v1-1-9803ee8aa8b4@collabora.com>
 <20261130102418.68ed62fd@fedora1.home>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MBO-RS-ID: 2b94835fa579ef2ec45
X-MBO-RS-META: mfthbuy5z7g3bu8ttq1sdtuyzax7zyua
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 2026-11-30 at 10:24 +0100, Boris Brezillon wrote:
> Hi Nicolas,
>=20

[=E2=80=A6]

>=20
> This feels clunky given the newly introduced lock is taken in the
> stop/start helpers. I get that drm_sched_is_stopped() is the reason you
> have to enforce ordering with smp_store_release(), but mixing a lock
> for write accesses and lockless mechanism for read accesses feels odd.

+1

> > =C2=A0bool drm_sched_is_stopped(struct drm_gpu_scheduler *sched)
> > =C2=A0{
> > -	return READ_ONCE(sched->pause_submit);
> > +	/*
> > +	 * Ensure drm_sched_wqueue_{stop,start}() && drm_sched_is_stopped()
> > +	 * gives a consistent view to any observer that ensures no concurrent
> > +	 * starting or stopping operation is ongoing.
> > +	 */
> > +	return smp_load_acquire(&sched->pause_submit);
>=20
> This is all super fragile IMHO, because it relies on the fact the state
> of the scheduler doesn't change between the moment this helper is called
> and the moment the caller decides to do something with the result.

+1

> Acquiring the newly introduced pause_lock doesn't help unless we turn
> drm_sched_is_stopped() into drm_sched_is_stopped_locked() and force the
> caller to check the pause_submit state and do the associated action

The "caller" is the right keyword here.

> My gut feeling is that we should find a way to kill
> drm_sched_is_stopped() altogether and try to find a replacement for all
> the current users.

This existing is_stopped() mechanism seems to be yet another relic
where the gpu_scheduler is used a synchronisation mechanism and a
storage vessel for knowledge that lies in the driver.

The driver stops the scheduler, so it knows that it has stopped it. Why
does it need to check at another place with drm_sched_is_stopped()?

I agree that this function shouldn't exist, and the state for which
function it has called on which object should be stored in driver data.
A first glance at the xe code looks as if there is synchronisation with
a mutex in place there, which is likely the reason why the explosion
has not been observed there.

amdgpu also seems to hold a mutex, except for in
amdgpu_multi_ring_reset_helper_begin().

@Christian, any info on that?


P.
