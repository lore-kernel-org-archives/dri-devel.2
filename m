Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAFDB606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 13:31:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ffwll.ch header.i=@ffwll.ch header.a=rsa-sha256 header.s=google header.b=X1yd7SDw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5009310E774;
	Mon, 14 Dec 2026 13:30:56 +0000 (UTC)
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com
 [209.85.128.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2B4B110EBE6
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 13:30:49 +0000 (UTC)
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bd8494aa62so7275215e9.2
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 05:30:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ffwll.ch; s=google; t=1797255048; x=1797859848; darn=lists.freedesktop.org; 
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=4IZ1I/w83dHP5sqoG+a52U0Ex2Tr6U6eaeZiSdG0A5c=;
 b=X1yd7SDwAan2ULuGaM54pPq3LElCECeT6o7FUZA6Egr6l7yntIgn3sVLRxwmUBnhOr
 2U3LXhWGkjSlWeJCCsosA9+1kGYvBnyxCt1c78UQ6SUqcTzJlTDrd8DsRIEOiUKV2jQN
 osxQPWXBa5fLbKMG04r1FbQdWosel6WAjoB0Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797255048; x=1797859848;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=4IZ1I/w83dHP5sqoG+a52U0Ex2Tr6U6eaeZiSdG0A5c=;
 b=ZAVh7BAjTaDavPK3KvmQfwFw9szF8zWbhab3u7LtxVgAgd0Dt4FbnmlshOd7cUPLJO
 1HnT7IGMhAVP6TjBaSBFngEYUTkDkzSVpzpPscZVflMMaVjFHoXUdmxX9V2D0Dm88C2L
 F4rzR89oMWeL+UMkzyXWrCeoRayBaUkWWvWWJowNFvMFFhOXCu2nM3RRapr5qz6hIPpL
 lOWbO7FLzoeCsDNMpTIj9I3q3Hp668ts/A3RhnRl+iQarT+55FdWEkeKN27Ubk1EK53d
 ADXlgGyrxVefwoNWyAcRKSuGaJXDc+Y38uMgWL/WQ3IiFNGRHDE3CBZzMttbvDrgC26z
 uQkg==
X-Forwarded-Encrypted: i=1;
 AL+hErEcnwGx3x6k8h/fUENzdAwl3euMRDhVf+1f4+2z67cPQ04IWzum0s+gyvdFzNR4mgz3dxYQDdAT//c=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/gzPKxcZ/KH+YM9Y1p71jv/myBtpCnrL957Zr0rnhKOjpN3bbt
 wTI0JBgI4rlsbocLaMGkWHlpsSbBHKSgCqj0xjLjFSDmv0IdL4dxBjFrMNC5pv+XA4A=
X-Gm-Gg: AZFdTZdgOrUMvAESxixRBni7KAO/yvarp0wSxFiFTQdDaoZDmc1QFRl1FyjibowIOcE
 OfPZVF4excP1TKGTr/P3UXT+g98/bXTbIj3tYqsACjZa0nru2umU1OItublc+B56qcC3MEDwq68
 vnZaAcv9bc0zMuUVreX/oGL4Xhm2n9XN5dexa0aVa8zexuRDIBEUYqzOKQu7pkCqb1pflprQZoQ
 lW2hLhTqlSvvfmY3VTL4zd8XzqFLg4wYHu3CG+nGiT5ZA98Jotj75lmm1CJc3m5MiBAqBm3ysNt
 cN/Op2T5viBSUnZhipTIrX9aIp8/m9AGR0Zn64Ys7m99YXFu2JHq9IkOIA0CHwsB/mRU3KTGb+B
 vxzsrCaxWba3HQvp9E5Ynh0TmQf7U99Eyw+TIu1gkwIRpmYcCft6tXiC2QMYJA6zmZKxGvkxrdG
 jKjIX/NDZ8YR5d9fPtQ2W3qs2iFALgwZbXTfLfH90iKB8vioJCrdAQNPLXFYsT3qYVS8jQ6Q047
 Eu7E4dQmxuAVw6xIKxWp/I1IEKEgfVqiKW1BW/RVpBP/6vbJVvVKP8acqe3T4KjfegPu1x/0q4W
 vTDnotdkC3oOxtRG7qQZyovagjBbAOEBKg3wNK+dlg==
X-Received: by 2002:a05:600c:6387:b0:4bd:84ee:f6c7 with SMTP id
 5b1f17b1804b1-4bd84eef79fmr32130115e9.29.1797255048017; 
 Mon, 14 Dec 2026 05:30:48 -0800 (PST)
Received: from phenom.ffwll.local ([2a02:168:57f4:0:5485:d4b2:c087:b497])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a7ba3e4sm276897195e9.15.2026.12.14.05.30.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 05:30:47 -0800 (PST)
Date: Mon, 14 Dec 2026 14:30:45 +0100
From: Simona Vetter <simona.vetter@ffwll.ch>
To: "Vivi, Rodrigo" <rodrigo.vivi@intel.com>
Cc: "joonas.lahtinen@linux.intel.com" <joonas.lahtinen@linux.intel.com>,
 "tursulin@ursulin.net" <tursulin@ursulin.net>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "simona@ffwll.ch" <simona@ffwll.ch>,
 "christian.koenig@amd.com" <christian.koenig@amd.com>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "Brost, Matthew" <matthew.brost@intel.com>,
 "Romanick, Ian D" <ian.d.romanick@intel.com>,
 "Ceraolo Spurio, Daniele" <daniele.ceraolospurio@intel.com>,
 "andi.shyti@kernel.org" <andi.shyti@kernel.org>,
 "thomas.hellstrom@linux.intel.com" <thomas.hellstrom@linux.intel.com>
Subject: Re: [PATCH 0/3] drm/i915: Fix silent request watchdog cancellation
Message-ID: <ax_vhY6PNgL1xwbK@phenom.ffwll.local>
References: <20261210195937.1486041-5-rodrigo.vivi@intel.com>
 <8a9fca7c-1f20-4ede-b1f6-f12a0177f022@ursulin.net>
 <179698617024.91948.11345040314442737388@jlahtine-mobl>
 <d08e822c1f8400f8ee31a55821894b398e7413d2.camel@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <d08e822c1f8400f8ee31a55821894b398e7413d2.camel@intel.com>
X-Operating-System: Linux phenom 7.3.3+deb14-amd64 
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 01:46:39PM +0000, Vivi, Rodrigo wrote:
> On Fri, 2026-12-11 at 12:49 +0200, Joonas Lahtinen wrote:
> > Quoting Tvrtko Ursulin (2026-12-11 11:12:22)
> > > On 10/12/2026 19:59, Rodrigo Vivi wrote:
> > > > The i915 request watchdog (20 s default) has two problems that
> > > > break
> > > > long Vulkan compute, e.g. llama.cpp on DG2, ADL and MTL:
> > > > 
> > > > 1. A cancelled request records no reset. ANV returns VK_SUCCESS
> > > > and
> > > >     apps silently get wrong results.
> > > > 2. Time spent queued counts. Short requests queued behind others
> > > > get
> > > >     cancelled, while xe only counts time spent running.
> > > 
> > > Yes, and e8dbb566b338 that is referenced in patch 1 recorded that I
> > > was 
> > > raising this issue from the start, but we still had to do it like
> > > it was 
> > > done. :( Ie. tie it to dma-fence lifetime and not the actual
> > > execution.
> > 
> > Indeed, the conclusion was that it needs to be tied to wall clock
> > time
> > and no amount of counter arguments changed that.
> > 
> > If you only count the running time, you'll effectively introduce
> > unbounded dependency for completion time time for the dma-fences
> > and then indirectly to core MM.
> 
> Well, I agree that fences must stay bounded. But the contract itself
> doesn't require that bound to be wall clock from submission.
> This was an i915 decision.
> 
> "
> Drivers may have different ideas of what completion within a
> reasonable time means. Some hang recovery code uses a fixed timeout,
> others a mix between observing forward progress and increasingly
> strict timeouts.
> "

This is because fundamentally, this all doesn't work. If you try to run
long-running compute on 3d context, it _will_ fail. But people love to
fiddle with the timeout because "one more timeout delay bro, just one
more, and it will all be good". Or something like this.

The only thing that actually works is moving compute workloads onto
long-running contexts that have preempt fences instead end-of-batch
fences, and then shrink the timeout down again to what you reasonable want
for winsys fences. Because surely the goal isn't to hang your compositor
for 20 seconds (or 60s or defacto forever because you can queue up a lot).

Meanwhile the docs reflect the reality of people trying to squeeze two
fundamentally incompatible things under one set of rules, which is kinda
entertaining to watch from afar but not really productive. I think instead
of bikeshedding where exactly we're definitely breaking the rules and not
just bending them into a modern art sculpture it would be much better to
figure out how to get vulkan compute to run on long-running contexts.

Anyway, not going to nack or ack this either way, just stating that I
think it's all rather silly (first patch as an obvious bugfix excluded of
course).

Cheers, Sima


> You're right that patch 3 as posted re-arms a queued request without
> limit. I've fixed that for v2, after the Sashiko review, and it now is
> that second kind:
> 
> - A running request is still cancelled 20 s after it started.
> - A queued request is only re-armed while the request ahead of it on
> the
>   same timeline is still running. Once that one is done, a request that
>   still hasn't started is cancelled, as today.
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
> 
> If wall clock from submission really is a hard rule beyond i915, I'd
> like to hear Sima and Christian on it, since then the drm_sched drivers
> and xe have the same problem.
> 
> >  This is because holding core MM locks
> > and waiting for dma-fences was deemed an OK use-case to simplify
> > code.
> > 
> > So we're not going to revisit that discussion. The Kconfig options
> > and
> > modparams are there to allow one to build and run a kernel that'll be
> > disabling the limitations but moving the ownership of ensuring
> > forward
> > progress to the user.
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
> > 
> > > It could be that changing this requires revisiting the top level 
> > > DRM/dma-fence discussion. Sounds like xe is already not compliant
> > > with 
> > > the rules mandated back in late 2020/early 2021?
> > 
> > I hope this is addressed by f784750c670f ("drm/xe/hw_engine_group:
> > Introduce xe_hw_engine_group") and the counting of running time only
> > applies to fault mode contexts. Added Thomas to chime in.
> > 
> > For dma-fence submissions it definitely needs to be the same wall
> > clock time timeout as for other drivers.
> > 
> > Regards, Joonas

-- 
Simona Vetter
Software Engineer
http://blog.ffwll.ch
