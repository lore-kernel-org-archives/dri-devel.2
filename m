Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D302606A685
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 16:02:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XkqpGX11
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 06C921131F4;
	Thu, 17 Dec 2026 16:02:14 +0000 (UTC)
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com
 [209.85.161.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7C0461131FD
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 16:02:07 +0000 (UTC)
Received: by mail-oo1-f50.google.com with SMTP id
 006d021491bc7-71dfe85acf8so166419eaf.2
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 08:02:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797523326; cv=none;
 d=google.com; s=arc-20260327;
 b=FneEQMSwIxs5j7uLRJ46PcQELd+kd7c6V+yW9UHvFNiFbLkwVbWE1V+Jkk4/xCCsAo
 sUA6OsNoK/FHF0FV88UiPtDFlVnYOud74xjdxqBzfzWeRKuO7FTDUyqvybWdfu/+Eu6t
 Vfu9o18dBzjBXQVn9qSeQxw7mmoOmpr/veTVnljGVIg+voxV7rMQNEnlRqCCkTwWoltF
 ZVjddaoQ2TpU6hmQEX4RN75sKxt9eTlzqzs36XAsJI7x7ARrB9d+/JknfroBBk+wmo/p
 qqmKSURSL+QVyhP6lSTusesg2rY0EN9bbUlGH/1IOMgr/Sc7NJ9FwWrl6De7QHvUSda1
 XrYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=H4yMYbKAX1zFX+/h7siYEujm2MZ8xI3l5Jj09G3ncpY=;
 fh=E1SmlSiEKXnHZFAq4lE63i/bch8EN4MjtvOmW4ROt68=;
 b=d+7gar+LGHgsfXuib4C5SI4rnRD4j+CZ484H4s/9P0234/1awyO6hlV3Hkl8WqWK9x
 uqlzdzZDlX0vKyI4kPbFX5JqDxevp0k/LArWaq3Ba/04/nOz7DLWIF/gAv60umo1+2aS
 +heKfQ10NStVVHvViAArMoSyLAOIEwK/Nb6ic4PsWmTAn+GDH1sCIBRohEmfm9YxVgRD
 vrrgsQYlio6JKr59IuFKGdWLC3yGe+97EX9aTP8lqB57ULL47Q+sHE/3MY87YoIV5FTp
 xkXIfShSeYEbegoRs0vql4xdRqqRfpmufxHZ4yxZIIYhLZgYfDfHsOXFrlZECbOyRlET
 n9zw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797523326; x=1798128126; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=H4yMYbKAX1zFX+/h7siYEujm2MZ8xI3l5Jj09G3ncpY=;
 b=XkqpGX11+gZGBgChexuKleZni57oVeJL78dyzo88yqL1qaRIGRhyZn2TW5t4lV7KkJ
 HFJ4oUEsOC3E5wAeElxcikn/4rhFct01YF1oLgyMTwEUYdwCa7GGdjS8ivTnRMvT+JFs
 JKONg5oMrer+C5GeUUFBmMo51kyO7XhqGn1BteLK6lbJorL+skWnU5wwKYgHG8ZqN8iM
 P9qNRogKr1Ul0b46Rpb+KCvzZo3u6QteQbMpy89oLFWir1ni3yg3qOgmPYDBN5dOjbDJ
 Hu+jp1ai67OfHLphHmIdjYwdAmrXXudxlFuVqAj4SadGXWvaoJpe2gDTtnlqI5NrUDpR
 VsXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797523326; x=1798128126;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=H4yMYbKAX1zFX+/h7siYEujm2MZ8xI3l5Jj09G3ncpY=;
 b=jTS1RrDiuz4OyM1jam3OK5jk6FwDlgCVoeO6H2ORYCZE5WdUeCdLU/mq/3svGedMzL
 o2nKt/q2p6YSO94ORqlmVn79BjzM8O/x7rAkIvlnN33UefX9R/nB3+n5xrOZWZ4QB+rQ
 eD0GruIcTan+2V6fjmdRJLob49dwOQQdcymH2S/yZdnrsuSJ+Axk602msmabD+d9EVHg
 EBbYXZfZBIUYFKyJvqAQZ4P8LEgmQmBNS6XzUa6HmSLVwI+tkB8xYhdqJ/CehHgx0eFG
 5gvQsnCYWRDsax3JbHN7FQWvABaBTROO9RWTD+IlceeTLunyb2klwEqNP5Yybel00S3w
 fuDA==
X-Forwarded-Encrypted: i=1;
 AL+hErHaAtHn0Z5YD7GCf353FbHI3B4kMsSV77PG+kDuJDRZ7s3whiiB5mOvvS2ljylCarlMQztf624KzLo=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHVak9CR+3sKSmk1Iglp5BfkbD1Lsp/HAGiR/A3ww6jqbnSxKtN
 SZC0loSN1oyBBNcprrpediYKys/NlspwBNXibLjOXwFc4H9JdC2O4rVAcbU4I/CllqIx0ydeJJX
 gA1+W8Pejcdtshaip/bbK9i4L4kwM3Z4=
X-Gm-Gg: AZFdTZfjugybDuDCSYKy2Krg+GkLLfEbj2QZNyHS9s6SXypeHa8RaoTJX6SGb0HpyYp
 Hc7vIVgnYnLxQGPpIH115HU3kgam9kzXlmrVvHD/t+sFLr3Lpx5f27dNnq41/f8VI+8WW+M9jXZ
 znrY0tATNrTZYW91CBvAGVj89FWrEVCEtvqEvGQNSiCRCuEgYSSOOJSzsQ7/b7hIgn7QCXtrzjG
 pZBT4vtSPu/REtrcdmwaLH//Mf6nW4oV1SPFQpOaV484YUQW7VO3OamWwtkKg3rVnc/1Igyp/RM
 0H86E/miMgcUJel3wut9SsBM/N16ZFEbVr226pPS4fcs0MdmGSuprxtft4IAFdGDEMWgcPjtrvv
 HH2mboFxkg8cChlUm7su6HYmixUUaKddDLSYjpDwK1CAyCFDYiIY5ske7F9QzrdR4Nra4gcniOc
 +10CK05X2akRYIeJpnTrAjqhg/6RkwgbP18+ZIi2pk4X12LBOMIGE/fysZxb/0f5Tn6JVVJqsrw
 XtCbNZT
X-Received: by 2002:a05:6820:c2cd:20b0:6d9:f62c:2698 with SMTP id
 006d021491bc7-725d4bc0d27mr1691326eaf.1.1797523326525; Thu, 17 Dec 2026
 08:02:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217152935.901203-1-wirsbf@gmail.com>
 <be5bdac2-93c8-4e79-b54b-251928361ad4@amd.com>
In-Reply-To: <be5bdac2-93c8-4e79-b54b-251928361ad4@amd.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Thu, 17 Dec 2026 11:01:55 -0500
X-Gm-Features: Aa3M54qL5gSPB7P8MHhV7VLVFRAojguzjEbo97CYE-IxUslspqaiLI-DisO6mQ0
Message-ID: <CADnq5_MD5D=eeNymKu=OmEPMVjJ4BRSqvgM967gw_4s0pWnYJg@mail.gmail.com>
Subject: Re: [PATCH v2] drm/amdgpu: fix list walk race in
 amdgpu_vm_lock_individual()
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Li Sheng <wirsbf@gmail.com>, Alex Deucher <alexander.deucher@amd.com>, 
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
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

Applied.  Thanks!

On Thu, Dec 17, 2026 at 10:56=E2=80=AFAM Christian K=C3=B6nig
<christian.koenig@amd.com> wrote:
>
> On 12/17/26 16:29, Li Sheng wrote:
> > While vm->individual_lock is dropped to lock a BO, the BO can be moved
> > from the individual idle list to the needs_update list. Advancing prev
> > unconditionally then skips the next BO and leaves prev pointing to a BO
> > which is not locked.
> >
> > Only advance prev if the BO is still the next entry on the list.
> >
> > Fixes: 4cdbba5a16aa ("drm/amdgpu: restructure VM state machine v4")
> > Signed-off-by: Li Sheng <wirsbf@gmail.com>
>
> Reviewed-by: Christian K=C3=B6nig <christian.koenig@amd.com>
>
> > ---
> > v2: keep the prev cursor and only advance it if the BO is still on the
> >     idle list (Christian)
> >
> >  drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c | 3 ++-
> >  1 file changed, 2 insertions(+), 1 deletion(-)
> >
> > diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/a=
md/amdgpu/amdgpu_vm.c
> > index a99c2ef14..0a2c6aa47 100644
> > --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> > +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> > @@ -500,7 +500,8 @@ int amdgpu_vm_lock_individual(struct amdgpu_vm *vm,=
 struct drm_exec *exec,
> >
> >                       spin_lock(&vm->individual_lock);
> >               }
> > -             prev =3D prev->next;
> > +             if (prev->next =3D=3D &bo_va->base.vm_status)
> > +                     prev =3D prev->next;
> >       }
> >       spin_unlock(&vm->individual_lock);
> >
>
