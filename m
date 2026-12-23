Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA799606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 17:41:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=dr4wBTp2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 20D0D10E059;
	Wed, 23 Dec 2026 17:41:18 +0000 (UTC)
Received: from sender6-op-o10.zoho.com (sender6-op-o10.zoho.com
 [165.173.180.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DA0ED10E059
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 17:41:11 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; t=1798046765; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=DTvX/yIEdo8O202+tAhmG9H4cKP+sOILO3kO/WagPVHRl6y2VNdOnXQPaxaV7MsSgeqJMexwAgYKV2mAPPeyy9g9XmAAvEp05PtP7iriAZqikglSl41nDktbEevpzKCiAsVKjBF0p66TzQNAb+4UFB/5veCGh43c8UJTj6COCJw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1798046765;
 h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=U4bsassMF8NNWNSXMwaIwXr/T76xbJ1Bcbc8PTWxG6c=; 
 b=Lk0me+oOHTQgk3yAmN23t84MrcbUEIsZGPZegINuz3PDPcIgoczq/tF+cye+zMulVbqNF2lzxVm6KBs3yY3zmQlCkc8JM4H5xl5lLpheQ8qFF99BgPRWBm8jFG5l8pUoRZSkTukBWpaEFDoCSZgNEHIBfhCopa7dbONs9Bt6n9c=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=collabora.com;
 spf=pass  smtp.mailfrom=nicolas.frattaroli@collabora.com;
 dmarc=pass header.from=<nicolas.frattaroli@collabora.com>
DKIM-Signature: a=rsa-sha256;
 b=dr4wBTp2qJ+lw2UMQRuxS9O2gxeEB5jpTVOMLF6TdDneQElR9dZcj7eLYPHih9JSnNhDgY26J+j+7dMYs8UX1Ow7gX6hMoKdyWgz9MrX8GwsEvooMoNhtifEtZkd4caB80G2YU8LGMPNFtrK7+3vanKoe39r0Vy+pBlUhD02/GY=;
 c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1;
 bh=U4bsassMF8NNWNSXMwaIwXr/T76xbJ1Bcbc8PTWxG6c=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 179804676273733.47694277982714;
 Wed, 23 Dec 2026 09:26:02 -0800 (PST)
From: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
To: Sandy Huang <hjc@rock-chips.com>,
 Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>,
 Andy Yan <andyshrk@163.com>, Neil Armstrong <neil.armstrong@linaro.org>,
 Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Alexey Charkov <alchark@gmail.com>,
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
 Dmitry Baryshkov <lumag@kernel.org>, joachim.eastwood@gmail.com
Cc: dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 Joachim Eastwood <joachim.eastwood@gmail.com>
Subject: Re: [PATCH v2 2/4] drm/bridge: synopsys: dw-hdmi-qp: Attach the next
 bridge in the chain
Date: Wed, 23 Dec 2026 18:25:55 +0100
Message-ID: <2ipmidVaTPeMzhICxvxcVA@collabora.com>
In-Reply-To: <20261201-dw-hdmi-qp-bridge_attach-v2-2-a00c3e230898@gmail.com>
References: <20261201-dw-hdmi-qp-bridge_attach-v2-0-a00c3e230898@gmail.com>
 <20261201-dw-hdmi-qp-bridge_attach-v2-2-a00c3e230898@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tuesday, 1 December 2026 17:34:42 Central European Standard Time Joachim Eastwood via B4 Relay wrote:
> From: Joachim Eastwood <joachim.eastwood@gmail.com>
> 
> Implement the drm_bridge_funcs attach function so dw-hdmi-qp will attach
> to the next bridge in the chain. This will allow the properties on the
> next bridge be used. In the case of hdmi-connector this will make
> properties like ddc-i2c-bus and hpd-gpios can override the on-chip
> functions in dw-hdmi-qp.
> 
> Select DRM_DISPLAY_CONNECTOR to ensure the functionality is present.
> 
> Signed-off-by: Joachim Eastwood <joachim.eastwood@gmail.com>
> ---
>  drivers/gpu/drm/bridge/synopsys/Kconfig      |  1 +
>  drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c | 30 ++++++++++++++++++++++++++++
>  2 files changed, 31 insertions(+)
> 
> diff --git a/drivers/gpu/drm/bridge/synopsys/Kconfig b/drivers/gpu/drm/bridge/synopsys/Kconfig
> index a46df7583bcf9..16360325c50fb 100644
> --- a/drivers/gpu/drm/bridge/synopsys/Kconfig
> +++ b/drivers/gpu/drm/bridge/synopsys/Kconfig
> @@ -55,6 +55,7 @@ config DRM_DW_HDMI_CEC
>  
>  config DRM_DW_HDMI_QP
>  	tristate
> +	select DRM_DISPLAY_CONNECTOR
>  	select DRM_DISPLAY_HDMI_HELPER
>  	select DRM_DISPLAY_HDMI_STATE_HELPER
>  	select DRM_DISPLAY_HELPER
> diff --git a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
> index eed249aca1e23..200229e5d9afc 100644
> --- a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
> +++ b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
> @@ -16,6 +16,7 @@
>  #include <linux/module.h>
>  #include <linux/mutex.h>
>  #include <linux/of.h>
> +#include <linux/of_graph.h>
>  
>  #include <drm/bridge/dw_hdmi_qp.h>
>  #include <drm/display/drm_hdmi_helper.h>
> @@ -39,6 +40,9 @@
>  #define DDC_CI_ADDR		0x37
>  #define DDC_SEGMENT_ADDR	0x30
>  
> +/* OF graph port carrying the output towards the HDMI connector */
> +#define DW_HDMI_QP_OUTPUT_PORT	1
> +
>  struct dw_hdmi_qp_i2c {
>  	struct i2c_adapter	adap;
>  
> @@ -1024,7 +1028,33 @@ static void dw_hdmi_qp_bridge_hpd_disable(struct drm_bridge *bridge)
>  		hdmi->phy.ops->disable_hpd(hdmi, hdmi->phy.data);
>  }
>  
> +static int dw_hdmi_qp_bridge_attach(struct drm_bridge *bridge,
> +				    struct drm_encoder *encoder,
> +				    enum drm_bridge_attach_flags flags)
> +{
> +	struct dw_hdmi_qp *hdmi = bridge->driver_private;
> +	struct device_node *remote __free(device_node) =
> +		of_graph_get_remote_node(hdmi->dev->of_node,
> +					 DW_HDMI_QP_OUTPUT_PORT, -1);
> +
> +	/*
> +	 * The HDMI connector node is optional. When present, chain its bridge

Is it? rockchip,rk3588-dw-hdmi-qp.yaml, ports property. required.

Besides, wouldn't you want to act on the DRM_BRIDGE_ATTACH_NO_CONNECTOR flag?

What's the actual thing you're trying to solve here? It seems to involve hpd
and ddc properties on the connector rather than the dw_hdmi_qp bridge, but I'd
like to know why they're there.

> +	 * so that properties such as ddc-i2c-bus, hpd-gpios and supplies are
> +	 * honoured by the DRM bridge connector.
> +	 */
> +	if (!remote)
> +		return 0;
> +
> +	struct drm_bridge *next_bridge __free(drm_bridge_put) =
> +		of_drm_find_and_get_bridge(remote);
> +	if (!next_bridge)
> +		return -EPROBE_DEFER;
> +
> +	return drm_bridge_attach(encoder, next_bridge, bridge, flags);
> +}
> +
>  static const struct drm_bridge_funcs dw_hdmi_qp_bridge_funcs = {
> +	.attach = dw_hdmi_qp_bridge_attach,
>  	.atomic_get_output_bus_fmts = drm_atomic_helper_bridge_get_hdmi_output_bus_fmts,
>  	.atomic_get_input_bus_fmts = drm_atomic_helper_bridge_propagate_bus_fmt,
>  	.atomic_duplicate_state = drm_atomic_helper_bridge_duplicate_state,
> 
> 




