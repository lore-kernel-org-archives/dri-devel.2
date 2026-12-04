Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB6E2606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 14:42:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v1UkRnIO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4601E10E897;
	Fri,  4 Dec 2026 14:42:06 +0000 (UTC)
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com
 [209.85.161.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A8C2D112FD5
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 14:41:59 +0000 (UTC)
Received: by mail-oo1-f50.google.com with SMTP id
 006d021491bc7-6f42722a10cso17155eaf.2
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 06:41:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796395319; cv=none;
 d=google.com; s=arc-20260327;
 b=Abu5u1P9sag27c5dW5lM3c5FFtoApXe+wEdxqlkHMBz/bJWseJGlT0RUr5tkJXAtqN
 cMteop1V91n0u7Yo98m8cgsZguf1xPN9e86aIvYbKa3hjRbQuv/Eg5emWWIWZQHokhSF
 TMqQwQDxEORDwYZK8V1VLvXDaoDzLNcj2l0TZ8D5Xlg++zIKdQ7zuYLdCoLiNoh6EvLK
 ceg/Yuj8HGhtG7N6T+8ap3ywVf+kxUkQQainv43ndQ1F5kA5fn1lACSs/YC8Adm/cJp5
 dCCIdo8hLqN0foCYiU3TBOztQW778gd2ycNyzRbLwG8Ci93hIlSk9lYuM631HfE9TnvW
 z0hg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=/d4+EKZ7Y05XYEvobLsAw1erGBuXHqJY9NTjqz2AAAg=;
 fh=wWcIVk40PWZt6xxXqcugSfEgJHrmCZ781JyBA4pipj4=;
 b=J9xSVcv6dHqxEH25CjG6ukKj6kySnFso2lS/n34sNH6ZN4NHfLsv6dTkfUi6iERErw
 Mxw4L5fWUlcfwfsTEDUQbZb3fU92UXmOKyB5ykk/xRTA7ZqiEygJLJgD9BU0+8l+k+5n
 801oBkwyAaqHgt/4yMZ4Woccdd2y+c3LOYdecSYuZqGCnj/0h2DzXRYzlGNmavXYCRWC
 nv9kgu3ZengYtoVrPnGGvnKEBG4Vzdr095ZHBS0Aq+Vd5tnwMgom3EulTmgrXG94oPmj
 2t3+G2gdvvj7PkqK0OvKRhWjp3jKVSh2XriPHCMYL6qxyg3gCqoORrv8yjSOf5QyKPCs
 h9ag==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796395319; x=1797000119; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=/d4+EKZ7Y05XYEvobLsAw1erGBuXHqJY9NTjqz2AAAg=;
 b=v1UkRnIO81ASob9gmYGSivl3bWi2BYmcLVf9vfcUB4VouqvoIvSlicB6eZ0H6P0NN+
 RJkIXzkC+ulD5yFjizK/VRqYW2ZU81b2DJGTO9Iowi11FOnG/dXxlHPJZyFkaqUdRP0Z
 l8aWq8b62iscSbklkTrnZ4Ep5hpMO9iRIiFNtLICF4BZxWf2L3A2klink2alXz04ukHr
 t1CJTqaMB4Xdw/efNkQbtXvrc92G5iu2p+VyldZiG+r8zuWR8pNitlWz+E+wLk61mI91
 T2qoEaVskeTfCL0CLrFdLdQ7zkrU0LZTjNPMr8sZjAj6N2HxBr9CILeje8H6OZpv0zyH
 L8lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796395319; x=1797000119;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/d4+EKZ7Y05XYEvobLsAw1erGBuXHqJY9NTjqz2AAAg=;
 b=urPnYQskIYvNZJFaPOXiFkv+yiecTOIaYqWUVlYdN+By3U8nwxaip5VjUH2jnejh2l
 9R+AezVReBJVIUXfCpuCI5KanJBFIn8/j8rVUh8dXETqWOrjCJ2cGafNcRsU6uTRy4sG
 vn7zDCouG0ox/OEpLZu9sA8L3YgaKus2SWXBZsNKQRHJpCQ6W0krFhScyLc8xr0mMoYS
 tSBXlW+wAyTaWCjiraJPyEU84MBSmbHbyhYJQd/l5CpnooXLXS0BOCCQtPFyVC6j5kHE
 m/2bpAujUAvJ8Gi0lW4L7XGCY72cNSxh77oxUovkHRkJpPbczk8sjddwJx7xDgc7DoHy
 YWaA==
X-Forwarded-Encrypted: i=1;
 AL+hErEX1eawgb0EgFc09pa/4fbRBcispiSoRerzbbQpucCqamM7Fn0uztcVeMsHkavuQEVCm2Lhbgv+yZM=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9KFOoy3atl/hTe326ZUMh0ogMfHm9QShfgaHjjmivlrLfVTt/h
 +s6yqQQVaRDU+eRr5Lz+jQR3Bg3crQMTNHJ6cKWYsXxBIOqr121VQTpioMH3kGYHTZ1QXE4Z9Hh
 kBg8DJSb8l0sFQAPqnlR8xzJfgAEDgaI=
X-Gm-Gg: AZFdTZfKmuC8M4xrZCU9uJU9kp3EswltBzhzl7lLHXR3X09XlicK5ihpyIizH7I3gFn
 uC/zto/66R2mvFAJY3RCS8WBjP1npPIH78uDmGc+FJ3LkMY3w80qqApSq7WYIkaDFPCOckzalyp
 kVv4iELJlbn6QxLGvp5lJCfSoJ2uW3Bdh4FjCh7fKZoPqtzpXORHcJhpaG/PO0W3nhsWI7cTR/x
 w3L1ve1Ijy+/2dDpoDnQVS8CfgfY2tJJ8arelHRT8s2d+MPRUb0WGbfxKqGyuvMf8gyn1et38oh
 2jfOBgbDV0oKt205u26GWuuftNAp5Cb4rF1datm2Zhwhan/L/jWvqa9HslKhd14bDznwOSzQaMR
 y4Rv2jc4c6UcaRq48IarDVUISdXQvQfpUJnquluxIkzGggAu/JhDkoOdGJOQvNX2wGnYmkDhuQG
 k3bN++XFBS5NvenaRpSxR0yKwl3Apr8kpKbsdQucpePAhzcAphaTQyH2eCpN2D
X-Received: by 2002:a05:6820:a299:10b0:70d:73e2:ff02 with SMTP id
 006d021491bc7-71bf1f0d0b7mr2006758eaf.1.1796395318627; Fri, 04 Dec 2026
 06:41:58 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203-amdgpu_vm_update_funcs_cleanup-v1-0-bc9e80055e41@igalia.com>
 <20261203-amdgpu_vm_update_funcs_cleanup-v1-1-bc9e80055e41@igalia.com>
 <c965af38-e5db-407e-8fbb-c55fa9f0898d@amd.com>
In-Reply-To: <c965af38-e5db-407e-8fbb-c55fa9f0898d@amd.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Fri, 4 Dec 2026 09:41:46 -0500
X-Gm-Features: Aa3M54qxcf6waX0ssVwES2MIgpOTII1DfUAfHih3CgEJSEIgxm4VG7bfjEJSXHE
Message-ID: <CADnq5_P-ObEhWFviuiaPVugCaKwkmht-qb=nk_MQ_7-ECj9skg@mail.gmail.com>
Subject: Re: [PATCH 1/2] drm/amdgpu: make amdgpu_vm_update_funcs commit return
 void
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Sumit Semwal <sumit.semwal@linaro.org>, Zihao Mu <zmu@amd.com>,
 amd-gfx@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, kernel-dev@igalia.com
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

Applied the series.  Thanks!

Alex

On Fri, Dec 4, 2026 at 5:11=E2=80=AFAM Christian K=C3=B6nig <christian.koen=
ig@amd.com> wrote:
>
> On 12/3/26 22:41, Thadeu Lima de Souza Cascardo wrote:
> > As both SDMA and CPU implementations always return 0, they can as well
> > just return void.
> >
> > Signed-off-by: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
>
> Reviewed-by: Christian K=C3=B6nig <christian.koenig@amd.com>
>
> > ---
> >  drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c          |  8 ++------
> >  drivers/gpu/drm/amd/amdgpu/amdgpu_vm_cpu.c      |  8 +++-----
> >  drivers/gpu/drm/amd/amdgpu/amdgpu_vm_internal.h |  4 ++--
> >  drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c       |  2 +-
> >  drivers/gpu/drm/amd/amdgpu/amdgpu_vm_sdma.c     | 11 +++--------
> >  5 files changed, 11 insertions(+), 22 deletions(-)
> >
> > diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/a=
md/amdgpu/amdgpu_vm.c
> > index 19177ff37ac8..f8f28cd99e15 100644
> > --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> > +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> > @@ -1073,9 +1073,7 @@ int amdgpu_vm_update_pdes(struct amdgpu_device *a=
dev,
> >                       goto error;
> >       }
> >
> > -     r =3D vm->update_funcs->commit(&params, &vm->last_update);
> > -     if (r)
> > -             goto error;
> > +     vm->update_funcs->commit(&params, &vm->last_update);
> >
> >       if (flush_tlb_needed)
> >               atomic64_inc(&vm->tlb_seq);
> > @@ -1286,9 +1284,7 @@ int amdgpu_vm_update_range(struct amdgpu_device *=
adev, struct amdgpu_vm *vm,
> >               start =3D tmp;
> >       }
> >
> > -     r =3D vm->update_funcs->commit(&params, fence);
> > -     if (r)
> > -             goto error_free;
> > +     vm->update_funcs->commit(&params, fence);
> >
> >       if (params.needs_flush) {
> >               amdgpu_vm_tlb_flush(&params, *fence, tlb_cb);
> > diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_cpu.c b/drivers/gpu/d=
rm/amd/amdgpu/amdgpu_vm_cpu.c
> > index d03b9bbe20c7..ec715bcaa0f2 100644
> > --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_cpu.c
> > +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_cpu.c
> > @@ -117,8 +117,8 @@ static int amdgpu_vm_cpu_update(struct amdgpu_vm_up=
date_params *p,
> >   *
> >   * Make sure that the hardware sees the page table updates.
> >   */
> > -static int amdgpu_vm_cpu_commit(struct amdgpu_vm_update_params *p,
> > -                             struct dma_fence **fence)
> > +static void amdgpu_vm_cpu_commit(struct amdgpu_vm_update_params *p,
> > +                              struct dma_fence **fence)
> >  {
> >       struct amdgpu_device *adev =3D p->adev;
> >
> > @@ -128,12 +128,10 @@ static int amdgpu_vm_cpu_commit(struct amdgpu_vm_=
update_params *p,
> >       mb();
> >       /* A reset flushed the HDP anyway, so that here can be skipped wh=
en a reset is ongoing */
> >       if (!down_read_trylock(&adev->reset_domain->sem))
> > -             return 0;
> > +             return;
> >
> >       amdgpu_device_flush_hdp(adev, NULL);
> >       up_read(&adev->reset_domain->sem);
> > -
> > -     return 0;
> >  }
> >
> >  const struct amdgpu_vm_update_funcs amdgpu_vm_cpu_funcs =3D {
> > diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_internal.h b/drivers/=
gpu/drm/amd/amdgpu/amdgpu_vm_internal.h
> > index 8ebb0b033291..0b7cc3a1701e 100644
> > --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_internal.h
> > +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_internal.h
> > @@ -111,8 +111,8 @@ struct amdgpu_vm_update_funcs {
> >       int (*update)(struct amdgpu_vm_update_params *p,
> >                     struct amdgpu_bo_vm *bo, uint64_t pe, uint64_t addr=
,
> >                     unsigned count, uint32_t incr, uint64_t flags);
> > -     int (*commit)(struct amdgpu_vm_update_params *p,
> > -                   struct dma_fence **fence);
> > +     void (*commit)(struct amdgpu_vm_update_params *p,
> > +                    struct dma_fence **fence);
> >  };
> >
> >  int amdgpu_vm_pt_clear(struct amdgpu_device *adev, struct amdgpu_vm *v=
m,
> > diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c b/drivers/gpu/dr=
m/amd/amdgpu/amdgpu_vm_pt.c
> > index 8f1e0bc7d65a..0eed53863604 100644
> > --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c
> > +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c
> > @@ -431,7 +431,7 @@ int amdgpu_vm_pt_clear(struct amdgpu_device *adev, =
struct amdgpu_vm *vm,
> >       if (r)
> >               goto exit;
> >
> > -     r =3D vm->update_funcs->commit(&params, &vm->last_update);
> > +     vm->update_funcs->commit(&params, &vm->last_update);
> >  exit:
> >       drm_dev_exit(idx);
> >       return r;
> > diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_sdma.c b/drivers/gpu/=
drm/amd/amdgpu/amdgpu_vm_sdma.c
> > index d3a5e8487419..9b417bf3ea88 100644
> > --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_sdma.c
> > +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_sdma.c
> > @@ -101,11 +101,9 @@ static int amdgpu_vm_sdma_prepare(struct amdgpu_vm=
_update_params *p,
> >   * @p: see amdgpu_vm_update_params definition
> >   * @fence: resulting fence
> >   *
> > - * Returns:
> > - * Negativ errno, 0 for success.
> >   */
> > -static int amdgpu_vm_sdma_commit(struct amdgpu_vm_update_params *p,
> > -                              struct dma_fence **fence)
> > +static void amdgpu_vm_sdma_commit(struct amdgpu_vm_update_params *p,
> > +                               struct dma_fence **fence)
> >  {
> >       struct amdgpu_ib *ib =3D p->job->ibs;
> >       struct amdgpu_ring *ring;
> > @@ -143,7 +141,6 @@ static int amdgpu_vm_sdma_commit(struct amdgpu_vm_u=
pdate_params *p,
> >               swap(*fence, f);
> >       }
> >       dma_fence_put(f);
> > -     return 0;
> >  }
> >
> >  /**
> > @@ -246,9 +243,7 @@ static int amdgpu_vm_sdma_update(struct amdgpu_vm_u=
pdate_params *p,
> >               ndw -=3D p->job->ibs->length_dw;
> >
> >               if (ndw < 32) {
> > -                     r =3D amdgpu_vm_sdma_commit(p, NULL);
> > -                     if (r)
> > -                             return r;
> > +                     amdgpu_vm_sdma_commit(p, NULL);
> >
> >                       r =3D amdgpu_vm_sdma_alloc_job(p, count,
> >                                                    AMDGPU_KERNEL_JOB_ID=
_VM_UPDATE);
> >
>
