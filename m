Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08FD4606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 15:03:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=z3idj/v2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6150610E529;
	Tue, 22 Dec 2026 15:03:45 +0000 (UTC)
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com
 [209.85.218.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ECDAD10E529
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 15:03:38 +0000 (UTC)
Received: by mail-ej1-f48.google.com with SMTP id
 a640c23a62f3a-c59a1620ef2so153064966b.1
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 07:03:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=fairphone.com; s=fair; t=1797951817; x=1798556617; darn=lists.freedesktop.org;
 h=in-reply-to:references:subject:cc:to:from:message-id:date
 :content-type:content-transfer-encoding:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=NwH45gmzGAloQP2Q1TxTfS8Gvq2x1bMFAbaymZxGTTg=;
 b=z3idj/v2yEyoMhN7V/qE6Rcr4sfg+c7d9ORBmv9Mqa/BQHkrbOIDw4kaddFa6Err1p
 eUrNCOMnusR31l3Gl98hchdTIRVkoY67EBkGRXStlUcuFq+viy2qZcSFgZHSQWqSj2wY
 IIhhz/vzzCKdYniYc/FsSTvHMyjkusycHazSWeNCY6y+/PoOxp55MeNFnkIEVKyQykkL
 WP4umTIo8sE7k4jCnGEqCzZ+0r7jx+5kHmrN3Zdq0/757fLckkIYOJOrQFZnnhxsiGVC
 bPmvHKTCZBo7e841mV7+roGi8+7A0UZHcX68tocoYTLSg+zXj5mp2hAWZIX3UU90mVz4
 wUbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797951817; x=1798556617;
 h=in-reply-to:references:subject:cc:to:from:message-id:date
 :content-type:content-transfer-encoding:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=NwH45gmzGAloQP2Q1TxTfS8Gvq2x1bMFAbaymZxGTTg=;
 b=Pj3U6ZTN9JJf7gOSSdqaA1/6JQ0N3/TeEXzRmZ3bNNdqG3+YcmwNUSPk0AOOyh99lm
 uGu882RhxTkHTbbMpd2v8/OYlSnK+GQNUf9iY0k8Cq3AUpPKgtWMHF0xlXQ25NLwzs0o
 MzDW0WPQNoy8iQI5j0ZVKR6+GNz57YyDByyu/+hLqW6GlCZe3J7SDc2IxjxiGN3fCJKX
 OgqGkOQvKCudih3K4UBFX2lVQdc8YFGJ+2yHTK0mS2R/eINjvwz+eC4rPU2EvqLUkMGB
 PnkAnC465YDPIgqCgC5xu7UFFdmxtjm/1xWT0vN/JSfNJmPtXZoH/bTNbE4n7rmJQdRw
 2Fig==
X-Forwarded-Encrypted: i=1;
 AL+hErFrT6PGsx6CqRgorpczCLA2PkN8gy01LxXwo/eAmvMl+AuYj0RaAhtGa1Mqzv7BE7g+9K1wr4jk8Io=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFKJtz4dXQLibsHnqSJwI/NZuvNkFvmdQFAxhsZDIdwlWnvJNXW
 10aVjCubEJCvzRwKSvQabNuM1lmatO+GJrFsvZaVJySwVpd60ryPjz3kKOS2CGOYg+s=
X-Gm-Gg: AZFdTZeNMolhl1HRi0Rv9nJz/zY0xt8z7Vdx8BE3q7G7XZYk+9OyyEB69Vk6YerlSDZ
 gGE4rvXf1GVPSLszpfG+TQUG9kAOnd3XzePDdc1TSzwoEVE3hzv6N77IJaAnfyGEUNNXUPW12lz
 shxRY/23CRpoPnyaO3QH10FVuyHUp6KFr7+rbtSEjUJS3y/+d5dwjdg28oUsh/RNHeYyj+BdpFR
 N8Pf1SNnwEEMTU/1iIeI5f1LPW8bsPM0O5899aNBsZC/kTAQL/IDUBboUlq1g7qvGq3MPI5T+LR
 n3xCHJfiF1N3gUoHpS11e9MzUPJPJtzq1YQuWp2R4Oek0jBCx/W28owIKqro3tONQWDmGxd10Av
 7SOXn/vjCKlWPz+Cz27/3dJf5D1XVfevweK7ZGFx/Q7/FDZKw9NSRpwGVGDZqF5RDhLA6/uDs2L
 VGSn4obkJIgD8lWr3KjEGYcWMWgUA+GRS69MV82ObdtrbFgwL6pqV4g5JNPqH1HhWTuONbJcNmL
 /BroiV/3UHEfhEQ1FJmYWf9PyhJo9XtCtZcasu+jGHpAowhM1m2X987/hyLGpwJILJNXTzHw7o9
 J8k/jJZTNEmvbQWUsbr4FRgK0lLtz20V1Q5bJG+SAWPcOHY3FfiQNkys6KD4KlqiFaEr80ydbTH
 yJ/jqUokctr+57El6PcMwAGmNt34wxl0LO96lTc1yjw==
X-Received: by 2002:a17:907:c28:b0:c56:b3da:c0d1 with SMTP id
 a640c23a62f3a-c59ea7f8808mr166361666b.19.1797951817212; 
 Tue, 22 Dec 2026 07:03:37 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl.
 [144.178.202.138]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a5ca64dsm249316066b.15.2026.12.22.07.03.36
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 07:03:36 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 16:03:36 +0100
Message-Id: <DNRCQ5Q4MMKY.38LNYYTQSFFY@fairphone.com>
From: "Luca Weiss" <luca.weiss@fairphone.com>
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>, "Luca Weiss"
 <luca.weiss@fairphone.com>
Cc: "Lee Jones" <lee@kernel.org>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley"
 <conor+dt@kernel.org>, "Stephen Boyd" <sboyd@kernel.org>, "Bjorn Andersson"
 <andersson@kernel.org>, "Konrad Dybcio" <konradybcio@kernel.org>, "Abel
 Vesa" <abelvesa@kernel.org>, "Neil Armstrong" <neil.armstrong@linaro.org>,
 "Dmitry Baryshkov" <lumag@kernel.org>, "Luca Ceresoli"
 <luca.ceresoli@bootlin.com>, "Robert Foss" <rfoss@kernel.org>, "Laurent
 Pinchart" <Laurent.pinchart@ideasonboard.com>, "Jernej Skrabec"
 <jernej.skrabec@gmail.com>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>,
 <~postmarketos/upstreaming@lists.sr.ht>, <phone-devel@vger.kernel.org>,
 <linux-arm-msm@vger.kernel.org>, <mfd@lists.linux.dev>,
 <devicetree@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2 5/8] drm/bridge: Add Pixelworks PX8618 bridge driver
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
 <20261222-px8618-v2-5-5b8052d07339@fairphone.com>
 <iahijfcpvnsszhovbcptezwluxd6w3eyo4rpmejbfin7oshw6w@4lxl5ksvnehe>
