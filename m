Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DB9D606A332
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 09:38:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IkTWXGUh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 70CC010E009;
	Mon, 21 Dec 2026 09:38:04 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DBF8110E009
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:37:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0646F60A4E;
 Mon, 21 Dec 2026 09:37:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97E251F000D9;
 Mon, 21 Dec 2026 09:37:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797845876;
 bh=NiOUdIIaME58v/1sjxDxJ3Kizab+nQ821kEH0hrZlaI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=IkTWXGUhPYeqqiwsG2GLDTCRBLsVHYzShLqDpp6ivpi7AkGZMnqSTaUHLqoKdTxw6
 VRUrN+duv6U3cGLoi3Q0SS0whmlI7ua4xW3m7obM3ysTEF1WjXkFm8le4TPHWtZKay
 lxlMIWizfb3j1rnMmLyDcbMRbSOFNFiCYmrdUdHy1COOJ5Ph9bPx/vaJHL0WYIuLtL
 BidyY4cnHOHE6Bdu7hY1WzuHfUAuTXkTwEE/V7BJadk9RA0OZ14W20xhn3Tzg/m52i
 TMcNO9H46X5e8jzz1E8olrNCvs6lte9gO51NYgefWZ0dRNUW3TP23FOT64Klrx52FR
 yIm0r5FvpdPbw==
Message-ID: <sashiko-outbox-281350@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 8/9] drm/msm/a6xx: clear the GMU TCM retention on
 destroy
To: "Yuanjie Yang" <yuanjie.yang@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261221-dpu_unbind_rebind_display-v3-8-edc3853202f8@oss.qualcomm.com>
References: <20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com>
 <20261221-dpu_unbind_rebind_display-v3-8-edc3853202f8@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 09:37:56 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/msm/a6xx: teardown-only TCM clear misses kexec and boot
  failures
- [Medium] drm/msm/a6xx: unlocked a6xx_gmu_clear_tcm_retention() races
  with stop
- [Medium] drm/msm/a6xx: missing MMIO readback before clock disable on
  destroy
--

commit 32d1989bdd9288110362b48fe6a3526afbfdffab
Author: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>

drm/msm/a6xx: clear the GMU TCM retention on destroy

This patch adds a6xx_gmu_clear_tcm_retention() and calls it from
a6xx_gmu_destroy() on non-wrapper, non-RGMU targets so that a subsequent
GPU rebind cold-boots the GMU instead of attempting a warm boot.

> diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/=
adreno/a6xx_gmu.c
> index 48f61b62b58a1..ceadf6ada462b 100644
> --- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
> +++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
> @@ -2167,6 +2167,31 @@ void a6xx_gmu_ifpc_update(struct msm_gpu *gpu)
>  	}
>  }
> =20
> +static void a6xx_gmu_clear_tcm_retention(struct a6xx_gpu *a6xx_gpu)
> +{
> +	struct adreno_gpu *adreno_gpu =3D &a6xx_gpu->base;
> +	struct a6xx_gmu *gmu =3D &a6xx_gpu->gmu;
> +	int ret;
> +
> +	ret =3D pm_runtime_resume_and_get(gmu->dev);
> +	if (ret)
> +		goto out;
> +
> +	ret =3D clk_bulk_prepare_enable(gmu->nr_clocks, gmu->clocks);
> +	if (!ret) {
> +		if (adreno_is_a7xx(adreno_gpu) || adreno_is_a8xx(adreno_gpu))
> +			a6xx_cx_misc_write(a6xx_gpu, REG_A7XX_CX_MISC_TCM_RET_CNTL, 0);
> +		else
> +			gmu_write(gmu, REG_A6XX_GMU_GENERAL_7, 0);
> +		clk_bulk_disable_unprepare(gmu->nr_clocks, gmu->clocks);
> +	}
> +
> +	pm_runtime_put_sync(gmu->dev);

[Severity: Medium]
Does this need a readback (a6xx_cx_misc_read() or gmu_read()) before
clk_bulk_disable_unprepare()?

Both writes use posted writel() to Device-nGnRE mappings, which are not
ordered against the separate clock controller writes in
clk_bulk_disable_unprepare().  Without a readback to flush the store,
the clear can be dropped or hit an unclocked bus and trigger an SError.

> +out:
> +	if (ret)
> +		dev_warn(gmu->dev, "failed to clear the TCM retention: %d\n", ret);
> +}

