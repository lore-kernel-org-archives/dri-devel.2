Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1DA1606A325
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 17:41:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LPWPizpZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1FF1610EE5C;
	Fri, 11 Dec 2026 17:41:07 +0000 (UTC)
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com
 [209.85.221.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D3D8110E2FC
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 17:41:00 +0000 (UTC)
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-498f5fa5103so711041f8f.2
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 09:41:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797010859; x=1797615659; darn=lists.freedesktop.org;
 h=content-type:content-transfer-encoding:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=5bNPDeOMO7uOvrflg4OC2vrl86vVgguG2NBVrVORGkI=;
 b=LPWPizpZ6P4TK099eb/ey9wzBy5BNQp8etp1vz5ND/UNU4gVkAdOWjqesuxNx9Eoy2
 N9aKuJaBVVLLP9plaVChIU5u3pQNRe32MkRTdeD6QFvp1nr/IrAqTByy62tKUHQfqoy3
 WTBM0ZtRQr/w7e/O11vyb01R8PoqNcUJ+t2X7QGDepbCPWW6nCbJVkHoBTNmfcOfhntQ
 gZCbj1XoJqIKQTu6YNZuwX40PqhBlLmrhF36XfP+kpT1w1Mv5it7LKsCEGYwHokyQm7r
 eTbQ/UCp0C4ZG/VsMzREffClGKRbxgnhwMwaIRc2b6bLWRt/xFbBk5chgYIYvN9Ik2be
 iFxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797010859; x=1797615659;
 h=content-type:content-transfer-encoding:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5bNPDeOMO7uOvrflg4OC2vrl86vVgguG2NBVrVORGkI=;
 b=Koh87MnhipDh7Omz3mp1GHW2WjiwqUqIdQdsNmobSRrP0F5qMAg5BjofonUgJJce+v
 dfeSAFlzx+9NtoZZfFhtMs3UmpRKNqTndH2BTXpFOu3B+CneRHLruBd95z66qkGfcyhv
 qg0I+5hMlnsV3JUy5CvB4rcBA2u16T/Sc9SfkGq1MdTbf0rmJ+NRlWbz7euMYJ6xahkN
 eRMPwWrQY2LeGDnosU6kvzb/43txU9vuP0sXRoCQR7C4BaVGNxw6JJYin7m1NlTEVbZi
 HFRyLF3mn1WcP6FZSvPqVxKzpe9ylrZnQHcm/8ASiKQIMWjluTAw3WREC0Tfqlvke6u9
 8Akw==
X-Forwarded-Encrypted: i=1;
 AL+hErHDfeSPPvSPpADsPRCvjG2LSqjpcwrW20jtaeNt/EOnpOQuxLu8LZQfS0SC/kcHDpVHxsCIQNOcWJY=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/E9NpiCI4RxalRt5KJthNGNxhOO5Aubqq2byX4lbMsRuRvsRqO
 L1glJG8KAmYDAITIQRUOY7VpHJoJW507T/F0JECEGm4mKpjy9Ae7wlux
X-Gm-Gg: AZFdTZcDrUr0nVVcK2l2WGSWGVDPShTcv7JCAg9B4lxEmdxL0SPuIuHMZbCgrW26vHm
 /PwpREinNxUL28wPIwpYde75oBR2nTFwxxdosgoS2c++YmpVSYF+5ZFg5fYAO6/mhlLiXKn7J1H
 6WuNLikM6Q5CWM+o8IzH8+HjFnBgPJ9S5wVfiIN1g5xTDYn301Xif7kaV1YZTY6fWNucoI435VN
 kbfXbigUjlDPhO01kY3oUx+ebnFWT5XCaRUKe3RHF5iuYQx/y5ZFTp1/PCA54x5VGjljUU/KTKH
 DN3eWD8/jvNhKnT/puDmmlOJ+j3E7Y4TQjnUyboJuXI0nIedltd5ksjaYUwLo+/8E8JM/G9qRLB
 NVFP6PMkP7s1zPL3vUFRMtfGJTq7ZtFMNIXW+BSDtBQtcp8QVDK/0+yROG8OTDL+s4ttiH1nyE3
 TSptyftnhbQQcRXVvlXrXGpwWr/tgVohuWalp0jymq8+kP+EUCzhI6bVjknEnTMFgkQer0VimZC
 Sx8FnVLj02uTFQVOEbp7ngHPATzot2Iw2trBL5Ko4up2KVI85LT6qp44ybft0A7iRT5kC1+yowC
 3yekG2TO1Ib1kRu5+K1BQ2l2XH5Dks15/sLHF6tqn8UrY+Hw8bY8euT9uijhS8Kgn5U/JnKOgLK
 zcaHCWIpNktjEmFXQ5nnpP5ua8tnFOlmUrbEo847/nlBbdrWZhGAx8Bil8JtWckgewxb2PWcqmX
 mYmlb4uRt7VBD/xs+YBTBPjXtETxcIM67OX/ceFgfQ4HPltQsHcU41EFb992lSOzP46iRHAciUK
 wnbwX9tNilr2JujrwTi/imvAjmA64YTSiMolg99E3tOpdfh+KFl2p2Q2jESHpuGrXYYB0z42/pG
 rK9p76dVoz+R
X-Received: by 2002:a05:600c:3ba0:b0:4bc:696:ee68 with SMTP id
 5b1f17b1804b1-4bc279f8cfdmr80308685e9.7.1797010858790; 
 Fri, 11 Dec 2026 09:40:58 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net.
 [213.161.4.90]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a3fa317sm62367965e9.1.2026.12.11.09.40.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 09:40:58 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>, linux-sunxi@lists.linux.dev
Cc: Samuel Holland <samuel@sholland.org>, Maxime Ripard <mripard@kernel.org>, 
 dri-devel@lists.freedesktop.org, linux-sunxi@lists.linux.dev,
 stable@vger.kernel.org, Shirong Zhao <shxzhaosr@163.com>,
 Shirong Zhao <shxzhaosr@163.com>
Subject: Re: [PATCH v3] drm/sun4i: reject zero-sized layer
Date: Fri, 11 Dec 2026 18:40:57 +0100
Message-ID: <-2ZO5ZBmQ7qa7OyovqcHjQ@gmail.com>
In-Reply-To: <20261206053023.18-1-shxzhaosr@163.com>
References: <20261205023430.19-1-shxzhaosr@163.com>
 <20261206053023.18-1-shxzhaosr@163.com>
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

Dne nedelja, 6. december 2026 ob 06:30:23 Srednjeevropski standardni =C4=8D=
as je Shirong Zhao napisal(a):
> sun4i_frontend_update_coord(), reached through the frontend path, computes
> the scaler factors as
>=20
> 	(luma_width << 16) / state->crtc_w
> 	(luma_height << 16) / state->crtc_h
>=20
> state->crtc_w/crtc_h are the userspace atomic plane destination size.  The
> DRM core only bounds them from above, and nothing in the sun4i backend
> rejects zero, so a commit with a zero destination size divides by zero.
>=20
> Reject zero-sized layers in sun4i_backend_plane_is_supported().
>=20
> Fixes: 96180dde23b7 ("drm/sun4i: backend: Add a custom atomic_check for t=
he frontend")
> Signed-off-by: Shirong Zhao <shxzhaosr@163.com>

Acked-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
> v3:
>  - Point the Fixes tag at 96180dde23b7, which wired the frontend into the
>    atomic check path and made sun4i_frontend_update_coord() reachable from
>    an atomic commit, instead of dd0421f47505, which only added the
>    frontend driver.  Suggested by Sashiko.
>=20
>  drivers/gpu/drm/sun4i/sun4i_backend.c | 7 +++++++
>  1 file changed, 7 insertions(+)
>=20
> diff --git a/drivers/gpu/drm/sun4i/sun4i_backend.c b/drivers/gpu/drm/sun4=
i/sun4i_backend.c
> index f01ab79..0b6505d 100644
> --- a/drivers/gpu/drm/sun4i/sun4i_backend.c
> +++ b/drivers/gpu/drm/sun4i/sun4i_backend.c
> @@ -442,6 +442,13 @@ static bool sun4i_backend_plane_uses_frontend(struct=
 drm_plane_state *state)
>  static bool sun4i_backend_plane_is_supported(struct drm_plane_state *sta=
te,
>  					     bool *uses_frontend)
>  {
> +	/*
> +	 * sun4i_frontend_update_coord() divides by crtc_w/crtc_h, and the DRM
> +	 * core does not reject a zero destination size.
> +	 */
> +	if (!state->crtc_w || !state->crtc_h)
> +		return false;
> +
>  	if (sun4i_backend_plane_uses_frontend(state)) {
>  		*uses_frontend =3D true;
>  		return true;
>=20