In-Reply-To: <iahijfcpvnsszhovbcptezwluxd6w3eyo4rpmejbfin7oshw6w@4lxl5ksvnehe>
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

On Tue Dec 22, 2026 at 3:51 PM CET, Dmitry Baryshkov wrote:
> On Tue, Dec 22, 2026 at 03:32:20PM +0100, Luca Weiss wrote:
>> Add a driver for the Pixelworks PX8618 IC, which sits between the SoC
>> and the display panel. It can support lots of functionality for various
>> kinds of 'display enhancements' and can be controlled via a one-wire
>> protocol (via the 'wakeup' GPIO) and via I2C for different
>> functionality.
>>=20
>> The basic version of the driver makes sure the resources are managed and
>> the chip gets enabled and disabled properly when the display panel is
>> turned on and off, to make sure the IC doesn't use power unnecessarily
>> while the panel is off. The chip gets kept in Analog Bypass (ABYP) mode
>> without further configuration.
>>=20
>> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
>> ---
>>  drivers/gpu/drm/bridge/Kconfig             |   8 +
>>  drivers/gpu/drm/bridge/Makefile            |   1 +
>>  drivers/gpu/drm/bridge/pixelworks-px8618.c | 227 ++++++++++++++++++++++=
+++++++
>>  3 files changed, 236 insertions(+)
>>=20
>> diff --git a/drivers/gpu/drm/bridge/Kconfig b/drivers/gpu/drm/bridge/Kco=
nfig
>> index 43f4e0cc9bd2..e970614e523f 100644
>> --- a/drivers/gpu/drm/bridge/Kconfig
>> +++ b/drivers/gpu/drm/bridge/Kconfig
>> @@ -297,6 +297,14 @@ config DRM_PARADE_PS8640
>>  	  The PS8640 is a high-performance and low-power
>>  	  MIPI DSI to eDP converter
>> =20
>> +config DRM_PIXELWORKS_PX8618
>> +	tristate "Pixelworks PX8618 DSI bridge"
>> +	depends on I2C
>> +	depends on OF
>> +	select DRM_KMS_HELPER
>> +	help
>> +	  Pixelworks PX8618 DSI bridge chip driver.
>> +
>>  config DRM_SAMSUNG_DSIM
>>  	tristate "Samsung MIPI DSIM bridge driver"
>>  	depends on COMMON_CLK
>> diff --git a/drivers/gpu/drm/bridge/Makefile b/drivers/gpu/drm/bridge/Ma=
kefile
>> index 15cc821d85b7..597c443da235 100644
>> --- a/drivers/gpu/drm/bridge/Makefile
>> +++ b/drivers/gpu/drm/bridge/Makefile
>> @@ -25,6 +25,7 @@ obj-$(CONFIG_DRM_NXP_PTN3460) +=3D nxp-ptn3460.o
>>  obj-$(CONFIG_DRM_OF_DISPLAY_MODE_BRIDGE) +=3D of-display-mode-bridge.o
>>  obj-$(CONFIG_DRM_PARADE_PS8622) +=3D parade-ps8622.o
>>  obj-$(CONFIG_DRM_PARADE_PS8640) +=3D parade-ps8640.o
>> +obj-$(CONFIG_DRM_PIXELWORKS_PX8618) +=3D pixelworks-px8618.o
>>  obj-$(CONFIG_DRM_SAMSUNG_DSIM) +=3D samsung-dsim.o
>>  obj-$(CONFIG_DRM_SIL_SII8620) +=3D sil-sii8620.o
>>  obj-$(CONFIG_DRM_SII902X) +=3D sii902x.o
>> diff --git a/drivers/gpu/drm/bridge/pixelworks-px8618.c b/drivers/gpu/dr=
m/bridge/pixelworks-px8618.c
>> new file mode 100644
>> index 000000000000..eb0ca8941a83
>> --- /dev/null
>> +++ b/drivers/gpu/drm/bridge/pixelworks-px8618.c
>> @@ -0,0 +1,227 @@
>> +// SPDX-License-Identifier: GPL-2.0
>> +/*
>> + * Copyright (c) 2026, Luca Weiss <luca.weiss@fairphone.com>
>> + */
>> +
>> +#include <linux/cleanup.h>
>> +#include <linux/clk.h>
>> +#include <linux/delay.h>
>> +#include <linux/err.h>
>> +#include <linux/gpio/consumer.h>
>> +#include <linux/i2c.h>
>> +#include <linux/iopoll.h>
>> +#include <linux/module.h>
>> +#include <linux/of.h>
>> +#include <linux/regulator/consumer.h>
>> +
>> +#include <drm/drm_atomic_state_helper.h>
>> +#include <drm/drm_bridge.h>
>> +
>> +struct px8618_bridge {
>> +	struct drm_bridge bridge;
>> +	struct device *dev;
>> +	struct gpio_desc *reset_gpio;
>> +	struct gpio_desc *wakeup_gpio; /* For 1-wire GPIO control */
>> +	struct gpio_desc *ready_gpio;
>> +	struct regulator *vdd;
>> +	struct clk *xin_clk;
>> +	bool enabled;
>> +};
>> +
>> +static struct px8618_bridge *bridge_to_px8618_bridge(struct drm_bridge =
*bridge)
>> +{
>> +	return container_of(bridge, struct px8618_bridge, bridge);
>> +}
>> +
>> +static int px8618_bridge_attach(struct drm_bridge *bridge,
>> +				struct drm_encoder *encoder,
>> +				enum drm_bridge_attach_flags flags)
>> +{
>> +	if (!(flags & DRM_BRIDGE_ATTACH_NO_CONNECTOR))
>> +		return -EINVAL;
>> +
>> +	struct drm_bridge *next_bridge __free(drm_bridge_put) =3D
>> +		of_drm_get_bridge_by_endpoint(bridge->of_node, 1, 0);
>> +	if (IS_ERR(next_bridge))
>> +		return PTR_ERR(next_bridge);
>
> Should it be using bridge->next_bridge for storing the bridge?

I'm really not sure what would be better.
This at least doesn't seem to be a requirement from the DRM core since
this works totally fine.

I also used this initially, but my clanker said the following:

> There is one refcounting subtlety to watch with storing the result in
> px->bridge.next_bridge inside .attach(): drm_bridge only calls
> drm_bridge_put(bridge->next_bridge) once in __drm_bridge_free() when
> px->bridge itself is destroyed, whereas drm_bridge_attach() already
> takes its own reference on the downstream bridge while attached. If
> .attach() runs more than once during the lifetime of px->bridge=E2=80=94f=
or
> instance, if a later MDSS component returns -EPROBE_DEFER during bind
> and unwinds the encoder chain, or across component
> unbind/rebind=E2=80=94assigning px->bridge.next_bridge again overwrites t=
he
> previous pointer and leaks that reference.
>=20
> Because px8618 does not use next_bridge outside
> px8618_bridge_attach(), keeping it as a local pointer with
> __free(drm_bridge_put) (which ignores ERR_PTR values in
> drm_bridge_put()) avoids any leak on re-attach, matching the upstream
> nwl-dsi conversion:

Regards
Luca
