Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E75B4606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:29:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=HssnYDo3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 22B7C10E4F3;
	Wed,  2 Dec 2026 09:29:04 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A9D1F10E4F3
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 09:28:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1796203736;
 bh=ODs7SocdgmpgzstRi32B3NBkL8Ac2CuJ+WuYVMQIpLk=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
 b=HssnYDo30+PZyJa/9b195KORRUPTKTVV4ESjIx33WPHEBfrTTP5r/gm1pndyyo1zb
 X8NSq37UBliLGqi4F7d+0taw7NpDh0PgQzs/xiRoy0YsfKOGzTm6JoDmesr7gAXXvV
 W+MGEtanHSD4EEST7MC9h82hx5MOHepwTPHnEH4mb+A7ke+jVg+3lgO1pzgieJ0VKj
 VFz7obh1tSsgE+h/9e4GEAjHiAR5LuNiJ0cLUwh4WsRPFrsOet90stX6ZBFYdDMve6
 fYFT/3Tvgnng4McpqWPIxT8CMFoQgLGPHYvGqVgytTD3vI7ReMalRFuUZa/hT3BhFA
 cAYF87R9o79Qw==
Received: from fedora1.home (unknown [100.64.0.11])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 (Authenticated sender: bbrezillon)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 439F017E0883;
 Wed, 02 Dec 2026 10:28:55 +0100 (CET)
Date: Wed, 2 Dec 2026 10:28:49 +0100
From: Boris Brezillon <boris.brezillon@collabora.com>
To: Tvrtko Ursulin <tursulin@ursulin.net>
Cc: Steven Price <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>,
 Akash Goel <akash.goel@arm.com>, Karunika Choo <karunika.choo@arm.com>,
 Lukas Zapolskas <lukas.zapolskas@arm.com>, Chris Diamand
 <chris.diamand@arm.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Sumit Semwal <sumit.semwal@linaro.org>,
 Christian =?UTF-8?B?S8O2bmln?= <christian.koenig@amd.com>, Philipp Stanner
 <phasta@kernel.org>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org,
 linaro-mm-sig@lists.linaro.org, Xianzhong Li <xianzhong.li@nxp.com>
Subject: Re: [PATCH v3 2/2] drm/sched: Eliminate NOP dependencies at
 insertion time
Message-ID: <20261202102849.5887c313@fedora1.home>
In-Reply-To: <0efbca00-a2d6-4602-9e97-ee3d1573cb73@ursulin.net>
References: <20261202-panhtor-dep-skip-v3-0-81c141ee0461@collabora.com>
 <20261202-panhtor-dep-skip-v3-2-81c141ee0461@collabora.com>
 <0efbca00-a2d6-4602-9e97-ee3d1573cb73@ursulin.net>
Organization: Collabora
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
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
	SPF_PASS,USER_AGENT_SANE_2 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2 Dec 2026 09:11:02 +0000
Tvrtko Ursulin <tursulin@ursulin.net> wrote:

