Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6F43606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 09:40:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=E6fp/mlK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3132810E289;
	Mon, 28 Dec 2026 09:40:04 +0000 (UTC)
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com
 [209.85.221.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C645910E289
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 09:39:57 +0000 (UTC)
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-4f13ac1b76bso2278765f8f.1
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 01:39:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1798450795; x=1799055595;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=UJVZIwE7poAElMB7O/fJ5HCX8h2latdmKn4kTinfdkE=;
 b=E6fp/mlKVSoLPZ07RQnOmJFpumCxsEWFTE1AJ7ZUFid8CwxE4bO+on20S3FTqgH29G
 UB5Oxff+cHA8g2IxE514wwqayZ265qB5SiCAZs8XscfHhRrodLcbX2kWv0g/cWOsZjJG
 1WJEN34DIE8WDDkhrWVgOYhqPCyePGoS2hyWjPB1OIeiHfvFUDRN6iGULkz4f4lb/xs5
 gOQdiJJQqeVxRF+MVD+xUlfh+9sKy2uusB9mBL6t07ZvZkQCK8GNPD2xOtKwUYQ5AHTs
 oUcHSPtEpTd7ALvkjVKv7VMNsq8hBeYrEptCe+AXTQIQ89HTPqAE93T+RVT+MDfx307D
 ziJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798450795; x=1799055595;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UJVZIwE7poAElMB7O/fJ5HCX8h2latdmKn4kTinfdkE=;
 b=mjyQKSyyV0jEcd3bGQu9cEycNIm8JYBSFVhAu1rDt7f98UmTHxnYenVhT9OwlARsY7
 hdMm+uPZjPRUGu2P8QsEQu3b5By3dNkzKfsVCr6FRNIPRbOO8EwsEYdU7NJjQXtkmKxV
 jFGBWn4+xVV15aMUAtMx7mGRkg2XsQYLOKRvd/4wqcCL6VQ0i1JRXXy5fkMDQEbTbsmf
 YeRHnIrVFJpKgvm0AaPk7hZV82MmGQqgAWtzKZfEVo0KQjjetcacvHHnLoCG53Gyf2zf
 U5C5crHorqnDmXfmbToKIa2MDdOJO0qSFOSZihYXQQezYMxwU5IWPxhpBubDROeF4Wsm
 4Srw==
X-Forwarded-Encrypted: i=1;
 AL+hErE9TG2WtRGwgPARdg+YTYIDY5W+RUhtFdUGPQ8N5SPSz2To9Irhpg1jN6JWnDeBp+V6F5F4VmGRA4o=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEZ7/3s094p6/W182KJnbFc/k3BwsJPAnsxUkPatL/3OE/HRKh/
 /9o+x1FqlzmwmLjTZHsh/4Fx6Q2UY02m6kdocdV7hpvueznq6kZ0Q3KsDdOSH7HYMm4=
X-Gm-Gg: AZFdTZckV7GQxZN9GvK9KCaBBKl7YM9+sIMe/sZOjN+kdapsoAjJslo28BEc2S1Doby
 SafQQ5kdN2aHsnDNY52j/NtCLkUo6+SfdHUx+duzE3HAe9uOg2Oew/psi8AucPlZD8V7vH223Mh
 1PPP9nb3w+MmtWK8VhMpGfS+nYOxx91OgBZjHrok7eUtkwBQhqqN4xBY0w7oxCWYQc1OadvA6kk
 XUCmL031H4LPzSv6JpPOiEFzqPo1/qpTGUhwmI1qufpJ6GgJT3+F3tXg4O7gYrauH3AAtY+e7xd
 GOmjQxwnar0EJbi28Nbq/91ow6ERhsH8ZfhHoVOoEvov/6WLrUuy/hcT4X1GFXnqjlhYSht5H2G
 qPri2UD7hEIlyYb5i8ObmBCFmw2XaQkk/SBaEHQMco5O+N2cld/9bwOv/l+ez6F91Z0UDy7gbW3
 XxF0ZiPLvL922yd0xtJLslUzlkcQWkD/iuNFJtn6jF1llym8I3JwmWT73UprZMbWYI0g/OoSPNm
 r11dDPAxmfmi9qqcewAqrD1oqIas/LH+WOrP1pNseOXOJXsZci6Hb1NW4tQugaRlaWJemAvxfJP
 yQXWVAB7t+WmJG2gUfLBFur7Q4CdDy0hERj9VpOFhWYg9+EwfS1zxLUA
X-Received: by 2002:a05:6000:4283:b0:4ed:35eb:5722 with SMTP id
 ffacd0b85a97d-4effb796fdamr28859140f8f.2.1798450795465; 
 Mon, 28 Dec 2026 01:39:55 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f1426d1134sm33780540f8f.35.2026.12.28.01.39.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 01:39:54 -0800 (PST)
Date: Mon, 28 Dec 2026 10:39:52 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Cheng Li <cheng.li@amlogic.com>
Cc: vkoul@kernel.org, neil.armstrong@linaro.org, mani@kernel.org, 
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, khilman@baylibre.com,
 jbrunet@baylibre.com, martin.blumenstingl@googlemail.com, 
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, 
 simona@ffwll.ch, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v2 2/6] phy: amlogic: Add a new driver for the CVBS DAC
 (CVBS PHY)
