Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1AF5606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 07:46:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ju5uk1b9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 14FB110E14C;
	Sat, 19 Dec 2026 07:46:00 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E420810E14C
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 07:45:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 95ABE42E1B;
 Sat, 19 Dec 2026 07:45:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 639C01F000D9;
 Sat, 19 Dec 2026 07:45:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797666353;
 bh=bvo+In7pjT6opyDt7N91ZJ4cEFeeIieo9hVhRbuGRWE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ju5uk1b9kQMkVwMExNVV/UR0NIIAyEfLMU6L3KKH/tOLMQq6ZtKh2nGmeAqjbNoPS
 BhWOLvsyi9Y5950QG0OueR6vvrrycUZLdpdrrog7f3X7deryJ4YmMLOYn82vVkxTNB
 xjKMvmA+7q8rFf8io+KkMeuI0ygzdC5YE6kwD/irac0MD8QBCMqZ4Jw/AWuST52/sE
 bPJ3yVKPLmw+a9ZTemtsamimDIy8KHCFAGQnl7KwTlcfZDDmGeD00YcyMHEZcFpbQa
 rJSzwum9fEYSUyC2uJ53nfSHDJgh7U2jKuOr3kCXF1yfZNqHBG57hJj1VYhScznOEW
 trDOPIoKiWWtw==
Message-ID: <sashiko-outbox-279199@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] drm/rockchip: vop2: Add get_dclk_rate callback
To: "Chaoyi Chen" <kernel@airkyi.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261219-vop2-check-dclk-v2-1-9b60655e3cd6@rock-chips.com>
References: <20261219-vop2-check-dclk-v2-0-9b60655e3cd6@rock-chips.com>
 <20261219-vop2-check-dclk-v2-1-9b60655e3cd6@rock-chips.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 07:45:53 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/rockchip: uninitialized stack reads in
  rk3588_get_dclk_rate()
- [Low] drm/rockchip: duplicated dclk_div logic in
  rk3576_get_dclk_rate()
- [Low] drm/rockchip: missing kernel-doc for get_dclk_rate in struct
  vop2_ops
- [Low] drm/rockchip: rk3576_get_dclk_rate() truncates 500 Hz on odd kHz
  clocks
--

commit d66d268abfae351bedfac953f8feb38bcb4cdeb0
Author: Chaoyi Chen <chaoyi.chen@rock-chips.com>

drm/rockchip: vop2: Add get_dclk_rate callback

This commit adds a get_dclk_rate() callback to struct vop2_ops and implemen=
ts
it for RK3568, RK3576, and RK3588, refactoring rk3588_calc_cru_cfg() to take
a drm_crtc_state pointer.

> diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.h b/drivers/gpu/d=
rm/rockchip/rockchip_drm_vop2.h
> index 1c2d7d97a6c27..a2909896ab287 100644
> --- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.h
> +++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.h
> @@ -270,6 +270,8 @@ struct vop2_video_port {
>   * implement the proper behaviour of different variants.
>   */
>  struct vop2_ops {
> +	unsigned long (*get_dclk_rate)(struct vop2_video_port *vp, int ep_id,
> +				       struct drm_crtc_state *crtc_state);
>  	unsigned long (*setup_intf_mux)(struct vop2_video_port *vp, int ep_id, =
u32 polflags);
>  	void (*setup_bg_dly)(struct vop2_video_port *vp);
>  	void (*setup_overlay)(struct vop2_video_port *vp);

[Severity: Low]
Should @get_dclk_rate be documented in the kernel-doc comment above
struct vop2_ops?  Adding a member to a kernel-doc documented struct without
a matching entry will introduce a new scripts/kernel-doc warning.

> diff --git a/drivers/gpu/drm/rockchip/rockchip_vop2_reg.c b/drivers/gpu/d=
rm/rockchip/rockchip_vop2_reg.c
> index c44648e1bc0d6..d17bfa54b5162 100644
> --- a/drivers/gpu/drm/rockchip/rockchip_vop2_reg.c
> +++ b/drivers/gpu/drm/rockchip/rockchip_vop2_reg.c

[ ... ]

> +static unsigned long rk3576_get_dclk_rate(struct vop2_video_port *vp, in=
t ep_id,
> +					  struct drm_crtc_state *crtc_state)
> +{
> +	struct drm_display_mode *adjusted_mode =3D &crtc_state->adjusted_mode;
> +	struct rockchip_crtc_state *vcstate =3D to_rockchip_crtc_state(crtc_sta=
te);
> +	int dclk_div;
> +
> +	if (vcstate->output_mode =3D=3D ROCKCHIP_OUT_MODE_YUV420 ||
> +	    adjusted_mode->crtc_clock > 600000)
> +		dclk_div =3D 2;
> +	else
> +		dclk_div =3D 1;

[Severity: Low]
Could this share a helper with rk3576_set_intf_mux() instead of duplicating
the dclk_div threshold and YUV420 check?  Keeping two copies makes it easy
for get_dclk_rate() and setup_intf_mux() to diverge if RK3576 clock rules
change.

> +
> +	return adjusted_mode->crtc_clock / dclk_div * 1000LL;
> +}

[Severity: Low]
Does dividing crtc_clock before multiplying by 1000LL truncate 500 Hz when
dclk_div is 2 and crtc_clock is odd, such as 3840x2160@59.94Hz (593407 kHz)
in YUV420?  Multiplying by 1000LL before dividing by dclk_div here and in
rk3576_set_intf_mux() would preserve 500 Hz resolution while keeping both
functions aligned.

> +
> +static unsigned long rk3588_get_dclk_rate(struct vop2_video_port *vp, in=
t ep_id,
> +					  struct drm_crtc_state *crtc_state)
> +{
> +	int dclk_core_div, dclk_out_div, if_pixclk_div, if_dclk_div;
> +
> +	return rk3588_calc_cru_cfg(vp, ep_id, crtc_state, &dclk_core_div,
> +				   &dclk_out_div, &if_pixclk_div, &if_dclk_div);
> +}

[Severity: Medium]
Can this pass uninitialized stack variables into ilog2() and drm_dbg()
inside rk3588_calc_cru_cfg()?

No interface branch in rk3588_calc_cru_cfg() assigns all four divider
outputs (for example, HDMI leaves *dclk_out_div unassigned and DP leaves
*if_pixclk_div and *if_dclk_div unassigned), yet the end of the function
reads all four unconditionally:

drivers/gpu/drm/rockchip/rockchip_vop2_reg.c:rk3588_calc_cru_cfg() {
    ...
	*if_pixclk_div =3D ilog2(*if_pixclk_div);
	*if_dclk_div =3D ilog2(*if_dclk_div);
	*dclk_core_div =3D ilog2(*dclk_core_div);
	*dclk_out_div =3D ilog2(*dclk_out_div);

	drm_dbg(vop2->drm, "dclk: %ld, pixclk_div: %d, dclk_div: %d\n",
		dclk_rate, *if_pixclk_div, *if_dclk_div);
    ...
}

Every call to rk3588_get_dclk_rate() therefore triggers KMSAN
uninitialized-value reads and logs uninitialized stack bits under drm.debug
on DP, MIPI, and DPI paths.  Initializing all four divider outputs to 1 at
the start of rk3588_calc_cru_cfg() would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-vop2-check=
-dclk-v2-0-9b60655e3cd6@rock-chips.com?part=3D1
