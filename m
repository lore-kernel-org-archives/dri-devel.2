Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A28CD606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 17:58:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZDv1quUA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 121AE10E057;
	Thu, 10 Dec 2026 17:58:02 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 739D610E057
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 17:57:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 169F74506D
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 17:57:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA00D1F0092B;
 Thu, 10 Dec 2026 17:57:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796925475;
 bh=CQwbTZTAc+D9LSvMePawPUgxZG6ywqPbSzvBSoX2FIs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ZDv1quUAaSdrE9bRMlIb7Knbq6RN2TPrkeIqnlXgriAoXlfvTI2BhwuhV1ZDncvRd
 s0xBhjq0n8M7eXswKZpEuyutFY0PpBHWy5s4DwTinbH7ISwDT98uv+OzmYZIiUS2Z/
 blguF9o6koau8z7K+59iRD4XtAZXjCPWkCo8dNo59Ope0pLEPwjW1yduIbrZkM6kvY
 E6y6cOQ88WNJlD899L3OXJ36cg2j/m3tVlnH/utbqmGpw8AFkVP37Lzk94vOCDQDcY
 G2rzY4SiH1u3Y9XfYpgWZ3F0/m1UPE/rTM6B3PwOtG3MpWQgOiED8SKb+YpkCUfDe1
 kPgTNTP3auCvA==
Message-ID: <sashiko-outbox-261798@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 06/16] drm/msm/a6xx: Fix up some magic writes for A690
To: "Konrad Dybcio" <konradybcio@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261210-topic-a6xx_ifpc-v2-6-84b7f1c14eef@oss.qualcomm.com>
References: <20261210-topic-a6xx_ifpc-v2-0-84b7f1c14eef@oss.qualcomm.com>
 <20261210-topic-a6xx_ifpc-v2-6-84b7f1c14eef@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 17:57:54 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/msm/a6xx: redundant adreno_is_a690() checks and duplicate
  QOS write
--

commit a3a61ff1281af86e3a2993c4604127240fafad4b
Author: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

drm/msm/a6xx: Fix up some magic writes for A690

This commit updates Adreno A690 register programming in hw_init() and
a6xx_llc_activate() to match A660 and kgsl.

> diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/=
adreno/a6xx_gpu.c
> index 00d71383b4438..7a29eeb245071 100644
> --- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
> +++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
> @@ -1256,9 +1256,11 @@ static int hw_init(struct msm_gpu *gpu)
>  		gpu_write(gpu, REG_A6XX_GBIF_QSB_SIDE3, 0x00071620);
>  	}
> =20
> -	if (adreno_is_a610_family(adreno_gpu) ||
> -	    adreno_is_a640_family(adreno_gpu) ||
> -	    adreno_is_a650_family(adreno_gpu)) {
> +	if (adreno_is_a690(adreno_gpu)) {
> +		gpu_write(gpu, REG_A6XX_RBBM_GBIF_CLIENT_QOS_CNTL, 0x0);
> +	} else if (adreno_is_a610_family(adreno_gpu) ||
> +		   adreno_is_a640_family(adreno_gpu) ||
> +		   adreno_is_a650_family(adreno_gpu)) {
>  		gpu_write(gpu, REG_A6XX_RBBM_GBIF_CLIENT_QOS_CNTL, 0x3);

[ ... ]

> @@ -1316,9 +1318,12 @@ static int hw_init(struct msm_gpu *gpu)
>  		gpu_write(gpu, REG_A6XX_CP_ROQ_THRESHOLDS_1, 0x8040362c);
>  	}
> =20
> -	if (adreno_is_a660_family(adreno_gpu))
> +	if (adreno_is_a660_family(adreno_gpu) || adreno_is_a690(adreno_gpu))
>  		gpu_write(gpu, REG_A7XX_CP_LPAC_PROG_FIFO_SIZE, 0x00000020);

[ ... ]

> @@ -2013,7 +2018,7 @@ static void a6xx_llc_activate(struct a6xx_gpu *a6xx=
_gpu)
>  		/* On A660, the SCID programming for UCHE traffic is done in
>  		 * A6XX_GBIF_SCACHE_CNTL0[14:10]
>  		 */
> -		if (adreno_is_a660_family(adreno_gpu))
> +		if (adreno_is_a660_family(adreno_gpu) || adreno_is_a690(adreno_gpu))
>  			gpu_rmw(gpu, REG_A6XX_GBIF_SCACHE_CNTL0, (0x1f << 10) |
>  				(1 << 8), (gpu_scid << 10) | (1 << 8));

[Severity: Low]
Are these adreno_is_a690() checks redundant since A690 is already in the
A660 family?

In a6xx_catalog.c, A690 sets .family =3D ADRENO_6XX_GEN4, which is what
adreno_is_a660_family() checks.  The added || adreno_is_a690(adreno_gpu)
operands in hw_init() and a6xx_llc_activate() are therefore unreachable
dead code.

In hw_init(), a later adreno_is_a660_family() block already writes 0x0 to
REG_A6XX_RBBM_GBIF_CLIENT_QOS_CNTL, so A690 writes 0x0 twice while other
A660-family GPUs still write 0x3 first.  Checking adreno_is_a660_family()
in the first block and dropping the later write would avoid both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-topic-a6xx=
_ifpc-v2-0-84b7f1c14eef@oss.qualcomm.com?part=3D6
