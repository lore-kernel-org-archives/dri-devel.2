Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ED6E606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 13:14:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GpvfF7By
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0853F112A98;
	Thu, 10 Dec 2026 13:13:55 +0000 (UTC)
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com
 [74.125.82.169])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9752E112A98
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 13:13:48 +0000 (UTC)
Received: by mail-dy1-f169.google.com with SMTP id
 5a478bee46e88-38747f42472so3353239eec.0
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 05:13:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796908428; cv=none;
 d=google.com; s=arc-20260327;
 b=Pg4TLrldtTR0Fo9hmIu2N/ysgY7kIrOs/CFYawv2jSUeJxDK0Ix1SCrcg9Tl+ihtmw
 R3q4h+BesjH1s3Pg9wNCdKZbTuoz3yb17dfB+V+Tode8LkCkWwyj64UXiQ8aOUu9k1Sb
 Q9i8Z80OBPfeRBzEAOgd579sC+c0CC5IdA2Jd6+MqzihwX3BnCv6aKSavEljcMl4xOfO
 PIaLuY7643J8CtJUzfMr2SXsrOc2GL+Hqb1pbyaUYG4OWQwUB9Gu7oM86nc29X4n1NqQ
 hj6qyIzo0FSw1ODk/XzAsQp5V+a6Wj4WzXQMiSU2GrtNos58ayo2hXv3onaZmQRF+Pr7
 aZNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=Mm0UZUg7FSid0uCe3p3ohLDoFJ16U0vO2SuZam64Bec=;
 fh=DPKenQ6RNOxOcziBLgLBPbwr3Ts1YkgSUuOwGrQ6jx8=;
 b=oaAxjRnbb4lIDWCmqLzJrkUt15M9Em40eWjlAkZWsnEDLqEix5mqIDJV1JcYYV/Qk7
 uF4mTYE8eJ8zvvG4jE78Tyxk/wn6SxUO37YypkCH3ruw8sKpo0guMlW4e1090h8u1oqp
 Lg3eY0c9fMzi9q9SxleUMj+x2rd5buuxugGWCin4nwEI+TSzEflyusgWMtvqNstOSOiO
 YuYtA1/t3UeOBNoFP752E6edQlstd4fxg/2OYrEAn7WBS9MLs0pnSpRYRHbeCLnSPBUx
 DDAa/A0f74thZ+nIicFIRKohiHKFowvWZmwo1ynyO+OJhCAeWO8vGypE7j9p0n5RbS8S
 uWgA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796908428; x=1797513228; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Mm0UZUg7FSid0uCe3p3ohLDoFJ16U0vO2SuZam64Bec=;
 b=GpvfF7Byuj21ldl1NBHOHQvGPRRVF9rqtZhUtUP7NDRt0SknwVK/HcXLnECtQsf45b
 Ljl5us+nSHdIStNxsA1VLjCII8VxuafrNcKnP2qhTmiEVOdYZCeqcC3xKZkFn08snZOS
 71LH9f7dom7L4ue0smqZ2w+w/g7IhZm0ewqiu4aOTTD+yhWDH6v37k6aZ2wON1dVYJLk
 NVnXgSOK6vf9vBaakmVrh1HPd7sybVd6C5IlDP3AnvbodHOQm7inG4FJCk8BzNPnBioS
 QcHLZ/T5nDik848Q3hnkCF1fCde1DD7Mxqsmd3r8QccosjadnoEnzfzw5uQrDZ+LAq3y
 OhMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796908428; x=1797513228;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Mm0UZUg7FSid0uCe3p3ohLDoFJ16U0vO2SuZam64Bec=;
 b=o3Pv4L/ba9DwIL8TC5XQqp1gT5dLJ5Bsv66FmaGlak7yfn6xTRdXh/SX7guVDbkFrP
 6DaClJMBnAeYpMVLK0PnRvdQSRGtZgMT55VVQtJWpeUj0XoFIjbFJaKWoTpNzR3RB/n0
 TgG6gA5fj4HiYhlJd3EpNjDnGsIffxRWDUfz6AHcju6VgfRL57PM/lhL0QUfID2O7b0C
 IclPqetO2R0vP0L4SJFWFCLUQCjC1165BPasV5ur/vM5YH68KSIkS+bXfmBO5omlWSRe
 Jgmx0qbUaDzYUJdkBk6/Uyu8W5Kaz4Gnh1EtvNvLoQ/EwUCtySYPORZRgR7pkc8pFxEx
 rdHQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGP85qBieJL2Z8HWastvdsOdy+asZ8gEVzpZVSs058s9689jT7Zq9ARV45lkie5dAtN5XA3BC7q2DY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE31IiK5amuPkpWntbl5yTHO7l2cMpvkbOU+BtcBaY9jud8hTuY
 VWfeXUWZvkIko4cTPBRlsEoBSqaCX34qlq5Y/0aZEt4g+fwfek1cKUOgvgiDxcgRzDLm/BfSAxl
 7BulqURU4tGatr82MsjU0Kcps/FC+7XM=