[Severity: Medium]
Can clearing the TCM retention register only in a6xx_gmu_destroy() still
leave a fresh GMU instance warm-booting with empty firmware buffers?

On kexec, adreno_shutdown() only calls adreno_system_suspend() (which
runs a6xx_gmu_stop(), not a6xx_gmu_destroy()) and adreno_gmu_driver has
no .shutdown callback.  If CX stays powered across kexec, the next
kernel reads 1 in a6xx_gmu_resume() and warm-boots with empty buffers,
failing GPU power-up with -ETIMEDOUT.

An early first-boot failure has the same problem because
a6xx_gmu_fw_start() sets the retention flag to 1 before
a6xx_rpmh_start() and a6xx_gmu_fw_load(), and a resume or clock failure
in a6xx_gmu_clear_tcm_retention() only logs a warning.

Unconditionally waking gmu->dev on destroy also powers on CX and GMU
clocks when the GPU was never resumed, or on non-legacy A6xx GPUs where
a6xx_gmu_resume() always forces GMU_COLD_BOOT.

Tracking per-instance firmware load completion in gmu->status and
forcing GMU_COLD_BOOT in a6xx_gmu_resume() when unset would handle all
of these cases without waking the GMU during teardown.

[ ... ]

> @@ -2182,6 +2207,10 @@ static void a6xx_gmu_destroy(struct a6xx_gpu *a6xx=
_gpu)
> =20
>  	mutex_unlock(&gmu->lock);
> =20
> +	if (!adreno_has_gmu_wrapper(adreno_gpu) &&
> +	    !adreno_has_rgmu(adreno_gpu))
> +		a6xx_gmu_clear_tcm_retention(a6xx_gpu);

[Severity: Medium]
Can calling a6xx_gmu_clear_tcm_retention() after releasing gmu->lock
race with a6xx_gmu_stop()?

If adreno_system_suspend() in msm_drm_uninit() times out with -EBUSY,
GPU runtime PM remains enabled while component_unbind_all() proceeds
into a6xx_gmu_destroy().  Unlike a6xx_gmu_resume(), a6xx_gmu_stop() does
not check gmu->initialized and gates shutdown solely on
pm_runtime_active(gmu->dev):

CPU0                                CPU1
a6xx_gmu_destroy()
  mutex_unlock(&gmu->lock)
  a6xx_gmu_clear_tcm_retention()
    pm_runtime_resume_and_get(...)
                                    a6xx_gmu_pm_suspend()
                                      mutex_lock(&gmu->lock)
                                      a6xx_gmu_stop()
                                        pm_runtime_active(gmu->dev)
                                        a6xx_gmu_shutdown()
                                          <-- unclocked MMIO
                                        clk_bulk_disable_unprepare(...)
                                        pm_runtime_put_sync(gmu->dev)

Observing the transient active state before clocks are enabled leads to
unclocked MMIO accesses (bus error/SError) in a6xx_gmu_shutdown() and
unbalanced clock disable and runtime PM put calls.  Commit 3136a0f83519
("drm/msm/a6xx: Fix GMU lockdep splat") moved mutex_unlock(&gmu->lock)
earlier only to avoid a lockdep cycle in dev_pm_domain_detach(), so
calling a6xx_gmu_clear_tcm_retention() while gmu->lock is still held
avoids this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-dpu_unbind=
_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com?part=3D8
