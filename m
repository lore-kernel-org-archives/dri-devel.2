Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 885E4606A333
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 08:54:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=e49Md8Ir
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D8A8F10E309;
	Wed, 23 Dec 2026 08:53:56 +0000 (UTC)
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7EC9910E309
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 08:53:50 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id B02AB4E41A86;
 Wed, 23 Dec 2026 08:53:48 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 691646088F;
 Wed, 23 Dec 2026 08:53:48 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id D9C38103C1255; Wed, 23 Dec 2026 09:53:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1798016027; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=ue+TPEh1bO2s5I94+h8nkpHZAhv1u3Yj+1I6zPi/Tp8=;
 b=e49Md8IrOdSg9PB77q9CeXP02PPpM8/kYqVOgABwHSZaLzBU9NjOmPSaIszCWGajf5Ras6
 fEsaqKX3xp6M2IUKPji1fDOM4vjxyENyrSVNaPrRrDEPmi49/Hgeu8rIVLnIS5FCbwBhWZ
 NluePud3hVssEH2/qhCQt3POj1b4FburpYcAJJCqqUpL3gbVFK64p4Ei+uQ0R5Og4uBFjv
 joGvEizALacIWvgLjAV2jyQSEwDHW7n1pI+4i4sxWBqJ9NuLF9o2pI1maBuZD6dOKP6Kmf
 2t5/4DclS9coTzdqLdFDF+/vy6Ij+sHRKPCzspbpe6r5kJwttlyeDWm6cYFTaw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 2/4] drm/bridge: Add THine THC63LVD827 LVDS encoder
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Francesco Dolcini <francesco@dolcini.it>
Cc: Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 Francesco Dolcini <francesco.dolcini@toradex.com>, 
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org
In-Reply-To: <20261005095006.20290-3-francesco@dolcini.it>
References: <20261005095006.20290-1-francesco@dolcini.it>
 <20261005095006.20290-3-francesco@dolcini.it>
Date: Wed, 23 Dec 2026 09:53:25 +0100
Message-Id: <179801600542.362218.6537892466919144026.b4-review@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Francesco,

> Add THC63LVD827 DPI to LVDS bridge driver. The driver supports
> configuring the LVDS data mapping. As of now only single link LVDS is
> supported, dual link support can be added if/when needed.
>
> Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>

[...]

> +static void thc63lvd827_atomic_pre_enable(struct drm_bridge *bridge,
> +					  struct drm_atomic_commit *state)

It would make sense to call this variable 'commit', not 'state', for new
code.

[...]

> +{
> +	struct thc63lvd827 *thc63lvd827 = bridge_to_thc63lvd827(bridge);
> +	const struct drm_bridge_state *bridge_state;
> +	int b6b8_val, map_val, ret;
> +
> +	ret = regulator_bulk_enable(ARRAY_SIZE(thc63lvd827_supplies),
> +				    thc63lvd827->supplies);
> +	if (ret) {
> +		dev_err(thc63lvd827->dev, "failed to enable regulators: %d\n", ret);
> +		return;
> +	}
> +
> +	bridge_state = drm_atomic_get_new_bridge_state(state, bridge);
> +
> +	/*
> +	 * 6B/8B: H = 6-bit (21-bit) mode, L = 8-bit (27-bit) mode.
> +	 * MAP: H = Mapping Mode 1, L = Mapping Mode 2.
> +	 */
> +	switch (bridge_state->output_bus_cfg.format) {
> +	case MEDIA_BUS_FMT_RGB666_1X7X3_SPWG:
> +		b6b8_val = 1;
> +		map_val = 1;
> +		break;
> +	case MEDIA_BUS_FMT_RGB888_1X7X4_JEIDA:
> +		b6b8_val = 0;
> +		map_val = 1;
> +		break;
> +	default:
> +	case MEDIA_BUS_FMT_RGB888_1X7X4_SPWG:
> +		b6b8_val = 0;
> +		map_val = 0;
> +		break;
> +	}
> +
> +	gpiod_set_value_cansleep(thc63lvd827->b6b8_gpio, b6b8_val);
> +	gpiod_set_value_cansleep(thc63lvd827->map_gpio, map_val);
> +	gpiod_set_value_cansleep(thc63lvd827->pd_gpio, 0);
> +}
> +
> +static void thc63lvd827_atomic_post_disable(struct drm_bridge *bridge,
> +					    struct drm_atomic_commit *state)
> +{
> +	struct thc63lvd827 *thc63lvd827 = bridge_to_thc63lvd827(bridge);
> +	int ret;
> +
> +	gpiod_set_value_cansleep(thc63lvd827->pd_gpio, 1);
> +
> +	ret = regulator_bulk_disable(ARRAY_SIZE(thc63lvd827_supplies),
> +				     thc63lvd827->supplies);

If regulator_bulk_enable() fails in pre_enable, you cannot call
_bulk_disable().

The only simple solution that comes to mind is keeping track of the state
with a bool.

With these two issues fixed, this patch looks good.

Luca

-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

