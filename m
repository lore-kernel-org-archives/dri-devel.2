Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AA3E606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 03:25:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Dm0HsVlh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DEA1B10E710;
	Tue,  8 Dec 2026 03:25:44 +0000 (UTC)
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com
 [209.85.128.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9D28B10E710
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 03:25:38 +0000 (UTC)
Received: by mail-yw1-f173.google.com with SMTP id
 00721157ae682-8b6fc6923f7so31837807b3.3
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 19:25:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796700337; cv=none;
 d=google.com; s=arc-20260327;
 b=ZBd64whrwQW5tuRGzVbDoHgyAeeqwL8BQemn7uhXr0Rw6jjhF5CHV/FE6Vsr+etrQq
 F6o9QXM0UT6/3ReUAjLvqC/OkOPSvkbPAJLGwEcycMft2pLF9yFKbjgawLMjAqGenJwq
 kwmw6FgShRWHLvuxarCmJNeFFg11NnTDuFid9qxOcGtfiiSSZvYirZOjB0rIoSN6Z0ky
 gXfq4NJFGCHXErPVzpvrVYuUob/tmjd/rEMxgmPFmyc30pYdWhBRJLz8anlyHQmgtj+Y
 4ahMXA6ppQ3EFO9f6ewCm4HaOOI16bMR2X3BhqiCH7MVKuBvigJ9xb4D9KH4YSP2GXLs
 mDHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=9O1urhbxNfpJ+ivfkkZeI9Lwmpj3oc/jlbCp9/60qT4=;
 fh=KIpZcaFJB9lebhdT7Xw9s6Arbal3tAqGu8Vb3noCse0=;
 b=mRavzt4yVN01ARONL3lCjpjCT7LeYZUs2mwu62qaAz7w/GRZ70aebwfVaJ2cFlgECp
 Qbs8gl/eSveXLe0OaJtr4he+wUuVLb56ehD7UwGbsSXD33R1khn0xhW78i/O3YkqCx1p
 0Lvw6NvUTlbhZGjdOBP3gndsG5RR9hkudhbWrVx7gEsEJNsOdtWePZtv2m6SnpUlK3Ud
 OIAcN/NLlf1A5SPXaDCQg4K8jWDqTQPS4g91UwGQdydKh4xXeQWnWBo/R7ekOsiq45tn
 VxlIYiXz9vITEiSLHkcjB+dkws1Typ2z++KBeNSYeKXhq4rfsAfQ/AJQMqkQnDbxzoN3
 SGqQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=chromium.org; s=google; t=1796700337; x=1797305137;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=9O1urhbxNfpJ+ivfkkZeI9Lwmpj3oc/jlbCp9/60qT4=;
 b=Dm0HsVlh4Y+PeOwxbHD0JTVV3Y6MxFfVEbWED+wQaHLyVZNh5ZggKYVibxCm9vxhuB
 AiLB0zAI3fJ4nfVsTyswApeOUEvuU3L5wrG1V90fAHiE+LgOPVBz1RKNmoFsmPjHMemP
 xf3xu3fDfpynj2U4ALEPrs2Dqm1p8u2fTvRwY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796700337; x=1797305137;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9O1urhbxNfpJ+ivfkkZeI9Lwmpj3oc/jlbCp9/60qT4=;
 b=DqsO553mGKTlayB0t59qA7xJX2rSCe5U7kigcfieHrU+G0gp1ZPeJd5VPAt/o41Qeu
 kBKlwDhVwu7DIdBjUvklgXSnr0rWn4QvbpQRDkFUdkcmanCzENcwyFp6pAk1N8x8l+ZW
 SjrIqXg7KaUpgLALd/yStDvQLvyOi3imTg+32QcUOSTeVXqsDxD87G/f0ACIOBazX/pU
 59qK//pp2vm94V4MQgImv8tCWeRbcr99uLfjFyT0QOgmCc9cAOOnIVvqYJHM8RVhSVK9
 6gULKQoYvG87JJNrsupLqTHDEROHOEuwcIYXAFnzK3yqa5wXiRWdBms8zstu1/B1bhk2
 8c3w==
X-Forwarded-Encrypted: i=1;
 AL+hErEEpxZROEUMAFHC4UTKWib9BaVKyKLHGh2TSM0RllZr+2GhaP+5ipGtSkzm1csvXkFUgajz0ugGUP8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG0QL5xxpMpeWE8vYHMpjjZImcQUVS8nm/ZZ4/h9iRtF2HP+TtE
 Je3+EJizUGh0seo+3wZ1wqZOKV3eJkyV9GWtwBK8I7YeLsnPvd1YVwh8AJGme+1/mD3zdh6dhvh
 d9dTeS/UrGiFHQvPDkQ+WOauOS3hr/1u0LyBkzQwC
X-Gm-Gg: AZFdTZeHKo+VHiLNr6y+6bWuxTphzzz/LPJtUO7RbsGpFAxKWpj0bf6iL86mpgCixZN
 PadOf6kveC4yJlsOZ+QzEQpYCAbGStv+xVpLPt/2YSWU4wp4gCE3SNJfI+xi5vDG+lKIt4q1zW1
 pucPCXSodZ7DzdEmJEJC2PxK2OdV7bZvKnt9Xib3dZOLG1RWWy0+EY0zpd3KlzbgmSWhuu/+vdH
 x/UoFtPV4l4w3s/k0JDjHP8cVB3sjXhrbLL0rybps1lQdOfFgsnk5UqWa3tkm+PGqps2EDRXvf8
 IdwMwPk1oYEZrP5DuFDFBUr4Mx0kqZbPwEKwqZH9bKAL7lT8pYESt5v8FZK9sRPoQheqTDVzdIo
 BGRPaDrSa/f9qO0G85Raej3XkuDu5s9XFZbhXgCVOZz3JsinQ5j0a5bo2Ei+r
X-Received: by 2002:a05:690e:4792:20b0:67e:a0c1:4aea with SMTP id
 956f58d0204a3-67f724261a3mr3950996d50.78.1796700337595; Mon, 07 Dec 2026
 19:25:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207213828.842285-1-me@timsurber.de>
 <sashiko-outbox-255253@kernel.org>
In-Reply-To: <sashiko-outbox-255253@kernel.org>
From: Chen-Yu Tsai <wenst@chromium.org>
Date: Tue, 8 Dec 2026 12:25:26 +0900
X-Gm-Features: Aa3M54plfvfUeaYmxOveYuDbxbVOE0GMLyTsmgkuxRR_0d_8PrOjdRYKu0m4XOg
Message-ID: <CAGXv+5FfoYUn2VgTTT-YK0hxMXdLwxGv1gvPLPQk+tCYuM_gOw@mail.gmail.com>
Subject: Re: [PATCH v3] drm/rockchip: vop2: Reset the AXI master after
 detaching the IOMMU
To: Sandy Huang <hjc@rock-chips.com>,
 =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>
Cc: Tim Surber <me@timsurber.de>, dri-devel@lists.freedesktop.org, 
 sashiko-reviews@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 8, 2026 at 7:12=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] drm/rockchip: vop2: AXI reset still races with PRIME IOMMU TLB
