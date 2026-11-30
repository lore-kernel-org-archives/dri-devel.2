Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7924606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 18:16:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gq4iVdnU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2B81410E21A;
	Mon, 30 Nov 2026 18:16:22 +0000 (UTC)
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com
 [209.85.128.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7AEB310E21A
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 18:16:15 +0000 (UTC)
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bb5b8ef642so90256475e9.1
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 10:16:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796062573; x=1796667373; darn=lists.freedesktop.org;
 h=content-type:content-transfer-encoding:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=gKirzpfb+bnm7sypjrZ2tdHlflN1SCtV/UoHo8bBXwI=;
 b=gq4iVdnUHAxxlf0O+ANSI3KSDntEo/faI6vvuaTY+f397u90nL2t7s7XUuDNQdL6GG
 YrBGaTt+hB0wtkji3a8tHymnGvEzpSF6yTj59cpZPXd49deBA36eQqbmSQIEuyUEa+WV
 FFVFZp25ThV3HoLaaFHqUnq2aDsyEHiDNjkF8BPvfUHY9YiqTfCYTYsSlkLoF/ZKqJCf
 hpbjWQ1TZgFkRT564QWYFdJsdFScP3vJbtHqjLhs6gb/Av5DYr3JHI27M6X5jPafvoFG
 COuASntILLy/H8m7dFna1IFbz1/VWC0hLDGNYfKUCQU0eHHcpyzVlHWqBDmMwl34ikw5
 UX1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796062573; x=1796667373;
 h=content-type:content-transfer-encoding:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=gKirzpfb+bnm7sypjrZ2tdHlflN1SCtV/UoHo8bBXwI=;
 b=SUUl9mzXxURounJE5k7eSYEPux2l+iGK5fsx8xb8H2gv92bH0WBCtZcx+2yJSo+lxA
 D3BFeHgDFqjboC3wZxujb0kgMrPdubn9K1vj5/0tvNKdSuyPGUEcjy2kgD3GNk+rEHoq
 th7khndchCnas29xm/1VlHv15LXnARmy6fZB76xLF6KCd2LSioXJq42oNGNstBVJ9I5Q
 3as8QceR1BDkVT/5kZkZZgQcsIV40k6wgOpHmZayKtaptQ+h6vpknrUjZo9fjY/jhffO
 IxnEdFV6WfMDU/VHYCIMz448qPh/BeyRf5X9TewPnv0cnLZ0XzSbeGFQeoN1e5pvktmh
 mm+A==
X-Gm-Message-State: APuU4Z8naKpqF4puCUvkPODKsJTFgbx7apnC5M8hcryjqB2Psx9ixIoR
 lIN38GzpYcH1SNg3CF1lBWLQoPgZnioKg9oqc+MS7JlkYkmrJqJYR5/y
X-Gm-Gg: AZFdTZezGozDeSMs/159QQFvsDIBGDhO69B0RVPHisbeUthuoQgSSHfFYUxW0i7PElj
 W4lAh68k2DWlKzIrEuCb00J6hUzKOr9xkqEQ1afGe251d7sakggd8PcVbyRhC/IW6xqa9Dbi1xR
 /k/9nbAtZOZflsmoGFBM7FDGmmDJ9vB+fMqFpWeW//JU7QXNciiINhe48xhsdiXrZHwDJkvTC1p
 EUmgjWX76FOaZESpq93SrjKixWBs1aKBxiqcTKvpCNEwhxZVeURsDQr/F9kdc0vgKhlpeLe8EGb
 jYG6Fr7H0VoVN1ub2N3dN7oQOSch9wuExrsxm8HJwWwYDKn+QTA9pDQ2Aij7Fqnle1LXwUBnbfp
 jC80Ko7PWSkzypiBwLaBUNMiPN7Wz44DE1/QF5bozhNzZK30/GOgMQ7ePKoA7eR4iYO0d7Mk6uc
 pD8iWlOHSsXBQ7Lr7pwzXl3GnJrCkpjSl10cOQ36k2S4YnQo62RrEAlm3AyZwoo/6nrNCNlpeCz
 UeVdwIptVwWQgOy6iqh8AxL3mUxL2ZDBHK2SRN2d/s4nQeuwk4zYkR4krMtjsx0feosSJ8xkLuA
 Epd6J33eQjnJq4coYPSeNi843YNt1/9H+THRoMl1rUGtxMB27T8mIM0Skc7IyxVZLdcYTDAn7iv
 iZsPjlP3MKvbojblroRwWN+4P4Lr1q0fWk8eFsbOCS5XG9qPus7Ay6W6wV5IIZfoyovfxj9yLgX
 9ynpEoyVjuvBdZhQungAcZ1Xt0MlqMjeA0RneLbwrlsdkr7/c9wfEmC6woE6P0HrCBEE7Oo5iDe
 gHwk8Zy7F7QxgOIuqOH2HV2/fNHMIL/l/pKsddTnbYM6/E0uJhlp5DcVGev1QM=
X-Received: by 2002:a05:600c:19d0:b0:4bb:65ed:b55c with SMTP id
 5b1f17b1804b1-4bb88824b18mr692324365e9.33.1796062572598; 
 Mon, 30 Nov 2026 10:16:12 -0800 (PST)
Received: from jernej-laptop.localnet (77-38-7-250.dynamic.telemach.net.
 [77.38.7.250]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb884b8429sm1488645825e9.14.2026.11.30.10.16.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 10:16:12 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Samuel Holland <samuel@sholland.org>, Jiawen Liu <1298662399@qq.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] drm/sun4i: frontend: handle runtime resume failures
Date: Mon, 30 Nov 2026 19:16:10 +0100
Message-ID: <o7QP7Z6sRwW0iBK9CTni_g@gmail.com>
In-Reply-To: <tencent_FE8075BF4F9599F5D94535907EBA2C4E6708@qq.com>
References: <tencent_FE8075BF4F9599F5D94535907EBA2C4E6708@qq.com>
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

Dne nedelja, 29. november 2026 ob 13:58:00 Srednjeevropski standardni =C4=
=8Das je Jiawen Liu napisal(a):
> sun4i_frontend_runtime_resume() ignores failures from all three clock
> enables. It can then touch the frontend registers and report a successful
> resume without establishing the clocks required by the hardware. A reset
> failure also returns without releasing clocks enabled during that resume.
>=20
> Check each clock enable in order, unwind only the clocks already enabled,
> and use the same unwind path for reset failure.
>=20
> Fixes: dd0421f47505 ("drm/sun4i: Add a driver for the display frontend")
> Signed-off-by: Jiawen Liu <1298662399@qq.com>

Reviewed-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Unrelated to the patch content: this series isn't threaded on lore.
Your 2/2 has In-Reply-To pointing to the X-OQ-MSGID of this patch, so
it looks like QQ mail rewrites Message-ID on the way out and breaks the
chain git send-email generates. For v2, consider sending through the
b4 web submission endpoint (b4 send) or another SMTP provider, and
please include a cover letter.

Best regards,
Jernej

> ---
>  drivers/gpu/drm/sun4i/sun4i_frontend.c | 24 ++++++++++++++++++++----
>  1 file changed, 20 insertions(+), 4 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/sun4i/sun4i_frontend.c b/drivers/gpu/drm/sun=
4i/sun4i_frontend.c
> index 7dc0a09bb3c54..13cad3a498b36 100644
> --- a/drivers/gpu/drm/sun4i/sun4i_frontend.c
> +++ b/drivers/gpu/drm/sun4i/sun4i_frontend.c
> @@ -647,14 +647,22 @@ static int sun4i_frontend_runtime_resume(struct dev=
ice *dev)
> =20
>  	clk_set_rate(frontend->mod_clk, 300000000);
> =20
> -	clk_prepare_enable(frontend->bus_clk);
> -	clk_prepare_enable(frontend->mod_clk);
> -	clk_prepare_enable(frontend->ram_clk);
> +	ret =3D clk_prepare_enable(frontend->bus_clk);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D clk_prepare_enable(frontend->mod_clk);
> +	if (ret)
> +		goto err_bus;
> +
> +	ret =3D clk_prepare_enable(frontend->ram_clk);
> +	if (ret)
> +		goto err_mod;
> =20
>  	ret =3D reset_control_reset(frontend->reset);
>  	if (ret) {
>  		dev_err(dev, "Couldn't reset our device\n");
> -		return ret;
> +		goto err_ram;
>  	}
> =20
>  	regmap_update_bits(frontend->regs, SUN4I_FRONTEND_EN_REG,
> @@ -664,6 +672,14 @@ static int sun4i_frontend_runtime_resume(struct devi=
ce *dev)
>  	sun4i_frontend_scaler_init(frontend);
> =20
>  	return 0;
> +
> +err_ram:
> +	clk_disable_unprepare(frontend->ram_clk);
> +err_mod:
> +	clk_disable_unprepare(frontend->mod_clk);
> +err_bus:
> +	clk_disable_unprepare(frontend->bus_clk);
> +	return ret;
>  }
> =20
>  static int sun4i_frontend_runtime_suspend(struct device *dev)
>=20




