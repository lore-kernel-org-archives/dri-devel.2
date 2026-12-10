Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84EEA606A692
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 10:37:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lankhorst.se header.i=@lankhorst.se header.a=rsa-sha256 header.s=default header.b=jkRW0cf3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C4E1210E34F;
	Thu, 10 Dec 2026 10:37:05 +0000 (UTC)
Received: from lankhorst.se (unknown [141.105.120.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 51F7910E34F
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 10:36:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lankhorst.se;
 s=default; t=1796899017;
 bh=Kv1+ISRk1vRhGwhw4bJz2k3JKCZsmZLa2ehJNKPVFLk=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=jkRW0cf3b3Shbmfo4D2owszW16VnrTCldsw2RzzK4SsXkbpbPgRwGv1Qi6BKVvR/z
 lO7WCJ5/ywwV34srKg7trRyB7uPZE5jQ4p0zI7pC3H3FxYt/fkoVRkeSJVIs8CjW7h
 6nNMfmrWxh+RUgoVst851fIMlQZ7x1J5xb4Rrsgk9NEnrYkDG+sy8D86LTlNhTQDSP
 sOopkfMfrv5At2IOk7ljfROAti1L44tTKZ8FSmul4QHW34Sq9vpNmw9axcNo66x+0e
 pX0Lv1MGMKAgX13WIKcl6fzdD80WQi8KG7JhAR7Q7ihAcnl+6zfqc6cLa02N6jo1aT
 k7CJGbwUQu3Ug==
Message-ID: <3a3d3125-cbab-4010-9dd9-766138c0e14e@lankhorst.se>
Date: Thu, 10 Dec 2026 11:38:41 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC] cgroup/dmem: which cgroup should a buffer moved back by
 another task be charged to?
To: Brian Witte <brianwitte@mailfence.com>
Cc: Maxime Ripard <mripard@kernel.org>, Natalie Vock <nat@pixelcluster.dev>,
 Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 =?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, dri-devel@lists.freedesktop.org,
 cgroups@vger.kernel.org
References: <20261209034500.665907-1-brianwitte@mailfence.com>
 <e7e61306-f83a-40d2-9e5b-fbb66d8c6748@lankhorst.se>
 <20261209212725.81184-1-brianwitte@mailfence.com>
Content-Language: en-US
From: Maarten Lankhorst <dev@lankhorst.se>
In-Reply-To: <20261209212725.81184-1-brianwitte@mailfence.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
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

Hey,

On 12/9/26 22:29, Brian Witte wrote:
> Hi Maarten,
> 
> On 12/9/26 17:40, Maarten Lankhorst wrote:
>> Failing would mean glitching. Charging it only to the compositor would mean that process can go over limit.
> 
> Thanks, the compositor case is a good one. Here's how I currently see
> it, but I may well be missing something.
> 
> Charging the compositor is roughly what happens today:
> 
>   client allocates     -> charged to client
>   evicted to GTT       -> charge dropped
>   compositor moves it  -> charged to compositor  (client escapes max)
> 
> With the charge kept on the creator, a limit hit would be the last
> step rather than the first:
> 
>   creator at dmem.max
>     -> evict the creator's other buffers
>     -> else try the next placement (GTT)
>     -> else fail
> 
> So a compositor texturing from the buffer should keep working, from
> GTT (one run: 532 -> 40.5 GB/s, no failed submissions).
> 
> What I think can still fail:
> 
>   scanout pin, dGPU      -> VRAM only, no GTT fallback
>   creator has nothing    -> nothing to evict
>   left to evict
>                          => atomic commit fails = your glitch
> 
> amdgpu, nouveau and xe (DGFX) seem to pin scanout to VRAM only. That's
> from reading the code; I'm writing a test for it.

Scanout in VRAM is usually a hard requirement on discrete. It's the only way it
can guarantee the memory bandwidth.

> 
> One idea for that case only:
> 
>   - driver sets a flag in ttm_operation_ctx on scanout pins
>   - pinner outside the creator's cgroup, eviction didn't help
>       -> charge the creator past dmem.max instead of failing
>   - overage <= what others have pinned, visible in dmem.current
>   - creator's next allocation evicts its own buffers first
> 
> CS and driver workers would stay held to the limit, since otherwise
> a client could escape dmem.max through the compositor.
> 
>> Maybe double charging shared buffers would solve this, so that all clients would have their own counters?
>> I don't think this would be a great solution either.
> 
> I agree it wouldn't be a great fit either:
> 
>   - counters are hierarchical -> a common parent counts it twice
>   - a TTM resource has one pool -> whose min/max applies?
>   - the move-back question remains
> 
> To sum up, what I'd currently propose:
> 
>   1. always charge the buffer's creator
>   2. enforce the creator's dmem.max, evicting and falling back first
>   3. for scanout pins on behalf of others, either
>        a) fail, and add an exception later, or
>        b) the ttm_operation_ctx flag above
> 
> Does that seem reasonable, and would you start with 3a or 3b? I'm
> happy to wait for other opinions before posting anything.I've been playing around with an idea to add some pin accounting as well, just never had a reason to yet.

It seems it would fit well here. We would basically have 2 forms of accounting:
- Explicit pinning (eg user calls an ioctl to pin a BO
- Implicit pinning (pagetables, display, cross-device non-dynamic dma-buf, etc)

The api would be charge_pin(size, explicit = true/false), to account for various behaviors.

Userspace would be able to control it by setting a r/w max_pin and a r/o currently_pinned member for each cgroup.

For implicit pinning, max default size would be infinite, and a prohibition for explicit pinning unless the max_pin member is set.
I'm not sure whether a separate switch is required to requiring account for implicit pinning in the cgroup or not, it could be having a default behavior or an explicit max is enough.

Kind regards,
~Maarten Lankhorst
