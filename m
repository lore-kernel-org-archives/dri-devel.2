Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E091A606A6AF
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 18:08:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T29FLE9F
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4F07310E911;
	Thu, 10 Dec 2026 18:08:31 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6BE5810E2C6
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 18:07:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 27FEF45C60
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 18:07:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDB6E1F0092B;
 Thu, 10 Dec 2026 18:07:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796926059;
 bh=CwN4uZV8LS1xtapxAhwJDErCGorBd0VsIsyoqyJg3nQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=T29FLE9Fb3Kd+w1fjWd5MtLnx6NS7DLMPD+l+OpuaibIGyXnB3sj8JY6vhB4DSXMu
 cDdHv7o134gdwmgPZnogyDCDxklhzuevnWDQtFk12azH37sSrfUc/SeO2wW5FRtAwp
 oTt7PBlL21h27ElLjxnv9Ck7oJCoi/ZRJi8EPIqgb1ZaB5Y6Pql7HRnuAegg05NTwS
 74huuTe8iBzdC90cwc20ZmusMYQMeIb3PbfF75sMJvZXWEcrq0oiLLN7iJkYGDW/EC
 +z7U7QMPPBN8tSfcQYZ7a4SjnPuZhg9Ry1vFS0o49bCwuaC9RYI5Fg9QGDf1j1Ge4x
 dJNsaNxsVI16Q==
Message-ID: <sashiko-outbox-261807@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 08/16] drm/msm/a6xx: Expose GMU IFPC entry count in
 debugfs
To: "Konrad Dybcio" <konradybcio@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261210-topic-a6xx_ifpc-v2-8-84b7f1c14eef@oss.qualcomm.com>
References: <20261210-topic-a6xx_ifpc-v2-0-84b7f1c14eef@oss.qualcomm.com>
 <20261210-topic-a6xx_ifpc-v2-8-84b7f1c14eef@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 18:07:38 +0000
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

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] drm/msm/a6xx: lost and stale ifpc_count via gpu_busy()
  coupling
- [Medium] drm/msm/a6xx: data race on ifpc_counter_last between
  hw_init() and gpu_busy()
- [Medium] drm/msm/a6xx: msm_devfreq_resume() samples XOCLK_4_L before
  hw_init()
- [Medium] drm/msm/a8xx: ifpc_count reads power-on cycles instead of
  IFPC entries
- [Medium] drm/msm/a6xx: NULL minor->debugfs_root in a6xx_debugfs_init()
  causes UAF
- [Low] drm/msm/a6xx: unlocked data race on ifpc_count in
  debugfs_u32_get()
--

commit 3da1dd6a530fb95abac90abc433cc0f0f116cfba
Author: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

drm/msm/a6xx: Expose GMU IFPC entry count in debugfs

This commit accumulates the GMU XOCLK_4 power counter during gpu_busy()
polling on A6xx/A7xx/A8xx GPUs with ADRENO_QUIRK_IFPC and exposes the
total via a read-only ifpc_count debugfs file.

> diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/=
adreno/a6xx_gpu.c
> index 7a29eeb245071..68e64c296babb 100644
> --- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
> +++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c

[ ... ]

> @@ -1357,6 +1360,11 @@ static int hw_init(struct msm_gpu *gpu)
>  			GENMASK(7, 0), 0x4);
>  	}
> =20
> +	if (adreno_gpu->info->quirks & ADRENO_QUIRK_IFPC)
> +		a6xx_gpu->ifpc_counter_last =3D
> +			gmu_read(&a6xx_gpu->gmu,
> +				 REG_A6XX_GMU_CX_GMU_POWER_COUNTER_XOCLK_4_L);
> +
>  	/* Select CP0 to always count cycles */
>  	gpu_write(gpu, REG_A6XX_CP_PERFCTR_CP_SEL(0), PERF_CP_ALWAYS_COUNT);
> =20

[Severity: Medium]
Does msm_devfreq_resume() sample XOCLK_4_L before hw_init() runs?

On boot and runtime resume, pm_runtime_get_sync() runs
a6xx_gmu_pm_resume(), which calls msm_devfreq_resume() -> gpu_busy()
before the caller runs msm_gpu_hw_init() -> hw_init().  Unlike
busy_cycles, which msm_devfreq_resume() only records as a baseline,
a6xx_gpu_busy() and a8xx_gpu_busy() immediately accumulate XOCLK_4_L
into ifpc_count before hw_init() selects the countable or seeds
ifpc_counter_last.

