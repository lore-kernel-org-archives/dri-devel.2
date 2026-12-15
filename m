Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27509606A322
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 10:15:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ursulin.net header.i=@ursulin.net header.a=rsa-sha256 header.s=google header.b=Cm9vBq+W
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 90C3710FD32;
	Tue, 15 Dec 2026 10:14:59 +0000 (UTC)
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com
 [209.85.221.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 17DBD10FD32
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 10:14:53 +0000 (UTC)
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-490c3ae81d3so374946f8f.2
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 02:14:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ursulin.net; s=google; t=1797329691; x=1797934491; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=TWJg01jz5XymyImMcEsttVU5KmTZH7jOMpMD/HiJAyI=;
 b=Cm9vBq+WdtX0yRlINaSQhiguJQErmf/MH9GJ6+TWEpt3ZXOx2LIxE9Rj2wxbQsyMaQ
 hDl6QEQWf7fPELjkgOmWDr2bfwdFzbYeKW6CwZQIccJfayawzpfhDuWa0WqdrTjaTFKl
 AHp/NROzMi5GsOJ7rLFGHszDwF+EYlbzpepsL+WNkyW96icg4PObh8JJJ7ulPj2X3Gd9
 AVu5X8RqJnf8lSSA7Ptj5TdeDOWWXPPR6EDEFbiCS2YRlMt7MWd0b/VEu4Ob99Uga13l
 ukZafuH2hqfs3Ez0wyhNlsOPCXzINJW0Vup4lepc86iHzjQD2nMd2xmF/A8zIWBp/5Bu
 5tFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797329691; x=1797934491;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TWJg01jz5XymyImMcEsttVU5KmTZH7jOMpMD/HiJAyI=;
 b=MpPv3rt+cSyxbr4nQ0PKRvN823OHfQDNHKgAzgLmksdhh+drc0LBV26znmibp2qhiq
 6Ubkmo6M/Xw6TZs1gNqXxwQgz0l287iwuABLJyTzkRObFjvxz7FTXPb9Di6P0URPlj3W
 hb6Tsgj4hcvNo298P2pofROul33S6rPNiiWffdDbWcZlcjZFSrALpLEcGzcfGTBpiI2u
 lJKm6ZqnzRcArOqIa/nEigu7ERDLX7aBMHbQRvJHbfddgRAj6K+9VCWOJvGb/JuCIfOU
 5iM5azyo7mzLh93+G2vbrD4WgR1TBRs6Zrh+uoxrD0s12UMar4a2D/1TOui1HBOj4R9w
 jtfg==
X-Forwarded-Encrypted: i=1;
 AL+hErHehGLVW0BbCeSNsij++nl2y4L45JTCGrGDB9IdSNErm1dT0QljXna/eMmESXtEtXcCJRggToZ2zUI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHJNGkH9+laLlez1jzXDZjH1givEkZ8GeerITmJV7Ql9nKMEHBJ
 c/egyQONevUjSJ3YF1WLacs3fjDaZbRN/HcjLdTLeUtKcTsDA3yFaGgGMRqo11LlREY=
X-Gm-Gg: AZFdTZdK6BukUzG1SGVeR+2wyFKY7mkEA/opvdbAaiad4KVIlylCkbsi0w09SieJAoB
 rMMMEzPhqlVe9HN65sVKhT0EuAyN12mr6rwr5sdqdK4nQFfeHa/fTNLR/ZQKEPb1q3u/JGj41OU
 GR2kkBHIX7C06Lbt62oFtv9GaXQnNHf/H5LlHF8znhf+vsuJiy8QQp+itCi5whugvncx11zHCdq
 V/89xgAPj0h0czVquhfAnipSfgiFAVUrj0cwEMjDP6U6Y5RBjpXWOXVgLi+/k/jpNsAM3PjsITs
 R3QLfPQS8EWTIfWp/tNlI3n/LJL19Gm+QE8cmuwBdiJwoW+ceIM9bKSrBKDJN+++KJlNWdJHbf3
 JXnCgbwL0cfPX44ksBictz96czlKRyAy6F4Vhl5yhujOHNo7Z6wx46Ymnjscg4r+2laT5E/1E1B
 o1Nf59BoA0luI9tYjJ9u/9prqaLDIu5+2mpSGrsmbDhsoiVzkmOhgg102EbqiQ4kmmXJTbuRJm2
 9G2RyJA+/zky0PgHkkkLcAwOdCbtnC5P4IIdriYw8mQ7aUPSgXwuL2yT6hlzOXjSxfhwnMNO5h8
 eeoWH3wQcUQyRSvFLMEQTc0GHvhPJ8kFrK8TN8hvKQqYftyA2CnODAJwgI04bX0G+tM=
X-Received: by 2002:a05:6000:481a:b0:48e:6f76:de9d with SMTP id
 ffacd0b85a97d-4e925402862mr2882701f8f.46.1797329691144; 
 Tue, 15 Dec 2026 02:14:51 -0800 (PST)
Received: from [192.168.0.116] ([81.79.79.1]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e95ae5fbabsm2673152f8f.1.2026.12.15.02.14.50
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 02:14:50 -0800 (PST)
Message-ID: <c8f44ce8-77ed-43c2-9813-acff8a66c8b8@ursulin.net>
Date: Tue, 15 Dec 2026 10:14:50 +0000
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
 <ebdef45c-63d6-4666-b53c-429eabd12ba8@ursulin.net>
 <CAPaKu7QYwxKZW+rt+fg+zacdDUKTHCqB5DPgABrwrCF=m5tTvA@mail.gmail.com>
Content-Language: en-GB
From: Tvrtko Ursulin <tursulin@ursulin.net>
In-Reply-To: <CAPaKu7QYwxKZW+rt+fg+zacdDUKTHCqB5DPgABrwrCF=m5tTvA@mail.gmail.com>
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


On 07/12/2026 19:07, Chia-I Wu wrote:
> On Mon, Dec 7, 2026 at 4:17 AM Tvrtko Ursulin <tursulin@ursulin.net> wrote:
>>
>>
>> On 04/12/2026 19:31, Chia-I Wu wrote:
>>> On Fri, Dec 4, 2026 at 7:22 AM Tvrtko Ursulin <tursulin@ursulin.net> wrote:
>>>>
>>>>
>>>> On 03/12/2026 18:40, Chia-I Wu wrote:
>>>>> When an unprivileged client races with a privileged orchestrator as
>>>>> shown:
>>>>>
>>>>>      unprivileged client (A)            privileged orchestrator (B)
>>>>>      -----------------------            ---------------------------
>>>>>      any ioctl:
>>>>>        drm_file_update_pid()
>>>>>          filp->pid = A
>>>>>                                         DRM_IOCTL_SET_MASTER:
>>>>>                                           drm_file_update_pid()
>>>>>                                             filp->pid = B
>>>>>                                             synchronize_rcu() <-- sleeps
>>>>>      any ioctl:
>>>>>        drm_file_update_pid()
>>>>>          filp->pid = A
>>>>>                                           drm_setmaster_ioctl()
>>>>>                                             drm_set_master()
>>>>>                                               was_master = true
>>>>>
>>>>> the client permanently gains the ability to set/drop master because
>>>>> drm_master_check_perm returns 0.
>>>>
>>>> Tricky, it took me a while to make sense of the sequence. So the key is
>>>> update_pid runs before was_master is set, and therefore file->pid can
>>>> get overwritten by the unprivileged client.
>>>>
>>>> What I don't understand whether this is a realistic use case which can
>>>> happen somewhere, or a theoretical race? B is privileged, it has the drm
>>>> fd open already, but is not the master? What is it then and why it is
>>>> obtaining master again? It has shared the fd with unprivileged client
>>>> *before* it decided to become master again?
>>> B is typically systemd-logind. It opens the primary node for each
>>> compositor, and sets/drops masters on behalf of the compositors as the
>>> user VT switches.
>>>
>>> Assume an active graphical session in VT1 (current drm master) and a
>>> background text session in VT2. Any unprivileged process of the same
>>> user can ask logind to take over the text session, open the primary
>>> node (not drm master), and issue ioctls in a loop. As soon as the user
>>> switches to VT2, the race happens almost 100% of the time.
>>
>> Is client A VT1 or VT2 in this flow? If it is A then was_master == true
>> so cannot be. Does the race require more than one struct file? Or in
>> other words, are multiple struct files how systemd-logind works? Ie.
>> doesn't share the same primary node fd with all compositors, but has
>> separate ones?
> They are separate drm_files.
> 
> For example, userspace with systemd-logind can have this setup:
> 
>   vt1: active, xdg session c01, graphical, drm_file is current master
>   vt2: inactive, xdg session c02, pure text, no drm_file
> 
> The unprivileged client can make TakeControl + TakeDevice dbus calls
> to systemd-logind to open the primary node for c02 from vt1 or over
> ssh. The new drm_file will have was_master==false. The client can
> easily trigger the race from there.

Thank you, with the above paragraph somehow masssaged into the commit 
message:

Reviewed-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>

We can ping maintainers to merge to drm-misc-fixes when you post it. I 
don't like merging patches I reviewed. :)

Regards,

Tvrtko

> 
> I can add the above to the commit message. Here is an AI-generated
> repro: https://gitlab.freedesktop.org/olv/kernel/-/snippets/8088
> 
>>
>> But in any case, as I obviously don't know well enough how modern
>> systemd-logind does all it's fd sharing and master hand-off business, I
>> think what would be good to expand the description from the commit
>> message. Well both expand and reword from the generic orchestrator
>> wording to concrete components and concrete sequence of actions, with
>> interim states, which lead to the race. Then it would be easier to
>> understand impact and also easier to review.
>>
>>>>> Replace was_master with master_pid and update drm_master_check_perm to
>>>>> check only master_pid instead of was_master+pid. drm_file_update_pid can
>>>>> no longer affect drm_master_check_perm.
>>>>>
>>>>> drm_file_update_pid used to check was_master without master_mutex. Now
>>>>> that the check is unnecessary, remove it to get rid of the data race.
>>>>> This has a (positive) side effect: /sys/kernel/debug/dri/0/clients
>>>>> always shows the latest pids even for clients that can become masters.
>>>>
>>>> This I think is fine, I don't think anyone would depend on "sticky"
>>>> master pid. Even better as you say for some use cases.
>>>>
>>>>>
>>>>> Fixes: 1c7a387ffef8 ("drm: Update file owner during use")
>>>>> Assisted-by: LLM
>>>>> Signed-off-by: Chia-I Wu <olvaffe@gmail.com>
>>>>> ---
>>>>>     drivers/gpu/drm/drm_auth.c |  7 ++++---
>>>>>     drivers/gpu/drm/drm_file.c |  9 +--------
>>>>>     include/drm/drm_file.h     | 22 +++++++++++-----------
>>>>>     3 files changed, 16 insertions(+), 22 deletions(-)
>>>>>
>>>>> diff --git a/drivers/gpu/drm/drm_auth.c b/drivers/gpu/drm/drm_auth.c
>>>>> index e5013b870ba06..9fa30b3ff52a4 100644
>>>>> --- a/drivers/gpu/drm/drm_auth.c
>>>>> +++ b/drivers/gpu/drm/drm_auth.c
>>>>> @@ -156,7 +156,8 @@ static void drm_set_master(struct drm_device *dev, struct drm_file *fpriv,
>>>>>         if (dev->driver->master_set)
>>>>>                 dev->driver->master_set(dev, fpriv, new_master);
>>>>>
>>>>> -     fpriv->was_master = true;
>>>>> +     if (!fpriv->master_pid)
>>>>> +             fpriv->master_pid = get_pid(task_tgid(current));
>>>>>     }
>>>>>
>>>>>     static int drm_new_set_master(struct drm_device *dev, struct drm_file *fpriv)
>>>>> @@ -232,8 +233,8 @@ static int drm_new_set_master(struct drm_device *dev, struct drm_file *fpriv)
>>>>>     static int
>>>>>     drm_master_check_perm(struct drm_device *dev, struct drm_file *file_priv)
>>>>>     {
>>>>> -     if (file_priv->was_master &&
>>>>> -         rcu_access_pointer(file_priv->pid) == task_tgid(current))
>>>>> +     if (file_priv->master_pid &&
>>>>> +         file_priv->master_pid == task_tgid(current))
>>>>
>>>> The non-null check could possibly be removed. If master_pid is NULL the
>>>> condition can never be true because task_tgid(current) is never NULL.
>>> I can send v2 to drop the NULL check if you want.
>>
>> Probably yes, just to avoid someone wondering in the future why an
>> always true check is there. Would it be worth adding a short comment
>> once it's removed? Along the lines of "either is current master or there
>> is no current master".
> Will do.
>>
>> Regards,
>>
>> Tvrtko
>>
>>>> On the overall I think the patch works. Just that as I said above, I
>>>> cannot figure yet out if the race is real ie. how does one get into the
>>>> situation that it may become real.
>>>>
>>>> Regards,
>>>>
>>>> Tvrtko
>>>>
>>>>>                 return 0;
>>>>>
>>>>>         if (!capable(CAP_SYS_ADMIN))
>>>>> diff --git a/drivers/gpu/drm/drm_file.c b/drivers/gpu/drm/drm_file.c
>>>>> index ec820686b3021..8e1db4f779926 100644
>>>>> --- a/drivers/gpu/drm/drm_file.c
>>>>> +++ b/drivers/gpu/drm/drm_file.c
>>>>> @@ -271,6 +271,7 @@ void drm_file_free(struct drm_file *file)
>>>>>         WARN_ON(!list_empty(&file->event_list));
>>>>>
>>>>>         put_pid(rcu_access_pointer(file->pid));
>>>>> +     put_pid(file->master_pid);
>>>>>
>>>>>         mutex_destroy(&file->client_name_lock);
>>>>>         kfree(file->client_name);
>>>>> @@ -454,14 +455,6 @@ void drm_file_update_pid(struct drm_file *filp)
>>>>>         struct drm_device *dev;
>>>>>         struct pid *pid, *old;
>>>>>
>>>>> -     /*
>>>>> -      * Master nodes need to keep the original ownership in order for
>>>>> -      * drm_master_check_perm to keep working correctly. (See comment in
>>>>> -      * drm_auth.c.)
>>>>> -      */
>>>>> -     if (filp->was_master)
>>>>> -             return;
>>>>> -
>>>>>         pid = task_tgid(current);
>>>>>
>>>>>         /*
>>>>> diff --git a/include/drm/drm_file.h b/include/drm/drm_file.h
>>>>> index 6ee70ad65e1fd..a3379c98fb91a 100644
>>>>> --- a/include/drm/drm_file.h
>>>>> +++ b/include/drm/drm_file.h
>>>>> @@ -214,17 +214,6 @@ struct drm_file {
>>>>>          */
>>>>>         bool plane_color_pipeline;
>>>>>
>>>>> -     /**
>>>>> -      * @was_master:
>>>>> -      *
>>>>> -      * This client has or had, master capability. Protected by struct
>>>>> -      * &drm_device.master_mutex.
>>>>> -      *
>>>>> -      * This is used to ensure that CAP_SYS_ADMIN is not enforced, if the
>>>>> -      * client is or was master in the past.
>>>>> -      */
>>>>> -     bool was_master;
>>>>> -
>>>>>         /**
>>>>>          * @is_master:
>>>>>          *
>>>>> @@ -276,6 +265,17 @@ struct drm_file {
>>>>>         /** @master_lookup_lock: Serializes @master. */
>>>>>         spinlock_t master_lookup_lock;
>>>>>
>>>>> +     /**
>>>>> +      * @master_pid:
>>>>> +      *
>>>>> +      * Process that first acquired master capability on this file, or
>>>>> +      * NULL. Protected by struct &drm_device.master_mutex.
>>>>> +      *
>>>>> +      * This is to allow the same process to drop or re-acquire master
>>>>> +      * capability even without CAP_SYS_ADMIN.
>>>>> +      */
>>>>> +     struct pid *master_pid;
>>>>> +
>>>>>         /**
>>>>>          * @pid: Process that is using this file.
>>>>>          *
>>>>>
>>>>> ---
>>>>> base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
>>>>> change-id: 20261203-drm-master-52b01685dfd7
>>>>>
>>>>> Best regards,
>>>>> --
>>>>> Chia-I Wu <olvaffe@gmail.com>
>>>>>
>>>>
>>

