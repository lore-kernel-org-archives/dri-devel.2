Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05819606A339
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 22:12:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gP5BvUw5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6DC6910E641;
	Mon,  7 Dec 2026 22:12:46 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2556210E641
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 22:12:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id F2CD161518;
 Mon,  7 Dec 2026 22:12:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 999E51F00936;
 Mon,  7 Dec 2026 22:12:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796681558;
 bh=8olqXsBhBpqCvzjO5D6BVMCk9LiQqg6Zm/iYttL9D8A=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=gP5BvUw5FI3/cR8wtxUKH4CQP655mcImbKUEVzcpdNaZWccNIp9q7mlnEM87zdaDm
 JZ392FtOq8ShZIzrF//SP+PjHAizWc2u7JVobVhSZgeacl67rfk+728lUomD1gaPlb
 /XE/4QKF9PR14JBMysDUSgnaz48J7qJG5WzyXL+JCitjCu3DAbGCUev6Hfvts0UgNB
 OI1oem+eqCof3AlWCez+Xo5zS8c1oJP6yoYcn08NkkCLteXZoyQ6w7K3D+Bdf2bUHd
 vEjzItcKg/Q+2whLb+ZWRwRf+kLXU9ZCgroB2WXrHRooqAjogb9F/GhQeboy38SzAT
 uqoIGHLJ5sf8g==
Message-ID: <sashiko-outbox-255253@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] drm/rockchip: vop2: Reset the AXI master after
 detaching the IOMMU
To: "Tim Surber" <me@timsurber.de>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261207213828.842285-1-me@timsurber.de>
References: <20261207213828.842285-1-me@timsurber.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 22:12:38 +0000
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
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/rockchip: vop2: AXI reset still races with PRIME IOMMU TLB
  zaps
- [Medium] drm/rockchip: vop2_disable() detaches IOMMU before resetting
  AXI master
--

commit ebceebaf30f19a8c68728d80ba6f88bbd8afe86d
Author: Tim Surber <me@timsurber.de>

drm/rockchip: vop2: Reset the AXI master after detaching the IOMMU

This commit reorders vop2_disable() so that rockchip_drm_dma_detach_device()
runs before vop2_reset_assert_deassert() on vop2->axi_rst.

> diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c b/drivers/gpu/d=
rm/rockchip/rockchip_drm_vop2.c
> index 76d151b8bc52b..539181570127f 100644
> --- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
> +++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
> @@ -973,10 +973,11 @@ static int vop2_enable(struct vop2 *vop2)
> =20
>  static void vop2_disable(struct vop2 *vop2)
>  {
> -	vop2_reset_assert_deassert(vop2, vop2->axi_rst);
> -
>  	rockchip_drm_dma_detach_device(vop2->drm, vop2->dev);
> =20
> +	/* Resetting with the IOMMU still attached can hang the SoC */
> +	vop2_reset_assert_deassert(vop2, vop2->axi_rst);

[Severity: High]
Does detaching from private->domain still leave the IOMMU active during the
AXI reset for PRIME buffers?

On ARM64 with CONFIG_IOMMU_DMA, iommu_detach_device() re-attaches vop2->dev
to group->default_domain via __iommu_group_set_core_domain().  Because
pm_runtime_put_sync() has not run yet, rk_iommu_attach_device() adds
vop_mmu to group->default_domain and calls rk_iommu_enable().

Meanwhile, rockchip_drm_dma_init_device() sets drm_dev->dma_dev to vop2->de=
v,
so PRIME dma-buf import and teardown map and unmap on group->default_domain
without holding vop2->vop2_lock:

CPU0                             CPU1
vop2_disable()
  rockchip_drm_dma_detach_device()
    iommu_detach_device()
      rk_iommu_attach_device()
        rk_iommu_enable()
  vop2_reset_assert_deassert()
    reset_control_assert()
                                 rockchip_gem_free_object()
                                   drm_prime_gem_destroy()
                                     dma_unmap_sgtable()
                                       rk_iommu_zap_iova()  <-- SoC hang
    reset_control_deassert()

When a compositor frees PRIME-imported buffers while the display is
disabled, rk_iommu_zap_iova() can still write RK_MMU_ZAP_ONE_LINE to
vop_mmu while axi_rst is asserted, causing the same RK3588 hard hang.
The new comment saying the IOMMU is detached is also inaccurate on ARM64.

[Severity: Medium]
Can detaching the IOMMU before asserting axi_rst expose untranslated DMA
reads if standby times out?

If wait_for_completion_timeout() on vp->dsp_hold_completion times out in
vop2_crtc_atomic_disable() (such as after an IOMMU page fault, which commit
67a391e50271 ("drm/rockchip: vop2: Reset AXI and DCLK to improve robustness=
")
used axi_rst to recover from), vop2_disable() still runs with aclk enabled.

rockchip_drm_dma_detach_device() runs rk_iommu_disable(), which ignores
stall timeouts, disables paging, clears RK_MMU_DTE_ADDR, and releases stall
before axi_rst runs.  Any wedged AXI read using an IOVA can then hit
untranslated addresses or fail rk_iommu_enable() with a WARN_ON().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207213828.8422=
85-1-me@timsurber.de?part=3D1
