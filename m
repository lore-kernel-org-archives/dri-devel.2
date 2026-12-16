Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3205606A320
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 18:54:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hKXO89Py
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 158A110EE70;
	Wed, 16 Dec 2026 18:54:01 +0000 (UTC)
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com
 [209.85.214.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EF49E10E4FC
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 18:53:54 +0000 (UTC)
Received: by mail-pl1-f177.google.com with SMTP id
 d9443c01a7336-2f09190e85fso1864555ad.3
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 10:53:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797447234; cv=none;
 d=google.com; s=arc-20260327;
 b=pHTD7mkPeLkHEhG10F4jXHQGSJ66ddFrudT/EIYGpRlM3UE72CVhnPLKNQ8yH/4vRa
 oLub/MpyEPgqsmhe589ztrzof5CIsY866a/W0Jvunr1N/SnjD23LhCUICcgG5vIib/RH
 0c79oki9NogtfDZQwXIm2AuDul99SniyHT2z6XqhWAL9Inhzz+q0ZaOP9fkkV6LJlsUu
 vrAF2hwhcj7wrq+zux/abfE9cT19UyqH6JKx/gADOEwdDy4StFqFgPFqvPr00SQRJEGs
 oaoNATst9AyCZKwYESEbI94LOYV58kt5yECluJZwSdugi0dx+jSzlKO+NXt7Rj/LBec3
 eBog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=Ky4/+G1jI4GCVMXk8qGuRt2WKcCf8V0QRnP7qTO7K+s=;
 fh=qEdAOyV01C62zxeQ2mj+RXWjhVwUUN9elW2DgjIJx/E=;
 b=ghfe4qf262PS9l+ZcCb/XS8TAbwyx8//gvAK9Bkvyrazr1SDYXciuFOZBcUvo5tuJR
 fwIWj4m3MrYcp3gFv97gqGFwIoXWZVMIpLVbsWV8C7ugE7BeLcH7xVNqPz0wajeC37hE
 t4AwOqELPLu9o1Ls/TDo5WplGNQl224pCS+N6ppnbbpIujrHKB+b0/gYptueBJLv7GsU
 6pqInWROHkoGcuDySjNsBo4PMdzj7UDlnaYzHKxpG62zww4l49WxC7VaNdUe4XXFA7av
 EcIcIs//lSTVAR2k63C8i7M7+SqLaPmML2zlsJTwHmDjhljWrkNfuOgbP8PIRwXkEQmU
 8DnA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797447234; x=1798052034; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Ky4/+G1jI4GCVMXk8qGuRt2WKcCf8V0QRnP7qTO7K+s=;
 b=hKXO89PyoUSA/eBv+Vd4lzjHEHx/n5nZET/41F9ok3yU7YMQPq8gFCFkpYLlA59LDy
 zHHOCBs+epqIA0MCWiWVvB3Og6QzESlwbFlgogEyaXyv8ZldgSuyEut3KTB5dDaCRJRu
 oggGhoFmT1SDbCBtJEV+7D4rXAK3vG2wVKgk87SW9/R63SxgQ+GaUsYRPFsmq0GesdBX
 zHuHlOx0yx1nevGV0yoeQwN9vR4gQlsPuDlb8jqE8XxwnNrUDTeA7VqX8/0JA08wUScc
 Z3J8QZ98z1LlMYZeJKwEy0q3qtWJeQh5stxMzDfEM+H0s6mJpx5P2IJe2+x/376T7Yir
 AovA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797447234; x=1798052034;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Ky4/+G1jI4GCVMXk8qGuRt2WKcCf8V0QRnP7qTO7K+s=;
 b=BtLBEdZlsNIHKA4SueXKMlHaWBAa2CO+m+kNCAniMcwxGGg6KSBDrSSONMur3eDnNh
 9tscvjJgn0yLCFqCc/DXOsQ4IQvAvG89Q3uir2ls771Nfi/OxEXkLImg1zXbpDm3DTSR
 dDDa1aJ9cc020mLd4tOVk7FByAX6m/krVCUmbWsedrKGB/yESASMlmZhUBUhqmK5azli
 8gkvVMnriP5UGnWHo7HvstiIqP0ssZanf6lc86xnnE1hgXK9bC2JnHj3bk3gBy0ITs8n
 j/KsqF4a7Askjm2eojIRMzbJ4/moNLVjA7+5QRTAPXdTRHCogsp5XemCTztbgC3/xcyX
 OFkQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFkPqX/hALV1GnBZjh7QAjtRCGQJfKJHEXANkUxyz4KaKqcC1JO18kO5fmwmPLbljk9carAycTqtaQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHvh9RCpVsPQ0y2KuD3dSzhzHkP0kl+Z9rZnc0jkJ8jp5yvmEDZ
 tCWSgkptaFnNnH6WkegptHmy07VMdpIJZBLM43g6Uf3XhfVaY38zqjLO3RRFcXpWXsqqWJAwCMT
 v2NCV5PBW5nvPArimy7eJ0EgDcCL6lbI=
X-Gm-Gg: AZFdTZd9YiEYJnUTWm9VFx4tuu/a7hkNl+f5U4uZBbeejd697ie2iX246Q18wkLelxg
 4C/yesKuU5pTZQPBCtzC2BK/3/bCv41RgCzXii6CXCYsQ9iTIHDTj7jZFMpzGr7iLiK7dee+vZJ
 8rUAx+vL6sALmfuXfBUl+dvX/foWVkiGCXhYsgHPkaZIJ3zSckszBjN7i5/NKDyk9F36G8YiZm1
 uRgj6SfwutVOyR/jX6wt1oMVlq9Z4psTles2slFQrHFwrfW6EnLZWWHHeTcODzimP1R7IT5h8qd
 T6K0wIVivNZbbY1lbFIqobcOtW6gCXDubro4/wr7zOFIV31erBR61oNQ3v3OHJn+fuJOuoCB18/
 c0PqUZU8GLsW5ErwrF0VzV36eYmAusyQe8seB21ChQ4D8uGXt3U8+OEygvpTAqjmu2uHHhPGueX
 K1f8lB/88yWHmq1xI=
X-Received: by 2002:a17:902:ec86:b0:2ef:c13f:5e78 with SMTP id
 d9443c01a7336-2f51f32f0aemr53794885ad.4.1797447234336; Wed, 16 Dec 2026
 10:53:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261216-b4-msm-gmem-base-a7xx-v2-0-2e079d2b7264@gmail.com>
 <20261216-b4-msm-gmem-base-a7xx-v2-2-2e079d2b7264@gmail.com>
 <CACSVV03WotXsHoFieX2+D1r1D0G78ZZDL0o2kPgqDA7_QbAwsA@mail.gmail.com>
In-Reply-To: <CACSVV03WotXsHoFieX2+D1r1D0G78ZZDL0o2kPgqDA7_QbAwsA@mail.gmail.com>
From: Connor Abbott <cwabbott0@gmail.com>
Date: Wed, 16 Dec 2026 13:53:42 -0500
X-Gm-Features: Aa3M54pNrf2uFf-TuGvWgck7cA_jdR7F6kEb-Szxx0DLGNIyr5S5nkNE0soQYuI
Message-ID: <CACu1E7F2ALMU99THg_Z77jSibLXgf9tcg=RPJFH8tRHFHyWrfQ@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] drm/msm: Add MSM_PARAM_GMEM_BASE_V2
To: rob.clark@oss.qualcomm.com
Cc: Sean Paul <sean@poorly.run>, Konrad Dybcio <konradybcio@kernel.org>, 
 Akhil P Oommen <akhilpo@oss.qualcomm.com>, Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>, Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 linux-arm-msm@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org, 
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

