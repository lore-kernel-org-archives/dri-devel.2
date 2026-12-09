Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CD7D606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 21:56:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J8jpE5Nr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 39C9710E15D;
	Wed,  9 Dec 2026 21:56:37 +0000 (UTC)
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com
 [209.85.161.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D535C10E15D
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 21:56:30 +0000 (UTC)
Received: by mail-oo1-f52.google.com with SMTP id
 006d021491bc7-71ac8129d95so70130eaf.2
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 13:56:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796853390; cv=none;
 d=google.com; s=arc-20260327;
 b=bgbQBV7fyik7MpDwHn1FuG+I/DKZ+/+V0Dq0dpvFlFuzMRzenlluk+2TiI8F5ieysY
 jpnb8df7nU+ktx8E9UhCbAbK3Qnt65pGdFZpKxHSDq3/JJofKEUxDN5C2SA1anDeGND1
 CfXlHuHunR0upA1vxuFJ+7trKPKj+q3OYI6hc6UkXGc4jB+Mzlev3CDikbDYKvCcRUMh
 W6ctn+fAmd+2bjYbPp9dIxfKzD6B9wC3ZJ+ReDji4niqGVhNt4s3Ll7MSvUzw9ecG5JS
 lehrVaY1RRldaK/PoYHeVlGmri5fuXukBMU202DYvfd7OblPwxl2UgtFj7e/gVo49MDw
 Unyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=o0xAT3FeImzUyUNbVK29bZUMRYivEG4EOEGw709/vG4=;
 fh=5+tga4NLbWsSOYLLTfuze5v+hetfbkESA7WYGcPaaQM=;
 b=HvLbom6Bu92sLqczDpy/iEhLKXRPX19CTFQflXG5rqrI0hkIc+wmYk02REpNrf+Ek8
 N0NcqZqL/Jgdg9fCj3Kdd17oYEx4Ib2+jX2lQCaB+sdfmSWxbxlBIlegYYJK13WPysnv
 sW12AVQsUCoO9lhjZ+K4xm0xNCgopovMoYcbzek9EyPXQDmHI8ppTzeKuxGLHK/Cw9CF
 tfiXCu5jnopChttBFJBDW3prWDkzijVTZKGpJooJWa6hh9eECEkxVwy/iAiwuXxzKb8V
 izaBR+QXN1aSNuwY22JG+z1JMhlz2nqHXutS1jjLea+D8aBgXhm48rTJ+FVWfcr9IzTv
 oQMA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796853390; x=1797458190; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=o0xAT3FeImzUyUNbVK29bZUMRYivEG4EOEGw709/vG4=;
 b=J8jpE5NrzmN0OUBUNjbNX01YcKUwYYntna1zBbQlFiJPZS5YzyIuViLB01s3Wv4Moy
 9A5Stotg9I5546NFoJzu2ympGTKzpC9ChokP3rI+2GvuWHwwA2D8PZnfSLbhvtlVL/wD
 eI8xH96M3iZEYuK74gDu1c+IPDkJaJlhdh7xxKV3KwCC27qPRHuU6B7w6OMALM4q1L2C
 UdH8YP7IQVLHhR/LBK7pRL6tlSa955+TosiqckyEwr/RGnVy6nGlTA2SdhIfQpb2XQhl
 LSBbGqr1D5WnnHWhDxDZ+AUAM406P+U2tJvfK6/CVK2oOvTEvvXCRfqE72/4ywxwfIAt
 wOyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796853390; x=1797458190;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=o0xAT3FeImzUyUNbVK29bZUMRYivEG4EOEGw709/vG4=;
 b=aUc+xozOr8UQ3plpbSmVHYctyZDb+IHwcs9kq6p4kVLvHeOUWa3AVWq8X3dVlafDN2
 zVI4/sCI2PqTW30O6zuTRVKFQ5n3/+0HHLFc5DDGIMSPXz8wCOxHtf0qeGwK12mCxx/Y
 ZKlbjJIBydkUBSdCWyAy/RSYy93H6fBGJrkXwJYXMDpDsPPmUyhxrfE09X8q5FFtusZQ
 w2o5kEF3K9dLmu2nOJ0hMGXUFDxg4xXuogJRUVvVBwYZgsfJcihTmi3Evqe5NKuqD83Q
 iygZNgqwghG7TmDaQew+ngsretrMi8dII0g6mtotuP1e8hUj0EGqEWBztmaLrVgvxjgL
 NCpg==
X-Forwarded-Encrypted: i=1;
 AL+hErFen6TGHfT7kkl9+zMLk0FApiYJ8ZVWGL7oGYzt8MNJ4fcAm9bu3E3cOckcOyraKCP1BbOVmkEgelY=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/Olq5v1MwKLYo62Z/6h7hK++lYYYybBVuQ8j/zHA6PPLGanEqx
 BJfRSpKQK4iXF3p3A/HxVAFY4MQ6MR7qgmw1UkPmo6dwjnxEh0iTyOkW0epXiX05GOk8MB9sjhu
 1K+ZD6BFkphqwMJlQGsiFyFmA9O18usU=
X-Gm-Gg: AZFdTZctNWABSzbAcHpBub4plBnaKw4yKtPSQIQM0u/ivlUsTDjcAVqCv3nloIvTxen
 J8hRdxItb5/0pX9hUbqlaIQPjS1a8H8l4gcRAHDDq04+5he1Karh2F1tB5X9KHhE8TfOIGkSB37
 nayebar9njHFnaXGktb8Ks1I24Qi59wLbenmh2FQTKv4ASYgQ7ykQOkorn1o6LcoZF0SDvuF14p
 /NAW3h+Gb3PWtVq/leWRqISnH3TFIRV1tmzegiP3b37mWrUa5fUVx5qz7S+tXRifFovfid6iXjP
 yRDfwW8szT4YowdDPUegx4kDREHWiQeFMEIyyCeLc6fqdbGuNbOWyyQkdu/dp8/B0LOxnyp/fiL
 pwRa2Gnyu8px96RTfXkD6x1mEoGJ6qyLZdKGu6hl9xGAAlLcCHRJVmgjRQO5TiY6578Sv1l/W14
 TA1cPFlqodb5jzDAPw0huuowfZ7SB2Jv7dxMm1ZOwYdWsYOG//L+RT9wJBfD8=
X-Received: by 2002:a05:6820:3399:10b0:71c:279f:c8b7 with SMTP id
 006d021491bc7-71c30a1e115mr2444561eaf.0.1796853389914; Wed, 09 Dec 2026
 13:56:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209-amdgpu-gart-v2-1-cc05c81ee75c@gmail.com>
In-Reply-To: <20261209-amdgpu-gart-v2-1-cc05c81ee75c@gmail.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Wed, 9 Dec 2026 16:56:18 -0500
X-Gm-Features: Aa3M54qv6dVy8g14Vd-t9aRtss7eqbJhTmvlJT1vSALL5gPsf64P208VaTCJIbA
Message-ID: <CADnq5_ODSOyaKJ_DNADpWx0Csv+A=yL_O5dVn7-C0hN1GgCg4Q@mail.gmail.com>
Subject: Re: [PATCH v2] drm/amdgpu: Unreserve the GART BO before freeing it on
 bind failure
To: shyckless@gmail.com
Cc: alexander.deucher@amd.com, christian.koenig@amd.com, simona@ffwll.ch, 
 Felix.Kuehling@amd.com, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, amd-gfx@lists.freedesktop.org, 
 airlied@gmail.com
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

On Wed, Dec 9, 2026 at 10:31=E2=80=AFAM Suyuan Wang via B4 Relay
<devnull+shyckless.gmail.com@kernel.org> wrote:
>
> From: Suyuan Wang <stevewong@hust.edu.cn>
>
> When amdgpu_ttm_alloc_gart() fails in amdgpu_gart_table_ram_alloc(),
> the code calls amdgpu_gart_table_ram_free() while the BO is still
> reserved:
>
>         ret =3D amdgpu_ttm_alloc_gart(&adev->gart.bo->tbo);
>         if (ret)
>                 amdgpu_gart_table_ram_free(adev);
>         amdgpu_bo_unreserve(bo);
>
>         return 0;
>
> amdgpu_gart_table_ram_free() reserves the same BO again, so it waits
> for a reservation that the current task already holds. If the wait is
> interrupted and the cleanup returns, amdgpu_gart_table_ram_alloc()
> still returns success although adev->gart.bo has been cleared, and
> gmc_v9_0_sw_init() goes on without the GART table.
>
> Unreserve the BO before calling amdgpu_gart_table_ram_free(), and return
> the error from amdgpu_ttm_alloc_gart() instead of reporting success.
>
> Found with a static analysis tool and checked by hand.
>
> Fixes: c9a502e981a9 ("drm/amdgpu: Allocate GART table in RAM for AMD APU"=
)
> Cc: stable@vger.kernel.org
> Reviewed-by: Christian K=C3=B6nig <christian.koenig@amd.com>
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
> ---
> Changes in v2:
> - Return ret at the end instead of a separate return in the error
>   branch, and add Christian's Reviewed-by (Christian).
>
> v1: https://lore.kernel.org/all/20261209-amdgpu-gart-v1-1-873601df54d7@gm=
ail.com/
>
> Compile tested on x86_64 (W=3D1, no new warnings). This path is only
> used when gmc_v9_0 puts the GART table in system memory
> (adev->gmc.real_vram_size =3D=3D 0), and I don't have such a system to te=
st
> it.
> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c b/drivers/gpu/drm/a=
md/amdgpu/amdgpu_gart.c
> index c4c21dbbbdbf..614c112062e8 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c
> @@ -200,11 +200,11 @@ int amdgpu_gart_table_ram_alloc(struct amdgpu_devic=
e *adev)
>         adev->gart.ptr =3D page_to_virt(p);
>         /* Make GART table accessible in VMID0 */
>         ret =3D amdgpu_ttm_alloc_gart(&adev->gart.bo->tbo);
> +       amdgpu_bo_unreserve(bo);
>         if (ret)
>                 amdgpu_gart_table_ram_free(adev);
> -       amdgpu_bo_unreserve(bo);
>
> -       return 0;
> +       return ret;
>
>  error_resv:
>         amdgpu_bo_unreserve(bo);
>
>
>
>
