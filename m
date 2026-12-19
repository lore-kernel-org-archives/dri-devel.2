Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FD1E606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 21:54:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OlBEStDr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9FEAE10F479;
	Sat, 19 Dec 2026 21:53:59 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5643A10F479
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 21:53:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 543076025B;
 Sat, 19 Dec 2026 21:53:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA9B71F000D9;
 Sat, 19 Dec 2026 21:53:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797717232;
 bh=7a6CSf8s+33/DSpXCZvZxlzemxdC/7nNsDCu6EecBFg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=OlBEStDrxkndPew7vUO4t9JoPWeu8KZ0piYl3o7W4e/XJ1FAzP0Ju2BTOkres4Rsa
 BbS+fjkccWuF4oIfwRpp5W+2IoNYWIkOsLacDNDlszezwKnzWK9aeS4tJ/4WsKmIC5
 BwhR8edWdEa+ZVF+dQJhdbXgm3uBxHQZOAcustPkU9Sjg04FWP6UbqNsMLdxE048X/
 j0acN4JxtqQw3p0daqctaWSF6VmP0Q/L5T32GaJPgBpMXMBnZpQWJGQV2UTkZIvZcf
 PGt8YOPMX2OHsR1T5qq7y2uDwBvUsDjMd/vylSKvll6lO+jrjw38yFcUqZrvqnVpDU
 00l2Pk4L0hRWQ==
Message-ID: <sashiko-outbox-279847@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/7] drm/etnaviv: Don't set up a GPU on resume that
 is not initialized
To: "Christian Gmeiner" <christian.gmeiner@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261219-etnaviv-gpu-freq-trace-v2-1-3cbae1b35172@igalia.com>
References: <20261219-etnaviv-gpu-freq-trace-v2-0-3cbae1b35172@igalia.com>
 <20261219-etnaviv-gpu-freq-trace-v2-1-3cbae1b35172@igalia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 21:53:51 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

commit 2e4043e3f12f02b049268a6dff68ddd7f6616bb5
Author: Christian Gmeiner <cgmeiner@igalia.com>

drm/etnaviv: Don't set up a GPU on resume that is not initialized

This commit resets gpu->state to ETNA_GPU_STATE_UNKNOWN when
etnaviv_gpu_init() fails or in etnaviv_gpu_unbind(), and avoids
overwriting lower states with ETNA_GPU_STATE_IDENTIFIED in
etnaviv_gpu_rpm_suspend().

> diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etna=
viv/etnaviv_gpu.c
> index 2744a2b6e74e8..3a1a81fcf6d26 100644
> --- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
> +++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c

[ ... ]

> @@ -1866,6 +1868,9 @@ static void etnaviv_gpu_unbind(struct device *dev, =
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
Can setting gpu->state here race with etnaviv_gpu_rpm_resume() after
pm_runtime_put_sync_suspend() drops the runtime PM reference?

Runtime PM remains active during etnaviv_gpu_unbind() and
component_unbind() does not hold device_lock(), so a concurrent sysfs
write to power/control can resume the device while gpu->state is still
ETNA_GPU_STATE_IDENTIFIED:

CPU0                            CPU1
etnaviv_gpu_unbind()
  pm_runtime_put_sync_suspend()
    etnaviv_gpu_rpm_suspend()
      gpu->state =3D
        ETNA_GPU_STATE_IDENTIFIED
                                control_store() ("on")
                                  pm_runtime_forbid()
                                    etnaviv_gpu_rpm_resume()
                                      gpu->state =3D=3D
                                        ETNA_GPU_STATE_IDENTIFIED
  gpu->state =3D
    ETNA_GPU_STATE_UNKNOWN
                                      etnaviv_gpu_hw_resume()
                                        etnaviv_gpu_hw_init()
                                          <-- WARN_ON, sets INITIALIZED

etnaviv_gpu_rpm_resume() reads gpu->state without gpu->lock, so
etnaviv_gpu_hw_init() can hit its WARN_ON, reprogram hardware registers
and re-enable VIVS_HI_INTR_ENBL on an unbinding GPU, and overwrite
gpu->state back to ETNA_GPU_STATE_INITIALIZED.

Separately, if pm_runtime_put_sync_suspend() skips suspend (for example
when power/control is "on" or etnaviv_gpu_rpm_suspend() returns -EBUSY),
setting ETNA_GPU_STATE_UNKNOWN leaves the FE running across
etnaviv_cmdbuf_free(&gpu->buffer) and skips etnaviv_buffer_end() later.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-etnaviv-gp=
u-freq-trace-v2-0-3cbae1b35172@igalia.com?part=3D1
