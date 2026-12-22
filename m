Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87582606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 15:17:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=DiOTVfWe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E572D10E052;
	Tue, 22 Dec 2026 15:17:22 +0000 (UTC)
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com
 [209.85.218.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5109310E052
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 15:17:17 +0000 (UTC)
Received: by mail-ej1-f42.google.com with SMTP id
 a640c23a62f3a-c59a1620ef2so155461166b.1
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 07:17:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=fairphone.com; s=fair; t=1797952636; x=1798557436; darn=lists.freedesktop.org;
 h=in-reply-to:references:cc:to:from:subject:message-id:date
 :content-type:content-transfer-encoding:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=eHfBm1aoMDjwXJWEZoer/sJ2oDyz2U6dNbh2TMa1Qp4=;
 b=DiOTVfWe5pgkLoPrq50dIIelYyARkHPHCl65z4ip6Xlikk9Cy8oKFLsDeYEMYJsmaV
 VaHcHgI7Sh1q/0nytnupA5pAIB3KMqJBh1CW5CjTRqagk78LAlsd7+lPCThS4+UJwZ20
 pYh6QRKrmyCBy7944tUJlSq7GNfpkIWcFnEWZS6FF0zkUQ+yIq/nUw+0Q/H7Vj8+JLAP
 f4ONsX14ov9d8AXDQcrptvldY/Q+Y/2zP9DPHteoiW4Pg/eVU+dFdRAHCW3O8/vSx82V
 qqOCgyt8TdSi+eZZ8Y9NWFJdHh/Tbkg2xV+uHmOFV+s/uAahLG4ZDqwpJ34qdORyxjMw
 ldAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797952636; x=1798557436;
 h=in-reply-to:references:cc:to:from:subject:message-id:date
 :content-type:content-transfer-encoding:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=eHfBm1aoMDjwXJWEZoer/sJ2oDyz2U6dNbh2TMa1Qp4=;
 b=g9MpriTh65pcl3J1FhsvaLoMdCnnh7yfIaVROO1Z72bOIg59AnlJQuqvkrgCUUnFxB
 QB2jqtfKKpz2jxBovM0lrw+/WhIhQ2N1OfcIhXMGDX5EKo1vbL3QB95QDPTItrK3Fa8A
 7jG13/KJf+o7MEicZwWzrYLz8oLxxB8GC+yaLxDQY0e7waCYyv8Vadu1AgDHOfVMsRSh
 Qpd+6I/XZykLnilejeEusFXPWXexcJrFrgqC25v9xyd5DgYtaiT3XxeOp+Z7g0YxpRjS
 Gni+A0nIOLPUp6LZPoJNsjBBzFVvgXknkdwIgIHvwvw4bDofrm/QCyE1fClE0Hgo3hDT
 TWnw==
X-Forwarded-Encrypted: i=1;
 AL+hErGGSHScx3nPdSaB7OwArlaYzLLIy9g1TVRR1SeMMZg5s/AM6LKy900tOn9hU2WOHuvwevjXC3c3G4A=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFG11F4WO65XG60R3kiW6ui8rH6usdrWzH7NW4SyZX/z51Ta0B6
 usBPkJnaqAWgm46QRoqDFqazAQF4VMZWs4kb3ycYuC/VcT3U82WKUsaSApfrwgPLjbQ=
X-Gm-Gg: AZFdTZcp3OXVUReNKzHhIbIF2Rgu1pedrNkmcY7ixn9vbRFiIVzjwLElmhiOezye9cZ
 7OvTVkKgX847gOwzsjifbRTCxctAODffjwVCf5Gy1lUxUjnxGsIvhnjDOf8gwXbYZifxrUiu2eY
 ZwDyBh1KQhrAFKOnB+ohY3gpEF813aYNnVH/RkJm3YuBZIIGGbH7XA3UcYsroJHoQBqhwiSwqD8
 7jkCdy1Yely0z23wv3a+jgJCwnu8QUGvpyjXOZOjg+6gvGHNcdcw6X87SlytpdncFgBfVScUvUf
 UqsjARGcVFu2YaKu98TBPtPd31Gl90c/Q+yd/Z6w4viREFGINDTW0FCuzNR80qaXhPGB7+7/Wbx
 gGnJ93H4tjnK1JUws7tQ7wEwsKZQUIouWko62/Y7dhiWtO8EMwJ5IMWdeS7zttaLtDjkOwkvjsi
 zzfemG46Ls15X/RKeLkcHfQVlRE1GkwsRoDsOhM9EfssRw0O5UFC70wza05J6DgAzSMo5VsEqNF
 lSrHSvCLejgDIxgJb1FAOKBmoii+67TS5POO9ZglkNRbhTRpJZb8BXA8+hUuMkEoGh2PBN21XbB
 CufmljuF4rVNrUOD0Y9+mupQ1BV97hekJ11OuIDVt5J2LCZ9gNDpqWPxa6JoiXgGZgQiyBcJsys
 jR5HgPlGdcs6Nl+3okVo=
X-Received: by 2002:a17:907:ea8:b0:c56:710c:8d3e with SMTP id
 a640c23a62f3a-c59ea80ec85mr168447766b.30.1797952635663; 
 Tue, 22 Dec 2026 07:17:15 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl.
 [144.178.202.138]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a5cb4bcsm254190166b.25.2026.12.22.07.17.14
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 07:17:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 16:17:14 +0100
Message-Id: <DNRD0LNYYSRC.3A2JH6OFHGVWS@fairphone.com>
Subject: Re: [PATCH v2 5/8] drm/bridge: Add Pixelworks PX8618 bridge driver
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
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
 <20261222-px8618-v2-5-5b8052d07339@fairphone.com>
 <iahijfcpvnsszhovbcptezwluxd6w3eyo4rpmejbfin7oshw6w@4lxl5ksvnehe>
 <DNRCQ5Q4MMKY.38LNYYTQSFFY@fairphone.com>
 <pok3spiklgcyp6j7wrenzhzelnnujmtlthmt3pb25hkr2h7kv3@7eabs3mb427q>
In-Reply-To: <pok3spiklgcyp6j7wrenzhzelnnujmtlthmt3pb25hkr2h7kv3@7eabs3mb427q>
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

On Tue Dec 22, 2026 at 4:12 PM CET, Dmitry Baryshkov wrote:
> On Tue, Dec 22, 2026 at 04:03:36PM +0100, Luca Weiss wrote:
>> On Tue Dec 22, 2026 at 3:51 PM CET, Dmitry Baryshkov wrote:
>> > On Tue, Dec 22, 2026 at 03:32:20PM +0100, Luca Weiss wrote:
>> >> Add a driver for the Pixelworks PX8618 IC, which sits between the SoC
>> >> and the display panel. It can support lots of functionality for vario=
us
>> >> kinds of 'display enhancements' and can be controlled via a one-wire
>> >> protocol (via the 'wakeup' GPIO) and via I2C for different
>> >> functionality.
>> >>=20
>> >> The basic version of the driver makes sure the resources are managed =
and
>> >> the chip gets enabled and disabled properly when the display panel is
>> >> turned on and off, to make sure the IC doesn't use power unnecessaril=
y
>> >> while the panel is off. The chip gets kept in Analog Bypass (ABYP) mo=
de
>> >> without further configuration.
>> >>=20
>> >> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
>> >> ---
>> >>  drivers/gpu/drm/bridge/Kconfig             |   8 +
>> >>  drivers/gpu/drm/bridge/Makefile            |   1 +
>> >>  drivers/gpu/drm/bridge/pixelworks-px8618.c | 227 +++++++++++++++++++=
++++++++++
>> >>  3 files changed, 236 insertions(+)
>> >>=20
>> >> diff --git a/drivers/gpu/drm/bridge/Kconfig b/drivers/gpu/drm/bridge/=
Kconfig
>> >> index 43f4e0cc9bd2..e970614e523f 100644
>> >> --- a/drivers/gpu/drm/bridge/Kconfig
>> >> +++ b/drivers/gpu/drm/bridge/Kconfig
>> >> @@ -297,6 +297,14 @@ config DRM_PARADE_PS8640
>> >>  	  The PS8640 is a high-performance and low-power
>> >>  	  MIPI DSI to eDP converter
>> >> =20
>> >> +config DRM_PIXELWORKS_PX8618
>> >> +	tristate "Pixelworks PX8618 DSI bridge"
>> >> +	depends on I2C
>> >> +	depends on OF
>> >> +	select DRM_KMS_HELPER
>> >> +	help
>> >> +	  Pixelworks PX8618 DSI bridge chip driver.
>> >> +
>> >>  config DRM_SAMSUNG_DSIM
>> >>  	tristate "Samsung MIPI DSIM bridge driver"
>> >>  	depends on COMMON_CLK
>> >> diff --git a/drivers/gpu/drm/bridge/Makefile b/drivers/gpu/drm/bridge=
/Makefile
>> >> index 15cc821d85b7..597c443da235 100644
>> >> --- a/drivers/gpu/drm/bridge/Makefile
>> >> +++ b/drivers/gpu/drm/bridge/Makefile
>> >> @@ -25,6 +25,7 @@ obj-$(CONFIG_DRM_NXP_PTN3460) +=3D nxp-ptn3460.o
>> >>  obj-$(CONFIG_DRM_OF_DISPLAY_MODE_BRIDGE) +=3D of-display-mode-bridge=
.o
>> >>  obj-$(CONFIG_DRM_PARADE_PS8622) +=3D parade-ps8622.o
>> >>  obj-$(CONFIG_DRM_PARADE_PS8640) +=3D parade-ps8640.o
>> >> +obj-$(CONFIG_DRM_PIXELWORKS_PX8618) +=3D pixelworks-px8618.o
>> >>  obj-$(CONFIG_DRM_SAMSUNG_DSIM) +=3D samsung-dsim.o
>> >>  obj-$(CONFIG_DRM_SIL_SII8620) +=3D sil-sii8620.o
>> >>  obj-$(CONFIG_DRM_SII902X) +=3D sii902x.o
>> >> diff --git a/drivers/gpu/drm/bridge/pixelworks-px8618.c b/drivers/gpu=
/drm/bridge/pixelworks-px8618.c
>> >> new file mode 100644
>> >> index 000000000000..eb0ca8941a83
>> >> --- /dev/null
>> >> +++ b/drivers/gpu/drm/bridge/pixelworks-px8618.c
>> >> @@ -0,0 +1,227 @@
>> >> +// SPDX-License-Identifier: GPL-2.0
>> >> +/*
>> >> + * Copyright (c) 2026, Luca Weiss <luca.weiss@fairphone.com>
>> >> + */
>> >> +
>> >> +#include <linux/cleanup.h>
>> >> +#include <linux/clk.h>
>> >> +#include <linux/delay.h>
>> >> +#include <linux/err.h>
>> >> +#include <linux/gpio/consumer.h>
>> >> +#include <linux/i2c.h>
>> >> +#include <linux/iopoll.h>
>> >> +#include <linux/module.h>
>> >> +#include <linux/of.h>
>> >> +#include <linux/regulator/consumer.h>
>> >> +
>> >> +#include <drm/drm_atomic_state_helper.h>
>> >> +#include <drm/drm_bridge.h>
>> >> +
>> >> +struct px8618_bridge {
>> >> +	struct drm_bridge bridge;
>> >> +	struct device *dev;
>> >> +	struct gpio_desc *reset_gpio;
>> >> +	struct gpio_desc *wakeup_gpio; /* For 1-wire GPIO control */
>> >> +	struct gpio_desc *ready_gpio;
>> >> +	struct regulator *vdd;
>> >> +	struct clk *xin_clk;
>> >> +	bool enabled;
>> >> +};
>> >> +
>> >> +static struct px8618_bridge *bridge_to_px8618_bridge(struct drm_brid=
ge *bridge)
>> >> +{
>> >> +	return container_of(bridge, struct px8618_bridge, bridge);
>> >> +}
>> >> +
>> >> +static int px8618_bridge_attach(struct drm_bridge *bridge,
>> >> +				struct drm_encoder *encoder,
>> >> +				enum drm_bridge_attach_flags flags)
>> >> +{
>> >> +	if (!(flags & DRM_BRIDGE_ATTACH_NO_CONNECTOR))
>> >> +		return -EINVAL;
>> >> +
>> >> +	struct drm_bridge *next_bridge __free(drm_bridge_put) =3D
>> >> +		of_drm_get_bridge_by_endpoint(bridge->of_node, 1, 0);
>> >> +	if (IS_ERR(next_bridge))
>> >> +		return PTR_ERR(next_bridge);
>> >
>> > Should it be using bridge->next_bridge for storing the bridge?
>>=20
>> I'm really not sure what would be better.
>> This at least doesn't seem to be a requirement from the DRM core since
>> this works totally fine.
>>=20
>> I also used this initially, but my clanker said the following:
>>=20
>> > There is one refcounting subtlety to watch with storing the result in
>> > px->bridge.next_bridge inside .attach(): drm_bridge only calls
>> > drm_bridge_put(bridge->next_bridge) once in __drm_bridge_free() when
>> > px->bridge itself is destroyed, whereas drm_bridge_attach() already
>> > takes its own reference on the downstream bridge while attached. If
>> > .attach() runs more than once during the lifetime of px->bridge=E2=80=
=94for
>> > instance, if a later MDSS component returns -EPROBE_DEFER during bind
>> > and unwinds the encoder chain, or across component
>> > unbind/rebind=E2=80=94assigning px->bridge.next_bridge again overwrite=
s the
>> > previous pointer and leaks that reference.
>
> That was my second question, why can't it be resolved in probe()? I
> think current code would leak references to the next bridge.

On FP5 this does work fine indeed, but on FP4 it got stuck in
-EPROBE_DEFER. Seems because FP5 also has mdss_dp enabled, some piece of
code is letting this probe and resolving the cycle.

Moving this to bridge_attach resolved this deadlock and made it probe on
both devices.

(In case it's useful, again, clanker output from debugging this, I
honestly haven't verified this)

> Why It Deadlocks on FP4 (and Worked on FP5) Here is the cycle
> occurring during probe:
>=20
> * px8618 defers before registering its bridge: px8618_bridge_probe()
> calls devm_drm_of_get_bridge() for port@1 before calling
> devm_drm_bridge_add(), so if the panel hasn't probed yet, 5-0026
> defers with "Failed to acquire drm_bridge" while leaving px->bridge
> unregistered.
>=20
> * hx83112a registers its panel, then attaches to DSI: hx83112a_probe()
> calls drm_panel_add(&ctx->panel) and immediately calls
> mipi_dsi_attach() (or devm_mipi_dsi_attach()), which invokes
> dsi_host_attach() -> dsi_dev_attach() -> component_add().
>=20
> * component_add() synchronously triggers MDSS bind on FP4: On FP5
> (QCM6490), another MDSS sub-component (likely DisplayPort or DPU)
> hasn't registered yet when the panel attaches, so component_add()
> returns 0 immediately and leaves the panel registered for px8618's
> next retry. On FP4 (SM7225), the other MDSS components have likely
> already probed, making ae94000.dsi the final component;
> component_add() then synchronously calls
> try_to_bring_up_aggregate_device() -> msm_drm_bind() ->
> msm_dsi_manager_ext_bridge_init(), which looks up mdss_dsi0's remote
> bridge (px8618) and fails with -EPROBE_DEFER because px->bridge still
> isn't registered.
>=20
> * hx83112a unregisters its panel on failure: That -EPROBE_DEFER
> propagates back out of mipi_dsi_attach() ("Failed to attach to DSI
> host"), causing hx83112a_probe()'s error path to call
> drm_panel_remove(&ctx->panel) before returning -EPROBE_DEFER=E2=80=94so t=
he
> panel is gone again when px8618 retries
