Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 440E1606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 08:44:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JZ+bpg5w
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9352B10E1A5;
	Mon, 21 Dec 2026 08:43:59 +0000 (UTC)
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com
 [209.85.210.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CD4D310E121
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 08:43:52 +0000 (UTC)
Received: by mail-ot1-f54.google.com with SMTP id
 46e09a7af769-8643d4fae53so1501179a34.2
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 00:43:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797842631; cv=none;
 d=google.com; s=arc-20260327;
 b=kTKSfr380TJYJhhdx98dPQ5GgA8wJ+/WEjpllKD9DUBnj5UluqAkJZhKpIH678/Tcx
 5p7H2cH65zQcj3VKGENdEgwbMUfw/srBluh4GYwq/v59YMorD8GPE3MRmgBr6rT0jD+G
 qF/F8TAWj21yambV+9krvHASfd5mcSeLKqVKGFSTYLTYYLGK/s1csQo1jP6WrhCspfNx
 jRA78JHtB2uYGSVfCNqPWsgECB1+j7yGHnIDRksVTc8ipI6zVCPwWeq4T+ofhJdsipU/
 PxAaSwoG0IrEJFkazK1UJfiovyvNGQBU7ezlMfnC4ZRAI//c/ZiULC6DCk5kWzXX4zrI
 cV/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=orMOIyok7kRDOvBvys3mlNN/zVB1loDVlmW0xEXowk4=;
 fh=xkjtYO9M6ljErhGVlEybbePKFF+J1cj0WEj1xsLPRe8=;
 b=XZfBDnNBHjd2Te/cj8ptJmAo7C+x3M5M2GUnlSGXCwPgmcXsjLC9/Gak8sdyhjv3ov
 NgUsgbFhdj4rEH/vCY3YR6XRa17qDSrVUqGmy+/m4omLl9btuTT/6emW3bnmyytrxgVt
 p6n4OZpTJXh+ckOZ58RtciWpEH3YMiiZZL8TAmPQqfTtXbOlSgeAuNCUILfTSrFTVqwx
 eYP5nhjdZ+exb2nzg/yQKPWqgKCsoasyBGikyhD7Pf0OM+5sDGFtq1HrACrNAcieMevk
 8Yzm4uRRHpP5zntuU3cr4oPHWoYIS6+H3B6/qSSGwvGphRg3eZBf7NHl9al5F2LAHUQl
 oNvQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797842631; x=1798447431; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=orMOIyok7kRDOvBvys3mlNN/zVB1loDVlmW0xEXowk4=;
 b=JZ+bpg5wN6Onei8MIHQe0gdBpOwveqD0IHH8R2d1Kvs0uWtIUZ4QtZA1mWU5t+XE0V
 YO6UVXlzkjErDoij5LgPwf7tmEMX0Gk9z6pTNJU+4KcgmfSfXiQR7dGceRAK+R92gPGq
 FwanHm6lBSKcsWZDEzSbqEIfmIn46rfbLK2fcdI1bpCO5tus55htnrgt2B63E+NS9AMp
 ri7VpJZZqZc+7nQbTh7FbozlOgMs6X5pF9QyylMW8JPrQ9WcYdRgd+vY1tQRPQi83oAy
 Lwgj9onBToEX9yG3ZDOm6fhAeE0CYCbk2yQQKQUCbqx8jmbH2x60I2Tb3o78A4pdOS1m
 +Jmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797842631; x=1798447431;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=orMOIyok7kRDOvBvys3mlNN/zVB1loDVlmW0xEXowk4=;
 b=hz7tKe5EM4k7MrBPRN5HLJhGu3qfN8jiI+kVrLO+ZunTmYAYc20pdEElipYJrRKLZo
 0fMylZVUuW47tx35OQwa3UTzVcxof5aoLH2lPvwSubRybIxmVPLZ4zmDBJQLFr9Dq6kJ
 +zheZR6SAKwzJjzUM6RQHvraguEbmgRMLlPcTXX01dbPAsPojOy3iDi+Zz5GYZPt8Crd
 +yuWm/tZHCtHB7yYOQyVgoWvWL53MSIMtodtfMpAbaKZW0J9hihyHVSDe8bdTnPq3G9R
 QNjPoVBVIHxdQppGmSymKFI4l9Qgkqy7yonJii1jqq5MdKi0Bnlzk3U/eiuapnU+PtkO
 HsvQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEtY34impV1xRrsU01YDSRqR7hT4mxB7Oe+oitOo/p3Pc51ZJUM2hEwMAwU65NLrCx9948lf4/fDZI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFHVcs60UW/XtvyVvXHnrI1g3d9zpJvKnYY0OL70HgSlv1uzbXH
 Yw72r2VBAaoKGOnggMUPaIUjMlylWevHvMMcMfcri/pTwRIbwNx9gW0nrzdWVlvRU3DU/jX/78S
 FLC0QLqSiXRqvDk3bscEoVLWZsOF9R4M=
X-Gm-Gg: AZFdTZdUFW5+OgH1rfSWYBG/EEguG7+4RG3vZFcqhCrxW1ZJrarSk9ckGyzU2C57PJo
 d65qeJzGBmj6aI/gfZLtL92JbrWRF8e1ApWFs70l4Ki5j4LFeb3TSgJzXdHvyO0TEinGvQTKRTg
 SCsHc8UJ9AESiorG4VAlN6sI5FKeOSOXuVfO44gHe/WjAdEc4r28tVFdqBmXuV6suFSYWxpOQBC
 mVuBsQldl5X1MRYVuOuNFyhmr+S7Yd0w3NNv51+xWggFQFdg+kXLpQRR+I6aCJpAwSPtqVzBcMe
 KhhRzxqJsvEusywMI1le+1dkpNaZ6Z/JrQfLFIGuk73ycPvyYwyYcFoL/gLDW8J0vPrA4l2sxmZ
 stkhTMTvtz6WUJOegwgYM8suGkFo0bxi9T/opMcsdGx3jeaEk8kw8HiScEhPmURIL+KLDeNhO/U
 Vd/YCF667VFXDgkNu/VUY=
X-Received: by 2002:a05:6820:6ae4:b0:717:da:ba24 with SMTP id
 006d021491bc7-72ee962ae4fmr3936276eaf.76.1797842631409; Mon, 21 Dec 2026
 00:43:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261221044404.1858030-1-wirsbf@gmail.com>
 <20261221044404.1858030-2-wirsbf@gmail.com>
In-Reply-To: <20261221044404.1858030-2-wirsbf@gmail.com>
From: Qiang Yu <yuq825@gmail.com>
Date: Mon, 21 Dec 2026 16:43:40 +0800
X-Gm-Features: Aa3M54p6G9zSSBRk7LhMoWI4BFc4zWoh8BQ1qP1LgnRnFziMbeyZO9GRv5iqeSI
Message-ID: <CAKGbVbvN7uA0dcPz+2O7WXgYqDBB2Q9nHHeF6JSGJvsRn7Mgbg@mail.gmail.com>
Subject: Re: [PATCH v4 1/2] drm/lima: fix NULL entity dereference in error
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

On Mon, Dec 21, 2026 at 12:44=E2=80=AFPM Li Sheng <wirsbf@gmail.com> wrote:
>
> lima_sched_build_error_task_list() derives the lima_ctx from
> task->base.entity, but since commit 96c7c2f4d5bd ("drm/scheduler: set
> entity to NULL in drm_sched_entity_pop_job()") the entity is cleared
> before the job runs, so a timed-out job oopses when error task dumping
> is enabled. Before that commit the ctx could already be freed, as
> lima_ioctl_gem_submit() drops its reference right after queuing.
>
> Move the pname and pid debug info from lima_ctx to lima_vm, which is
> already referenced for the lifetime of each task, and read them from
> task->vm in lima_sched_build_error_task_list(). This avoids any
> per-task submission overhead and initializes the fields before the VM
> is exposed to userspace.
>
> Fixes: b78edd46f6a9 ("drm/lima: save task info dump when task fail")
> Cc: stable@vger.kernel.org
> Suggested-by: Qiang Yu <yuq825@gmail.com>
> Signed-off-by: Li Sheng <wirsbf@gmail.com>
> ---
> v3 -> v4:
> - Move pname and pid from lima_ctx to lima_vm (and initialize in
>   lima_vm_create()) instead of copying them into lima_sched_task on
>   submit, as suggested by Qiang Yu. This also fixes the data race on
>   lima_ctx_create() initialization reported by Sashiko.
>
>  drivers/gpu/drm/lima/lima_ctx.c   |  4 ----
>  drivers/gpu/drm/lima/lima_ctx.h   |  5 -----
>  drivers/gpu/drm/lima/lima_sched.c | 18 +++++++-----------
>  drivers/gpu/drm/lima/lima_vm.c    |  4 ++++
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
> diff --git a/drivers/gpu/drm/lima/lima_vm.c b/drivers/gpu/drm/lima/lima_v=
m.c
> index c1b75b15c..c6058ba32 100644
> --- a/drivers/gpu/drm/lima/lima_vm.c
> +++ b/drivers/gpu/drm/lima/lima_vm.c
> @@ -1,6 +1,7 @@
>  // SPDX-License-Identifier: GPL-2.0 OR MIT
>  /* Copyright 2017-2019 Qiang Yu <yuq825@gmail.com> */
>
> +#include <linux/pid.h>
>  #include <linux/slab.h>
>  #include <linux/dma-mapping.h>
>
> @@ -223,6 +224,9 @@ struct lima_vm *lima_vm_create(struct lima_device *de=
v)
>
>         drm_mm_init(&vm->mm, dev->va_start, dev->va_end - dev->va_start);
>
> +       vm->pid =3D task_pid_nr(current);
> +       get_task_comm(vm->pname, current);
> +
This better to be at lima_drm_driver_open(). Because lima_vm_create will be=
 used
to create empty vm when driver load time.

>         return vm;
>
>  err_out1:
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
