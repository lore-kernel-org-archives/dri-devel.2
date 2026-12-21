Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9E61606A332
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 03:13:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nioHQRNB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4EF5010E20D;
	Mon, 21 Dec 2026 03:13:26 +0000 (UTC)
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com
 [209.85.210.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BDD8E10E24C
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 03:13:19 +0000 (UTC)
Received: by mail-ot1-f42.google.com with SMTP id
 46e09a7af769-86473d9d91eso1701863a34.3
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 19:13:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797822798; cv=none;
 d=google.com; s=arc-20260327;
 b=ZWX4p4SHL2DgMtqAaOaoECKizSn/1kBNmKjBe190AZg27zXPCNYHO909pcQmn/6tGA
 5MDx+5iyttHJIa/H/+mOqIlcFQBv1rRFTCA1L1w5W9EzSaw4hmHXENRINrxCLm6NPuF6
 j19fxSJNqzuoKliEzXOMLfvcPtpXA2GGODPQyeVEgl71E9DypXF66FhGlIkEF+fZyk0U
 2RtqcwEvglAaCZ1cmC/p+RAYoJuBBY5zTG12tfJGAtIhxy8wzVZWVMfGAtf5bkVw83f3
 CEi81mzj6YTJfgQP9/6Bpds5vsg1K07V+IVmrEkY2OzQFl+BtZCq5Z2+EQfXhpjIQaXC
 IipQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=qVVIVQjH5XLZ6t7qFIxFWboO5fE/jO8FMNZIFO+CP48=;
 fh=GRffGf2gBP1qUU82NxwGu9DOSk07uIU+nlY/FV9K788=;
 b=K3+uFr/GZfP+p2jwiDN0k+aD+9rZZ8Rz0S96/dZnhvv1jfxBW0++0pS5vvqtLhOWxE
 8o0BGLPOGUcTX6Bn4VDxnbsxLAucuLdyJh1p/jwz4Qu6oLfOZt0MEpW3sKVrI/pOaOS4
 A+S3ZrshPT2JQHlzD9ED/phjRT/YY8n+aqf1KAg3bhx7K0vuiXN9YT1stSbuU2FmAzln
 QaoMvxn+dKLpBoHnwUKFXZ/XXLS7SQ/WnlvLfiXhJHXTtZGrsABuL6H0vf1zecYCWCnk
 p8O9tLPGdUdyN9N4lK3nNlufkxMHQjMjymHvBziJzOgsdtrRjQ97JsXZ8IOGgsqCXxk7
 0xWA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797822798; x=1798427598; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=qVVIVQjH5XLZ6t7qFIxFWboO5fE/jO8FMNZIFO+CP48=;
 b=nioHQRNBUmBSameDjbd0KcGoVDYUIz6rWpNktNoJ4DtswFqlt5Yhrfn7UewML03Yd6
 tajtgePoOoaX8zW4n6f3LMy8F+2WbX4f2Cazy2c2ouAqSvkS1/VIDxOxyw25O9KGRqoz
 dXme9M7DmRG+WE3dBISJCZqpK3Cs6QvLyx3ZI8suAae3gAz0rms8lkaMlKyWXNVHSq/V
 sx5O6uQUMXQ0m/WmoSzOKce9LWGLPlIfW6DOABma3g7XcCdGicpCzRn6wEiditKbKQBg
 kBOsA8fHqVKb/T9tLshF0GeSNJPB0Xum5SlpT2+uBqOWmbGez9QL/LGg2antT8ENHORl
 dhEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797822798; x=1798427598;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=qVVIVQjH5XLZ6t7qFIxFWboO5fE/jO8FMNZIFO+CP48=;
 b=1Rt797lqCoKPw6yO5YMXxVvDrqGhviXNs1la1sw+ef1cUrgDpr0Vy67G+MT43IYNuq
 poQemg41zwST5kvhcetFvC0KlBzR4wLFIXWSnL1dCcPoC1JyeBUmRl+OSB5CvxEKcqx7
 wmCq6ZCtvEa6gE/dKRuBcfSvuBZDX+G5jpFiSz9W+actBZ5wMVNyJ0BGPBqeYl4081XJ
 ArvnNPeR5R7FufG+yNx0uanMnZiPp1/Ak+dSeZhITumDzx4y2FfU3zQCm9umrhD+wqE2
 ZJZgZtA4uSWPTwI8fEVgF23LfMV+kDshy8LTBssZ+XLkmiT6OMgPkV/4nP7+nsCnr+RV
 lMMg==
X-Forwarded-Encrypted: i=1;
 AL+hErHt0OL1buvhJvRlS1Gb/pKwReW84tl3mqbEGjfFwrf1uis5WImaahwNVdF4v8idZ00PoEeI0sSVmTA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGcdeGPynOcj3Nk8GcgS4qGfE48EiPzu1oArn0ErdTAuzUwg8H7
 bpm0P8YL6yoeXKm6MNK0CR2brnEAhEciAx9v6SB53wbvxFnPQZNgmKnHBfF9BUIEC0bgx7r/1X+
 XWjamrHGaorCPbKLACrqFm0fC+8sEGgA=
X-Gm-Gg: AZFdTZdXMngskV+DHxv26jp+bckna4oQGNnxBJwiJaiEVP0g5dKmKRjWx43g/yLdYeH
 9WBGL9s9j/4KKNLweenfZO53OiTRm/UYUG6nVwuKUqlQEBZa7d57lZKeklg2LEP7SmGEf9rYzQ8
 a801ogboipf8NXBwOflsPqgQstCHWClnbbodQDsRZacFuhCJhbJJwWBstB2tGiUPudSpGqdHQil
 7yJqcz/ybPJpSJFwlcfuQCiwoLeWqnN5l0xX6koCgP0JDkTcOBABY+ErEHtsZtXafqoWNRhKeVl
 9oyJOYBvw6AGvRrAqXrrJKDZGB5N79Jy33jZ0Dwxu2NRkiQ5/fgCtIA07PYyUEe+7fF8SbRgu5A
 cTkkRfgePb/u3T9788Mu2SbMeeUOdmGNuNKa9rLxJf1N7/WQ9CYV9wVi4tgeRCJOGRsFm427qAN
 RfiUXGMDDvpxzqhj8faM35oINqJFPtPxB7WlV0WgAW4cz0bgLQwg==
X-Received: by 2002:a05:6830:60ce:20b0:866:5cf7:d32a with SMTP id
 46e09a7af769-8665cf7d42dmr2043465a34.19.1797822798305; Sun, 20 Dec 2026
 19:13:18 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261220102128.1492541-1-wirsbf@gmail.com>
 <20261220102128.1492541-2-wirsbf@gmail.com>
In-Reply-To: <20261220102128.1492541-2-wirsbf@gmail.com>
From: Qiang Yu <yuq825@gmail.com>
Date: Mon, 21 Dec 2026 11:13:06 +0800
X-Gm-Features: Aa3M54ofFLGjva5699vCvMqLYdBLYqHxwXDO0rFlggL_U4wSBOIsNJpimq5h5Tw
Message-ID: <CAKGbVbt0uNgbYsJ-ovCt1Z_ZKcy9M9p73DV6+95ttFA7hTE4vw@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] drm/lima: fix NULL entity dereference in error
 task dump