Message-ID: <azItV8RIxpOd3SSo@monoceros>
References: <20261228-cvbs-community-v2-0-aae2a041b48b@amlogic.com>
 <20261228-cvbs-community-v2-2-aae2a041b48b@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="y4ae2uzs4oekwtnw"
Content-Disposition: inline
In-Reply-To: <20261228-cvbs-community-v2-2-aae2a041b48b@amlogic.com>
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--y4ae2uzs4oekwtnw
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v2 2/6] phy: amlogic: Add a new driver for the CVBS DAC
 (CVBS PHY)
MIME-Version: 1.0

Hello,

On Mon, Dec 28, 2026 at 05:11:11AM +0000, Cheng Li wrote:
> +#include <linux/mod_devicetable.h>
> [...[
> +#include <linux/platform_device.h>

Please don't include <linux/mod_devicetable.h>. You're only using
platform_device_id form is and that is already provided by
<linux/platform_device.h> with less build dependencies.

As I'm working on removing <linux/mod_devicetable.h>, I appreciate if no
new includers are added.

> [...]
> +static struct platform_driver phy_meson_cvbs_dac_driver = {
> +	.driver = {
> +		.name		= "phy-meson-cvbs-dac",
> +		.of_match_table	= phy_meson_cvbs_dac_of_match,
> +	},
> +	.id_table = phy_meson_cvbs_dac_device_ids,
> +	.probe = phy_meson_cvbs_dac_probe,

Only aligning the ='s below .driver looks strange to my eyes. In my
experience such alignment diverges over time so better don't try it from
the start. I recommend a single space before a = as you did in the
structs above phy_meson_cvbs_dac_driver.

Best regards
Uwe

--y4ae2uzs4oekwtnw
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsyLmQACgkQj4D7WH0S
/k4tQgf/fn7kToPaw44iC92QuV3nhnbSRVWxIJJ84dv4zQJhpyNUIaNwiJO7l1lm
wbSKZRAkMfDJhFgN/gmIxV1BrXWG4BZndGDwsE6+KEzh4zLGTRr8+vd5CM5FJ+RU
S/BnHi0jyb09L6QmH36aK5Z/gFtDZyooD5wE2v959TBVLMaQ+JuyifTav0yz3ytW
gB3o6VfqC1GJWoxVe5A6npVLKHvnhAvccizfwgYshTKbdpbX6PIXMteOW0ySnhVM
HC3fydp76VJBOo0NVXLMOIcoro900mowp+jRFp1UQIEP94sRnjvbAsJSZtnnt860
7xWiZr9rlWp+PxXlKrwy5fx51SMhjg==
=S/ZR
-----END PGP SIGNATURE-----

--y4ae2uzs4oekwtnw--
