Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7789606A339
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 19:40:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WTEYJUEI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4F63C10EE76;
	Wed, 16 Dec 2026 19:40:37 +0000 (UTC)
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com
 [209.85.216.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2CDD010EE76
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 19:40:31 +0000 (UTC)
Received: by mail-pj1-f47.google.com with SMTP id
 98e67ed59e1d1-3b5912156e9so437788a91.2
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 11:40:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797450031; cv=none;
 d=google.com; s=arc-20260327;
 b=FFZHJeaKd3ywCxuxwP7cjZYqIc7eveNQ1xqkE+L9cZ4OGt5RPovMQhnHndoZCNJG3J
 BS9w38vF47iKXV8P4VZ/+C0mlWEIDhhuXmmjUYIyBIDW7KBilQFTtBRtYSR+Vz9qHP2/
 60XdyDijlxEyYj9dCNDYk70kX5NZWWXYRXOsxo9Bmh5Zor+PwPxDJkNW2PZUaAxz9crC
 X4okSGw0+CDthz4Qj/Vt2+6uQuhv9JEFWjOpmJ8PMu9Lsqov0CbG8Mh9iMtbnI3bFs3B
 ne7J87+06eNjSvel4x35gfnVuGzovbaF37PliiOCcrEBCVoc1qN4dEh7do/mNcIprFbL
 YwZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=WqQXx3n0fpxcnxqsbd2kr34QOywYGhfBO0/B2NSJExU=;
 fh=bN3WHTlzXcVIr2RkgMpk3NXK/DwXOefqRaFpMbeYf7s=;
 b=eQsAAJ7WX6/5GXsEKkRtlhYVqXBlIt851IygzNZBIW+77oawJJM5hGr0Gl72UGUj1k
 tZ6Y0acyF+w29yaVxn4L9wr3CeUOmGt9ywtV/DGrfdGKIiFTh7H0NwNCbJsq3DBdojCN
 MEldSXzx05spUrJwNeIPAN2xMF62JPquaGJTObEnBxngTJW5tlx8pWd5Lxt8f5wybiNe
 jP6IL+fvT8qLTwL/CzL2s0OgCRjX5XoEmjRCwbA0dg3ot6yLS5hSdFlARCsmKJkDKWrL
 BZdf2CPmM5NUSenn6CmHHSVkmopJiswH2ZcyGWuROjz+6+3qeHhq5Ygz5Kjz8iHcoQkQ
 M/rQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797450031; x=1798054831; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=WqQXx3n0fpxcnxqsbd2kr34QOywYGhfBO0/B2NSJExU=;
 b=WTEYJUEIADQdmVbfuRFOyMgdJnVU3tpPTCFn1i7n/Hqb9HbN/vFOV+MZOvysEwQBgD
 GN653tNxnDm4fKSfy1ps0uYIb1p0sjXc8GH6HJJFOoiW4/cy0UkAWQDIFZw/VawDh8O1
 /B/wDgXo/3u2zyRPxfQ3dUMevMn1iFebyV6oXaU9pycA/JRU6xt7m7x+GFPNuMTkhg6V
 Vz2XfuYbjsfZ2o5/ZNq+j2jwoXlR3/fVHwXvXSJHLb0jjeJmcLenkNRjftjxRsuwk7UY
 V2uDZ0/p+Ejm18O0dHLt4DXHtOisb1/yARTFxL8cydlyL0HcbNQICZTCTiWi1Acu4XY+
 /EoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797450031; x=1798054831;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=WqQXx3n0fpxcnxqsbd2kr34QOywYGhfBO0/B2NSJExU=;
 b=KnpIpBUrZOnZV1OtUrOV7qnBY940Jxz25q/MeHDhn31BbmpS+sYjjS69U6U9LTaCZJ
 kOCkpFf6zfw1ujy5nHFc1iNgiKeNTwUtfwstdcl/t0NBCJBTJpOn/F8Z/meiYGgnOPno
 aDJAHVdDKCkoMaZUnGPO4UJQylwFhfoZ+ScCrdT/Ds73yKSfnwwNlhwYxJ51MFogQx6c
 pHQRruyyhIj0J0Rjjd4US5DvRsCFM4zWtrPza9PiC2qT1Y0PeCyvOs6cADaYvq8rxalX
 HIh4KlkuJNjOF5Mv/tGRW/j1lD/24TxFP2KJyZBavwK3tbsiFBZ37sUY2YdmUBA5TKYt
 kqsg==
X-Gm-Message-State: AB4q+uG0FhPpFVaOxZVhZQHVKw6Y5rz+vi3t7PzrUnc0qbRDmtFV8Lmh
 aoTsHPPqq6m7spZAhUjgbr2gKLB19LfgthViGvnrO8qwO9enGL6ZABH3BvLwSU+a83D8cQyiZB9
 P7TsnBkRQIH31y/EgL18XeIrRvJ1p7J5csA==
X-Gm-Gg: AZFdTZc573K9oivSjjcVGpaY9wOvaaEFD8PcVnp/XZ/Fm1O7Sm9oKX6piT6sC1nc6+f
 nNKLXi/86c0/PudhExDZ2x5SB5lD0Vj4rg2YSw74HPfKAslEIC4df5++6w9/0DlwGMJ81BaqO+H
 9IzAQtShq7fKO0xJ9IwwIPbQSO4fqDwYIpAgeMiJQc8+X1ObUNY3nkpmRQVYRIBkGFbrtbqYhg8
 i/HBTEWSVr7oVQqg1v2h2RDuwNqz7zZyTUZm96HC6wQr/RH6GRW3eqezmVyaZJCNxn7l21GcBX5
 BSLo0I38Lm8K23SDoAkETakBKt8nUHfZvmK1hv/KnelHvn7AkrDmKnh8IoDoQqMtyVuYlZ5/Kb9
 awBYbsH3FDT2JF8yvTixH6qJycMpSXYPEdvOhUsg8D0lLdb10l3aS4LvGAeljubIkqw2NDNgoIW
 eC8x91vXoSr3af5jc=
X-Received: by 2002:a17:90b:1646:b0:3b5:dd3e:8fc8 with SMTP id
 98e67ed59e1d1-3b945e35548mr6381949a91.0.1797450030472; Wed, 16 Dec 2026
 11:40:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261216-b4-msm-gmem-base-a7xx-v2-0-2e079d2b7264@gmail.com>
 <20261216-b4-msm-gmem-base-a7xx-v2-2-2e079d2b7264@gmail.com>
 <sashiko-outbox-273637@kernel.org>
In-Reply-To: <sashiko-outbox-273637@kernel.org>
From: Connor Abbott <cwabbott0@gmail.com>
Date: Wed, 16 Dec 2026 14:40:16 -0500
X-Gm-Features: Aa3M54rjaUG9jO1dr055NLL_fcQuVCX6ZU2Y-jR0rdwEXus-WvdcZ_mRl8JSKDo
Message-ID: <CACu1E7FbDJe=opKMfhus08npNiW_FNdVH7ruxVPUYZg4b4BUKQ@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] drm/msm: Add MSM_PARAM_GMEM_BASE_V2
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 1:07=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] drm/msm: MSM_PARAM_GMEM_BASE silently changes from 0x100000
>   to 0 on A702
> --
>
> commit 13c987b6369bf6c22826d66c4debc165e2bd438b
> Author: Connor Abbott <cwabbott0@gmail.com>
>
> drm/msm: Add MSM_PARAM_GMEM_BASE_V2
>
> This commit adds the MSM_PARAM_GMEM_BASE_V2 parameter returning
> adreno_gpu->gmem_base and updates MSM_PARAM_GMEM_BASE to return
> adreno_gpu->gmem_base for ADRENO_8XX_GEN1 and families older than
> ADRENO_6XX_GEN3.
>
> > diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.c b/drivers/gpu/drm/=
msm/adreno/adreno_gpu.c
> > index 2c0f4d4dad918..9e31cb88f2b98 100644
> > --- a/drivers/gpu/drm/msm/adreno/adreno_gpu.c
> > +++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
> > @@ -383,12 +383,23 @@ int adreno_get_param(struct msm_gpu *gpu, struct =
msm_context *ctx,
> >               *value =3D adreno_gpu->gmem;
> >               return 0;
> >       case MSM_PARAM_GMEM_BASE:
> > +             /*
> > +              * This is wrong! However it is kept for backwards
> > +              * compatibility with (broken) old userspace. Older Mesa =
relies
> > +              * on this being 0 for ADRENO_6XX_GEN3 up to A7xx, but th=
e
> > +              * actual value is non-zero for some A7xx. It still relie=
s on
> > +              * it being correct up on A6XX_GEN1 through A6XX_GEN2, so=
 still
> > +              * return the correct value there.
> > +              */
> >               if (adreno_gpu->info->family >=3D ADRENO_8XX_GEN1)
> > -                     *value =3D SZ_64M;
> > +                     *value =3D adreno_gpu->gmem_base;
> >               else if (adreno_gpu->info->family >=3D ADRENO_6XX_GEN3)
> >                       *value =3D 0;
> >               else
> > -                     *value =3D 0x100000;
> > +                     *value =3D adreno_gpu->gmem_base;
>
> [Severity: Medium]
> Does this change MSM_PARAM_GMEM_BASE on A702 from 0x100000 to 0?
>
> In a6xx_catalog.c, A702 has family ADRENO_6XX_GEN1, so it takes the
> fallback else branch in adreno_get_param().  However, adreno_gpu_init()
> excludes adreno_is_a702() from the SZ_1M assignment and sets
> adreno_gpu->gmem_base to 0.
>
> Previously MSM_PARAM_GMEM_BASE returned 0x100000 on A702, so returning
> adreno_gpu->gmem_base here silently changes the legacy UAPI value for
> older userspace on A702.  If A702 needs to keep the old behavior for
> backwards compatibility, this branch should preserve 0x100000 on A702.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-b4-msm-g=
mem-base-a7xx-v2-0-2e079d2b7264@gmail.com?part=3D2

From what I can tell, it seems like the old value was broken on A702
and it happened to work out because the HW ignored the offset. It
should be safe to change it, even with old mesa, to a more correct
value.

Connor
