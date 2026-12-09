Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43B96606A32D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:24:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O00qhNF6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A888E112458;
	Wed,  9 Dec 2026 16:24:01 +0000 (UTC)
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com
 [74.125.224.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 56B18112458
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 16:23:56 +0000 (UTC)
Received: by mail-yx1-f52.google.com with SMTP id
 956f58d0204a3-67db6d4054eso1096973d50.1
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 08:23:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796833435; cv=none;
 d=google.com; s=arc-20260327;
 b=d6LthRCHWTFKDe9Yhta9BpT1+Fa2z5bS5Kz3LBhu4xB47J31YAmmnqSkMH8iktdHWs
 p5r4Rarx9QaromX25iFIJoJIIK6iOanz+GZKxok3dMyGqxAwZF+6ga6qsaYxsaXNjpew
 K8yR3+AWQQQbKDzgCageCbWL0/8Puv7sCKirR3+UpdOTNTT9Qji9/SVO0UDoHmo3Gzzx
 rlu5eliVLFA+6YOgncfawd9JS8551HmSIeZE/b3CmKzRHPZNgdZcHhkVM2vRx2tc7Fzp
 CH6UwM99RilVujmyvZM7AN+zpOuZ0vfErhAvwk2vWWFZyAIi+FD7OSB4ypki9dU2igE+
 UFiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=uz/Jfm5Mx5rj6Z5AHuMGjTs+H76mdjHOcYxlxAWu13A=;
 fh=znhx+N3SvNkq3zOBeb05LTpJRhu8oan2BGnAUN5Uum0=;
 b=TrwyhJih25+F3pzU9uoNZnO2zFfRcEfyfByevf2G32/2pdeUf3vq9eHmoMZwLanPGj
 2p9IyroHUUtt7PI1BEje87n/axV3paWnquh6HvDVI20wDDNn+3txxcxWPLfBHfsUtLmA
 D6gLKSPWxmXVn7hiXdveMYfW0q98Tl75e3qnvx2CnSUy4YhUBo0OXZrbo06PxjB9pV4s
 N8d+rgVpSfDomLCblVQ+/EisA0cKWPRtCpqee630LKGDlQrhTtrDZBvqM/JbPaZ3ZySe
 +OlBU+J0GNLPOlorLcK+R3r4eNUs9XcBQY16g4Tqzu6dvicJa4x2vOl7/I3NxBWwgV0w
 PayQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796833435; x=1797438235; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=uz/Jfm5Mx5rj6Z5AHuMGjTs+H76mdjHOcYxlxAWu13A=;
 b=O00qhNF6O9PzjLdG++tvprlM26eCmLp2qy3xFrWd096UpuuH07LasQ1GOMVJEwpA8F
 Zf/+c2R+zzI6UzuvaLYOu19VIoMdq1LjDEvONQYUhzGkr/0zG2B2sZsLFHJ4behrF2Qw
 WQrhHKlK31WLyS92i++q7j3sigJcQz+X+Kd38HMH1dFkPWfQ8ZRAufMfMzbFj11BbYeF
 uUq5aHpr8aO1avVaSV66N+Fh+7HxO0zVsILZAcrAhJtUUY+/Sugd30Hk8lbjSI1FXGuD
 TJ1KKbsXA31AH0S2DMV0Q9pdgk3UhxGSmgM3+1HLrRFdR6wmD+iXA3eY4A6OGrw1JSpq
 gmQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796833435; x=1797438235;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=uz/Jfm5Mx5rj6Z5AHuMGjTs+H76mdjHOcYxlxAWu13A=;
 b=F4mWSkKMeIV8kcvrcje1Bl//5MymV9LzB3x8rR2BtuOlBMNpAaw2ToyhhUUeCZ3p3z
 NcrrpOKsZqU2z80qb8Bd+ilD3Xz9RZ2xqIR6CcvMliEIIAzZ2xGQxgkly4cEoTGvE4my
 HG0Li1b4HvxSUS7S/6v6rCGubFnu6drS0jbE0OAqIZUj4wmHKJgUhsXrPRXkspi5N+eI
 lnM2wfY029CEfMXs5n1Ut6LLJzTtpQQRNlDpc5yJF+Au03QvELNV5SinaM6dvD00Qpki
 ZqBSbGGUb0odYa46cNlaQIbln6tmUCH7l8OpNcBc39YYUAaw6yHiQsDLk74kIDSzh4Qf
 GArQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHURqBcHITnyG/OnXeEv4iIdp46c2vQSPu7/SmrBu3fbwmewHEoeL49ENx2BHtEK3rs6lIJptKAFHE=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9OzrZG3oVBkH1Y2pBMz1sEHZMAQ+jguX99/REF6pzoPHNdFW1b
 AxuSNwVy/5OwsZodvfmI0fIHd/EfWsdMaBtUmrqZv9CwChnbnIhr6Dzt4bZM0XY+hYkwa3ftL23
 JeEjDA+ImTeoizTqZhkTENMQGAZR0SRc=
X-Gm-Gg: AZFdTZdp+XWaF0+yiNuou3e5uXj9NDY5h7Msipupbv6c6QO6PSBKieUIpbtnGzqILEZ
 EtBYzfQ22XH+EUxPmlCU9LStXxm4ZAwx4MjP3ZR3qwCiZOHEJa9hlidEXqRkUU+itscOmidMRYK
 m4uYMNKKfxlSppXXnl7oWWqRPnubDGqe+kD6vhmRu6Pley0ufsOWpoJj+IB/GPYbgYV/fDm7ybR
 8ZmNc1D7WX76PmG/FvWqfpsHIOzPhhnDKdc5hSP8ZSGcq1HmAK/RBTISz+zPTO28Oecr5DbzblI
 AwXDe1TaHM7i9qGX4Hcbf9uDUqZXkbvGkjLM8IhCcNvGpT6JE7KwLYCMB+0TgeaEFml9AjtL96m
 JivNH44wS1YGKTYuw8lxRAUcv9aLwZEUqRyfplN8=
X-Received: by 2002:a05:690e:a49:b0:67d:ad09:ba96 with SMTP id
 956f58d0204a3-6802dad8701mr1220341d50.19.1796833434940; Wed, 09 Dec 2026
 08:23:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202100555.3122236-1-gye976@gmail.com>
 <29badb49-7a4c-44af-be4d-f464e949452b@ursulin.net>
 <fe7eedbe-02ff-412e-91c8-f81e937b12d9@ursulin.net>
 <CAKbEznsUgT=n=eya3gk3d-RTft7FsDh+J2ANh0UNpgN-wgiwSg@mail.gmail.com>
 <b1106df0b2336466d8fd47241951b4d878d4f3db.camel@mailbox.org>
 <CAKbEznuUBefS+dB5ZjaDMZYTm+YGz405TX36vDGY5wBtvo1CtA@mail.gmail.com>
 <102a2bbe-f55c-4a6a-9ab8-24b9756cc925@ursulin.net>
In-Reply-To: <102a2bbe-f55c-4a6a-9ab8-24b9756cc925@ursulin.net>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Thu, 10 Dec 2026 01:23:43 +0900
X-Gm-Features: Aa3M54pUBstzlk8CFn7ujm2Cu1l_WM2SgBGqnDxdF0rRpo5ofKZiyKP5cBJavOc
Message-ID: <CAKbEzntitHCETT9cnN_if7wmmbO1Xq6TiiBQ+6BHJycBAS==sg@mail.gmail.com>
Subject: Re: [PATCH] accel/rocket: Parallelize independent jobs across cores
To: Tvrtko Ursulin <tursulin@ursulin.net>
Cc: phasta@kernel.org, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 Oded Gabbay <ogabbay@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Danilo Krummrich <dakr@kernel.org>, 
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Content-Type: text/plain; charset="UTF-8"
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

Hi Tvrtko,

Thank you very much for the detailed explanation and the pointers,
I really appreciate it.

On Mon, Dec 7, 2026 at 11:26 PM Tvrtko Ursulin <tursulin@ursulin.net> wrote:
>
>
> On 06/12/2026 08:34, Gyeyoung Baek wrote:
> > Hi Philipp, Tvrtko,
> >
> >
> > Before answering inline, here is how I see the problem. Please correct
> > me where I'm wrong.
> >
> > In short: the entity-to-scheduler step has drm_sched_pick_best(),
> > and I think the job-to-entity step needs the same kind of selection.
> >
> > 1. Why this need is new
> >
> > - GPUs so far: the hardware spreads the workload of one job over its
> >    cores, or firmware assigns the jobs. So the software abstraction
> >    could be as simple as one FIFO per client (the entity) feeding one
> >    scheduler.
>
> > - NPUs like rocket: there are N cores and nothing in front of them
> >    that distributes jobs. One job runs on one core. So software has to
> >    spread the jobs of one client over the N cores, and one FIFO can't
> >    do that.
>
> Some GPU have engines which behave the same. For example video decode
> engines.
>
> Different GPUs solve it in different ways but all cases I know the
> essential part is that there are multiple entities.

Right. "New" was wrong, I take that back.

As far as I understand, the only difference seems to be who decides
which entity a job goes to:
- amdgpu, v3d (the ones I looked at): contexts or queues are exposed in
  the uAPI, so userspace seems to decide.
- rocket: no queue in the uAPI, so the driver decides for each job.

Adding a queue to the uAPI would also be an option, but uAPI can't be
removed once added. So starting in the driver, where it can still be
undone, seemed better to me.


> >
> > Tvrtko, you suggested giving all schedulers to all entities and letting
> > drm_sched_pick_best() spread them.
> > The above is why I kept them fixed instead.
>
> Right, but I don't think we have any disagreement? I did not mean
> drm_sched_pick_best will solve all your problems, just that you could
> use it just as well. Or you think it would interfere with something?

No disagreement. Nothing interferes, and it should work. Why I still kept
it 1:1 is below.

> Lets see.. and keep in mind I don't know rocket and have no time to dig
> into it so maybe you could quickly explain what wouldn't work, or work
> as well, if you gave all cores to all entities?
>
> Presumably buffer object dma-resv are already tracking the job fences
> correctly?

Yes, they are.

> For illustration purposes let say you do a stupidest implementation and
> round-robin the entities.
>
> In your patch you had jobs P, [B1 | B2 | B3]. I assume B* have a read
> dependency on P and that is.
>
> * Job P goes to entity 0. BOs marked as "write". Core 0 picked.
> * Job B1 goes to entity 1. Read dependency to BOs from P. Core 1 picked.
> * B2 goes to entity 2, same deps as B1. Core 2 picked.
> * B3 goes to entity 0, same deps as B1 and B2. Core 0 picked since all
> three have the same score by now.
> * Now P is executing, Bs are blocked.
> * P completes and releases all Bs.
> * And now all Bs are executable simultaneously on separate entities and
> separate cores.
>
> At least with N parallel jobs = N cores it seems to work. Perhaps a
> problem is that if a client submits more work before the previous one
> had completed the entity to core assignments are stuck due the DRM
> scheduler implementation. Keeping in mind you round-robin entities on
> the rocket side maybe that would cause bubbles. In which case it could
> indeed be better if you handled entities and core assignments 1:1.

Right. rocket queues several jobs in one submit, and the entities
can't change cores during that time. So picking the entity without
looking at the load, like round-robin, causes the bubbles you describe.

To avoid them, the entity of a job has to be picked by load. But then:
- the core selection of the entity-to-core step moves up to the
  job-to-entity step,
- picking again at the entity-to-core step duplicates that selection.

So I fixed the entities to the cores 1:1. This is what I meant by "the
job-to-entity step needs the same kind of selection" in my previous
mail.

> For the DRM scheduler addition, I am not sure how that would work. But I
> would be interested to read your RFC if it is not too much time to
> sketch one. Probably from the code it would be easiest to figure out
> what is the idea.

Agreed. I'll show it with a small RFC.

> And as I said above, this submission model is not new. Many years ago I
> was looking at same and similar submission patterns which were common in
> media transcoding. I even wrote a workload simulator to evaluate which
> balancing strategies work best.
>
> For example synthetic workload descriptors such as:
> https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/blob/master/benchmarks/wsim/media_mfe4_480p.wsim?ref_type=heads
>
> Or:
> https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/blob/master/benchmarks/wsim/frame-split-60fps.wsim?ref_type=heads
>
> I don't expect you to "grok" the syntax but it is essentially exactly
> the same problem space of a multi-step computation stream which has to
> fan out and in between narrower and wider set of GPU engines, from start
> to completion.
>
> And then we would load N parallel instances of each such client and see
> which balancing strategy achieves the highest occupation rate, or
> highest overall throughput.

I didn't know about this, thank you for telling me. I'll look into wsim.

>  From memory, what tended to work the best is to look at the engine
> busyness. And since we are considering to export
> drm_sched_entity_get_runtime_ns() for driver usage (including rocket
> fdinfo!) perhaps that is one thing you could try. So have your 1:1
> entity to core setup and on each job submission pick the entity with
> smallest usage. Either total or based on some sliding window period.

Thank you for the suggestion, I'll measure it along with the other
strategies.

One thing I'd expect: the runtime is updated when a job finishes, while
rocket queues several jobs in one submit. Those jobs would all see the
same value, so with the runtime alone they might all end up on one
entity. It probably needs to be combined with another metric, such as
the queued load.

I also agree on the measurement tooling from your follow-up. The RFC
will include the per-core occupancy along with the inference time.

--
Thanks,
Gyeyoung
