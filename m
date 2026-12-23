Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64B98606A333
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 17:07:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=Qn4nUBVL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CB07210E752;
	Wed, 23 Dec 2026 17:06:55 +0000 (UTC)
Received: from sender6-op-o14.zoho.com (sender6-op-o14.zoho.com
 [165.173.180.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C7D3810E752
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 17:06:48 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; t=1798045601; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=leKIv8HsC1Xe5Zr/rK2tq67x4NFGPJtQbSdrcoiOQ4o488ELy/WQm0SWhZxD6K2VZBy5F0Sh4tBu4mId6n5qEdCEOgQdALHjPWZulPypaEXemT4fEUJbhDGOjOhXDoHAjIVpDedD7Vc8UBKpsgaEL/XFgZArG785oV6emgrjPMQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1798045601;
 h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=N/n0qXsNNuJhSANtS3Hfjp7FQ3Hybm72aSC836jskj8=; 
 b=hhp2x2wK4l9Qom1GmNiGs0WrCiugksBfQvESBu7NmOpDsqsjT7chnGBWHr91wbFFr3g6BvlQUOWRSWZcN2KcYaw6UlyXrpuyhhDTbXhXkv0vG6uEwjgyYdtZFb6FJ9OJLwrEdOyAnpr6u7QPxUU+oHExMrpzxP1fCVKjvkTJYiA=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=collabora.com;
 spf=pass  smtp.mailfrom=nicolas.frattaroli@collabora.com;
 dmarc=pass header.from=<nicolas.frattaroli@collabora.com>
DKIM-Signature: a=rsa-sha256;
 b=Qn4nUBVLgTB97FRvWhQf05wsfvQgyM1r6iDDSU+/O13ejjOKSxXq2eFfFc0ocFnoXWouin991HHVfrYTh7iXwMgcx5wuAWKQ4TLYpUJgATucuEjhcbiX7HMI1WR5bgRvENviD96YrrNp2Dr1irPbrFaXvR1ig6Z1JRYEWpA5378=;
 c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1;
 bh=N/n0qXsNNuJhSANtS3Hfjp7FQ3Hybm72aSC836jskj8=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798045596936244.15657417495163; 
 Wed, 23 Dec 2026 09:06:36 -0800 (PST)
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
Subject: Re: [PATCH v2 1/4] drm/bridge: synopsys: dw-hdmi-qp: Propagate the
 bus format to the bridge input
Date: Wed, 23 Dec 2026 18:06:28 +0100
Message-ID: <t2Q4iuKtTVe_1xb2exldCg@collabora.com>
In-Reply-To: <20261201-dw-hdmi-qp-bridge_attach-v2-1-a00c3e230898@gmail.com>
References: <20261201-dw-hdmi-qp-bridge_attach-v2-0-a00c3e230898@gmail.com>
 <20261201-dw-hdmi-qp-bridge_attach-v2-1-a00c3e230898@gmail.com>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tuesday, 1 December 2026 17:34:41 Central European Standard Time Joachim Eastwood via B4 Relay wrote:
> From: Joachim Eastwood <joachim.eastwood@gmail.com>
> 
> Propagate the output format to the input, so the negotiated format is
> available no matter what follows the bridge.

Why? Wouldn't the MEDIA_BUS_FMT_FIXED case already handle this case?

> There is no functional
> change when dw-hdmi-qp is the last bridge, as the glue already uses the
> output format in that case.
> 
> Signed-off-by: Joachim Eastwood <joachim.eastwood@gmail.com>
> ---
>  drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
> index 9842209288369..eed249aca1e23 100644
> --- a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
> +++ b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
> @@ -1026,6 +1026,7 @@ static void dw_hdmi_qp_bridge_hpd_disable(struct drm_bridge *bridge)
>  
>  static const struct drm_bridge_funcs dw_hdmi_qp_bridge_funcs = {
>  	.atomic_get_output_bus_fmts = drm_atomic_helper_bridge_get_hdmi_output_bus_fmts,
> +	.atomic_get_input_bus_fmts = drm_atomic_helper_bridge_propagate_bus_fmt,
>  	.atomic_duplicate_state = drm_atomic_helper_bridge_duplicate_state,
>  	.atomic_destroy_state = drm_atomic_helper_bridge_destroy_state,
>  	.atomic_create_state = drm_atomic_helper_bridge_create_state,
> 
> 




