Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9704606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 06:41:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=GeSdDDKi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5717110F315;
	Tue,  8 Dec 2026 06:41:19 +0000 (UTC)
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com
 [74.125.224.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 03D3510F315
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 06:41:13 +0000 (UTC)
Received: by mail-yx1-f48.google.com with SMTP id
 956f58d0204a3-67db8985419so484576d50.1
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 22:41:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796712072; cv=none;
 d=google.com; s=arc-20260327;
 b=FNMOBtsWfwxXvUqYgUi4zu/Sl00rqljjr67o3gxv2cVyK7EslcTIzdPCRfYIIHaHEE
 J1GxkX2B1UrsUlWhfWSj0mBuJzTZX1/FoLh6PTcqKAombkZdSoBat2xfLEW76fk1rx7j
 nGdztZ1vPV6ZZm//EaGQzaxJy+hNoJ07XSCzWtnLLnYsCgAZR95i/MfSQ+ZZk68rfoEa
 3tyS/lOCuejzK+s4/nfNq4QYtxBSJ/31mNKqvJM44Gp9TI2nKnHY62HmVSuRpme1E54f
 Ovi+jaDXp5fXBaqsYy6Gq8osUKerQpJW3QkCFevu+5jr5sYYFcACPqI+HtU5P428KqKu
 XDqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=UbnxyHWv6xREcFLzD5UXJRmAqsBeYwXOfAY+XyRe9nA=;
 fh=BzdaU7OufYan2BrjObLK43uYPcRSFFwOgGpDXnKC8Zw=;
 b=bnRhahOVtzqrYF1Izf4tosOdGQDDyM/P6ukbQjskN4zBTOBtsALCXtcLesUwe4Rqg6
 3Jgkddj09Wn9GU1LjwEinlrVFoKuntCjClSzGFQ/BvWdNs3daRrqT5L0ryxt7AEcUZCT
 2E2SB/z05gv93tBel1g51PrJsWbWXWNyI9Hmco9JEtgVoC4Lx4IFkJ8VheI54wu/DGqw
 Qfaa/0y3Hhg+VdzBF+y2MXRSSMm/IGp+g0FwLNGvSe/EXfHojpJWiTaN/JKxWIGkOTZ7
 vILTZjHC9znl3/HnT9Qp7Ot6BFQtojJ3XB1aw/vYrnRXTrqwqbekoLN8gj66Dvh08FBI
 JsMQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=chromium.org; s=google; t=1796712072; x=1797316872;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=UbnxyHWv6xREcFLzD5UXJRmAqsBeYwXOfAY+XyRe9nA=;
 b=GeSdDDKiR9SdLEHO4hDgslJXcyNWhp2SoK7h96pM6j6h936bMaqSMLiygpmvAbWXeA
 mXBeo3nXl9LeXsTQA606P0xzpFcUOu2GoY/ikknmsKweVyISIV5IBiPl+b2AFNC5gMN+
 fXncF8q4VmXKge6tMEwHdZ999MmqiFIJp2Boc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796712072; x=1797316872;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UbnxyHWv6xREcFLzD5UXJRmAqsBeYwXOfAY+XyRe9nA=;
 b=hriLnNJXxD4Qb828nkY30lY0cTFMMooFHoW6oRrDPFPt8uXe/8HhtXe1IBuDCzAyMt
 leGEWyCxqEBSGw8ubqTJjieBN6dCra2ffbFaFqMruGBCKN+iCs8Us0jfQdX7e7CaIEqA
 WPccuJLRjzfqPM2ziZ4LctPVfeRm/F7AhpvV7PvN6O0gwQn8r/gSXNuIQBcRI0qY94fR
 Q9PNcD/OEJMXSak4K/Zw5MroIY/XfRzudHeRWSMTFSY03Kezsk1nL8pIWar9Rj3XpmDx
 PDYRlSqVn6/3FlvE02cew7Q5ivLEruE6bCXB7xD3LocrLyLFmY5TAGQUgXypnAllhAdq
 mPeQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFE0DTpHwXmK6oxz5tG3iVVRqeS4yGvR7EnprMn2DOKC3j1k4yHrzGAMfVRK3EKuG8muk4nGC2kwJk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFOilhypBY1gpXkLBPvOe8FGmXAc2BPgMHpB6O3svDT34nvE8XZ
 XQd8VzxlG2XBCmau/vfmpFNj5JlxIqjApcEZ5jmpWt/lGuCO51qm2da2YTqunIYLFqG73OLDej6
 fWVUHeHQyVI5YNNdGE6DOOsM1FPpYlcKm6gnBgi3q26FODHNTXIDAVQ==
X-Gm-Gg: AZFdTZeNkEVhsfyc9MY91FCP0q40TPCv0VnPAPAVZtYCmBWXAXcYgEkj2YCTbHy6V+E
 rAq3Fte3lE0lYJkpecy4YMA3TcS+UmpV9J/pkoGMMoCKwHHv0QXm5uIpBnRwfHzRiUsy7O5a3yP
 nFWmX4N1pKBWkFbm28sa0rA4YN8EqLYvdJUc54Tlk6h4wAehc1eBmFdBvJM3C/HWNbzB9BdXVPl
 9hxmmXNCjIpE8Y08A4+SxpiiNFMN06hWxOfm9rgmO4zsuEeCTtObVxIJcYWlsfL/8z76u9cGfqA
 5y8oej0ynWqi6zUjlESGXoYX01ECcni6EFzwwlD9Q5m7PucuzsZ+btqf6hF/8f9I2nPbn7GseSO
 x02bZPXhbpxjUQuE4G0GjhfHuVLZzMELwaqneSg==
X-Received: by 2002:a05:690e:150d:b0:67e:9de8:f73c with SMTP id
 956f58d0204a3-67f7246d9e7mr4882856d50.52.1796712071919; Mon, 07 Dec 2026
 22:41:11 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207213828.842285-1-me@timsurber.de>
 <sashiko-outbox-255253@kernel.org>
 <CAGXv+5FfoYUn2VgTTT-YK0hxMXdLwxGv1gvPLPQk+tCYuM_gOw@mail.gmail.com>
 <69b6fc54-e5c2-43e4-a8d3-13d4862cf563@rock-chips.com>
In-Reply-To: <69b6fc54-e5c2-43e4-a8d3-13d4862cf563@rock-chips.com>
From: Chen-Yu Tsai <wenst@chromium.org>
Date: Tue, 8 Dec 2026 15:41:00 +0900
X-Gm-Features: Aa3M54ov77OoXcP5CE_ultnnLO3X77nIa23FtQq2shDd5YMYz3Y9TVKh1FAqu88
Message-ID: <CAGXv+5EkgKrm405e=h7h3MM50B4LY3KYLM_t0W2awBfikM4cPQ@mail.gmail.com>
Subject: Re: [PATCH v3] drm/rockchip: vop2: Reset the AXI master after
 detaching the IOMMU
To: Chaoyi Chen <chaoyi.chen@rock-chips.com>
Cc: Simon Xue <xxm@rock-chips.com>, 
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
 Sandy Huang <hjc@rock-chips.com>, 
 =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, Andy Yan <andyshrk@163.com>, 
 Damon Ding <damon.ding@rock-chips.com>, Tim Surber <me@timsurber.de>, 
 dri-devel@lists.freedesktop.org, sashiko-reviews@lists.linux.dev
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

On Tue, Dec 8, 2026 at 3:18=E2=80=AFPM Chaoyi Chen <chaoyi.chen@rock-chips.=
com> wrote:
>
> Hi,
>
> On 12/8/2026 11:25 AM, Chen-Yu Tsai wrote:
> > On Tue, Dec 8, 2026 at 7:12=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
> >>
> >> Thank you for your contribution! Sashiko AI review found 2 potential
> >> issues to consider:
> >> - [High] drm/rockchip: vop2: AXI reset still races with PRIME IOMMU TL=
B
> >>   zaps
> >> - [Medium] drm/rockchip: vop2_disable() detaches IOMMU before resettin=
g
> >>   AXI master
> >> --
> >>
> >> commit ebceebaf30f19a8c68728d80ba6f88bbd8afe86d
> >> Author: Tim Surber <me@timsurber.de>
> >>
> >> drm/rockchip: vop2: Reset the AXI master after detaching the IOMMU
> >>
> >> This commit reorders vop2_disable() so that rockchip_drm_dma_detach_de=
vice()
> >> runs before vop2_reset_assert_deassert() on vop2->axi_rst.
> >>
> >>> diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c b/drivers/g=
pu/drm/rockchip/rockchip_drm_vop2.c
> >>> index 76d151b8bc52b..539181570127f 100644
> >>> --- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
> >>> +++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
> >>> @@ -973,10 +973,11 @@ static int vop2_enable(struct vop2 *vop2)
> >>>
> >>>  static void vop2_disable(struct vop2 *vop2)
> >>>  {
> >>> -     vop2_reset_assert_deassert(vop2, vop2->axi_rst);
> >>> -
> >>>       rockchip_drm_dma_detach_device(vop2->drm, vop2->dev);
> >>>
> >>> +     /* Resetting with the IOMMU still attached can hang the SoC */
> >>> +     vop2_reset_assert_deassert(vop2, vop2->axi_rst);
> >>
> >> [Severity: High]
> >> Does detaching from private->domain still leave the IOMMU active durin=
g the
> >> AXI reset for PRIME buffers?
> >
> > So I think the bigger questions are:
> >
> > - Does the AXI reset also reset the IOMMU?
>
> Yes, it will.

Bummer.

> >
> > - Do we need to keep the dynamic IOMMU attach/detach for vop2?
> >
> > AFAIK the dynamic attach and detach was added at the time for vop becau=
se
> > the IOMMUs lacked control of the shared clocks (and power domains). Tha=
t
> > is not true for vop2, so perhaps we could just drop the code around it?
> >
>
> Could you please provide more background information?

My understanding is that when VOP MMU was added initially on RK3288 in
v3.19, it lacked associated clocks. The clocks were later added in v4.18.
Meanwhile, the VOP driver was added in v3.19 and DT enabled in v4.0.

For the IOMMU to work correctly its clocks need to be enabled for any
IOMMU maintenance operations. There is also a large comment above
rockchip_drm_dma_attach_device() in vop_enable():

/*
 * Slave iommu shares power, irq and clock with vop.  It was associated
 * automatically with this master device via common driver code.
 * Now that we have enabled the clock we attach it to the shared drm
 * mapping.
 */

OOTH, when vop2 was added, all the IOMMUs had clocks described. Only
catch was RK356x on which the IOMMU initially was missing its power
domain, but that caused a hang and was fixed, and the fix was backported.
So I think vop2 doesn't really need dynamic attach/detach. But the AXI
reset complicates things.

> > And all the IOMMU clocks for vop platforms missing were added in v4.18 =
in
> > 2018. Maybe we could revisit the mechanism? It makes adopting GEM DMA
> > helpers in the Rockchip DRM driver very complicated if not impractical.
> >
>
> Could you be more specific? Does this imply that the private domain
> should be removed?

The recent rework of 32-bit ARM DMA API [1] should allow the driver to
just attach all vops to the same domain (probably the one on the first
vop), instead of using a private domain. Then the standard dma alloc
API could be used, instead of the custom allocator and iova mapping it
currently has. In short, the driver could switch to GEM DMA helpers
and drop a lot of custom code. (It's probably doable now, following
the pattern of the exynos driver, but the API rework makes it simpler.)

But if the driver needs to manage the clocks around IOMMU operations,
it just gets messy. I haven't really mapped out what a workaround would
look like yet.


ChenYu

[1] https://lore.kernel.org/all/20261118-b4-arm32-iommu-dma-cookie-v4-0-0c5=
561288e22@nvidia.com/

> >
> > Thanks
> > ChenYu
> >
> >> On ARM64 with CONFIG_IOMMU_DMA, iommu_detach_device() re-attaches vop2=
->dev
> >> to group->default_domain via __iommu_group_set_core_domain().  Because
> >> pm_runtime_put_sync() has not run yet, rk_iommu_attach_device() adds
> >> vop_mmu to group->default_domain and calls rk_iommu_enable().
> >>
> >> Meanwhile, rockchip_drm_dma_init_device() sets drm_dev->dma_dev to vop=
2->dev,
> >> so PRIME dma-buf import and teardown map and unmap on group->default_d=
omain
> >> without holding vop2->vop2_lock:
> >>
> >> CPU0                             CPU1
> >> vop2_disable()
> >>   rockchip_drm_dma_detach_device()
> >>     iommu_detach_device()
> >>       rk_iommu_attach_device()
> >>         rk_iommu_enable()
> >>   vop2_reset_assert_deassert()
> >>     reset_control_assert()
> >>                                  rockchip_gem_free_object()
> >>                                    drm_prime_gem_destroy()
> >>                                      dma_unmap_sgtable()
> >>                                        rk_iommu_zap_iova()  <-- SoC ha=
ng
> >>     reset_control_deassert()
> >>
> >> When a compositor frees PRIME-imported buffers while the display is
> >> disabled, rk_iommu_zap_iova() can still write RK_MMU_ZAP_ONE_LINE to
> >> vop_mmu while axi_rst is asserted, causing the same RK3588 hard hang.
> >> The new comment saying the IOMMU is detached is also inaccurate on ARM=
64.
> >>
> >> [Severity: Medium]
> >> Can detaching the IOMMU before asserting axi_rst expose untranslated D=
MA
> >> reads if standby times out?
> >>
> >> If wait_for_completion_timeout() on vp->dsp_hold_completion times out =
in
> >> vop2_crtc_atomic_disable() (such as after an IOMMU page fault, which c=
ommit
> >> 67a391e50271 ("drm/rockchip: vop2: Reset AXI and DCLK to improve robus=
tness")
> >> used axi_rst to recover from), vop2_disable() still runs with aclk ena=
bled.
> >>
> >> rockchip_drm_dma_detach_device() runs rk_iommu_disable(), which ignore=
s
> >> stall timeouts, disables paging, clears RK_MMU_DTE_ADDR, and releases =
stall
> >> before axi_rst runs.  Any wedged AXI read using an IOVA can then hit
> >> untranslated addresses or fail rk_iommu_enable() with a WARN_ON().
> >>
> >> --
> >> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207213828=
.842285-1-me@timsurber.de?part=3D1
> >
>
> --
> Best,
> Chaoyi
