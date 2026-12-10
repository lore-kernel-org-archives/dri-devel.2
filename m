Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9934606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 18:28:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ni6GUO3i
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6261310ED70;
	Thu, 10 Dec 2026 18:28:36 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4445910ED70
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 18:28:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E6DBA45B1C
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 18:28:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B83AC1F0092B;
 Thu, 10 Dec 2026 18:28:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796927309;
 bh=Kf1LoV60KhjNYLm0t3DunrdZkxp8YxOD/yDO5Xa/KfY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ni6GUO3igFXKGMlWceZZAECVc1QWRpoXvdb+ceV3lyhhKfa4N2+Z2u6szjBjMpvpZ
 gQfhS3h91rt91XkchMvRZ4x1JjJnzif19JJ+Sl6evU5uWJNQHzjkjWzMHukC+xh3nI
 nBv5cpLo9Z1aJ9day+pzY3I8t42ryRXwFu4Ey2CvUaZVwfPTVl8vd2TTQlOPJRS05b
 1BUwHXuVhCDL42gER4s7d4vNP8py/2LSUfFbqW8OAeZPLRIt5BbR2KBz8Efxin8ubC
 3C8omqCgxnWFx8g0/IEh6JMN7SbzvSMF4bZ+23+MIEzB8WSZ/JCjgZzXEKEX7lXNVb
 24LDkaxHxxhQw==
Message-ID: <sashiko-outbox-261848@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v2 16/16] drm/msm/a6xx: Wire up IFPC on A623
To: "Konrad Dybcio" <konradybcio@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261210-topic-a6xx_ifpc-v2-16-84b7f1c14eef@oss.qualcomm.com>
References: <20261210-topic-a6xx_ifpc-v2-0-84b7f1c14eef@oss.qualcomm.com>
 <20261210-topic-a6xx_ifpc-v2-16-84b7f1c14eef@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 18:28:29 +0000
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
- [Medium] drm/msm/a6xx: unsynchronized access to ifpc_counter_last and
  ifpc_count
- [Medium] drm/msm/a6xx: A623 IFPC pwrup_reglist accesses A660-only
  UCHE_CMDQ_CONFIG
--

commit 37bc3da9edeee4ce711586d36347557b47a1dbde
Author: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

drm/msm/a6xx: Wire up IFPC on A623

This commit enables IFPC on Adreno 623 by adding ADRENO_QUIRK_IFPC and
wiring the A623 catalog entry to the A650 IFPC and power-up register
lists.

> diff --git a/drivers/gpu/drm/msm/adreno/a6xx_catalog.c b/drivers/gpu/drm/=
msm/adreno/a6xx_catalog.c
> index 3daef84830434..8f377f7911fad 100644
> --- a/drivers/gpu/drm/msm/adreno/a6xx_catalog.c
> +++ b/drivers/gpu/drm/msm/adreno/a6xx_catalog.c
> @@ -1216,7 +1216,8 @@ static const struct adreno_info a6xx_gpus[] =3D {
>  		.gmem =3D SZ_512K,
>  		.inactive_period =3D DRM_MSM_INACTIVE_PERIOD,
>  		.quirks =3D ADRENO_QUIRK_HAS_CACHED_COHERENT |
> -			ADRENO_QUIRK_HAS_HW_APRIV,
> +			ADRENO_QUIRK_HAS_HW_APRIV |
> +			ADRENO_QUIRK_IFPC,

[Severity: Medium]
Does enabling ADRENO_QUIRK_IFPC expose a data race on
a6xx_gpu->ifpc_counter_last and a6xx_gpu->ifpc_count?

On runtime resume, msm_devfreq_resume() clears df->suspended and restarts
devfreq polling before msm_gpu_hw_init() runs.  hw_init() then writes
ifpc_counter_last under gpu->lock and gmu.lock, while devfreq polling
reads and updates ifpc_counter_last under gpu->devfreq.lock only:

CPU0                                 CPU1
msm_gpu_submit()
  pm_runtime_get_sync()
    a6xx_gmu_pm_resume()
      msm_devfreq_resume()
        df->suspended =3D false
  msm_gpu_hw_init()
    hw_init() [gpu->lock, gmu.lock]
                                     msm_devfreq_get_dev_status()
                                       lock(&df->lock)
                                       a6xx_gpu_busy()
                                         a6xx_ifpc_count_update()
      ifpc_counter_last =3D ...              read/write ifpc_counter_last
                                             <-- data race

Because the two paths share no lock, concurrent updates can corrupt the
IFPC delta accounting.

Separately, a6xx_debugfs_init() exposes ifpc_count via debugfs_create_u32(),
so debugfs reads perform plain unlocked loads racing with the plain +=3D
update in a6xx_ifpc_count_update().

[ ... ]

> @@ -1224,6 +1225,8 @@ static const struct adreno_info a6xx_gpus[] =3D {
>  			.gbif_cx =3D a640_gbif,
>  			.gmu_cgc_mode =3D 0x00020200,
>  			.prim_fifo_threshold =3D 0x00010000,
> +			.ifpc_reglist =3D &a650_ifpc_reglist,
> +			.pwrup_reglist =3D &a650_pwrup_reglist,

[Severity: Medium]
Is REG_A6XX_UCHE_CMDQ_CONFIG (0x0e3c) in a650_pwrup_reglist actually
implemented on Adreno 623?

A623 is ADRENO_6XX_GEN3, yet a6xx_gpu_state.h isolates 0x0e3c in
a660_registers[] and both a6xx_get_crashdumper_registers() and
a6xx_get_ahb_gpu_registers() skip it when !adreno_is_a660_family() as
unsupported on older generations.  hw_init() never writes it on GEN3.

In hw_init(), a6xx_patch_pwrup_reglist() reads pwrup_reglist via AHB
after setting REG_A6XX_CP_AHB_CNTL to 0x1 (error on default slave
response), and SQE restores it on every IFPC exit.  If 0x0e3c is
unimplemented on A623, those accesses trigger CP AHB errors or GPU hangs.

Should A623 use a power-up reglist without REG_A6XX_UCHE_CMDQ_CONFIG, or
has 0x0e3c been verified on A623 silicon?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-topic-a6xx=
_ifpc-v2-0-84b7f1c14eef@oss.qualcomm.com?part=3D16
