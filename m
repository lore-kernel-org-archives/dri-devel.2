Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CB3C606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 18:26:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ybzoSJKk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E27A510E063;
	Mon, 30 Nov 2026 18:26:11 +0000 (UTC)
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com
 [209.85.128.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 260FF10E063
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 18:26:06 +0000 (UTC)
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so102546415e9.2
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 10:26:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796063164; x=1796667964; darn=lists.freedesktop.org;
 h=content-type:content-transfer-encoding:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=6R6R6zekbe23E6uKZULVLeYcvWJKjGX9GiXxnkYTUvs=;
 b=ybzoSJKkynXwxlcmqOz924Xd+KFDnKuQGzGquPonL+m3FYWQcgzllUFrFKe1KQ/rpr
 k4nfUIxHzlobgv8Q4OyuwLXqr7DF96zujXHMscL8Yv03etqabVHN0p38WIdj9Vb117AP
 jugsucUDudaIq1rfqK6xhEVTaFcaUNu/P8/Ke1IQcXhL9gLWw9P9VparM/JpbPHmIhgV
 AcMXc+7pqmCsX/ba5gPe2xkamOQ5z/o/IXcfFxr7DuRLl2wyuzDjzYQ/2rR1cs+7pmJu
 8a85+CJeTUs6SIBTnRSNQOxDCZDIEihzk6e2NhmHlw8z57zswxci4tj3s7g4KEuEj9Xh
 ErAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796063164; x=1796667964;
 h=content-type:content-transfer-encoding:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=6R6R6zekbe23E6uKZULVLeYcvWJKjGX9GiXxnkYTUvs=;
 b=gh16y7E9WyKQjGtNjdFIVlBYblumprcY+g61fdj6wOFuqh3NNOOtMWkTdEXc2qRIhc
 6OZ/jzhhB3KwvExHFn8Ux0UaXlEqqlvcJ4LtW7UsnbncF4j+D9fb4kmsLbsYL/e/Nsq3
 nAIfKKIQUgoXxWvrvOWOdJ8xhcr/sPHdU7Xmjtq802GMNlyFUDq51r2c038i4/InNuFI
 VjjJu6AI/87CmmfBGoSmUl8582z5eYR11Q7cDO5+TzJOW+oGIy7BiS8FJq1le0OqPKi2
 k0Hwu+mlmi70nLt7gQB1sYv6xHjwC1iPotsJ8H2fPDVaBOuUGyr1QkR5wcFM//DMi+fN
 l7pg==
X-Gm-Message-State: APuU4Z8Vy7VaKNXf1VTd0nVUHa41+DpVLOgcK7gY1I5ZZnxaKw/Y6rHX
 MoezobXg+PZ5OMmN+fofcN3XHE1NA7P5a1PPTSNfofw/FUS8XI9yRukr
X-Gm-Gg: AZFdTZcJ9lHzboOdoX+I3Gv8knWAgQQ8ypEUZLfJRcnHHCbIfidRO/ShZbiacepcl7m
 Hdc+pwaf0pB9mgZGBLN2mac66ThtwB9FRfgiTKd46Ro1Ye8MiRvaPe93geN2QqIUtNfa/TjCPL9
 s/DON3fZW4E+hfeyFtllVa6VgUxjt+4gS0YjsvuUuC5GuH+WBz/SKNBH3U/PyRnPZzDmU4QnuJr
 8Qdu59A2y9qXu3YOZJMaAGvzFxqoRleR9nyhLfZNVOVNGc0+GM4F3OmgSaUHNYqQfPVXEwp5Wat
 I1QxeJ7M/MkoSJdvwn+pcyiPvyBe6gz1ZQzvZe0VgfOM+AgzMQdxFSzGVFq94f1FDiHDEWfiinX
 5NGZm8uCXhqCBiD9E6yqWFlaVucpHgc6O3mcOc4+n+S1p5OOdueSNEd3EktS8kV6n+HH/mP5KqL
 q3Hp8KWqwFXachW/e0Jn5ghqIE2o6PBOsqWFmJPhSh0O4+qx8quNCdbzfvRWqG1ocTcWFz6/lov
 mnblHBFLCk8X27iLTdp34pFKpZRFeYHS0LrGFINP9qY75upTE6lTA3RN+o9qzJyq1/yq5dLbd9R
 d2tfVbdqGK0DKR3BGly4RxrL9hPcEe9foO19F08tkHkwqFGWJfxHDtmUv6lf+CmiMLauZ6c9qn7
 W3KNARrHqoDXdDIyDNS15OLO9zJqGDI8prvRUNsq/sXpB8+JZw8E+VtOfNhxw3mE8BOrmBxyBjP
 yrxEROpkHx4XN1wTFWw4tgSROFt3BQtfXvHQaFnutnc8DNvXcso21sdzSfUUmHt2gKu7kKneYLj
 B/YcW3s9OoLLXeXn27v0LdOqmqfCoBUaP2ky6B8eyLd78e7i6YDZg==
X-Received: by 2002:a05:600c:4e87:b0:4a7:6bc7:f778 with SMTP id
 5b1f17b1804b1-4bb88938d38mr707215925e9.30.1796063164259; 
 Mon, 30 Nov 2026 10:26:04 -0800 (PST)
Received: from jernej-laptop.localnet (77-38-7-250.dynamic.telemach.net.
 [77.38.7.250]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6ae2dd55sm64685485f8f.30.2026.11.30.10.26.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 10:26:03 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Samuel Holland <samuel@sholland.org>, Jiawen Liu <1298662399@qq.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] drm/sun4i: layer: stop frontend programming after
 resume failure
Date: Mon, 30 Nov 2026 19:26:02 +0100
Message-ID: <S2Q0E1SGRoeWU9AbICSpyA@gmail.com>
In-Reply-To: <tencent_116B9511F5BF45E29044BA914EFC8068BF08@qq.com>
References: <fe6c5928c90337afceaa.1.20261129142251759663@1298662399.qq.com>
 <tencent_116B9511F5BF45E29044BA914EFC8068BF08@qq.com>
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dne nedelja, 29. november 2026 ob 14:05:07 Srednjeevropski standardni =C4=
=8Das je Jiawen Liu napisal(a):
> sun4i_backend_layer_atomic_update() ignores a failed
> sun4i_frontend_init() and still programs the frontend through MMIO. Now
> that the runtime resume callback can report clock and reset failures,
> stop the update before touching the frontend.
>=20
> pm_runtime_get_sync() returns 1 when the device is already active, so
> only a negative result is an error. On failure it retains the usage
> reference, which the existing deferred-vblank path releases when the
> plane is disabled.
>=20
> Fixes: dd0421f47505 ("drm/sun4i: Add a driver for the display frontend")
> Signed-off-by: Jiawen Liu <1298662399@qq.com>
> ---
>  drivers/gpu/drm/sun4i/sun4i_layer.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/gpu/drm/sun4i/sun4i_layer.c b/drivers/gpu/drm/sun4i/=
sun4i_layer.c
> index cdfefbeee7b88..384e210d78503 100644
> --- a/drivers/gpu/drm/sun4i/sun4i_layer.c
> +++ b/drivers/gpu/drm/sun4i/sun4i_layer.c
> @@ -84,11 +84,17 @@ static void sun4i_backend_layer_atomic_update(struct =
drm_plane *plane,
>  	struct sun4i_layer *layer =3D plane_to_sun4i_layer(plane);
>  	struct sun4i_backend *backend =3D layer->backend;
>  	struct sun4i_frontend *frontend =3D backend->frontend;
> +	int ret;
> =20
>  	sun4i_backend_cleanup_layer(backend, layer->id);
> =20
>  	if (layer_state->uses_frontend) {
> -		sun4i_frontend_init(frontend);
> +		ret =3D sun4i_frontend_init(frontend);
> +		if (ret < 0) {
> +			dev_err(frontend->dev, "failed to resume frontend: %d\n",
> +				ret);
> +			return;
> +		}

sun4i_backend_cleanup_layer() above has already cleared LAY_VDOEN, but
returning here skips sun4i_backend_layer_enable(), so if the layer was
enabled in the previous state it stays enabled and the backend starts
fetching directly from whatever the layer framebuffer address registers
still point at, which may be a buffer that's already been released.
Please disable the layer explicitly on this path:

	sun4i_backend_layer_enable(backend, layer->id, false);

Also, atomic_update runs on every commit, and once runtime resume has
failed, subsequent pm_runtime_get_sync() calls keep failing, so this
will print on every frame. Please use dev_err_ratelimited() or
dev_err_once().

Side note, not for this patch: frontend runtime PM refcounting is
unbalanced already (get on every update, put only once on disable), so
the frontend never suspends once used. That deserves a separate fix.

Best regards,
Jernej

>  		sun4i_frontend_update_coord(frontend, plane);
>  		sun4i_frontend_update_buffer(frontend, plane);
>  		sun4i_frontend_update_formats(frontend, plane,
>=20




