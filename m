Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20143606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 04:44:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=KnzJ9JLn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4E5DD10E12C;
	Sun, 20 Dec 2026 04:44:33 +0000 (UTC)
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com
 [209.85.218.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CE23710E12C
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 04:44:26 +0000 (UTC)
Received: by mail-ej1-f52.google.com with SMTP id
 a640c23a62f3a-c530a7692bcso461785066b.2
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 20:44:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797741865; cv=none;
 d=google.com; s=arc-20260327;
 b=FfKwVjZE1yNeElA3k2hWl+fX1jZKoMFLnIPcDLSIsiBK3CTBwC2CbHzSsOVDkMQlxF
 ZQ3JgUQUpeXnw30U4uxAr6Rkn6qgkymBF0TewPzQlm1+bPbVXyD+whOeSZhjOEiN4dGO
 Y20/LfV31DBqQsjr5iAEla3Y9XDapOIzSEHVI/8kHaa5KSB3O0Cu+YHqV6jOODlEkAeR
 9DVm26z8kMCRqjJr4Jr/ulTxGO4K3FSaf0W4Us/A5JpiUQBK9oOwZOqed0kC9p0FGyms
 /Q4ga5XHFaE++QV78XwPdAKyUByVdBH5TlDrQEKHJs4XBaxRAbOPmMIW+NseMtSjFjwX
 tSGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=SjkWPpOXyA8rECRbRnKWUyM7q0nnT4rwhFSWrYyItww=;
 fh=JF5qqxmPQ8YSULi8DUdyi3YAvfJ4Wpndb+R15z6Z4VU=;
 b=ZLW3qlgF/Pf73fLA6OpG/0UwmnSUReRTir7HFzr6JfAdKnjJFmCTKZm/J/c/ayswB3
 jBAkGTlCMdDmap8K2G0FYyN1Y8z/uWVDAEZGrLt17Jg6YQ9Pfaajrf4FX+xOHA47AIlb
 NFFZuUp+wiEdTOrCVhkTT3x/8NVMcJHoOOTBHtvSo4Xt1vNkpa1u3xWjEMR+i0BK/Jht
 ifsC6jOMlJsMbmvUvszuWqJ7VYSx9iA75xJ3/fDdwLcKku3bEoq5baoCh2Bf6HTNFQyA
 vmEjAyXUmnRCYDsfcxnRquNKMZWq7FVNJzENPt0aYSVOV9Fd03erIhWNVY/iRhmaftIF
 G92w==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=flipper.net; s=google; t=1797741865; x=1798346665; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=SjkWPpOXyA8rECRbRnKWUyM7q0nnT4rwhFSWrYyItww=;
 b=KnzJ9JLncKsHGg8LEcQvTdaGYy6Ur+Ny3oyTDMhZ6JdGnSSVMIalDbR/5M+G2FBJBt
 IR0d9zdJ1wq/vID9lnU9YuGJl7O8+cpqXhDCvRkxiDLvmk3dL50rDQ7zmkFXftYsAqn8
 git+7//kFljCmQY/dk4pkigUZbN0CUFF9XssuoRYAAXB7j0fqcwTpnbVK8/o1umMLCaJ
 dSZPNpuGktXynQYN2txFW5lXp1XKjM/wwI9iKWxO/zpU19LyPm2QctixFPStHtxXRIIq
 ZdrYf7XiEL99ky1h5Atn3ktg5hmGXYNI6+Goi54Kq/C73qo+Vn4Lrck3Ped2t3/mjoVI
 XPgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797741865; x=1798346665;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=SjkWPpOXyA8rECRbRnKWUyM7q0nnT4rwhFSWrYyItww=;
 b=DNiMRfwSt2sQR4YJuJ7pFLKvxcCWdi0Ywg93VopXGkmM5ggmdSQioLuhP6rlbjiDJf
 3LB6hp1sQxl6oeUc01+eENYNQIo8I/hDpayouYxXBD7JEeMfukqOqd2mhgTY4RJw6Ebl
 RQo91ZVjoXSvM+VdT4OkrI2d2CGV+Ub0kQjzVTOh00TnKPZe0wrXUpJmXBhMXAwy/RLZ
 bzfwn6lKXvf7j5ckMTWEbBcw7pcf2Z29MaKtZjvLSqPFfZFv0BL+k4DCkl18cmCK1GnA
 WK0RPILiohUQ+ZryWry9C//xNyhLlbOYEkyfso6517Gwza5k1moAD0NuB/QGy0nz8O8q
 jm8g==
X-Forwarded-Encrypted: i=1;
 AL+hErEZZeB/McmknpFl7e3MpC5yuXac66GOu0WVf2itwQEljBBfeogPgL23VeaFec0pAIAYQM0DSNC76ZE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGjXT7f348hjZHhd08y+3yFeVQhHhwUs+7EwODJDP1Ta7SUtinG
 JYC0UfbeUf6wor7Xsth8SoSaTwxAM7XZnWETysGzRhS7LZxhtiWkv43V3xfT0TSrbnyGFqIPZaG
 0b52Awb3R7TB8gxhvaCmSylGoyaJ++3pWvAYkQWLvfQ==
X-Gm-Gg: AZFdTZdIzBswg1Ad4XfjGk1OCrunr6vOR9SPs+rcrbev+5ugdZ8hUwoM7rGP7igJe3C
 mx8hqghgwvewLo968Onj1yWh2wChCEseBWhsgK3fvvYIQXfHW0y5L5TwAhpHBR+Kb6UGgEc08UO
 rud+onNGVig+nW51pvnE0JwAd6qPjO1RTE5EvbWhq7RMZF2Tn/l2zM3UX5T959mTSN6rgrXk8Dq
 ekDY/gIixAsYbPbB88Q8B9vpf0nmYe2Mqf9XqUg9jWliXAwm7bR7buxjd02uLjgTg4DzpUSvCp0
 zzZCecuaAjBFxsVNCxRp/cajXmRsWbUZtqKyAKPrcGZgQ5OFBNww2aVtmQUvGTtBFPOYPrJcdPu
 Sjh1kFAH6540U6HrE3N/ukjcNYHaJTLhpc2+2rZECiqoLyKWAShIXD9h7qdTKZXNl3iys0WDTMg
 XBk05OnnNYdXfs
X-Received: by 2002:a17:907:e8e:b0:c56:61d6:f8ab with SMTP id
 a640c23a62f3a-c599c725361mr177332166b.43.1797741865101; Sat, 19 Dec 2026
 20:44:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261219-vop2-check-dclk-v2-0-9b60655e3cd6@rock-chips.com>
 <20261219-vop2-check-dclk-v2-3-9b60655e3cd6@rock-chips.com>
In-Reply-To: <20261219-vop2-check-dclk-v2-3-9b60655e3cd6@rock-chips.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Sun, 20 Dec 2026 08:44:13 +0400
X-Gm-Features: Aa3M54rinowF4g49XruMOBJ6P-cRWqhdqrp2Od4U56JbnsBgICNi2WmSxJyNheY
Message-ID: <CAKTNdwFENnVV7BH7Dsnz+s3GSq-OSgXTU-_11x9pHdYY+9pJRQ@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] drm/rockchip: vop2: Check dclk rate in
 vop2_crtc_atomic_check()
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

