Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD347606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 09:09:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=KOo5JNcE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 40AFD10E57A;
	Thu,  3 Dec 2026 09:09:43 +0000 (UTC)
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 43A9010E2E6
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 09:09:37 +0000 (UTC)
Received: from smtp102.mailbox.org (smtp102.mailbox.org
 [IPv6:2001:67c:2050:b231:465::102])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jg82k55S2zKnCL;
 Thu, 03 Dec 2026 10:09:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; 
 t=1796288974; h=from:from:reply-to:reply-to:subject:subject:date:date:
 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
 content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=VmcSP2CP0Gyw8YOpqG74VnAMcyM5bXTG/WJjyrIh/lQ=;
 b=KOo5JNcE7dT2SSNHPEnBSNan7hz6o0Ue8yMT4UELjkWMcs0V9bL1rMGKwdz7iBBugJqrmI
 oRWjGV7dZ7tfvauAHoZ7F/HxX3tvl0qj5cdmH539hd7fWHLK0FyeAhUdJTR0hM2ajQWBNe
 HTAlSF6QeLkM5Yi+jlmsLWzJ2wtrKUExhSz4sPmD+JZoTt+Xmzbl0pMbub78A9BJdtQrRr
 npdo/fVCPHv3PaHwbxQuIN1q59lQJlFwfjjSLE7lqHVhiltbYVCLpiKyt9Wx/9Nm+o/HN6
 D63QLeKAX3Mj+m6U5IwplB9jDcagWpH0hPn/6Jax3vxAzsLV+/g6rGd5mND8sg==
Message-ID: <b1106df0b2336466d8fd47241951b4d878d4f3db.camel@mailbox.org>
Subject: Re: [PATCH] accel/rocket: Parallelize independent jobs across cores
From: Philipp Stanner <phasta@mailbox.org>
To: Gyeyoung Baek <gye976@gmail.com>, Tvrtko Ursulin <tursulin@ursulin.net>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>, 
 Heiko Stuebner	 <heiko@sntech.de>, David Airlie <airlied@gmail.com>, Simona
 Vetter	 <simona@ffwll.ch>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>,  Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, Philipp
 Stanner <phasta@kernel.org>, Danilo Krummrich <dakr@kernel.org>, Christian
 =?ISO-8859-1?Q?K=F6nig?=	 <christian.koenig@amd.com>
Date: Thu, 03 Dec 2026 10:09:31 +0100
In-Reply-To: <CAKbEznsUgT=n=eya3gk3d-RTft7FsDh+J2ANh0UNpgN-wgiwSg@mail.gmail.com>
References: <20261202100555.3122236-1-gye976@gmail.com>
 <29badb49-7a4c-44af-be4d-f464e949452b@ursulin.net>
 <fe7eedbe-02ff-412e-91c8-f81e937b12d9@ursulin.net>
 <CAKbEznsUgT=n=eya3gk3d-RTft7FsDh+J2ANh0UNpgN-wgiwSg@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MBO-RS-ID: c44bb118151934b02b0
X-MBO-RS-META: bde373gwpeoi3mh6bjbyet3cddb8y19d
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

+Cc Christian

On Thu, 2026-12-03 at 13:12 +0900, Gyeyoung Baek wrote:
> > > In general, the problem with why a single entity does not work really=
 is
> > > that drm_sched_entity_select_rq() has this artificial coupling
> > > preventing run queue / scheduler changes while there are queued or
> > > active jobs in the entity. In the ideal world it should work.
> >=20
> > Scratch this, I got confused due context switching. One entity shouldn'=
t
> > execute in parallel to itself is fundamental.
>=20
> Yes. So an entity alone can't run jobs that don't depend on each other
> concurrently on the cores of hardware like rocket.
>=20
> I think drm_sched needs a new queue object, separate from the entity,
> that orders jobs only by their dependencies:
>=20
> - An entity orders its jobs in two ways:
> =C2=A0 1. the dependency fences of each job
> =C2=A0 2. the order in which the jobs were queued

I don't think that's a formally correct description. jobs within an
entity are always ordered as FIFO, hence point 2 from your list.

Dependency fences merely determine which entity is runnable.

>=20
> - The problem is 2. Because of it, a job waits for the job queued before
> =C2=A0 it even without a dependency, so rocket had to work around it with=
 one
> =C2=A0 entity per core.

Can you elaborate a bit more how your hardware works. So what other
drivers call their ring, for you consists of multiple cores, and each
core can process 1 job in parallel?

If my description above is correct, then it would seem that having one
entity per core is the right thing to do. Or do they then not match the
user(space) queues?

> - 1 can express 2: if each job depends on the previous one, we get 2.
> =C2=A0 So an interface that orders jobs by 1 alone is the more general on=
e.
>=20
> I also think drm_sched should provide this, as other multi-core
> accelerators need the same (e.g. the thames driver). I only did it in
> rocket to start small.
>=20
> Please let me know if I got anything wrong so far. Otherwise I'll send
> an RFC.

drm_sched is unfortunately not a very stable code base, so if we can
avoid a big rework completely re-conceptualizing the concept of an
entity, that would be kind of nice :(


Thx
Philipp
