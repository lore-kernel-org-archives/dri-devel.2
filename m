Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08342606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 09:34:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=IPZcJlFs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5810810FA2F;
	Wed,  9 Dec 2026 09:34:46 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 811BD10E5F9;
 Wed,  9 Dec 2026 09:34:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
 MIME-Version:Date:Message-ID:From:Reply-To;
 bh=kF5ECytf3GN/hAdrLBZAKn95tl5Gvo2NGf7ZOGQRX/4=; t=1796808880; x=2112168880; 
 b=IPZcJlFs5Vw0ocIM7ZJzws1yS6XPMB9nTy0KpxEDiAXJTnTojgXM0aHUGVb3qIwHz7Tvqu1H08S
 WDDY50ACDg/fnB2FclCfwShTki+Vq8vCxDOCAsbdLUr2C5cZ37Tm5siPqn7+cSV4LqBIE5q/a36Mo
 wRwnM3bfYBQ5EwoaqHq20hzrODsKAbLlvpOXD6+Uwdm1uo4FdauGvExmgXmiaaStSikzsTQGNdAeH
 YNqkuqUQu4KZWLbDnqkLqqGbv9quDYVqmRBmiVcNd+d4uwBa5zv6PSSITT+t2jkGEXxaTTyLEAp+o
 1AlCn4MJkRPwHCZOPbcBfiqoFAkgwvH58gyQ==;
Received: from [81.79.79.1] (helo=[192.168.0.116])
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
 (envelope-from <tvrtko.ursulin@igalia.com>)
 id 1xbE4M-00000003qTe-2Bs8; Wed, 09 Dec 2026 10:34:38 +0100
Message-ID: <c7791206-5bc0-469d-802f-377c4721be8b@igalia.com>
Date: Wed, 9 Dec 2026 09:34:37 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/msm: Check drm_sched_entity_init() return value
To: dri-devel@lists.freedesktop.org
Cc: kernel-dev@igalia.com, Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, linux-arm-msm@vger.kernel.org,
 freedreno@lists.freedesktop.org, stable@vger.kernel.org
References: <20261203143807.7404-1-tvrtko.ursulin@igalia.com>
Content-Language: en-GB
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
In-Reply-To: <20261203143807.7404-1-tvrtko.ursulin@igalia.com>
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
X-Spam-Status: No, score=-16.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


Gentle reminder if anyone on the msm side would be able to give this fix 
a smoke test and r-b.

Thanks,

Tvrtko

On 03/12/2026 14:38, Tvrtko Ursulin wrote:
> Check drm_sched_entity_init() return value since ever since commit
> fd177135f0e6 ("drm/sched: Account entity GPU time")
> drm_sched_entity_init() can fail with -ENOMEM regardless of the sanity of
> the input parameters.
> 
> Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
> Fixes: fd177135f0e6 ("drm/sched: Account entity GPU time")
> Cc: Rob Clark <robin.clark@oss.qualcomm.com>
> Cc: Dmitry Baryshkov <lumag@kernel.org>
> Cc: linux-arm-msm@vger.kernel.org
> Cc: freedreno@lists.freedesktop.org
> Cc: <stable@vger.kernel.org> # v7.2+
> ---
> Compile tested only.
> ---
>   drivers/gpu/drm/msm/msm_submitqueue.c | 9 +++++++--
>   1 file changed, 7 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/msm/msm_submitqueue.c b/drivers/gpu/drm/msm/msm_submitqueue.c
> index 8d550d281704..16852cf0c081 100644
> --- a/drivers/gpu/drm/msm/msm_submitqueue.c
> +++ b/drivers/gpu/drm/msm/msm_submitqueue.c
> @@ -227,8 +227,13 @@ int msm_submitqueue_create(struct drm_device *drm, struct msm_context *ctx,
>   
>   		queue->entity = &queue->_vm_bind_entity[0];
>   
> -		drm_sched_entity_init(queue->entity, DRM_SCHED_PRIORITY_KERNEL,
> -				      &sched, 1, NULL);
> +		ret = drm_sched_entity_init(queue->entity,
> +					    DRM_SCHED_PRIORITY_KERNEL,
> +					    &sched, 1, NULL);
> +		if (ret) {
> +			kfree(queue);
> +			return ret;
> +		}
>   	} else {
>   		queue->ring_nr = ring_nr;
>   

