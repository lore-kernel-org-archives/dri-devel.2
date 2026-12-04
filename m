Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D52B0606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 19:31:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BN3kTBbp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 498B910E0FB;
	Fri,  4 Dec 2026 19:31:34 +0000 (UTC)
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com
 [209.85.128.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8EAB610E0FB
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 19:31:27 +0000 (UTC)
Received: by mail-yw1-f181.google.com with SMTP id
 00721157ae682-8b4d5e645d1so7420887b3.1
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 11:31:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796412686; cv=none;
 d=google.com; s=arc-20260327;
 b=jg2i9ORDTN+KnTrEo6/gKO+P4gdUvmLU1qbXSaaVUaGplQIJCzSnxFMVzucCsm7YwH
 +gpSClRCEbC/vJmfhOLnt2Bsxt88+tY7Solm5Rq9W4k0jIUZqbWZK7YQT0/tn31TlVHF
 KC8Pzn5pmX+GcywqIpaBfCGzBJ70ySeerdXa4LzXVsocdFq46fH+c+i6jttcXiyF0psc
 HPmjj2oGmw0gsm2mwtCsHrsyppWwkJyX5BQ8FcgUBheEGko5PPlz2wwFTFPDKGk/rFOu
 n4H4grE/y52B5dMO3E3hpccX+QluAewHzH6x+fbJobzQdWHh1tzLxIw4MJ70dVfgJpZu
 0ztQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=cwwlTQ7ROvZfXYs7xg2icdoOpLFS7D/gu6Hk87Xqwcg=;
 fh=1LkuON+pl/OZ5OoHQcWnxKFdHVW19HfGewgNAd3sYD8=;
 b=UAv4mbp3be3+t1rLRa239EOiO7uZL8TTT0YRYeBQRWaKsnwg/RaupEgPY0GnEv72Sa
 utv6yD0NVhxNOULIWiY9EiBD6DOUF/XcsnEjDnkKLffJuZa75/GTS+fmgfMVxppx12lV
 4UAJ65QacB9hpuLwy+FCDLeerhPszv8B4+FLK5GOPwdlpZ2HrvOLVik4SzvYUXkDgwgn
 jebFSCp2gVfyxyUP7GZusgS3PSOroYU28ZIFn4id92gtHa0Wv7chmWJi8EN8YZ4l17GK
 ZAUirm90UF6AbNKfzmx2T0UleRIu482hQ4cqaC7k4btgZ6Cg8fCpaBRbAX7p/iMgbBM1
 sU4g==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796412686; x=1797017486; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=cwwlTQ7ROvZfXYs7xg2icdoOpLFS7D/gu6Hk87Xqwcg=;
 b=BN3kTBbpuZ0A/mzW2l9U/1XbQ7FoSCAqpOtFPVNE8Gae0HxtPiPy+EciX9xVCFQYcY
 hglHo6v59OyWlPxN4jGbZ6sNzvC/GqZU5kytxffy4YJ1xs3D0bb3XJxlv9Akjcn+F0tf
 liiJRX8UQliAvW89YyNv1jQ4mC43D0WCwKVmopUrZKj257+CV3yCDGEOBpYCqkSwDM3z
 grL75SJQYjxxtCOTqPkRakGCLmeZ5wVgUhSjSNvAYB53SNoa4hfBCUJP4x1Kvu6ZckOM
 pgd2p8jGn5T2Bw1qLTZpw9e9sShsE3VMKn9/MmzzjY77mArlsEjvj5mXUcp+A/p2rElK
 Huxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796412686; x=1797017486;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=cwwlTQ7ROvZfXYs7xg2icdoOpLFS7D/gu6Hk87Xqwcg=;
 b=njZ8i3fcxgJAb6x08Q8zmKrlUffii0OXsr0zU25yObT0VwNHAOml6YY1uLwkSGZYMd
 kz5H404+06+ilP3mCMWg5zzBYzZN7FK16KvysOuznDqGVljKWZDSz37QhhZk7wu6xOo9
 2qO5uBmQDz9J+Xp9P108/2uHGXIbtYA56bw/DuJaw+SW/emUWelG0OuXggitXoounBvb
 N1RqyEphkYYh+zuicjChvTWNt7J1+V/dpz/qVE4Cf2s5R7XqxEEVgX0IBE0IA4MrYsCy
 RuAdIIZRHjIwNJrcLU8FzYYom8V5jWM4Ei4dmliZVm7jkNT+UslkEC9NcuHvncsxJYX/
 n5bg==
X-Forwarded-Encrypted: i=1;
 AL+hErHrsYMFt5oFhJZq8T7QRAT/nC9oaRIqh70z5tUbNJAy5h6lP1k+nFai1yk1VlfeR2O7dNCCR3j1t2s=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGpGqM7h5CH42jb2L4/exnvF+kEUjvaAAQ3JdkxdYXO8GW8Smtx
 cj0L80RjWoXwiDV7sPFEv6Rzj6tXWFom9cuUnTTNCPoF0KhdGzdpM+7JIm1yCr74J78cWBv4h7/
 aG7Aq2+vtBVpQMWcOhSMz/jnhESJNuBI=
X-Gm-Gg: AZFdTZdY2PgEvmW4n8eRCzWhLcgoq29NtL3vqx6bCFtcb+9Y6QDd00zHA9I7u4B4cPz
 TjbpvG4bSHTLfFRi0E5cylSoXuSko2mIXr0NkuNBm4Bod5SlS+ddO3KfVh7mUQG/csAQ1bkzy5P
 AqcGBSTyIegaV5dWU21IgPmZCgswDDxFTk7KdIrjuiczgpnjODi0ta4bgbWhMkkN7VU3Eo/ojMp
 56IY1AmlFi6pdRWaNSGGnyeKnLtiw3zHVIb/4DYcAmG2K0mwpM28u9e3GYzMAhMpRVADCQmfm4e
 UVOkjutsq6w6amSFs6Xu0HJvZV10i9Fd41+uZjIiQHCaVqW7vBxxVYRUPvkFc6gkBZj0QKcshDB
 hR3VKT1UDhehmFq4QfIkN+1ptp3F0Yfx5f0xvD7g2nlV3rlxfY0zVqbtpbteDmPUB4GAlorPh7V
 T6XX7YmH29gkoRvN4dAZmARxj4N+s2Wgipj2hLHoJaVXBClg==
X-Received: by 2002:a05:690e:484c:b0:67d:c1a6:1d25 with SMTP id
 956f58d0204a3-67f724cb346mr775961d50.116.1796412686215; Fri, 04 Dec 2026
 11:31:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203-drm-master-v1-1-26b472a3607a@gmail.com>
 <2e4903c3-ad6b-4ff7-8019-0d6f84740d10@ursulin.net>
In-Reply-To: <2e4903c3-ad6b-4ff7-8019-0d6f84740d10@ursulin.net>
From: Chia-I Wu <olvaffe@gmail.com>
Date: Fri, 4 Dec 2026 11:31:14 -0800
X-Gm-Features: Aa3M54qvjOLP3pBXu3aKqHKjsXI6PoWHMTnSihggYlyzeRi6jZ4M1llLTdCpn_4
Message-ID: <CAPaKu7T_ZNexAkt+9QgqgMZ_6S-1sGyeSH6_rE-CfK7zYFQ7Gg@mail.gmail.com>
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

On Fri, Dec 4, 2026 at 7:22=E2=80=AFAM Tvrtko Ursulin <tursulin@ursulin.net=
> wrote:
>
>
> On 03/12/2026 18:40, Chia-I Wu wrote:
> > When an unprivileged client races with a privileged orchestrator as
> > shown:
> >
> >    unprivileged client (A)            privileged orchestrator (B)
> >    -----------------------            ---------------------------
> >    any ioctl:
> >      drm_file_update_pid()
> >        filp->pid =3D A
> >                                       DRM_IOCTL_SET_MASTER:
> >                                         drm_file_update_pid()
> >                                           filp->pid =3D B
> >                                           synchronize_rcu() <-- sleeps
> >    any ioctl:
> >      drm_file_update_pid()
> >        filp->pid =3D A
> >                                         drm_setmaster_ioctl()
> >                                           drm_set_master()
> >                                             was_master =3D true
> >
> > the client permanently gains the ability to set/drop master because
> > drm_master_check_perm returns 0.
>
> Tricky, it took me a while to make sense of the sequence. So the key is
> update_pid runs before was_master is set, and therefore file->pid can
> get overwritten by the unprivileged client.
>
> What I don't understand whether this is a realistic use case which can
> happen somewhere, or a theoretical race? B is privileged, it has the drm
> fd open already, but is not the master? What is it then and why it is
> obtaining master again? It has shared the fd with unprivileged client
> *before* it decided to become master again?
B is typically systemd-logind. It opens the primary node for each
compositor, and sets/drops masters on behalf of the compositors as the
user VT switches.

Assume an active graphical session in VT1 (current drm master) and a
background text session in VT2. Any unprivileged process of the same
user can ask logind to take over the text session, open the primary
node (not drm master), and issue ioctls in a loop. As soon as the user
switches to VT2, the race happens almost 100% of the time.

>
> > Replace was_master with master_pid and update drm_master_check_perm to
> > check only master_pid instead of was_master+pid. drm_file_update_pid ca=
n
> > no longer affect drm_master_check_perm.
> >
> > drm_file_update_pid used to check was_master without master_mutex. Now
> > that the check is unnecessary, remove it to get rid of the data race.
> > This has a (positive) side effect: /sys/kernel/debug/dri/0/clients
> > always shows the latest pids even for clients that can become masters.
>
> This I think is fine, I don't think anyone would depend on "sticky"
> master pid. Even better as you say for some use cases.
>
> >
> > Fixes: 1c7a387ffef8 ("drm: Update file owner during use")
> > Assisted-by: LLM
> > Signed-off-by: Chia-I Wu <olvaffe@gmail.com>
> > ---
> >   drivers/gpu/drm/drm_auth.c |  7 ++++---
> >   drivers/gpu/drm/drm_file.c |  9 +--------
> >   include/drm/drm_file.h     | 22 +++++++++++-----------
> >   3 files changed, 16 insertions(+), 22 deletions(-)
> >
> > diff --git a/drivers/gpu/drm/drm_auth.c b/drivers/gpu/drm/drm_auth.c
> > index e5013b870ba06..9fa30b3ff52a4 100644
> > --- a/drivers/gpu/drm/drm_auth.c
> > +++ b/drivers/gpu/drm/drm_auth.c
> > @@ -156,7 +156,8 @@ static void drm_set_master(struct drm_device *dev, =
struct drm_file *fpriv,
> >       if (dev->driver->master_set)
> >               dev->driver->master_set(dev, fpriv, new_master);
> >
> > -     fpriv->was_master =3D true;
> > +     if (!fpriv->master_pid)
> > +             fpriv->master_pid =3D get_pid(task_tgid(current));
> >   }
> >
> >   static int drm_new_set_master(struct drm_device *dev, struct drm_file=
 *fpriv)
> > @@ -232,8 +233,8 @@ static int drm_new_set_master(struct drm_device *de=
v, struct drm_file *fpriv)
> >   static int
> >   drm_master_check_perm(struct drm_device *dev, struct drm_file *file_p=
riv)
> >   {
> > -     if (file_priv->was_master &&
> > -         rcu_access_pointer(file_priv->pid) =3D=3D task_tgid(current))
> > +     if (file_priv->master_pid &&
> > +         file_priv->master_pid =3D=3D task_tgid(current))
>
> The non-null check could possibly be removed. If master_pid is NULL the
> condition can never be true because task_tgid(current) is never NULL.
I can send v2 to drop the NULL check if you want.
>
> On the overall I think the patch works. Just that as I said above, I
> cannot figure yet out if the race is real ie. how does one get into the
> situation that it may become real.
>
> Regards,
>
> Tvrtko
>
> >               return 0;
> >
> >       if (!capable(CAP_SYS_ADMIN))
> > diff --git a/drivers/gpu/drm/drm_file.c b/drivers/gpu/drm/drm_file.c
> > index ec820686b3021..8e1db4f779926 100644
> > --- a/drivers/gpu/drm/drm_file.c
> > +++ b/drivers/gpu/drm/drm_file.c
> > @@ -271,6 +271,7 @@ void drm_file_free(struct drm_file *file)
> >       WARN_ON(!list_empty(&file->event_list));
> >
> >       put_pid(rcu_access_pointer(file->pid));
> > +     put_pid(file->master_pid);
> >
> >       mutex_destroy(&file->client_name_lock);
> >       kfree(file->client_name);
> > @@ -454,14 +455,6 @@ void drm_file_update_pid(struct drm_file *filp)
> >       struct drm_device *dev;
> >       struct pid *pid, *old;
> >
> > -     /*
> > -      * Master nodes need to keep the original ownership in order for
> > -      * drm_master_check_perm to keep working correctly. (See comment =
in
> > -      * drm_auth.c.)
> > -      */
> > -     if (filp->was_master)
> > -             return;
> > -
> >       pid =3D task_tgid(current);
> >
> >       /*
> > diff --git a/include/drm/drm_file.h b/include/drm/drm_file.h
> > index 6ee70ad65e1fd..a3379c98fb91a 100644
> > --- a/include/drm/drm_file.h
> > +++ b/include/drm/drm_file.h
> > @@ -214,17 +214,6 @@ struct drm_file {
> >        */
> >       bool plane_color_pipeline;
> >
> > -     /**
> > -      * @was_master:
> > -      *
> > -      * This client has or had, master capability. Protected by struct
> > -      * &drm_device.master_mutex.
> > -      *
> > -      * This is used to ensure that CAP_SYS_ADMIN is not enforced, if =
the
> > -      * client is or was master in the past.
> > -      */
> > -     bool was_master;
> > -
> >       /**
> >        * @is_master:
> >        *
> > @@ -276,6 +265,17 @@ struct drm_file {
> >       /** @master_lookup_lock: Serializes @master. */
> >       spinlock_t master_lookup_lock;
> >
> > +     /**
> > +      * @master_pid:
> > +      *
> > +      * Process that first acquired master capability on this file, or
> > +      * NULL. Protected by struct &drm_device.master_mutex.
> > +      *
> > +      * This is to allow the same process to drop or re-acquire master
> > +      * capability even without CAP_SYS_ADMIN.
> > +      */
> > +     struct pid *master_pid;
> > +
> >       /**
> >        * @pid: Process that is using this file.
> >        *
> >
> > ---
> > base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
> > change-id: 20261203-drm-master-52b01685dfd7
> >
> > Best regards,
> > --
> > Chia-I Wu <olvaffe@gmail.com>
> >
>
