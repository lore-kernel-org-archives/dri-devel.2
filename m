Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 148DB606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 07:41:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RDx04/7l
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 67F4C10E327;
	Sat, 12 Dec 2026 07:41:03 +0000 (UTC)
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com
 [209.85.208.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C82D010E24D
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 07:40:56 +0000 (UTC)
Received: by mail-ed1-f48.google.com with SMTP id
 4fb4d7f45d1cf-6bb06dc1fffso1866357a12.3
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 23:40:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797061255; cv=none;
 d=google.com; s=arc-20260327;
 b=Ln6tVLpWijI8zDhvo84oaAk5jocOGO6tSx1mWoh0/0n+G8Q+8dSGwZDLCSlTc7Jct8
 LxY/XENazs+uMstNgpDoP6l++ZH60DhRmpoDoM+hkemc0sLMOfJp3nCHVH5BJVr/o1Dy
 WY4q6/GjXpS82oSqaVBJfkgqw34mTne2vsGC1yzgz6ScHXWtcw/p2U4uaD2Jb5pESioo
 ayVHv/CiWYWaXsm4ARekGEU44sf7VJc0odSiB1QsRhoHNMvx8juB/MPeDI0N3qTZHKKQ
 dvWSSpboRfXOQLBdXnMV4r3vMPeuDeR0pdrXVuT+YXrdc+CWp+/arNXP09UY9Ww+mQ7p
 AtJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=F8/bX3cupbrq8wvrRbiKISbCwLuzcIcjfYQ0szwvLqc=;
 fh=CDmullmFRQGnBa60vKHlO3a5t21qrKQ/TD6FPoCncoE=;
 b=fCkLbu/WbdbDs+wW44I2Ooi7AKuCu2LjYfTo4tiTwEeCTsIxFuKGJSuV2pimT82a7D
 D+KsF+QXC/k2VUquYIjOlrkpQfR5XwORfnRegy8/iWxELvYiWZzdSshiR4wyrH3rXwj6
 ZcysTivDjup71a212r9zwUVZahnt46FOvP0pDA2rxFIyjWOwo2SZOu6hkgNcUf0Ne3mb
 6h7GVFRMuqGVm36AdCLAfA2SVFNTJx4YYrioF30ZF8ZkLfAMaDt5Jue/n/DgvSfhbcVm
 Vpn/DkznQ3jUGx8Q1al1CVqwDZKTx82w0XT+MLwPfSf1vmsFclLYzRd31+THQLXpuHXi
 3Prw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797061255; x=1797666055; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=F8/bX3cupbrq8wvrRbiKISbCwLuzcIcjfYQ0szwvLqc=;
 b=RDx04/7lXPXFqmwCi+wTssrvaQbZ473Z3mcSrKGGYKmAF/mVwzy/D3N/fDrcv7VN5w
 IedBG4bOd6qWbrFQn2jQ5mmtYHgVv2jbRyuNjY7jBVB+8K8KK+GCPToyMlybe0JJA2uT
 Kr599SrlJhNgU3syBNXguXUcXFiZ15FzYQxz+ZwjhdB0N3PJFB2HVmlpO1mUUBoCcTu4
 cIOzblaCLBaK0JYTPY7bGGkXNPslqp0p9Bh28WJu3ObNY2Os2F0PU1FcB9N5s7zZfUIu
 6b6jUTZAOCuTUdoXxl6iOmqt7v/fr1ob0Yli6kT2VSqMGRoDdaO8W9p0tD6synKSGV1Y
 PD+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797061255; x=1797666055;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=F8/bX3cupbrq8wvrRbiKISbCwLuzcIcjfYQ0szwvLqc=;
 b=AbORIaiEWPqfD6QpCGMbuuyEkHvwTbR4H1CEPTwj+X6gZR3gCsUh8CGV4ldZ6EqcvX
 hoO5FcPTYQIy7KxHqS2FDFDK/YIitQz9Cu7rdJv9Q/CW0QZI37Dz9vRZej82wXxQI2fS
 RrScV+UY9yM1T1l4xi6l5Yhwo4lxzbzQGYpty3QeDAxqgezX3qLGLRrLt6f3l2JndG/V
 sUBeT7sjPMobrd29hSfMPzi//vilkftAIdam48cD2AKYIdFaFHsr30phDxI6y+8p5kE8
 74fnrwwVAe4WqV73RcmFcSuwHXep/e8oOIiwvMqH1iHIQZzZL+WNvbDqRjiYQiYrDIyH
 Hp4Q==
X-Gm-Message-State: AB4q+uFTDg6SHb8QRL2iIuNIfnI2RYs64YsmTMqpRtKG4hRqTss6WfY3
 c/dEF65KbqVCG/H73HJEzyVs02F937+yGseYifnFzQ4S0HgxQ8sbrp9tdmh8CIYTmypnnFO9MSo
 JyZyMZdulX5ezalgL+uohfoA28wgIbQg=
X-Gm-Gg: AZFdTZfpGz6aG40+UuDzAbGVOx1aX/B4VHc2fz1o4YvMld91HpmB9uww6p/eBo9iBFU
 hAUcYvCBeST5Iq0Qj5kC60n5ts08oydj4RmnIKTg6PTkqAI/S1ALe02rk314dtmSWVoLmBhup3X
 cO23LcMP+ZPlAJCroDeloyyfDHjo/6XScyseJzPulwcTM6O9Z5y+4nmnIhgTXhmcVRZXlh+trpO
 UNwou+FuD3S19qyguiKKo52I2fmwD07ZBCIjDvzFfFGK74ZXiNhp9UHyFt+RHPi2gBCdXDNTokh
 lZDOO4iO0BeiAbxw+Rcj058lFkhcu94HES+CPWChVAooYfKawDzk07k5wof4J3bHTcMhicFPvP+
 HwmARsZSnjvfvN0PaPewy0vuYxokRnDwkT1VZcG4x4MSRhI8Hu7UwLedJhTca2wEnSyZgwKQsu4
 q7CdRIUYvqxTle
X-Received: by 2002:a05:6402:3550:b0:6b8:7775:515b with SMTP id
 4fb4d7f45d1cf-6c36bcbd092mr397511a12.8.1797061255037; Fri, 11 Dec 2026
 23:40:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CGME20261119223849eucas1p1ead1f9ecc9bab76245a4cb6cb91d8e00@eucas1p1.samsung.com>
 <20261119223843.3694307-1-m.szyprowski@samsung.com>
In-Reply-To: <20261119223843.3694307-1-m.szyprowski@samsung.com>
From: Inki Dae <daeinki@gmail.com>
Date: Sat, 12 Dec 2026 16:40:18 +0900
X-Gm-Features: Aa3M54psQuhXi1qnwZhw5pq2V-Xwo6DLmyISV6baOZfi-_UOW3rSNMZxGVuI4Fc
Message-ID: <CAAQKjZPTf9CZB-z3E=7rg4fRGijGARNbBA4LWHEY25jwab63zA@mail.gmail.com>
Subject: Re: [PATCH] drm/exynos: dp: Enable pipe clock from encoder
 enable/disable callbacks
To: Marek Szyprowski <m.szyprowski@samsung.com>
Cc: dri-devel@lists.freedesktop.org, linux-samsung-soc@vger.kernel.org, 
 Jingoo Han <jingoohan1@gmail.com>, Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Marek,

I've merged this patch into a temporary branch[1]. Since my previous
pull request is still pending, this patch will be included in next
Wednesday's pull request.

[1] https://git.kernel.org/pub/scm/linux/kernel/git/daeinki/drm-exynos.git/=
log/?h=3Dexynos-drm-fixes-next

Thanks,
Inki Dae

2026=EB=85=84 11=EC=9B=94 20=EC=9D=BC (=EA=B8=88) =EC=98=A4=EC=A0=84 7:39, =
Marek Szyprowski <m.szyprowski@samsung.com>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=
=84=B1:
>
> The FIMD -> DP video (pipe) clock is switched from the analogix_dp
> runtime PM callbacks through plat_data->power_on()/power_off(). This
> only works if the DP device runtime suspends while the encoder is still
> attached to the CRTC, i.e. synchronously from the bridge disable path,
> and runtime resumes from the bridge enable path. Otherwise power_off()
> bails out with -EPERM because encoder->crtc is already NULL, the FIMD
> driver keeps its cached dp_clk_enabled state set, and after FIMD loses
> power during system suspend the clock is never enabled again. Enabling
> the bridge on resume then fails on Exynos5250 Snow:
>
>   exynos-dp 145b0000.dp-controller: Timeout of slave video streamclk ok
>   exynos-dp 145b0000.dp-controller: unable to config video
>   [drm:analogix_dp_bridge_atomic_enable [analogix_dp]] *ERROR* dp commit =
error, ret =3D -110
>   exynos-dp 145b0000.dp-controller: failed to set bridge, retry: 0
>   ...
>   exynos-dp 145b0000.dp-controller: too many times retry set bridge, give=
 it up
>
> This happens whenever the DP device stays runtime active across the
> display disable, for example when runtime PM is blocked by writing "on"
> to its power/control sysfs attribute. Since commit f2b556e3dad6 ("PM:
> runtime: Update last_busy before calling rpm_suspend() in rpm_idle()")
> it also happens by default, because pm_runtime_put_sync() in the bridge
> disable path now only schedules an autosuspend after the 100ms delay and
> the device is runtime suspended only later by
> pm_runtime_force_suspend().
>
> Tie the pipe clock to the display state instead of the DP device power
> state: enable it from the encoder .enable callback and disable it from
> the encoder .disable callback. The atomic helpers call them after the
> CRTC is enabled and before the bridge enable, and after the bridge
> disable and before the CRTC disable, so the FIMD is active, the clock
> is running when the analogix DP configures the video input, and
> encoder->crtc is valid in both cases. This also matches the other Exynos
> DRM drivers, which switch the pipe clock from their enable/disable
> callbacks.
>
> Fixes: 3424e3a4f844 ("drm: bridge: analogix/dp: split exynos dp driver to=
 bridge directory")
> Fixes: 73f613908eb1 ("drm/bridge: analogix_dp: move platform and PHY powe=
r handling into runtime PM")
> Closes: https://lore.kernel.org/all/av9AkwQDhB7O4wgl@google.com/
> Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
> ---
> This patch has been developed with LLM assistance and have been tested
> on the real Exynos5250-based Snow Chromebook device.
>
> Best regards
> Marek Szyprowski, PhD
> Samsung R&D Institute Poland
> ---
>  drivers/gpu/drm/exynos/exynos_dp.c | 41 +++++++-----------------------
>  1 file changed, 9 insertions(+), 32 deletions(-)
>
> diff --git a/drivers/gpu/drm/exynos/exynos_dp.c b/drivers/gpu/drm/exynos/=
exynos_dp.c
> index 4db7400c8a23..8beae1132dfa 100644
> --- a/drivers/gpu/drm/exynos/exynos_dp.c
> +++ b/drivers/gpu/drm/exynos/exynos_dp.c
> @@ -32,8 +32,6 @@
>
>  #include "exynos_drm_crtc.h"
>
> -#define to_dp(nm)      container_of(nm, struct exynos_dp_device, nm)
> -
>  struct exynos_dp_device {
>         struct drm_encoder         encoder;
>         struct drm_device          *drm_dev;
> @@ -43,39 +41,20 @@ struct exynos_dp_device {
>         struct analogix_dp_plat_data plat_data;
>  };
>
> -static int exynos_dp_crtc_clock_enable(struct analogix_dp_plat_data *pla=
t_data,
> -                               bool enable)
> -{
> -       struct exynos_dp_device *dp =3D to_dp(plat_data);
> -       struct drm_encoder *encoder =3D &dp->encoder;
> -
> -       if (!encoder->crtc)
> -               return -EPERM;
> -
> -       exynos_drm_pipe_clk_enable(to_exynos_crtc(encoder->crtc), enable)=
;
> -
> -       return 0;
> -}
> -
> -static int exynos_dp_poweron(struct analogix_dp_plat_data *plat_data)
> -{
> -       return exynos_dp_crtc_clock_enable(plat_data, true);
> -}
> -
> -static int exynos_dp_poweroff(struct analogix_dp_plat_data *plat_data)
> -{
> -       return exynos_dp_crtc_clock_enable(plat_data, false);
> -}
> -
>  static void exynos_dp_mode_set(struct drm_encoder *encoder,
>                                struct drm_display_mode *mode,
>                                struct drm_display_mode *adjusted_mode)
>  {
>  }
>
> -static void exynos_dp_nop(struct drm_encoder *encoder)
> +static void exynos_dp_enable(struct drm_encoder *encoder)
> +{
> +       exynos_drm_pipe_clk_enable(to_exynos_crtc(encoder->crtc), true);
> +}
> +
> +static void exynos_dp_disable(struct drm_encoder *encoder)
>  {
> -       /* do nothing */
> +       exynos_drm_pipe_clk_enable(to_exynos_crtc(encoder->crtc), false);
>  }
>
>  static const struct drm_encoder_funcs exynos_dp_encoder_funcs =3D {
> @@ -84,8 +63,8 @@ static const struct drm_encoder_funcs exynos_dp_encoder=
_funcs =3D {
>
>  static const struct drm_encoder_helper_funcs exynos_dp_encoder_helper_fu=
ncs =3D {
>         .mode_set =3D exynos_dp_mode_set,
> -       .enable =3D exynos_dp_nop,
> -       .disable =3D exynos_dp_nop,
> +       .enable =3D exynos_dp_enable,
> +       .disable =3D exynos_dp_disable,
>  };
>
>  static int exynos_dp_bind(struct device *dev, struct device *master, voi=
d *data)
> @@ -170,8 +149,6 @@ static int exynos_dp_probe(struct platform_device *pd=
ev)
>
>         /* The remote port can be either a panel or a bridge */
>         dp->plat_data.dev_type =3D EXYNOS_DP;
> -       dp->plat_data.power_on =3D exynos_dp_poweron;
> -       dp->plat_data.power_off =3D exynos_dp_poweroff;
>         dp->plat_data.ops =3D &exynos_dp_ops;
>
>         dp->adp =3D analogix_dp_probe(dev, &dp->plat_data);
> --
> 2.43.0
>
>