On Sat, Dec 19, 2026 at 11:34=E2=80=AFAM Chaoyi Chen <kernel@airkyi.com> wr=
ote:
>
> From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
>
> HDMI and DP generally require an accurate pixel clock, otherwise it
> may cause display glitches.
>
> Let's check it in vop2_crtc_atomic_check().
>
> Signed-off-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
> ---
> Changes in v2:
> - Relax the frequency tolerance to 0.5%(Alexey).
> - Try to get real frequency of dclk(sashiko).
> - Use drm_dbg() instead of drm_warn()(sashiko).
> ---
>  drivers/gpu/drm/rockchip/rockchip_drm_vop2.c | 59 ++++++++++++++++++++++=
++++++
>  1 file changed, 59 insertions(+)
>
> diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c b/drivers/gpu/d=
rm/rockchip/rockchip_drm_vop2.c
> index c7e68981707d..75389b190af5 100644
> --- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
> +++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
> @@ -2065,6 +2065,61 @@ static int vop2_crtc_atomic_check_gamma(struct vop=
2_video_port *vp,
>         return 0;
>  }
>
> +static int vop2_crtc_atomic_check_dclk(struct vop2_video_port *vp,
> +                                      struct drm_crtc *crtc,
> +                                      struct drm_atomic_commit *state,
> +                                      struct drm_crtc_state *crtc_state)
> +{
> +       struct vop2 *vop2 =3D vp->vop2;
> +       struct rockchip_crtc_state *vcstate =3D to_rockchip_crtc_state(cr=
tc_state);
> +       struct drm_encoder *encoder;
> +       long request_rate =3D 0, round_rate;
> +
> +       if (!crtc_state->enable || !drm_atomic_crtc_needs_modeset(crtc_st=
ate))
> +               return 0;
> +
> +       if (vcstate->output_type !=3D DRM_MODE_CONNECTOR_HDMIA &&
> +           vcstate->output_type !=3D DRM_MODE_CONNECTOR_DisplayPort)
> +               return 0;

Does the same logic apply to eDP, too, especially given that it can
drive a regular DP connector via an onboard adapter, as I believe some
Cherry carrier board does?

> +       /*
> +        * When the HDMI PLL is available, we assumed that any frequencie=
s can be obtained.
> +        * Otherwise, use the system CRU and check if the frequency is av=
ailable.
> +        */
> +       if (vop2->pll_hdmiphy0 || vop2->pll_hdmiphy1) {

Can we also check the link type, so that the logic doesn't break once
FRL is introduced, which uses the PHY PLL for the link clock instead
of the pixel clock?

> +               struct clk *pll_hdmiphy;
> +
> +               pll_hdmiphy =3D vop2_hdmi_phy_get_parent(vop2, crtc, stat=
e, crtc_state);
> +               if (pll_hdmiphy)
> +                       return 0;
> +       }
> +
> +       drm_for_each_encoder_mask(encoder, crtc->dev, crtc_state->encoder=
_mask) {
> +               struct rockchip_encoder *rkencoder =3D to_rockchip_encode=
r(encoder);
> +
> +               request_rate =3D vop2->ops->get_dclk_rate(vp, rkencoder->=
crtc_endpoint_id,
> +                                                       crtc_state);
> +       }
> +
> +       if (crtc_state->adjusted_mode.flags & DRM_MODE_FLAG_DBLCLK)
> +               request_rate *=3D 2;
> +
> +       if (!request_rate)
> +               return -EINVAL;
> +
> +       round_rate =3D clk_round_rate(vp->dclk, request_rate);
> +       if (round_rate < 0)
> +               return -EINVAL;
> +       if (abs(round_rate - request_rate) > request_rate / 200) {

Can this truncating division misfire for any non-round rates? It's
perhaps unlikely, but swapping the expression around to make the 200 a
multiplier instead of a divisor might be good regardless, given that
this only runs on AArch64 and thus won't overflow the long type.

Best regards,
Alexey
