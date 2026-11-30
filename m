Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5848606A327
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 17:30:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=1DaKhth4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 33CC710F2C0;
	Mon, 30 Nov 2026 17:30:43 +0000 (UTC)
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BF30C10E90F
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 17:30:36 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 133A64E41820;
 Mon, 30 Nov 2026 17:30:34 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id D1B236007C;
 Mon, 30 Nov 2026 17:30:33 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 877E811EA01E3; Mon, 30 Nov 2026 18:30:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796059828; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=yzFyPbxJ6UmOmHLw86Jj80qi2959/J7Vx1FNdTJBURg=;
 b=1DaKhth4Qa6jqIuwU5NjN7IBcNHPKDEQhPvgbikfEvwGPf6yxMTl74WFOc7Mh6okDGgo2W
 gsbZzTbxp0/tkIHfRJhHYqUmdn7a35/kY804tdswAA4Oi/mjw3RiCW9NlCC6tMPIQOIrgE
 H6HRw97Fs5J9ZRPf031AxBzFryV8uEyFz+TOk74r01uoqCiRXaSm1KVEjglzemroDCuGiV
 0xWNardDy7baY6qzZ2iKdqAzXcxK4F6YJ83R6em3zQN0G1J7Sl1tuGn+9Pkwnt98DUdP1q
 LrXLInWZQxILKQI1lmAVUDOdk4p6l7dfyF29ddDx6lxt8F2VokV/onHd1ShXnA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5 1/2] drm/komeda: Use the bridge connector
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Luo Liu <Luo.Liu@cixtech.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Liviu Dudau <liviu.dudau@arm.com>, Russell King <linux@armlinux.org.uk>, 
 dri-devel@lists.freedesktop.org, Ayan Halder <Ayan.Halder@arm.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Kory Maincent <kory.maincent@bootlin.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, linux-kernel@vger.kernel.org, 
 cix-kernel-upstream@cixtech.com, Wuyi.Shen@cixtech.com
In-Reply-To: <20261130115213.843515-2-Luo.Liu@cixtech.com>
References: <20261130115213.843515-1-Luo.Liu@cixtech.com>
 <20261130115213.843515-2-Luo.Liu@cixtech.com>
Date: Mon, 30 Nov 2026 18:30:14 +0100
Message-Id: <179605981489.15431.7423904477627385419.b4-review@b4>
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Luo,

> Bridges following the new DRM bridge model no longer create a connector
> themselves: the display driver has to attach them with
> DRM_BRIDGE_ATTACH_NO_CONNECTOR and create one connector for the whole
> chain with drm_bridge_connector_init().
>
> Convert komeda to that model, so it keeps working with bridges that
> have moved to the new one. The bridges komeda binds to in mainline
> support connector-less attach, so boards using them are unaffected.

You say all those bridges support connector-less attach. But I only found
one such bridge bound in mainline dts files, that's the tda998x, and v4
patch 4 (which you are correctly sending separately now) is "tda998x: fix
DRM_BRIDGE_ATTACH_NO_CONNECTOR support". So does this patch depend on the
tda998x fix patch?

> Select DRM_BRIDGE_CONNECTOR for drm_bridge_connector_init() and
> DRM_DISPLAY_HELPER, as the bridge connector is only visible when the
> display helper is enabled.
>
> Signed-off-by: Luo Liu <Luo.Liu@cixtech.com>

...

> --- a/drivers/gpu/drm/arm/display/komeda/komeda_crtc.c
> +++ b/drivers/gpu/drm/arm/display/komeda/komeda_crtc.c
> @@ -15,6 +15,7 @@
>  #include <drm/drm_print.h>
>  #include <drm/drm_vblank.h>
>  #include <drm/drm_bridge.h>
> +#include <drm/drm_bridge_connector.h>
>  #include <drm/drm_panel.h>
>
>  #include "komeda_dev.h"
> @@ -617,6 +618,7 @@ static int komeda_attach_bridge(struct device *dev,
>  				struct drm_encoder *encoder)
>  {
>  	struct drm_device *drm = encoder->dev;
> +	struct drm_connector *connector;
>  	struct drm_bridge *bridge;
>  	int err;
>
> @@ -626,12 +628,22 @@ static int komeda_attach_bridge(struct device *dev,
>  		return dev_err_probe(dev, PTR_ERR(bridge), "remote bridge not found for pipe: %s\n",
>  				     of_node_full_name(pipe->of_node));
>
> -	err = drm_bridge_attach(encoder, bridge, NULL, 0);
> -	if (err)
> +	err = drm_bridge_attach(encoder, bridge, NULL,
> +				DRM_BRIDGE_ATTACH_NO_CONNECTOR);
> +	if (err) {
>  		drm_err(drm, "bridge_attach() failed for pipe: %s\n",
>  			of_node_full_name(pipe->of_node));
> +		return err;
> +	}

Please add a patch to switch to dev_err_probe() before this one, in the
same series. As I see this function is only called by the probe function,
through a fairly long call chain.

> +       connector = drm_bridge_connector_init(drm, encoder);
> +       if (IS_ERR(connector)) {
> +               drm_err(drm, "bridge connector init failed for pipe: %s\n",
> +                       of_node_full_name(pipe->of_node));
> +               return PTR_ERR(connector);
> +       }

Here too, use dev_err_probe().

Otherwise looks good.

Luca

-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

