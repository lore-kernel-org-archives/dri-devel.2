Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF494606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 22:31:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eyhZrhP6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C10C510ED4C;
	Sun, 20 Dec 2026 22:30:56 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 886AD10ED4C
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 22:30:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E839560D45;
 Sun, 20 Dec 2026 22:30:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B8A41F000D9;
 Sun, 20 Dec 2026 22:30:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797805849;
 bh=xNnoaQg/wDn7pzAv13ddiSNS6b9G2r9wrBceG1Vj1HQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=eyhZrhP6QTDsoyrqfIYEfwYQI8P6aKHZf+eWZedBtZ9AgMTfugnen9/AIW2+UJQcG
 4MTUhPqSjoTItqXTGRAyFseuEEsZAFmami3Smsdbvu5n8Cek8k9DoI4AQUmN3HwbTt
 TvOE4ZznCwmJQp2ObTlUdLAOsMo9OeB0+nId/t4TuqMZCdShBWdL6Xmru101Tfgg6K
 gJGakrUfO6QeCG1hy6P6iv/wts48/q92medii8ykETC0P/owLO+lJGkU+/I1LgXwes
 jweXBT7Cr6KmnfPnZfvxGn2vm0GufXc2lZIkoUVtSk896/vJvh0vvUjejHt3gt5nug
 JOrnmCLJpH8RA==
Message-ID: <sashiko-outbox-280687@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/9] drm/etnaviv: Don't set up a GPU on resume that
 is not initialized
To: "Christian Gmeiner" <christian.gmeiner@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261220-etnaviv-gpu-freq-trace-v3-3-87db5bb351af@igalia.com>
References: <20261220-etnaviv-gpu-freq-trace-v3-0-87db5bb351af@igalia.com>
 <20261220-etnaviv-gpu-freq-trace-v3-3-87db5bb351af@igalia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 22:30:49 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/etnaviv: etnaviv_gpu_unbind() races with rpm_resume on
  gpu->state
--

commit c7d9332963c85973ff769553791caaacdb733219
Author: Christian Gmeiner <cgmeiner@igalia.com>

drm/etnaviv: Don't set up a GPU on resume that is not initialized

This commit resets gpu->state to ETNA_GPU_STATE_UNKNOWN when
etnaviv_gpu_init() fails and during etnaviv_gpu_unbind(), and preserves
states at or below ETNA_GPU_STATE_IDENTIFIED in etnaviv_gpu_rpm_suspend().

> diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etna=
viv/etnaviv_gpu.c
> index af0db49d351e9..a5ad7a13cddc2 100644
> --- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
> +++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c

[ ... ]

> @@ -1870,6 +1872,9 @@ static void etnaviv_gpu_unbind(struct device *dev, =
struct device *master,
>  		etnaviv_gpu_clk_disable(gpu);
>  	}
> =20
> +	/* an unbound GPU is in an unknown state */
> +	gpu->state =3D ETNA_GPU_STATE_UNKNOWN;
> +
>  	if (gpu->mmu_context)
>  		etnaviv_iommu_context_put(gpu->mmu_context);

[Severity: Medium]
Can setting gpu->state here race with a concurrent runtime resume?

Runtime PM stays enabled throughout etnaviv_gpu_unbind(), and
component_unbind() does not hold device_lock(component->dev).  Writing "on"
to the GPU device's power/control sysfs attribute can therefore run
etnaviv_gpu_rpm_resume() right after pm_runtime_put_sync_suspend() leaves
gpu->state at ETNA_GPU_STATE_IDENTIFIED:

CPU0                              CPU1
etnaviv_gpu_unbind()
  pm_runtime_put_sync_suspend()
    etnaviv_gpu_rpm_suspend()
      gpu->state =3D IDENTIFIED
                                  control_store() -> pm_runtime_forbid()
                                    etnaviv_gpu_rpm_resume()
                                      if (gpu->state =3D=3D IDENTIFIED)
                                        etnaviv_gpu_hw_resume()
  gpu->state =3D UNKNOWN
                                          etnaviv_gpu_hw_init()
                                            WARN_ON(...)  <-- splat
                                            gpu->state =3D INITIALIZED

etnaviv_gpu_hw_init() fires its WARN_ON(), reprograms registers including
VIVS_HI_INTR_ENBL on an unbinding GPU, and overwrites gpu->state back to
ETNA_GPU_STATE_INITIALIZED.  A later suspend then sets gpu->state back to
ETNA_GPU_STATE_IDENTIFIED, defeating this fix on the next bind.

Suspending the hardware and setting gpu->state to ETNA_GPU_STATE_UNKNOWN
between pm_runtime_get_sync() and pm_runtime_put_sync_suspend() would avoid
exposing ETNA_GPU_STATE_IDENTIFIED during unbind.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-etnaviv-gp=
u-freq-trace-v3-0-87db5bb351af@igalia.com?part=3D3