> On 02/12/2026 09:00, Boris Brezillon wrote:
> > All dependencies get added through drm_sched_job_add_dependency() or
> > variants that call drm_sched_job_add_dependency() internally. At this
> > point, the job is already attached an entity, and we can do the
> > same-entity check there, so we don't insert the fence in the XArray in
> > the first place.
> > 
> > Note that we keep the elimination logic in
> > drm_sched_entity_add_dependency_cb() too, because dependencies returned
> > by ::prepare_job() could also potentially be coming from the same
> > entity.
> > 
> > Signed-off-by: Boris Brezillon <boris.brezillon@collabora.com>
> > ---
> >   drivers/gpu/drm/scheduler/sched_entity.c |  8 +-------
> >   drivers/gpu/drm/scheduler/sched_main.c   |  5 +++++
> >   include/drm/gpu_scheduler.h              | 20 ++++++++++++++++++++
> >   3 files changed, 26 insertions(+), 7 deletions(-)
> > 
> > diff --git a/drivers/gpu/drm/scheduler/sched_entity.c b/drivers/gpu/drm/scheduler/sched_entity.c
> > index 03e68b4102d5..39419b3ac552 100644
> > --- a/drivers/gpu/drm/scheduler/sched_entity.c
> > +++ b/drivers/gpu/drm/scheduler/sched_entity.c
> > @@ -473,13 +473,7 @@ static bool drm_sched_entity_add_dependency_cb(struct drm_sched_entity *entity,
> >   	struct dma_fence *fence = entity->dependency;
> >   	struct drm_sched_fence *s_fence;
> >   
> > -	if (fence->context == entity->fence_context ||
> > -	    fence->context == entity->fence_context + 1) {
> > -		/*
> > -		 * Fence is a scheduled/finished fence from a job
> > -		 * which belongs to the same entity, we can ignore
> > -		 * fences from ourself
> > -		 */
> > +	if (drm_sched_entity_can_skip_dependency(entity, fence)) {
> >   		dma_fence_put(entity->dependency);
> >   		return false;
> >   	}
> > diff --git a/drivers/gpu/drm/scheduler/sched_main.c b/drivers/gpu/drm/scheduler/sched_main.c
> > index 85a49e219837..5f123a5e39ff 100644
> > --- a/drivers/gpu/drm/scheduler/sched_main.c
> > +++ b/drivers/gpu/drm/scheduler/sched_main.c
> > @@ -678,6 +678,11 @@ int drm_sched_job_add_dependency(struct drm_sched_job *job,
> >   	if (!fence)
> >   		return 0;
> >   
> > +	if (drm_sched_entity_can_skip_dependency(job->entity, fence)) {
> > +		dma_fence_put(fence);
> > +		return 0;  
> 
> I thought we could be braver and unwrap, snipping at the root much more 
> than just the plain fences. As written it is not super exciting, but I 
> am also not saying the two have to come together. It can be considered 
> as a follow up.

Yeah, I've considered putting that in a dma_fence_unwrap_for_each()
loop, but then I realized some drivers might actually want to limit the
number of deps by keeping containers in place if they know there's no
HW pipelining to benefit from. Didn't you say you considered replacing
the xarray thing by a fence_array gathering all deps in just one mega
fence object? I assumed the use case was exactly that: only have one cb
registration at the drm_sched level. I can change that if you think all
drivers want this container extraction. Alternatively, we could make it
a drm_sched_entity option.

> 
> > +	}
> > +
> >   	/* Deduplicate if we already depend on a fence from the same context.
> >   	 * This lets the size of the array of deps scale with the number of
> >   	 * engines involved, rather than the number of BOs.
> > diff --git a/include/drm/gpu_scheduler.h b/include/drm/gpu_scheduler.h
> > index 3b0978fa8cf0..b2e9f6df68e6 100644
> > --- a/include/drm/gpu_scheduler.h
> > +++ b/include/drm/gpu_scheduler.h
> > @@ -734,6 +734,26 @@ void drm_sched_entity_modify_sched(struct drm_sched_entity *entity,
> >   				   struct drm_gpu_scheduler **sched_list,
> >   				   unsigned int num_sched_list);
> >   
> > +/**
> > + * drm_sched_entity_can_skip_dependency() - Check if a dependency can be skipped.
> > + * @entity: entity the dependency will be waited on
> > + * @fence: fence representing the dependency
> > + *
> > + * Returns true if the dependency can be skipped, false if it can't.
> > + */
> > +static inline bool
> > +drm_sched_entity_can_skip_dependency(struct drm_sched_entity *entity,
> > +				     struct dma_fence *fence)
> > +{
> > +	/*
> > +	 * Fence is a scheduled/finished fence from a job
> > +	 * which belongs to the same entity, we can ignore
> > +	 * fences from ourself
> > +	 */
> > +	return fence->context == entity->fence_context ||
> > +	       fence->context == entity->fence_context + 1;
> > +}  
> 
> I'd put this into sched_internal.h unless we know someone really wants 
> to use it and has a good enough reason.

Nope, no particular external user in mind for this helper, I just
forgot we had sched_internal.h for those.
