Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2E2B606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 12:17:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ursulin.net header.i=@ursulin.net header.a=rsa-sha256 header.s=google header.b=QxXs/oMa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4476410F2AD;
	Mon,  7 Dec 2026 12:17:14 +0000 (UTC)
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com
 [209.85.221.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1357B10F2AD
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 12:17:08 +0000 (UTC)
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-490c3ae81d3so1912878f8f.2
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 04:17:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ursulin.net; s=google; t=1796645826; x=1797250626; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=kq3wH7Qs0/JRAFV8Gt5QVGYLHcgq/85NXE/cUALl1aA=;
 b=QxXs/oMaouuHA+wt8ukk6CQ1pFwgpu3KxEMHR3IrrZswN7YS8NcY3cp5+FTwafa1/R
 DG8axVNSu8GxaPLe2SUNwBjQtv+CdLMlYDfe082C+ZrpLCXbwlr+zvPUP1axOtvutgt5
 +4LbbEym4lmVJH9OCDOye6PRw2XGh8mPny7L9RAvIQobACutN0nd66DGG304mg39l+CK
 826Y8VtQ2CtegqUoaAGdk2Sw2voDvLDd4L+Zd/F5/F6pq+MaPeAAlgFn7ic6NxTxUYGD
 lI9iJ6TjSjoq2vAkd9r/HvQlOnrf5weuvI8Di260hnyaiXeUcTl4T3iA2R6eMBhonu0p
 kFVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796645826; x=1797250626;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kq3wH7Qs0/JRAFV8Gt5QVGYLHcgq/85NXE/cUALl1aA=;
 b=k8ijSrFmz5VfHpBC+NLnlF9EiwbI/gyM7Z513rLTyX+q3YIBuyy6KHmsuMJjfxqX1J
 jeUEiQuasM1gTVCoQBgvZ7QZqqwmocoKlggT/zbd4jYHjcmMVZQGaX9SvQ7jG1sh1arf
 jv5Zo4H1q4UD+NDpUyVTDZ8IvwEBOJ5H3u0FpPgxgtpXT5FQpNLMcmQvirXsidAdUvKc
 Bj13HNvsp4mna/+Yj5yj9CaHX96BChhyCB/RgRXRRBQnsQ3IKpsThIPkUhDfrpNM9DIf
 AtMxS68xiliAq7D/VqIt+kjkkKTrSZ889wvSYZNe9/qckDqFNnSUNVSRHWmhfEpPco8C
 yh2Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFbhatjYu458/Lbirv2UFjCisNY3SdQgpQ2VBl8cE4EpfhsRC9e3AOoZJzi0B3uB79tZnVlWdTig3s=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEk+fUPCf4TK46XlmrhQNwT3csKE5moyl0z+aXPCAAIZkwkj87h
 TjNoHdW97Pgjx3d3BUdwo60JVySfX3jlHe3n8EW97U9vetwWdJ3/G4mGj4MJ3JyZdpQ=
X-Gm-Gg: AZFdTZdKYoPODb/BkbkEk3mp9otPZ/G7Abf0QiI7wsidMnIpbr/D/2igD2JDWNcSkLQ
 XQWJJWkVI3F8lRCMtQ5c61bZcZMtUSWt/eRPEQ4Jmz53WRcX6P3X5Tnf1sOr57i4AlxBXGr0Vxc
 PeRmv91ctXkry4C0fJpW3fXfxR5TGUKBB0JOQN0YLnsmJphFbPKLAJ3kWUbOcOcrtff31mn+2AY
 iolkPULAN7O7yTWhoR+MQPQz6Jz3THSi9z+VYZVMSbsfIQu3ptc6Bbs6MU7H19MHIr2vUtqnXcw
 JBuD6Z46kdV+xyLg1SprbDNMvHer/xGeXE4Qeq7gMEzruaIhAzhVh4Tazy807pSiuI5m42z/13r
 1Cys6/G6Zyh7lKnMFqVwJcEHWIh0j/nhCxKUVsws/9EDyx3R9o25twGVtsyvCrP96fYO6DA912Q
 wvD1Mxoem2w3rW2yvLfA9EMk8Omt3smpMKe4JopaEg/GcV8pyAjowO7p0ywOT3Easx3U8gIdtMz
 Vdw26Xyhq7/FNDIF4ejmoPTkcRrM940epZySGQVdGXQYs7PwY8eT6KqmPqIQukG6whaHSofWsGA
 JnSuHn2DoSF1O5VSH2i9dr51MAbBd2P3C0hh3MzXE3tM
X-Received: by 2002:a05:6000:2c13:b0:494:bf39:21a5 with SMTP id
 ffacd0b85a97d-4d1e8611ea0mr19229807f8f.10.1796645826108; 
 Mon, 07 Dec 2026 04:17:06 -0800 (PST)
Received: from [192.168.0.116] ([81.79.79.1]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1723b8ab8sm23467347f8f.20.2026.12.07.04.17.05
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 07 Dec 2026 04:17:05 -0800 (PST)
Message-ID: <ebdef45c-63d6-4666-b53c-429eabd12ba8@ursulin.net>
Date: Mon, 7 Dec 2026 12:17:04 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm: fix drm_master_check_perm bypass
To: Chia-I Wu <olvaffe@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Emil Velikov <emil.l.velikov@gmail.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>, dri-devel@lists.freedesktop.org
References: <20261203-drm-master-v1-1-26b472a3607a@gmail.com>
 <2e4903c3-ad6b-4ff7-8019-0d6f84740d10@ursulin.net>
 <CAPaKu7T_ZNexAkt+9QgqgMZ_6S-1sGyeSH6_rE-CfK7zYFQ7Gg@mail.gmail.com>
Content-Language: en-GB
From: Tvrtko Ursulin <tursulin@ursulin.net>
In-Reply-To: <CAPaKu7T_ZNexAkt+9QgqgMZ_6S-1sGyeSH6_rE-CfK7zYFQ7Gg@mail.gmail.com>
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 04/12/2026 19:31, Chia-I Wu wrote:
> On Fri, Dec 4, 2026 at 7:22 AM Tvrtko Ursulin <tursulin@ursulin.net> wrote:
>>
>>
>> On 03/12/2026 18:40, Chia-I Wu wrote:
>>> When an unprivileged client races with a privileged orchestrator as
>>> shown:
>>>
>>>     unprivileged client (A)            privileged orchestrator (B)
>>>     -----------------------            ---------------------------
>>>     any ioctl:
>>>       drm_file_update_pid()
>>>         filp->pid = A
>>>                                        DRM_IOCTL_SET_MASTER:
>>>                                          drm_file_update_pid()
>>>                                            filp->pid = B
>>>                                            synchronize_rcu() <-- sleeps
>>>     any ioctl:
>>>       drm_file_update_pid()
>>>         filp->pid = A
>>>                                          drm_setmaster_ioctl()
>>>                                            drm_set_master()
>>>                                              was_master = true
>>>
>>> the client permanently gains the ability to set/drop master because
>>> drm_master_check_perm returns 0.
>>
>> Tricky, it took me a while to make sense of the sequence. So the key is
>> update_pid runs before was_master is set, and therefore file->pid can
>> get overwritten by the unprivileged client.
>>
>> What I don't understand whether this is a realistic use case which can
>> happen somewhere, or a theoretical race? B is privileged, it has the drm
>> fd open already, but is not the master? What is it then and why it is
>> obtaining master again? It has shared the fd with unprivileged client
>> *before* it decided to become master again?
> B is typically systemd-logind. It opens the primary node for each
> compositor, and sets/drops masters on behalf of the compositors as the
> user VT switches.
> 
> Assume an active graphical session in VT1 (current drm master) and a
> background text session in VT2. Any unprivileged process of the same
> user can ask logind to take over the text session, open the primary
> node (not drm master), and issue ioctls in a loop. As soon as the user
> switches to VT2, the race happens almost 100% of the time.

Is client A VT1 or VT2 in this flow? If it is A then was_master == true 
so cannot be. Does the race require more than one struct file? Or in 
other words, are multiple struct files how systemd-logind works? Ie. 
doesn't share the same primary node fd with all compositors, but has 
separate ones?

But in any case, as I obviously don't know well enough how modern 
systemd-logind does all it's fd sharing and master hand-off business, I 
think what would be good to expand the description from the commit 
message. Well both expand and reword from the generic orchestrator 
wording to concrete components and concrete sequence of actions, with 
interim states, which lead to the race. Then it would be easier to 
understand impact and also easier to review.

>>> Replace was_master with master_pid and update drm_master_check_perm to
>>> check only master_pid instead of was_master+pid. drm_file_update_pid can
>>> no longer affect drm_master_check_perm.
>>>
>>> drm_file_update_pid used to check was_master without master_mutex. Now
>>> that the check is unnecessary, remove it to get rid of the data race.
>>> This has a (positive) side effect: /sys/kernel/debug/dri/0/clients
>>> always shows the latest pids even for clients that can become masters.
>>
>> This I think is fine, I don't think anyone would depend on "sticky"
>> master pid. Even better as you say for some use cases.
>>
>>>
>>> Fixes: 1c7a387ffef8 ("drm: Update file owner during use")
>>> Assisted-by: LLM
>>> Signed-off-by: Chia-I Wu <olvaffe@gmail.com>
>>> ---
>>>    drivers/gpu/drm/drm_auth.c |  7 ++++---
>>>    drivers/gpu/drm/drm_file.c |  9 +--------
>>>    include/drm/drm_file.h     | 22 +++++++++++-----------
>>>    3 files changed, 16 insertions(+), 22 deletions(-)
>>>
>>> diff --git a/drivers/gpu/drm/drm_auth.c b/drivers/gpu/drm/drm_auth.c
>>> index e5013b870ba06..9fa30b3ff52a4 100644
>>> --- a/drivers/gpu/drm/drm_auth.c
>>> +++ b/drivers/gpu/drm/drm_auth.c
>>> @@ -156,7 +156,8 @@ static void drm_set_master(struct drm_device *dev, struct drm_file *fpriv,
>>>        if (dev->driver->master_set)
>>>                dev->driver->master_set(dev, fpriv, new_master);
>>>
>>> -     fpriv->was_master = true;
>>> +     if (!fpriv->master_pid)
>>> +             fpriv->master_pid = get_pid(task_tgid(current));
>>>    }
>>>
>>>    static int drm_new_set_master(struct drm_device *dev, struct drm_file *fpriv)
>>> @@ -232,8 +233,8 @@ static int drm_new_set_master(struct drm_device *dev, struct drm_file *fpriv)
>>>    static int
>>>    drm_master_check_perm(struct drm_device *dev, struct drm_file *file_priv)
>>>    {
>>> -     if (file_priv->was_master &&
>>> -         rcu_access_pointer(file_priv->pid) == task_tgid(current))
>>> +     if (file_priv->master_pid &&
>>> +         file_priv->master_pid == task_tgid(current))
>>
>> The non-null check could possibly be removed. If master_pid is NULL the
>> condition can never be true because task_tgid(current) is never NULL.
> I can send v2 to drop the NULL check if you want.

Probably yes, just to avoid someone wondering in the future why an 
always true check is there. Would it be worth adding a short comment 
once it's removed? Along the lines of "either is current master or there 
is no current master".

Regards,

Tvrtko

>> On the overall I think the patch works. Just that as I said above, I
>> cannot figure yet out if the race is real ie. how does one get into the
>> situation that it may become real.
>>
>> Regards,
>>
>> Tvrtko
>>
>>>                return 0;
>>>
>>>        if (!capable(CAP_SYS_ADMIN))
>>> diff --git a/drivers/gpu/drm/drm_file.c b/drivers/gpu/drm/drm_file.c
>>> index ec820686b3021..8e1db4f779926 100644
>>> --- a/drivers/gpu/drm/drm_file.c
>>> +++ b/drivers/gpu/drm/drm_file.c
>>> @@ -271,6 +271,7 @@ void drm_file_free(struct drm_file *file)
>>>        WARN_ON(!list_empty(&file->event_list));
>>>
>>>        put_pid(rcu_access_pointer(file->pid));
>>> +     put_pid(file->master_pid);
>>>
>>>        mutex_destroy(&file->client_name_lock);
>>>        kfree(file->client_name);
>>> @@ -454,14 +455,6 @@ void drm_file_update_pid(struct drm_file *filp)
>>>        struct drm_device *dev;
>>>        struct pid *pid, *old;
>>>
>>> -     /*
>>> -      * Master nodes need to keep the original ownership in order for
>>> -      * drm_master_check_perm to keep working correctly. (See comment in
>>> -      * drm_auth.c.)
>>> -      */
>>> -     if (filp->was_master)
>>> -             return;
>>> -
>>>        pid = task_tgid(current);
>>>
>>>        /*
>>> diff --git a/include/drm/drm_file.h b/include/drm/drm_file.h
>>> index 6ee70ad65e1fd..a3379c98fb91a 100644
>>> --- a/include/drm/drm_file.h
>>> +++ b/include/drm/drm_file.h
>>> @@ -214,17 +214,6 @@ struct drm_file {
>>>         */
>>>        bool plane_color_pipeline;
>>>
>>> -     /**
>>> -      * @was_master:
>>> -      *
>>> -      * This client has or had, master capability. Protected by struct
>>> -      * &drm_device.master_mutex.
>>> -      *
>>> -      * This is used to ensure that CAP_SYS_ADMIN is not enforced, if the
>>> -      * client is or was master in the past.
>>> -      */
>>> -     bool was_master;
>>> -
>>>        /**
>>>         * @is_master:
>>>         *
>>> @@ -276,6 +265,17 @@ struct drm_file {
>>>        /** @master_lookup_lock: Serializes @master. */
>>>        spinlock_t master_lookup_lock;
>>>
>>> +     /**
>>> +      * @master_pid:
>>> +      *
>>> +      * Process that first acquired master capability on this file, or
>>> +      * NULL. Protected by struct &drm_device.master_mutex.
>>> +      *
>>> +      * This is to allow the same process to drop or re-acquire master
>>> +      * capability even without CAP_SYS_ADMIN.
>>> +      */
>>> +     struct pid *master_pid;
>>> +
>>>        /**
>>>         * @pid: Process that is using this file.
>>>         *
>>>
>>> ---
>>> base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
>>> change-id: 20261203-drm-master-52b01685dfd7
>>>
>>> Best regards,
>>> --
>>> Chia-I Wu <olvaffe@gmail.com>
>>>
>>

