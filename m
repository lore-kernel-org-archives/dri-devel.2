Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ED54606A684
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 03:08:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ffADEETg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0763110E5B1;
	Wed, 23 Dec 2026 03:08:32 +0000 (UTC)
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com
 [209.85.210.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8D5B710E03F
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 03:08:25 +0000 (UTC)
Received: by mail-ot1-f45.google.com with SMTP id
 46e09a7af769-8633b750a12so846534a34.2
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 19:08:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797995304; cv=none;
 d=google.com; s=arc-20260327;
 b=n1Ad4yXn/WT72t03mNAbiEOad/rcXIaqwvP5T6ra3O7twR387EMydtnWpxaylkq1+O
 c8YTkN2FTpnrHHr1+DhEo+tW+Iu7en0fv1sT+iEL9jnirmDRN6k+6iMN7ka6zIOPlpJO
 0hPACv88eoW0P8JFHLEH9Mm9wHbSGn1Bf9LhLoIs7WEC2q2a3AQZjTUcewOhCfMxAWp4
 l5vi9gHiIAPDBMeLz4TiJd9anmP3iL2G3gaQGT43A8FX4n4W6O46/Z4alRD1g2qf7cRW
 dstmFQdDg5+1P4AARhXjpgLcBQWoz0lwuJk1mePHpbeiSpmngx4EcbR3WKXAVpCTYCLt
 7XVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=woYCKAQpWYc3UXf2WsQGIYUl5VDKCZYlrf8Gk/ORf0c=;
 fh=/2KyxtRqLxMn/9imSqZ0agVfQCPU/Y9LDbq7S3UdMGk=;
 b=h1XIZ9Cz94HfTvCVCAq1X0DnJTZuXZJC27apQxEQELhcGy/a8nXtxM5xBRvtvjtajY
 IVeCJ+RtDyErH8PC860JXLlMJQ6F7URkMb+ljsbA0pAOmLfs5UrqTgBuba6hgDDKXwyF
 NmYudzNhDAKJEKwNj5z88eby7FAFZ+qJAbFFrQF+QwbIGTe0K8f+SroGMAU5V5zYMUa8
 FUR/0JOqQG3s9LCXnseV4zCautboRSjSuwmF39LgHC6Ogv0RKHC68/Lkf1nTjsWLCSLJ
 O97OSf21dLXDWpeSe07DOriAfJ1fbcrXblTNEnzZ449kg4qCaM+/h7W9pR7AoxVKKKtM
 7geg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797995304; x=1798600104; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=woYCKAQpWYc3UXf2WsQGIYUl5VDKCZYlrf8Gk/ORf0c=;
 b=ffADEETg+vezOIF3jC+Kdwl6ZAAYb+E+2ShfZBxNKDNzZPOqMDP/NslC0TIElVgIRe
 2UmJwn9kjNQjTXbmV/FYM5fZ2MOXrcHyY0hFTk9x0EX3bYUIOrJFqn6wocAvN42g4uc8
 Bdm5j3EI6g1bE3TJfpjjPdgRk3aHwmRYOIGGeXEyd7lxBRY9vgqmqxZqZnWMweJIC108
 dV7j28FSWrsIpNoryNTtsRYc86ngg4UvPl+XAGXvW20XcZIk67MamCWj40MIoZJupKcZ
 TYdQaV/MqFI4k3/ijAfpFG+OfUAq5OdNKCyccjHwqY6AW15lK09eCFr4qMPcZvEkyZfq
 dbew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797995304; x=1798600104;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=woYCKAQpWYc3UXf2WsQGIYUl5VDKCZYlrf8Gk/ORf0c=;
 b=tiwEB+9HZKacYHvdXpb4f6sm27hZ7bc3JurrBqG6SdDmo70cDHDgGXtK6P9kP0BWtr
 lJGfYXt9b5mNqqYx3/V0yYwNUoPMZVrFj8DzyYGBehkhdBUgS4rsydyetKj+8GU9Q2we
 W4hgv/YTOpCzQxDEO7VAeFyrvDNc7GkYvu4U/aVXiU2DIKd97wEusXjq/BZz26ykrGgK
 64UYnpRXp/bpphy4nbivuptC/EjtkJ2VUuOZegW+QTCNXULixR3Hx0iJYwJfWo4EZ4CG
 PHH4POdKB2YbhxVueAKMq5YlvaCpQn0vFmEdJ9Vbras4O3ms6mVekQabBLF0nhdKoVxA
 7NWg==
X-Forwarded-Encrypted: i=1;
 AL+hErGwkKyFgPcSvI5G4rZ14dsV5HhwKZqsDoVNHCpsG3L2dV6iZ3/QNDtMmHYDFyAEgt7FmbRmDku4/k0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHbaSdhfYkpwkS47lds9N5M+miBCvMKZxnzgFKm8nRstKtn8gS1
 Dkoj/BdW1cE3235hXR+xmTgctdmtaJf5l2Pu4dlbwC8CrFJ/ziX7Rrkx7gidCht8Ss3LobK5tJ9
 wGJVc0Nfg1anCf2EUqSyBdJcNi0UK3Ic=
X-Gm-Gg: AZFdTZezDuyy8+nj+sc7TknStrl1CZXn2y1U2NfvG+7gC1llJWOdUFMuFkjCtQrZZt8
 I9JiuuLOMRKvI0P+3h/L9hsi1ODykjJ3p3kyA5quFI501djkoZ88WwYH4pFZhSJguXB7iwYhSOn
 94TVZ3Rz/vTGUjPmJvRBpkCepuF1SahzFADH/vSMZGohGWY/4uiKPFqlcW+FK/WfkS8P852eCnP
 So9+5wuLfFRsPySk3fvItZSWANk+6dhUgL4/ovh/81YAk7M8WgU5R8jC0EsIqEiLHd+NALBd2Qz
 3UVKyCaViCA3PuXfIF1cISHlaN9WmfFhqOnIDjYnj3GHWxbFZMMwSunPgzcR+CZy0nHLBrzEeZS
 vs40TcsuhjcAr1LdUNRzCZM83APUjR/NNEOgpp/3Xum71z+3wjaljo5j2Lf8LYJbm+TX4l6YbzH
 MtUtZEBdUCia9SyRPGPJRuiw==
X-Received: by 2002:a05:6830:44a6:b0:866:58b0:e6bb with SMTP id
 46e09a7af769-8668405b402mr3449453a34.27.1797995304211; Tue, 22 Dec 2026
 19:08:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261221101637.2175315-1-wirsbf@gmail.com>
 <20261221101637.2175315-2-wirsbf@gmail.com>
In-Reply-To: <20261221101637.2175315-2-wirsbf@gmail.com>
From: Qiang Yu <yuq825@gmail.com>
Date: Wed, 23 Dec 2026 11:08:13 +0800
X-Gm-Features: Aa3M54pZr6s7HdJNo-_FR6eWLwIYom7r2YbVGYIavgNOm2g7a5K0sqkQKvlxpaA
Message-ID: <CAKGbVbs4oHfc7CW-5JcRZzyT=kXBZAe_vyezHqCKNA9M9xSj5g@mail.gmail.com>
Subject: Re: [PATCH v5 1/2] drm/lima: fix NULL entity dereference in error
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

Reviewed-by: Qiang Yu <yuq825@gmail.com>

On Mon, Dec 21, 2026 at 6:16=E2=80=AFPM Li Sheng <wirsbf@gmail.com> wrote:
>
> lima_sched_build_error_task_list() derives the lima_ctx from
> task->base.entity, but since commit 96c7c2f4d5bd ("drm/scheduler: set
> entity to NULL in drm_sched_entity_pop_job()") the entity is cleared
> before the job runs, so a timed-out job oopses when error task dumping
> is enabled. Before that commit the ctx could already be freed, as
> lima_ioctl_gem_submit() drops its reference right after queuing.
>
> Move the pname and pid debug info from lima_ctx to lima_vm, which is
> already referenced for the lifetime of each task, initialize them in
> lima_drm_driver_open() before exposing the VM to userspace, and read
> them from task->vm in lima_sched_build_error_task_list(). This avoids
> per-task submission overhead and leaves the driver-load empty_vm
> untouched.
>
> Fixes: b78edd46f6a9 ("drm/lima: save task info dump when task fail")
> Cc: stable@vger.kernel.org
> Suggested-by: Qiang Yu <yuq825@gmail.com>
> Signed-off-by: Li Sheng <wirsbf@gmail.com>
> ---
> v4 -> v5:
> - Move vm->pid and vm->pname initialization from lima_vm_create() to
>   lima_drm_driver_open() so it does not run for empty_vm at driver load
>   time (Qiang Yu).
>
> v3 -> v4:
> - Move pname and pid from lima_ctx to lima_vm (and initialize in
>   lima_vm_create()) instead of copying them into lima_sched_task on
>   submit, as suggested by Qiang Yu. This also fixes the data race on
>   lima_ctx_create() initialization reported by Sashiko.
>
>  drivers/gpu/drm/lima/lima_ctx.c   |  4 ----
>  drivers/gpu/drm/lima/lima_ctx.h   |  5 -----
>  drivers/gpu/drm/lima/lima_drv.c   |  4 ++++
>  drivers/gpu/drm/lima/lima_sched.c | 18 +++++++-----------
>  drivers/gpu/drm/lima/lima_vm.h    |  5 +++++
>  5 files changed, 16 insertions(+), 20 deletions(-)
>
> diff --git a/drivers/gpu/drm/lima/lima_ctx.c b/drivers/gpu/drm/lima/lima_=
ctx.c
> index 68ede7a72..c3f993378 100644
> --- a/drivers/gpu/drm/lima/lima_ctx.c
> +++ b/drivers/gpu/drm/lima/lima_ctx.c
> @@ -1,7 +1,6 @@
>  // SPDX-License-Identifier: GPL-2.0 OR MIT
>  /* Copyright 2018-2019 Qiang Yu <yuq825@gmail.com> */
>
> -#include <linux/pid.h>
>  #include <linux/slab.h>
>
>  #include "lima_device.h"
> @@ -28,9 +27,6 @@ int lima_ctx_create(struct lima_device *dev, struct lim=
a_ctx_mgr *mgr, u32 *id)
>         if (err < 0)
>                 goto err_out0;
>
> -       ctx->pid =3D task_pid_nr(current);
> -       get_task_comm(ctx->pname, current);
> -
>         return 0;
>
>  err_out0:
> diff --git a/drivers/gpu/drm/lima/lima_ctx.h b/drivers/gpu/drm/lima/lima_=
ctx.h
> index 5b1063ce9..95cdb305f 100644
> --- a/drivers/gpu/drm/lima/lima_ctx.h
> +++ b/drivers/gpu/drm/lima/lima_ctx.h
> @@ -5,7 +5,6 @@
>  #define __LIMA_CTX_H__
>
>  #include <linux/xarray.h>
> -#include <linux/sched.h>
>
>  #include "lima_device.h"
>
> @@ -13,10 +12,6 @@ struct lima_ctx {
>         struct kref refcnt;
>         struct lima_device *dev;
>         struct lima_sched_context context[lima_pipe_num];
> -
> -       /* debug info */
> -       char pname[TASK_COMM_LEN];
> -       pid_t pid;
>  };
>
>  struct lima_ctx_mgr {
> diff --git a/drivers/gpu/drm/lima/lima_drv.c b/drivers/gpu/drm/lima/lima_=
drv.c
> index 9a0eb1092..99f533fd8 100644
> --- a/drivers/gpu/drm/lima/lima_drv.c
> +++ b/drivers/gpu/drm/lima/lima_drv.c
> @@ -3,6 +3,7 @@
>
>  #include <linux/module.h>
>  #include <linux/of.h>
> +#include <linux/pid.h>
>  #include <linux/platform_device.h>
>  #include <linux/uaccess.h>
>  #include <linux/slab.h>
> @@ -225,6 +226,9 @@ static int lima_drm_driver_open(struct drm_device *de=
v, struct drm_file *file)
>                 goto err_out0;
>         }
>
> +       priv->vm->pid =3D task_pid_nr(current);
> +       get_task_comm(priv->vm->pname, current);
> +
>         lima_ctx_mgr_init(&priv->ctx_mgr);
>
>         file->driver_priv =3D priv;
> diff --git a/drivers/gpu/drm/lima/lima_sched.c b/drivers/gpu/drm/lima/lim=
a_sched.c
> index 9a1e6b9ec..2457286f1 100644
> --- a/drivers/gpu/drm/lima/lima_sched.c
> +++ b/drivers/gpu/drm/lima/lima_sched.c
> @@ -277,11 +277,7 @@ static void lima_sched_build_error_task_list(struct =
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
> +       struct lima_vm *vm =3D task->vm;
>         struct lima_dump_task *dt;
>         struct lima_dump_chunk *chunk;
>         struct lima_dump_chunk_pid *pid_chunk;
> @@ -294,15 +290,15 @@ static void lima_sched_build_error_task_list(struct=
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
> +                        vm->pname, vm->pid);
>                 goto out;
>         }
>
>         /* frame chunk */
>         size =3D sizeof(struct lima_dump_chunk) + pipe->frame_size;
>         /* process name chunk */
> -       size +=3D sizeof(struct lima_dump_chunk) + sizeof(ctx->pname);
> +       size +=3D sizeof(struct lima_dump_chunk) + sizeof(vm->pname);
>         /* pid chunk */
>         size +=3D sizeof(struct lima_dump_chunk);
>         /* buffer chunks */
> @@ -340,14 +336,14 @@ static void lima_sched_build_error_task_list(struct=
 lima_sched_task *task)
>         chunk =3D (void *)(chunk + 1) + chunk->size;
>         memset(chunk, 0, sizeof(*chunk));
>         chunk->id =3D LIMA_DUMP_CHUNK_PROCESS_NAME;
> -       chunk->size =3D sizeof(ctx->pname);
> -       memcpy(chunk + 1, ctx->pname, sizeof(ctx->pname));
> +       chunk->size =3D sizeof(vm->pname);
> +       memcpy(chunk + 1, vm->pname, sizeof(vm->pname));
>         dt->num_chunks++;
>
>         pid_chunk =3D (void *)(chunk + 1) + chunk->size;
>         memset(pid_chunk, 0, sizeof(*pid_chunk));
>         pid_chunk->id =3D LIMA_DUMP_CHUNK_PROCESS_ID;
> -       pid_chunk->pid =3D ctx->pid;
> +       pid_chunk->pid =3D vm->pid;
>         dt->num_chunks++;
>
>         buffer_chunk =3D (void *)(pid_chunk + 1) + pid_chunk->size;
> diff --git a/drivers/gpu/drm/lima/lima_vm.h b/drivers/gpu/drm/lima/lima_v=
m.h
> index 3a7c74822..e0d237022 100644
> --- a/drivers/gpu/drm/lima/lima_vm.h
> +++ b/drivers/gpu/drm/lima/lima_vm.h
> @@ -6,6 +6,7 @@
>
>  #include <drm/drm_mm.h>
>  #include <linux/kref.h>
> +#include <linux/sched.h>
>
>  #define LIMA_PAGE_SIZE    4096
>  #define LIMA_PAGE_MASK    (LIMA_PAGE_SIZE - 1)
> @@ -36,6 +37,10 @@ struct lima_vm {
>
>         struct lima_vm_page pd;
>         struct lima_vm_page bts[LIMA_VM_NUM_BT];
> +
> +       /* debug info */
> +       char pname[TASK_COMM_LEN];
> +       pid_t pid;
>  };
>
>  int lima_vm_bo_add(struct lima_vm *vm, struct lima_bo *bo, bool create);
> --
> 2.56.1
