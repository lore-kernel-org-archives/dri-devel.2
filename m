Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BC8B606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 14:24:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=sTONkDiA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D9CE3112928;
	Thu,  3 Dec 2026 14:24:38 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E973710E74B;
 Thu,  3 Dec 2026 14:24:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
 MIME-Version:Date:Message-ID:From:Reply-To;
 bh=g4pU4b98O9bOjdbcfVTLLx7Hyjn8+L7sqZD/vze02Qs=; t=1796307872; x=2111667872; 
 b=sTONkDiAP8rYz84YzlbAN/xd4vRr4DJIENXs+GL2xdyv4JrBXhBo0UtmRe6N6KQZkuB0dCyTdWQ
 zjqbbGQ+uw57pZVfzIGJE85GPRNkWpBBowizJNgSlql2N+mcqGEDa541DbgP2/vJgoV153iDBaoeB
 wvX2+BGhiBTurwsqwZIiCRB5uuXLi4/IzPFT4Io4qkgsGmsoNaJITFEKWNYE8GiiqlrZjOnPAzzjs
 MVOr0sC0W97fplECPMQpM2Y05d1t2tjgNfCoKoRng9ME7XnUq1/ofZgCV9jGddpDF2dNHtpInQl9B
 xWUQK4RDRJGr0QrpBDfqWU5khDQ090Cmwu6Q==;
Received: from [81.79.79.1] (helo=[192.168.0.116])
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
 (envelope-from <tvrtko.ursulin@igalia.com>)
 id 1xZ7jb-00000001g8T-0ydk; Thu, 03 Dec 2026 15:24:31 +0100
Message-ID: <a8faf20a-ee37-416b-a597-f18048284b69@igalia.com>
Date: Thu, 3 Dec 2026 14:24:30 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 03/10] drm/etnaviv: Check drm_sched_entity_init()
 return value
To: dri-devel@lists.freedesktop.org
Cc: kernel-dev@igalia.com, Lucas Stach <l.stach@pengutronix.de>,
 Russell King <linux+etnaviv@armlinux.org.uk>,
 Christian Gmeiner <christian.gmeiner@gmail.com>,
 etnaviv@lists.freedesktop.org
References: <20261203140128.6813-1-tvrtko.ursulin@igalia.com>
 <20261203140128.6813-4-tvrtko.ursulin@igalia.com>
Content-Language: en-GB
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
In-Reply-To: <20261203140128.6813-4-tvrtko.ursulin@igalia.com>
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 03/12/2026 14:01, Tvrtko Ursulin wrote:
> Start checking drm_sched_entity_init() return value in preparation of
> making that API a bit stricter.
> 
> No functional change intended as the failure path should never trigger in
> this driver.

Sashiko raised a good point, it can still fail on memory allocation 
failures. Need to rewrite the commit message and add the below tags.

> Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
> Cc: Lucas Stach <l.stach@pengutronix.de>
> Cc: Russell King <linux+etnaviv@armlinux.org.uk>
> Cc: Christian Gmeiner <christian.gmeiner@gmail.com>
> Cc: etnaviv@lists.freedesktop.org

Fixes: fd177135f0e6 ("drm/sched: Account entity GPU time")
Cc: <stable@vger.kernel.org> # v7.2+

Regards,

Tvrtko

> ---
> Compile tested only.
> ---
>   drivers/gpu/drm/etnaviv/etnaviv_drv.c | 22 +++++++++++++++-------
>   1 file changed, 15 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/gpu/drm/etnaviv/etnaviv_drv.c b/drivers/gpu/drm/etnaviv/etnaviv_drv.c
> index 7bd7aef723c3..53003c31d7f9 100644
> --- a/drivers/gpu/drm/etnaviv/etnaviv_drv.c
> +++ b/drivers/gpu/drm/etnaviv/etnaviv_drv.c
> @@ -83,21 +83,29 @@ static int etnaviv_open(struct drm_device *dev, struct drm_file *file)
>   	}
>   
>   	for (i = 0; i < ETNA_MAX_PIPES; i++) {
> -		struct etnaviv_gpu *gpu = priv->gpu[i];
>   		struct drm_gpu_scheduler *sched;
>   
> -		if (gpu) {
> -			sched = &gpu->sched;
> -			drm_sched_entity_init(&ctx->sched_entity[i],
> -					      DRM_SCHED_PRIORITY_NORMAL, &sched,
> -					      1, NULL);
> -		}
> +		if (!priv->gpu[i])
> +			continue;
> +
> +		sched = &priv->gpu[i]->sched;
> +		ret = drm_sched_entity_init(&ctx->sched_entity[i],
> +					    DRM_SCHED_PRIORITY_NORMAL,
> +					    &sched, 1, NULL);
> +		if (ret)
> +			goto out_entity;
>   	}
>   
>   	file->driver_priv = ctx;
>   
>   	return 0;
>   
> +out_entity:
> +	while (i--) {
> +		if (priv->gpu[i])
> +			drm_sched_entity_destroy(&ctx->sched_entity[i]);
> +	}
> +	etnaviv_iommu_context_put(ctx->mmu);
>   out_id:
>   	xa_erase(&priv->active_contexts, ctx->id);
>   out_free:

