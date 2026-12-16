Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B13EE606A322
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 18:07:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hm6rzTQF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2D362112B76;
	Wed, 16 Dec 2026 18:07:26 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C63F0112B74
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 18:07:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6C62A4675C;
 Wed, 16 Dec 2026 18:07:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3602D1F0156A;
 Wed, 16 Dec 2026 18:07:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797444439;
 bh=+wBnOIXEAIondgcFu7Ia1ybiAhlBGuOWtJluGC/hbBw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Hm6rzTQFYxQXugjUG+AA6rX6LPDPHpNjHkR+VU0JWwZg+hF9qGTbgjr4mlIjFVKQ2
 8ozWpc6lKL0nehOn9Z1i1vqPGLhijmtOQJIFsmG1PKOS9zDYOUtXVW6FG/jJe50+ep
 p93vaxok0pVYI1Pn1NIQs97QVh24gxcC0JPHp7EVuLWWkcNlt1wJ4np3rGz67EzWjD
 cR+UW37L+KdkWtoLhiK9uV/afAJnNist9a4niu8Ci6tpPBaMbmlZaeZUIyMdFXVRsR
 4zdVrJU/D07j958yczA9D7tlsEffHwX0xorCGv1Hwd986XscDN+ySxbpfOqHb4g1PG
 3P4BFXCyXK6Lg==
Message-ID: <sashiko-outbox-273637@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] drm/msm: Add MSM_PARAM_GMEM_BASE_V2
To: "Connor Abbott" <cwabbott0@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261216-b4-msm-gmem-base-a7xx-v2-2-2e079d2b7264@gmail.com>
References: <20261216-b4-msm-gmem-base-a7xx-v2-0-2e079d2b7264@gmail.com>
 <20261216-b4-msm-gmem-base-a7xx-v2-2-2e079d2b7264@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 18:07:18 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/msm: MSM_PARAM_GMEM_BASE silently changes from 0x100000
  to 0 on A702
--

commit 13c987b6369bf6c22826d66c4debc165e2bd438b
Author: Connor Abbott <cwabbott0@gmail.com>

drm/msm: Add MSM_PARAM_GMEM_BASE_V2

This commit adds the MSM_PARAM_GMEM_BASE_V2 parameter returning
adreno_gpu->gmem_base and updates MSM_PARAM_GMEM_BASE to return
adreno_gpu->gmem_base for ADRENO_8XX_GEN1 and families older than
ADRENO_6XX_GEN3.

> diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.c b/drivers/gpu/drm/ms=
m/adreno/adreno_gpu.c
> index 2c0f4d4dad918..9e31cb88f2b98 100644
> --- a/drivers/gpu/drm/msm/adreno/adreno_gpu.c
> +++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
> @@ -383,12 +383,23 @@ int adreno_get_param(struct msm_gpu *gpu, struct ms=
m_context *ctx,
>  		*value =3D adreno_gpu->gmem;
>  		return 0;
>  	case MSM_PARAM_GMEM_BASE:
> +		/*
> +		 * This is wrong! However it is kept for backwards
> +		 * compatibility with (broken) old userspace. Older Mesa relies
> +		 * on this being 0 for ADRENO_6XX_GEN3 up to A7xx, but the
> +		 * actual value is non-zero for some A7xx. It still relies on
> +		 * it being correct up on A6XX_GEN1 through A6XX_GEN2, so still
> +		 * return the correct value there.
> +		 */
>  		if (adreno_gpu->info->family >=3D ADRENO_8XX_GEN1)
> -			*value =3D SZ_64M;
> +			*value =3D adreno_gpu->gmem_base;
>  		else if (adreno_gpu->info->family >=3D ADRENO_6XX_GEN3)
>  			*value =3D 0;
>  		else
> -			*value =3D 0x100000;
> +			*value =3D adreno_gpu->gmem_base;

[Severity: Medium]
Does this change MSM_PARAM_GMEM_BASE on A702 from 0x100000 to 0?

In a6xx_catalog.c, A702 has family ADRENO_6XX_GEN1, so it takes the
fallback else branch in adreno_get_param().  However, adreno_gpu_init()
excludes adreno_is_a702() from the SZ_1M assignment and sets
adreno_gpu->gmem_base to 0.

Previously MSM_PARAM_GMEM_BASE returned 0x100000 on A702, so returning
adreno_gpu->gmem_base here silently changes the legacy UAPI value for
older userspace on A702.  If A702 needs to keep the old behavior for
backwards compatibility, this branch should preserve 0x100000 on A702.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-b4-msm-gme=
m-base-a7xx-v2-0-2e079d2b7264@gmail.com?part=3D2
