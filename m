Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED512606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:11:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ursulin.net header.i=@ursulin.net header.a=rsa-sha256 header.s=google header.b=OUOTUdDw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 54F2310FF8E;
	Wed,  2 Dec 2026 09:11:11 +0000 (UTC)
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com
 [209.85.128.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EAE8110FF8E
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 09:11:04 +0000 (UTC)
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bb6adaf0f1so107078865e9.0
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 01:11:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ursulin.net; s=google; t=1796202663; x=1796807463; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=BcqdIRcFQmGO3ivPf/H4oWqUwBi0uSxTYy0rM/eMXMo=;
 b=OUOTUdDw2A4oa/e3Vw+gWpiooxi3RBXrQCJ1SJUDYUpHwhA7poVpLBSCuU1nCs8SA6
 idAD/0opvdSzq+ZFUygeP6XvdNC0VCseFlfCQjcjiY7roDBRkQ1k4OfE3kPicl/0rXYo
 aIsvf7vIcerJpW8peDV3UHD0Uht2dsMgjmWD6B+2AkvzoOmrj+BfKsTpiadoMPDfN6K0
 4kx/oZ066R4PccBxP0wznb/I1aI+CIPg2PEYlVffJX22owBBHMrV1Qp39kCaqYbUTFQL
 m5r6d4PLM66bTVhagLfzlk7c7DpPttY9AAuenbsLzUy+Pxhi4kLRIpEXp9zvUt5j4ZP5
 dUOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796202663; x=1796807463;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BcqdIRcFQmGO3ivPf/H4oWqUwBi0uSxTYy0rM/eMXMo=;
 b=UEZclApaOcJozZrzazj7okr3M/ARJ9rAzIzFEcoXtbOAhI0uf04r67Oa21PYyL0duy
 4ArrHtvb6rmqKdzTQSmZmvD/1t0+XT8fMz0y5XiYwmFHX7Pe6eajM+LogymcCXLZ/bSN
 N2svi6lFgq/pkQam2RosLRtXea26aFVuxPk43x82T6EUwcAk+48S4ivh4tkm61kOZ1ZN
 lbphcKP7AQZby7Rdku+V6q1NPXJe9yyRNTNLEwGP1ZEDnupGEuZQazSe+qC/+EcnTNyx
 mWHKrLMe1xQR7p37yitNuFBV2+ZJqrgHyf+YN5LOt9PEPWSX9aGg7XPnyIZy56NeyxaZ
 fqJA==
X-Forwarded-Encrypted: i=1;
 AL+hErHuEVfPV4kR3EuZHglma4KZ1q4sBGPnT03D9L9QW6rldsVOHI9mGxt8mlna1kSsP0tFgR3lwB8inE4=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9kEUr6Y+sjhNpIeP+eb5z+kK/x8W+rAtGUN3af9oSlrRdPNQ2T
 2nGDncLWmPT4XRh1VyC2LzuB+tzOkXsCxTor1JMH5f4pHxg/RRMEXPvuKnHX6OWlXOA=
X-Gm-Gg: AZFdTZe8JtGJP9FXlQIR9nZHw3JA0QMxmbYQ40evKU+mEu7z+JOM33IiKdaaRyaxgEt
 jmD8TrKuNQctpV9s3IkdgVUezJzwkwET4EElZZ2sn7nd1BLhQxYEDC8ddPoi6MUPFb6zinhGU+i
 G+hazTtEYxeQgDD7mU1MwUnKYOIAB8BWgtp195uCqZirv+7w+Dlyeup2dORBvFLwvr2FRHmLal9
 KN/2SGym7WVoVh0e+7N7oL1NPje8TUuYt1isJXCcX+jYp/GKezF6e3EddWDfYK08+eVMv5nH2oq
 tBkdNAOoMc6MlkraEJ8IOvh7bJyfnrDddtaDNa+Vv6M2k8h3WlkAOKqhk2EHYbwB6awhkTTnXfj
 8f90Wfwb8afbJA/Ft+FzqPnLulxSoPpK8BQuXugnili41FaTlfiCtFDkFbc0pc5zBARYPqlspLM
 kRl6BDiXqi5Cb6/i2n4y+ZXO+xxKvwnc9oC+HVxANYJT5x1cY3QYTCecRqXH5vD7Jg4Z1+nVHLK
 lbnk+X42wOBbY3nDgfR08T+gwk3GuG9krEWM0NTAMq9grgJMmBy6gYNplXdpC7buBQFltrxo37Y
 rmRt+BLRXKxXPv4dbAwbSq3FPn2B9kxy04HJuvQWK5N5
X-Received: by 2002:a05:600c:3b1a:b0:4a7:8fe8:130c with SMTP id
 5b1f17b1804b1-4bb8881d4damr839297545e9.28.1796202663100; 
 Wed, 02 Dec 2026 01:11:03 -0800 (PST)
Received: from [192.168.0.116] ([81.79.79.1]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb906635c7sm737736515e9.2.2026.12.02.01.11.02
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 01:11:02 -0800 (PST)
Message-ID: <0efbca00-a2d6-4602-9e97-ee3d1573cb73@ursulin.net>
Date: Wed, 2 Dec 2026 09:11:02 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/2] drm/sched: Eliminate NOP dependencies at insertion
 time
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
References: <20261202-panhtor-dep-skip-v3-0-81c141ee0461@collabora.com>
 <20261202-panhtor-dep-skip-v3-2-81c141ee0461@collabora.com>
Content-Language: en-GB
From: Tvrtko Ursulin <tursulin@ursulin.net>
In-Reply-To: <20261202-panhtor-dep-skip-v3-2-81c141ee0461@collabora.com>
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


On 02/12/2026 09:00, Boris Brezillon wrote:
> All dependencies get added through drm_sched_job_add_dependency() or
> variants that call drm_sched_job_add_dependency() internally. At this
> point, the job is already attached an entity, and we can do the
> same-entity check there, so we don't insert the fence in the XArray in
> the first place.
> 
> Note that we keep the elimination logic in
> drm_sched_entity_add_dependency_cb() too, because dependencies returned
> by ::prepare_job() could also potentially be coming from the same
> entity.
> 
> Signed-off-by: Boris Brezillon <boris.brezillon@collabora.com>
> ---
>   drivers/gpu/drm/scheduler/sched_entity.c |  8 +-------
>   drivers/gpu/drm/scheduler/sched_main.c   |  5 +++++
>   include/drm/gpu_scheduler.h              | 20 ++++++++++++++++++++
>   3 files changed, 26 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/gpu/drm/scheduler/sched_entity.c b/drivers/gpu/drm/scheduler/sched_entity.c
> index 03e68b4102d5..39419b3ac552 100644
> --- a/drivers/gpu/drm/scheduler/sched_entity.c
> +++ b/drivers/gpu/drm/scheduler/sched_entity.c
> @@ -473,13 +473,7 @@ static bool drm_sched_entity_add_dependency_cb(struct drm_sched_entity *entity,
>   	struct dma_fence *fence = entity->dependency;
>   	struct drm_sched_fence *s_fence;
>   
> -	if (fence->context == entity->fence_context ||
> -	    fence->context == entity->fence_context + 1) {
> -		/*
> -		 * Fence is a scheduled/finished fence from a job
> -		 * which belongs to the same entity, we can ignore
> -		 * fences from ourself
> -		 */
> +	if (drm_sched_entity_can_skip_dependency(entity, fence)) {
>   		dma_fence_put(entity->dependency);
>   		return false;
>   	}
> diff --git a/drivers/gpu/drm/scheduler/sched_main.c b/drivers/gpu/drm/scheduler/sched_main.c
> index 85a49e219837..5f123a5e39ff 100644
> --- a/drivers/gpu/drm/scheduler/sched_main.c
> +++ b/drivers/gpu/drm/scheduler/sched_main.c
> @@ -678,6 +678,11 @@ int drm_sched_job_add_dependency(struct drm_sched_job *job,
>   	if (!fence)
>   		return 0;
>   
> +	if (drm_sched_entity_can_skip_dependency(job->entity, fence)) {
> +		dma_fence_put(fence);
> +		return 0;

I thought we could be braver and unwrap, snipping at the root much more 
than just the plain fences. As written it is not super exciting, but I 
am also not saying the two have to come together. It can be considered 
as a follow up.

> +	}
> +
>   	/* Deduplicate if we already depend on a fence from the same context.
>   	 * This lets the size of the array of deps scale with the number of
>   	 * engines involved, rather than the number of BOs.
> diff --git a/include/drm/gpu_scheduler.h b/include/drm/gpu_scheduler.h
> index 3b0978fa8cf0..b2e9f6df68e6 100644
> --- a/include/drm/gpu_scheduler.h
> +++ b/include/drm/gpu_scheduler.h
> @@ -734,6 +734,26 @@ void drm_sched_entity_modify_sched(struct drm_sched_entity *entity,
>   				   struct drm_gpu_scheduler **sched_list,
>   				   unsigned int num_sched_list);
>   
> +/**
> + * drm_sched_entity_can_skip_dependency() - Check if a dependency can be skipped.
> + * @entity: entity the dependency will be waited on
> + * @fence: fence representing the dependency
> + *
> + * Returns true if the dependency can be skipped, false if it can't.
> + */
> +static inline bool
> +drm_sched_entity_can_skip_dependency(struct drm_sched_entity *entity,
> +				     struct dma_fence *fence)
> +{
> +	/*
> +	 * Fence is a scheduled/finished fence from a job
> +	 * which belongs to the same entity, we can ignore
> +	 * fences from ourself
> +	 */
> +	return fence->context == entity->fence_context ||
> +	       fence->context == entity->fence_context + 1;
> +}

I'd put this into sched_internal.h unless we know someone really wants 
to use it and has a good enough reason.

Regards,

Tvrtko

> +
>   /**
>    * struct drm_sched_pending_job_iter - DRM scheduler pending job iterator state
>    * @sched: DRM scheduler associated with pending job iterator
> 

