Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5628606A324
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 17:46:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R1+4SdEI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3578A10EE43;
	Wed, 16 Dec 2026 17:46:17 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A2DDA10EE43
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 17:46:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A21486372A;
 Wed, 16 Dec 2026 17:46:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43A2B1F01562;
 Wed, 16 Dec 2026 17:46:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797443169;
 bh=Cuyw2PhZOIn19OTg99htM+gWs2q/M0odeQHbSSt008g=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=R1+4SdEIZauEonaTIOm0zVqSHW/3wQ87k93XOScZ/P+OrkYQSWybtWzT3MQyTQ+Dt
 E8Mb96QMmrzLDABDgDjngs+DIKhprIwQutJSBfHsdB+edRpFF2pV7uj9SpaF7zrSxX
 cV+q6zBQZEwztNBjWhoMyQ9p+5p88hdG7HIS1CaGb4eOqbQedcDuhglClbJISHEBpE
 Np9eKz05HYkwgAe8l1fD2Ut7J3SBPWs25U7EEqUpTgNVPjFSnKkGzgjl4xyzolAiNE
 Pi/317pVdQfZ9+8Q6wSES2EFt52yqMPW48CJTEbnB3i6FtwshxJJUxIgocTooPyTc5
 9rIzixfzZ9sCA==
Message-ID: <sashiko-outbox-273611@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] drm/msm: Split GMEM base determination from
 programming
To: "Connor Abbott" <cwabbott0@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261216-b4-msm-gmem-base-a7xx-v1-1-cbbab670f691@gmail.com>
References: <20261216-b4-msm-gmem-base-a7xx-v1-0-cbbab670f691@gmail.com>
 <20261216-b4-msm-gmem-base-a7xx-v1-1-cbbab670f691@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 17:46:08 +0000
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
- [Medium] drm/msm: hw_init() unconditionally programs UCHE GMEM range
  on A650/A702/A730
--

commit 8949d9a2073df5c748e3ee632ca19011a393d108
Author: Connor Abbott <cwabbott0@gmail.com>

drm/msm: Split GMEM base determination from programming

This commit adds a gmem_base field to struct adreno_gpu, initializes it in
adreno_gpu_init(), and uses it when programming the UCHE GMEM range
registers on A5xx, A6xx/A7xx, and A8xx GPUs.

> diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/=
adreno/a6xx_gpu.c
> index b28874ef95769..a01b7a4a6f99d 100644
> --- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
> +++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c

[ ... ]

> @@ -1282,18 +1281,11 @@ static int hw_init(struct msm_gpu *gpu)
>  		gpu_write64(gpu, REG_A6XX_UCHE_WRITE_THRU_BASE, adreno_gpu->uche_trap_=
base);
>  	}
> =20
> -	if (!(adreno_is_a650_family(adreno_gpu) ||
> -	      adreno_is_a702(adreno_gpu) ||
> -	      adreno_is_a730(adreno_gpu))) {
> -		gmem_range_min =3D (adreno_is_a740_family(adreno_gpu) ||
> -				  adreno_is_a722(adreno_gpu)) ? SZ_16M : SZ_1M;
> +	/* Set the GMEM VA range [gpu->gmem_base:gpu->gmem_base + gpu->gmem - 1=
] */
> +	gpu_write64(gpu, REG_A6XX_UCHE_GMEM_RANGE_MIN, adreno_gpu->gmem_base);
> =20
> -		/* Set the GMEM VA range [0x100000:0x100000 + gpu->gmem - 1] */
> -		gpu_write64(gpu, REG_A6XX_UCHE_GMEM_RANGE_MIN, gmem_range_min);
> -
> -		gpu_write64(gpu, REG_A6XX_UCHE_GMEM_RANGE_MAX,
> -			gmem_range_min + adreno_gpu->info->gmem - 1);
> -	}
> +	gpu_write64(gpu, REG_A6XX_UCHE_GMEM_RANGE_MAX,
> +		adreno_gpu->gmem_base + adreno_gpu->info->gmem - 1);
> =20
>  	if (adreno_is_a7xx(adreno_gpu))
>  		gpu_write(gpu, REG_A6XX_UCHE_CACHE_WAYS, BIT(23));

[Severity: Medium]
Is hw_init() supposed to start programming REG_A6XX_UCHE_GMEM_RANGE_MIN
and REG_A6XX_UCHE_GMEM_RANGE_MAX on A650-family, A702, and A730 GPUs?

Previously these writes were skipped on those targets, leaving the
hardware reset values intact.  Since adreno_gpu_init() sets
adreno_gpu->gmem_base to 0 for them, hw_init() now overwrites those
registers with [0, info->gmem - 1].

On A730, a7xx_patch_pwrup_reglist() also reads these registers back via
a7xx_pwrup_reglist_regs and replays the overwritten values across IFPC
and preemption.

If preserving the prior hardware behavior is intended, these writes could
be guarded with if (adreno_gpu->gmem_base).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-b4-msm-gme=
m-base-a7xx-v1-0-cbbab670f691@gmail.com?part=3D1
