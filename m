Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F974606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 08:39:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=JnmF9S9y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5B4C910E532;
	Thu,  3 Dec 2026 08:39:52 +0000 (UTC)
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com
 [209.85.221.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3E9C510FE36
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 08:39:45 +0000 (UTC)
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-48dfc0421d9so12560839f8f.1
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 00:39:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796287184; x=1796891984;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=2F19wiaAfSjFS7PvjmPKqnwUKID4LyPUGpN7XSir5zo=;
 b=JnmF9S9yQ3egvbPSXO53Oe73EJ1zxoLKPJwmVwEdvbMivPr22EIC2wb46vUXktHVWy
 VtgJ1bCbsd5R2LPhDYTJ+bJ2tZNMQwnxsXSTZvBW03SDVNrCHR7SBh7nueqxMU51LwsZ
 EKJ/jgUaXj0Z2Zyl32fGitrA+eetEUK8/pDGwOYnj9V7H+kfXQ33XugAPHljpMjr01H9
 orgl7eiMw6EsC7qdg3xvfswrs9j5uooUSc/Gy76K8+tuxbv6uniHthU0XuTfjESY2pf+
 CHnBNwNmTO8o3LXawHPaKHPBisfQA5eMBAeFbGbk3tAVv5NWCwXp53HfhmIUoMTi2E4P
 kU+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796287184; x=1796891984;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=2F19wiaAfSjFS7PvjmPKqnwUKID4LyPUGpN7XSir5zo=;
 b=er+5wCG8tI725D717tsPUQbWLdApqyjdn7th10Y6NtF0mwLW+ALaWuAUEbJVqwfCoH
 okaEiL/8Nv17MGCBTL6KpBmdL2jvV0tJ2eAQ++bE/GXi5nHqlGyIgAkCX4qAJ34h7d6n
 EwTq3CLjJaXm3t1dcfj+nO2D0/lQE5DKhNiphxvo45IRnP1z3mweR7RDe+JpOBab2S/r
 pje0K+cNdw0uEhWUlWClBOAVTVlHbjUdb7cdIoNqt9d6QUMg8j7+HO6F/0SzVwka4hkN
 c5MFVNdcCDjf/hUbXyFBuCPqpwFhfkzdj6MmjQOzRwSigGcWpDUEiYvOKia4vrEnIYYy
 1aIg==
X-Forwarded-Encrypted: i=1;
 AL+hErHK2Kh9XvWO62Il4hriF0znl9RJIeuOv/o1xZ7BnIXzNw4m7EjQKF/EkHXYnC6pgQ4w0BmtcWwbhjQ=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z89fC2Ub+vtImqC/q/3Aq+AtYcw2aDHZPGHuOS6ppqnQC2BRA+k
 hqhN4CI2CXPbEKS+t0MUkeGl/6Hz865KW+pzG4Hryq3sogvsluDr6xlT8x8Z9y9qsJw=
X-Gm-Gg: AZFdTZcMt516Nov9ebnL71IkG6EdbdIMhXpCT6curaXXwHZHQEtMZ5T3rADMXS1vq1N
 eSV+SARlI5A1ez4gHIWefwerCXnc4SIcoHgAqIqadHOYdL43nt6FcYnx0lBrlKg1Ki1XYCnfpTu
 gTuU6LrP5zeflcedTsD7WU+4QHTdlSy4GXRkf9tUKShLaqHsV8pDU3DlU2HTIh4BOyY8m0ofUQF
 ij3hO1IwEVTbF2Z2/pEymG7V+mboDdzABsEqJwcB2S+mrhgux6j+w4EUrcgYvQfCSbbTckLbasQ
 sYjsgM6twTRU8ORLJFOIs+gihCWoKT0/PaP0ZOVtQzOnE9B5tKpKUPRxFfOC6TQHNIsddzJ4Tox
 s+xjETwyZx+SwSwFHJvmPfs08GzImxRpnRyeeCQWujTIKawk0G1EdjHrJKmD9RazUp+o31lrJlz
 t9nRehwWAiSNj2VLCi/4HPpKFLGm4bvUYHpfvTrxJPcafb5sA01FAMrcZ58T6keg83XoDS2F54z
 mv2pjZlTBdkQQDfziVHvAcTNu4UmhZeHvxQAsjBAvZ9LXJBoeszQEWeDdz+Zut6Nxfimh0ahj6o
 b5X83BARWV+hvqS9Fa2eemhFDVtzTeOPxHXtBajq2aiRk5TWQwsr7WOrvYL+x5a5AS01PxzsyRL
 w6jY/xwyzbO2NY2jEKS+YK1K0CmdSUaIeSA4=
X-Received: by 2002:a05:6000:60a:b0:48d:f99d:a0d3 with SMTP id
 ffacd0b85a97d-4cec7f28e9bmr3290029f8f.46.1796287184324; 
 Thu, 03 Dec 2026 00:39:44 -0800 (PST)
Received: from localhost
 (p200300f65f125a0827810b02e4c0a7c9.dip0.t-ipconnect.de.
 [2003:f6:5f12:5a08:2781:b02:e4c0:a7c9])
 by smtp.gmail.com with UTF8SMTPSA id
 ffacd0b85a97d-4b70c05b9desm58932608f8f.54.2026.12.03.00.39.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 00:39:43 -0800 (PST)
Date: Thu, 3 Dec 2026 09:39:42 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Heiko Stuebner <heiko@sntech.de>, 
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] drm/bridge: Add Rockchip RK628 HDMI to LVDS bridge
 driver
Message-ID: <axEqRBm9EJc4PtVe@monoceros>
References: <20261203013324.30650-1-gianfranco.mariotti94@gmail.com>
 <20261203013324.30650-3-gianfranco.mariotti94@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="ij7wcdqvnuenaoqc"
Content-Disposition: inline
In-Reply-To: <20261203013324.30650-3-gianfranco.mariotti94@gmail.com>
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--ij7wcdqvnuenaoqc
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 2/2] drm/bridge: Add Rockchip RK628 HDMI to LVDS bridge
 driver
MIME-Version: 1.0

On Thu, Dec 03, 2026 at 02:33:24AM +0100, Gianfranco Mariotti wrote:
> +#include <linux/i2c.h>
> [...]
> +#include <linux/mod_devicetable.h>

<linux/i2c.h> already provides i2c_device_id and of_device_id and does
that more effectively than <linux/mod_devicetable.h> which ships all
*_device_id structs and thus introduces a bunch of unneeded build
dependencies.

Please drop the latter, also because I work on removing that header.

Best regards
Uwe

--ij7wcdqvnuenaoqc
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsRKsoACgkQj4D7WH0S
/k4h9gf+IlIsuGdyjRYqoEKc+uXCCpEn5llQw3qqecOFV5KmHh07FhkoIZkhwBK8
aMidWIiTEulis6aaOeXTMha2MhNvAFfZoKTJIODpX2Zo/Q9EgZt+7jgjJucTe/qN
iqU7EPXwg12misgANLejFbflGqruqnEr6dBMjNmd8/fGgzH36EZfNYvkxO4kW3yH
ch+23kKULc1lEkY1Js/bZlakvkduTvL15fFt6vf3sNNnzz+VuYHUwIZIL+o5WpsB
lSYqhti1uHtir9JzyYASk1B1DSgw2sgYHABhGwzzdt2ZPMYQrUkT33ys6PKuUGQN
zvgfXuahWmktk86KWL5KSfiXBfjghg==
=RUU7
-----END PGP SIGNATURE-----

--ij7wcdqvnuenaoqc--
