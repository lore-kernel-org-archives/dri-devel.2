Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3DD6606A690
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:46:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=P63ZNwcq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 545FA10EC09;
	Wed,  9 Dec 2026 16:46:25 +0000 (UTC)
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A360110EC09
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 16:46:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 sang-engineering.com; h=date:from:to:cc:subject:message-id
 :references:mime-version:content-type:in-reply-to; s=k1; bh=YT3K
 4dvsgWHZKuxp8y9+A7XhTuQjxTQEg4w+lB7GDY8=; b=P63ZNwcq83Kt7ECsZtEK
 OSHwA6ViISr2zXJHdo9AfKRC8EJSAwa+/0zRIgX9p0x79GDWdGwSQk7y+COl+SK9
 cpjunUFIw/Yc7yCIgil/gepuJJsoJOnVAqO13CktyA5lxM2WrewTS2YgIXGXfsac
 oJie1vwslUwgR1DqYuDqrMU2OhiyTjh4xNqeY3p3d0/pOSgY3i7onTXFvurYakNO
 D4EX5JHUMaMlw93yoMshq60I0eygzD5QN2kO7b23W69TwUjzsdz1AV8eZNQbHqYc
 4AvvmPTxHX9pRyOdYYLEGnlSQtXJphtx1f0Hkn/Y0Jbsp290yHmma+w0ljLSPn21
 rA==
Received: (qmail 366238 invoked from network); 9 Dec 2026 17:46:16 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted,
 authenticated); 9 Dec 2026 17:46:16 +0100
X-UD-Smtp-Session: l3s3148p1@xzCJMjZiarIujnuP
Date: Wed, 9 Dec 2026 17:46:15 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Lee Jones <lee@kernel.org>
Cc: Andi Shyti <andi.shyti@kernel.org>, Sumit Semwal <sumit.semwal@linaro.org>,
 Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>, Carlos Munoz <carlos@kenati.com>,
 Niklas =?utf-8?Q?S=C3=B6derlund?= <niklas.soderlund+renesas@ragnatech.se>,
 linux-renesas-soc@vger.kernel.org, linux-i2c@vger.kernel.org,
 linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linaro-mm-sig@lists.linaro.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH v2 3/9] i2c: sh_mobile: Terminate DMA before freeing
 bounce buffer in sh_mobile_xfer()
Message-ID: <axmF0oMsCPJ5B_12@shikoro>
References: <20261208163248.1658285-1-lee@kernel.org>
 <20261208163248.1658285-4-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="+GYpQ2XCAf5cSnei"
Content-Disposition: inline
In-Reply-To: <20261208163248.1658285-4-lee@kernel.org>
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

--+GYpQ2XCAf5cSnei
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 08, 2026 at 04:31:46PM +0000, Lee Jones wrote:
> sh_mobile_xfer() calls i2c_put_dma_safe_msg_buf() before checking
> time_left and calling sh_mobile_i2c_cleanup_dma(pd, true).  On timeout
> or early NACK (ICSR_TACK), the DMA bounce buffer is freed while the DMA
> channel is still active or its callback is running, causing a
> use-after-free.  In addition, sh_mobile_i2c_cleanup_dma() reads
> pd->dma_direction before dmaengine_terminate_sync() and without
> re-checking it afterwards, which can race with
> sh_mobile_i2c_dma_callback() to select the wrong channel or double
> unmap the buffer.

That are two different issues then?

