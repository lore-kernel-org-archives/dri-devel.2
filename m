Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 877F3606A320
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:11:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ursulin.net header.i=@ursulin.net header.a=rsa-sha256 header.s=google header.b=cTyxW01Z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E6EAA10F91E;
	Tue,  1 Dec 2026 14:11:32 +0000 (UTC)
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com
 [209.85.208.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 162F810F91E
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 14:11:27 +0000 (UTC)
Received: by mail-ed1-f42.google.com with SMTP id
 4fb4d7f45d1cf-6b88d143160so13916951a12.1
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 06:11:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ursulin.net; s=google; t=1796134285; x=1796739085; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=7BuDxPJN69TGRAR2K19EFfKPVjFH3RdjiOF0mMfBhfE=;
 b=cTyxW01ZzMIKEeT1/Mj8T84n8MVzMJiBkmHa8xruBX0+CwniJrkmBlLPBbfPzXvpIc
 3Tnp7Y0l0KZhCngQvLyIVl8Q4eVE/GMf1aPcWp1VaRKvX6Q2UrwJrWgvBMqDf5d5fRYp
 2c8Kv3QWZGFXImn3mzAgJP/YpT7R10pnjRRTyu4RRJjPj46xx2DsnJb5Ef8Rs1iOqGhy
 dyceRLJ7fOgFEk9R3zbVwpgABupovVlJVSvrHKIFJ3zth5A6L9CrAnpT1lAwRFYcH33G
 oyvdI0rv7lXzh8j9Rx7Q0uEIYoeeSeZrmhDUOZagbSnooZ1mdLcuCELf/sj6+eFJO9tC
 bICg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796134285; x=1796739085;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7BuDxPJN69TGRAR2K19EFfKPVjFH3RdjiOF0mMfBhfE=;
 b=XtoIzelbnZhX5HEh0seAPUvTkcRwTuE51BnnMawG2rSs8GIyxWr4+8/mGY2OX6OoBK
 MdljyeIKEVXnAXbtPboWxr1qW1snhj6ALpUI02XkgEbOP2bpWrwQGKLpTDc0n4McA9az
 WGrKfXJEyGLUrfpwK8WZeezMC7lEPIeDteiu6VAQQsEhiQB8UAD53VduvosTInGIFQGw
 ZHrZ3ISTOujno9SoBHZu7q0YTf3kpu0179YYbI5XR/hsOFVcDeKLQDY0LF1o8B0sTJb4
 81XQLMJMjMf/PK1capYv/uhkf3KgwLXXScIxRR9OOMPKqiBGjOjeUJmYzDf8tRxb0FRl
 p8CA==
X-Forwarded-Encrypted: i=1;
 AL+hErGGQtfgasB56I0pBnidhbjMm3qR3pEdnwiDhDNxNuxKhYt/dLn4dLdel+zgFKRvhTxtAICrd1RvPZU=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9zoUtqA9LtEnwYpD4B9EhU9J1nDpy/NbhvZbx0JDTchbepg2Uy
 ULPkFs0P2STMyKSiaLdNYoavXZOOsjJNV4Wzzr70cGwkoQFEYEJKNM6u5l19IVdTIkY=
X-Gm-Gg: AZFdTZdmkV7w+docW0M1mT6kgrSBVJRnFWTez6FoRF9ifHXgs1P6ibDK/5ITmFECKOJ
 Hj6Tjubb5afdgpPuE20shKwbc1+FrYIj4mWljxSsF1r2ag/LwjyhQE1/oJaGYfOTFMNTz+cx78g
 VS4e8e5Lhz2XFskgkGKDQFYxmHuu9WhtAUWTZ9WfkhYoiP3E4IjDAqnmpwizjIGgyNUuxo1GqH4
 9CTMvFvyqXNDMCq4gE65+wIpgiwx/bTyxF3kjjx7bBBtyiGslACJqLyqDcKAXUgVNOjOzmdoL5r
 bv12XEMX8HORPyJDKQXvHNC/miwDgbO0CzwzmEoLMKOte4otR1nD/nu9ARWSh/7V7STGEGiRB+d
 ZP8XQwRIjp4k3YUev+jHZfav7dGap1DdU272bUb/uQTK6YSBsIkbXHNzQuKtJmn7ue5FA6l699k
 JWLxZS0w4FaTB1Adl6UAAldMZgU6w7dNsQbv/sT3IXWEGIykCRuGJwqf/ZAyqdDdzLXjhrimKx6
 YQOGcKb9CM53PEZHCvvOwGs8AoeqHnhKqEGlucD7Led/Y06DEbNwWJVkMOC+TWZfpJxlPGWLQhp
 4HXVCUGs3KIPVdvD7D7KbMbjvrc/96Dd4wDrUHgsbfVY
X-Received: by 2002:a05:6402:a592:10b0:6b8:8706:8e91 with SMTP id
 4fb4d7f45d1cf-6ba37d6526dmr21562701a12.12.1796134285124; 
 Tue, 01 Dec 2026 06:11:25 -0800 (PST)
Received: from [192.168.0.116] ([81.79.79.1]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6ba6f8fa5b9sm14089542a12.37.2026.12.01.06.11.23
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 06:11:24 -0800 (PST)
Message-ID: <e8831f94-a948-41c0-83c2-6e006731493a@ursulin.net>
Date: Tue, 1 Dec 2026 14:11:23 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/panthor: Skip job dependencies when we can
To: Boris Brezillon <boris.brezillon@collabora.com>,
 Steven Price <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>,
 Akash Goel <akash.goel@arm.com>, Karunika Choo <karunika.choo@arm.com>,
 Lukas Zapolskas <lukas.zapolskas@arm.com>,
 Chris Diamand <chris.diamand@arm.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org,
 linaro-mm-sig@lists.linaro.org, Xianzhong Li <xianzhong.li@nxp.com>
References: <20261201-panhtor-dep-skip-v1-1-432f313dea0f@collabora.com>
Content-Language: en-GB
From: Tvrtko Ursulin <tursulin@ursulin.net>
In-Reply-To: <20261201-panhtor-dep-skip-v1-1-432f313dea0f@collabora.com>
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


On 01/12/2026 13:58, Boris Brezillon wrote:
> If a job is passed a dependency that's coming from the same queue the
> job is targeting, we can get rid of the dependency because of the
> implicit serialization provided by the queue. This will allow us to take
> benefit of the pipelining provided by the ring buffer (no extra
> MCU <-> CPU round-trip to have the job pushed to the ring buffer).
> 
> Signed-off-by: Boris Brezillon <boris.brezillon@collabora.com>
> Cc: Xianzhong Li <xianzhong.li@nxp.com>
> ---
> Some recent effort to improve job pipelining [1] showed that the
> MCU <-> CPU round-trip that lets us signal job fences adds a
> non-negligible overhead, and this problem seems to be easier and
> more systematically fixed if it's addressed at the KMD side, so
> here's a patch doing exactly that.
> 
> [1]https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/46172
> ---
>   drivers/gpu/drm/panthor/panthor_drv.c | 41 +++++++++++++++++++++++++++++++++++
>   1 file changed, 41 insertions(+)
> 
> diff --git a/drivers/gpu/drm/panthor/panthor_drv.c b/drivers/gpu/drm/panthor/panthor_drv.c
> index dc8d0191aef4..cfffb9e2dec8 100644
> --- a/drivers/gpu/drm/panthor/panthor_drv.c
> +++ b/drivers/gpu/drm/panthor/panthor_drv.c
> @@ -7,6 +7,8 @@
>   #include <asm/arch_timer.h>
>   #endif
>   
> +#include <linux/dma-fence-array.h>
> +#include <linux/dma-fence-chain.h>
>   #include <linux/list.h>
>   #include <linux/module.h>
>   #include <linux/of_platform.h>
> @@ -591,6 +593,40 @@ panthor_submit_ctx_push_fences(struct panthor_submit_ctx *ctx)
>   	}
>   }
>   
> +static bool can_skip_dep(const struct drm_sched_job *job, struct dma_fence *fence)
> +{
> +	if (!fence)
> +		return true;
> +
> +	/* This fence comes from our queue, and the serialization happening at
> +	 * the queue level makes it so we can skip the CPU wait.
> +	 */
> +	if (fence->context == job->entity->fence_context ||
> +	    fence->context == job->entity->fence_context + 1)
> +		return true;
> +
> +	if (dma_fence_is_chain(fence)) {
> +		dma_fence_chain_for_each(fence, fence) {
> +			if (!can_skip_dep(job, dma_fence_chain_contained(fence)))
> +				return false;
> +		}
> +
> +		return true;
> +	} else if (dma_fence_is_array(fence)) {
> +		struct dma_fence *sub_fence;
> +		u32 index;
> +
> +		dma_fence_array_for_each(sub_fence, index, fence) {
> +			if (!can_skip_dep(job, sub_fence))
> +				return false;
> +		}
> +
> +		return true;
> +	}
> +
> +	return false;
> +}
> +
>   /**
>    * panthor_submit_ctx_add_sync_deps_to_job() - Add sync wait operations as
>    * job dependencies.
> @@ -637,6 +673,11 @@ panthor_submit_ctx_add_sync_deps_to_job(struct panthor_submit_ctx *ctx,
>   				return ret;
>   		}
>   
> +		if (can_skip_dep(job, fence)) {
> +			dma_fence_put(fence);
> +			continue;
> +		}
> +
>   		ret = drm_sched_job_add_dependency(job, fence);
>   		if (ret)
>   			return ret;

Alternatively you could do:

   dma_fence_unwrap_for_each(..)
	drm_sched_job_add_dependency(..)

And no can_skip_dep would be required.

As a side note this reminds me of my patch where I replaced 
job->dependencies XArray with a single dma_fence_array built with 
dma_fence_unwrap_merge as dependencies are added. So there is only one 
wq cycle for dependencies. Although the cost then moves to 
dma_fence_array signalling so I was never sure if it was fully worth it 
or not.

Anyway, for this patch you can simplify as above.

Regards,

Tvrtko

> 
> ---
> base-commit: 28f286b0dfa9610d4ee2447415e964e8bc603056
> change-id: 20261201-panhtor-dep-skip-9c6a3e2f7cc7
> 
> Best regards,

