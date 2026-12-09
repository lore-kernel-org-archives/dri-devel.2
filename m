Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AE02606A330
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:39:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lankhorst.se header.i=@lankhorst.se header.a=rsa-sha256 header.s=default header.b=AY8E6wFJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 828F2112472;
	Wed,  9 Dec 2026 16:39:20 +0000 (UTC)
Received: from lankhorst.se (unknown [141.105.120.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 47147112472
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 16:39:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lankhorst.se;
 s=default; t=1796834352;
 bh=AGMeyl+2/fRIRJjr41LrR7JX5J3FNMaEiCLRVZVys0M=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=AY8E6wFJm+NIaR3LrseN4usimGtudIt3OBTlhACOROZrFQk3Xef7E85U5mzZfYSjI
 iTb+V6ftZbAXtGBLc02nA1ZkkTh3sjfslwW9uTJwmpaZq10uezjLNhYzgsO9PDZXVo
 3dx1Q5ZOlrM/X+tmDlyScceFFnH8L2M2o8CLfaFWV7q49He9Zpqwi3RxB+rrSi/908
 Y2qoz528b/PbTcgxFE918o2P4r0h1603ZV7gud6YYHwqKa6Yw44DtKAMOsi/JyGIx9
 1dbGlj4aOPVL8W3TOFZlKksLLdVN3kd/zcqNIvSvuw/BQoglJ0OONcQEJqVtlSzL0J
 wCAn7gqeNZgjg==
Message-ID: <e7e61306-f83a-40d2-9e5b-fbb66d8c6748@lankhorst.se>
Date: Wed, 9 Dec 2026 17:40:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC] cgroup/dmem: which cgroup should a buffer moved back by
 another task be charged to?
To: Brian Witte <brianwitte@mailfence.com>, Maxime Ripard
 <mripard@kernel.org>, Natalie Vock <nat@pixelcluster.dev>
Cc: Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 =?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, dri-devel@lists.freedesktop.org,
 cgroups@vger.kernel.org
References: <20261209034500.665907-1-brianwitte@mailfence.com>
Content-Language: en-US
From: Maarten Lankhorst <dev@lankhorst.se>
In-Reply-To: <20261209034500.665907-1-brianwitte@mailfence.com>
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

On 12/9/26 04:45, Brian Witte wrote:
> Hi all,
> 
> Today TTM charges each VRAM allocation to the dmem cgroup of the task
> that makes it, and eviction to GTT frees the allocation and its charge.
> So whoever moves a buffer back into VRAM pays for it, not the buffer's
> owner. For amdkfd:
> 
>   owner allocates the buffer        -> charged to the owner's cgroup
>   buffer is evicted to GTT          -> charge dropped
>   restore_process_worker, a kworker
>   in the root cgroup, moves it back -> charged to the root
> 
> That is wrong because, for the owner's cgroup:
>  - dmem.min and dmem.low no longer protect the buffer:
>    a 4 GiB buffer under a 5 GiB dmem.min was evicted again in 5/5 runs.
>  - dmem.max no longer limits it:
>    a 2 GiB buffer stayed in VRAM under a 1 GiB dmem.max.
>  - dmem.current no longer counts it:
>    it read 140 MiB with the 4 GiB buffer resident.
> 
> Measured on an AMD R9700 GPU on drm-misc-next, with one eviction and
> restore before each test.
> 
> I have a local fix that records the creating task's dmem cgroup on the
> buffer and charges every VRAM placement to it, as memcg does for a page
> swapped back in. Attribution then looks right. What I am unsure about
> is the limit. When a task other than the owner moves the buffer back
> and the owner is at its dmem.max, should the charge:
>  - a) fail, so TTM evicts the owner's other buffers or falls back to
>    GTT (the memcg swap-in behaviour), or
>  - b) always succeed, leaving the owner over its limit until its own
>    next allocation?
> 
> With a) the owner's dmem.max holds, but the owner's limit can now
> affect other tasks. In my tests a KFD process whose dmem.max was
> lowered below its page tables stayed stopped until the limit was
> raised, because page tables have no GTT fallback, and a task using a
> buffer shared by an over-limit creator ran from GTT.
> 
> With b) no task is affected by another cgroup's limit, but dmem.max
> does not bound buffers that other tasks move back.
> 
> Cgroup limits and shared buffers seem to be a reliable way to start a
> long thread, so I would rather ask before posting than after. I can
> see good arguments for both, which usually means I am missing
> something. Which would you take? I can post whichever seems best.
It's a good question and I don't have the right answer to it.

In particular a good way to illustrate the concern is when a client
shares a buffer to the compositor that is paged out,
and the compositor wants to present it and move it into VRAM again, but the
original client would go over limit.

Failing would mean glitching. Charging it only to the compositor would mean that process can go over limit.

Maybe double charging shared buffers would solve this, so that all clients would have their own counters?
I don't think this would be a great solution either.

Kind regards,
~Maarten Lankhorst
