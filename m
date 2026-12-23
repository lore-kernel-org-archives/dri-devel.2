Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A470606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:52:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=js4JRf5K
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CD42710E54B;
	Wed, 23 Dec 2026 12:52:36 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BE8B810E54B
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 12:52:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A324D4053E;
 Wed, 23 Dec 2026 12:52:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 737031F000D9;
 Wed, 23 Dec 2026 12:52:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798030350;
 bh=8A9TGr170GZ99f1/6yzbSgoNqtYaaJTC1EjW/DgOes0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=js4JRf5K76z6TN8FGpZhd2EWl6yMN9yazqPDHFbFO+1VEp8LPXzEi19mOsRCDxBq8
 FT8N00WX9sVAj6DrodRNU9QTfZEwl0f3oLAyTX92XFILuTREVuKzTfmTNi8F/uCgGC
 0hfTM+BkucuQM72yNHNJgleIdEDWA00S+kq/SMAK6vfkOrJumtspegLL4Fp4Br5uLa
 7JXiaQdotFCAJ3mZDPKwX9XpMNJhNphM0d528F8hRJnmXR1uv06EHd30bilfVFhtob
 Vor7ezUT+3gDWRU3ikScsCSF/rczR2yhd9AMlKX+PbseZqF6laFIhyfQx6v54oT2lu
 IYHTvKTYvZsBQ==
Message-ID: <sashiko-outbox-286152@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 15/27] drm/rockchip: dw_hdmi_qp: Switch to
 .atomic_enable() encoder hook
To: "Cristian Ciocaltea" <cristian.ciocaltea@collabora.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261223-hdmi21-frl-v1-15-ec4c74878c2e@collabora.com>
References: <20261223-hdmi21-frl-v1-0-ec4c74878c2e@collabora.com>
 <20261223-hdmi21-frl-v1-15-ec4c74878c2e@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 12:52:30 +0000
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

Thank you for your contribution! Sashiko AI review found no new issues
in this patch, but noticed 1 related pre-existing issue it does not
introduce:
- [High] drm/rockchip: state mutation in
  dw_hdmi_qp_rockchip_encoder_atomic_check() [1]
--

commit 49e2088a63a5f71a3109fe8ef56d45f847ed4439
Author: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

drm/rockchip: dw_hdmi_qp: Switch to .atomic_enable() encoder hook

This commit converts the Rockchip DW HDMI QP encoder helper from .enable()
to .atomic_enable() and reads the new CRTC state from the atomic commit
instead of crtc->state.

> diff --git a/drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c b/drivers/gpu=
/drm/rockchip/dw_hdmi_qp-rockchip.c
> index 8ce991a5275c0..166cb1b2f845e 100644
> --- a/drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c
> +++ b/drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c

[ ... ]

> @@ -266,7 +274,7 @@ dw_hdmi_qp_rockchip_encoder_atomic_check(struct drm_e=
ncoder *encoder,
> =20
>  static const struct
>  drm_encoder_helper_funcs dw_hdmi_qp_rockchip_encoder_helper_funcs =3D {
> -	.enable		=3D dw_hdmi_qp_rockchip_encoder_enable,
> +	.atomic_enable	=3D dw_hdmi_qp_rockchip_encoder_atomic_enable,
>  	.atomic_check	=3D dw_hdmi_qp_rockchip_encoder_atomic_check,
>  };

[Severity: High]
This problem wasn't introduced by this patch, but does
dw_hdmi_qp_rockchip_encoder_atomic_check() mutate hardware and driver
state [1] during validation?

drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c:dw_hdmi_qp_rockchip_encoder_=
atomic_check() {
	...
	ret =3D phy_configure(hdmi->phy, &phy_cfg);
	if (!ret) {
		hdmi->tmds_char_rate =3D conn_state->hdmi.tmds_char_rate;
	...
}

On a test-only atomic commit (or one that fails later in atomic check),
this reprograms the PHY while the previous mode is still active and
leaves hdmi->tmds_char_rate out of sync with the committed state,
causing signal loss and corrupting subsequent commits.

Now that .atomic_enable() has access to the atomic state, moving
phy_configure() and the hdmi->tmds_char_rate update there would keep
atomic check free of side effects.

[1] https://sashiko.dev/#/bug/linux-e6ab6878-69f7-4d65-b37e-3c14ce48d3c9

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-hdmi21-frl=
-v1-0-ec4c74878c2e@collabora.com?part=3D15
