Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16A00606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 04:27:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=FdnBa128
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 565D810E1CB;
	Sun, 20 Dec 2026 04:27:53 +0000 (UTC)
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com
 [209.85.218.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4233610E0CF
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 04:27:47 +0000 (UTC)
Received: by mail-ej1-f41.google.com with SMTP id
 a640c23a62f3a-c59a1620ef2so105156166b.1
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 20:27:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797740865; cv=none;
 d=google.com; s=arc-20260327;
 b=FHcnmTmW7GFwRMUqDS21zYymHcnGWTwVNysiHQBnWWOQ27TrD1j+N0fGGgq8XQOil5
 ed3+7wUs00tyVXT0BUIsPWp40OflR03uxsi7czHtNFeKVw/Me3L3MY5diGqs4ltoiHbi
 mNsHRF/6wZCehi9oe8MU5HMAorxDOLdE3L4SSJVCLKX3633aorWWcKGseL+tRrluukeQ
 wVuiMIuYX0zzxzua7gr0z2xCMwXvOycaGklHnYdZjTyuOLUNhf0hVe5C1VsMglDnuU2U
 57q0D+n2ZzvBlcfrLb7ZVWgDoKJvHbXwWLjRkA75rItW8SKw7Hxqg2+0yiViLvLDYdSR
 Odog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=R3gWw7q3ZMCMZZhgaUO3w+4GMqkXFehO6DrhQp7N3c0=;
 fh=40Pm4XS1F6khFZxZW7MfrmzSFnPs0jxGtjdJw05oiEk=;
 b=RqMeyO0TKehXx7tzzZogTgb215M76RrneaC5lEMctjBXTTefXqHdATfXc7qxK6RjNq
 PWbJkZVzgny1piXTs+kYaETcJOK6AHPGcbnAXa8X7Qe5fsCfVMBzKrM/r/UNew8TBqu4
 JzHG/vq4f7VdiuFY6KbzIEy4A8RJfiJLtta/EjMLkDj5pKBx9otfTlmZldbICcXqoqo5
 ot5C+V71if4BxEY2W3IISjiajZXUHwz0ICzu7PQpacAWfoogO6ibxkQC2unG+Rm4qt+c
 CvXPXpZcsnEJ2b4gwpJAyY689XCyzjCpxPQzAQ1SY7lN7CjkWAw3ZZiNS68c+7smJZge
 GyuA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=flipper.net; s=google; t=1797740865; x=1798345665; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=R3gWw7q3ZMCMZZhgaUO3w+4GMqkXFehO6DrhQp7N3c0=;
 b=FdnBa128vsgaIb1VytSc+L4xLi/W+54wNXubciMSFCW7k0gFOTX/j9UBdixAYNeOuf
 q0MQJahlow02o+uBeoJHaXONRlaNk9CIsO98CxEwFf/uDm6SyaA7LHJK7pUxkOv3K2Zd
 rR62AtiEs5z/M16p/jOmkTKmqEEcWM0bjDj2tct74RwHQljUBXpwMMVNWd3Wg/k4xo0Y
 LetvJYlaqmGIgdsOGVRV3fqao2KhZFBQtyX/LGJjSa2lgOdC+oIBNSPZ4GNfaXu4vpn+
 b3VmeNFvMT9SSUikyiZ21TRV89gq9SWafK2zIfAOOpM1sq6j4ah0sluslhPXfmwj3Xp+
 h+EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797740865; x=1798345665;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=R3gWw7q3ZMCMZZhgaUO3w+4GMqkXFehO6DrhQp7N3c0=;
 b=c0NtGGbtMJjztCD1zVRECG54YE5SHIU1mDh/unLGHLlme9eTMgBvQORDRFpFCr6QkH
 2kFUorzzjgD3RltF0MZhzAOtoXlmi6QUs5drrwuhfBSyNK+Qb7FXLON8nc045a13i0iq
 Pt3ToZC2tZh4n80dcotmu432z/SBW9Vk70jIl5V880lpGnledWLYb6MRRexDQ66V1dEE
 o4BfBZUb6jeiWHny8i2NL4maIUoWHrE6iQRmnrnuEcHwdYvRIXExWpO0VWvegAcLxoVP
 RmmMMrt6Kqm+SNeAMTHLU9saxBLu6v3vTX7Taf4mvZ6wrzXoMYDrN6qgViEi3n42OZyF
 IhQw==
X-Forwarded-Encrypted: i=1;
 AL+hErF8ItOqg54z1NjyondVBnFAy+Kl2NJX15DD6QDgTxelQcqitwyKIu85Q32psBcG2Z+P9JVU+7Pok/c=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEzFDAUq9VIr0PEP7AW+07tWiVbBaisMi7mQYwgquzCmEGMAcS3
 3dsvQFsAEHDRW68iOMJIKK5IP0VtEo2DJIJnq7hoE16nQa8MlxNQ6oQd5ZGrSl51IL73rIv+JO7
 S0ImBCHif+L3WdRoEwSGRoDrFecFIJYXEiNf5dxoc/A==
X-Gm-Gg: AZFdTZcnn48lUee4XK4TjGJRn1a39vP4kQtEP1AsdXDX0nkuiNZmk+nMZeAIIdage1+
 kCsEu1EtSACN/RvHK1TYkpdh5W15KkWrNFLLtWvU2LyYpHpjaFTajg1ZxHmpRP7Mk8bJvWtiPNz
 zQSQd/n+wILVljwaoIZRt2JroZlva6KVDF0sWKLoL85SxGDqBgQcoOhtJ9UKAy8ndBM3OHxD/5y
 rIbYUJdpaE5Ba2/eylsxSYL/fEWzTBfiJTrHiybcW4HlBUhgo2E5uT1tCCpT9rLZb6Bvpxer+qc
 2n8jI23MVr9gA1Reu/FWKKfMWTStkbJPmsJ/7nPYB7LTUU2EedCOOyQuvoOc6VaNVbvOPA0URru
 iSViD+TykLZtiX6SgH1oYX7g0JOcsCplziQXVGl9aJ9BNIYEeCA5DCCVFWanDVROZH7UjstjVcj
 uyZ/zxbFxTy3g0
X-Received: by 2002:a17:907:3d88:b0:c55:f4e3:8485 with SMTP id
 a640c23a62f3a-c599c6d9aa5mr145210066b.24.1797740865150; Sat, 19 Dec 2026
 20:27:45 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261219-vop2-check-dclk-v2-0-9b60655e3cd6@rock-chips.com>
 <20261219-vop2-check-dclk-v2-1-9b60655e3cd6@rock-chips.com>
In-Reply-To: <20261219-vop2-check-dclk-v2-1-9b60655e3cd6@rock-chips.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Sun, 20 Dec 2026 08:27:34 +0400
X-Gm-Features: Aa3M54o7ppAPojOfurmZG_gv1W74jKcpKS8wTWXrTyTq8jdvkZx_ZdUF_Eze3TI
Message-ID: <CAKTNdwF2homhdaYdq85713LKsj2aDy0GyOp+61p2rj0UR_xkSg@mail.gmail.com>
Subject: Re: [PATCH v2 1/3] drm/rockchip: vop2: Add get_dclk_rate callback
To: Chaoyi Chen <kernel@airkyi.com>
Cc: Sandy Huang <hjc@rock-chips.com>,
 =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, Damon Ding <damon.ding@rock-chips.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Chaoyi Chen <chaoyi.chen@rock-chips.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chaoyi,

On Sat, Dec 19, 2026 at 11:33=E2=80=AFAM Chaoyi Chen <kernel@airkyi.com> wr=
ote:
>
> From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
>
> Add a get_dclk_rate() operation so each VOP2 variant can calculate
> its dclk rate separately from setup_intf_mux().
>
> Signed-off-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
> ---
>  drivers/gpu/drm/rockchip/rockchip_drm_vop2.h |  2 ++
>  drivers/gpu/drm/rockchip/rockchip_vop2_reg.c | 44 ++++++++++++++++++++++=
++----
>  2 files changed, 41 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.h b/drivers/gpu/d=
rm/rockchip/rockchip_drm_vop2.h
> index 1c2d7d97a6c2..a2909896ab28 100644
> --- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.h
> +++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.h
> @@ -270,6 +270,8 @@ struct vop2_video_port {
>   * implement the proper behaviour of different variants.
>   */
>  struct vop2_ops {
> +       unsigned long (*get_dclk_rate)(struct vop2_video_port *vp, int ep=
_id,
> +                                      struct drm_crtc_state *crtc_state)=
;
>         unsigned long (*setup_intf_mux)(struct vop2_video_port *vp, int e=
p_id, u32 polflags);
>         void (*setup_bg_dly)(struct vop2_video_port *vp);
>         void (*setup_overlay)(struct vop2_video_port *vp);
> diff --git a/drivers/gpu/drm/rockchip/rockchip_vop2_reg.c b/drivers/gpu/d=
rm/rockchip/rockchip_vop2_reg.c
> index c44648e1bc0d..d17bfa54b516 100644
> --- a/drivers/gpu/drm/rockchip/rockchip_vop2_reg.c
> +++ b/drivers/gpu/drm/rockchip/rockchip_vop2_reg.c
> @@ -1564,13 +1564,13 @@ static unsigned long rk3588_calc_dclk(unsigned lo=
ng child_clk, unsigned long max
>   * DSI: mipi_pixclk <=3D dclk_out <=3D dclk_core
>   */
>  static unsigned long rk3588_calc_cru_cfg(struct vop2_video_port *vp, int=
 id,
> +                                        struct drm_crtc_state *crtc_stat=
e,
>                                          int *dclk_core_div, int *dclk_ou=
t_div,
>                                          int *if_pixclk_div, int *if_dclk=
_div)
>  {
>         struct vop2 *vop2 =3D vp->vop2;
> -       struct drm_crtc *crtc =3D &vp->crtc;
> -       struct drm_display_mode *adjusted_mode =3D &crtc->state->adjusted=
_mode;
> -       struct rockchip_crtc_state *vcstate =3D to_rockchip_crtc_state(cr=
tc->state);
> +       struct drm_display_mode *adjusted_mode =3D &crtc_state->adjusted_=
mode;
> +       struct rockchip_crtc_state *vcstate =3D to_rockchip_crtc_state(cr=
tc_state);
>         int output_mode =3D vcstate->output_mode;
>         unsigned long v_pixclk =3D adjusted_mode->crtc_clock * 1000LL; /*=
 video timing pixclk */
>         unsigned long dclk_core_rate =3D v_pixclk >> 2;
> @@ -1692,8 +1692,8 @@ static unsigned long rk3588_set_intf_mux(struct vop=
2_video_port *vp, int id, u32
>         unsigned long clock;
>         u32 die, dip, div, vp_clk_div, val;
>
> -       clock =3D rk3588_calc_cru_cfg(vp, id, &dclk_core_div, &dclk_out_d=
iv,
> -                                   &if_pixclk_div, &if_dclk_div);
> +       clock =3D rk3588_calc_cru_cfg(vp, id, vp->crtc.state, &dclk_core_=
div,
> +                                   &dclk_out_div, &if_pixclk_div, &if_dc=
lk_div);
>         if (!clock)
>                 return 0;
>
> @@ -2483,19 +2483,53 @@ static void rk3576_vop2_setup_bg_dly(struct vop2_=
video_port *vp)
>         vop2_vp_write(vp, RK3568_VP_PRE_SCAN_HTIMING, pre_scan_dly);
>  }
>
> +static unsigned long rk3568_get_dclk_rate(struct vop2_video_port *vp, in=
t ep_id,
> +                                         struct drm_crtc_state *crtc_sta=
te)
> +{
> +       return crtc_state->adjusted_mode.crtc_clock * 1000LL;
> +}
> +
> +static unsigned long rk3576_get_dclk_rate(struct vop2_video_port *vp, in=
t ep_id,
> +                                         struct drm_crtc_state *crtc_sta=
te)
> +{
> +       struct drm_display_mode *adjusted_mode =3D &crtc_state->adjusted_=
mode;
> +       struct rockchip_crtc_state *vcstate =3D to_rockchip_crtc_state(cr=
tc_state);
> +       int dclk_div;
> +
> +       if (vcstate->output_mode =3D=3D ROCKCHIP_OUT_MODE_YUV420 ||
> +           adjusted_mode->crtc_clock > 600000)
> +               dclk_div =3D 2;
> +       else
> +               dclk_div =3D 1;

This looks like a behavior change on RK3576 - should it be a separate
patch, so that this one can stay as a pure refactor?

> +       return adjusted_mode->crtc_clock / dclk_div * 1000LL;
> +}
> +
> +static unsigned long rk3588_get_dclk_rate(struct vop2_video_port *vp, in=
t ep_id,
> +                                         struct drm_crtc_state *crtc_sta=
te)
> +{
> +       int dclk_core_div, dclk_out_div, if_pixclk_div, if_dclk_div;
> +
> +       return rk3588_calc_cru_cfg(vp, ep_id, crtc_state, &dclk_core_div,
> +                                  &dclk_out_div, &if_pixclk_div, &if_dcl=
k_div);
> +}
> +

Best regards,
Alexey
