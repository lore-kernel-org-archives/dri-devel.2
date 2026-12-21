Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88CBF606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 08:18:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=rnkJblQt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EFDA810ED51;
	Mon, 21 Dec 2026 08:18:53 +0000 (UTC)
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com
 [213.167.242.64])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CA72F10ED51
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 08:18:47 +0000 (UTC)
Received: from killaraus.ideasonboard.com (81-175-209-152.bb.dnainternet.fi
 [81.175.209.152])
 by perceval.ideasonboard.com (Postfix) with ESMTPSA id 8ABE119C;
 Mon, 21 Dec 2026 09:15:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
 s=mail; t=1797840953;
 bh=F2T5QHnRBkThoDld//sdYOAfNZ1Q0rEYYjRA2fXBnBc=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
 b=rnkJblQtGtXxw+yuWVchAAb06OuSGIoSz1j3Tg8aNo5CpTWdtQVOQ7C8bsjdNI8nf
 yGh7LoSO3SJ8BT7r0OGLC73RoTmIm08l3zLBPMdfUL/UPoxuaIk+o/RQhBS2eSbZYx
 hyjgHczrlb4BHe3GfSjTbmV/FHv1pci3F8PuZtzo=
Date: Mon, 21 Dec 2026 10:18:44 +0200
From: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: emcp@enser.io
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org
Subject: Re: [PATCH] drm/bridge: analogix-anx78xx: Use the device's own
 client for its page
Message-ID: <20261221081844.GC1281875@killaraus.ideasonboard.com>
References: <20261221-b4-anx78xx-own-client-v1-1-a72f151435a3@enser.io>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261221-b4-anx78xx-own-client-v1-1-a72f151435a3@enser.io>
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

On Mon, Dec 21, 2026 at 08:11:00AM +0000, Erik Peterson via B4 Relay wrote:
> From: Erik Peterson <emcp@enser.io>
> 
> The driver creates a dummy I2C client for each of the chip's five
> register pages, including the page the device itself is bound at. That
> address is already in use, so probe fails:
> 
>   i2c i2c-6: Failed to register i2c client dummy at 0x39 (-16)
>   [drm:anx78xx_i2c_probe [analogix_anx78xx]] *ERROR* Failed to reserve I2C bus 72: -16
> 
> Use the device's own client for that page instead of a dummy one.
> unregister_i2c_dummy_clients() already skips the NULL entry.
> 
> Tested on an Amazon Fire HD 7 (2014) with an ANX7818 at 0x39 (TX_P2):
> the driver now probes.
> 
> Prepared with help from an AI coding assistant.
> 
> Fixes: 0647e7dd3f7a ("drm/bridge: Add Analogix anx78xx support")

And nothing strikes you as odd ?

> Signed-off-by: Erik Peterson <emcp@enser.io>
> ---
> Tested on an Amazon Fire HD 7 (2014, MT8135) running next-20261218 with
> further MT8135 patches that are not posted yet. The kernel was started by
> kexec from the vendor 3.10 kernel; a cold boot was not tested. Output
> to a display was not tested either.

That needs to be tested.

> ---
>  drivers/gpu/drm/bridge/analogix/analogix-anx78xx.c | 26 +++++++++++++---------
>  1 file changed, 15 insertions(+), 11 deletions(-)
> 
> diff --git a/drivers/gpu/drm/bridge/analogix/analogix-anx78xx.c b/drivers/gpu/drm/bridge/analogix/analogix-anx78xx.c
> index 94f07a2317e1..f3d3b0cdb250 100644
> --- a/drivers/gpu/drm/bridge/analogix/analogix-anx78xx.c
> +++ b/drivers/gpu/drm/bridge/analogix/analogix-anx78xx.c
> @@ -1235,19 +1235,23 @@ static int anx78xx_i2c_probe(struct i2c_client *client)
>  	/* Map slave addresses of ANX7814 */
>  	i2c_addresses = device_get_match_data(&client->dev);
>  	for (i = 0; i < I2C_NUM_ADDRESSES; i++) {
> -		struct i2c_client *i2c_dummy;
> -
> -		i2c_dummy = i2c_new_dummy_device(client->adapter,
> -						 i2c_addresses[i] >> 1);
> -		if (IS_ERR(i2c_dummy)) {
> -			err = PTR_ERR(i2c_dummy);
> -			DRM_ERROR("Failed to reserve I2C bus %02x: %d\n",
> -				  i2c_addresses[i], err);
> -			goto err_unregister_i2c;
> +		struct i2c_client *i2c = client;
> +
> +		/* The device's own address needs no dummy client */
> +		if (i2c_addresses[i] >> 1 != client->addr) {
> +			i2c = i2c_new_dummy_device(client->adapter,
> +						   i2c_addresses[i] >> 1);
> +			if (IS_ERR(i2c)) {
> +				err = PTR_ERR(i2c);
> +				DRM_ERROR("Failed to reserve I2C bus %02x: %d\n",
> +					  i2c_addresses[i], err);
> +				goto err_unregister_i2c;
> +			}
> +
> +			anx78xx->i2c_dummy[i] = i2c;
>  		}
>  
> -		anx78xx->i2c_dummy[i] = i2c_dummy;
> -		anx78xx->map[i] = devm_regmap_init_i2c(anx78xx->i2c_dummy[i],
> +		anx78xx->map[i] = devm_regmap_init_i2c(i2c,
>  						       &anx78xx_regmap_config);
>  		if (IS_ERR(anx78xx->map[i])) {
>  			err = PTR_ERR(anx78xx->map[i]);
> 
> ---
> base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
> change-id: 20261218-b4-anx78xx-own-client-34b70033e8cf

-- 
Regards,

Laurent Pinchart
