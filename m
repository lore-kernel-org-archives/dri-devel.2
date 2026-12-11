Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7D29606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 17:08:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kPjDdWOS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5015210EE36;
	Fri, 11 Dec 2026 17:08:24 +0000 (UTC)
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com
 [209.85.221.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D37F610EE3A
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 17:08:18 +0000 (UTC)
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-4aa5833c263so824869f8f.2
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 09:08:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797008897; x=1797613697; darn=lists.freedesktop.org;
 h=content-type:content-transfer-encoding:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=RlZDWnDN30PnvyGHZVM9jFt+OjryI2TAOsPETrCEnig=;
 b=kPjDdWOSj3iXCKQcxjoO0t12GRQuQOSPxi6lbqiiu897+/wo7PcKjsAO7KEUB/sKtL
 A1C5Q4my9MgkMXIFzlGHq0NCuOLcg3VzMAGr/52M5uV/y+FHCIrtHcLI9J5izy/tNE1Z
 57uGXepPBKqI83TMaUrneekeoBG3zaY11XlE0/UWqXa3nqoEI68jKjp4rsLTHkmSVr97
 QFN7tEEuGLi3JbeTvUn1rDjE5bdI0v7LDhIQMk8RvHms2H1J/V7ZjNvFb2pCzAGwTDZl
 eoJMwvFaKnCFAJry8/KTSkD0yJ3gKHsHVP38pmn3IGC8R0+oiGoVuE+MINZElVzksEmD
 1ZKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797008897; x=1797613697;
 h=content-type:content-transfer-encoding:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=RlZDWnDN30PnvyGHZVM9jFt+OjryI2TAOsPETrCEnig=;
 b=G6qM7ArcD+CizgNbdKM+nxFFR2V5G3Iz715H8rilO7KEHVc7ZXUQgg8xOjWsiTEVSD
 Ayc1UuVCXMaUwIplMkKO/ZBnMmc+5LwGfWiYz+Lv6xZfZk2lCOM9WP4STP2OvTGlH50+
 A/edlIMOzOdQgC+c4csA810dq3sQ5Q3Tm6wADDbnxjQ1vWKw0kO/A8yO04cVEZSLlomr
 V+1mHtu2EeHNn3A24/ZaxENisvbEn8h7ZgGwoU26HbdKEWZMm4FHS+VeP9+y797UwToz
 JLwlsBfCLAHRrmx2eRrXEmb7tobOnhjKhpWeEWgsHxZsqUFbBqVfljKD0EFcq95++e4s
 8jtQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFec0AENIE2NsN/N14ckfyQ2rKkn8wegET4WbJtT+5FTq5/LlvyNGgr9XWoez49r70iNIZ/5UHVk+s=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGkAvjcrdHG3xipjYDzIUcofzrKcTeL1NdTGA5UypLIXW0EIK6P
 mNOKit0z7T4Vf8U2HUdBWaU7Rn+3avtwYABRA9KyfcFrkJ/xregKCQff
X-Gm-Gg: AZFdTZfCn7K2pXK6SvAcCwlqtYldUwzpCKKLY0nzxEAdzdKoZttPgG3BzCqlmw2esMx
 uDCya8cjwAu6keFstXyO6+A6Ym/41VtrRpaaLk3Hu6ZIqp2Nh0g8UcYJo+qcyVnRCWH+fH8tqS4
 gE5fTUfuwTY7wLvkRSNoMu97Emk/qiTj65iBt4qWQU3mKLTVYxSt+2G42YroY+ZsHIq9DqmuN8M
 vspakqZQULYJiq3UHN9JMoKGv7HJ4VJj1JDl1rQeR82SZ0coohdbEg7BDb79GaRybTSBJsUk2gL
 wYZI7stf0rINYZGIEaGdguEQ5Z49/olSSaLkFol14zaYPxOcFHG22m+VBLS52SssUDbhr5Ulsro
 lNE3vG6jdq3nVCyF/eyhha+i5FawojZk3T9UOlhGMxD6Ijl7oGOZjb13UyrKRbWQkcpsdRuie5k
 ovBnUz8JnD67E+6czVglx/7GQQ19MlmI0Hqf0L1Z68vI9DOIY3xhZ51lMnNReMLtW6sg5+muLJL
 HJHAe3s8/Y+5ktEEyxdhWd4mfrCo7irja2IHHaTL5HeandrVtthlqxzk2JGzeq1KmsKgYvem2rP
 3ruUxOFfDv0iylNh15/fdRTAYlwwcIdOnfJg9U+XQSSdo8yQwh7jSXZDKQbLl7A0BYJg/P4KojR
 f47RVytrMjnz8hKcTvSBukfQuhOrTKr0evU3ZyyLpM04ty2dY0p8MwKvmP4mU1oEl0mu8AcYBYJ
 4MUySU0fTGHIN3b1NuZgr5zmF9alqe+8kUqeeNVFUricHlhsdNpt12ICQAJ7doj9BQfgz+lASOG
 4YXBonRRIPeWEEkeLYIEJM0QDSrVno62rpN5NN+7O/jxv4HjMWkeWH2lgdF+YdxZ3ANKfAn1g80
 4g==
X-Received: by 2002:a05:6000:2483:b0:4a6:4ac6:d950 with SMTP id
 ffacd0b85a97d-4e33f40c2b7mr5680096f8f.39.1797008897066; 
 Fri, 11 Dec 2026 09:08:17 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net.
 [213.161.4.90]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e34243cae4sm8021533f8f.36.2026.12.11.09.08.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 09:08:16 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>, Yang Siyuan <hsyysy@163.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Simona Vetter <simona@ffwll.ch>, Samuel Holland <samuel@sholland.org>,
 dri-devel@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH RESEND v2 1/2] drm/sun4i: mixer: report coverage blending
 for alpha-capable planes
