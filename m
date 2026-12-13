Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5157F606A327
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 12:25:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=RLDl5FVJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AEA7110E0F5;
	Sun, 13 Dec 2026 12:25:36 +0000 (UTC)
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com
 [209.85.221.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C189810E0F5
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 12:25:30 +0000 (UTC)
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-491971ac844so1876620f8f.2
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 04:25:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797164729; x=1797769529;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Pqx/FsNG0zZF8o1pIVc47tQQygBdbL4+2rfIooo9Y8o=;
 b=RLDl5FVJU0vZais8DIZo2Zuz5ySJ+uhrWORpZKZ46FggBmSTz/w5DDU9G4gNyYHyTm
 qcqaZbhfJ+DrpLMA0v0DZ6Uq/1FtUF70za4YmXqsfHp7JdY0tNEKbrcOfhd1HlMZvbg7
 qL8lgIDuZlRmw0zHZ0PLIY6q/jgIiJ89gqcDefKpbJExLIwVMFJTFqPTLoYwxHoehlFN
 wJT5FWg9nJIHHOkXL6ptZ0jgy3WzuMmoh5Z/uDSGLyKqOOKsLmwxoxrRzYWvOJdmUvOc
 zpUouBVQbwbPRP2tWlgMhUeNQOFsSBaRlt6T1lz07KyiTHnnit68+5Cvt3EVnoKqUwi2
 QKIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797164729; x=1797769529;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Pqx/FsNG0zZF8o1pIVc47tQQygBdbL4+2rfIooo9Y8o=;
 b=qf0XXGLL6eExwlQ4txxlJmi7bsYL/u5QGGXmEPupb2XX1TYzl9KIIa4zEm53I9S8Zz
 0sAHtLzjKtsOuyC4Nju6ixJrXeBv3rblq+wiPuHfSkPqgqiuIy64D9I3XgFCUtrilOJA
 t7MqBeBf9iM8Hoh8KVAfnaJDEu2zJoYlCP5F4PVhvTd5DUcjzanFEjZNczfhg+jkt34S
 diCfZlUt6S0CP3vEop1jfVv5vKTbwMZdKa1dCLTVbmxYWIx02V2WZyabs052Svv4G916
 8lS0olpYWIHjKbAsaR8/a4nLM/FCoYoojk9npUF5d1UxqjLTkAg5B0sMGs+3XcvgCwQ+
 G6dQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHf1/hrXNH9JFJ/BaZfDp9KE+hk+wkWWkP6jXSb0BE4yFBc7CkKOK7KopDWT97HHEpuwTgudnF+2sE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uErYBk4hP+FibaGaONykja7yhK/xCr6yGS82RC3JJOmpL1Douk3
 mGx4U6ayNASRRtWd/kAyx4/9ODwqnUIO135wzihhk5/rGRpsLqsRkXDDwmikExVSVcU=
X-Gm-Gg: AZFdTZcWFuLseAn8g/t/V9TRaBUkzMgeAbH6BHqYLSBHjj4yuI5pR8Z1sSvGEtSXQoS
 LJaFgnOUZ5GoL/K9gSMsptAOVMUXj9I6vNHXhzN2ayCiq4dKx6nKimCmkdlWcFy6H4jmOzuhdez
 t36KmbYANw/mCClNl2sfHos1ylbT7ozmAVPosQydSfdif8/T6UA8m+mQU1AhWxw06Zcbjv7a0Ej
 TU38PsDXjc8ccIIxiFeUJcLSRdwFRJgfvsbKHQC/Mnqpga3nA0Lm7hu5llUkGk42KX9qd/zWdQX
 4dTLXxqnt9NtVLp8abIXP3cOE934ys0evH6Ly9kkGtpfn2hK58aFkGmRy03AUd99B7HPiY8h8ot
 kjFYy4rxRrQ4jvHcdIpRK7zcuGdwZ6uycUq6NhECyf9PmJ+zw4mRFT8rCPXfJjOVds3f0fSNbKu
 36XHLfROAu8MRpi8mCgMAsisxGdPc41/dIfv/yRLsMnoYg2229EXo763QuMzM8ajfVKGsj9jKBc
 AjV/JphA+5tESWTKnb+PxU3tEnT+4jn/UqmEMe6wQRseJWoSJD3X8K+XKeuBZ+KbgBkASt2l7ra
 CblqHjDaBH8qirW5BOCcNldJ3nXHw2nujxCbMvLocaIXluJBJqKBM2hZ
X-Received: by 2002:a05:6000:1a8b:b0:48e:3697:708d with SMTP id
 ffacd0b85a97d-4e559c4f540mr5341044f8f.12.1797164728230; 
 Sun, 13 Dec 2026 04:25:28 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64a1518d3sm3679425f8f.8.2026.12.13.04.25.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 04:25:27 -0800 (PST)
Date: Sun, 13 Dec 2026 13:25:25 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Lucas Tanure <tanure@linux.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Lee Jones <lee@kernel.org>,
 Kevin Hilman <khilman@baylibre.com>, 
 Vinod Koul <vkoul@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Manivannan Sadhasivam <mani@kernel.org>, 
 Xianwei Zhao <xianwei.zhao@amlogic.com>, Jian Hu <jian.hu@amlogic.com>, 
 Jianxin Pan <jianxin.pan@amlogic.com>, linux-amlogic@lists.infradead.org,
 linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 mfd@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-phy@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org
Subject: Re: [RFC PATCH 06/22] phy: amlogic: add the T7 HDMI TX PHY driver
Message-ID: <ax6ONbmI5eRNSnGH@monoceros>
References: <20261213100421.907799-1-tanure@linux.com>
 <20261213100421.907799-7-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="lbg3m7lby6zrtovo"
Content-Disposition: inline
In-Reply-To: <20261213100421.907799-7-tanure@linux.com>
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


--lbg3m7lby6zrtovo
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [RFC PATCH 06/22] phy: amlogic: add the T7 HDMI TX PHY driver
MIME-Version: 1.0

On Sun, Dec 13, 2026 at 10:04:05AM +0000, Lucas Tanure wrote:
> The T7 HDMI transmitter needs its PHY switched on before it sends TMDS
> data, and there is no driver for it. The PHY registers sit in the
> analog control block, next to the HDMI PLL registers.
>=20
> Add a PHY driver that switches the transmitter on and off. The register
> values are the ones the Amlogic vendor U-Boot uses for TMDS output up
> to 165 MHz.
>=20
> Signed-off-by: Lucas Tanure <tanure@linux.com>
> ---
>  drivers/phy/amlogic/Kconfig                |  14 +++
>  drivers/phy/amlogic/Makefile               |   1 +
>  drivers/phy/amlogic/phy-meson-t7-hdmi-tx.c | 132 +++++++++++++++++++++
>  3 files changed, 147 insertions(+)
>  create mode 100644 drivers/phy/amlogic/phy-meson-t7-hdmi-tx.c
>=20
> diff --git a/drivers/phy/amlogic/Kconfig b/drivers/phy/amlogic/Kconfig
> index ce7ba3eb2a8e..a5bb4485d69c 100644
> --- a/drivers/phy/amlogic/Kconfig
> +++ b/drivers/phy/amlogic/Kconfig
> @@ -12,6 +12,20 @@ config PHY_MESON8_HDMI_TX
>  	  Meson8b and Meson8m2 SoCs.
>  	  If unsure, say N.
> =20
> +config PHY_MESON_T7_HDMI_TX
> +	tristate "Amlogic T7 HDMI TX PHY driver"
> +	depends on ARCH_MESON || COMPILE_TEST
> +	depends on OF
> +	select GENERIC_PHY
> +	select REGMAP_MMIO
> +	help
> +	  Enable this to support the HDMI TX PHY found in the Amlogic T7
> +	  SoC. The PHY drives the TMDS lines of the HDMI output, and the
> +	  T7 display driver needs it to send a picture.
> +	  To compile this driver as a module, choose M here: the module
> +	  will be called phy-meson-t7-hdmi-tx.
> +	  If unsure, say N.
> +
>  config PHY_MESON8B_USB2
>  	tristate "Meson8, Meson8b, Meson8m2 and GXBB USB2 PHY driver"
>  	default ARCH_MESON
> diff --git a/drivers/phy/amlogic/Makefile b/drivers/phy/amlogic/Makefile
> index 91e3b9790c03..cade5cb44005 100644
> --- a/drivers/phy/amlogic/Makefile
> +++ b/drivers/phy/amlogic/Makefile
> @@ -1,5 +1,6 @@
>  # SPDX-License-Identifier: GPL-2.0-only
>  obj-$(CONFIG_PHY_MESON8_HDMI_TX)		+=3D phy-meson8-hdmi-tx.o
> +obj-$(CONFIG_PHY_MESON_T7_HDMI_TX)		+=3D phy-meson-t7-hdmi-tx.o
>  obj-$(CONFIG_PHY_MESON8B_USB2)			+=3D phy-meson8b-usb2.o
>  obj-$(CONFIG_PHY_MESON_GXL_USB2)		+=3D phy-meson-gxl-usb2.o
>  obj-$(CONFIG_PHY_MESON_G12A_USB2)		+=3D phy-meson-g12a-usb2.o
> diff --git a/drivers/phy/amlogic/phy-meson-t7-hdmi-tx.c b/drivers/phy/aml=
ogic/phy-meson-t7-hdmi-tx.c
> new file mode 100644
> index 000000000000..687823adb97e
> --- /dev/null
> +++ b/drivers/phy/amlogic/phy-meson-t7-hdmi-tx.c
> @@ -0,0 +1,132 @@
> +// SPDX-License-Identifier: GPL-2.0-or-later
> +
> +#include <linux/bits.h>
> +#include <linux/delay.h>
> +#include <linux/mod_devicetable.h>

Please don't include <linux/mod_devicetable.h>. I'm working on removing
it and <linux/platform_device.h> already gives you of_device_id without
introducing the unneeded build dependencies that
<linux/mod_devicetable.h> gives you.

Best regards
Uwe

--lbg3m7lby6zrtovo
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsejrEACgkQj4D7WH0S
/k7RGwf9HBM8jPCMEFpsgdejkdCEcaXMk/oo42rcKWg8XFLK/QYUen/QR5Zz8LYe
ha74Cu7d2ThLR2ttN36ZCnUHjE3DfIXK3aIOcWNKA3rtkIAvGdvMkhUwTGg5ugv3
tV8+CWEOZawELoKP3cZqN/AkeRXs4L3ESs19IpwqcFiMwfxaGwK+a5VaW99bMbDO
WA2uG03VoQhPWVXhHWUr35APretZA/fMkriTkjxUpzjxhzR0WSCYwzcIAmAzrBOD
eE4z3F8k49KkGbj3J5ilBRDP+LYNfCrz9J/CbRSDEwB4Z+8opaHmUhbcmLyLkQTn
WRMqzGpdst0rWd5R9zyp16Dp1JT85w==
=NW6g
-----END PGP SIGNATURE-----

--lbg3m7lby6zrtovo--
