Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DB16606A68D
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 18:11:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SlALc3s+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8B07810E9A3;
	Thu, 10 Dec 2026 18:11:08 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BE24510E9A3
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 18:11:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7439B43C18
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 18:11:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45C161F00A06;
 Thu, 10 Dec 2026 18:11:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796926262;
 bh=OAadfm9lPdWaks98g+UcjYaeetlKTxIM6iy9XJvWiuo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=SlALc3s+snwSJnHFLqygr+b2ehlm8oj4nob9pye0Sx1/2azi6F7A6KCLFmPN25uOX
 2EcB2OHGQnyoNWyj7FayCkys5pbNWlS8vWy4g1O8K23NrT3hHl6djGLdCw3hX+CAyu
 2exoW2uHDrXgqKOMi1NQmZqZA/R/+ffunlBgflC82kUgmpKGYAzQJMpuIdus4FK6tP
 Oh7640+OjQHo4nKlEgBTtP+opnnLH/1rvYeiD6sv4GkCK74qJuGbeTWnU1emHnx3FE
 FjMLTLlM1XyZJfIgqdqBIDZI0qZt8A7ME09vLEpmcbL3VkLWiYSnCKd4J5P4W7MnhO
 S8CgnGA2XX7VA==
Message-ID: <sashiko-outbox-261809@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 11/16] drm/msm/a6xx: Add IFPC tables for Adreno 630
To: "Konrad Dybcio" <konradybcio@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261210-topic-a6xx_ifpc-v2-11-84b7f1c14eef@oss.qualcomm.com>
References: <20261210-topic-a6xx_ifpc-v2-0-84b7f1c14eef@oss.qualcomm.com>
 <20261210-topic-a6xx_ifpc-v2-11-84b7f1c14eef@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 18:11:01 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/msm/a6xx: GBIF-only register in a630_pwrup_reglist_regs
- [Medium] drm/msm/a6xx: unsynchronized pwrup_reglist update in
  a6xx_perfcntr_configure()
- [Low] drm/msm/a6xx: data race on ifpc_counter_last in hw_init()
--

commit 0841da736bc1610b626f26af3dd278467968b0b3
Author: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

drm/msm/a6xx: Add IFPC tables for Adreno 630

This commit adds the IFPC and power-up register restore lists for Adreno
630 and enables ADRENO_QUIRK_IFPC on that SKU.

> diff --git a/drivers/gpu/drm/msm/adreno/a6xx_catalog.c b/drivers/gpu/drm/=
msm/adreno/a6xx_catalog.c
> index cf0720c8e0150..4f28ecafd6e34 100644
> --- a/drivers/gpu/drm/msm/adreno/a6xx_catalog.c
> +++ b/drivers/gpu/drm/msm/adreno/a6xx_catalog.c
> @@ -738,6 +738,84 @@ static const struct adreno_reglist a702_hwcg[] =3D {

[ ... ]

> +static const u32 a630_pwrup_reglist_regs[] =3D {

[ ... ]

> +	REG_A6XX_UCHE_GBIF_GX_CONFIG,
> +	REG_A6XX_UCHE_CLIENT_PF,
> +	REG_A6XX_RBBM_VBIF_CLIENT_QOS_CNTL,

[Severity: Medium]
Should REG_A6XX_UCHE_GBIF_GX_CONFIG be in a630_pwrup_reglist_regs?

Adreno 630 uses VBIF rather than GBIF (a6xx_has_gbif() returns false for
A630, and a6xx_get_registers() skips 0x0e3a via a6xx_gbif_registers[]), and
this table already restores REG_A6XX_RBBM_VBIF_CLIENT_QOS_CNTL below.

a6xx_patch_pwrup_reglist() reads every entry during hw_init() and instructs
the CP/SQE to write it back on every IFPC exit after restoring
REG_A6XX_CP_AHB_CNTL (0x1, default AHB slave response set to ERROR).  If
0x0e3a is unimplemented on A630, replaying it over AHB risks spurious
CP_AHB_ERROR interrupts or GPU hangs on IFPC wakeup.

[ ... ]

> @@ -1016,7 +1094,8 @@ static const struct adreno_info a6xx_gpus[] =3D {
>  		.quirks =3D ADRENO_QUIRK_HAS_CACHED_COHERENT |
> -			  ADRENO_QUIRK_4GB_VA,
> +			  ADRENO_QUIRK_4GB_VA |
> +			  ADRENO_QUIRK_IFPC,

[Severity: Low]
Can enabling ADRENO_QUIRK_IFPC expose a data race on
a6xx_gpu->ifpc_counter_last between hw_init() and a6xx_ifpc_count_update()?

In commit "drm/msm/a6xx: Expose GMU IFPC entry count in debugfs",
a6xx_gmu_pm_resume() restarts devfreq polling before msm_gpu_hw_init() runs
hw_init(), and the two paths hold disjoint locks:

CPU0 (pm_resume)                  CPU1 (devfreq)
a6xx_gmu_pm_resume()
  msm_devfreq_resume()
  msm_gpu_hw_init()
    hw_init()                     msm_devfreq_get_dev_status()
      lock(gpu->lock, gmu.lock)     lock(gpu->devfreq.lock)
                                    a6xx_gpu_busy()
                                      a6xx_ifpc_count_update()
                                        if (cur >=3D ifpc_counter_last)
      ifpc_counter_last =3D ...             ifpc_count +=3D cur -
                                            ifpc_counter_last  <-- data race

Because a6xx_ifpc_count_update() loads ifpc_counter_last twice without
READ_ONCE() or a local copy, a concurrent update in hw_init() can underflow
the unsigned subtraction by nearly 2^32 and corrupt the debugfs ifpc_count
counter.

Separately, debugfs_create_u32() reads a6xx_gpu->ifpc_count without
synchronization against updates in a6xx_ifpc_count_update().

[ ... ]

> @@ -1025,6 +1104,8 @@ static const struct adreno_info a6xx_gpus[] =3D {
>  			.protect =3D &a630_protect,
>  			.gmu_cgc_mode =3D 0x00020202,
>  			.prim_fifo_threshold =3D 0x00180000,
> +			.ifpc_reglist =3D &a630_ifpc_reglist,
> +			.pwrup_reglist =3D &a630_pwrup_reglist,

[Severity: Medium]
Can a6xx_perfcntr_configure() race with an SQE IFPC exit while updating
pwrup_reglist in-place?

In commit "drm/msm/a6xx: Restore perf selectors after IFPC", sel_worker()
calls a6xx_perfcntr_configure() without disabling IFPC or acquiring
cpu_gpu_lock, and msm_perfcntrs_stream_release() leaves stale entries in
lock->list_length when a stream closes:

CPU (sel_worker)                  GPU (SQE IFPC exit)
[previous stream released;
 lock->list_length still stale]
                                  reads old lock->list_length
a6xx_perfcntr_configure()
  lock->list_length =3D base
  dma_wmb()
  overwrites lock->regs[]
                                  reads torn (old_reg, new_val)
                                  writes old_reg =3D new_val  <-- clobbers =
reg

If SQE latches the stale lock->list_length before the CPU shrinks it and
overwrites lock->regs[], SQE can replay a torn (old_reg, new_val) pair.
The new stream's ringbuffer packets only program its own selectors, so a
clobbered selector from the closed stream will not be repaired.

Disabling IFPC with guard(ifpc_disable)(gpu) around the reglist update (or
taking cpu_gpu_lock) and clearing the dynamic entries on stream release
would avoid the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-topic-a6xx=
_ifpc-v2-0-84b7f1c14eef@oss.qualcomm.com?part=3D11
