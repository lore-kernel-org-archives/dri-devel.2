Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCB76606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 17:58:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R3fskEbg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 500C010E2E2;
	Thu, 10 Dec 2026 17:58:25 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5F17810E2E2
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 17:58:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 883FA60616
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 17:58:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D8121F00936;
 Thu, 10 Dec 2026 17:58:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796925498;
 bh=J/Yp8tI0UpfQxXSa9T9eUhy/3/3R6BWp/tj0nNtEdjs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=R3fskEbgdCEMGH3dYNPEMR9GelX3yCcZO7qqU+aUa/rcki14/hdwKirBs0vHxLyG3
 WMGfV3/gK/tcxchEv1IYGyniZzzP/0hsNZUcibun1w7gjjgZEieqaiaqlnuieWKto/
 ME6hwcJixh+A4Li9fHcikgPIW/ihWXN29p5WmoBML0f0aGTpMFN5CB6zjYtQ/RBHPe
 e7Uk9Ue+IGsjtzoiaULYOre2R5J1NmEkVivw3Wl+gAg4o12s1x4nbyk275FC1mGFZR
 csxFnEE54qvlVwDXX2jkOTdwxUjtCtSvq89iol9B7wdTO4ini8gnUrJrLzrnYVu1Xs
 3lkGMLMVvkvsg==
Message-ID: <sashiko-outbox-261799@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 03/16] drm/msm/adreno: Use chip IDs for model helpers
To: "Konrad Dybcio" <konradybcio@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261210-topic-a6xx_ifpc-v2-3-84b7f1c14eef@oss.qualcomm.com>
References: <20261210-topic-a6xx_ifpc-v2-0-84b7f1c14eef@oss.qualcomm.com>
 <20261210-topic-a6xx_ifpc-v2-3-84b7f1c14eef@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 17:58:17 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/msm/adreno: adreno_is_chip_id() breaks A8xx GEN2 after
  slice info update
- [High] drm/msm/adreno: adreno_is_a702() drops chip ID 0x07000400,
  breaking A704 init
--

commit ebba0ffcec624fe2567699b761dfcd8cc38f1116
Author: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

drm/msm/adreno: Use chip IDs for model helpers

This commit replaces adreno_is_revn() and direct gpu->info->chip_ids[0]
checks with a new adreno_is_chip_id() helper that compares gpu->chip_id,
and adds A615 to adreno_is_a615_family().

> diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.h b/drivers/gpu/drm/ms=
m/adreno/adreno_gpu.h
> index 5598eb336be21..d98f9e5726875 100644
> --- a/drivers/gpu/drm/msm/adreno/adreno_gpu.h
> +++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.h
> @@ -292,11 +292,12 @@ static inline uint8_t adreno_patchid(const struct a=
dreno_gpu *gpu)
>  	return gpu->chip_id & 0xff;
>  }
> =20
> -static inline bool adreno_is_revn(const struct adreno_gpu *gpu, uint32_t=
 revn)
> +static inline bool adreno_is_chip_id(const struct adreno_gpu *gpu,
> +				     uint32_t chip_id)
>  {
>  	if (WARN_ON_ONCE(!gpu->info))
>  		return false;
> -	return gpu->info->revn =3D=3D revn;
> +	return gpu->chip_id =3D=3D chip_id;
>  }

[Severity: High]
Does comparing gpu->chip_id break the A8xx GEN2 model helpers after GMU
resume?

During the first a6xx_gmu_resume(), a8xx_gpu_get_slice_info() mutates
bits 7:4 of adreno_gpu->chip_id in place on ADRENO_8XX_GEN2 GPUs:

drivers/gpu/drm/msm/adreno/a8xx_gpu.c:a8xx_gpu_get_slice_info() {
	...
	adreno_gpu->chip_id |=3D FIELD_PREP(GENMASK(7, 4), hweight32(slice_mask));
	...
}

Once bits 7:4 are non-zero, adreno_is_x285_family(), adreno_is_a829(),
adreno_is_a840(), adreno_is_a845(), and adreno_is_a850() all return false
since their base chip IDs have bits 7:4 zeroed.

As a result, a6xx_rpmh_stop() polls BIT(16) instead of BIT(30) and times
out powering off the GPU RSC on suspend, and A845/A850 leave the spurious
PIPE_BV RTWROVF interrupt unmasked in hw_init().

[ ... ]

>  static inline int adreno_is_a702(const struct adreno_gpu *gpu)
>  {
> -	return gpu->info->chip_ids[0] =3D=3D 0x07000200;
> +	return adreno_is_chip_id(gpu, 0x07000200);
>  }

[Severity: High]
Does this break Adreno A704 (0x07000400)?

In drivers/gpu/drm/msm/adreno/a6xx_catalog.c, A702 and A704 share a catalog
entry (ADRENO_CHIP_IDS(0x07000200, 0x07000400)) with a702_sqe.fw, so
checking chip_ids[0] previously matched both.

With 0x07000400 omitted, adreno_is_a702() returns false on A704.
a6xx_ucode_check_version() then rejects a702_sqe.fw and fails
a6xx_ucode_load() with -EPERM.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-topic-a6xx=
_ifpc-v2-0-84b7f1c14eef@oss.qualcomm.com?part=3D3
