Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C9FA606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 14:38:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ursulin.net header.i=@ursulin.net header.a=rsa-sha256 header.s=google header.b=DDtjTvwN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 75CD510E986;
	Fri, 11 Dec 2026 14:38:05 +0000 (UTC)
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com
 [209.85.208.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A1C2310E99B
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 14:37:59 +0000 (UTC)
Received: by mail-ed1-f52.google.com with SMTP id
 4fb4d7f45d1cf-6b86bbce3d1so1136371a12.0
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 06:37:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ursulin.net; s=google; t=1796999878; x=1797604678; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=iv2GafrCT/t4Xew6e9NiVJm1hlAgktloIDKDN3PDC5o=;
 b=DDtjTvwNYU1nZT7N5s6hLv//a09pG67uo/FxkdkH4rWIXB0ONPcRny+7qfP+ydTir8
 RHx6PHBQSqOcvPR+S8WGE8Bc9E7XFCuM5u4iscwhr7ObVxAah6NxTqhF6u+Z4wWvoAwt
 nQRz6Ke2wDfHhDKkWYSYFh+EhrGRK32l2oqhSrF+KcK/ymZorWqnoi+u9bJ9GyiIY6xp
 I6R6fnkJVi/L/vpbGFefeHwdDMGZrXRMGgyrsOHvl/1pSS7SriyLU2LVMbGnsYfTKysv
 Y1RGJqkrufTmBRRlI2fHIwFhXcoOIDQuYgQzSrsvPSroKHJPWl/8eNxPTCds/SW8348q
 ZO/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796999878; x=1797604678;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iv2GafrCT/t4Xew6e9NiVJm1hlAgktloIDKDN3PDC5o=;
 b=P3nzWhFus81XxQ+OnKcCj0XkgsPXeQZ1h7lV8MoAM3HY6BB7OZn6GhfWWHCxUTTIpp
 fEDH1KZ9HPDVWgfMDUQQ70+ihG7YUb+FeMeE/A/dn08XkRXfOxv+IAR0cr/bVzCM523n
 3FOxoWj90H/UstElj6Qj8p+L1rhEL+4TCear5yokqSEv3MDOfYCXGf+F0zk1msaABzO/
 Djt22Xc07scXUxd2CC40DSoYtDlkoZ+Gzx8bEqoE57aqXxtkdNw3rh0WrW3qmURfw+oE
 OfrgE8OH9At4gW3H9ZSesU1zmPqglPIM8JEDOkPSKsFdJCylz2+6PxB7xxSvs+NSmeRF
 ELeQ==
X-Gm-Message-State: AB4q+uFtQD06gSbjx+X5a1+h5319CL1RNASgdr76nMIIiIFzK0M6eldW
 dDw5FZpzNV0jSwvKB4lrBVKWs5r83x1hw4wE3HANX7yRmudPd0l9Px+Q/hhULyeDIj4=
X-Gm-Gg: AZFdTZekbrO4fwPDlnvznV1cDfSc8Af/IcnCOPzfnSKIzOn/KRBQnqAsicULMUlC1+E
 Hv/KVHR5p/QXyJ288kVtCABI9m2MWmcksule9DJW+fPYwYnufI9VbBLl/5HxRBYDpBfdB8vzcmZ
 6UC8A+psOJoBvsKkkU5PBzfST3P2eLachKlTdnptOPbR/NQ0OUDUf2ce96R1OJYB2vzzpe9qW+z
 89El0XJuYVd3LcnzMlgSR6N2H9XukNtYK7cMFsSbzQcsy6TYo2FsmhiW/ueRoga1ffF4+TiiWZF
 S5wjP9jQWcABxL5z7cNrMU/68EKFIplylNSj6+Oulh9DxfAJSAsd9KKyZOMMsXn8y1r37Yg5SE4
 ARB98XQbu3aSzPER4wLHcQKC3Qk0kVkeUY6orKIiWJE0klNvyIzR4MCKNOb2t0wzlCPYSC5AmVl
 xN1waU2uLOLJVD51g2ndn/MiE8w8HlxLIGs4I1lt20TE6lqLXMi+3OyWSk5FUAWhZw756jUysQR
 jEKDnMKYyFBspXi6DaxSxfAiLtqJBt7UMNjF12ZR2EFKT/6U3z/3qVwqw0ZcsrqMNVliuOB7IUO
 uZv1ZL1kg95GtkuvB0KwPPNT0o8rlUEizF2siu8wEWgZnQ==
X-Received: by 2002:a17:906:c145:b0:c55:678c:5cf0 with SMTP id
 a640c23a62f3a-c55d1111233mr216802366b.13.1796999877966; 
 Fri, 11 Dec 2026 06:37:57 -0800 (PST)
Received: from [192.168.0.116] ([81.79.79.1]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c55d0972f91sm85990166b.32.2026.12.11.06.37.57
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 06:37:57 -0800 (PST)
Message-ID: <e5c81af7-5675-4d91-9593-596fc1b7d454@ursulin.net>
Date: Fri, 11 Dec 2026 14:37:57 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/3] drm/i915: Fix silent request watchdog cancellation
To: "Vivi, Rodrigo" <rodrigo.vivi@intel.com>,
 "joonas.lahtinen@linux.intel.com" <joonas.lahtinen@linux.intel.com>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "simona@ffwll.ch" <simona@ffwll.ch>,
 "christian.koenig@amd.com" <christian.koenig@amd.com>
Cc: "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "Brost, Matthew" <matthew.brost@intel.com>,
 "Romanick, Ian D" <ian.d.romanick@intel.com>,
 "Ceraolo Spurio, Daniele" <daniele.ceraolospurio@intel.com>,
 "andi.shyti@kernel.org" <andi.shyti@kernel.org>,
 "thomas.hellstrom@linux.intel.com" <thomas.hellstrom@linux.intel.com>
References: <20261210195937.1486041-5-rodrigo.vivi@intel.com>
 <8a9fca7c-1f20-4ede-b1f6-f12a0177f022@ursulin.net>
 <179698617024.91948.11345040314442737388@jlahtine-mobl>
 <d08e822c1f8400f8ee31a55821894b398e7413d2.camel@intel.com>
Content-Language: en-GB
From: Tvrtko Ursulin <tursulin@ursulin.net>
In-Reply-To: <d08e822c1f8400f8ee31a55821894b398e7413d2.camel@intel.com>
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 11/12/2026 13:46, Vivi, Rodrigo wrote:
> On Fri, 2026-12-11 at 12:49 +0200, Joonas Lahtinen wrote:
>> Quoting Tvrtko Ursulin (2026-12-11 11:12:22)
>>> On 10/12/2026 19:59, Rodrigo Vivi wrote:
>>>> The i915 request watchdog (20 s default) has two problems that
>>>> break
>>>> long Vulkan compute, e.g. llama.cpp on DG2, ADL and MTL:
>>>>
>>>> 1. A cancelled request records no reset. ANV returns VK_SUCCESS
>>>> and
>>>>      apps silently get wrong results.
>>>> 2. Time spent queued counts. Short requests queued behind others
>>>> get
>>>>      cancelled, while xe only counts time spent running.
>>>
>>> Yes, and e8dbb566b338 that is referenced in patch 1 recorded that I
>>> was
>>> raising this issue from the start, but we still had to do it like
>>> it was
>>> done. :( Ie. tie it to dma-fence lifetime and not the actual
>>> execution.
>>
>> Indeed, the conclusion was that it needs to be tied to wall clock
>> time
>> and no amount of counter arguments changed that.
>>
>> If you only count the running time, you'll effectively introduce
>> unbounded dependency for completion time time for the dma-fences
>> and then indirectly to core MM.
> 
> Well, I agree that fences must stay bounded. But the contract itself
> doesn't require that bound to be wall clock from submission.
> This was an i915 decision.

For the public record, not quite an i915 decision.

I don't mind relaxing the criteria to be clear. Maybe DRM opinions have 
changed after 6 years. But AFAIR back then there was indeed no 
discussion. If a fence can be exported then it has to be killed after 
"reasonable" time no matter what. And reasonable time was "how long 
before it feels to the user that the machine is dead and they will reach 
for the power button".

The best I could do is count from the runnable point instead of from submit.

Regards,

Tvrtko

> "
> Drivers may have different ideas of what completion within a
> reasonable time means. Some hang recovery code uses a fixed timeout,
> others a mix between observing forward progress and increasingly
> strict timeouts.
> "
> 
> You're right that patch 3 as posted re-arms a queued request without
> limit. I've fixed that for v2, after the Sashiko review, and it now is
> that second kind:
> 
> - A running request is still cancelled 20 s after it started.
> - A queued request is only re-armed while the request ahead of it on
> the
>    same timeline is still running. Once that one is done, a request that
>    still hasn't started is cancelled, as today.
> 
> v2 is here, before I post it:
> https://github.com/rodrigovivi/linux/commits/i915-watchdog-v2
> 
> So every fence keeps making progress or gets cancelled, with no
> dependency on userspace or on anything outside the queue.
> 
> This is also what every drm_sched driver does today (amdgpu, nouveau,
> panfrost, and xe for dma-fence queues): the timeout starts when the job
> reaches the HW and restarts as each job completes. xe additionally
> checks the job's running time and re-arms (check_timeout() in
> xe_guc_submit.c).
 > > If wall clock from submission really is a hard rule beyond i915, I'd
> like to hear Sima and Christian on it, since then the drm_sched drivers
> and xe have the same problem.
> 
>>   This is because holding core MM locks
>> and waiting for dma-fences was deemed an OK use-case to simplify
>> code.
>>
>> So we're not going to revisit that discussion. The Kconfig options
>> and
>> modparams are there to allow one to build and run a kernel that'll be
>> disabling the limitations but moving the ownership of ensuring
>> forward
>> progress to the user.
> 
> None of the options we have now actually makes this work for users: the
> modparam needs root and a reboot, and asking every app to throttle
> itself hasn't worked either. DG2 users stay on i915, so llama.cpp and
> friends either get garbage today or, with patch 1 only, a device lost.
> 
> Btw, patch 1 doesn't touch any of dma-fence rules, it only stops the
> silent corruption, so I'd like to get it in regardless.
> 
> Thanks,
> Rodrigo.
> 
>>
>>> It could be that changing this requires revisiting the top level
>>> DRM/dma-fence discussion. Sounds like xe is already not compliant
>>> with
>>> the rules mandated back in late 2020/early 2021?
>>
>> I hope this is addressed by f784750c670f ("drm/xe/hw_engine_group:
>> Introduce xe_hw_engine_group") and the counting of running time only
>> applies to fault mode contexts. Added Thomas to chime in.
>>
>> For dma-fence submissions it definitely needs to be the same wall
>> clock time timeout as for other drivers.
>>
>> Regards, Joonas