Date: Fri, 11 Dec 2026 18:08:15 +0100
Message-ID: <9CfTnV8tQoyAUuo1t3o_cg@gmail.com>
In-Reply-To: <20261210132216.1032735-2-hsyysy@163.com>
References: <20261210132216.1032735-1-hsyysy@163.com>
 <20261210132216.1032735-2-hsyysy@163.com>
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

Dne =C4=8Detrtek, 10. december 2026 ob 14:22:15 Srednjeevropski standardni =
=C4=8Das je Yang Siyuan napisal(a):
> Linux 7.3 added validate_blend_mode_for_alpha_formats(), which warns once
> per plane that exposes a pixel format with an alpha channel but has no
> blend mode property:
>=20
>   sun4i-drm display-engine: [drm] [PLANE:35:plane-0] pixel format with
>   alpha exposed but blend mode not setup. Please fix.
>=20
> The mixer blends a layer using its own alpha channel: ALPHA_MODE is set
> to PIXEL when plane alpha is opaque and to COMBINED otherwise, while
> BLEND_PREMULTIPLY keeps its reset value.  That is straight alpha, i.e. the
> DRM "coverage" blending equation.
>=20
> Advertise exactly DRM_MODE_BLEND_COVERAGE on every mixer layer that can
> expose an alpha format (UI always, VI on DE3 and later).  This matches the
> existing register programming, keeps userspace behaviour unchanged and
> satisfies the validation.  Premultiplied blending would require driving
> BLEND_PREMULTIPLY and is left as a follow-up.
>=20
> The DE1 backend planes are handled by the next patch.
>=20
> Signed-off-by: Yang Siyuan <hsyysy@163.com>

Acked-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
>  drivers/gpu/drm/sun4i/sun8i_ui_layer.c | 7 +++++++
>  drivers/gpu/drm/sun4i/sun8i_vi_layer.c | 9 +++++++++
>  2 files changed, 16 insertions(+)
>=20
> diff --git a/drivers/gpu/drm/sun4i/sun8i_ui_layer.c b/drivers/gpu/drm/sun=
4i/sun8i_ui_layer.c
> index 00756ab..57bc603 100644
> --- a/drivers/gpu/drm/sun4i/sun8i_ui_layer.c
> +++ b/drivers/gpu/drm/sun4i/sun8i_ui_layer.c
> @@ -283,6 +283,13 @@ struct sun8i_layer *sun8i_ui_layer_init_one(struct d=
rm_device *drm,
>  		return ERR_PTR(ret);
>  	}
> =20
> +	ret =3D drm_plane_create_blend_mode_property(&layer->plane,
> +						   BIT(DRM_MODE_BLEND_COVERAGE));
> +	if (ret) {
> +		dev_err(drm->dev, "Couldn't add blend mode property\n");
> +		return ERR_PTR(ret);
> +	}
> +
>  	ret =3D drm_plane_create_zpos_property(&layer->plane, index,
>  					     0, plane_cnt - 1);
>  	if (ret) {
> diff --git a/drivers/gpu/drm/sun4i/sun8i_vi_layer.c b/drivers/gpu/drm/sun=
4i/sun8i_vi_layer.c
> index 09f668c..ab95c55 100644
> --- a/drivers/gpu/drm/sun4i/sun8i_vi_layer.c
> +++ b/drivers/gpu/drm/sun4i/sun8i_vi_layer.c
> @@ -436,6 +436,15 @@ struct sun8i_layer *sun8i_vi_layer_init_one(struct d=
rm_device *drm,
>  		}
>  	}
> =20
> +	if (layer->cfg->de_type >=3D SUN8I_MIXER_DE3) {
> +		ret =3D drm_plane_create_blend_mode_property(&layer->plane,
> +							   BIT(DRM_MODE_BLEND_COVERAGE));
> +		if (ret) {
> +			dev_err(drm->dev, "Couldn't add blend mode property\n");
> +			return ERR_PTR(ret);
> +		}
> +	}
> +
>  	ret =3D drm_plane_create_zpos_property(&layer->plane, index,
>  					     0, plane_cnt - 1);
>  	if (ret) {
>=20




