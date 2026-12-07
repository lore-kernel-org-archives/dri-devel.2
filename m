Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0AC2606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 10:13:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=AQ2It/w6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 35BB910E4BD;
	Mon,  7 Dec 2026 10:13:11 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 853FD10E4BD
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 10:13:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
 MIME-Version:Date:Message-ID:From:Reply-To;
 bh=e0ooANEeTdgOmey8SQGvXuTLgyIX9eeRlqj6NSKeDsI=; t=1796638385; x=2111998385; 
 b=AQ2It/w6vJe4DYS+NXlPIXGX7nwVVyYqm8CVIRy6Vp2vzw22lBvADh9YmZqPLLKC7q+CVG1wKa6
 BPNxAQba2FCWXt3/cZlXD18N2wFwPcOUWfNY1Y6hBjDbV/zWUqebGRdvSTsd8lkV/eBFLZcaBsWho
 uX2RxqHuUbqA5SlZqxdK/g8ha9iT7Z2x3TuoNoZHOmonn1qWhHSHvyQCGwzi4DPonZjxa8djkqhLX
 Q5d22cG1qnxGlFDHftaVRu/Av/Oy3iSGWSrwkucwGj0qwPvyDyiK4sA9RwAbLCGvv18KaKMDtiJlD
 EtY/sDPdc+GdLRL9dJoWB3YygtrzKx8Fag1Q==;
Received: from [81.79.79.1] (helo=[192.168.0.116])
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
 (envelope-from <tvrtko.ursulin@igalia.com>)
 id 1xaViQ-00000002z8N-2VVj; Mon, 07 Dec 2026 11:13:02 +0100
Message-ID: <e0705ab9-0647-4ce0-aad1-843560a65a12@igalia.com>
Date: Mon, 7 Dec 2026 10:13:01 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/sched: Preserve entity->rq when no schedulers are
 ready
To: Li Sheng <wirsbf@gmail.com>, dri-devel@lists.freedesktop.org
Cc: Philipp Stanner <phasta@kernel.org>,
 Matthew Brost <matthew.brost@intel.com>, Danilo Krummrich <dakr@kernel.org>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <ckoenig.leichtzumerken@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-kernel@vger.kernel.org
