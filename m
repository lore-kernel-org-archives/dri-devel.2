Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86EF2606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 08:34:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tZ8Padgl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D323010E2BD;
	Sun,  6 Dec 2026 08:34:41 +0000 (UTC)
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com
 [209.85.128.172])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D8BF710E2BD
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 08:34:35 +0000 (UTC)
Received: by mail-yw1-f172.google.com with SMTP id
 00721157ae682-8b4fb5d96b3so31469077b3.1
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 00:34:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796546074; cv=none;
 d=google.com; s=arc-20260327;
 b=cZ9FolXNp7QqFreYYHFzC5BixIJSpFgD4iRph3aGPG5zW43KFRah2wcNekvxqZtbZL
 leeZFgK3ZSH7VlDjaJ49+cnYuuOtcRCsRzsf2sBmKNCdPxHugbuRWt0Io1wmsSaW7xFK
 chnndwernWPxbLIhBTP2neArT/rfvotU5jJ0trycrpu9qWj/grxGVumh1g7WwUEFn8ZV
 nLzEFiSbWF5LJ1FvclTGlp/GiVVhpebKN+WhNJS1Fsa0JbrZ0SzdTH0FUemtbwyIB3Pu
 /GEI+O0HIY1LDztzsLxrNpSYHGej9kU+/XKMWMKgr0ATHQ3LVMO7b2mN86j4oo6bycpu
 dY/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=yK1eIhqjzQdTqboc0oZCC9ym7fRLIWgULkkZd7uFblQ=;
 fh=REpYfrf5LpNkvyklF+LxleDAtTW9X8yC0bfd8d/C/M0=;
 b=MalgrR3d6RM/lPIkdgeoi4swAGYrDi9bIDVpjs3kUgmZ7CRs8O8xUluQQN8TaRfvSF
 eTaFJuYlEocJfF1YzDvgXLBxF2mgrDx8jG2bVwx2haKLOgapA0NsYDlSWmmatCiEzlbo
 D9EH+K27FBrnnjuvhrNN9bPv/gUUErfdtxtt2XK0mBRoTsAxdU0fC42vbrPUI1JGFCGv
 LVf5p/PcSm9Hd7VhMo3qpizc0PO5rZ+u1/rqkWyWqfR6EL1oitrm5tovD7yN7zDFxYXw
 CJx8Oyukae/5dqN7E6wYvEYxLsjUk8U/2CUR82jqXbFIEDCCvIrR9i9lUVJz/aCLdFIu
 xM3A==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796546074; x=1797150874; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=yK1eIhqjzQdTqboc0oZCC9ym7fRLIWgULkkZd7uFblQ=;
 b=tZ8Padglawz3VnmNKQCGFdvv36pUAlQVX91IebvVIcxi9pGrJ7KzgCuYeL49RErI4F
 MFqIwyIJhwS4+5G6e7AwtSsB9LNnpS+1lA16R/iMzSmLBtdPZ6E3VBv90GDzMW8Tk/X3
 3Gz5rOqHAJ3vDsMGhr8IhjW0MF3Q8YsgCNbBxoL/d6jpA2srahnd7tAlp/z9PTr0+e9T
 De4hLySQ6YB3Z2092H+IcKtpCh1zmkJ+NIUHLkELJYeLmb3Zpoijy5IGOrZV1rVKF8ps
 bsm3R8zc3pyGYvGHLDXzJ+yXIvo6e9INAeGPjTuvzSuEGT8gU6u/t7v0G+DWMeodRhTg
 RnnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796546074; x=1797150874;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=yK1eIhqjzQdTqboc0oZCC9ym7fRLIWgULkkZd7uFblQ=;
 b=UjhfJgMKLtVkf4Gf8nVVEP0MhEjR7wu8Ejbcs1vdcu8IVWNPcpJ28Vo8QCKnc3Ut2E
 IaLsJ1BbtVXCwIpGvWx7DltNBV15Ss8xrNh7jpkQ1N9zrhkS3PqzDspVvTRgAU7TCus9
 xocET/BPZ/IrE4mSfWJMeEdrJ7wYG2BJ+RRbwi/f2jkzOaha3Bu063/W69+ToOaHzGTR
 mkKVMeYf0U2R04I0besNSMe/oQKkLN+NgsotQ1OfgN71cUD8q3tWItqYXsB7eeEx7oE9
 6Ocf9Zi38vYRwXsnGvGhiOyl0yoCNwSygOp6X3g58cQ++VWjaOfdfc8tW8e5fZCKgRLi
 zPEw==
