Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D60D606A323
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 14:42:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bh83+SRS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 99CEE10F008;
	Thu, 17 Dec 2026 14:42:24 +0000 (UTC)
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com
 [209.85.161.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2B1331130FD
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 14:42:18 +0000 (UTC)
Received: by mail-oo1-f52.google.com with SMTP id
 006d021491bc7-71c590bdb84so66305eaf.3
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 06:42:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797518537; cv=none;
 d=google.com; s=arc-20260327;
 b=d0yMyj64/hOoXcDPmjPmbQ7nDpKIs4D2i3Ev0+1q7noETZxuDLhOhZDL8Vkypo/DG2
 tOzPLXI8fPsoDCIIgWjA+2buq0BbfMO76HbsRmROJzCCEbMrvox9pvbMuhNlsXmZk52Z
 GDwkRveGCHQF09vEK+8f5KSb5xmPhEcnGk3pqZCP3WTUflBs50ty6ibdUowSEMXX0QsN
 x2GYVZY3y34YCWF5xek4/SpNb2nd5EqP7QuigWTv5ha9K7p/huvOTJE6X76obWOhcJzb
 oENOxSWoX0I57mIVOMpRp1YkAzOF/Is6DO7cUPYAxzMgiOUVj1IJKRgaXaNEa2uPMyHb
 CT0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=v6ip8D4A4jvo8xYXxqeYMTL7i1kTh/7mPucv+hnpQ1M=;
 fh=b0HqpPgvuk8TTVa/rruT9nQrSXt7HdytGphBOWibWnw=;
 b=n6FdhFFDwIYoWFkxl/HjKZWR5HiReKynD5wV9odVB1EB58rhqx6lBaU+KbNqwpMxyJ
 N2uoAjWV4iOy0RJPyc6aar47qGz7hLziAY8NMR4IOgneLTjSSrCGgQVt0XEs6Ni620A3
 rV+4YWwSmxVyr9Uk65/7eKbsCy7xOThJgTD/P11XOwziuHTJPnr0ujhPIlDRSGgHf9sZ
 npuZqVA8BFPzYoR46T+2N9qOY4dTpHpzFySbTKy7wKUHLXXc+0g3TqepkPIICp+pKGBH
 168UVZBJZ1EQPbVlWxvKM6ezKTD7VN75t9h7wgD7dADcRs/R3Nza1hhGUGaN7m2UDX3R
 YA6w==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797518537; x=1798123337; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=v6ip8D4A4jvo8xYXxqeYMTL7i1kTh/7mPucv+hnpQ1M=;
 b=Bh83+SRSZz+8zat2bCTWZjP/cUuNPIEyWaKK02NIsdpoKuZdhqGgCnTgFjbsduzG+Q
 63PipaIsALaPlqUwVd14lpvu4yITaHr7darhzwz7MOH+ADl5kR1oExW9jLj1DT93J5lu
 8+ObK3nB5bJjVj5aoyGP+gMY/mC0SkFu0GZsLqN+0WvUomZb0ctVJbskU4vgEjWfORHS
 Huzd1fhhnSoxS+yUZPpaLzWn+CQs0mwBqOHd99DM4d98KbscfmPFCPwtt95+UfvvDH+B
 QfHdOEA/bA43C13tCDl5mAQVI1KnPZ+Tzah3XTYbBhAgTBqRYX8V70gPeAnyF72HxfbU
 F6Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797518537; x=1798123337;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=v6ip8D4A4jvo8xYXxqeYMTL7i1kTh/7mPucv+hnpQ1M=;
 b=lQPYcnLk3fJZq0LSiY/ecilhzXsMeVke3Qyv+tD+iKY7ozR4QWklUgOo+h0EtBAeY1
 t6oSno4nSvWEFxwuY75VeltfZTmmnv6K2ocJ8AoyH3bFj3v+XFaU0/6sNpaMlVMEPML/
 yWO4MDTIzY90alaBKIJiq1TlbZrfqTipzj2ZMPp3CMhCvqWMfiHJu8OxiD1lAAv+lgW/
 MixRcLlJ1Yxu/TNNFRHM93dpcbPFXOdFWqiHpmjlZ6lRHKeoDXqocqy4Tj3KtOmjqByG
 +e1Vk6tpexzqBCk+z8ELQTo6r7r7U4JskMM2A+Z3ptt5Uc0u1FU5iHOuVrBFDyLklzVq
 hC3Q==
X-Forwarded-Encrypted: i=1;
 AL+hErGdh/tuxe28c3ykBwFbAUa1DwDRYysnYx3M9skdMl7f1TxFse9TGpX0zL57DfDHUiUHzke6WIghsmo=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFrdfh+aSX/J9RqeTMIWABD2VCJgK0xv6n4GaTT1bAyJMu2DyPD
 6xNoq7ZdkcxmF3uxNYMqVgzu7ckNmalFdYFHlbxJdz0wiaGlrY/NsIUJn1wba5tYJGI57Df04m0
 qbBiw1Wc8PrqAlmPcC1ENecjnKugGLOc=
X-Gm-Gg: AZFdTZdN5bXBmWf9b8DVWizd6ja1mnxVj6v157cwJ2dofuYErYzfSF1WgJ6E3Is8W+Y
 KfTUkjGnGc2UbFhDyF+2WPzvU0Di5k75RJGO8ygUMA6t06Ca5NIysEceLMd5XFQ67BHJ2M7Pwlm
 zzAkAJYZH4CEJLWIL+8ydsC0wetX5FjsWUtlL1Qe1dSb9wHLOy9bofFNm2MEFuYxi3b68nA7ivY
 TT1fuwV/qQuv0fz/m1LSWwvaSPI4OLTAtC/N4LUzOxz20whiaa5g16Afnh6U3rm3Ur359hqfQFP
 zsTJ5IpTrY4D4TNVFMjPxFsgh/sVhj3jqqlKour1zRMtuJHcxtryJAK9NStbAvK5meuGBUtHLPE
 K8jzE6kbN7vsq8cc9dkD6JAQAyFpqhk/7TQ41yxwwYUDFRSCkgaKS6XXv7lwm3/5Tt9cddeU/+J
 E6ltEn+Ntf0Z1mBF5unWXgmj6BqmyMffHA/5O0i++p52J2KkKVMJ+5cZx4PMUbHnrnWGhVNuTOV
 926BXEX4O2hIrKhghyUgjwKtoV66Q==
X-Received: by 2002:a4a:d1e1:0:b0:71a:ed80:f0 with SMTP id
 006d021491bc7-725d51016d6mr1663655eaf.2.1797518537058; 
 Thu, 17 Dec 2026 06:42:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261216151801.418652-1-ekffu200098@gmail.com>
 <20261216151801.418652-2-ekffu200098@gmail.com>
 <36cf1f42-9ef0-4e69-9579-0994f257fa3c@amd.com>
In-Reply-To: <36cf1f42-9ef0-4e69-9579-0994f257fa3c@amd.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Thu, 17 Dec 2026 09:42:05 -0500
X-Gm-Features: Aa3M54oIUVMwhswe-YP6epfPxfYCXxRo5Lf5wvQH0Ci_mqteKYV4EL3yGRTKLYA
Message-ID: <CADnq5_Muf_obMdFoSKME+jH3f7b23fGTJ2SHm1Qucu-0Wtqnjg@mail.gmail.com>
Subject: Re: [PATCH 1/2] drm/amdgpu: remove unused doorbell_ida
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Sang-Heon Jeon <ekffu200098@gmail.com>,
 Alex Deucher <alexander.deucher@amd.com>, 
 David Airlie <airlied@gmail.com>, Felix Kuehling <Felix.Kuehling@amd.com>, 
 Simona Vetter <simona@ffwll.ch>, amd-gfx@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Applied, Thanks!

On Wed, Dec 16, 2026 at 11:41=E2=80=AFAM Christian K=C3=B6nig
<christian.koenig@amd.com> wrote:
>
> On 12/16/26 16:17, Sang-Heon Jeon wrote:
> > Since commit 664c3b03f9ca ("drm/amdgpu: cleanup MES process level
> > doorbells") and commit 2105a15a2046 ("drm/amdgpu: use doorbell mgr for =
kfd
> > process doorbells"), doorbell_ida and max_doorbell_slices in struct
> > amdgpu_mes and struct kfd_dev are unused.
> >
> > So remove them.
> >
> > No functional change.
> >
> > Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>
>
> Reviewed-by: Christian K=C3=B6nig <christian.koenig@amd.com> for both pat=
ches.
>
> > ---
> >  drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c | 3 ---
> >  drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h | 3 ---
> >  drivers/gpu/drm/amd/amdkfd/kfd_device.c | 2 --
> >  drivers/gpu/drm/amd/amdkfd/kfd_priv.h   | 3 ---
> >  4 files changed, 11 deletions(-)
> >
> > diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c b/drivers/gpu/drm/=
amd/amdgpu/amdgpu_mes.c
> > index 9ff3c1dd4842..f9379029d9a1 100644
> > --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c
> > +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c
> > @@ -144,7 +144,6 @@ int amdgpu_mes_init(struct amdgpu_device *adev)
> >
> >       adev->mes.adev =3D adev;
> >
> > -     ida_init(&adev->mes.doorbell_ida);
> >       spin_lock_init(&adev->mes.queue_id_lock);
> >       mutex_init(&adev->mes.mutex_hidden);
> >       mutex_init(&adev->mes.dbgext_lock);
> > @@ -302,7 +301,6 @@ int amdgpu_mes_init(struct amdgpu_device *adev)
> >                                     &adev->mes.hung_queue_db_array_gpu_=
addr,
> >                                     &adev->mes.hung_queue_db_array_cpu_=
addr);
> >
> > -     ida_destroy(&adev->mes.doorbell_ida);
> >       mutex_destroy(&adev->mes.mutex_hidden);
> >       return r;
> >  }
> > @@ -338,7 +336,6 @@ void amdgpu_mes_fini(struct amdgpu_device *adev)
> >       if (adev->mes.use_rs64mem)
> >               amdgpu_mes_rs64mem_fini(&adev->mes);
> >
> > -     ida_destroy(&adev->mes.doorbell_ida);
> >       mutex_destroy(&adev->mes.mutex_hidden);
> >       mutex_destroy(&adev->mes.dbgext_lock);
> >       mutex_destroy(&adev->mes.dbgext_drain_lock);
> > diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h b/drivers/gpu/drm/=
amd/amdgpu/amdgpu_mes.h
> > index b29633ede051..d87315f6a153 100644
> > --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h
> > +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h
> > @@ -79,8 +79,6 @@ struct amdgpu_mes {
> >
> >       struct mutex                    mutex_hidden;
> >
> > -     struct ida                      doorbell_ida;
> > -
> >       spinlock_t                      queue_id_lock;
> >
> >       uint32_t                        sched_version;
> > @@ -89,7 +87,6 @@ struct amdgpu_mes {
> >       bool                            enable_legacy_queue_map;
> >
> >       uint32_t                        total_max_queue;
> > -     uint32_t                        max_doorbell_slices;
> >
> >       /* GFX11 usermode queue oversubscription notify timer */
> >       atomic_t                        userq_hw_queue_count;
> > diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device.c b/drivers/gpu/drm/=
amd/amdkfd/kfd_device.c
> > index 2200f5c7c38d..b418c2f3c65c 100644
> > --- a/drivers/gpu/drm/amd/amdkfd/kfd_device.c
> > +++ b/drivers/gpu/drm/amd/amdkfd/kfd_device.c
> > @@ -515,7 +515,6 @@ struct kfd_dev *kgd2kfd_probe(struct amdgpu_device =
*adev, bool vf)
> >
> >       mutex_init(&kfd->doorbell_mutex);
> >
> > -     ida_init(&kfd->doorbell_ida);
> >       atomic_set(&kfd->kfd_processes_count, 0);
> >
> >       return kfd;
> > @@ -1008,7 +1007,6 @@ void kgd2kfd_device_fini(struct kfd_dev *kfd)
> >               kfd_cleanup_nodes(kfd, kfd->num_nodes);
> >               /* Cleanup common/shared resources */
> >               kfd_doorbell_fini(kfd);
> > -             ida_destroy(&kfd->doorbell_ida);
> >               kfd_gtt_sa_fini(kfd);
> >               amdgpu_amdkfd_free_kernel_mem(kfd->adev, &kfd->gtt_mem);
> >               mutex_destroy(&kfd->profiler_lock);
> > diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h b/drivers/gpu/drm/am=
d/amdkfd/kfd_priv.h
> > index 4950a8b9d162..59a67a35870f 100644
> > --- a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
> > +++ b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
> > @@ -371,9 +371,6 @@ struct kfd_dev {
> >       /* Compute Profile ref. count */
> >       atomic_t compute_profile;
> >
> > -     struct ida doorbell_ida;
> > -     unsigned int max_doorbell_slices;
> > -
> >       int noretry;
> >
> >       struct kfd_node *nodes[MAX_KFD_NODES];
>
