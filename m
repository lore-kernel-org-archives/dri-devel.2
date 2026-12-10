Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1731C606A335
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 18:21:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m2qurOpG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 749A2112D98;
	Thu, 10 Dec 2026 18:21:16 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 576E9112D98
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 18:21:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id CF92A61D75
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 18:21:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 756FC1F0092B;
 Thu, 10 Dec 2026 18:21:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796926868;
 bh=ZQ3xlueJGonT6RzvgDOBrbmNmU+NddwXDhgkW+HNc3s=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=m2qurOpGwmEzQwgaVH+j7s8MJ4K+KUkSVmHZ7+HG3HgWXeaNaTea3Q3DxQq0sPXrM
 /hRKaTujGUaTJkuYOdIFB9KepTSv0DvjPspXpjv8Rvr1pT4PijeN3BjSe62tmVXKiP
 vMs2HFAq91MxPvah4+2GBOpEZArHjD+773hhmGUOplM1oN5LNba2ltyJ4JnVyexd99
 BThnZGm+hdn3bdx9Gr+hzOfW3aGpoxz6KzBSY+eFvbmpZ5zRDFZCxAjId4wo4oZsIF
 IV0WNgv1jb/Ht25UAZFekFzIwqia1OYqbSZZXS4Nz95bGcEO3X7JuW3/RhyV92VJKO
 qd40i8drcxsLA==
Message-ID: <sashiko-outbox-261831@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 13/16] drm/msm/a6xx: Add IFPC tables for Adreno 650
 family
To: "Konrad Dybcio" <konradybcio@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261210-topic-a6xx_ifpc-v2-13-84b7f1c14eef@oss.qualcomm.com>
References: <20261210-topic-a6xx_ifpc-v2-0-84b7f1c14eef@oss.qualcomm.com>
 <20261210-topic-a6xx_ifpc-v2-13-84b7f1c14eef@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 18:21:08 +0000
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
- [High] drm/msm/a6xx: unsupported UCHE_CMDQ_CONFIG in A650/A621
  pwrup_reglist
- [Low] drm/msm/a6xx: data race on ifpc_counter_last and ifpc_count
--

commit 60ba8ce04252819e2e40f77f5b10dfb192c422c8
Author: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

drm/msm/a6xx: Add IFPC tables for Adreno 650 family

This commit adds IFPC and power-up register restore lists for the Adreno
650 family and enables ADRENO_QUIRK_IFPC on Adreno 621, 650, 660, 663,
and 690.

> diff --git a/drivers/gpu/drm/msm/adreno/a6xx_catalog.c b/drivers/gpu/drm/=
msm/adreno/a6xx_catalog.c
> index e3e4f17efeede..2a09a8a8de2a9 100644
> --- a/drivers/gpu/drm/msm/adreno/a6xx_catalog.c
> +++ b/drivers/gpu/drm/msm/adreno/a6xx_catalog.c

[ ... ]

> +/* A650-family restore state adds bicubic weights and UCHE_CMDQ_CONFIG. =
*/
> +static const u32 a650_pwrup_reglist_regs[] =3D {

[ ... ]

> +	REG_A6XX_TPL1_BICUBIC_WEIGHTS_TABLE(4),
> +	REG_A6XX_UCHE_CMDQ_CONFIG,
> +	REG_A6XX_SP_DBG_ECO_CNTL,
> +};

[Severity: High]
Do Adreno 621 and Adreno 650 implement REG_A6XX_UCHE_CMDQ_CONFIG?

In a6xx_gpu_state.h, 0x0e3c (REG_A6XX_UCHE_CMDQ_CONFIG) is isolated in
a660_registers[], which a6xx_get_crashdumper_registers() skips whenever
!adreno_is_a660_family(), and hw_init() never writes it on A621 or A650.

Because a650_pwrup_reglist is assigned to A621 and A650 (ADRENO_6XX_GEN3),
a6xx_patch_pwrup_reglist() reads REG_A6XX_UCHE_CMDQ_CONFIG in hw_init()
and adds it to the SQE restore list.  On every IFPC wake-up, SQE writes
0x0e3c over AHB after REG_A6XX_CP_AHB_CNTL has been restored to 0x1,
triggering CP AHB error interrupts and potentially faulting the GPU.

Splitting REG_A6XX_UCHE_CMDQ_CONFIG into a separate A660-family power-up
register list for ADRENO_6XX_GEN4 GPUs would avoid touching it on A621
and A650.

[ ... ]

> @@ -1070,7 +1173,8 @@ static const struct adreno_info a6xx_gpus[] =3D {
>  		.gmem =3D SZ_512K,
>  		.inactive_period =3D DRM_MSM_INACTIVE_PERIOD,
>  		.quirks =3D ADRENO_QUIRK_HAS_CACHED_COHERENT |
> -			  ADRENO_QUIRK_HAS_HW_APRIV,
> +			  ADRENO_QUIRK_HAS_HW_APRIV |
> +			  ADRENO_QUIRK_IFPC,
>  		.funcs =3D &a6xx_gpu_funcs,
>  		.zapfw =3D "a620_zap.mbn",
>  		.a6xx =3D &(const struct a6xx_info) {
> @@ -1079,6 +1183,8 @@ static const struct adreno_info a6xx_gpus[] =3D {
>  			.gbif_cx =3D a640_gbif,
>  			.gmu_cgc_mode =3D 0x00020200,
>  			.prim_fifo_threshold =3D 0x00010000,
> +			.ifpc_reglist =3D &a650_ifpc_reglist,
> +			.pwrup_reglist =3D &a650_pwrup_reglist,
>  		},

[Severity: Low]
Does enabling ADRENO_QUIRK_IFPC expose a data race on ifpc_counter_last
and ifpc_count from commit "drm/msm/a6xx: Expose GMU IFPC entry count in
debugfs"?

On resume, msm_devfreq_resume() runs before hw_init(), allowing devfreq
polling to race with hw_init() under disjoint locks (gpu->devfreq.lock vs
gpu->lock and gmu->lock):

CPU0                            CPU1
msm_gpu_submit()
  pm_runtime_get_sync()
    a6xx_gmu_pm_resume()
      msm_devfreq_resume()
                                msm_devfreq_get_dev_status()
                                  lock(&df->lock)
                                  a6xx_gpu_busy()
                                    a6xx_ifpc_count_update()
                                      if (cur >=3D ifpc_counter_last)
  msm_gpu_hw_init()
    hw_init()
      ifpc_counter_last =3D ...   <-- data race
                                      ifpc_count +=3D cur - ifpc_counter_la=
st

If hw_init() updates ifpc_counter_last between the two plain reads in
a6xx_ifpc_count_update(), the u32 subtraction can underflow and corrupt
ifpc_count.  Separately, a6xx_debugfs_init() exposes ifpc_count via
debugfs_create_u32(), performing lockless plain reads concurrently with
the plain +=3D updates in a6xx_ifpc_count_update().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-topic-a6xx=
_ifpc-v2-0-84b7f1c14eef@oss.qualcomm.com?part=3D13