X-Gm-Gg: AZFdTZeDm9rKJAiIpgsQro9OsPrsKyOmR1J9lQuZP7msNCbZTEnBIzcn4nWsW4YoSXk
 DYg28yRHdd1dFqJhSA8xb0M2f3a88Za9JxaMiC5DnTstU3kV7z+S1Jy+sp0IKqAsR8w300ekayJ
 NxsGPig11yw22zUmH63w5gXTxlMp01clMe2Pl/aP7Mm095XP6gCMZjdypWOhQwLTakbKq/a0m/6
 dln+zfjjzd5vG1hWK6Esmbny+wKY0Q7UmFNpPyTPTLoVaKJkl/acr9U7NzTTzlY3vVvJYj2ocL5
 rNN/OTbGHRCPn9GUlu9r6dfHl55JWYpCyE0gQlTci3uyfI0qcAl1wSECGX8tX8GBew+PoTIFmio
 csqc3PS09vVcra0einOEPl2xrgGcBnZpmi+oNLAqrGfOx5LxtQoVu6rmOm2rIXK/SmIDYQA==
X-Received: by 2002:a05:7300:1c1a:b0:387:474a:c46c with SMTP id
 5a478bee46e88-389bc32a70emr5731011eec.12.1796908427723; Thu, 10 Dec 2026
 05:13:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261104-panthor-fault-info-v2-v2-0-673b31f3840c@igalia.com>
 <20261104-panthor-fault-info-v2-v2-2-673b31f3840c@igalia.com>
 <ntuhvyil3asuqou24m7ocj4riji5inrcn3jy47j4vohkrtpecj@e3vd2npna7cm>
In-Reply-To: <ntuhvyil3asuqou24m7ocj4riji5inrcn3jy47j4vohkrtpecj@e3vd2npna7cm>
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Thu, 10 Dec 2026 14:13:35 +0100
X-Gm-Features: Aa3M54rLdp4Kyzxv9a_IPcA7AQuH93whhS_d7h1ss1gvlC0ziR8TTBmOUR2ufOg
Message-ID: <CAH9NwWeofFiy+=kQsbyPrDudEXecDYP401Xdx7UN2PycANjCng@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] drm/panthor: Report the CS fatal errors through
 GROUP_GET_STATE
To: Lukas Zapolskas <lukas.zapolskas@arm.com>
Cc: Boris Brezillon <boris.brezillon@collabora.com>,
 Steven Price <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Daniel Almeida <daniel.almeida@collabora.com>,
 Alice Ryhl <aliceryhl@google.com>, 
 Paul Toadere <paul.toadere@arm.com>, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org, 
 Christian Gmeiner <cgmeiner@igalia.com>
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Lukas,

Thanks for the review.

>
> On Wed, Nov 04, 2026 at 08:52:40AM +0100, Christian Gmeiner wrote:
> > From: Christian Gmeiner <cgmeiner@igalia.com>
> >
> > Keep the raw CS_FATAL and CS_FATAL_INFO in the queue that hit them and
> > return them through GROUP_GET_STATE in an array indexed by queue.
> > Userspace decodes the values. No memory is allocated in the fatal path.
> >
> > A queue stops at its first fatal error, so one slot per queue is
> > enough. The slot is a struct drm_panthor_queue_fatal, which is the uAPI
> > struct, so the ioctl can copy it with one assignment. The CS_FATAL
> > event handler writes the slot under events_lock. The ioctl reads it
> > under the same lock. The slot is never cleared, so the values can be
> > read again after the call.
> >
> > The ioctl copies the slots of all queues to a stack array while the
> > locks are held and copies them to userspace after the locks are
> > dropped. It fills at most one entry per queue of the group and leaves
> > the rest of the user array untouched.
> >
> > A queue can be flagged in fatal_queues without a CS_FATAL, for example
> > when the group was killed by a VM fault. Its entry then has a zero
> > exception. The VM fault itself is available through VM_GET_STATE.
>
> From the caller's perspective, how do they discover that there is a VM
> fault and call VM_GET_STATE? Would they have to go through all of the
> fatal fault structs and check none of them have been populated with
> fault information?
>

