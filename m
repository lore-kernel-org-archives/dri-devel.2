Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0270E606A33A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:29:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ursulin.net header.i=@ursulin.net header.a=rsa-sha256 header.s=google header.b=vQgOUeWJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 68DBC10FA76;
	Tue,  1 Dec 2026 16:29:08 +0000 (UTC)
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com
 [209.85.221.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DCEE110FA76
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 16:29:01 +0000 (UTC)
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-492f0a1b685so8667498f8f.0
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 08:29:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ursulin.net; s=google; t=1796142540; x=1796747340; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=9Js5o51dG5LtKrq2hStADtn2jeIXUbSmrwTpbVtP/Rc=;
 b=vQgOUeWJ32azwn2+lArTEgBYTUgVNfzaRzJbzOFhgpNDdNO69D8RRdy9flTtXLUysd
 jTmdvK91mtV+LvOXzOEAkysrCIvb0gIp23DIX7bhf6bxV4bL7ZkXjP56a3viFEd9sNko
 /2B9nifFkW9DEYYLHCnxEmeG5GzNMjik+e21g2U4DDGlHZuamIn4Ot9AwoioYskLnfp7
 ykr+Pb6aVhxYT5KvC9OuCsn6QfBvq/gFVt5jo+3+AOLm1xkX5qk1iduV7smsFeGs83/8
 uUjmunh7pz/m+fLtlpDIxD5BZ+mRGfm/EokPDUHxkgpxYj/Wu8fVb+qNsvfMpyIi3aqO
 bkfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796142540; x=1796747340;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9Js5o51dG5LtKrq2hStADtn2jeIXUbSmrwTpbVtP/Rc=;
 b=fKV/9WZ9KXF6ZE8YY9FcH4xpItcVvrfw+9BO4W4zF31a42eVmNyV2iBs+0uBGmvsLx
 UhOhA6LC/NdMfmsq/dJaQvazTGXvFOlzC83UI0ky5w3nZh29Y+TGvTuV/z0WBD/2IpU1
 JSXdGTVoT4gfO7INaSTn9BYya1S2BE5fWrAy6e0UpsAe0+bEa36NaOlPOc6udZH/mFvR
 f8iqXwjJ+zghYen+9E2TlX1/WpcDkoDxAOJ5Ixno8PhdmNd2WLLTvWFucCjwY7srPwsE
 InhBZ9T0/Fk6+buSk6B+ngnwugOlpPzd0m7YcdMoNj5bCGFNfq5u8FYngnBinbCfGUSF
 OX4w==
X-Forwarded-Encrypted: i=1;
 AL+hErEybo25m3ZcOHt9PmqQ8GfHGwE/HJDxKb69DZGnWAJ6pObiBM41OMBNFOHwOklIADmqErFnI2Inhco=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9XB8ljxAVGtoqBlqELTVg4hpHNqP7RoGTRgmxeJ38Dyp+76VX9
 aoTyTaxCrQ3Oh91A+oO2GkrKPf6JrVpbXGpkLnYWjFheDc3KqdYtfglnzXReDutTRiM=
X-Gm-Gg: AZFdTZeR10feSsry4spjKVysyVKErkLcW6VW1CZt5G1g4peY4gZwcViTKLs/oyXzSl1
 Vktz3lvoXNsmoNF879gQmHFt5auMlNd8cG8DXW9On25C0+Wr2oAEi6nwRBJZ1MRRVjTZFigzEKz
 fXATXfkHWxhkRPeEVFCtOvYnuYDi4hp9WvKrEJCq6ZkdszRZTTnhpP48OIasZ2clwYJYwEvRL7v
 v8Ny6E2+bmqPu/MOlx+voayMKaRXJlRzYnaDgRVff/aG2hqfaoTOlNvY6IJwmA50MkD7iDh9fCJ
 lbh3yFtx1KbcGcRhkiUkxYJJMSRy4L3N1A8RMB3Fb5d4lszLc92yGtrtgjE6knWyynO6S8K+vUq
 M8m18xUKpmp8jGDmeGpTELbsUXaMdkGRUR9khJ3oj97RpizKZvCN6ciqtdPs9keFWjNuez+vkJn
 AH6uTziDWaMEHTxm5Z2excBLBRTwtyi7vpO6WjrZM2gCjis6ISKlNFmCEbFjeyDolo23J07kSoX
 qjVVhpmtY+DRzwIBFsBl37YvAuYXBrmhZKHKFHeBylFH6iOdwAaTtq5UoWgBaH8K1NqRF9yr3p7
 aCrgtEmu+EDjZITZYz0esM5bzAjPsdWDzfyZ4tWPDlo9
X-Received: by 2002:a05:6000:4a15:b0:4ab:97ca:c110 with SMTP id
 ffacd0b85a97d-4abb2ecfb9dmr72251941f8f.27.1796142539733; 
 Tue, 01 Dec 2026 08:28:59 -0800 (PST)
Received: from [192.168.0.116] ([81.79.79.1]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf6804sm71646083f8f.10.2026.12.01.08.28.58
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 08:28:59 -0800 (PST)
Message-ID: <39c6db02-b9c0-4542-bb71-da0ca3efc166@ursulin.net>
Date: Tue, 1 Dec 2026 16:28:58 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/panthor: Skip job dependencies when we can
To: Boris Brezillon <boris.brezillon@collabora.com>
Cc: Steven Price <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>,
 Akash Goel <akash.goel@arm.com>, Karunika Choo <karunika.choo@arm.com>,
 Lukas Zapolskas <lukas.zapolskas@arm.com>,
 Chris Diamand <chris.diamand@arm.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org,
 linaro-mm-sig@lists.linaro.org, Xianzhong Li <xianzhong.li@nxp.com>
References: <20261201-panhtor-dep-skip-v1-1-432f313dea0f@collabora.com>
 <e8831f94-a948-41c0-83c2-6e006731493a@ursulin.net>
 <20261201171438.504a0ccd@fedora1.home> <20261201172039.00326c32@fedora1.home>
Content-Language: en-GB
From: Tvrtko Ursulin <tursulin@ursulin.net>
In-Reply-To: <20261201172039.00326c32@fedora1.home>
Content-Type: text/plain; charset=UTF-8; format=flowed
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 01/12/2026 16:20, Boris Brezillon wrote:
> On Tue, 1 Dec 2026 17:14:38 +0100
> Boris Brezillon <boris.brezillon@collabora.com> wrote:
> 
>> On Tue, 1 Dec 2026 14:11:23 +0000
>> Tvrtko Ursulin <tursulin@ursulin.net> wrote:
>>
>>> On 01/12/2026 13:58, Boris Brezillon wrote:
>>>> If a job is passed a dependency that's coming from the same queue the
>>>> job is targeting, we can get rid of the dependency because of the
>>>> implicit serialization provided by the queue. This will allow us to take
>>>> benefit of the pipelining provided by the ring buffer (no extra
>>>> MCU <-> CPU round-trip to have the job pushed to the ring buffer).
>>>>
>>>> Signed-off-by: Boris Brezillon <boris.brezillon@collabora.com>
>>>> Cc: Xianzhong Li <xianzhong.li@nxp.com>
>>>> ---
>>>> Some recent effort to improve job pipelining [1] showed that the
>>>> MCU <-> CPU round-trip that lets us signal job fences adds a
>>>> non-negligible overhead, and this problem seems to be easier and
>>>> more systematically fixed if it's addressed at the KMD side, so
>>>> here's a patch doing exactly that.
>>>>
>>>> [1]https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/46172
>>>> ---
>>>>    drivers/gpu/drm/panthor/panthor_drv.c | 41 +++++++++++++++++++++++++++++++++++
>>>>    1 file changed, 41 insertions(+)
>>>>
>>>> diff --git a/drivers/gpu/drm/panthor/panthor_drv.c b/drivers/gpu/drm/panthor/panthor_drv.c
>>>> index dc8d0191aef4..cfffb9e2dec8 100644
>>>> --- a/drivers/gpu/drm/panthor/panthor_drv.c
>>>> +++ b/drivers/gpu/drm/panthor/panthor_drv.c
>>>> @@ -7,6 +7,8 @@
>>>>    #include <asm/arch_timer.h>
>>>>    #endif
>>>>    
>>>> +#include <linux/dma-fence-array.h>
>>>> +#include <linux/dma-fence-chain.h>
>>>>    #include <linux/list.h>
>>>>    #include <linux/module.h>
>>>>    #include <linux/of_platform.h>
>>>> @@ -591,6 +593,40 @@ panthor_submit_ctx_push_fences(struct panthor_submit_ctx *ctx)
>>>>    	}
>>>>    }
>>>>    
>>>> +static bool can_skip_dep(const struct drm_sched_job *job, struct dma_fence *fence)
>>>> +{
>>>> +	if (!fence)
>>>> +		return true;
>>>> +
>>>> +	/* This fence comes from our queue, and the serialization happening at
>>>> +	 * the queue level makes it so we can skip the CPU wait.
>>>> +	 */
>>>> +	if (fence->context == job->entity->fence_context ||
>>>> +	    fence->context == job->entity->fence_context + 1)
>>>> +		return true;
>>>> +
>>>> +	if (dma_fence_is_chain(fence)) {
>>>> +		dma_fence_chain_for_each(fence, fence) {
>>>> +			if (!can_skip_dep(job, dma_fence_chain_contained(fence)))
>>>> +				return false;
>>>> +		}
>>>> +
>>>> +		return true;
>>>> +	} else if (dma_fence_is_array(fence)) {
>>>> +		struct dma_fence *sub_fence;
>>>> +		u32 index;
>>>> +
>>>> +		dma_fence_array_for_each(sub_fence, index, fence) {
>>>> +			if (!can_skip_dep(job, sub_fence))
>>>> +				return false;
>>>> +		}
>>>> +
>>>> +		return true;
>>>> +	}
>>>> +
>>>> +	return false;
>>>> +}
>>>> +
>>>>    /**
>>>>     * panthor_submit_ctx_add_sync_deps_to_job() - Add sync wait operations as
>>>>     * job dependencies.
>>>> @@ -637,6 +673,11 @@ panthor_submit_ctx_add_sync_deps_to_job(struct panthor_submit_ctx *ctx,
>>>>    				return ret;
>>>>    		}
>>>>    
>>>> +		if (can_skip_dep(job, fence)) {
>>>> +			dma_fence_put(fence);
>>>> +			continue;
>>>> +		}
>>>> +
>>>>    		ret = drm_sched_job_add_dependency(job, fence);
>>>>    		if (ret)
>>>>    			return ret;
>>>
>>> Alternatively you could do:
>>>
>>>     dma_fence_unwrap_for_each(..)
>>> 	drm_sched_job_add_dependency(..)
>>>
>>> And no can_skip_dep would be required.
>>
>> Yeah, I guess unwrapping things before adding deps works too and avoids
>> open-coding the is-this-the-same-queue logic. Thanks for the suggestion.
> 
> It's a bit of shame those are not eliminated before being inserted in
> the Xarray, but that's good enough for me.

I cannot guarantee I am not forgetting some gotcha, but from the top of 
my head I can't remember a reason why we couldn't do that. On balance 
it's probably cheaper to do it straight away. Send a patch? :)

Regards,

Tvrtko

