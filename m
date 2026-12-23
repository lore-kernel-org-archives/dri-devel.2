Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34B64606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 16:41:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CUaXfIId
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8D34A10E444;
	Wed, 23 Dec 2026 16:41:17 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4B3CE10FD6A
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 16:41:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 73B00601CF;
 Wed, 23 Dec 2026 16:41:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17CE91F000DE;
 Wed, 23 Dec 2026 16:41:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798044070;
 bh=szGRCmhM+oP9/pKRBjbeOovPXilf+sgiXaLMaXAMc2g=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=CUaXfIId84Qo7XD9PM1p7fyfwWygqJivBtI71UrFNUtVOVj/VrM2EqwzhTU6AbmYb
 RUYXAPQsk4/WArc0yThmBEqKRe3HN3pCT7GwmhV0gPFgKGgNwuyP8BfjopaBxvBleo
 J4fwnQeiOQv9ETJTIhNIsyhaTMs+EII+fbS7jkbTzdbGuQVoH/ZSLNbHplt8Q+U3yQ
 /EP+HIiMWJ6TfVMkch5eqw5wszgHVuIINi/UT+D9Uolq8t69gso9fw3U8JdneGLO1J
 io+A6Nu7Kup2DJaNVAo6f9eOSLIm1fx0R/QqsU0gHGYneQe2bqnFg2fGVCYsytzyfl
 T1950GYHcIPEg==
Message-ID: <sashiko-outbox-286424@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/exynos: fimd: Check vblank support in IRQ handling
To: "Luyao Bai" <bailuyao1997@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261223163107.3461293-1-bailuyao1997@gmail.com>
References: <20261223163107.3461293-1-bailuyao1997@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 16:41:09 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/exynos: unsynchronized drm_dev_has_vblank() races with
  drm_vblank_init()
--

commit 9c7bea623fbfbae0a36503b4ce5ac359e84ed686
Author: Luyao Bai <bailuyao1997@gmail.com>

drm/exynos: fimd: Check vblank support in IRQ handling

This commit guards the drm_crtc_handle_vblank() call in fimd_irq_handler()
with drm_dev_has_vblank(ctx->drm_dev) so frame interrupts arriving during
bind do not dereference an uninitialized CRTC.

> diff --git a/drivers/gpu/drm/exynos/exynos_drm_fimd.c b/drivers/gpu/drm/e=
xynos/exynos_drm_fimd.c
> index 1c78a3a0efabd..5ba1998cff68c 100644
> --- a/drivers/gpu/drm/exynos/exynos_drm_fimd.c
> +++ b/drivers/gpu/drm/exynos/exynos_drm_fimd.c
> @@ -1097,7 +1097,8 @@ static irqreturn_t fimd_irq_handler(int irq, void *=
dev_id)
>  	if (!ctx->drm_dev)
>  		goto out;
> =20
> -	if (!ctx->i80_if)
> +	/* crtc and vblank are not set up yet while fimd_bind() runs */
> +	if (!ctx->i80_if && drm_dev_has_vblank(ctx->drm_dev))
>  		drm_crtc_handle_vblank(&ctx->crtc->base);

[Severity: Medium]
Can drm_dev_has_vblank() race with drm_vblank_init() and still dereference
a NULL pointer in fimd_irq_handler()?

fimd_probe() auto-enables fimd_irq_handler(), so a frame interrupt left
active by the bootloader can run concurrently with drm_vblank_init().
drm_vblank_init() sets dev->vblank and dev->num_crtcs with plain stores and
no release barrier, and drm_dev_has_vblank() reads dev->num_crtcs plainly.

CPU0                            CPU1 (<hardirq>)
exynos_drm_bind()
  drm_vblank_init()
    dev->vblank =3D drmm_kcalloc(...)
    dev->num_crtcs =3D num_crtcs
                                fimd_irq_handler()
                                  drm_dev_has_vblank(ctx->drm_dev)
                                    (observes dev->num_crtcs !=3D 0)
                                  drm_crtc_handle_vblank(...)
                                    drm_handle_vblank()
                                      vblank =3D drm_vblank_crtc(...)
                                        (sees dev->vblank =3D=3D NULL)
                                      ...
                                      if (!vblank->enabled)
                                        <-- NULL pointer dereference

Because drm_handle_vblank() loads dev->vblank with only a control dependency
on dev->num_crtcs, weakly-ordered ARM/ARM64 CPUs can see dev->num_crtcs !=
=3D 0
before dev->vblank or dev->vblank_time_lock is visible, causing a NULL
pointer dereference or uninitialized spinlock access in hardirq context.

Preventing or synchronizing IRQ handling across bind and drm_vblank_init()
(for example with IRQF_NO_AUTOEN or masking and synchronizing the IRQ) would
avoid relying on drm_dev_has_vblank() as a lockless synchronization guard.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223163107.3461=
293-1-bailuyao1997@gmail.com?part=3D1
