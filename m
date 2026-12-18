Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37611606A338
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:25:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YOJiA0zb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 90D19113B82;
	Fri, 18 Dec 2026 23:24:57 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A23F8113B82
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:24:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5E5B344F7B;
 Fri, 18 Dec 2026 23:24:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E63F21F000D9;
 Fri, 18 Dec 2026 23:24:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797636291;
 bh=fzIC2DSagltOUL8tn56scehr3UF3ouj/BB2riwKLu/g=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=YOJiA0zbDjYsA3pGSvHByXotX4yIFie4Dok5lAOWuip1iJUl2BRw5SEgOWy2yjuiy
 B3D9cCK9Lwn2OHmlQFYZj+LhOSqF5bxSIKOrdZNYiVE6zThbG2NbEnn/rLW8QRstDU
 VHGj7G1T/n2XddWFvW5MI7gwp7iGdu/8rQNBoA2n5hijDC/YuAfmolFBFNH+sb+DcI
 dWG6Ih9c11eMqcLKXN4EnqgAVhLxT1pVq+dDb7CLVCmaYMqjNWC+z5gcOJzvVeFf4a
 c16YqkiNKvb59TnNNCPBmmYsERMqGpCFlyvb9o8NF/vEzEhSaTt6BhgrLcCLAaFcCO
 r7nTDnYnG9Rzg==
Message-ID: <sashiko-outbox-278770@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 01/70] drm/msm/a5xx: power the GPU down again when
 its resume fails
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 mfd@lists.linux.dev, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219-cpr3-gfx-v16-1-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-1-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 23:24:50 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/msm: a5xx_pm_resume() error unwind breaks
  adreno_recover()
--

commit 2ded31ac167d89f6ced5b753df492f2c6c705818
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

drm/msm/a5xx: power the GPU down again when its resume fails

This commit calls msm_gpu_pm_suspend() on RBCCU or SP GDSC enable
timeouts in a5xx_pm_resume() so core clocks and regulators are powered
down before returning an error.

> diff --git a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c b/drivers/gpu/drm/msm/=
adreno/a5xx_gpu.c
> index 05a5f787d2aac..647628cc772e1 100644
> --- a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
> +++ b/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
> @@ -1412,16 +1412,23 @@ static int a5xx_pm_resume(struct msm_gpu *gpu)
>  		DRM_ERROR("%s: timeout waiting for RBCCU GDSC enable: %X\n",
>  			gpu->name,
>  			gpu_read(gpu, REG_A5XX_GPMU_RBCCU_PWR_CLK_STATUS));
> -		return ret;
> +		goto err_suspend;
>  	}
> =20
>  	/* Turn on the SP domain */
>  	gpu_write(gpu, REG_A5XX_GPMU_SP_POWER_CNTL, 0x778000);
>  	ret =3D spin_usecs(gpu, 20, REG_A5XX_GPMU_SP_PWR_CLK_STATUS,
>  		(1 << 20), (1 << 20));
> -	if (ret)
> +	if (ret) {
>  		DRM_ERROR("%s: timeout waiting for SP GDSC enable\n",
>  			gpu->name);
> +		goto err_suspend;
> +	}
> +
> +	return 0;
> +
> +err_suspend:
> +	msm_gpu_pm_suspend(gpu);
> =20
>  	return ret;
>  }

[Severity: Medium]
Can powering down the GPU here break adreno_recover()?

During GPU hang recovery, recover_worker() holds an active runtime PM
reference and calls a5xx_recover() -> adreno_recover(), which invokes
pm_suspend() and pm_resume() directly and ignores the return value:

drivers/gpu/drm/msm/adreno/adreno_gpu.c:adreno_recover() {
    ...
	gpu->funcs->pm_suspend(gpu);
	gpu->funcs->pm_resume(gpu);

	ret =3D msm_gpu_hw_init(gpu);
    ...
}

If a5xx_pm_resume() hits a GDSC timeout and calls msm_gpu_pm_suspend(),
adreno_recover() still calls msm_gpu_hw_init() -> a5xx_hw_init(), doing
MMIO writes while all GPU clocks and power rails are off.

When recover_worker() later drops its runtime PM reference, runtime PM
still considers the GPU active and calls a5xx_pm_suspend() a second
time.  That performs unclocked VBIF MMIO polling, underflows clock and
regulator enable counts, and leaves devfreq->suspend_count unbalanced.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-cpr3-gfx-v=
16-0-34de6f321794@oss.qualcomm.com?part=3D1