X-Forwarded-Encrypted: i=1;
 AL+hErFmWLT7lFeKAJ5juw9tmI0RnA3VcfRSDcjm0qAt0pT6nW/VPohm5R4mcnnwd5XiRUQK3TwLXkYgLro=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEsG85UE6cMYZwA98sBSPVG2u76x2AJZgeSiUHNQg2bayiUjWL1
 ninMeJPC8Xz2HfHuzNvCjVRjmb8dLD5a6kusDQ58A46CJKXZ2xJU4Ta0IWOaXatKOV4s2QfPUfL
 d85YjzjxQE+GAI9trUNArJ7Ku5xOliGU=
X-Gm-Gg: AZFdTZcQ/WBKDavmqjbIGSFJWRHLaWowImswVSHgqzv89orfJZFFZsDUy47QwN2FWBL
 v+/Jden42i1qvBT9REQpKGdCdWCNkSFZXJcip5wCTteCGB+qNvRnQNti6n+NH9rKplFGj6HWiJD
 u0pPoy8E8nCesVqapJVbU2x0XoHoQ14f34jA+lhmnNYsec6cO3gHraZ8ym4iFeT59WxIGkfHRp5
 yjagkyPwVf0ZmKfL9ZVMTBNRDbKXgvseUhYjxnnPZAFYEnovIS+Fg6AvJPTuOt4hpw3hOL6CKx/
 bqJi4G4E4NlWLJ0XvGaB+LfxK0F4iUOEpCj05JzwHpJcSHi4W80rGNgzLar29+EXmOzrCpdrSqz
 4f6DlpGFN/nkcr2OeQHirrWZDBhw4VigQe5uz4Jm5gww27/zcAWjDI1A6DBlN
X-Received: by 2002:a05:690c:9d:b0:8b4:c1ef:e027 with SMTP id
 00721157ae682-8b5f5d02d27mr45762857b3.9.1796546074576; Sun, 06 Dec 2026
 00:34:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202100555.3122236-1-gye976@gmail.com>
 <29badb49-7a4c-44af-be4d-f464e949452b@ursulin.net>
 <fe7eedbe-02ff-412e-91c8-f81e937b12d9@ursulin.net>
 <CAKbEznsUgT=n=eya3gk3d-RTft7FsDh+J2ANh0UNpgN-wgiwSg@mail.gmail.com>
 <b1106df0b2336466d8fd47241951b4d878d4f3db.camel@mailbox.org>
In-Reply-To: <b1106df0b2336466d8fd47241951b4d878d4f3db.camel@mailbox.org>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sun, 6 Dec 2026 17:34:23 +0900
X-Gm-Features: Aa3M54pYZoKLSuyaZ_jgfLG1TFS6837Yg9lJ7V2arGFo1U3EGSOY7-NAaC-Ujbg
Message-ID: <CAKbEznuUBefS+dB5ZjaDMZYTm+YGz405TX36vDGY5wBtvo1CtA@mail.gmail.com>
Subject: Re: [PATCH] accel/rocket: Parallelize independent jobs across cores
To: phasta@kernel.org
Cc: Tvrtko Ursulin <tursulin@ursulin.net>, Tomeu Vizoso <tomeu@tomeuvizoso.net>,
 Oded Gabbay <ogabbay@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Danilo Krummrich <dakr@kernel.org>, 
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Philipp, Tvrtko,


Before answering inline, here is how I see the problem. Please correct
me where I'm wrong.

In short: the entity-to-scheduler step has drm_sched_pick_best(),
and I think the job-to-entity step needs the same kind of selection.

1. Why this need is new

- GPUs so far: the hardware spreads the workload of one job over its
  cores, or firmware assigns the jobs. So the software abstraction
  could be as simple as one FIFO per client (the entity) feeding one
  scheduler.

- NPUs like rocket: there are N cores and nothing in front of them
  that distributes jobs. One job runs on one core. So software has to
  spread the jobs of one client over the N cores, and one FIFO can't
  do that.

