Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A274606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 22:14:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R1uNb/Ou
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 45E9610EE63;
	Mon, 30 Nov 2026 22:14:30 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 865C010EE63
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 22:14:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9176760252;
 Mon, 30 Nov 2026 22:14:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2073D1F00897;
 Mon, 30 Nov 2026 22:14:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796076862;
 bh=VrMuDs+iLdvPKFqWDNhnj+L8vlFRFZEpM9S5SPAuukY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=R1uNb/OuvoEHDBVvADI/BAd0OBI1D2h/g6q0zwiSmQ20fi7AGmYQzekbX/J+ZaHa0
 8ngxNJgJPnDxnlPRDn1rIoO2lfHcJPEFf7VkVML8X2vJYar1ShZux2TsGp4J9NP+31
 hZzoRXg3e4r0aN9R1nnxycJA+1oqqjiUSiL47W5ghk4jtQ8D89X/hmBFtslZKfUOEP
 Z7eQ9c+3W6l9AhTETPimuS/Iurtcjuv0P5EJBcVCQoAlipDykBWvp5vNoNzPBndOx2
 7KhgFvSOusWQCewyKMHAo6CuXGQoa/GN6r1gaeY7L7i1a54IMMNs4WxD2O5GX1wPOd
 v7GQV6BfVS81g==
Message-ID: <sashiko-outbox-242088@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 7/8] drm/meson: serialize OSD state updates with the IRQ
To: "Guillaume La Roque" <glaroque@baylibre.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 neil.armstrong@linaro.org
In-Reply-To: <20261130-meson-g12a-osd2-v1-7-aa982300c20e@baylibre.com>
References: <20261130-meson-g12a-osd2-v1-0-aa982300c20e@baylibre.com>
 <20261130-meson-g12a-osd2-v1-7-aa982300c20e@baylibre.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 22:14:21 +0000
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/meson: missing event_lock around osd[0] disable in
  meson_crtc_atomic_disable()
--

commit e0db1ea984d5b9d13ce988817e791f6169eef00f
Author: Guillaume La Roque <glaroque@baylibre.com>

drm/meson: serialize OSD state updates with the IRQ

This commit uses event_lock to serialize OSD state updates and commit
flags across atomic flush, plane/CRTC disable, and the CRTC IRQ handler.

> diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/m=
eson_crtc.c
> index 55edb8e2e1af4..b2181151acd67 100644
> --- a/drivers/gpu/drm/meson/meson_crtc.c
> +++ b/drivers/gpu/drm/meson/meson_crtc.c
> @@ -170,13 +170,16 @@ static void meson_g12a_crtc_atomic_disable(struct d=
rm_crtc *crtc,
>  {
>  	struct meson_crtc *meson_crtc =3D to_meson_crtc(crtc);
>  	struct meson_drm *priv =3D meson_crtc->priv;
> +	unsigned long flags;
> =20
>  	DRM_DEBUG_DRIVER("\n");
> =20
>  	drm_crtc_vblank_off(crtc);
> =20
> +	spin_lock_irqsave(&priv->drm->event_lock, flags);
>  	priv->viu.osd[0].enabled =3D false;
>  	priv->viu.osd[0].commit =3D false;
> +	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
> =20
>  	priv->viu.vd1_enabled =3D false;
>  	priv->viu.vd1_commit =3D false;

[Severity: Medium]
Should meson_crtc_atomic_disable() also take priv->drm->event_lock when
clearing priv->viu.osd[0].enabled and priv->viu.osd[0].commit?

drivers/gpu/drm/meson/meson_crtc.c:meson_crtc_atomic_disable() {
    ...
	drm_crtc_vblank_off(crtc);

	priv->viu.osd[0].enabled =3D false;
	priv->viu.osd[0].commit =3D false;
    ...
	/* Disable VPP Postblend */
	writel_bits_relaxed(VPP_OSD1_POSTBLEND | VPP_VD1_POSTBLEND |
			    VPP_VD1_PREBLEND | VPP_POSTBLEND_ENABLE, 0,
			    priv->io_base + _REG(VPP_MISC));
    ...
}

drm_crtc_vblank_off() does not disable hardware vsync when vsync_forced is
set (e.g. on GXM with AFBCD active) and does not wait for an in-flight
meson_crtc_irq() to complete.  Without event_lock,
meson_crtc_atomic_disable() can run concurrently with meson_crtc_irq() on
non-G12A SoCs:

CPU0                              CPU1
meson_crtc_irq()                  meson_crtc_atomic_disable()
  spin_lock_irqsave(&event_lock)
  if (osd[0].enabled &&
      osd[0].commit)
                                    osd[0].enabled =3D false;
                                    osd[0].commit =3D false;
                                    writel_bits_relaxed(..., 0,
                                                        ... + _REG(VPP_MISC=
))
    meson_crtc_enable_osd1()
      writel_bits_relaxed(
        VPP_OSD1_POSTBLEND, ...,
        ... + _REG(VPP_MISC))     <-- re-enables OSD1 / races on VPP_MISC
    afbcd.ops->enable()
  spin_unlock_irqrestore(&event_lock)

This can corrupt the read-modify-write on VPP_MISC or leave OSD1 and AFBCD
enabled after CRTC disable.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130-meson-g12a=
-osd2-v1-0-aa982300c20e@baylibre.com?part=3D7
