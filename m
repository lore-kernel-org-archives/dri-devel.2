Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 861B0606A334
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 08:14:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=QDPTXUaY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CEC2A10E1D5;
	Mon, 21 Dec 2026 08:14:51 +0000 (UTC)
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com
 [209.85.128.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9A57A10E1D5
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 08:14:45 +0000 (UTC)
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a14so38620985e9.1
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 00:14:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797840884; x=1798445684;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=wOIswhZbJOj9yULclWlQFB1NvkosdKy6djNT0KT/oU4=;
 b=QDPTXUaYIfpQXpxCi/6IezoXYm1SYXCBPpWROET0GNgCSIM62GWWSwwHfGqjBTXMw0
 GNFCiNktUxgKB70SobzFs2ew1s4wrq8FDFYCaTfugLZ/tbCYdxAs0IAg8Y8DQmQc9KrC
 tKU4P06HZemEIIaaVnMXPKHgCME4sxZ/Yrqekf4dwO/T6RSBnOAZngZdbfk3hCqvBBkL
 bQUk6BaDe54P402teFow+DzYmMvEbgoLDxMvM8kCDGvldst9LayQJT3us6XWgXxnY/Ub
 DmUXwWWrmpi79Scon212Fa2YpBs4YRZY/s7ZAFiiBspyt0I9CBW+fg9pGMexMOLFpjfX
 kOSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797840884; x=1798445684;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=wOIswhZbJOj9yULclWlQFB1NvkosdKy6djNT0KT/oU4=;
 b=yj4dxd0g5sl/nBFY+9Frmq1W6qmav3vG2WlA6oMqyyseuTgaubut8yA2OsgRmVdVo+
 aaZOOP6pVM/IO9N8sIaEhAn9fOEqM0NpRa2sZnxpoKadrXMzqHVeMpbFTlCh2uIgN7Wc
 w1xYPZr/DYeBSzduzC4FtxmQhQSFe8gXNyLrIZh22xMa7FQkLX591svZ2U+UeJ/3LHDY
 kNsCrZ2gObEV/QQlz8OitDs1v30MSQFOTUK7/wl3REfgtbQYV+Z7ZMQXz4XlEEcMHrPY
 Sy2irEu/tyL4vF99xrrRf8KNyMup8bQHGh83NvbazkrGsIyq6iZSe5PkTsDIbZtOBsoZ
 kR0Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFJQ6zyYwVNv3yb/HFj5jyRaVovExNMh8bJIhP47RVkrI8WGE9CyY6Nxp9gVlKvBdbiyIY8qzo+BrY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uETl86QHRd7jwHGmzpRs0eXoJkE/hp3zvaAPXSVeOcE1klo7Fae
 KLkWlQheWgON21W45Oo/v41IfSIE/s13UA47QCA2W4Dp9N1vQzDasXCU76sHvCQi57A=
X-Gm-Gg: AZFdTZfNmzNk3u8qZx+675o50P1N1DPUHHBriVJg5W6sqrtszQ/4yl/M3Nl4NaeEMwc
 C5tM/3qXjt6arKONjVFfsnHc2I+7IBhbT6iYoc+Gvw1dqAIaAsPYR82jfayViH0Op5cMEOluVoM
 u2DQyPDEmVqD078svSQwSER4rt/fNT4XS2Y+2Bku05pMi7TKZxi/UYgXZSv/Tk4MwtqMA74s+jt
 tIIbIAo2CPQGQEV6ZxsEz2jWZCfhdLHvazwfRczCrfZg//nlY/+aGDF4Uwmu0eDZXsrom35HvEa
 CS7DwsEUwHHPswkDmmg8W00UIjlIr/hhFxGl771ML6YSjXxCh6PMKbMAuoZgJ+v27iTI5f8qJoR
 70lsJMcSvQbDC/z25TZbs4+MTfIIXIic89zmx4cIvyri65c/1dD+l3NmGg7BN/2WcWxu0aYLtvQ
 SxEMhajwRgp8CGFQ6WtA/Wrr4sXPC+PYePaFxaQ2tJvq0o1uidzFw5sG3rfsEGdXC47GLzbiAlY
 j1qQ71wB8nmPOpH1U6qJNtO6gv8GN6pyeKMV9KkAcbZJGZNuNZkwtUkmpmQrodYgk5a1sr8XwW2
 xW/J+nZXnOftNaCs26H6qEVEmuHDTKsTzm0mKAvBqpbRwdBCk5SHtMbYVW9Y+9rAmgp96gd/XZQ
 b+6sR9B1MXrG9yRdh2oqcp16Yq1fBaa3dXYLLyTRy9fQpvm1yk3eFxuALzdI=
X-Received: by 2002:a05:600c:4ec7:b0:4bc:3a74:5ccf with SMTP id
 5b1f17b1804b1-4bdb28c1f52mr101632805e9.17.1797840883973; 
 Mon, 21 Dec 2026 00:14:43 -0800 (PST)
Received: from localhost
 (p200300f65f125a08249dda7ed5574628.dip0.t-ipconnect.de.
 [2003:f6:5f12:5a08:249d:da7e:d557:4628])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb4d445bdsm161257025e9.4.2026.12.21.00.14.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 00:14:43 -0800 (PST)
Date: Mon, 21 Dec 2026 09:14:41 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Alexandre Hamamdjian <azkali.limited@gmail.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
 Thierry Reding <thierry.reding@gmail.com>, Sam Ravnborg <sam@ravnborg.org>, 
 Thierry Reding <thierry.reding@kernel.org>,
 Jonathan Hunter <jonathanh@nvidia.com>, 
 Svyatoslav Ryhel <clamor95@gmail.com>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-tegra@vger.kernel.org
Subject: Re: [PATCH 2/4] drm/panel: Add LG LH500WX1-SD03 panel driver
Message-ID: <ayjfacqcPrXffKNR@monoceros>
References: <20261220-lg-lh500wx1-panel-v1-0-e4a5719727f0@gmail.com>
 <20261220-lg-lh500wx1-panel-v1-2-e4a5719727f0@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="pwdcg74ivw3lyzdu"
Content-Disposition: inline
In-Reply-To: <20261220-lg-lh500wx1-panel-v1-2-e4a5719727f0@gmail.com>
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


--pwdcg74ivw3lyzdu
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 2/4] drm/panel: Add LG LH500WX1-SD03 panel driver
MIME-Version: 1.0

