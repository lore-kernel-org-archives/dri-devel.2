Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37519606A68B
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:09:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=SqhP4x3W
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A2549112084;
	Wed,  2 Dec 2026 10:09:28 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 01200112084
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 10:09:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1796206160;
 bh=hVZX9fm/yd2oczP6XIeNol/sjxjkLse65C9FSyMQghg=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
 b=SqhP4x3WmJHGLRKemfGKD1N21Zzz8Yw0ex0PLpqhAjta08XdF7VpIPvGVIEa4IFaR
 lHTdQPBJtYtKUsG3TLXjyw4RntBXO96qxF4EAegRaqRQtIV1DO3FWxJwwGTm6egZPu
 XpLto/4zHvAAGwfGZ4en3OKAYPTIs+Td1SG8f0GywZoA6wBNXlUtt8/ROuOjG/Zefj
 BD2iz/01jJrBZLQgQYc19maVl1arIK+D86u1knwaAqtDLOAqDAzIXFRYzI8x7HwL8z
 zzqf96zakWK6qqpPI9Oj+CNQ1zCzFQjQ1sGYmREiIrsht7DQgnBQOFjJbb6RwBPTQC
 DrcGKn3/fs1wQ==
Received: from fedora1.home (unknown [100.64.0.11])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 (Authenticated sender: bbrezillon)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id AC1F617E054F;
 Wed, 02 Dec 2026 11:09:19 +0100 (CET)
Date: Wed, 2 Dec 2026 11:09:14 +0100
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
Subject: Re: [PATCH] drm/panthor: Skip job dependencies when we can
Message-ID: <20261202110914.24479237@fedora1.home>
In-Reply-To: <e53389813348fb03d55eb0e4f9a5826f3b4c6981.camel@mailbox.org>
References: <20261201-panhtor-dep-skip-v1-1-432f313dea0f@collabora.com>
 <e53389813348fb03d55eb0e4f9a5826f3b4c6981.camel@mailbox.org>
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 01 Dec 2026 15:09:47 +0100
Philipp Stanner <phasta@mailbox.org> wrote:

> On Tue, 2026-12-01 at 14:58 +0100, Boris Brezillon wrote:
> > If a job is passed a dependency that's coming from the same queue the
> > job is targeting, we can get rid of the dependency because of the
> > implicit serialization provided by the queue. =20
>=20
> Shouldn't drm_sched be doing that already? See below.

It does do that if the dependency added to the XArray is not a
container fence. But the case we're having here is a fence_array
(sync_fd export) or fence_chain (timeline syncobj) being added directly
to the dependency list.

>=20
> Am I understanding correctly that someone sets a dependency for
> something on the same userspace context, not merely relying on FIFO
> behavior?

Most of the time userspace gets passed objects to wait on
(Vk[Timeline]Semaphore/Fence) without knowing where they come from, so
extracting info on whether this is the same queue or not is hard to
figure out at this level. The KMD has full knowledge of this, which
makes it the perfect place to do the NOP-dep eviction.

>=20
> JobQueue currently is not deadlock-resistant against that because I
> expected drivers to ignore such deps.

Yep, it's not so much that we're running into a deadlock. This patch
really is about optimizing stuff by letting drm_sched queue the job
before its predecessor on the same queue are done. By doing that, we
avoid an extra FW <-> CPU round-trip to signal the fence and wake up
drm_sched to re-evaluate the current entity dependency and finally
push the job to the ringbuf.

>=20
> >=20
> >  =20
>=20
> [=E2=80=A6]
>=20
> > =C2=A0
> > +static bool can_skip_dep(const struct drm_sched_job *job, struct dma_f=
ence *fence)
> > +{
> > +	if (!fence)
> > +		return true;
> > +
> > +	/* This fence comes from our queue, and the serialization happening at
> > +	 * the queue level makes it so we can skip the CPU wait.
> > +	 */
> > +	if (fence->context =3D=3D job->entity->fence_context ||
> > +	=C2=A0=C2=A0=C2=A0 fence->context =3D=3D job->entity->fence_context +=
 1)
> > +		return true;
> > + =20
>=20
> [=E2=80=A6]
>=20
> > +		if (can_skip_dep(job, fence)) {
> > +			dma_fence_put(fence); =20
>=20
> drm_sched does:
>=20
> static bool drm_sched_entity_add_dependency_cb(struct drm_sched_entity *e=
ntity,
> 					       struct drm_sched_job *sched_job)
> {
> 	struct drm_gpu_scheduler *sched =3D entity->rq->sched;
> 	struct dma_fence *fence =3D entity->dependency;
> 	struct drm_sched_fence *s_fence;
>=20
> 	if (fence->context =3D=3D entity->fence_context ||
> 	    fence->context =3D=3D entity->fence_context + 1) {
> 		/*
> 		 * Fence is a scheduled/finished fence from a job
> 		 * which belongs to the same entity, we can ignore
> 		 * fences from ourself
> 		 */
> 		dma_fence_put(entity->dependency);
> 		return false;
> 	}
>=20
>=20
>=20
> I seem to be missing something, because at first glance drm_sched
> should ignore your added dependencies.

The catch here is that it doesn't work with container fences. So,
either we explode container fences at insertion time (when
drm_sched_job_add_dependency() & co is called), or we do it in
drm_sched_entity_add_dependency_cb() and try to see through the
container. The former potentially means adding more entries in the
Xarray, the latter implies reworking the entity dep tracking logic to
save the position inside the container being considered (so basically
an _unwrap() cursor stored somewhere). There's also the case where the
GPU <-> CPU round-trip doesn't matter because the HW pipeline
capabilities are too limited (if you have a queue of exactly one job,
you'll have to wait for the previous job to signal its fence before
pushing a new job anyway, so there's no point splitting container
fences if it doesn't save you this round-trip).

TL;DR yes drm_sched has this logic baked in, but it's highly dependent
on how the driver adds its dependencies, and panthor was just ignoring
this fact until now.