With v2, yes. Userspace has to call VM_GET_STATE for every lost group
and check for a non-zero status. That works, but it is a guess.

> I wonder if it would make sense to add a new flag (something like
> DRM_PANTHOR_GROUP_VM_FAULT) to indicate that the group was killed by
> a VM fault instead, since for that case, DRM_PANTHOR_GROUP_STATE_FATAL_FAULT
> doesn't sound fully correct.
>

I like that. For v3 I plan to add DRM_PANTHOR_GROUP_STATE_VM_FAULT.
The scheduler sets it in tick_ctx_init(), where it flags all queues of
a group because the VM has an unhandled fault and no CS_FATAL was
reported. Userspace then knows that the details are in VM_GET_STATE.

DRM_PANTHOR_GROUP_STATE_FATAL_FAULT and fatal_queues would stay set in
that case, as they are today. Mesa's Gallium driver only treats a
group as lost if FATAL_FAULT or TIMEDOUT is set. With only the new
flag it would report no reset after a VM fault. So the new flag is
set in addition, not instead. Is that fine for you?

This also touches on a comment from Boris. He asked for a non-zero
exception for every bit in fatal_queues. With the flag, the VM fault
case would be the one exception to that.

> >
> > Old userspace that passes the shorter struct still works, the DRM core
> > zero-fills the missing tail. A zero count skips the array.
> >
> > Link: https://lore.kernel.org/r/20251215115457.2137485-3-lukas.zapolskas@arm.com
> > Link: https://lore.kernel.org/r/20251215115457.2137485-6-lukas.zapolskas@arm.com
> > Signed-off-by: Christian Gmeiner <cgmeiner@igalia.com>
> > ---
> >  drivers/gpu/drm/panthor/panthor_drv.c   | 20 ++++++++++++++++++--
> >  drivers/gpu/drm/panthor/panthor_sched.c | 32 +++++++++++++++++++++++++++++++-
> >  drivers/gpu/drm/panthor/panthor_sched.h |  5 ++++-
> >  include/uapi/drm/panthor_drm.h          | 30 ++++++++++++++++++++++++++++++
> >  4 files changed, 83 insertions(+), 4 deletions(-)
> >
> > diff --git a/drivers/gpu/drm/panthor/panthor_drv.c b/drivers/gpu/drm/panthor/panthor_drv.c
> > index 7572cd7d6423..fb5fdf848dec 100644
> > --- a/drivers/gpu/drm/panthor/panthor_drv.c
> > +++ b/drivers/gpu/drm/panthor/panthor_drv.c
> > @@ -181,7 +181,8 @@ panthor_get_uobj_array(const struct drm_panthor_obj_array *in, u32 min_stride,
> >                PANTHOR_UOBJ_DECL(struct drm_panthor_queue_submit, syncs), \
> >                PANTHOR_UOBJ_DECL(struct drm_panthor_queue_create, ringbuf_size), \
> >                PANTHOR_UOBJ_DECL(struct drm_panthor_vm_bind_op, syncs), \
> > -              PANTHOR_UOBJ_DECL(struct drm_panthor_bo_sync_op, size))
> > +              PANTHOR_UOBJ_DECL(struct drm_panthor_bo_sync_op, size), \
> > +              PANTHOR_UOBJ_DECL(struct drm_panthor_queue_fatal, exception_info))
> >
> >  /**
> >   * PANTHOR_UOBJ_SET() - Copy a kernel object to a user object.
> > @@ -1254,10 +1255,25 @@ static int panthor_ioctl_group_create(struct drm_device *ddev, void *data,
> >  static int panthor_ioctl_group_get_state(struct drm_device *ddev, void *data,
> >                                        struct drm_file *file)
> >  {
> > +     struct drm_panthor_queue_fatal fatals[MAX_CS_PER_CSG];
> >       struct panthor_file *pfile = file->driver_priv;
> >       struct drm_panthor_group_get_state *args = data;
> > +     u64 usr_ptr = args->queue_fatals.array;
> > +     u32 stride = args->queue_fatals.stride;
> > +     u32 count;
> > +     int ret;
> >
> > -     return panthor_group_get_state(pfile, args);
> > +     ret = panthor_group_get_state(pfile, args, fatals, &count);
> > +     if (ret)
> > +             return ret;
> > +
> > +     for (u32 i = 0; i < count; i++) {
> > +             ret = PANTHOR_UOBJ_SET(usr_ptr + (u64)i * stride, stride, fatals[i]);
> > +             if (ret)
> > +                     return ret;
> > +     }
> > +
> > +     return 0;
> >  }
> >
> >  static int panthor_ioctl_tiler_heap_create(struct drm_device *ddev, void *data,
> > diff --git a/drivers/gpu/drm/panthor/panthor_sched.c b/drivers/gpu/drm/panthor/panthor_sched.c
> > index a343c5180e01..40400b2e4551 100644
> > --- a/drivers/gpu/drm/panthor/panthor_sched.c
> > +++ b/drivers/gpu/drm/panthor/panthor_sched.c
> > @@ -485,6 +485,15 @@ struct panthor_queue {
> >               /** @profiling.seqno: Index of the next available profiling information slot. */
> >               u32 seqno;
> >       } profiling;
> > +
> > +     /**
> > +      * @fatal: Last CS_FATAL reported on this queue.
> > +      *
> > +      * Never cleared, a later CS_FATAL overwrites it. A zero exception
> > +      * means no CS_FATAL was reported. Protected by
> > +      * panthor_scheduler::events_lock.
> > +      */
> > +     struct drm_panthor_queue_fatal fatal;
> >  };
> >
> >  /**
> > @@ -1412,10 +1421,20 @@ cs_slot_process_fatal_event_locked(struct panthor_device *ptdev,
> >       info = cs_iface->output->fatal_info;
> >
> >       if (group) {
> > +             struct panthor_queue *queue = cs_id < group->queue_count ?
> > +                                           group->queues[cs_id] : NULL;
> > +
> >               drm_warn(&ptdev->base, "CS_FATAL: pid=%d, comm=%s\n",
> >                        group->task_info.pid, group->task_info.comm);
> >
> >               atomic_or(BIT(cs_id), &group->fatal_queues);
> > +
> > +             if (queue) {
> > +                     queue->fatal = (struct drm_panthor_queue_fatal){
> > +                             .exception = fatal,
> > +                             .exception_info = info,
> > +                     };
> > +             }
> >       }
> >
> >       if (CS_EXCEPTION_TYPE(fatal) == DRM_PANTHOR_EXCEPTION_CS_UNRECOVERABLE) {
> > @@ -3818,8 +3837,11 @@ static struct panthor_group *group_from_handle(struct panthor_group_pool *pool,
> >  }
> >
> >  int panthor_group_get_state(struct panthor_file *pfile,
> > -                         struct drm_panthor_group_get_state *get_state)
> > +                         struct drm_panthor_group_get_state *get_state,
> > +                         struct drm_panthor_queue_fatal *fatals,
> > +                         u32 *fatal_count)
> >  {
> > +     struct drm_panthor_obj_array queue_fatals = get_state->queue_fatals;
> >       struct panthor_group_pool *gpool = pfile->groups;
> >       struct panthor_device *ptdev = pfile->ptdev;
> >       struct panthor_scheduler *sched = ptdev->scheduler;
> > @@ -3833,6 +3855,9 @@ int panthor_group_get_state(struct panthor_file *pfile,
> >               return -EINVAL;
> >
> >       memset(get_state, 0, sizeof(*get_state));
> > +     get_state->queue_fatals = queue_fatals;
> > +
> > +     *fatal_count = min(queue_fatals.count, group->queue_count);
> >
> >       mutex_lock(&sched->lock);
> >       if (atomic_read(&group->timedout))
> > @@ -3844,6 +3869,11 @@ int panthor_group_get_state(struct panthor_file *pfile,
> >
> >       if (group->innocent)
> >               get_state->state |= DRM_PANTHOR_GROUP_STATE_INNOCENT;
> > +
> > +     scoped_guard(spinlock, &sched->events_lock) {
> > +             for (u32 i = 0; i < *fatal_count; i++)
> > +                     fatals[i] = group->queues[i]->fatal;
> > +     }
> >       mutex_unlock(&sched->lock);
> >
> >       group_put(group);
> > diff --git a/drivers/gpu/drm/panthor/panthor_sched.h b/drivers/gpu/drm/panthor/panthor_sched.h
> > index d87cbdba4d40..dd3d31c06cf1 100644
> > --- a/drivers/gpu/drm/panthor/panthor_sched.h
> > +++ b/drivers/gpu/drm/panthor/panthor_sched.h
> > @@ -14,6 +14,7 @@ struct drm_minor;
> >  struct drm_panthor_group_create;
> >  struct drm_panthor_queue_create;
> >  struct drm_panthor_group_get_state;
> > +struct drm_panthor_queue_fatal;
> >  struct drm_panthor_queue_submit;
> >  struct panthor_device;
> >  struct panthor_file;
> > @@ -26,7 +27,9 @@ int panthor_group_create(struct panthor_file *pfile,
> >                        u64 drm_client_id);
> >  int panthor_group_destroy(struct panthor_file *pfile, u32 group_handle);
> >  int panthor_group_get_state(struct panthor_file *pfile,
> > -                         struct drm_panthor_group_get_state *get_state);
> > +                         struct drm_panthor_group_get_state *get_state,
> > +                         struct drm_panthor_queue_fatal *fatals,
> > +                         u32 *fatal_count);
> >
> >  struct drm_sched_job *
> >  panthor_job_create(struct panthor_file *pfile,
> > diff --git a/include/uapi/drm/panthor_drm.h b/include/uapi/drm/panthor_drm.h
> > index 85e197d7a528..c9a681762b96 100644
> > --- a/include/uapi/drm/panthor_drm.h
> > +++ b/include/uapi/drm/panthor_drm.h
> > @@ -1072,6 +1072,27 @@ enum drm_panthor_group_state_flags {
> >       DRM_PANTHOR_GROUP_STATE_INNOCENT = 1 << 2,
> >  };
> >
> > +/**
> > + * struct drm_panthor_queue_fatal - Fatal error of a single queue.
> > + */
> > +struct drm_panthor_queue_fatal {
> > +     /**
> > +      * @exception: Raw CS_FATAL value.
> > +      *
> > +      * Zero if no CS_FATAL was reported on this queue. A queue can be
> > +      * flagged in drm_panthor_group_get_state::fatal_queues without a
> > +      * CS_FATAL, for instance when the group was killed by a VM fault.
> > +      * A later CS_FATAL overwrites the previous one.
> > +      */
> > +     __u32 exception;
> > +
> > +     /** @pad: Will be zero on return. */
> > +     __u32 pad;
> > +
> > +     /** @exception_info: Raw CS_FATAL_INFO value, valid if @exception is non-zero. */
> > +     __u64 exception_info;
> > +};
> > +
> >  /**
> >   * struct drm_panthor_group_get_state - Arguments passed to DRM_IOCTL_PANTHOR_GROUP_GET_STATE
> >   *
> > @@ -1093,6 +1114,15 @@ struct drm_panthor_group_get_state {
> >
> >       /** @pad: MBZ */
> >       __u32 pad;
> > +
> > +     /**
> > +      * @queue_fatals: Array of struct drm_panthor_queue_fatal, indexed by queue.
> > +      *
> > +      * Entry N describes the queue at index N of the group creation array.
> > +      * The driver fills at most as many entries as the group has queues and
> > +      * leaves the rest untouched. A zero count skips the array.
> > +      */
> > +     struct drm_panthor_obj_array queue_fatals;
> >  };
> >
> >  /**
> >
> > --
> > 2.56.0
> >



-- 
greets
--
Christian Gmeiner, MSc

https://christian-gmeiner.info/privacypolicy
