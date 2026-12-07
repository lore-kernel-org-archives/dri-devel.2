Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0CAE606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 19:07:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n9jR8jyY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 290F210E915;
	Mon,  7 Dec 2026 19:07:54 +0000 (UTC)
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com
 [74.125.224.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4354210E915
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 19:07:47 +0000 (UTC)
Received: by mail-yx1-f51.google.com with SMTP id
 956f58d0204a3-6767d92cde6so3452665d50.0
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 11:07:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796670466; cv=none;
 d=google.com; s=arc-20260327;
 b=R748VrQ9ccU+B/N3pCrUAZRsD6PmkeBjBB7PUdQA3yo/orpJ06ScYrkGpSYtX3Pzyf
 S1rXRiZPHDjH5mqtN2+jJcb4LOTk8VVreUsC5rfx4OWYp6pUFr0RBniudUMpBxXCOFEg
 sYegiumD0lR0qsG1br96e6/NpHUStGAoZuz/KOM9QwcQVKg/A/mdCpnJCKV44TemI9JH
 ufJHhp0d+8MtlBzj57tPe7jPRmf1VMUgrGpuPdVXzl//hpr8WcPZx5yG85IcEBrgNqXi
 57lQSwEbS0QyRd5rkW7KTT526l9tXxOibsEXK5I3SjydUzKNDE1YDP9azY94nY3eu5Pg
 PBPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=3OapPj5WwKQ+I4INyZg2iMHzkP2De4UsaVWbHLdWCNk=;
 fh=xZ4mlM9CA0maDZnISaQ+1CYH5WmFvVWodNL0tMS+uyo=;
 b=L0ET7/G+0BoXXQ0oXboFJAvdyWHhqACme72KzdG/eBFSW8u8eholNFXjtsOLTAKNyO
 LoHNzj9K6rZaqiCkXHuPMKE8hGsoF9SN7YWj5txh6jXHyTJhIQhBUWVgPoptOqJcSVBU
 Op8ivv4FZHeXFpy8nq1z944zmegknhjZMLdtPuu4B9QMsfWQIhickCk4F11pVLnW1cqH
 NMHQuPl1J2DB7Z1s3eFAsilt4fn1NmOfN456IPFC9m42vCK/O5KSHZPRGEtxJRc4boHC
 pTGtgStcTKkmDT3TD8YZClRYV473F4WUI/KnOZWLH4Hk0P9S8TEe2oZNZanXBwLbTjZd
 xj0A==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796670466; x=1797275266; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=3OapPj5WwKQ+I4INyZg2iMHzkP2De4UsaVWbHLdWCNk=;
 b=n9jR8jyYI3cBSBJyBqrHx+psr2Db9Mxbi2xiBbd0QNDEnZ74YS0Co///KdvHbieYDw
 rJuYQCo9m7rn/+pLjc2CudpoyTUJVXRutxMw7ZjqClaml5hCxrcP7Kuk5tRMEhsLjrlH
 8PAOFnLCjEIVW7J9SJxysnvjmZeVtrlMQiNScF7183quPQX75gm8ELn8yacBqnCjcnPd
 IVtlhXy8W0alz8XQWejd9kDeE28u6rxbYFJWWpKExPsgheo+KtH/YedDO0W1FkGlft1e
 zqsG6ecdrDqsGRFEoLuFUwH09Umg+YfeEuFGCk2zkQCcAmdZVbiudKUiQxTgrBFVspPw
 f28Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796670466; x=1797275266;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3OapPj5WwKQ+I4INyZg2iMHzkP2De4UsaVWbHLdWCNk=;
 b=fV24KS1TLwHBqclZRgGdZu/AB4gc0mdlqfzSviOa+sBwQPYxz5dzjI7/COve/mP2/k
 trjcKkcOIOPqqudlmo//UlCYEOsO4Cdb0jAlNN0de0F07LGC9Q/tK3WpAUbyHalvz8q4
 kcU/YxFiMqpRPCK5JSQ4JG2gc3KoWhkG8RvSk2anh7i/m61l5lUIvxT3lDw3HWK8R8nx
 wP1o+ohZrfNEMHai+xf5Y/QKyxnMv2Yzw6/YAvvYfx+Fg6maW0pnkcnukKhnA07+a4Qc
 HhdTZxFFEuloxIeH0UUzvMqpR9rodaamFIHUKQKZTLYE4TyM5y+IlpNvNqUY0mXBDNVJ
 /Cng==
X-Forwarded-Encrypted: i=1;
 AL+hErGsay0nfmL2bEZa+ERfFXKvNTpZup2d1+2emX43/cMB3WS0jIJxGrMR9C+MvIyu8dc/rqvsjMrHYhM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGyhwzHApUWcp5cOQMcQJycZie3ZPTXoqDjPlBxXEFJ6uB496YP
 bi94dW9usNDIelArOB2DS0vfoD6Pz/IfHLIvWv0yg+8IcjeDZ+Lh5wYE0tdOPa2dORvjK/e5Pm9
 xrNOReXLyWEwFxvpV0RhI+biULF/KEJ8=
X-Gm-Gg: AZFdTZd2BUMDddRQg0PXf5YkQVGoxUhh4bSLjRBQ95bzCPLKjsCx8EH2yR3ku5ahBZI
 T0gHvra5CdX+cQt5xDi+vnFnRts0cO0VG1y5Q/jJh6B4ZBm8smZ083DChG/876AuCRCsS8Rt0sd
 HNv0z0iPkXWXl2u/jbqoys/OL+vtNohbCdDQboaWGLohHum78rtmjFA9nXERAVhSeIMfQjXaziB
 QgOtqHiW6x5wMOI1nypsTlqKCq7pm9jfQ3lEU5gdmsejzh7uAWdnCpJ7UyHdSzYb1MSUMjhygSg
 gfV0GpZq478OEjIO6tT/AKRxy6ZoCTTDS3Doqr6GAykY+3pBRwtqJLYMOExXwiNdnO0E+NgKhHh
 QOY6gYQphShTTQ5r7jdLSn5E+M8JLN/YxRp/YWtZJ6knhuNhQIYGWhfxGai4R8vVFHcE7R1v2xI
 49/laiBUe4VsUwrnjKMV2rdOvk8fgkNdEIlo7uRCKtda6mCTeCfA==
X-Received: by 2002:a05:690e:4810:b0:67e:98f7:212 with SMTP id
 956f58d0204a3-67f724163acmr3212582d50.64.1796670465974; Mon, 07 Dec 2026
 11:07:45 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203-drm-master-v1-1-26b472a3607a@gmail.com>
 <2e4903c3-ad6b-4ff7-8019-0d6f84740d10@ursulin.net>
 <CAPaKu7T_ZNexAkt+9QgqgMZ_6S-1sGyeSH6_rE-CfK7zYFQ7Gg@mail.gmail.com>
 <ebdef45c-63d6-4666-b53c-429eabd12ba8@ursulin.net>
In-Reply-To: <ebdef45c-63d6-4666-b53c-429eabd12ba8@ursulin.net>
From: Chia-I Wu <olvaffe@gmail.com>
Date: Mon, 7 Dec 2026 11:07:34 -0800
X-Gm-Features: Aa3M54pdSDW_T5PRVmuGpStwTl_kDnl_XRiy1cgkdo8zzRbE4ucCNDoqMptsAfI
Message-ID: <CAPaKu7QYwxKZW+rt+fg+zacdDUKTHCqB5DPgABrwrCF=m5tTvA@mail.gmail.com>
Subject: Re: [PATCH] drm: fix drm_master_check_perm bypass
To: Tvrtko Ursulin <tursulin@ursulin.net>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Emil Velikov <emil.l.velikov@gmail.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>, dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 7, 2026 at 4:17=E2=80=AFAM Tvrtko Ursulin <tursulin@ursulin.net=
> wrote:
>
>
> On 04/12/2026 19:31, Chia-I Wu wrote:
> > On Fri, Dec 4, 2026 at 7:22=E2=80=AFAM Tvrtko Ursulin <tursulin@ursulin=
.net> wrote:
> >>
> >>
> >> On 03/12/2026 18:40, Chia-I Wu wrote:
> >>> When an unprivileged client races with a privileged orchestrator as
> >>> shown:
> >>>
> >>>     unprivileged client (A)            privileged orchestrator (B)
> >>>     -----------------------            ---------------------------
> >>>     any ioctl:
> >>>       drm_file_update_pid()
> >>>         filp->pid =3D A
> >>>                                        DRM_IOCTL_SET_MASTER:
> >>>                                          drm_file_update_pid()
> >>>                                            filp->pid =3D B
> >>>                                            synchronize_rcu() <-- slee=
ps
> >>>     any ioctl:
> >>>       drm_file_update_pid()
> >>>         filp->pid =3D A
> >>>                                          drm_setmaster_ioctl()
> >>>                                            drm_set_master()
> >>>                                              was_master =3D true
> >>>
> >>> the client permanently gains the ability to set/drop master because
> >>> drm_master_check_perm returns 0.
> >>
> >> Tricky, it took me a while to make sense of the sequence. So the key i=
s
> >> update_pid runs before was_master is set, and therefore file->pid can
> >> get overwritten by the unprivileged client.
> >>
> >> What I don't understand whether this is a realistic use case which can
> >> happen somewhere, or a theoretical race? B is privileged, it has the d=
rm
> >> fd open already, but is not the master? What is it then and why it is
> >> obtaining master again? It has shared the fd with unprivileged client
> >> *before* it decided to become master again?
> > B is typically systemd-logind. It opens the primary node for each
> > compositor, and sets/drops masters on behalf of the compositors as the
> > user VT switches.
> >
> > Assume an active graphical session in VT1 (current drm master) and a
> > background text session in VT2. Any unprivileged process of the same
> > user can ask logind to take over the text session, open the primary
> > node (not drm master), and issue ioctls in a loop. As soon as the user
> > switches to VT2, the race happens almost 100% of the time.
>
> Is client A VT1 or VT2 in this flow? If it is A then was_master =3D=3D tr=
ue
> so cannot be. Does the race require more than one struct file? Or in
> other words, are multiple struct files how systemd-logind works? Ie.
> doesn't share the same primary node fd with all compositors, but has
> separate ones?
They are separate drm_files.

For example, userspace with systemd-logind can have this setup:

 vt1: active, xdg session c01, graphical, drm_file is current master
 vt2: inactive, xdg session c02, pure text, no drm_file

The unprivileged client can make TakeControl + TakeDevice dbus calls
to systemd-logind to open the primary node for c02 from vt1 or over
ssh. The new drm_file will have was_master=3D=3Dfalse. The client can
easily trigger the race from there.

I can add the above to the commit message. Here is an AI-generated
repro: https://gitlab.freedesktop.org/olv/kernel/-/snippets/8088

>
> But in any case, as I obviously don't know well enough how modern
> systemd-logind does all it's fd sharing and master hand-off business, I
> think what would be good to expand the description from the commit
> message. Well both expand and reword from the generic orchestrator
> wording to concrete components and concrete sequence of actions, with
> interim states, which lead to the race. Then it would be easier to
> understand impact and also easier to review.
>
> >>> Replace was_master with master_pid and update drm_master_check_perm t=
o
> >>> check only master_pid instead of was_master+pid. drm_file_update_pid =
can
> >>> no longer affect drm_master_check_perm.
> >>>
> >>> drm_file_update_pid used to check was_master without master_mutex. No=
w
> >>> that the check is unnecessary, remove it to get rid of the data race.
> >>> This has a (positive) side effect: /sys/kernel/debug/dri/0/clients
> >>> always shows the latest pids even for clients that can become masters=
.
> >>
> >> This I think is fine, I don't think anyone would depend on "sticky"
> >> master pid. Even better as you say for some use cases.
> >>
> >>>
> >>> Fixes: 1c7a387ffef8 ("drm: Update file owner during use")
> >>> Assisted-by: LLM
> >>> Signed-off-by: Chia-I Wu <olvaffe@gmail.com>
> >>> ---
> >>>    drivers/gpu/drm/drm_auth.c |  7 ++++---
> >>>    drivers/gpu/drm/drm_file.c |  9 +--------
> >>>    include/drm/drm_file.h     | 22 +++++++++++-----------
> >>>    3 files changed, 16 insertions(+), 22 deletions(-)
> >>>
> >>> diff --git a/drivers/gpu/drm/drm_auth.c b/drivers/gpu/drm/drm_auth.c
> >>> index e5013b870ba06..9fa30b3ff52a4 100644
> >>> --- a/drivers/gpu/drm/drm_auth.c
> >>> +++ b/drivers/gpu/drm/drm_auth.c
> >>> @@ -156,7 +156,8 @@ static void drm_set_master(struct drm_device *dev=
, struct drm_file *fpriv,
> >>>        if (dev->driver->master_set)
> >>>                dev->driver->master_set(dev, fpriv, new_master);
> >>>
> >>> -     fpriv->was_master =3D true;
> >>> +     if (!fpriv->master_pid)
> >>> +             fpriv->master_pid =3D get_pid(task_tgid(current));
> >>>    }
> >>>
> >>>    static int drm_new_set_master(struct drm_device *dev, struct drm_f=
ile *fpriv)
> >>> @@ -232,8 +233,8 @@ static int drm_new_set_master(struct drm_device *=
dev, struct drm_file *fpriv)
> >>>    static int
> >>>    drm_master_check_perm(struct drm_device *dev, struct drm_file *fil=
e_priv)
> >>>    {
> >>> -     if (file_priv->was_master &&
> >>> -         rcu_access_pointer(file_priv->pid) =3D=3D task_tgid(current=
))
> >>> +     if (file_priv->master_pid &&
> >>> +         file_priv->master_pid =3D=3D task_tgid(current))
> >>
> >> The non-null check could possibly be removed. If master_pid is NULL th=
e
> >> condition can never be true because task_tgid(current) is never NULL.
> > I can send v2 to drop the NULL check if you want.
>
> Probably yes, just to avoid someone wondering in the future why an
> always true check is there. Would it be worth adding a short comment
> once it's removed? Along the lines of "either is current master or there
> is no current master".
Will do.
>
> Regards,
>
> Tvrtko
>
> >> On the overall I think the patch works. Just that as I said above, I
> >> cannot figure yet out if the race is real ie. how does one get into th=
e
> >> situation that it may become real.
> >>
> >> Regards,
> >>
> >> Tvrtko
> >>
> >>>                return 0;
> >>>
> >>>        if (!capable(CAP_SYS_ADMIN))
> >>> diff --git a/drivers/gpu/drm/drm_file.c b/drivers/gpu/drm/drm_file.c
> >>> index ec820686b3021..8e1db4f779926 100644
> >>> --- a/drivers/gpu/drm/drm_file.c
> >>> +++ b/drivers/gpu/drm/drm_file.c
> >>> @@ -271,6 +271,7 @@ void drm_file_free(struct drm_file *file)
> >>>        WARN_ON(!list_empty(&file->event_list));
> >>>
> >>>        put_pid(rcu_access_pointer(file->pid));
> >>> +     put_pid(file->master_pid);
> >>>
> >>>        mutex_destroy(&file->client_name_lock);
> >>>        kfree(file->client_name);
> >>> @@ -454,14 +455,6 @@ void drm_file_update_pid(struct drm_file *filp)
> >>>        struct drm_device *dev;
> >>>        struct pid *pid, *old;
> >>>
> >>> -     /*
> >>> -      * Master nodes need to keep the original ownership in order fo=
r
> >>> -      * drm_master_check_perm to keep working correctly. (See commen=
t in
> >>> -      * drm_auth.c.)
> >>> -      */
> >>> -     if (filp->was_master)
> >>> -             return;
> >>> -
> >>>        pid =3D task_tgid(current);
> >>>
> >>>        /*
> >>> diff --git a/include/drm/drm_file.h b/include/drm/drm_file.h
> >>> index 6ee70ad65e1fd..a3379c98fb91a 100644
> >>> --- a/include/drm/drm_file.h
> >>> +++ b/include/drm/drm_file.h
> >>> @@ -214,17 +214,6 @@ struct drm_file {
> >>>         */
> >>>        bool plane_color_pipeline;
> >>>
> >>> -     /**
> >>> -      * @was_master:
> >>> -      *
> >>> -      * This client has or had, master capability. Protected by stru=
ct
> >>> -      * &drm_device.master_mutex.
> >>> -      *
> >>> -      * This is used to ensure that CAP_SYS_ADMIN is not enforced, i=
f the
> >>> -      * client is or was master in the past.
> >>> -      */
> >>> -     bool was_master;
> >>> -
> >>>        /**
> >>>         * @is_master:
> >>>         *
> >>> @@ -276,6 +265,17 @@ struct drm_file {
> >>>        /** @master_lookup_lock: Serializes @master. */
> >>>        spinlock_t master_lookup_lock;
> >>>
> >>> +     /**
> >>> +      * @master_pid:
> >>> +      *
> >>> +      * Process that first acquired master capability on this file, =
or
> >>> +      * NULL. Protected by struct &drm_device.master_mutex.
> >>> +      *
> >>> +      * This is to allow the same process to drop or re-acquire mast=
er
> >>> +      * capability even without CAP_SYS_ADMIN.
> >>> +      */
> >>> +     struct pid *master_pid;
> >>> +
> >>>        /**
> >>>         * @pid: Process that is using this file.
> >>>         *
> >>>
> >>> ---
> >>> base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
> >>> change-id: 20261203-drm-master-52b01685dfd7
> >>>
> >>> Best regards,
> >>> --
> >>> Chia-I Wu <olvaffe@gmail.com>
> >>>
> >>
>