To: Li Sheng <wirsbf@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 dri-devel@lists.freedesktop.org, lima@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 20, 2026 at 6:21=E2=80=AFPM Li Sheng <wirsbf@gmail.com> wrote:
>
> lima_sched_build_error_task_list() derives the lima_ctx from
> task->base.entity, but since commit 96c7c2f4d5bd ("drm/scheduler: set
> entity to NULL in drm_sched_entity_pop_job()") the entity is cleared
> before the job runs, so a timed-out job oopses when error task dumping
> is enabled. Before that commit the ctx could already be freed, as
> lima_ioctl_gem_submit() drops its reference right after queuing.
>
> Record pname and pid in lima_sched_task at submit time and use them
> instead.
>
> Fixes: b78edd46f6a9 ("drm/lima: save task info dump when task fail")
> Cc: stable@vger.kernel.org
> Signed-off-by: Li Sheng <wirsbf@gmail.com>
> ---
>  drivers/gpu/drm/lima/lima_drv.c   |  3 +++
>  drivers/gpu/drm/lima/lima_sched.c | 17 ++++++-----------
>  drivers/gpu/drm/lima/lima_sched.h |  5 +++++
>  3 files changed, 14 insertions(+), 11 deletions(-)
>
> diff --git a/drivers/gpu/drm/lima/lima_drv.c b/drivers/gpu/drm/lima/lima_=
drv.c
> index 9a0eb1092..ad6536707 100644
> --- a/drivers/gpu/drm/lima/lima_drv.c
> +++ b/drivers/gpu/drm/lima/lima_drv.c
> @@ -154,6 +154,9 @@ static int lima_ioctl_gem_submit(struct drm_device *d=
ev, void *data, struct drm_
>                 goto out1;
>         }
>
> +       strscpy(task->pname, ctx->pname, sizeof(task->pname));
> +       task->pid =3D ctx->pid;
> +
>         submit.pipe =3D args->pipe;
>         submit.bos =3D bos;
>         submit.lbos =3D (void *)bos + size;
> diff --git a/drivers/gpu/drm/lima/lima_sched.c b/drivers/gpu/drm/lima/lim=
a_sched.c
> index 9a1e6b9ec..5e418ed39 100644
> --- a/drivers/gpu/drm/lima/lima_sched.c
> +++ b/drivers/gpu/drm/lima/lima_sched.c
> @@ -277,11 +277,6 @@ static void lima_sched_build_error_task_list(struct =
lima_sched_task *task)
>         struct lima_ip *ip =3D pipe->processor[0];
>         int pipe_id =3D ip->id =3D=3D lima_ip_gp ? lima_pipe_gp : lima_pi=
pe_pp;
>         struct lima_device *dev =3D ip->dev;
> -       struct lima_sched_context *sched_ctx =3D
> -               container_of(task->base.entity,
> -                            struct lima_sched_context, base);
> -       struct lima_ctx *ctx =3D
> -               container_of(sched_ctx, struct lima_ctx, context[pipe_id]=
);
>         struct lima_dump_task *dt;
>         struct lima_dump_chunk *chunk;
>         struct lima_dump_chunk_pid *pid_chunk;
> @@ -294,15 +289,15 @@ static void lima_sched_build_error_task_list(struct=
 lima_sched_task *task)
>         mutex_lock(&dev->error_task_list_lock);
>
>         if (dev->dump.num_tasks >=3D lima_max_error_tasks) {
> -               dev_info(dev->dev, "fail to save task state from %s pid %=
d: "
> -                        "error task list is full\n", ctx->pname, ctx->pi=
d);
> +               dev_info(dev->dev, "fail to save task state from %s pid %=
d: error task list is full\n",
> +                        task->pname, task->pid);
>                 goto out;
>         }
>
>         /* frame chunk */
>         size =3D sizeof(struct lima_dump_chunk) + pipe->frame_size;
>         /* process name chunk */
> -       size +=3D sizeof(struct lima_dump_chunk) + sizeof(ctx->pname);
> +       size +=3D sizeof(struct lima_dump_chunk) + sizeof(task->pname);
>         /* pid chunk */
>         size +=3D sizeof(struct lima_dump_chunk);
>         /* buffer chunks */
> @@ -340,14 +335,14 @@ static void lima_sched_build_error_task_list(struct=
 lima_sched_task *task)
>         chunk =3D (void *)(chunk + 1) + chunk->size;
>         memset(chunk, 0, sizeof(*chunk));
>         chunk->id =3D LIMA_DUMP_CHUNK_PROCESS_NAME;
> -       chunk->size =3D sizeof(ctx->pname);
> -       memcpy(chunk + 1, ctx->pname, sizeof(ctx->pname));
> +       chunk->size =3D sizeof(task->pname);
> +       memcpy(chunk + 1, task->pname, sizeof(task->pname));
>         dt->num_chunks++;
>
>         pid_chunk =3D (void *)(chunk + 1) + chunk->size;
>         memset(pid_chunk, 0, sizeof(*pid_chunk));
>         pid_chunk->id =3D LIMA_DUMP_CHUNK_PROCESS_ID;
> -       pid_chunk->pid =3D ctx->pid;
> +       pid_chunk->pid =3D task->pid;
>         dt->num_chunks++;
>
>         buffer_chunk =3D (void *)(pid_chunk + 1) + pid_chunk->size;
> diff --git a/drivers/gpu/drm/lima/lima_sched.h b/drivers/gpu/drm/lima/lim=
a_sched.h
> index 1a08faf8a..b6ee5294f 100644
> --- a/drivers/gpu/drm/lima/lima_sched.h
> +++ b/drivers/gpu/drm/lima/lima_sched.h
> @@ -6,6 +6,7 @@
>
>  #include <drm/gpu_scheduler.h>
>  #include <linux/list.h>
> +#include <linux/sched.h>
>  #include <linux/xarray.h>
>
>  struct lima_device;
> @@ -31,6 +32,10 @@ struct lima_sched_task {
>
>         /* pipe fence */
>         struct dma_fence *fence;
> +
> +       /* debug info */
> +       char pname[TASK_COMM_LEN];
> +       pid_t pid;
>  };
Save process name and pid per task will cost normal usage performance.
Better moving the debug info in lima_ctx to lima_vm as lima_vm is still
kept per task.

>
>  struct lima_sched_context {
> --
> 2.56.1
>