On Wed, Dec 16, 2026 at 1:20=E2=80=AFPM Rob Clark <rob.clark@oss.qualcomm.c=
om> wrote:
>
> On Wed, Dec 16, 2026 at 9:57=E2=80=AFAM Connor Abbott <cwabbott0@gmail.co=
m> wrote:
> >
> > We can't fix the existing MSM_PARAM_GMEM_BASE since old userspace
> > accidentally relies on us returning the wrong value on some a7xx GPUs.
> > Instead we have to create a new parameter and migrate everything over t=
o
> > it. However we can fix MSM_PARAM_GMEM_BASE to use the single source of
> > truth for GPUs where Mesa doesn't rely on it being broken.
> >
> > Signed-off-by: Connor Abbott <cwabbott0@gmail.com>
> > ---
> >  drivers/gpu/drm/msm/adreno/adreno_gpu.c | 15 +++++++++++++--
> >  include/uapi/drm/msm_drm.h              |  1 +
> >  2 files changed, 14 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.c b/drivers/gpu/drm/=
msm/adreno/adreno_gpu.c
> > index 2c0f4d4dad91..9e31cb88f2b9 100644
> > --- a/drivers/gpu/drm/msm/adreno/adreno_gpu.c
> > +++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
> > @@ -383,12 +383,23 @@ int adreno_get_param(struct msm_gpu *gpu, struct =
msm_context *ctx,
> >                 *value =3D adreno_gpu->gmem;
> >                 return 0;
> >         case MSM_PARAM_GMEM_BASE:
> > +               /*
> > +                * This is wrong! However it is kept for backwards
> > +                * compatibility with (broken) old userspace. Older Mes=
a relies
> > +                * on this being 0 for ADRENO_6XX_GEN3 up to A7xx, but =
the
> > +                * actual value is non-zero for some A7xx. It still rel=
ies on
> > +                * it being correct up on A6XX_GEN1 through A6XX_GEN2, =
so still
> > +                * return the correct value there.
> > +                */
> >                 if (adreno_gpu->info->family >=3D ADRENO_8XX_GEN1)
> > -                       *value =3D SZ_64M;
> > +                       *value =3D adreno_gpu->gmem_base;
> >                 else if (adreno_gpu->info->family >=3D ADRENO_6XX_GEN3)
> >                         *value =3D 0;
> >                 else
> > -                       *value =3D 0x100000;
> > +                       *value =3D adreno_gpu->gmem_base;
> > +               return 0;
> > +       case MSM_PARAM_GMEM_BASE_V2:
> > +               *value =3D adreno_gpu->gmem_base;
> >                 return 0;
> >         case MSM_PARAM_CHIP_ID:
> >                 *value =3D adreno_gpu->chip_id;
> > diff --git a/include/uapi/drm/msm_drm.h b/include/uapi/drm/msm_drm.h
> > index 3d363f12f66a..d48db0f5085b 100644
> > --- a/include/uapi/drm/msm_drm.h
> > +++ b/include/uapi/drm/msm_drm.h
> > @@ -118,6 +118,7 @@ struct drm_msm_timespec {
> >   */
> >  #define MSM_PARAM_EN_VM_BIND 0x16  /* WO, once */
> >  #define MSM_PARAM_AQE       0x17  /* RO */
> > +#define MSM_PARAM_GMEM_BASE_V2 0x18 /* RO */
>
> So, the primary important thing for uabi is the abi part.. meaning it
> isn't unpossible to rename things (with or without backwards compat
> #define) if that makes things clearer.  Like SAMPLER_BASE vs UCHE_BASE
> or something along those lines.
>
> BR,
> -R

Hmm, we already made it return the correct value on A8xx (where it was
safe to change it) so I don't think we could call it SAMPLER_BASE
anymore. Maybe UCHE_BASE_LEGACY?

Connor

>
> >
> >  /* For backwards compat.  The original support for preemption was base=
d on
> >   * a single ring per priority level so # of priority levels equals the=
 #
> >
> > --
> > 2.55.0
> >
