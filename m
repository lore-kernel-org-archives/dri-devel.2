Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32230606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:54:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T1h6z3RC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8410610E402;
	Wed, 23 Dec 2026 12:53:59 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 45BA610F0CD
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 12:53:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id BDC6B60CF5;
 Wed, 23 Dec 2026 12:53:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61C831F000D9;
 Wed, 23 Dec 2026 12:53:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798030431;
 bh=ZVTQlDL1kiP9OxLrYwBf3u2zY46GCkCZ949FkBbqibY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=T1h6z3RCnnIsx51A+g/+o3bkXnoMeeEvZmooMT1z9vbFGAFSMyk1ftEIVce4xwLCH
 IR8xmM/Af3IgBLtz5TzkyVn6Cfb9qumy8PKRhpQ6xbk37RFc+r3HwAJqbSQqpj9LRc
 VMPXcAZBwNOUIdaky/+2HN2R+pH486oz1XeqALaPqLhaBtkWBRtg4r+qDXzJV4fi0j
 7uUwvn5T6tzYUsYPKpSrqWsFOVL2MJkRoxG0/k+qbN0pDkEt13tS4mVsYea+QhfW8E
 P4rz1AnYmNZTeO8pRJm8159LEmSd1iar7DJ2cSejEYXpLsvgq7G98eZKILZ8gDJBVo
 /PbSEOzs/mvfw==
Message-ID: <sashiko-outbox-286159@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 14/27] drm/rockchip: vop2: Scale ACLK rate up for RK3588
 FRL display modes
To: "Cristian Ciocaltea" <cristian.ciocaltea@collabora.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261223-hdmi21-frl-v1-14-ec4c74878c2e@collabora.com>
References: <20261223-hdmi21-frl-v1-0-ec4c74878c2e@collabora.com>
 <20261223-hdmi21-frl-v1-14-ec4c74878c2e@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 12:53:51 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/rockchip: vop2: stale frl_enabled persists across encoder
  switches
- [Medium] drm/rockchip: vop2: frl_vp_count underflow or leak on
  non-modeset commit
--

commit 64b5eb225ad50d83f5f04ed378496fd587775cc6
Author: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

drm/rockchip: vop2: Scale ACLK rate up for RK3588 FRL display modes

This commit scales the VOP2 ACLK rate up to 750 MHz on RK3588 while any
video port drives an HDMI 2.1 FRL mode, and restores the default rate
once the last FRL video port is disabled.  It adds a frl_enabled flag to
struct rockchip_crtc_state and tracks active FRL video ports with
vop2->frl_vp_count.

> diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c b/drivers/gpu/d=
rm/rockchip/rockchip_drm_vop2.c
> index 76d151b8bc52b..d9dd3a1885ed7 100644
> --- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
> +++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c

[ ... ]

> @@ -1045,6 +1047,43 @@ static bool vop2_gamma_lut_in_use(struct vop2 *vop=
2, struct vop2_video_port *vp)
>  	return gamma_en_vp_id !=3D nr_vps && gamma_en_vp_id !=3D vp->id;
>  }
> =20
> +/*
> + * On RK3588, the default ACLK rate cannot sustain the memory bandwidth
> + * required by the high-resolution FRL modes, hence scale it up while any
> + * video port drives an FRL output.  Must be called with vop2_lock held.
> + */
> +static void vop2_frl_aclk_get(struct vop2 *vop2,
> +			      const struct rockchip_crtc_state *vcstate)
> +{
> +	int ret;
> +
> +	if (vop2->version !=3D VOP_VERSION_RK3588 || !vcstate->frl_enabled)
> +		return;
> +
> +	if (vop2->frl_vp_count++)
> +		return;
> +
> +	ret =3D clk_set_rate(vop2->aclk, VOP2_ACLK_RATE_FRL);
> +	if (ret)
> +		drm_warn(vop2->drm, "failed to set aclk rate for FRL: %d\n", ret);
> +}

[Severity: Medium]
Can vcstate->frl_enabled remain stale when a video port switches from HDMI
FRL to a non-HDMI encoder?

vop2_crtc_duplicate_state() copies rockchip_crtc_state via kmemdup(), and
neither vop2_crtc_atomic_check() nor non-HDMI encoders such as
dw_dp_encoder_atomic_check() clear frl_enabled.  Reassigning that VP to
DisplayPort keeps ACLK boosted to 750 MHz for the non-FRL display.

Clearing frl_enabled in vop2_crtc_atomic_check() when output_type is not
DRM_MODE_CONNECTOR_HDMIA would avoid carrying the flag across switches.

> +
> +static void vop2_frl_aclk_put(struct vop2 *vop2,
> +			      const struct rockchip_crtc_state *vcstate)
> +{
> +	int ret;
> +
> +	if (vop2->version !=3D VOP_VERSION_RK3588 || !vcstate->frl_enabled)
> +		return;
> +
> +	if (--vop2->frl_vp_count)
> +		return;
> +
> +	ret =3D clk_set_rate(vop2->aclk, vop2->aclk_rate);
> +	if (ret)
> +		drm_warn(vop2->drm, "failed to restore aclk rate: %d\n", ret);
> +}

[ ... ]

> @@ -1088,6 +1127,8 @@ static void vop2_crtc_atomic_disable(struct drm_crt=
c *crtc,
> =20
>  	clk_disable_unprepare(vp->dclk);
> =20
> +	vop2_frl_aclk_put(vop2, to_rockchip_crtc_state(old_crtc_state));
> +
>  	vp->enabled =3D false;
> =20
>  	vop2->enable_count--;

[Severity: Medium]
Can --vop2->frl_vp_count underflow or leak if frl_enabled changes during a
non-modeset commit?

On a connector property commit after an HDMI sink swap that changes FRL
capability without changing mode, bpc, output format, or broadcast_rgb,
drm_atomic_helper_connector_hdmi_check() recomputes FRL state without
setting mode_changed, yet mode_fixup() still runs encoder atomic_check().

If the encoder flips new_crtc_state->frl_enabled without a modeset,
crtc->state swaps without running vop2_crtc_atomic_enable() or
vop2_crtc_atomic_disable().  On the next disable, a false-to-true flip
wraps vop2->frl_vp_count to UINT_MAX, breaking later FRL ACLK boosts.

A true-to-false flip instead makes vop2_frl_aclk_put() return early and
permanently leaks vop2->frl_vp_count, pinning ACLK at 750 MHz.

Tracking whether the VP acquired an FRL ACLK reference on struct
vop2_video_port (like vp->enabled) and setting mode_changed when
frl_enabled changes would keep the counter balanced.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-hdmi21-frl=
-v1-0-ec4c74878c2e@collabora.com?part=3D14