>=20
> Select the DMA channel from the immutable message direction flag rather
> than mutable pd->dma_direction, terminate and synchronise the channel
> on timeout or NACK before calling i2c_put_dma_safe_msg_buf(), and
> re-check pd->dma_direction after dmaengine_terminate_sync() to avoid
> double unmapping.  Normal completions continue to unmap in
> sh_mobile_i2c_dma_callback() before advancing pd->pos and
> pd->stop_after_dma without incurring dmaengine_terminate_sync()
> overhead.
>=20
> Fixes: cebc07d84ad7 ("i2c: sh_mobile: fix leak when using DMA bounce buff=
er")
> Closes: https://sashiko.dev/#/bug/linux-af86edab-c752-40c1-9d09-2abb42f14=
0f3
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>=20
> v1 =3D> v2:
>  - Call sh_mobile_i2c_cleanup_dma(pd, true) only on timeout or NACK so no=
rmal DMA completions avoid dmaengine_terminate_sync() overhead
>  - Preserve original sh_mobile_i2c_dma_callback() ordering so DMA unmap f=
inishes before SW_DONE can wake sh_mobile_xfer()
>=20
>  drivers/i2c/busses/i2c-sh_mobile.c | 15 ++++++++++-----
>  1 file changed, 10 insertions(+), 5 deletions(-)
>=20
> diff --git a/drivers/i2c/busses/i2c-sh_mobile.c b/drivers/i2c/busses/i2c-=
sh_mobile.c
> index 0d10742a8ec0..cf4552c61df4 100644
> --- a/drivers/i2c/busses/i2c-sh_mobile.c
> +++ b/drivers/i2c/busses/i2c-sh_mobile.c
> @@ -445,12 +445,17 @@ static irqreturn_t sh_mobile_i2c_isr(int irq, void =
*dev_id)
> =20
>  static void sh_mobile_i2c_cleanup_dma(struct sh_mobile_i2c_data *pd, boo=
l terminate)
>  {
> -	struct dma_chan *chan =3D pd->dma_direction =3D=3D DMA_FROM_DEVICE
> +	struct dma_chan *chan =3D (pd->msg->flags & I2C_M_RD)
>  				? pd->dma_rx : pd->dma_tx;
> =20
>  	/* only allowed from thread context! */
> -	if (terminate)
> +	if (terminate) {
> +		if (IS_ERR_OR_NULL(chan))
> +			return;
>  		dmaengine_terminate_sync(chan);
> +		if (pd->dma_direction =3D=3D DMA_NONE)
> +			return;
> +	}

Basically OK, but I think this logic is easier to understand:

	if (terminate && !IS_ERR_OR_NULL(chan))
		dmaengine_terminate_sync(chan);

	if (pd->dma_direction !=3D DMA_NONE) {
		unmap();
		direction =3D NONE;
	}

> =20
>  	dma_unmap_single(chan->device->dev, sg_dma_address(&pd->sg),
>  			 pd->msg->len, pd->dma_direction);
> @@ -682,15 +687,15 @@ static int sh_mobile_xfer(struct sh_mobile_i2c_data=
 *pd,
>  					pd->sr & (ICSR_TACK | SW_DONE),
>  					pd->adap.timeout);
> =20
> +			if (pd->dma_buf && (!time_left || (pd->sr & ICSR_TACK)))
> +				sh_mobile_i2c_cleanup_dma(pd, true);
> +

Hmm, instead of handling all these corner cases when to do cleanup, why
not move i2c_put_dma_safe_msg_buf() to a later point when we know that
the cleanup has definitely been done?

>  			/* 'stop_after_dma' tells if DMA xfer was complete */
>  			i2c_put_dma_safe_msg_buf(pd->dma_buf, pd->msg,
>  						 pd->stop_after_dma);
>  		}
> =20
>  		if (!time_left) {
> -			if (pd->dma_direction !=3D DMA_NONE)
> -				sh_mobile_i2c_cleanup_dma(pd, true);
> -
>  			err =3D -ETIMEDOUT;
>  			break;
>  		}
> --=20
> 2.56.1.987.g2ec0ab4260-goog
>=20

--+GYpQ2XCAf5cSnei
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEOZGx6rniZ1Gk92RdFA3kzBSgKbYFAmsZhdIACgkQFA3kzBSg
KbZAiw//e/fLJ63pMVNIUMIoKM5o8GuDn6E6Ju68WgHtdz0J8lnygyoORD/khw/O
Bn1UsFlaAYhy+qLFWoC0jqjp9jRK9Iwf4ovduShoayB5wL2zaK7GDn1X6lX9S2vH
/ROixPeB/nZRyTtQG2R2fFm0fOJ/YoW0QAnOGY+ZC7bHTq/fvvkD4iP4mJmPG6lK
4PCu2ATa2bCtD8s7QKrRFYUFCtqVPxwZyyTkK/AjMh4n6i/EbZvvB4t5V8u5AajC
m5Bxviw75+T09c8m3OlavfI2HRYs7O6M5OfIhGamdcaK7B+uwi+ZPTlAtUEAsMtA
8hd0yzPYcT7spquNeA5HdJVBMTBgPhPO06Tm58C6JYrzf6dCa14BGRjpUy/aChMf
ifJzMjy6TIs+PKwY63nypz77VxMj9EDwEom/IvBoxlO+c78Ul93BJB5DIBO6bOeX
udbniokFmi8gRbHZWG5wrCCH0m8vB4P0QwGfMDpqlcaOwggmYfhvxsP6obYHz5w6
+W3ydtr7MMoNefQ7EcFoqQQr10YrFjzTP/Of56xq/NQObkWOjdoxIQWz0bCO/+HX
D+PHZsRKkpy1gmP6TvFlGflP7/yKTqdUqGDQzmmagM4Dlu9JOCHTEkVTZGE04xRi
vtdRqpQiHzY5y49pX1IltWdmwltsT77VT/dWr2SdjK1wktK4ZOs=
=7IFf
-----END PGP SIGNATURE-----

--+GYpQ2XCAf5cSnei--