References: <20261206112958.929358-1-wirsbf@gmail.com>
Content-Language: en-GB
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
In-Reply-To: <20261206112958.929358-1-wirsbf@gmail.com>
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 06/12/2026 11:29, Li Sheng wrote:
> Commit 6d602e031103 ("drm/sched: move calling
> drm_sched_entity_select_rq") moved drm_sched_entity_select_rq() into
> drm_sched_job_arm() immediately before dereferencing entity->rq->sched.
> Later, commit 2df5efb45425 ("drm/sched: Remove redundant entity->rq
> initialization and checks") also removed the !entity->rq checks from
> drm_sched_entity_kill(), drm_sched_entity_flush(), and
> drm_sched_job_init() under the assumption that entity->rq can never be
> NULL once an entity is initialized.
> 
> However, when drm_sched_entity_select_rq() is called and all
> schedulers in entity->sched_list have !sched->ready (for example when
> amdgpu marks rings not ready during reset or teardown),
> drm_sched_pick_best() returns NULL and drm_sched_entity_select_rq()
> overwrites entity->rq with NULL. Immediately afterwards,
> drm_sched_job_arm() dereferences entity->rq->sched unconditionally, and
> drm_sched_entity_push_job(), drm_sched_entity_kill(),
> drm_sched_entity_flush(), and drm_sched_entity_wakeup() likewise assume
> entity->rq is non-NULL.
> 
> When drm_sched_pick_best() returns NULL, preserve the existing
> entity->rq if entity->rq->sched is still in entity->sched_list.
> Otherwise (for example after drm_sched_entity_modify_sched() replaces
> entity->sched_list to restrict jobs to a subset of engines), fall back
> to entity->sched_list[0]->sched_rq[entity->rq_priority] when sched_rq
> is non-NULL, matching drm_sched_entity_init().
> 
> Fixes: 6d602e031103 ("drm/sched: move calling drm_sched_entity_select_rq")
> Fixes: 2df5efb45425 ("drm/sched: Remove redundant entity->rq initialization and checks")
> Cc: stable@vger.kernel.org
> Signed-off-by: Li Sheng <wirsbf@gmail.com>
> ---
> Changes in v2:
> - Handle the case where entity->rq->sched is no longer in
>    entity->sched_list after drm_sched_entity_modify_sched() by falling
>    back to entity->sched_list[0]->sched_rq[entity->rq_priority].
> - Add Fixes: 6d602e031103 ("drm/sched: move calling
>    drm_sched_entity_select_rq") for older stable trees.
> - Drop the drm_sched_job_init() kernel-doc removal so the fix
>    backports cleanly to stable kernels that still return -ENOENT.
> 
>   drivers/gpu/drm/scheduler/sched_entity.c | 31 +++++++++++++++++++-----
>   1 file changed, 25 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/gpu/drm/scheduler/sched_entity.c b/drivers/gpu/drm/scheduler/sched_entity.c
> index 03e68b410..de9e1e75f 100644
> --- a/drivers/gpu/drm/scheduler/sched_entity.c
> +++ b/drivers/gpu/drm/scheduler/sched_entity.c
> @@ -595,14 +595,33 @@ void drm_sched_entity_select_rq(struct drm_sched_entity *entity)
>   	}
>   
>   	sched = drm_sched_pick_best(entity->sched_list, entity->num_sched_list);
> -	rq = sched ? sched->sched_rq[entity->rq_priority] : NULL;
> -	if (rq != entity->rq) {
> -		drm_sched_rq_remove_entity(entity->rq, entity);
> -		entity->rq = rq;
> +	if (!sched) {
> +		bool in_list = false;
> +		unsigned int i;
> +
> +		for (i = 0; i < entity->num_sched_list; ++i) {
> +			if (entity->rq &&

The logic is a bit difficult to follow, like why is entity->rq check in 
the loop?

But with a cleaned up implementation I think I like the general idea. 
Basically, if we cannot change the run-queue from to a valid one, don't.

The only net effect is a temporary submit to the old run-queue, if the 
driver has the racing potential (and only amdgpu does).

For example what if we simply did this instead of the revert:

diff --git a/drivers/gpu/drm/scheduler/sched_entity.c 
b/drivers/gpu/drm/scheduler/sched_entity.c
index fd59844cb989..8bf4a9847b5b 100644
--- a/drivers/gpu/drm/scheduler/sched_entity.c
+++ b/drivers/gpu/drm/scheduler/sched_entity.c
@@ -630,7 +630,7 @@ void drm_sched_entity_select_rq(struct 
drm_sched_entity *entity)
                 sched = drm_sched_pick_best(entity->sched_list,
                                             entity->num_sched_list);
         rq = sched ? sched->sched_rq[entity->rq_priority] : NULL;
-       if (rq != entity->rq) {
+       if (rq && rq != entity->rq) {
                 drm_sched_rq_remove_entity(entity->rq, entity);
                 entity->rq = rq;
         }

Doesn't that eliminate all the problems with runtime sched.ready games?

Sure it can end submitting a job to an unready scheduler, but it is a 
transient. And lets say we revert 2df5efb45425 *and* add an additional 
guard in drm_sched_entity_push_job() what do we do then? Drop the job 
silently?

Tvrtko

> +			    entity->sched_list[i] == entity->rq->sched) {
> +				in_list = true;
> +				break;
> +			}
> +		}
> +
> +		if (!in_list && entity->num_sched_list &&
> +		    entity->sched_list[0] && entity->sched_list[0]->sched_rq)
> +			sched = entity->sched_list[0];
>   	}
>   
> -	if (entity->num_sched_list == 1)
> -		entity->sched_list = NULL;
> +	if (sched) {
> +		rq = sched->sched_rq[entity->rq_priority];
> +		if (rq != entity->rq) {
> +			drm_sched_rq_remove_entity(entity->rq, entity);
> +			entity->rq = rq;
> +		}
> +
> +		if (entity->num_sched_list == 1)
> +			entity->sched_list = NULL;
> +	}
>   
>   	spin_unlock(&entity->lock);
>   }

