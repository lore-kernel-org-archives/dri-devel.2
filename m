Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8200D606A332
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 09:32:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=GYKazOBI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EA99510E352;
	Wed, 16 Dec 2026 09:32:47 +0000 (UTC)
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com
 [209.85.128.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 14F5610E352
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 09:32:42 +0000 (UTC)
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4a1fbd52ab6so13991895e9.0
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 01:32:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797413560; x=1798018360;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=+ShuwF9JVsR7l+jUyAEu+1G9xjSEZuPaK4iycqCUrXU=;
 b=GYKazOBIPbYMUbSM5PMI7HNsCTGp3JLT4Tcb1KT2oNJHuU+EbgGGYMrIY5TxOf2vow
 q4Tha9YiymdLPKyN4NniJ1BVIXGFDONBvSXefKjfJPa5ao75WlKYm6ReihRuAcFPUAql
 eDUXs4jSkzYnsgAzdIKL2+7IoknjS//y8xP5ksc2WdVD1ubJisgSVd8nYnrhr2cLcX3m
 XINA0wgD/XSOLL5+eyHUbk6mgoHs2BX0fxBIcBpYH7z4f1Y9rQ+VKGbdVnjev8E3Z1dp
 CnE/zd7yKIwYG5tuI+cjkgETebbC1Z0ekvWzwMeulMtzgDCwWVdHuKfLqnjRSGIxCKyX
 bECA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797413560; x=1798018360;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+ShuwF9JVsR7l+jUyAEu+1G9xjSEZuPaK4iycqCUrXU=;
 b=ePiuYWuzIEgXGc1TyeaHTk/5BCIk4dkodEJ2MXLaDpWIWXiGdNXfVn8x2zmoSVLTXy
 vgZQReMkMEhCJpuMY6xBGpWVbR0dDv6jpdkaK+K0hc5a+ncikII6ZOcF5T/oXLIsFDXU
 xF1Ik6WYtjQcum7AD9JHKc59TChDppJU2rDErjQdvst/vcghkn0GbSLB5PcnIu8C1IIO
 SH4pjOscMuZT0Wbgrga7LAcXAqLn03q8uigqXepF7RwmF6GWSiCjPAcINFz32Isy+tWK
 eNfq4TawtiZIs+4IekMoNwmLRAMZYfEWmyN2trTgeDqQsFlkyjvbPTgVBo0FBziuUnTd
 p4PQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGv4+nMk7plOsIyHg50kq537VId2O4ikM1RNEraO0fk7pDIGaGPsISS+QdBSTfRunHIgdTILfW3UCY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH0HNgMudW9WnWhlx9LabQOIsszmu1ZOL8ujCKlfNrzmzWAzun2
 64+5DH0k40x0hlNiAmLAKIxRO3J3OALqjNAcRILI71f4550JRhhEr8y+vBqsknY7g3M=
X-Gm-Gg: AZFdTZd9e9YU/xeQsWMga7aRnhz9ATqo9+RbmXpTKETcvw7UFcwXhO0/+O49Wa8bBAB
 veuxYTUR9DQJKgb/g3rrjzhqg+ZPlgTrYmVOpiG3YsJcMJR9Ogt51X3HPIMJWbPuTAvCbydfIlS
 UIp+1ksr0fFUISbCFXOdDooDbOi54Me919op7G6zlFpXUay8WTPsH/z8yU14JVqeNrkvoALOYVh
 sJnkevkfNxyBF2FxR8Uj0kUXg02Qi/6UA1PnLz3e/jy7IFW0bvPLSG1YXqx0nEqGxxQoF2X4ain
 wTlsug1B0Crwe0ln36WcQJ7K+B0kcT6xoi1+mKa0WWzvEMURDwuaOIwicdl7Kj3l2X3t3hX039j
 H6+v4uZb5auV33PxgASbb0IhtLtBpIbRpWVB7rqTDbnCCUgGYFcCP2scEaQGD1RCkKzN2b3itYM
 iCodrprvjciRTwpuHJc5zCmhNf/HY4SjgV1D8JBoQ3U7WttEhxs3O2p14S4TZ/7h0BpvOqq5QTv
 ImDaIKzlq6QMz+LpOtOC0qYxEPfis6CjjDyLioiPfN6mRM0GxJA6YL/K5aezicW24EX4h7UthAR
 7BLrHWfC2YIRfI3CNw+0/xqCq1oM7OAnfWoB8dISTmUfXFafggEwPEMR1l9MMZNkkikQpmy4OLf
 FdP286A/yPEqvxF5nzkhXoRxFfCuIzMRIhIgxKw==
X-Received: by 2002:a05:600c:468f:b0:4a1:6992:f861 with SMTP id
 5b1f17b1804b1-4bd934885e2mr33149805e9.1.1797413560359; 
 Wed, 16 Dec 2026 01:32:40 -0800 (PST)
Received: from localhost
 (p200300f65f125a0899534a4ad1e99e51.dip0.t-ipconnect.de.
 [2003:f6:5f12:5a08:9953:4a4a:d1e9:9e51])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd89790d6esm146525035e9.8.2026.12.16.01.32.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 01:32:38 -0800 (PST)
Date: Wed, 16 Dec 2026 10:32:35 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Olivier Moysan <olivier.moysan@foss.st.com>
Cc: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>,
 Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Sumit Semwal <sumit.semwal@linaro.org>,
 Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>,
 Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
 linux-iio@vger.kernel.org, 
 linux-stm32@st-md-mailman.stormreply.com, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
 linux-media@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org,
 linux-sound@vger.kernel.org
Subject: Re: [PATCH v3 02/12] iio: adc: stm32-mdf: add core registration
Message-ID: <ayJaAeK_1vtuB2y3@monoceros>
References: <20261215-upstream_mdf_v2-v3-0-62589170d6fd@foss.st.com>
 <20261215-upstream_mdf_v2-v3-2-62589170d6fd@foss.st.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="knwwmgmpq4vu4lgs"
Content-Disposition: inline
In-Reply-To: <20261215-upstream_mdf_v2-v3-2-62589170d6fd@foss.st.com>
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--knwwmgmpq4vu4lgs
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v3 02/12] iio: adc: stm32-mdf: add core registration
MIME-Version: 1.0

