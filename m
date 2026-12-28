Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0252D606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 03:23:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cm0Sfch3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 60F7410E2FB;
	Mon, 28 Dec 2026 03:23:12 +0000 (UTC)
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com
 [209.85.210.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 57E2710E331
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 03:23:06 +0000 (UTC)
Received: by mail-ot1-f50.google.com with SMTP id
 46e09a7af769-86667bee4d4so2810607a34.2
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 19:23:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798428185; cv=none;
 d=google.com; s=arc-20260327;
 b=PWflK/I9K6tbKGrlMNp77soA1FiHxIhrxHDgRrE4+dPbsDy3K2xfMVNmUpQiGsF+iU
 0yxEIG8sCIezaXdN13/4ciFGuF5UvqfIZQpCSbIUz/xQ5EDPneXogOzp9mq9N6xjdO+9
 PuCpWtbQ2+LrJY5bQWRpZ37b2WB1HXKvbuOP8rCzK5UTrt7oR4zg1PlVxRP0EKXZ9jAt
 93dbXpXI0iEafRkLoQp6iuCTCV986koJ5VDRmQZUf5qFXKNzt2vb5UPwFBrYZf23q7nT
 OPzYrYB7J0OxQHGJyyE3JGTLkxgtpDmSkBB59OnvLNGRrvPiRVtOssFbvCINOp0vB+kW
 LlhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=EtdT6P+Dt7Bj9iojz07yXeAQ0kOaYbweXQ2X7qzrne0=;
 fh=mcjSpV0RQZs8ag8xQtyEGJiVuHEXU97FlfVFmHqzmPw=;
 b=MJfaS0YTsDRnDTiTEHom3pojnyIyuoT+Q8UT5+710j8c9kekHuI/CMPkYCGSrA/cEx
 t1ru0G/xJUNL2TN4TS0UTG7aBQGNCmkBUc14cEONKW8HKJUK/Zvx8zLNBCY/mtvV7LsL
 eiR8HZG1HRcdDNCav0fYWLNUhwFwpHRUYKBNPyKrhAeH/uYMK2iE6HoIf8gRVbsmVFin
 FKsCJSmAt7nHnO1YGs5DqWuGkwirQBeqnUTLKubsN62CNXzvEyjekzl+ciKemcbfl2vp
 0cer+wVHGUjCzPXBhMFK7M6cVF9Eaxj/W0aOjsX2GylTFeTsq9iFA5O7/yI8KjIHHtyU
 sgxQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798428185; x=1799032985; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=EtdT6P+Dt7Bj9iojz07yXeAQ0kOaYbweXQ2X7qzrne0=;
 b=Cm0Sfch30V+Z6HDYUfSG+WC3aqZjpT8POyXMux9P1/k4Ygf5xbtGLjt8Ptp7/6al1m
 SryIprjqQCp5I6r/VPi2YtfqAiX+W1rLS9Q4Zc7Y0/cTI3y5TzkJ44/YkHV11fKmpOgg
 SQcGXdgEwytct/qAbXUiGrNVtaUz/p01MQ81PnTyrKG4+cVQ0sNGyGKDX3V8BND8JoVg
 94tbBlxo0xzvMjgWJsV0GJ+dW1UquWev7zpiClV+S/zi4CpqPwkfESg6xHW6nCMU7q5/
 EDDrscmdz547OvBJ5wf62fqkL1flfoHJfVa7n8rN6ZQNtknOx4YBQX+68OlLzwvZ/VMx
 UJNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798428185; x=1799032985;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=EtdT6P+Dt7Bj9iojz07yXeAQ0kOaYbweXQ2X7qzrne0=;
 b=wvkZWy/MjKpuPUgP3U1ltaurySmt8C1zLk8shZhEBtW/L+m/9tTWytzqxz5nwWRf0Q
 7aOagj7Sj4rNGDWw/WNGKH8J05UJV6jrmBVuDFz9N8f7s5ZPIXAevqqqbJytv0C9H+wk
 GbifNIx5VIgJfUYM0aD4cT8PTpxep8udNDmCtxVHpt9dfBjkYelkMVGuK4QcNOoUVqfX
 y4b5E8c3+l+/qlDTuYalCrokI0idcU1UVYyaFHJSEyKJanUPxBPZvK+DyR0SUGb3MwNS
 r9KDqICqybHoLY1RXV1BJkSroCi2uyjsvHFCdX5EAIyssZexra7csRyclXHGH5M2GYbH
 FJLg==
X-Forwarded-Encrypted: i=1;
 AL+hErFhhsYmCdP+HBCNFsLKADOm3UcDxgWjQHgTqUL8/8eoE3VigWibVRk3BdUkWZEFOPE/u3dS+qz1eZM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHALX+zo7ozHiOOZswvLsHbMEshkExANNLwK72haX20N6hY+Gu4
 P3CEcNuqaZUy3eV/Mz60GX5YvtQ0QjcNEBkVFUJgbqQWPS/d5B5KmKnn7K6pOml29oMBXRUIpYf
 A4a5A1Sjzj2RedB+kxPgGiEeRMq1daHRFIH0SsOLjvA==
X-Gm-Gg: AZFdTZdKS63NJULpzNQ6DWQicuyd/RBRIrwCgaDCWNygFm1g8QnHBCQVy5EPPv/6O+S
 pStMSdMlNKAp8gm5gEHRfVqvJApaO40SveDf5LwFPElfdNUSND5cGsh3LdzZR9pEuNowQ62BWAk
 UaADG3tpCy7AFetFYW6Or+kW6Uf4YDmFoaKuqDg6oht/GgzfU4yspUIpw9J+3P5sBsq3+X4Rs3n
 /YFz4luUo5rc14PaztLZCWZ6GymksAHt24YEb5KS1cRMMQe0J7wrOamgEBDx1FuRtRvsXFtWsJV
 nYI3+kLs4xqjQSTRIoJSJax8xhFRo8/dQ0HaPq8EGOmlndW6m6xWH4LZE+RGgXNdluaDvHvq9vR
 cEYV4hNAwsfGHdkIl4vzsc/prXWtpXZR8o4Spnh1V5JXwPKoSMzMamOEpUWV8kMVt7mMAUBAeXv
 kRxVgOCc+XwkVhFx43aCI=
X-Received: by 2002:a05:6830:4120:b0:866:bd9c:b73d with SMTP id
 46e09a7af769-866bd9cb9b6mr9626693a34.25.1798428185105; Sun, 27 Dec 2026
 19:23:05 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261221101642.2175315-1-wirsbf@gmail.com>
In-Reply-To: <20261221101642.2175315-1-wirsbf@gmail.com>
From: Qiang Yu <yuq825@gmail.com>
Date: Mon, 28 Dec 2026 11:22:53 +0800
X-Gm-Features: Aa3M54qTLIX1QAg0l-HZXzCqnvODLNCU2C6o0fbs3hAtQsxYH9SOPwtn0jFe8qU
Message-ID: <CAKGbVbsUpCsScWiEeyG=uzPFyH+p8tXtCtMo8TC2afppRbTdgA@mail.gmail.com>
Subject: Re: [PATCH v3] drm/lima: disallow sharing heap buffers across VMs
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed-by: Qiang Yu <yuq825@gmail.com>

On Mon, Dec 21, 2026 at 6:17=E2=80=AFPM Li Sheng <wirsbf@gmail.com> wrote:
>
> Heap buffers are intended to be used by a single VM and task stream,
> and lima already rejects pinning, vmapping and mmapping them. However,
> they can still be shared with another VM through PRIME export (including
> importing it back into lima on the same device, which bypasses .pin())
> or legacy GEM flink/open. When a shared heap buffer grows, another VM
> can hit a scatterlist use-after-free in bo->base.sgt or a NULL pointer
> dereference on vm->bts[pbe].cpu.
>
> Reject exporting heap buffers in .export and reject adding a heap buffer
> to a second VM in lima_vm_bo_add() while keeping same-VM refcount
> increments working.
>
> Fixes: 6aebc51d7aef ("drm/lima: support heap buffer creation")
> Cc: stable@vger.kernel.org
> Suggested-by: Qiang Yu <yuq825@gmail.com>
> Signed-off-by: Li Sheng <wirsbf@gmail.com>
> ---
> v3:
> - Instead of serializing cross-VM heap expansion with bo->lock, disallow
>   sharing heap buffers across VMs via PRIME export or GEM flink/open, as
>   heap buffers are only intended for a single VM/task stream (Qiang Yu).
>   This also closes the cross-VM vm->bts[pbe].cpu NULL dereference noted
>   in v2.
> - Link to v2: https://lore.kernel.org/dri-devel/20261220105010.1509884-1-=
wirsbf@gmail.com/
>
> v2:
> - Resend after v1 was not received by the maintainer.
> - Keep lima_vm_map_bo() name instead of renaming to lima_vm_map_bo_locked=
(),
>   since it has a single caller and asserts bo->lock via lockdep.
>
>  drivers/gpu/drm/lima/lima_gem.c | 13 +++++++++++++
>  drivers/gpu/drm/lima/lima_vm.c  |  5 +++++
>  2 files changed, 18 insertions(+)
>
> diff --git a/drivers/gpu/drm/lima/lima_gem.c b/drivers/gpu/drm/lima/lima_=
gem.c
> index 97e1dc541..2a245adb4 100644
> --- a/drivers/gpu/drm/lima/lima_gem.c
> +++ b/drivers/gpu/drm/lima/lima_gem.c
> @@ -9,6 +9,7 @@
>  #include <linux/dma-mapping.h>
>
>  #include <drm/drm_file.h>
> +#include <drm/drm_prime.h>
>  #include <drm/drm_syncobj.h>
>  #include <drm/drm_timeout.h>
>
> @@ -178,6 +179,17 @@ static void lima_gem_object_close(struct drm_gem_obj=
ect *obj, struct drm_file *f
>         lima_vm_bo_del(vm, bo);
>  }
>
> +static struct dma_buf *lima_gem_prime_export(struct drm_gem_object *obj,
> +                                            int flags)
> +{
> +       struct lima_bo *bo =3D to_lima_bo(obj);
> +
> +       if (bo->heap_size)
> +               return ERR_PTR(-EINVAL);
> +
> +       return drm_gem_prime_export(obj, flags);
> +}
> +
>  static int lima_gem_pin(struct drm_gem_object *obj)
>  {
>         struct lima_bo *bo =3D to_lima_bo(obj);
> @@ -213,6 +225,7 @@ static const struct drm_gem_object_funcs lima_gem_fun=
cs =3D {
>         .open =3D lima_gem_object_open,
>         .close =3D lima_gem_object_close,
>         .print_info =3D drm_gem_shmem_object_print_info,
> +       .export =3D lima_gem_prime_export,
>         .pin =3D lima_gem_pin,
>         .unpin =3D drm_gem_shmem_object_unpin,
>         .get_sg_table =3D drm_gem_shmem_object_get_sg_table,
> diff --git a/drivers/gpu/drm/lima/lima_vm.c b/drivers/gpu/drm/lima/lima_v=
m.c
> index c1b75b15c..3ec9135ba 100644
> --- a/drivers/gpu/drm/lima/lima_vm.c
> +++ b/drivers/gpu/drm/lima/lima_vm.c
> @@ -109,6 +109,11 @@ int lima_vm_bo_add(struct lima_vm *vm, struct lima_b=
o *bo, bool create)
>                 return -ENOENT;
>         }
>
> +       if (bo->heap_size && !list_empty(&bo->va)) {
> +               err =3D -EINVAL;
> +               goto err_out0;
> +       }
> +
>         bo_va =3D kzalloc_obj(*bo_va);
>         if (!bo_va) {
>                 err =3D -ENOMEM;
>
> base-commit: 55a36ac33a2cf0f64477c5d51d10a70b7a7e39df
> --
> 2.56.1