2. What follows from an entity being a FIFO

The jobs of one entity run one after the other. For example, 3
independent jobs in one entity still run one at a time, even with 3
idle cores.

-> One entity per core is needed, because jobs that should run in
   parallel must be in different entities.

-> Each job then needs an entity picked for it. pick_best() can't do
   this: it attaches an entity to a scheduler, and putting a job into
   an entity happens before that.

-> The entity-to-scheduler mapping can then be fixed 1:1. Once the jobs
   are spread over the entities, what runs in parallel is decided, and
   nothing is left to pick.

Tvrtko, you suggested giving all schedulers to all entities and letting
drm_sched_pick_best() spread them.
The above is why I kept them fixed instead.



On Thu, Dec 3, 2026 at 6:09=E2=80=AFPM Philipp Stanner <phasta@mailbox.org>=
 wrote:

> On Thu, 2026-12-03 at 13:12 +0900, Gyeyoung Baek wrote:
> > > > In general, the problem with why a single entity does not work real=
ly is
> > > > that drm_sched_entity_select_rq() has this artificial coupling
> > > > preventing run queue / scheduler changes while there are queued or
> > > > active jobs in the entity. In the ideal world it should work.
> > >
> > > Scratch this, I got confused due context switching. One entity should=
n't
> > > execute in parallel to itself is fundamental.
> >
> > Yes. So an entity alone can't run jobs that don't depend on each other
> > concurrently on the cores of hardware like rocket.
> >
> > I think drm_sched needs a new queue object, separate from the entity,
> > that orders jobs only by their dependencies:
> >
> > - An entity orders its jobs in two ways:
> >   1. the dependency fences of each job
> >   2. the order in which the jobs were queued
>
> I don't think that's a formally correct description. jobs within an
> entity are always ordered as FIFO, hence point 2 from your list.
>
> Dependency fences merely determine which entity is runnable.

Right, I was wrong. The dependency fences only decide whether the head
job can go, and the order is FIFO only. The summary above starts from
this.

> >
> > - The problem is 2. Because of it, a job waits for the job queued befor=
e
> >   it even without a dependency, so rocket had to work around it with on=
e
> >   entity per core.
>
> Can you elaborate a bit more how your hardware works. So what other
> drivers call their ring, for you consists of multiple cores, and each
> core can process 1 job in parallel?

To be exact, there is one ring (drm_gpu_scheduler) per core.
A core runs one job at a time, and the cores run in parallel.
No hardware or firmware in front of the cores distributes jobs.

> If my description above is correct, then it would seem that having one
> entity per core is the right thing to do. Or do they then not match the
> user(space) queues?

Agreed, one entity per core is right.

They don't match the userspace queues 1:1. rocket has no queue object;
one fd is one submission path. That leaves two ways to spread the jobs
over the entities:

1. Expose one queue per core to userspace, and userspace picks a queue
for each job.
2. Userspace submits to one path, and the kernel spreads the jobs.

The problem with 1 is that userspace can't know which core is idle. The
cores are shared by several processes, and only the kernel sees all of
the load.

So I think 2 is the right abstraction: userspace only submits jobs, and
the kernel decides which core runs them. The patch I sent does this.

> > - 1 can express 2: if each job depends on the previous one, we get 2.
> >   So an interface that orders jobs by 1 alone is the more general one.
> >
> > I also think drm_sched should provide this, as other multi-core
> > accelerators need the same (e.g. the thames driver). I only did it in
> > rocket to start small.
> >
> > Please let me know if I got anything wrong so far. Otherwise I'll send
> > an RFC.
>
> drm_sched is unfortunately not a very stable code base, so if we can
> avoid a big rework completely re-conceptualizing the concept of an
> entity, that would be kind of nice :(

Agreed, I don't want to touch entities or run-queues.
What I have in mind now is a small layer on top of entities,
which holds one entity per core and picks one for each job.

To sum up:
the patch I sent implements the job-to-entity selection inside rocket.
Other N-core hardware with nothing distributing jobs
needs the same logic, so I think it is better placed in drm_sched.

If nothing above is wrong, I'll send an RFC in this direction.

--=20
Thanks,
Gyeyoung
