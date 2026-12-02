Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38A78606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 13:36:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=HSHYfHn5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ABA6E10FF60;
	Wed,  2 Dec 2026 13:36:38 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ACDAB10FF60
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 13:36:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1796218590;
 bh=zLrek6Rii4UzUMHIV9rtf5CcTgza1Ta5EVcjLPCcRew=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
 b=HSHYfHn5Bfx6h2KI2u4lmBTHO4l7iFfAkXkmDJBfNtZuBSM66ys7gDNUwx5xQO7DC
 dUpjFUEuDChku+ASZLzFGS42b1/rvynPmOdgb4Lg3SIh3AgLtLvl/4apnH9RfteQwS
 qXwr8d1TO2ZwVvM6TOzNZzLS9ntB6zgkO3drurVUcFpRfinzu3XQORrmV+dIVHDp7n
 5YM0LPRCR1OPTtBw/rkYMNPv/hVV/yk4oEjeFCjlmsOkvk3XwvlnXKbeshjddgYD5P
 5As9RhKi5zvLNDi3+Irzql7za87BQEOz7uZckMDolivx27/PNd1m4kfFLXRzg/nmde
 mMGs6OWSS4oHg==
Received: from fedora1.home (unknown [100.64.0.11])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 (Authenticated sender: bbrezillon)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 44C6117E079B;
 Wed, 02 Dec 2026 14:36:29 +0100 (CET)
Date: Wed, 2 Dec 2026 14:36:17 +0100
From: Boris Brezillon <boris.brezillon@collabora.com>
To: Philipp Stanner <phasta@mailbox.org>
Cc: phasta@kernel.org, Steven Price	 <steven.price@arm.com>, Liviu Dudau
 <liviu.dudau@arm.com>, Akash Goel	 <akash.goel@arm.com>, Karunika Choo
 <karunika.choo@arm.com>, Lukas Zapolskas	 <lukas.zapolskas@arm.com>, Chris
 Diamand <chris.diamand@arm.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard	 <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie  <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Sumit Semwal	 <sumit.semwal@linaro.org>,
 Christian =?UTF-8?B?S8O2bmln?=	 <christian.koenig@amd.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, Xianzhong Li	
 <xianzhong.li@nxp.com>
Subject: Re: [PATCH v4 1/3] drm/sched: Eliminate NOP dependencies at
 insertion time
Message-ID: <20261202143617.70bec705@fedora1.home>
In-Reply-To: <132576bb9d5bac3f5a51f739436d2d2db4106341.camel@mailbox.org>
References: <20261202-panhtor-dep-skip-v4-0-f84482d7a49c@collabora.com>
 <20261202-panhtor-dep-skip-v4-1-f84482d7a49c@collabora.com>
 <132576bb9d5bac3f5a51f739436d2d2db4106341.camel@mailbox.org>
Organization: Collabora
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Philipp,

On Wed, 02 Dec 2026 13:37:34 +0100
Philipp Stanner <phasta@mailbox.org> wrote:

> Yo Boris,
>=20
> On Wed, 2026-12-02 at 12:34 +0100, Boris Brezillon wrote:
> > All dependencies get added through drm_sched_job_add_dependency() or
> > variants that call drm_sched_job_add_dependency() internally. At this
> > point, the job is already attached an entity, and we can do the =20
>=20
> typo, attached *to* an entity

Will fix.

>=20
> [=E2=80=A6]
>=20
> > =C2=A0	}
> > diff --git a/drivers/gpu/drm/scheduler/sched_internal.h b/drivers/gpu/d=
rm/scheduler/sched_internal.h
> > index 32d3ddb820be..b7afed36b915 100644
> > --- a/drivers/gpu/drm/scheduler/sched_internal.h
> > +++ b/drivers/gpu/drm/scheduler/sched_internal.h =20
>=20
> Personally, I'm not a huge fan of code in headers anymore since it
> makes finding things more bothersome than when it'd be concentrated in
> sched_entity.c; but I'm not sure whether the kernel has a policy on
> that.

For such simple helpers, it lets the compiler inline things directly
rather than relying on LTO to figure it out (note that if both users
were in sched_main.c, I would have put the helper there, but here we
have one caller in sched_main.c and the other one in sched_entity.c).
BTW, we have such inline helpers defined in header files spread
throughout the codebase, so I'd be surprised if it was
forbidden/discouraged. It's this sort of things where you have to trust
you own judgment (is the helper short enough, is this violating API
layering, ...). As for searching stuff in the code base, I think we
have good enough LSPs with decent IDE integration that it shouldn't
really be a problem. And for old school devs, "git grep to the rescue"
;-).

>=20
> > @@ -122,6 +122,26 @@ drm_sched_entity_is_ready(struct drm_sched_entity =
*entity)
> > =C2=A0	return true;
> > =C2=A0}
> > =C2=A0
> > +/**
> > + * drm_sched_entity_can_skip_dependency() - Check if a dependency can =
be skipped.
> > + * @entity: entity the dependency will be waited on =20
>=20
> This reads confusing.
>=20
> "entity for whose job the dependency will be set"?

It's still confusing, I think, especially since there's no notion of
job at this level. How about "entity that waits on this dependency"?

>=20
> > + * @fence: fence representing the dependency =20
>=20
> Maybe call it dependency, or dep_fence?

I was just trying to be consistent with the existing helpers which name
this parameter "fence".

>=20
> > + *
> > + * Returns true if the dependency can be skipped, false if it can't. =
=20
>=20
> nit: Official kernel doc style says that the return statement should be
> marked with "Return: "

Will fix.

>=20
> > + */
> > +static inline bool
> > +drm_sched_entity_can_skip_dependency(struct drm_sched_entity *entity,
> > +				=C2=A0=C2=A0=C2=A0=C2=A0 struct dma_fence *fence)
> > +{
> > +	/*
> > +	 * Fence is a scheduled/finished fence from a job
> > +	 * which belongs to the same entity, we can ignore
> > +	 * fences from ourself
> > +	 */ =20
>=20
> nit:
> since you're already touching it, maybe wrapp the comment to 80 chars?

Sure, I can do that.

>=20
> > +	return fence->context =3D=3D entity->fence_context ||
> > +	=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 fence->context =3D=3D entity->fe=
nce_context + 1;
> > +}
> > +
> > =C2=A0void drm_sched_entity_stats_release(struct kref *kref);
> > =C2=A0
> > =C2=A0/**
> > diff --git a/drivers/gpu/drm/scheduler/sched_main.c b/drivers/gpu/drm/s=
cheduler/sched_main.c
> > index 85a49e219837..5f123a5e39ff 100644
> > --- a/drivers/gpu/drm/scheduler/sched_main.c
> > +++ b/drivers/gpu/drm/scheduler/sched_main.c
> > @@ -678,6 +678,11 @@ int drm_sched_job_add_dependency(struct drm_sched_=
job *job,
> > =C2=A0	if (!fence)
> > =C2=A0		return 0;
> > =C2=A0
> > +	if (drm_sched_entity_can_skip_dependency(job->entity, fence)) {
> > +		dma_fence_put(fence);
> > +		return 0;
> > +	} =20
>=20
>=20
> But otherwise cool patch. Just the other day I had been wondering why
> we do that check so late currently.

Thanks for the review.

Boris