Hello,

On Tue, Dec 15, 2026 at 06:38:07PM +0100, Olivier Moysan wrote:
> +#include <linux/mod_devicetable.h>

Please don't include <linux/mod_devicetable.h>. That file is about to go
away and <linux/platform_device.h> already gives you of_device_id with
less dependencies added.

If you really want to do full IWYU (I'd say: In this case don't, just
rely on <linux/platform_device.h> for of_device_id), use
<linux/device-id/of.h> instead.

Best regards
Uwe

--knwwmgmpq4vu4lgs
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsiWq8ACgkQj4D7WH0S
/k5DFwf/X8eV1qVojShL1m7ZzrJfQ6cch9NIzYN1CjnIAKt33g5v24PG9AuLHd07
aRPVIAlEYKFP0xIT5cTlLQoXlqm9/rrYe9MAohyi2VKqeUTuutvkyqY6hl+C/yIQ
b128Le8789EV4uJjXnd4T66ww1kf4IQDu7mWHlfxANogTSx2R1DEoTWt20whqARe
PuHJGpOPB0O9s8m6KURYdakX1aU2IeGhlCpEiyWL+rxcHMBEU+rVHlxjvCL4/m6K
F4tTNDZ44aEYXPWuEm8JRfFOg3q0+hSxtHAp+5Q8L6oLc2dXZa84h33SUx/NOAgR
3zeY7h4phE9/CA0D6JpXKYFW1POpbA==
=bc/u
-----END PGP SIGNATURE-----

--knwwmgmpq4vu4lgs--