Any non-zero pre-hw_init() value in XOCLK_4_L is therefore falsely added
to ifpc_count on resume.

[ ... ]

> @@ -2396,6 +2404,34 @@ static void a6xx_destroy(struct msm_gpu *gpu)
>  	kfree(a6xx_gpu);
>  }
> =20
> +void a6xx_ifpc_count_update(struct a6xx_gpu *a6xx_gpu, u32 cur)
> +{
> +	/* A counter below the last sample means the GMU restarted it */
> +	if (cur >=3D a6xx_gpu->ifpc_counter_last)
> +		a6xx_gpu->ifpc_count +=3D cur - a6xx_gpu->ifpc_counter_last;
> +	else
> +		a6xx_gpu->ifpc_count +=3D cur;
> +
> +	a6xx_gpu->ifpc_counter_last =3D cur;
> +}

[Severity: Medium]
Can a6xx_ifpc_count_update() race with hw_init() on ifpc_counter_last?

hw_init() writes ifpc_counter_last under gpu->lock and gmu.lock, while
msm_devfreq_get_dev_status() calls a6xx_ifpc_count_update() under
df->lock.  Because a6xx_gmu_pm_resume() re-enables devfreq polling
before callers run hw_init(), the two paths can overlap:

CPU0 (resume / recovery)          CPU1 (devfreq monitor)
hw_init()                         msm_devfreq_get_dev_status()
  /* holds gpu->lock, gmu.lock */   /* holds df->lock */
                                    a6xx_gpu_busy()
                                      a6xx_ifpc_count_update()
                                        if (cur >=3D ifpc_counter_last)
  ifpc_counter_last =3D gmu_read(...)
                                        ifpc_count +=3D cur - ifpc_counter_=
last
                                                        <-- u32 underflow

Reading ifpc_counter_last twice without a shared lock allows a
concurrent larger write from hw_init() to underflow the u32 subtraction
and corrupt ifpc_count.  Taking df->lock in hw_init() would invert the
locking order with msm_devfreq_target() (df->lock -> gmu.lock), so a
dedicated spinlock or decoupling from gpu_busy() is needed.

> +
> +#if defined(CONFIG_DEBUG_FS)
> +static void a6xx_debugfs_init(struct msm_gpu *gpu, struct drm_minor *min=
or)
> +{
> +	struct adreno_gpu *adreno_gpu =3D to_adreno_gpu(gpu);
> +	struct a6xx_gpu *a6xx_gpu =3D to_a6xx_gpu(adreno_gpu);
> +
> +	if (!minor)
> +		return;
> +
> +	if (!(adreno_gpu->info->quirks & ADRENO_QUIRK_IFPC))
> +		return;
> +
> +	debugfs_create_u32("ifpc_count", 0444, minor->debugfs_root,
> +			   &a6xx_gpu->ifpc_count);
> +}
> +#endif

[Severity: Medium]
Can minor->debugfs_root be NULL here and leave an orphaned debugfs file
pointing at freed memory?

In drm_dev_register(), DRM_MINOR_RENDER is registered before
DRM_MINOR_PRIMARY without drm_global_mutex.  A concurrent open of the
render node can reach adreno_load_gpu() -> a6xx_debugfs_init(gpu,
dev->primary) before drm_minor_register(DRM_MINOR_PRIMARY) sets
dev->primary->debugfs_root:

CPU0 (drm_dev_register)           CPU1 (open /dev/dri/renderD*)
drm_minor_register(RENDER)
                                  msm_open() -> adreno_load_gpu()
                                    a6xx_debugfs_init(gpu, dev->primary)
                                      /* primary->debugfs_root is NULL */
                                      debugfs_create_u32("ifpc_count",
                                        ..., NULL, &a6xx_gpu->ifpc_count)
drm_minor_register(PRIMARY)
  drm_debugfs_register()
    minor->debugfs_root =3D ...
...
msm_drm_uninit()
  drm_debugfs_dev_fini()          /* leaves /sys/kernel/debug/ifpc_count */
  a6xx_destroy() -> kfree(a6xx_gpu)
                                  read(/sys/kernel/debug/ifpc_count)
                                    debugfs_u32_get()  <-- use-after-free

Passing a NULL parent places ifpc_count at the root of debugfs, outside
dev->debugfs_root, so drm_debugfs_dev_fini() does not remove it on
unbind and a later read dereferences the freed a6xx_gpu.  Checking
minor->debugfs_root for NULL (or using minor->dev->debugfs_root, which
is set during drm_dev_init()) would prevent this.

