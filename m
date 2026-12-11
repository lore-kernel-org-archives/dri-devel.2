Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C6BA606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 09:32:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=dnvPcBpz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 056D711329C;
	Fri, 11 Dec 2026 09:32:38 +0000 (UTC)
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de
 [185.203.200.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C155A113268;
 Fri, 11 Dec 2026 09:32:30 +0000 (UTC)
Received: from [IPv6:::1] (ptz.office.stw.pengutronix.de
 [IPv6:2a0a:edc0:0:900:1d::77])
 (Authenticated sender: lst@pengutronix.de)
 by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 3D873201C37;
 Fri, 11 Dec 2026 10:32:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
 s=20260414; t=1796981549;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=WyEcxA+NNDmqBk6xCDML94ElyoPKJbW55MKQPq0HaBs=;
 b=dnvPcBpzcFt7DNbSYhr0M4uXB5YglsztS9oVypTi7Oo5cDa4DMyN1EKIWzxmCxJ2RjvWV1
 wsRqEFNdF3NuDyKr5te4UuwiHUPP01kVSI/wBtlBX4joWUxu7Z6r/3R2yO4ii29LQZtkR8
 54FQt5L+Lld5KRkKrCvF1268ONovnOmOTyyVaxz+hNiymacgD5e+ayzVNYTzM3aApREv3q
 pRfBsPJ2YCMe89FzAIXy5QSRIXGpl+Lugws1Awx/dcyHwDgRFNkQbALwfQxkG7AaDbkZTw
 NywJYgL6mBgrWGqUYlRrfSRc0lpRqqWyOfVNcIZlHLNNy2Cd6yxQaEnzLPhkqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de; 
 s=20260414; t=1796981549;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=WyEcxA+NNDmqBk6xCDML94ElyoPKJbW55MKQPq0HaBs=;
 b=Ar9t/qkV8ozWoH+7tzpmPYD9IGZ+jmQ+usnlnDGIolu88NxAo1RoeQj4qqfFGPajBf3a3+
 Yg0U7GVBqI7XcFDKHDhRS3r0UfqX/4R9fzhIZMWOtsdcKxBMw6X6cm5I8IA2FBiONbo/Rq
 rFYB8EA0IIx7TH5dA1wd5eTD8WeW2bIMk3kjrQoCCiHKMmzNkBgWHLUDbXE6WHIzEfgcTf
 b0yJ5l6TG5U5Hw89wbBYvKF1XWu94YUVNvPmchNc94d/6EFnl62lnRGt+r/2LU0kdrkDaC
 m4Gj9acCKrp6wK7Ul372u9YY4OdStyE/bx/+8ljEOfk+yj/l7WirVNDLphBFzA==
ARC-Authentication-Results: i=1; ORIGINATING;
 auth=pass smtp.auth=lst@pengutronix.de smtp.mailfrom=l.stach@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796981549; a=rsa-sha256;
 cv=none;
 b=cW/yDppvsZ5w0XsBo/mddQ7Ww0LpsnmrTwCn/h5dOsWjtY733DBPIHBYNogJaMoXOSqe3V
 +QYbTrnDlziiYW3mNai7gYT23CWoW5arDhMsILJuvHv+cGgJheda5RsVHkL3Dmi2XEuajf
 n4ue40votFyqPbpz5bHMTUckJXnZfY1Uc5V5v/S6nWJfQAUgyJGnnV7dTecbcXkGK5P4Hq
 Icad+IBsCFcm2TgKgShJynlmcEVjEoQYrH+AJGLh49eOqe5aCrtxRIfBfqDBV3ZBnHidVs
 1MM2NWzsh2jmHh/4NqQKHOmjBNjGoowop03w4k5Q76IPVIb4qIzAXLWPzpZe5g==
Message-ID: <61d85becd1fde7362e25bfa0eccfa64473c0a4cb.camel@pengutronix.de>
Subject: Re: [PATCH 2/7] drm/etnaviv: Register the cooling device last and
 unregister it first
From: Lucas Stach <l.stach@pengutronix.de>
To: Christian Gmeiner <christian.gmeiner@gmail.com>, Russell King	
 <linux+etnaviv@armlinux.org.uk>, David Airlie <airlied@gmail.com>, Simona
 Vetter <simona@ffwll.ch>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard	 <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>
Cc: kernel-dev@igalia.com, etnaviv@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, Christian
 Gmeiner	 <cgmeiner@igalia.com>, stable@vger.kernel.org
Date: Fri, 11 Dec 2026 10:32:28 +0100
In-Reply-To: <20261120-etnaviv-gpu-freq-trace-v1-2-445fc6eacddf@igalia.com>
References: <20261120-etnaviv-gpu-freq-trace-v1-0-445fc6eacddf@igalia.com>
 <20261120-etnaviv-gpu-freq-trace-v1-2-445fc6eacddf@igalia.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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

Am Freitag, dem 20.11.2026 um 11:40 +0100 schrieb Christian Gmeiner:
> From: Christian Gmeiner <cgmeiner@igalia.com>
>=20
> etnaviv_gpu_bind(..) registers the cooling device before the workqueue,
> the scheduler and the clocks are set up, and etnaviv_gpu_unbind(..)
> unregisters it after they are gone. So a cooling request can come in
> while the GPU is not set up yet or already torn down.
>=20
> With CONFIG_PM the GPU is runtime suspended at these points and the
> request only stores the new state. Without CONFIG_PM
> pm_runtime_suspended(..) always returns false and the request accesses
> a GPU whose clocks are off.
>=20
> Register the cooling device as the last step of bind and unregister it
> as the first step of unbind. A following patch makes cooling requests
> wait for the queued jobs and needs this order too.
>=20
> Fixes: bcdfb5e56dc5 ("drm/etnaviv: add etnaviv cooling device")
> Cc: stable@vger.kernel.org
> Signed-off-by: Christian Gmeiner <cgmeiner@igalia.com>

Reviewed-by: Lucas Stach <l.stach@pengutronix.de>

> ---
>  drivers/gpu/drm/etnaviv/etnaviv_gpu.c | 42 ++++++++++++++++++-----------=
------
>  1 file changed, 22 insertions(+), 20 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etna=
viv/etnaviv_gpu.c
> index 2a15ae6135f5..2a56bdf2510a 100644
> --- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
> +++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
> @@ -1808,19 +1808,9 @@ static int etnaviv_gpu_bind(struct device *dev, st=
ruct device *master,
>  	struct etnaviv_gpu *gpu =3D dev_get_drvdata(dev);
>  	int ret;
> =20
> -	if (IS_ENABLED(CONFIG_DRM_ETNAVIV_THERMAL)) {
> -		gpu->cooling =3D thermal_of_cooling_device_register(dev->of_node, 0,
> -								  dev_name(dev),
> -								  gpu, &cooling_ops);
> -		if (IS_ERR(gpu->cooling))
> -			return PTR_ERR(gpu->cooling);
> -	}
> -
>  	gpu->wq =3D alloc_ordered_workqueue(dev_name(dev), 0);
> -	if (!gpu->wq) {
> -		ret =3D -ENOMEM;
> -		goto out_thermal;
> -	}
> +	if (!gpu->wq)
> +		return -ENOMEM;
> =20
>  	ret =3D etnaviv_sched_init(gpu);
>  	if (ret)
> @@ -1840,20 +1830,32 @@ static int etnaviv_gpu_bind(struct device *dev, s=
truct device *master,
>  	INIT_WORK(&gpu->sync_point_work, sync_point_worker);
>  	init_waitqueue_head(&gpu->fence_event);
> =20
> +	if (IS_ENABLED(CONFIG_DRM_ETNAVIV_THERMAL)) {
> +		gpu->cooling =3D thermal_of_cooling_device_register(dev->of_node, 0,
> +								  dev_name(dev),
> +								  gpu, &cooling_ops);
> +		if (IS_ERR(gpu->cooling)) {
> +			ret =3D PTR_ERR(gpu->cooling);
> +			gpu->cooling =3D NULL;
> +			goto out_clk;
> +		}
> +	}
> +
>  	priv->gpu[priv->num_gpus++] =3D gpu;
> =20
>  	return 0;
> =20
> +out_clk:
> +	gpu->drm =3D NULL;
> +	if (!IS_ENABLED(CONFIG_PM))
> +		etnaviv_gpu_clk_disable(gpu);
> +
>  out_sched:
>  	etnaviv_sched_fini(gpu);
> =20
>  out_workqueue:
>  	destroy_workqueue(gpu->wq);
> =20
> -out_thermal:
> -	if (IS_ENABLED(CONFIG_DRM_ETNAVIV_THERMAL))
> -		thermal_cooling_device_unregister(gpu->cooling);
> -
>  	return ret;
>  }
> =20
> @@ -1864,6 +1866,10 @@ static void etnaviv_gpu_unbind(struct device *dev,=
 struct device *master,
> =20
>  	DBG("%s", dev_name(gpu->dev));
> =20
> +	if (IS_ENABLED(CONFIG_DRM_ETNAVIV_THERMAL))
> +		thermal_cooling_device_unregister(gpu->cooling);
> +	gpu->cooling =3D NULL;
> +
>  	destroy_workqueue(gpu->wq);
> =20
>  	etnaviv_sched_fini(gpu);
> @@ -1887,10 +1893,6 @@ static void etnaviv_gpu_unbind(struct device *dev,=
 struct device *master,
> =20
>  	gpu->drm =3D NULL;
>  	xa_destroy(&gpu->user_fences);
> -
> -	if (IS_ENABLED(CONFIG_DRM_ETNAVIV_THERMAL))
> -		thermal_cooling_device_unregister(gpu->cooling);
> -	gpu->cooling =3D NULL;
>  }
> =20
>  static const struct component_ops gpu_ops =3D {
