Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A90A9606A322
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 12:49:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=SBLZCmvm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2020910F33B;
	Mon,  7 Dec 2026 12:49:15 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4314710F33B
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 12:49:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
 MIME-Version:Date:Message-ID:From:Reply-To;
 bh=6sgqBPqfqsbihuCUZXhzVG648XgtJ3hUO7kgYZWrvmE=; t=1796647748; x=2112007748; 
 b=SBLZCmvm6VS15QoyfKWYnTg+hfASQHXCNzpXUyCO7L+YP8qNftfi1qVTsVFxORX/czvc6EDing4
 AX4VGMzYMweIhqlAj4xhFF2RgL8mgnRezX9yUo75bw4AxVLnYBeHD15X/2ketj+oSeNo/O7J6Kgs9
 Zm3hVkrQPalhIltleFzU2OFmSjx1rY1HjiQaoosusHDjm+PQzqkCHU86RdMBH576fHIrTI96LINRv
 Q3Xxbc6ZcVkRhMal8mc0dSmNPxPMKop/ZkMT52A4uRCcJkCrXYKGQzn9sXPdefSbYTawE/h9ObG0n
 81sN/nQQKLkgBnWx6WQn/zXqxXKpzq6PX2Eg==;
Received: from [81.79.79.1] (helo=[192.168.0.116])
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
 (envelope-from <tvrtko.ursulin@igalia.com>)
 id 1xaY9N-000000032Oo-1orD; Mon, 07 Dec 2026 13:49:01 +0100
Message-ID: <dec331d0-b893-4be8-acdb-a80abf72ba0c@igalia.com>
Date: Mon, 7 Dec 2026 12:49:00 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4] drm/sched: Preserve entity->rq when no schedulers are
 ready
To: Li Sheng <wirsbf@gmail.com>, Philipp Stanner <phasta@kernel.org>,
 Matthew Brost <matthew.brost@intel.com>, Danilo Krummrich <dakr@kernel.org>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <ckoenig.leichtzumerken@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261207112959.1981265-1-wirsbf@gmail.com>
Content-Language: en-GB
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
In-Reply-To: <20261207112959.1981265-1-wirsbf@gmail.com>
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


On 07/12/2026 11:29, Li Sheng wrote:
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
> Keep the existing entity->rq (and entity->sched_list) when
> drm_sched_pick_best() returns NULL, preserving the entity->rq != NULL
> invariant and ensuring that a pending single-scheduler switch via
> drm_sched_entity_modify_sched() can still take effect once the target
> scheduler becomes ready.
> 
> Fixes: 6d602e031103 ("drm/sched: move calling drm_sched_entity_select_rq")
> Fixes: 2df5efb45425 ("drm/sched: Remove redundant entity->rq initialization and checks")
> Cc: stable@vger.kernel.org
> Signed-off-by: Li Sheng <wirsbf@gmail.com>
> ---
> Changes in v4:
> - Simplify drm_sched_entity_select_rq() as suggested by Tvrtko: drop the
>    fallback loop and only update entity->rq and clear entity->sched_list
>    when rq is non-NULL.
> 
> Changes in v3:
> - Guard drm_sched_rq_remove_entity() against a NULL entity->rq and scan
>    all entries in entity->sched_list for a valid fallback.
> 
> Changes in v2:
> - Add Fixes: 6d602e031103 ("drm/sched: move calling
>    drm_sched_entity_select_rq") for older stable trees.
> - Drop the drm_sched_job_init() kernel-doc removal so the fix
>    backports cleanly to stable kernels that still return -ENOENT.
> 
>   drivers/gpu/drm/scheduler/sched_entity.c | 14 ++++++++------
>   1 file changed, 8 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/gpu/drm/scheduler/sched_entity.c b/drivers/gpu/drm/scheduler/sched_entity.c
> index 03e68b410..326f6a4cd 100644
> --- a/drivers/gpu/drm/scheduler/sched_entity.c
> +++ b/drivers/gpu/drm/scheduler/sched_entity.c
> @@ -596,13 +596,15 @@ void drm_sched_entity_select_rq(struct drm_sched_entity *entity)
>   
>   	sched = drm_sched_pick_best(entity->sched_list, entity->num_sched_list);
>   	rq = sched ? sched->sched_rq[entity->rq_priority] : NULL;
> -	if (rq != entity->rq) {
> -		drm_sched_rq_remove_entity(entity->rq, entity);
> -		entity->rq = rq;
> -	}
> +	if (rq) {
> +		if (rq != entity->rq) {
> +			drm_sched_rq_remove_entity(entity->rq, entity);
> +			entity->rq = rq;
> +		}
>   
> -	if (entity->num_sched_list == 1)
> -		entity->sched_list = NULL;
> +		if (entity->num_sched_list == 1)
> +			entity->sched_list = NULL;
> +	}
>   
>   	spin_unlock(&entity->lock);
>   }

I think this is fine.

Reviewed-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>

Sashiko has a complaint but I don't think it is a realistic one. It said 
this:

"""
[Severity: Medium]
Can keeping the existing entity->rq here leave it pointing to a scheduler
that is no longer in entity->sched_list after 
drm_sched_entity_modify_sched()?

drm_sched_entity_modify_sched() replaces entity->sched_list without updating
entity->rq, relying on drm_sched_entity_select_rq() to migrate the entity.
In amdgpu, vcn_v4_0_limit_sched() uses this to restrict AV1 jobs to VCN0 on
dual-instance GPUs.

If entity->rq was on VCN1 and VCN0 has !sched->ready (for example after a
failed ring test or via amdgpu_debugfs_vcn_sched_mask_set()), entity->rq
stays on VCN1 and drm_sched_job_arm() dispatches the AV1 job to VCN1 
hardware
that does not support it, risking GPU hangs or misexecution.

When drm_sched_pick_best() returns NULL and entity->rq->sched is no 
longer in
entity->sched_list, moving entity->rq to
entity->sched_list[0]->sched_rq[entity->rq_priority] (when sched_rq is
non-NULL, matching drm_sched_entity_init()) would preserve both invariants.
"""

AFAIU this would be about an in-progress hang/reset on VCN0 as userspace 
is submitting an AV1 job to the entity which was previously "bound" to 
VCN1. Which then would hang. But as the "limit sched" mechanism appears 
a one way street to me, meaning entity which once used AV1 can never use 
VCN1 again, I think that means entities either use only AV1 or don't use 
AV1 at all. Hence an entity which is about to use AV1 I don't think was 
ever bound to VCN1.

Regards,

Tvrtko