[Severity: Low]
Is there a data race on ifpc_count between debugfs_u32_get() and
a6xx_ifpc_count_update()?

debugfs_create_u32() reads a6xx_gpu->ifpc_count with an unlocked plain
load in debugfs_u32_get(), while a6xx_ifpc_count_update() performs
unmarked read-modify-write updates under df->lock.  Using atomic_t with
debugfs_create_atomic_t() or a shared lock in a debugfs read callback
would avoid this.

[ ... ]

> @@ -2409,6 +2445,11 @@ static u64 a6xx_gpu_busy(struct msm_gpu *gpu, unsi=
gned long *out_sample_rate)
>  			REG_A6XX_GMU_CX_GMU_POWER_COUNTER_XOCLK_0_L,
>  			REG_A6XX_GMU_CX_GMU_POWER_COUNTER_XOCLK_0_H);
> =20
> +	if (adreno_gpu->info->quirks & ADRENO_QUIRK_IFPC)
> +		a6xx_ifpc_count_update(a6xx_gpu,
> +			gmu_read(&a6xx_gpu->gmu,
> +				 REG_A6XX_GMU_CX_GMU_POWER_COUNTER_XOCLK_4_L));
> +
>  	return busy_cycles;
>  }

[Severity: Medium]
As reported by Akhil P Oommen on v1 [1], does tying IFPC accumulation to
gpu_busy() leave ifpc_count stuck at 0 when devfreq is disabled or uses
a non-polling governor (such as performance or powersave)?

Even with polling devfreq enabled, a6xx_gmu_pm_suspend() calls
msm_devfreq_suspend() without sampling gpu_busy() and then shuts down
the GMU, resetting XOCLK_4_L to 0.  That discards any IFPC entries that
occurred during the idle window before autosuspend.

Reading the register in a debugfs callback (and sampling before GMU
power-down) would avoid both problems.

[ ... ]

> diff --git a/drivers/gpu/drm/msm/adreno/a8xx_gpu.c b/drivers/gpu/drm/msm/=
adreno/a8xx_gpu.c
> index 5ae4bb4dff219..68d3c76516c2e 100644
> --- a/drivers/gpu/drm/msm/adreno/a8xx_gpu.c
> +++ b/drivers/gpu/drm/msm/adreno/a8xx_gpu.c
> @@ -683,6 +683,10 @@ static int hw_init(struct msm_gpu *gpu)
>  	gmu_write(&a6xx_gpu->gmu, REG_A8XX_GMU_CX_GMU_POWER_COUNTER_SELECT_XOCL=
K_1,
>  		  FIELD_PREP(GENMASK(7, 0), 0x4));
> =20
> +	if (adreno_gpu->info->quirks & ADRENO_QUIRK_IFPC)
> +		a6xx_gpu->ifpc_counter_last =3D
> +			gmu_read(gmu, REG_A8XX_GMU_CX_GMU_POWER_COUNTER_XOCLK_4_L);
> +
>  	/* Select CP0 to always count cycles */
>  	gpu_write(gpu, REG_A8XX_CP_PERFCTR_CP_SEL(0), 1);

[Severity: Medium]
Does XOCLK_4 on A8xx count power-on switching cycles instead of IFPC
entries when countable 0x4 is selected?

In drivers/gpu/drm/msm/registers/adreno/a8xx_perfcntrs.xml, enum
a8xx_gmu_xoclk_perfcounter_select shifts the low countables up by 1
compared to A6xx:

  <value value=3D"4" name=3D"A8XX_PERF_GMU_PWC_GPU_TOP_POWER_ON_SWITCHING_C=
YCLES"/>
  <value value=3D"5" name=3D"A8XX_PERF_GMU_PWC_GPU_TOP_POWER_COLLAPSED"/>

As a result, ifpc_count on A8xx accumulates 19.2 MHz switching cycles
rather than IFPC entries, and wraps 32 bits quickly (which
a6xx_ifpc_count_update() treats as a GMU counter reset).  Should
REG_A8XX_GMU_CX_GMU_POWER_COUNTER_SELECT_XOCLK_1 select 0x5 instead?

[1] https://lore.kernel.org/r/ea19dcb2-9d9e-4d6c-86f5-72a677fca5b8@oss.qual=
comm.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-topic-a6xx=
_ifpc-v2-0-84b7f1c14eef@oss.qualcomm.com?part=3D8