>   zaps
> - [Medium] drm/rockchip: vop2_disable() detaches IOMMU before resetting
>   AXI master
> --
>
> commit ebceebaf30f19a8c68728d80ba6f88bbd8afe86d
> Author: Tim Surber <me@timsurber.de>
>
> drm/rockchip: vop2: Reset the AXI master after detaching the IOMMU
>
> This commit reorders vop2_disable() so that rockchip_drm_dma_detach_devic=
e()
> runs before vop2_reset_assert_deassert() on vop2->axi_rst.
>
> > diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c b/drivers/gpu=
/drm/rockchip/rockchip_drm_vop2.c
> > index 76d151b8bc52b..539181570127f 100644
> > --- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
> > +++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
> > @@ -973,10 +973,11 @@ static int vop2_enable(struct vop2 *vop2)
> >
> >  static void vop2_disable(struct vop2 *vop2)
> >  {
> > -     vop2_reset_assert_deassert(vop2, vop2->axi_rst);
> > -
> >       rockchip_drm_dma_detach_device(vop2->drm, vop2->dev);
> >
> > +     /* Resetting with the IOMMU still attached can hang the SoC */
> > +     vop2_reset_assert_deassert(vop2, vop2->axi_rst);
>
> [Severity: High]
> Does detaching from private->domain still leave the IOMMU active during t=
he
> AXI reset for PRIME buffers?

So I think the bigger questions are:

- Does the AXI reset also reset the IOMMU?

- Do we need to keep the dynamic IOMMU attach/detach for vop2?

AFAIK the dynamic attach and detach was added at the time for vop because
the IOMMUs lacked control of the shared clocks (and power domains). That
is not true for vop2, so perhaps we could just drop the code around it?

And all the IOMMU clocks for vop platforms missing were added in v4.18 in
2018. Maybe we could revisit the mechanism? It makes adopting GEM DMA
helpers in the Rockchip DRM driver very complicated if not impractical.


Thanks
ChenYu

> On ARM64 with CONFIG_IOMMU_DMA, iommu_detach_device() re-attaches vop2->d=
ev
> to group->default_domain via __iommu_group_set_core_domain().  Because
> pm_runtime_put_sync() has not run yet, rk_iommu_attach_device() adds
> vop_mmu to group->default_domain and calls rk_iommu_enable().
>
> Meanwhile, rockchip_drm_dma_init_device() sets drm_dev->dma_dev to vop2->=
dev,
> so PRIME dma-buf import and teardown map and unmap on group->default_doma=
in
> without holding vop2->vop2_lock:
>
> CPU0                             CPU1
> vop2_disable()
>   rockchip_drm_dma_detach_device()
>     iommu_detach_device()
>       rk_iommu_attach_device()
>         rk_iommu_enable()
>   vop2_reset_assert_deassert()
>     reset_control_assert()
>                                  rockchip_gem_free_object()
>                                    drm_prime_gem_destroy()
>                                      dma_unmap_sgtable()
>                                        rk_iommu_zap_iova()  <-- SoC hang
>     reset_control_deassert()
>
> When a compositor frees PRIME-imported buffers while the display is
> disabled, rk_iommu_zap_iova() can still write RK_MMU_ZAP_ONE_LINE to
> vop_mmu while axi_rst is asserted, causing the same RK3588 hard hang.
> The new comment saying the IOMMU is detached is also inaccurate on ARM64.
>
> [Severity: Medium]
> Can detaching the IOMMU before asserting axi_rst expose untranslated DMA
> reads if standby times out?
>
> If wait_for_completion_timeout() on vp->dsp_hold_completion times out in
> vop2_crtc_atomic_disable() (such as after an IOMMU page fault, which comm=
it
> 67a391e50271 ("drm/rockchip: vop2: Reset AXI and DCLK to improve robustne=
ss")
> used axi_rst to recover from), vop2_disable() still runs with aclk enable=
d.
>
> rockchip_drm_dma_detach_device() runs rk_iommu_disable(), which ignores
> stall timeouts, disables paging, clears RK_MMU_DTE_ADDR, and releases sta=
ll
> before axi_rst runs.  Any wedged AXI read using an IOVA can then hit
> untranslated addresses or fail rk_iommu_enable() with a WARN_ON().
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207213828.84=
2285-1-me@timsurber.de?part=3D1
