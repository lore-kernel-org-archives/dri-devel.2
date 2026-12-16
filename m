Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E07AE606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:25:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=D2WXfn42
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 46E13112521;
	Wed, 16 Dec 2026 08:25:01 +0000 (UTC)
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com
 [209.85.208.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 102FB112521
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:24:55 +0000 (UTC)
Received: by mail-ed1-f46.google.com with SMTP id
 4fb4d7f45d1cf-6c7f70dd51aso2400112a12.3
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 00:24:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797409493; cv=none;
 d=google.com; s=arc-20260327;
 b=jCwAUlcwJOu1QmW0k2vlxjZu6Qd9faDTJfNCcl9mIdzXukE1KB3k1YOzpIaC7L8we0
 TL3lLUgD7jY5s3gs/JXw2aV8ydcDVPVNjqPlAy8fvl7Csgne99qwMmRgNTvcV3NSIz2S
 Ne4SHrRBVEfJiuR3qtqNMjA9lTZAiZb8E9Vo/PN9NRdn4j2bbhAbwXF4USmNLepDoqA2
 kcYJA5c7P8O+8QZ2EYKE3ZpsnXUWjhLFok2uD6ONJlkjMVaH0reHAcTStd/p6eJS4Fqn
 yQ51Rs7dPGbIMaJyhWFowP5ZLw0XhadW2KiSN4dmI6KBlp2TSHYCRgQNJzTFAXagT8Mt
 s1Ow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=7qJCJItioa1Knu7qDfBcBrdgsY3uvYQOEOy6gSkN9uw=;
 fh=wem2b9Gm0hsyYScGO3TtTeiKXVAQOogDcWn/7BH5vmw=;
 b=E4x5PrHyO5LYHs7lCJ40IqRUqEgjk/yop0cji2N0kddA7gPIUdKjasAsRG7tfSBAGB
 mzzQrtXwRNnu1K/XhwSeT0KM9cZAyolmOjsjQIUcyTKAc/zynCv1+CfIIUKL4bbNVXgX
 TGsKteWp5g1R0oo2KMXhvtz2ndSwXzhZEvGyVik12M8zJmFc6hhegLkpJZ01LZM3l/Mk
 BDLopEvRkpyPjFzRiMDGP86tCv+lJjJaYiE5j72i7zKP37unmwWJ059FHddk3ry2MQk+
 yl539Wwx6OpKN2UvBmL/9qc52flb0gdX4V4y0bSmCIVehvTjZUCUTBnyhR0M6wrlLanH
 /n5g==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=flipper.net; s=google; t=1797409493; x=1798014293; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=7qJCJItioa1Knu7qDfBcBrdgsY3uvYQOEOy6gSkN9uw=;
 b=D2WXfn42c0jxZHD6m4MbB5NHLC8vAXr31kMxJSQLXlHlkFsNqhrUHSOMKDWvATj5C/
 kDaOC4s7nnoFnkOFJhH2f2HDK6MM6bvW7ocpy2B+7xxJjvP0pCXFcvPL83Xc3platrAZ
 Xt9YYEq7JrqoxnQVmvLFdlmqthTWA3fTjkEwSMa4CVU1idMQkSmXIRkmz9hvs5T2u5uu
 MhzMFyDSIPNiz4fK1EqApdYE0Sw2msJUVX6+mgizKWEhBpfIQUTpeayxAo7tjCmLDb0v
 zEAmZXAy15W05ovqpk5Yavj575axb04e89C6RGv7HxDhP3hEZS2WllHLphpCfVc6PdtS
 HsuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797409493; x=1798014293;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7qJCJItioa1Knu7qDfBcBrdgsY3uvYQOEOy6gSkN9uw=;
 b=BqskTd0xnUTVYYXR7CNvh3VGxHTBvyILxWXHpsazKsmgMsr2Tvmu3mXDC9om0amn/f
 r2+nCVZj4/yyTGHtoRRtpgHxgHL+SbVjHGNR5i/1zpitDNmVh2aMedBEiXstCh6UJMJp
 IltqJVMNQVy2Kp02TB+oKxvDLpZcqZHN/PqOqwkjlnUfWMRDSS2k3nJzJwUz3J1+DEQZ
 lyQG5dLH+7MFHH7GJdtvXATQi+3U/QPNstOLikDKeqobHROEaEfznVMMl+tNJs/bb6uO
 0FtKv0fTi8kXQw1YiH4aheXheo/f6LxSbcdY27MbEqvmYmkshxFMIsboGwZD0TSmJFnJ
 gegQ==
X-Forwarded-Encrypted: i=1;
 AL+hErELFWy7t1dqYaJ/HEWPJ+pmQTlUIONenh2GEqKgwb3Vv6XBebcBOOJFTnYOAbZEQxc1cmEiIhbLxAk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFanVDxxOuHmOCQJUXnkFA3XUSixWWvNHmlMrGD3cV5bKSnIIck
 9NpJvcnHy/g3Mhfa8Yhq207JaqXnpVaujxOVKurwpfLjLryh7NCY8tczG5g01UhkQI63fRev7mE
 E299vIFvXN40dSwzsRi56wYwNjNwuz1JXIT+w/etjPg==
X-Gm-Gg: AZFdTZdacDCdkLJte4tT3YE924kc+WT8Qro6sym6goJsV1hxhhbGdy26QsaoBwaMAhy
 ETPSPcT7LHzGh/JkyQrD57gxbknjoaXzh259Z6HwfHjZFvmu9NqAWE9KGyJSX+iDlioy24Vw//H
 x0LOiqbuaqHtZV1hWsbwRV7Q3QkML1SC21IhejTq/M1BBkhp6rNx2gZ4nL9UzZcsD2oSHJxwRQr
 KeoRqI7viME0mMTIU9tjG9NSOR16KkB0gctQFqbsnb49TGXhdQqunnWLHb6ZuEHxSZf0NZzApsS
 4fNd4ePI1oGyTDqGQ1+UeRzqZ1k3ZHhxb+p30VJiNT49ZFWmypci5sQzvdYvG3LGypHWUO1xFjt
 xmSwlXbgoQTPcl/oFzaYoiKRlMhNLhniSQ0z3hzUQ8QcHeOJUoELc6726ILtuThlGzjhPDwEqby
 QcA0lrAcsriceLpw==
X-Received: by 2002:a17:907:3f1a:b0:c55:71c3:b7a0 with SMTP id
 a640c23a62f3a-c566e24b59cmr169895666b.6.1797409493394; Wed, 16 Dec 2026
 00:24:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215-vop2-check-dclk-v1-1-cf6c97d13d92@rock-chips.com>
In-Reply-To: <20261215-vop2-check-dclk-v1-1-cf6c97d13d92@rock-chips.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Wed, 16 Dec 2026 12:24:45 +0400
X-Gm-Features: Aa3M54rLVE78ndIVKSvXva_pfhalDGT1S_P0EQ-xbWG9L9ExO-Pu2rdgmBDl1Kg
Message-ID: <CAKTNdwFVUN7qdCGsLJwrnAwE4dZV4mwDDE+0iV2WZ=Yn9Fsg_Q@mail.gmail.com>
Subject: Re: [PATCH] drm/rockchip: vop2: Check dclk rate in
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

On Tue, Dec 15, 2026 at 3:44=E2=80=AFPM Chaoyi Chen <kernel@airkyi.com> wro=
te:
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
>  drivers/gpu/drm/rockchip/rockchip_drm_vop2.c | 29 ++++++++++++++++++++++=
++++++
>  1 file changed, 29 insertions(+)
>
> diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c b/drivers/gpu/d=
rm/rockchip/rockchip_drm_vop2.c
> index 76d151b8bc52..16c0e4ae24d1 100644
> --- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
> +++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
> @@ -2053,6 +2053,31 @@ static int vop2_crtc_atomic_check_gamma(struct vop=
2_video_port *vp,
>         return 0;
>  }
>
> +static int vop2_crtc_atomic_check_dclk(struct vop2_video_port *vp,
> +                                       struct drm_crtc *crtc,
> +                                       struct drm_atomic_commit *state,
> +                                       struct drm_crtc_state *crtc_state=
)
> +{
> +       struct rockchip_crtc_state *vcstate =3D to_rockchip_crtc_state(cr=
tc_state);
> +       unsigned long request_rate, round_rate;
> +
> +       if (crtc_state->active &&
> +           drm_atomic_crtc_needs_modeset(crtc_state) &&
> +           (vcstate->output_type =3D=3D DRM_MODE_CONNECTOR_HDMIA ||
> +            vcstate->output_type =3D=3D DRM_MODE_CONNECTOR_DisplayPort))=
 {
> +               request_rate =3D crtc_state->mode.clock;
> +               round_rate =3D clk_round_rate(vp->dclk, request_rate * 10=
00) / 1000;
> +               if (round_rate !=3D request_rate) {

This looks overly strict. I'm pretty sure the VESA spec allows for a
~0.5% tolerance around the requested rate, so this check will fail on
perfectly workable pixel clocks for weird display modes (i.e. not 594,
not 1188 but some obscure non-round rate - I've run into a lot of
those when sampling a dozen of different monitors my colleagues had
access to).

Should the check be on a range around the requested rate instead? In
my testing, up to ~0.2% deviation worked fine, but not necessarily
0.5%. This is important because we only use a table lookup for PLL
rates in Linux, lacking the automatic parameter calculation that the
vendor kernel and U-Boot use. We cannot realistically anticipate the
parameters for every single obscure dclk rate that every display
vendor decided to include in their EDID.

Best regards,
Alexey
