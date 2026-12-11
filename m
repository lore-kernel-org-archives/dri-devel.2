Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1015606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 04:36:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=FhWEIl2R
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0AF2C10E0C7;
	Fri, 11 Dec 2026 04:36:36 +0000 (UTC)
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com
 [213.167.242.64])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4E69310E0C7
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 04:36:29 +0000 (UTC)
Received: from killaraus.ideasonboard.com (p7838222-ipoefx.ipoe.ocn.ne.jp
 [123.225.39.221])
 by perceval.ideasonboard.com (Postfix) with ESMTPSA id 7E961C14;
 Fri, 11 Dec 2026 05:33:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
 s=mail; t=1796963622;
 bh=6BzgYWOxPidCsASeFZ6SigT7lR6fCKy2WVYSlj3y+fw=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
 b=FhWEIl2RugfnugEj8U7IyxYv2xBWxgcQr6PxIb9mzRBjI4uQd/8r5nvrgkAVo3J0/
 wkvF1JMU3ODctSzcHHNCcc1geVqcXDSYsNTGfInias0NJee/F8ngCm6DH4WPfKRXSB
 v9NBlJ38bcTV2NoSqCJNw+d31z5AS7NbbD+smt0U=
Date: Fri, 11 Dec 2026 13:36:23 +0900
From: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: Marek Szyprowski <m.szyprowski@samsung.com>
Cc: dri-devel@lists.freedesktop.org,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Subject: Re: [PATCH] drm/bridge: Create the private object state before
 calling attach
Message-ID: <20261211043623.GB1693850@killaraus.ideasonboard.com>
References: <CGME20261210160656eucas1p273663e3afc0527f3c23d9e29e8a9bba7@eucas1p2.samsung.com>
 <20261210160647.410525-1-m.szyprowski@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261210160647.410525-1-m.szyprowski@samsung.com>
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
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Marek,

On Thu, Dec 10, 2026 at 05:06:45PM +0100, Marek Szyprowski wrote:
> drm_bridge_attach() initialized the bridge's private object, and thus
> its state, only after the bridge's attach hook returned. An attach hook
> that triggers atomic operations, for example by sending a hotplug event
> or by attaching a downstream bridge that does, can therefore run while
> the bridge still has no state.

Is that allowed ? Aren't bridges supposed to send hotplug events only
after their .hpd_enable() operation is called ?

> 
> Initialize the private object before calling the attach hook and tear it
> down if the hook fails. While at it, stop ignoring the return value of
> drm_atomic_private_obj_init(), so an allocation failure now fails the
> attach instead of leaving a bridge without a state.
> 
> Suggested-by: Maxime Ripard <mripard@kernel.org>
> Link: https://lore.kernel.org/all/axq-LARQE7pal48N@houat/
> Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
> ---
>  drivers/gpu/drm/drm_bridge.c | 14 ++++++++++----
>  1 file changed, 10 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/gpu/drm/drm_bridge.c b/drivers/gpu/drm/drm_bridge.c
> index b6cdbc172f68..32e1b4d28f89 100644
> --- a/drivers/gpu/drm/drm_bridge.c
> +++ b/drivers/gpu/drm/drm_bridge.c
> @@ -671,17 +671,23 @@ int drm_bridge_attach(struct drm_encoder *encoder, struct drm_bridge *bridge,
>  		list_add(&bridge->chain_node, &encoder->bridge_chain);
>  	mutex_unlock(&encoder->bridge_chain_mutex);
>  
> +	/* The bridge must have a state before its attach hook runs. */
> +	ret = drm_atomic_private_obj_init(bridge->dev, &bridge->base,
> +					  bridge->name,
> +					  &drm_bridge_priv_state_funcs);
> +	if (ret)
> +		goto err_reset_bridge;
> +
>  	if (bridge->funcs->attach) {
>  		ret = bridge->funcs->attach(bridge, encoder, flags);
>  		if (ret < 0)
> -			goto err_reset_bridge;
> +			goto err_fini_private_obj;
>  	}
>  
> -	drm_atomic_private_obj_init(bridge->dev, &bridge->base, bridge->name,
> -				    &drm_bridge_priv_state_funcs);
> -
>  	return 0;
>  
> +err_fini_private_obj:
> +	drm_atomic_private_obj_fini(&bridge->base);
>  err_reset_bridge:
>  	bridge->dev = NULL;
>  	bridge->encoder = NULL;

-- 
Regards,

Laurent Pinchart
