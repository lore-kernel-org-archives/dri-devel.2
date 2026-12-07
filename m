Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F78A606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 14:26:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ursulin.net header.i=@ursulin.net header.a=rsa-sha256 header.s=google header.b=AxpgS+7J
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0D98210EFCD;
	Mon,  7 Dec 2026 14:26:41 +0000 (UTC)
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com
 [209.85.128.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C2B4B10EC3B
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 14:26:34 +0000 (UTC)
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so28201875e9.2
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 06:26:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ursulin.net; s=google; t=1796653593; x=1797258393; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=JEEiAxQq4QOGr3N9nYiBeAaV7BQh+CIVBfdeB3iwrA8=;
 b=AxpgS+7JbdSoIUnWtQx6gUxc1hvdSAV9yC1rRgqsLlo4uqdX7FLtf+gbG4oEu4ouT9
 BJaS4vM+KPFQDAPf6zdL3utNFLY2G7mUBqCQKx5BD9rZOuzwVSWnrm7KzB7x8X9sVHsS
 /XqXwzRpZ8L5SepKFVQe7da1BMAe3k1tD2NLcD2rP46QhUYSrMY2jNFQQKAaaYxksK3I
 Zben7SudAXL22+hLgE9H2vIU5Zac5nAXSafTIynsASCpScqBqHrCa6C+G66Vwe3TKozW
 rxcjF2cfTMcZmVYWD1AjolkLkBoE+bfZBQxHP6M3o9puIB0nUiFQlqmfRF/IFNyRE8IM
 YVXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796653593; x=1797258393;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JEEiAxQq4QOGr3N9nYiBeAaV7BQh+CIVBfdeB3iwrA8=;
 b=olIqiPvfXZLos9c+8rSCUaQ7A5vU+MRoWpRNb0o44HDL5z5PZ1rJuk9d9sR0bBlVFc
 OuOYj4/ySpucUihAms1HzVK5spOO8nenNDC7CGZiPBRgPKg1Kl1Edu0e/NVkPoEHzT7x
 IijvwqD5OlsU68ZygYQPKBMnnE+Dsm9dShRodPMV56AldlyElA/coXGcOP27YPbNblYI
 LIlJKWmyHvFQBqUSDTPM2YC8lIuRduIPz8c5nq0Ve8hi8SW6GLl7fU1mi42gkkg6qrRM
 2vvy1i+D0QncErxQEF13xopWqehldlRS+6WGmigZ/xj6JwFeIIJR4bus/vIG38mHOI8Y
 nV6g==
X-Forwarded-Encrypted: i=1;
 AL+hErEyXkLGH4ZVKUXnn8P2R4NLiLRIYE29VvDAs1nlah1eT5StOl/MwqR6oESd6ilOfAI4c6WNpcmcfIc=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+PsFel3zPdIQYDfZrAjlYZGBKb/STWuHHuIubTfLo2QYbvsPDg
 5TVudYwOrLXHD06aCzPWpDWrv9JPU0bLIMB2vxZhd6Cq+WJBlxzGrcAAhI8uXG95uLI=
X-Gm-Gg: AZFdTZdibkGJPGMNAb8rDAjZwO7KVu2RexhliGt7Zh09G+vVyHjD095sB+/fhVRhEgT
 Sn5jTBVnkF7pRDU3ltwtp1nhIS/0dMBkkDJUksTo1Bglxc+vWa9UcAkgSay59/Z4Z7RjUd2tIPN
 t4WPYU4BsAj328kOqj3djf4Y4LvSf67lyUiW2qFIPvsIAQ72E9JSdpqXf1G1edkEUT95F7mpGRY
 zb18ZzEtpE4F8GpMSRKS9EWbYN5ZsrZvV6cSrXSVw2QhN5WUBJL9bFt8CHBDCC2Cvy4YiRKeRUn
 ECYV68KlRL8Wpe8+fzAxBZ1l2RBtAlP3X9O9nKKtjsnDaj3juB5FcPMcn22f3/M8iNqvEAF9x34
 8zbuXMpZBseXAmywnAUGtz6fvDO/vjgMI+IsmpESkMH9C8vBjYtoMLCcVGUpW17t6M/bx1k/amA
 OAYydHYTS0r1MsOSYatB5gQJO65nENW4GT36u51c//9gWtTtMOMJNAtd0t06HqSQnHTbkPWOcQi
 gpp75GHgVEyz8eMjAwxUTM2WMHQhoUfhXL+FKIJe4R7PqyPcTDWaKDo6l6sByh1MnzYwJhGyiw8
 Zx7Sh9nlkVMMaWLaJ8Ag8FB0XXeKNFcnrfRjX17z5AmBAi8cOTDmDCpVE3rdrvPs6Q==
X-Received: by 2002:a05:600c:310b:b0:4bb:e992:1dd7 with SMTP id
 5b1f17b1804b1-4bbeb8cf9d5mr223416215e9.14.1796653592318; 
 Mon, 07 Dec 2026 06:26:32 -0800 (PST)
Received: from [192.168.0.116] ([81.79.79.1]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea2d6aa8sm243774525e9.15.2026.12.07.06.26.31
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 07 Dec 2026 06:26:31 -0800 (PST)
Message-ID: <102a2bbe-f55c-4a6a-9ab8-24b9756cc925@ursulin.net>
Date: Mon, 7 Dec 2026 14:26:31 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] accel/rocket: Parallelize independent jobs across cores
To: Gyeyoung Baek <gye976@gmail.com>, phasta@kernel.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>,
 Heiko Stuebner <heiko@sntech.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org, Danilo Krummrich <dakr@kernel.org>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
References: <20261202100555.3122236-1-gye976@gmail.com>
 <29badb49-7a4c-44af-be4d-f464e949452b@ursulin.net>
 <fe7eedbe-02ff-412e-91c8-f81e937b12d9@ursulin.net>
 <CAKbEznsUgT=n=eya3gk3d-RTft7FsDh+J2ANh0UNpgN-wgiwSg@mail.gmail.com>
 <b1106df0b2336466d8fd47241951b4d878d4f3db.camel@mailbox.org>
 <CAKbEznuUBefS+dB5ZjaDMZYTm+YGz405TX36vDGY5wBtvo1CtA@mail.gmail.com>
Content-Language: en-GB
From: Tvrtko Ursulin <tursulin@ursulin.net>
In-Reply-To: <CAKbEznuUBefS+dB5ZjaDMZYTm+YGz405TX36vDGY5wBtvo1CtA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 06/12/2026 08:34, Gyeyoung Baek wrote:
> Hi Philipp, Tvrtko,
> 
> 
> Before answering inline, here is how I see the problem. Please correct
> me where I'm wrong.
> 
> In short: the entity-to-scheduler step has drm_sched_pick_best(),
> and I think the job-to-entity step needs the same kind of selection.
> 
> 1. Why this need is new
> 
> - GPUs so far: the hardware spreads the workload of one job over its
>    cores, or firmware assigns the jobs. So the software abstraction
>    could be as simple as one FIFO per client (the entity) feeding one
>    scheduler.

> - NPUs like rocket: there are N cores and nothing in front of them
>    that distributes jobs. One job runs on one core. So software has to
>    spread the jobs of one client over the N cores, and one FIFO can't
>    do that.

Some GPU have engines which behave the same. For example video decode 
engines.

Different GPUs solve it in different ways but all cases I know the 
essential part is that there are multiple entities.

> 2. What follows from an entity being a FIFO
> 
> The jobs of one entity run one after the other. For example, 3
> independent jobs in one entity still run one at a time, even with 3
> idle cores.
> 
> -> One entity per core is needed, because jobs that should run in
>     parallel must be in different entities.

Agreed.

> -> Each job then needs an entity picked for it. pick_best() can't do
>     this: it attaches an entity to a scheduler, and putting a job into
>     an entity happens before that.
> 
> -> The entity-to-scheduler mapping can then be fixed 1:1. Once the jobs
>     are spread over the entities, what runs in parallel is decided, and
>     nothing is left to pick.
> 
> Tvrtko, you suggested giving all schedulers to all entities and letting
> drm_sched_pick_best() spread them.
> The above is why I kept them fixed instead.

Right, but I don't think we have any disagreement? I did not mean 
drm_sched_pick_best will solve all your problems, just that you could 
use it just as well. Or you think it would interfere with something?

Lets see.. and keep in mind I don't know rocket and have no time to dig 
into it so maybe you could quickly explain what wouldn't work, or work 
as well, if you gave all cores to all entities?

Presumably buffer object dma-resv are already tracking the job fences 
correctly?

For illustration purposes let say you do a stupidest implementation and 
round-robin the entities.

In your patch you had jobs P, [B1 | B2 | B3]. I assume B* have a read 
dependency on P and that is.

* Job P goes to entity 0. BOs marked as "write". Core 0 picked.
* Job B1 goes to entity 1. Read dependency to BOs from P. Core 1 picked.
* B2 goes to entity 2, same deps as B1. Core 2 picked.
* B3 goes to entity 0, same deps as B1 and B2. Core 0 picked since all 
three have the same score by now.
* Now P is executing, Bs are blocked.
* P completes and releases all Bs.
* And now all Bs are executable simultaneously on separate entities and 
separate cores.

At least with N parallel jobs = N cores it seems to work. Perhaps a 
problem is that if a client submits more work before the previous one 
had completed the entity to core assignments are stuck due the DRM 
scheduler implementation. Keeping in mind you round-robin entities on 
the rocket side maybe that would cause bubbles. In which case it could 
indeed be better if you handled entities and core assignments 1:1.

For the DRM scheduler addition, I am not sure how that would work. But I 
would be interested to read your RFC if it is not too much time to 
sketch one. Probably from the code it would be easiest to figure out 
what is the idea.

And as I said above, this submission model is not new. Many years ago I 
was looking at same and similar submission patterns which were common in 
media transcoding. I even wrote a workload simulator to evaluate which 
balancing strategies work best.

For example synthetic workload descriptors such as:
https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/blob/master/benchmarks/wsim/media_mfe4_480p.wsim?ref_type=heads

Or:
https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/blob/master/benchmarks/wsim/frame-split-60fps.wsim?ref_type=heads

I don't expect you to "grok" the syntax but it is essentially exactly 
the same problem space of a multi-step computation stream which has to 
fan out and in between narrower and wider set of GPU engines, from start 
to completion.

And then we would load N parallel instances of each such client and see 
which balancing strategy achieves the highest occupation rate, or 
highest overall throughput.

 From memory, what tended to work the best is to look at the engine 
busyness. And since we are considering to export 
drm_sched_entity_get_runtime_ns() for driver usage (including rocket 
fdinfo!) perhaps that is one thing you could try. So have your 1:1 
entity to core setup and on each job submission pick the entity with 
smallest usage. Either total or based on some sliding window period.

Tvrtko

> On Thu, Dec 3, 2026 at 6:09 PM Philipp Stanner <phasta@mailbox.org> wrote:
> 
>> On Thu, 2026-12-03 at 13:12 +0900, Gyeyoung Baek wrote:
>>>>> In general, the problem with why a single entity does not work really is
>>>>> that drm_sched_entity_select_rq() has this artificial coupling
>>>>> preventing run queue / scheduler changes while there are queued or
>>>>> active jobs in the entity. In the ideal world it should work.
>>>>
>>>> Scratch this, I got confused due context switching. One entity shouldn't
>>>> execute in parallel to itself is fundamental.
>>>
>>> Yes. So an entity alone can't run jobs that don't depend on each other
>>> concurrently on the cores of hardware like rocket.
>>>
>>> I think drm_sched needs a new queue object, separate from the entity,
>>> that orders jobs only by their dependencies:
>>>
>>> - An entity orders its jobs in two ways:
>>>    1. the dependency fences of each job
>>>    2. the order in which the jobs were queued
>>
>> I don't think that's a formally correct description. jobs within an
>> entity are always ordered as FIFO, hence point 2 from your list.
>>
>> Dependency fences merely determine which entity is runnable.
> 
> Right, I was wrong. The dependency fences only decide whether the head
> job can go, and the order is FIFO only. The summary above starts from
> this.
> 
>>>
>>> - The problem is 2. Because of it, a job waits for the job queued before
>>>    it even without a dependency, so rocket had to work around it with one
>>>    entity per core.
>>
>> Can you elaborate a bit more how your hardware works. So what other
>> drivers call their ring, for you consists of multiple cores, and each
>> core can process 1 job in parallel?
> 
> To be exact, there is one ring (drm_gpu_scheduler) per core.
> A core runs one job at a time, and the cores run in parallel.
> No hardware or firmware in front of the cores distributes jobs.
> 
>> If my description above is correct, then it would seem that having one
>> entity per core is the right thing to do. Or do they then not match the
>> user(space) queues?
> 
> Agreed, one entity per core is right.
> 
> They don't match the userspace queues 1:1. rocket has no queue object;
> one fd is one submission path. That leaves two ways to spread the jobs
> over the entities:
> 
> 1. Expose one queue per core to userspace, and userspace picks a queue
> for each job.
> 2. Userspace submits to one path, and the kernel spreads the jobs.
> 
> The problem with 1 is that userspace can't know which core is idle. The
> cores are shared by several processes, and only the kernel sees all of
> the load.
> 
> So I think 2 is the right abstraction: userspace only submits jobs, and
> the kernel decides which core runs them. The patch I sent does this.
> 
>>> - 1 can express 2: if each job depends on the previous one, we get 2.
>>>    So an interface that orders jobs by 1 alone is the more general one.
>>>
>>> I also think drm_sched should provide this, as other multi-core
>>> accelerators need the same (e.g. the thames driver). I only did it in
>>> rocket to start small.
>>>
>>> Please let me know if I got anything wrong so far. Otherwise I'll send
>>> an RFC.
>>
>> drm_sched is unfortunately not a very stable code base, so if we can
>> avoid a big rework completely re-conceptualizing the concept of an
>> entity, that would be kind of nice :(
> 
> Agreed, I don't want to touch entities or run-queues.
> What I have in mind now is a small layer on top of entities,
> which holds one entity per core and picks one for each job.
> 
> To sum up:
> the patch I sent implements the job-to-entity selection inside rocket.
> Other N-core hardware with nothing distributing jobs
> needs the same logic, so I think it is better placed in drm_sched.
> 
> If nothing above is wrong, I'll send an RFC in this direction.
> 