On Sun, Dec 20, 2026 at 11:55:14AM +0700, Alexandre Hamamdjian wrote:
> +#include <linux/delay.h>
> +#include <linux/gpio/consumer.h>
> +#include <linux/mod_devicetable.h>
> +#include <linux/module.h>
> +#include <linux/regulator/consumer.h>
> +
> +#include <video/mipi_display.h>
> +
> +#include <drm/drm_mipi_dsi.h>
> +#include <drm/drm_modes.h>
> +#include <drm/drm_panel.h>
> +#include <drm/drm_probe_helper.h>

Please drop <linux/mod_devicetable.h>. <drm/drm_mipi_dsi.h> already
gives you of_device_id with less build dependencies, so you can just
drop the former.

Best regards
Uwe

--pwdcg74ivw3lyzdu
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmso3+0ACgkQj4D7WH0S
/k7EIggAh1PG9dun4u4zxI8XnsMcS2jwhj9Bki+Y3L+xy9HRTHSD3Rl9zTXC/2H6
KFt2O+pgRoN7vSPWL8nz5UdmsMIwYpFjulP1fbYAKKeG5YpxMvZ838vn8WapU0L/
p0qJPqDHxuB+na5GrsOM/z4DVCaX/0H3x4cPXejxa5iMyGxUgt5s22VT7vr2AVOC
tR8Oy+/igFw4gSEOAGuojsmkNAxaPte1ZYuDx+sl2pNka5YPoDFBVR26MVzB13Kk
WKAkxpysEcHs0kYnIlBxl7chPkn2yiFjuVYCMK1AgkCr+kkl3PhcB6xpjzzBMq17
2kgJtqM2zMt2UMoRbZMXQ2KP9qKwlA==
=eoMe
-----END PGP SIGNATURE-----

--pwdcg74ivw3lyzdu--
