Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31712606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 17:09:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lGXiG+uV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8D40210EE3A;
	Fri, 11 Dec 2026 17:09:07 +0000 (UTC)
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com
 [209.85.128.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 06BB210EE3A
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 17:09:01 +0000 (UTC)
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bb666304fdso8089315e9.0
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 09:09:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797008939; x=1797613739; darn=lists.freedesktop.org;
 h=content-type:content-transfer-encoding:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=vGm2Wjzrz/K/UvA0W+rfpGQLeuut4kdCDuYAHdJ315g=;
 b=lGXiG+uV1QX2p83mo04COS7ppI7/BSFCxL1aS7l7vCm8QYteoAEDd6zw+FD65oqi3t
 09RRIrCzgJ1e5yYNRKzzimDBFWlPyE2kc24gO2viMiSVm43Zi8g2F9v3TBUVeSc+mqd9
 Njp5nceu5bmPRX8LJsonTjbv3qrpVbTLzDIoXXYDJQjEyfHOtm9NOGYoHdHh+1aJIDnY
 wyzEYBnXfj2i8EqMd487NCQxFXgEvNJwYhpEzh737mHQcqX2QQWtnEqYd85ixTSTFyrD
 GqrnEeibPzotUQmEe4tYoSW7mEa2+Cfjwi4QNS7KM3STC/tkoo6ftYPvNHfHQdf2J1td
 nY/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797008939; x=1797613739;
 h=content-type:content-transfer-encoding:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vGm2Wjzrz/K/UvA0W+rfpGQLeuut4kdCDuYAHdJ315g=;
 b=LUjmqq8/JC88n2ybOp/9YSsCpnvXTP7YRmAIcWG++crA1Pq3KyBggt0XYLoGjYEIHw
 f//ajkp5E1HAmcCXzzRS4fHeDf1kWa2iOvFI167VzuvMBanZJzw7MFVysmSUfq+0wEa+
 LVcpLNX3bAG02kQ8mDqXhGLm6XSlEl4LDyUeSWOBb6r/GAIFfeS34Jwdu7HRWjJtb29g
 D2pVrct0dfTksnML2XypFJ8GLLV2KdGLVyatNmgP0EEJQcY0P21UsGkoWQaqAsm6XbTr
 AIHjbU+Hzjxim9uu3VCfD+ao9jsXOimVnxhZSBN4uZtH5EbOlPeB+rBvx/ewd2oyI28J
 +o7Q==
X-Forwarded-Encrypted: i=1;
 AL+hErGe/c/LOEbe+k8Oz9/LNYpnVylPTWEZSF4wtrdRBEIPcCPQOLyn6rpMP9/Q2/h2HhmdtaWUZhN74vc=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+eU8U9yXKj2G1IIKElR5BTQfh8lVJ5XlE4v0sXvIEdqyu848We
 lh0BfgO2nG3AeBd8yW4vlJhhdByhu1U2qaY7GaDw6ZskfR10tKj7chOy
X-Gm-Gg: AZFdTZcGDcV9eJRgQc23ZYIGcPznpeZ/jeems+hLbXgZy2aMG4aItQwG5CJ1DHBSiy0
 kPVbOBTgveKBWYtO4BE3rQCKi8MsinDzmUanCPpXyJD8FTaUyy/y4izDXp11a7NnL3r1/yFT8Xk
 MQBznMET/Yc+hYfyyEsCGNkd5iB0HZHy3zlSd5Vt8NYAgm/nhXNW7Q6JY9yLeS07wmhn6LXJ0TZ
 rjJlRsWIbJVQQBh4SuT1UEFvxhnQfmIV60ve5FsAkoob14qvHaNLTSFiaepoCM4RQJ8H2a/7cT4
 TboKCPqCUa1gl42IxpEbTvR31iTDqhwEPsRqlIVph2O9r5xP7KVa79WCUK0VGX7Ro1ppxif/IN1
 V7VspHRw2grprKokAzqb2DhmlsHiqKqQIDZYSacZmBnkJGEZbDppa833BeNSJ0eT2t2lCjvDim+
 +5WKtEk2Z9mzyZXtyzjed93M2qBFbaB2xqDmcwwKHpZzCk0QPKzOGHwgJ27WOts5eRHPfeT6rg/
 WWSB1L8jOA4r1uI+xmzUXuhUB6g2pL2w1W9ErL1R8OY1P1zpGLZoJXUiB7A/ZzUSrnjwZGxHFxq
 jmH31+EQBFhUj0217NGM9gK2bjOzWoI0muZDmdpn3XhPys6t8YfZgBK3L2UW6Ib6claeQZxcAMe
 CrW4E6RqeMj+F5zoSAPZGbgqloEhMgru24XPw16TFF4PvQxNtPsmoTvgvFTF12lwYIzhQvM43dI
 OlupJ4/aG5nG1ZDYJXZiq82IREf0lBCTnJDLkTKQJBvUq0NuTBOT5p2OyAOSeEgM2yL83dtf6mQ
 NVZe5DnyEYH6GSPkXCmT4oupZHDUXUt7LI9L0Sbu5y5zg9db6Vvnq1I6UHxg8gqPA==
X-Received: by 2002:a05:600c:a4a:b0:4bc:78e:3a81 with SMTP id
 5b1f17b1804b1-4bc318b3bd6mr1377025e9.3.1797008939174; 
 Fri, 11 Dec 2026 09:08:59 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net.
 [213.161.4.90]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc29f65e3bsm61076475e9.0.2026.12.11.09.08.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 09:08:58 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>, linux-sunxi@lists.linux.dev
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Simona Vetter <simona@ffwll.ch>, Samuel Holland <samuel@sholland.org>,
 dri-devel@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org,
 Yang Siyuan <hsyysy@163.com>
Subject: Re: [PATCH RESEND v2 2/2] drm/sun4i: backend: report coverage
 blending for alpha-capable planes
Date: Fri, 11 Dec 2026 18:08:57 +0100
Message-ID: <6_kpeE71Q5WpEQ7eDUkLTQ@gmail.com>
In-Reply-To: <20261210132216.1032735-3-hsyysy@163.com>
References: <20261210132216.1032735-1-hsyysy@163.com>
 <20261210132216.1032735-3-hsyysy@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dne =C4=8Detrtek, 10. december 2026 ob 14:22:16 Srednjeevropski standardni =
=C4=8Das je Yang Siyuan napisal(a):
> The DE1 backend planes expose ARGB8888, ARGB4444 and ARGB1555, but the
> driver does not create a blend mode property for them, so the new
> validate_blend_mode_for_alpha_formats() also warns on A10, A20, A31 and
> A33:
>=20
>   sun4i-drm display-engine: [drm] [PLANE:31:plane-0] pixel format with
>   alpha exposed but blend mode not setup. Please fix.
>=20
> The backend blends a layer onto the pipe below with the layer's own alpha
> channel and has no premultiply control, which is the DRM "coverage"
> equation.  Advertise DRM_MODE_BLEND_COVERAGE for these planes as well.
>=20
> Signed-off-by: Yang Siyuan <hsyysy@163.com>

Acked-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
>  drivers/gpu/drm/sun4i/sun4i_layer.c | 7 +++++++
>  1 file changed, 7 insertions(+)
>=20
> diff --git a/drivers/gpu/drm/sun4i/sun4i_layer.c b/drivers/gpu/drm/sun4i/=
sun4i_layer.c
> index d65587d..0e6e0d1 100644
> --- a/drivers/gpu/drm/sun4i/sun4i_layer.c
> +++ b/drivers/gpu/drm/sun4i/sun4i_layer.c
> @@ -228,6 +228,13 @@ static struct sun4i_layer *sun4i_layer_init_one(stru=
ct drm_device *drm,
>  	drm_plane_create_zpos_property(&layer->plane, layer->id,
>  				       0, SUN4I_BACKEND_NUM_LAYERS - 1);
> =20
> +	ret =3D drm_plane_create_blend_mode_property(&layer->plane,
> +						   BIT(DRM_MODE_BLEND_COVERAGE));
> +	if (ret) {
> +		dev_err(drm->dev, "Couldn't add blend mode property\n");
> +		return ERR_PTR(ret);
> +	}
> +
>  	return layer;
>  }
> =20
>=20




