Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59D61606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 08:38:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QCYcu7Km
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A81A210E0F0;
	Tue, 15 Dec 2026 08:37:56 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DB36510E0F0
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 08:37:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 67A8741900;
 Tue, 15 Dec 2026 08:37:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 386571F01564;
 Tue, 15 Dec 2026 08:37:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797323870;
 bh=bzhm08XyG2OGeGtDf6fn1HZ4GNJz0naIn+TW1HvX08s=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=QCYcu7KmOSifaB78NdYRH2ZdwpaJY91xMItAuhGWz2B3ClLLFqUUxSDQAEdEft0IA
 oZpEPX46Z8vtGKS6gE77/J/H++8WcJ+WWM05i6IhOPBOujdKHYtSH+1B/Qtm6RpIGe
 O0Ps0Js1sJ675IQ/NZXw7qPgEjLNoDpJElLi5Kfyzp1d4vgtbYj1vfI5iIZibSTnzl
 IlfV+za23EhRlT4hFkBvXNB9M0hd1r/WecYy6h0DRKh5T+HQ7d8mOcdYqpx6yAjk0Z
 k+RIdMyILLvOXoUSJQz4S6QGI6rj5s5C+Z7COGTndMzuFyhSWcxQzjr/Pa9osgPiM7
 ylhU910+BoaBg==
Message-ID: <sashiko-outbox-270225@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/6] drm/msm/a6xx: clear the GMU TCM retention on
 destroy
To: "Yuanjie Yang" <yuanjie.yang@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261215-dpu_unbind_rebind_display-v2-5-c54133fdf882@oss.qualcomm.com>
References: <20261215-dpu_unbind_rebind_display-v2-0-c54133fdf882@oss.qualcomm.com>
 <20261215-dpu_unbind_rebind_display-v2-5-c54133fdf882@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 08:37:49 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/msm/a6xx: teardown-only TCM retention clear misses kexec
  and boot errors
- [Medium] drm/msm/a6xx: missing MMIO readback before clock disable in
  a6xx_gmu_destroy()
--

commit fca35f073d906038d84d6a0a5fbb21bf6d701406
Author: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>

drm/msm/a6xx: clear the GMU TCM retention on destroy

This commit resumes the GMU device, enables its clocks, and clears
REG_A7XX_CX_MISC_TCM_RET_CNTL during a6xx_gmu_destroy() on a7xx and a8xx
GPUs so that a subsequent bind performs a cold boot.

> diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/=
adreno/a6xx_gmu.c
> index 48f61b62b58a1..90d4bd72f9ad3 100644
> --- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
> +++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
> @@ -2182,6 +2182,22 @@ static void a6xx_gmu_destroy(struct a6xx_gpu *a6xx=
_gpu)
> =20
>  	mutex_unlock(&gmu->lock);
> =20
> +	if (adreno_is_a7xx(adreno_gpu) || adreno_is_a8xx(adreno_gpu)) {
> +		int ret =3D pm_runtime_resume_and_get(gmu->dev);
> +
> +		if (!ret) {
> +			ret =3D clk_bulk_prepare_enable(gmu->nr_clocks, gmu->clocks);
> +			if (!ret) {
> +				a6xx_cx_misc_write(a6xx_gpu, REG_A7XX_CX_MISC_TCM_RET_CNTL, 0);
> +				clk_bulk_disable_unprepare(gmu->nr_clocks, gmu->clocks);
> +			}
> +			pm_runtime_put_sync(gmu->dev);

[Severity: Medium]
Does this need a readback of REG_A7XX_CX_MISC_TCM_RET_CNTL before disabling
the GMU clocks?

a6xx_cx_misc_write() issues a posted writel() to cx_misc_mmio (mapped via
devm_ioremap(), Device-nGnRE on ARM64).  Gating the clocks in a separate
clock controller MMIO space immediately afterward can drop the write or
trigger an unclocked bus transaction.

Adding an a6xx_cx_misc_read(a6xx_gpu, REG_A7XX_CX_MISC_TCM_RET_CNTL) before
clk_bulk_disable_unprepare(), matching a6xx_gpu_sw_reset(), would ensure the
write reaches the hardware first.

> +		}
> +
> +		if (ret)
> +			dev_warn(gmu->dev, "failed to clear the TCM retention: %d\n", ret);
> +	}

[Severity: Medium]
Is clearing REG_A7XX_CX_MISC_TCM_RET_CNTL in a6xx_gmu_destroy() enough to
prevent a warm boot with empty firmware buffers?

a6xx_gmu_resume() selects GMU_WARM_BOOT solely from this register, so any
path that skips destroy while CX stays powered still fails with -ETIMEDOUT.
During kexec, adreno_shutdown() only suspends the GPU and adreno_gmu_driver
has no .shutdown callback, so a6xx_gmu_destroy() never runs.

On A7xx, a6xx_gmu_fw_start() also sets REG_A7XX_CX_MISC_TCM_RET_CNTL before
a6xx_gmu_fw_load() succeeds, leaving retention set on a failed first boot,
and a PM or clock failure above likewise leaves it set.  Waking gmu->dev on
teardown also powers up hardware even if the GPU was never resumed.

Tracking per-instance firmware load completion (such as a bit in
gmu->status set after a6xx_gmu_fw_load()) and forcing GMU_COLD_BOOT in
a6xx_gmu_resume() while CX and clocks are already active would cover all of
these cases without touching hardware during destroy.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-dpu_unbind=
_rebind_display-v2-0-c54133fdf882@oss.qualcomm.com?part=3D5
