Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1A48606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 15:43:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=Weam8Z7y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EEA7410ED54;
	Thu, 10 Dec 2026 15:43:09 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6518810ED54;
 Thu, 10 Dec 2026 15:43:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
 MIME-Version:Date:Message-ID:From:Reply-To;
 bh=CoYE0tVxIB2LvroHfeUE7EoU//sD2DQ8l+tIk8xqJt8=; t=1796917384; x=2112277384; 
 b=Weam8Z7yH78tPd6rYcpiV2TSTAkFFj4SxFo/PjIKy3lBPLdk39xT336WXABmnHUCoyCR05auMAd
 LjZm10atbbB4ZLZTCSlQeJZz9EX+/jAGSxuRtssRY1qG1CIYz5K0UU14/cREjj3UB7O0YjqgjgQMB
 /JmkXaOoOZQxwlnWYLEI0iyHddXeP4leQx+1v6dndAPAlExG2p8HRSOAhWjybRvSfluStD/GeaqaZ
 0Wo5JV9CTMyJcUsMud4Tj2cvVa/XNCfJWYlIdOqf9SxktnloH0cF0ZMc7YpwdZ0Y494O+E1o12BnY
 eL7Ut6EyKJWp/OhsF/ijpj6u6qNW5wV+a57A==;
Received: from [81.79.79.1] (helo=[192.168.0.116])
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
 (envelope-from <tvrtko.ursulin@igalia.com>)
 id 1xbgIQ-00000004Tgw-13ar; Thu, 10 Dec 2026 16:43:02 +0100
Message-ID: <0420c48b-ae45-497e-96d0-7f51b004559e@igalia.com>
Date: Thu, 10 Dec 2026 15:43:01 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/msm: Check drm_sched_entity_init() return value
To: rob.clark@oss.qualcomm.com
Cc: dri-devel@lists.freedesktop.org, kernel-dev@igalia.com,
 Dmitry Baryshkov <lumag@kernel.org>, linux-arm-msm@vger.kernel.org,
 freedreno@lists.freedesktop.org, stable@vger.kernel.org
References: <20261203143807.7404-1-tvrtko.ursulin@igalia.com>
 <c7791206-5bc0-469d-802f-377c4721be8b@igalia.com>
 <CACSVV02YGRzEEnvz7Njp8gp8cAeCVHS+hLWUs9cnFXbK9TkvHw@mail.gmail.com>
Content-Language: en-GB
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
In-Reply-To: <CACSVV02YGRzEEnvz7Njp8gp8cAeCVHS+hLWUs9cnFXbK9TkvHw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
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


On 09/12/2026 14:04, Rob Clark wrote:
> On Wed, Dec 9, 2026 at 1:34 AM Tvrtko Ursulin <tvrtko.ursulin@igalia.com> wrote:
>>
>>
>> Gentle reminder if anyone on the msm side would be able to give this fix
>> a smoke test and r-b.
>>
>> Thanks,
>>
>> Tvrtko
>>
>> On 03/12/2026 14:38, Tvrtko Ursulin wrote:
>>> Check drm_sched_entity_init() return value since ever since commit
>>> fd177135f0e6 ("drm/sched: Account entity GPU time")
>>> drm_sched_entity_init() can fail with -ENOMEM regardless of the sanity of
>>> the input parameters.
>>>
>>> Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
>>> Fixes: fd177135f0e6 ("drm/sched: Account entity GPU time")
>>> Cc: Rob Clark <robin.clark@oss.qualcomm.com>
>>> Cc: Dmitry Baryshkov <lumag@kernel.org>
>>> Cc: linux-arm-msm@vger.kernel.org
>>> Cc: freedreno@lists.freedesktop.org
>>> Cc: <stable@vger.kernel.org> # v7.2+
> 
> Reviewed-by: Rob Clark <rob.clark@oss.qualcomm.com>

Thanks a lot, pushed to drm-misc-fixes!

Regards,

Tvrtko

>>> ---
>>> Compile tested only.
>>> ---
>>>    drivers/gpu/drm/msm/msm_submitqueue.c | 9 +++++++--
>>>    1 file changed, 7 insertions(+), 2 deletions(-)
>>>
>>> diff --git a/drivers/gpu/drm/msm/msm_submitqueue.c b/drivers/gpu/drm/msm/msm_submitqueue.c
>>> index 8d550d281704..16852cf0c081 100644
>>> --- a/drivers/gpu/drm/msm/msm_submitqueue.c
>>> +++ b/drivers/gpu/drm/msm/msm_submitqueue.c
>>> @@ -227,8 +227,13 @@ int msm_submitqueue_create(struct drm_device *drm, struct msm_context *ctx,
>>>
>>>                queue->entity = &queue->_vm_bind_entity[0];
>>>
>>> -             drm_sched_entity_init(queue->entity, DRM_SCHED_PRIORITY_KERNEL,
>>> -                                   &sched, 1, NULL);
>>> +             ret = drm_sched_entity_init(queue->entity,
>>> +                                         DRM_SCHED_PRIORITY_KERNEL,
>>> +                                         &sched, 1, NULL);
>>> +             if (ret) {
>>> +                     kfree(queue);
>>> +                     return ret;
>>> +             }
>>>        } else {
>>>                queue->ring_nr = ring_nr;
>>>
>>

