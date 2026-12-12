Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8795D606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 21:42:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lankhorst.se header.i=@lankhorst.se header.a=rsa-sha256 header.s=default header.b=eaEAriYT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F304C10F05B;
	Sat, 12 Dec 2026 21:42:15 +0000 (UTC)
Received: from lankhorst.se (unknown [141.105.120.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6F26E10F0CA
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 21:42:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lankhorst.se;
 s=default; t=1797111727;
 bh=TUAXgof1csBG1uuV2LfeoTTUgRns+4RYcdUVP9ItirI=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=eaEAriYTDtnGIbFsZFMkNxxViNauYb4uVU4fY7wE13PfpjItPDRGQ6JZA5MjR2pyu
 fwcZx6VYjH5CYariiAnj7oUWorgT8X6FS0GSpD5TMvz3FbB3eJyiZvYNFVfNJHbDG7
 ikou05/fFXgnk6X+36jFhqwwuyC/O/ElxZjzTfDvatcNZsadJlb9Bt99IB4MW4pnsg
 ZJs0U2RY7E0HyjgqExD7YO+j4bsLBShNl21OJsC6uE5pmF5SSu29yqA1+pfH+SrG7y
 zzoSNOlSiwyIMXnQdzFDbFk8Lnt0G1AXmyz6/HSV+NCjUqiCB1KrXreGySJHJz9xF9
 6uTWjOvi7Wv8g==
Message-ID: <1c4fa20d-183d-47d8-bb0d-3448ad800356@lankhorst.se>
Date: Sat, 12 Dec 2026 22:43:55 +0100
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
 <3a3d3125-cbab-4010-9dd9-766138c0e14e@lankhorst.se>
 <20261210220434.10197-1-brianwitte@mailfence.com>
Content-Language: en-US
From: Maarten Lankhorst <dev@lankhorst.se>
In-Reply-To: <20261210220434.10197-1-brianwitte@mailfence.com>
Content-Type: text/plain; charset=UTF-8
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

Hey,

On 12/10/26 23:04, Brian Witte wrote:
> Hi Maarten,
> 
> On 12/10/26 11:38, Maarten Lankhorst wrote:
>> Scanout in VRAM is usually a hard requirement on discrete.
> 
> Understood, no GTT fallback then.
> 
>> I'm not sure whether a separate switch is required [...] it could be
>> having a default behavior or an explicit max is enough.
> 
> Agreed on the split; an explicit max is enough: implicit pins counted,
> not limited, until someone sets one. With creator charging the pin
> counts against the pool that holds the charge (bo->resource->css), so
> a client buffer pinned by the compositor counts against the client,
> as in your 2025 xe patch [1].
> 
> The scanout failure I reported isn't about pin counting. amdgpu's
> first scanout moves the buffer within VRAM to make it contiguous,
> and the new copy is charged before the old one is freed. Client at
> its limit, compositor in another cgroup, R9700, series at
> 97101f08fa87, n = 10 each:
> 
>   client's dmem.max               pin
>   current                         -ENOMEM
>   current + buffer size           OK
>   current, scanned out before     OK, no move
>   current, buffer evicted first   -ENOMEM
> 
> Proposal: a display pin may take the second copy past dmem.max until
> the copy completes (~3 ms here), and an evicted buffer may come back
> past the creator's max by its size, shown in dmem.current. Everything
> else stays at the limit until max_pin exists.
> 
> If that matches what you had in mind, I'll post the series with this
> as a ttm_operation_ctx flag. Or should it wait for charge_pin()?
> If you respin the 2025 pin series, I can run it on amdgpu with the
> same scanout test.
> 
> [1] https://lore.kernel.org/all/20250819114932.597600-8-dev@lankhorst.se/
> 
> Brian

That series implemented the explicit pinning only and doesn´t attempt to account implicit,
I think it can be adapted for implicit pinning as well by adding that as a separate
case with dmemcg_charge_pin that goes over limit, and adding a separate max_pin that can be
set to limit implicit as well.

In that case limit for explicit pinning will be = min(cgroup_min, max_pin) ?, limit for implicit pin = cgroup_max / -1ULL by default.

I'm unfortunate less available until the end of the year, but  will hopefully create a patch beginning of januari.

Kind regards,
~Maarten Lankhorst
