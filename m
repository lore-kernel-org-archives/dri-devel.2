Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFDBF606A329
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 18:04:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZYtrX8Ug
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 59C8610ED43;
	Thu, 10 Dec 2026 18:04:52 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0F2C410ED86
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 18:04:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E74FE44DB1
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 18:04:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB7E91F00A1A;
 Thu, 10 Dec 2026 18:04:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796925885;
 bh=eGxreKGZLCJ+xVXLOtlKg0D/Xp514rSPuj+sQEC6jTo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ZYtrX8Ug4jgDAejLOuYoQGvz/YT1O+c0QY+tev75qmyhf/D7PknorGApJKeTbstDT
 d81aS8kd/eJKQbgGwbIdUuQGHODgGYDfhQwqqhiaHn8Ouounch0BSZNp92+BQQfW0o
 QCPZA8Yx3BN2j6hYmEviI7XNYkOw1KrtrFH/M72xgt4aBr7kp0qOWz78chKcljmyyA
 COPJMc6HUWtqjoKOwL0GVeftPUyzlE1it1NzcTXTNrwJJ5Zpcmm+GEPgVvdpPXFjhx
 lejjYAVv9RVsqva94vZ/akdmx/Zw5S2StR4KYN16KceYU+8diDCa+Y4jHZMCI6gSdw
 KexWm7JcMYXdA==
Message-ID: <sashiko-outbox-261805@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 09/16] drm/msm/a6xx: Add A6xx IFPC support
To: "Konrad Dybcio" <konradybcio@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261210-topic-a6xx_ifpc-v2-9-84b7f1c14eef@oss.qualcomm.com>
References: <20261210-topic-a6xx_ifpc-v2-0-84b7f1c14eef@oss.qualcomm.com>
 <20261210-topic-a6xx_ifpc-v2-9-84b7f1c14eef@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 18:04:45 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/msm/a6xx: data race on ifpc_counter_last in hw_init() and
  a6xx_gpu_busy()
--

commit 5004d901ff6e2a52554a226f587802ccbb544d21
Author: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

drm/msm/a6xx: Add A6xx IFPC support

This commit adds A6xx-specific IFPC plumbing, including CP_SET_MARKER
packets around submits, A6xx power-up reglist patching, CP_ME_INIT
reglist setup, and skipping the A7xx HFI IFPC enable call on A6xx.

> diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/=
adreno/a6xx_gpu.c
> index 68e64c296babb..7a9d42da08c5f 100644
> --- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
> +++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c

[ ... ]

> @@ -1510,8 +1560,12 @@ static int hw_init(struct msm_gpu *gpu)
>  	/* Enable the SQE_to start the CP engine */
>  	gpu_write(gpu, REG_A6XX_CP_SQE_CNTL, 1);
> =20
> -	if (adreno_is_a7xx(adreno_gpu) && !a6xx_gpu->pwrup_reglist_emitted) {
> -		a7xx_patch_pwrup_reglist(gpu);
> +	if (!a6xx_gpu->pwrup_reglist_emitted) {
> +		if (adreno_is_a7xx(adreno_gpu))
> +			a7xx_patch_pwrup_reglist(gpu);
> +		else
> +			a6xx_patch_pwrup_reglist(gpu);
> +
>  		a6xx_gpu->pwrup_reglist_emitted =3D true;
>  	}

[Severity: Low]
Can hw_init() race with a6xx_gpu_busy() on a6xx_gpu->ifpc_counter_last?

Earlier in hw_init() (added in commit "drm/msm/a6xx: Expose GMU IFPC
entry count in debugfs"), a6xx_gpu->ifpc_counter_last is written under
gpu->lock and gmu->lock without holding gpu->devfreq.lock.

During resume in msm_gpu_submit(), pm_runtime_get_sync() runs
msm_devfreq_resume() before msm_gpu_hw_init() calls hw_init(), so
devfreq polling can run concurrently under df->lock:

CPU0                                CPU1
msm_gpu_submit()
  pm_runtime_get_sync()
    ...
      msm_devfreq_resume()
                                    msm_devfreq_get_dev_status()
                                      mutex_lock(&df->lock)
                                      a6xx_gpu_busy()
                                        a6xx_ifpc_count_update()
  msm_gpu_hw_init()                       if (cur >=3D ifpc_counter_last)
    hw_init()
      ifpc_counter_last =3D gmu_read()  <-- data race
                                          ifpc_count +=3D
                                            cur - ifpc_counter_last

Because a6xx_ifpc_count_update() reads a6xx_gpu->ifpc_counter_last twice
without shared locking or READ_ONCE(), a concurrent write in hw_init()
can underflow cur - a6xx_gpu->ifpc_counter_last, corrupting the debugfs
ifpc_count counter and triggering KCSAN data-race warnings.

Serializing updates to a6xx_gpu->ifpc_counter_last with a shared lock
would close the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-topic-a6xx=
_ifpc-v2-0-84b7f1c14eef@oss.qualcomm.com?part=3D9
