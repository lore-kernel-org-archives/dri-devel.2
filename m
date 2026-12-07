Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83818606A31F
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 11:11:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=ApOwbdgc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D786610E435;
	Mon,  7 Dec 2026 11:11:44 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 22BAD10E435
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 11:11:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
 MIME-Version:Date:Message-ID:From:Reply-To;
 bh=XSwRTAZQN1P6wFpijyEuIEShNgQcOeHP7JGyr3HYJ98=; t=1796641899; x=2112001899; 
 b=ApOwbdgc1ZeWaGtCYXGu7FgBJCO4b/x2RQ3oYNXcJFT5f1xJsXLds5WP5hz3030pnFMGQZmakx0
 fVaJHd8xfZnR0pusGhd4CHahaXfxUM1UIWCNOVODpMAHtd0m+MWnihBC174vvByaVpRzhrlZvhqU1
 lPdQ0PKx3TNAE4Q2+rNKMksd0pUqd6qQ7D3lQhZor7eCfssHtLib+f4alTz/V/4DuIz93N049+q46
 J0IF29R/TUQ+3skTzNMMp6+SK7Pu8pr2QhIZloMh3StC/har0wIpWXHBUKXrroLY+ZxbcuuTKP3vw
 ZDxGXoGJ2b+vYgn5OJgYeMgGr5YMeWjcdj0g==;
Received: from [81.79.79.1] (helo=[192.168.0.116])
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
 (envelope-from <tvrtko.ursulin@igalia.com>)
 id 1xaWd6-000000030aQ-27RL; Mon, 07 Dec 2026 12:11:36 +0100
Message-ID: <df983268-1e10-41ad-af2e-e80fce8ed2c4@igalia.com>
Date: Mon, 7 Dec 2026 11:11:35 +0000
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
 <e0705ab9-0647-4ce0-aad1-843560a65a12@igalia.com>
 <20261207105353.1950259-1-wirsbf@gmail.com>
Content-Language: en-GB
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
In-Reply-To: <20261207105353.1950259-1-wirsbf@gmail.com>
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
X-Spam-Status: No, score=-11.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 07/12/2026 10:53, Li Sheng wrote:
> On Mon, Dec 07, 2026 at 10:13:01AM +0000, Tvrtko Ursulin wrote:
>> For example what if we simply did this instead of the revert:
>>
>> diff --git a/drivers/gpu/drm/scheduler/sched_entity.c b/drivers/gpu/drm/scheduler/sched_entity.c
>> index fd59844cb989..8bf4a9847b5b 100644
>> --- a/drivers/gpu/drm/scheduler/sched_entity.c
>> +++ b/drivers/gpu/drm/scheduler/sched_entity.c
>> @@ -630,7 +630,7 @@ void drm_sched_entity_select_rq(struct drm_sched_entity *entity)
>>                   sched = drm_sched_pick_best(entity->sched_list,
>>                                               entity->num_sched_list);
>>           rq = sched ? sched->sched_rq[entity->rq_priority] : NULL;
>> -       if (rq != entity->rq) {
>> +       if (rq && rq != entity->rq) {
>>                   drm_sched_rq_remove_entity(entity->rq, entity);
>>                   entity->rq = rq;
>>           }
>>
>> Doesn't that eliminate all the problems with runtime sched.ready games?
> 
> Hi Tvrtko,
> 
> Thanks for the review. That looks much cleaner.
> 
> One small detail: if we skip updating entity->rq when rq is NULL,
> should we also move the num_sched_list == 1 clearing inside the
> if (rq) block?
> 
> 	if (rq) {
> 		if (rq != entity->rq) {
> 			drm_sched_rq_remove_entity(entity->rq, entity);
> 			entity->rq = rq;
> 		}
> 
> 		if (entity->num_sched_list == 1)
> 			entity->sched_list = NULL;
> 	}
> 
> Otherwise, if a driver narrows an entity to a single scheduler via
> drm_sched_entity_modify_sched() (e.g. vcn_v4_0_limit_sched()) while
> that scheduler is temporarily not ready, clearing entity->sched_list
> before the switch succeeds would leave entity->rq stuck on the old
> scheduler permanently.
> 
> If this looks good to you, I'll send an updated patch with this
> change.

Yes, good point about the num_sched_list == 1. I missed that in the diff 
I pasted because I currently have a branch checked out where that 
special casing is gone (see "drm/sched: Remove the single scheduler 
special case" on dri-devel).

If you send that updated patch I think that will work.

Regards,

Tvrtko

