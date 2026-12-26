Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7B7E606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 26 Dec 2026 18:16:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gmRefPWH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1B7B310E6E7;
	Sat, 26 Dec 2026 18:16:26 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4955510E661
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 18:16:20 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 471AD61109;
 Sat, 26 Dec 2026 18:16:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D57C91F000D9;
 Sat, 26 Dec 2026 18:16:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798308979;
 bh=+Z2eiY2fkTWz5226TIecbJPWJQLcuyuKvBMY7Y5dq/Y=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=gmRefPWHg5i1yqomhVm93v0R80lTdL6/AYKA8KaQ541Ng5oAv2h0d9e07fPACdzan
 SBcUKi+K6eBFWwfy4EPVzzPDJfUiPhOlmYc6VuFZ0BhCDWDqUP6fugVruy3rf/qIR3
 ob+j3NaHBPZeCL3NuE1pMMBLvaKnMWgfSzU3Q/61ZzEdHjOUN1S1I9meTeSzuOadq+
 tJUTKCdjZ//f6U+DDGUnB7Zc8Ushu+EEaWxHUP94zxRQ+ZqXroKVaef1VRb3BA2FeB
 LwtOWHpIXZsVWUqx/gSCR0fards8zqdoIQBFR8dwuRct12mcHsjHDD+MMj8vO9daCV
 saLOYX8qQZMjQ==
Message-ID: <sashiko-outbox-289151@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/msm/a2xx: Guard GPUMMU invalidation with runtime PM
To: "Bin Kong" <0x200kb@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261227-lumia-04-a2xx-gpummu-pm-v1-1-8e2fd45178f5@gmail.com>
References: <20261227-lumia-04-a2xx-gpummu-pm-v1-1-8e2fd45178f5@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 26 Dec 2026 18:16:18 +0000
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
- [Critical] drm/msm/a2xx: pm_runtime_get_if_in_use() skips TLB flush
  during autosuspend
- [Low] drm/msm/a2xx: redundant mark_last_busy and deprecated
  put_autosuspend
--

commit 56d712b1348642db12b911d3c7fd8f31442faca2
Author: Bin Kong <0x200kb@gmail.com>

drm/msm/a2xx: Guard GPUMMU invalidation with runtime PM

This commit wraps REG_A2XX_MH_MMU_INVALIDATE writes in a2xx_gpummu_map() and
a2xx_gpummu_unmap() with a runtime PM check so the driver does not access
unclocked GPU registers before hw_init or while runtime suspended.

> diff --git a/drivers/gpu/drm/msm/adreno/a2xx_gpummu.c b/drivers/gpu/drm/m=
sm/adreno/a2xx_gpummu.c
> index e2225c5ba6478..185af74a76837 100644
> --- a/drivers/gpu/drm/msm/adreno/a2xx_gpummu.c
> +++ b/drivers/gpu/drm/msm/adreno/a2xx_gpummu.c

[ ... ]

> @@ -28,6 +29,23 @@ static void a2xx_gpummu_detach(struct msm_mmu *mmu)
>  {
>  }
> =20
> +static void a2xx_gpummu_invalidate(struct a2xx_gpummu *gpummu)
> +{
> +	struct device *dev =3D &gpummu->gpu->pdev->dev;
> +
> +	/*
> +	 * Avoid touching GPU AHB registers before hw_init or while runtime
> +	 * suspended; a2xx_hw_init() invalidates the entire MMU on resume.
> +	 */
> +	if (pm_runtime_get_if_in_use(dev) > 0) {
> +		gpu_write(gpummu->gpu, REG_A2XX_MH_MMU_INVALIDATE,
> +			  A2XX_MH_MMU_INVALIDATE_INVALIDATE_ALL |
> +			  A2XX_MH_MMU_INVALIDATE_INVALIDATE_TC);

[Severity: Critical]
Can pm_runtime_get_if_in_use() skip TLB invalidation while the GPU is still
active in its autosuspend delay window?

After retire_submit() drops usage_count to 0 via pm_runtime_put_autosuspend=
(),
the GPU stays RPM_ACTIVE for the 66 ms autosuspend delay configured in
adreno_gpu_init().  During that window, pm_runtime_get_if_in_use() returns 0
because usage_count is 0.

If a GEM buffer is freed during that window (msm_gem_free_object() ->
put_iova_spaces() -> a2xx_gpummu_unmap(), then put_pages()), the flush is
skipped.  If a new submit arrives before autosuspend fires, a2xx_hw_init()
never runs, leaving stale TLB entries to freed pages (GPU DMA use-after-fre=
e).

Should this use pm_runtime_get_if_active() instead, which still skips the
write when not RPM_ACTIVE while flushing the TLB during the autosuspend
window?

> +		pm_runtime_mark_last_busy(dev);
> +		pm_runtime_put_autosuspend(dev);
> +	}
> +}

[Severity: Low]
Can both calls be replaced with pm_runtime_put(dev)?

pm_runtime_put_autosuspend() already calls pm_runtime_mark_last_busy(dev)
internally and is marked deprecated for new code in include/linux/pm_runtim=
e.h
in favor of pm_runtime_put().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-lumia-04-a=
2xx-gpummu-pm-v1-1-8e2fd45178f5@gmail.com?part=3D1
