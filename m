Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36E49606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 14:24:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=ZzPWLO1d
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9557B112935;
	Thu,  3 Dec 2026 14:24:41 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4EA3E11291F;
 Thu,  3 Dec 2026 14:24:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
 MIME-Version:Date:Message-ID:From:Reply-To;
 bh=jnEwyb/yIKQpXKW/VojZBQdmSRZ6NyQSa9Gic53pMm8=; t=1796307875; x=2111667875; 
 b=ZzPWLO1dVliUToXY3qg3dC7qlpI2P7ejxUGeL/fBI4B/vkOP9cF0EfOrNtKGt3Ndv5rsEHsx5yT
 9ndUqq80zjRIf1LDHErsLWSszW7MzC2pzje16zQsLlL4FcPIZumxSUUcXcsQ3lxXGSyA3BFeCeQ0S
 JAw1Av3mxEumxakrCOWz+wA95zZO1ZujPP3GalrkDUzncQrqgiHqSzKTME36C25g2Q+Zc+9QO5o/W
 yzvZVI7l6y+MGjM4mZzlbLlxvqgz6jJ+PCuIEPp2oU7mfgXsnlhng+DYQiiP5lrUPIyqNKtjVN7Bx
 JxKOg++vzqXjx7YI7coCOS9/iVbe1Mb/vWaw==;
Received: from [81.79.79.1] (helo=[192.168.0.116])
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
 (envelope-from <tvrtko.ursulin@igalia.com>)
 id 1xZ7jd-00000001g8T-1QpV; Thu, 03 Dec 2026 15:24:33 +0100
Message-ID: <64518510-8dc9-4ff3-b675-44e2cffee29b@igalia.com>
Date: Thu, 3 Dec 2026 14:24:33 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 04/10] drm/msm: Check drm_sched_entity_init() return
 value
To: dri-devel@lists.freedesktop.org
Cc: kernel-dev@igalia.com, Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, linux-arm-msm@vger.kernel.org,
 freedreno@lists.freedesktop.org
References: <20261203140128.6813-1-tvrtko.ursulin@igalia.com>
 <20261203140128.6813-5-tvrtko.ursulin@igalia.com>
Content-Language: en-GB
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
In-Reply-To: <20261203140128.6813-5-tvrtko.ursulin@igalia.com>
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 03/12/2026 14:01, Tvrtko Ursulin wrote:
> Start checking drm_sched_entity_init() return value in preparation of
> making that API a bit stricter.
> 
> No functional change intended as the failure path should never trigger in
> this driver given drm_sched_init() happens before and it's failure is
> always fatal.

Sashiko raised a good point, it can still fail on memory allocation 
failures. Need to rewrite the commit message and add the below tags

> Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
> Cc: Rob Clark <robin.clark@oss.qualcomm.com>
> Cc: Dmitry Baryshkov <lumag@kernel.org>
> Cc: linux-arm-msm@vger.kernel.org
> Cc: freedreno@lists.freedesktop.org

Fixes: fd177135f0e6 ("drm/sched: Account entity GPU time")
Cc: <stable@vger.kernel.org> # v7.2+

Regards,

Tvrtko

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

