Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA7C8606A330
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 09:35:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=bgPK2sNX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1AF9F11329E;
	Fri, 11 Dec 2026 09:35:33 +0000 (UTC)
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de
 [185.203.200.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5CC431132A7;
 Fri, 11 Dec 2026 09:35:27 +0000 (UTC)
Received: from [IPv6:::1] (ptz.office.stw.pengutronix.de
 [IPv6:2a0a:edc0:0:900:1d::77])
 (Authenticated sender: lst@pengutronix.de)
 by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id ABEDE201838;
 Fri, 11 Dec 2026 10:35:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
 s=20260414; t=1796981725;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=7TQ7aujCCPCYHZI9wuF7nga1uLUWAM8K88YUoW3oZTw=;
 b=bgPK2sNXI6L4+L/CAxveASuaoFHIiN/C/GaOWzmmO/nd7ae/XyVMxwIaSJVAGxP2taDcyC
 Y8Sityy9j461OIxyUE+qAXxaFTsn98jQFxBxUkt79NfiYKZWesYubd6T7/zp6Xm5y4sKg2
 /uGk9i+ynAROj8umt33pfYjlQ0p3cVy9RwIp+gnIixyQBRExrF8Fk5tZlXlzAvxKt722yY
 rk2xmCkh0JNph49VlWgAXVKMWPRFFsTvBlp8W3y/b5Q3omJNcc6PPWwRx6Th9WNFjSW18b
 2M6kU9WEeyAq8DBsKVTMlPFJXyirVX496eACTEeWvkk+/2v38lMsPk3dANwsuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de; 
 s=20260414; t=1796981725;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=7TQ7aujCCPCYHZI9wuF7nga1uLUWAM8K88YUoW3oZTw=;
 b=VJnvGx+krxkuP+n1obUVP9IgkrCFjWw/PiA8hx5FjAo+kHUFPlMRXItCV4wVoTNIXplVf3
 EtUnjRreETe+cFBpij4wb8dGTwa+WmeYZ9+LiL+mq/xMf/PIGHCZJJR0fak7mbPgXq6xQB
 RpkvFjK0IjKVCSlWGWoylqKQHPMP96uk/IlRNBqVQbPLzkEZ5ZGFDC/Y4DSJGS7fHXqnCS
 zNy7XInThLIA4+ewGhKHved66CKzMhrRJtOu5CO1BlCpGRS6sWmn90Wh8fGZH5AmERYaVf
 HMrDnYdhz67U5N3ldboK4+c49rzXoY2dXXAGqlAyyQIRq/p95/Cn0WHdrQDnpw==
ARC-Authentication-Results: i=1; ORIGINATING;
 auth=pass smtp.auth=lst@pengutronix.de smtp.mailfrom=l.stach@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796981725; a=rsa-sha256;
 cv=none;
 b=RJ3N4SnXqAbBENifCloZG3PCdultL6K0/9FFUdZt7gvGh1hcSEoQKE+5sBysv1IWNMOCuS
 jQmdoUzblcygxdxjE0mz/cl3iOi/6bXi+0F8jbI2L42G+AGv7J1EXBpbGe2QEsMVHEp1+7
 baMTiDB9qaSewbf3Ptlo93PKjnjj1aXgScQ4d21gqWIJHXC2CcOyjTBn/6pjjWUP0PXgO3
 pw/yUtO0Xx0dMkzOX8IYAbUBQxwK3f5uqHqDSLxhYiloacQBrzCKz1PfdnHSzDET+AXpFh
 pCEbpg/fkoJnyXiShnuIUisI5h1D3ja/8+zB9huIdgYYY09TFFRqPJIielGsuA==
Message-ID: <bdd66c1e18e251224f8a1dc04a8bb432d03010ee.camel@pengutronix.de>
Subject: Re: [PATCH 3/7] drm/etnaviv: Skip cooling requests that keep the clock
From: Lucas Stach <l.stach@pengutronix.de>
To: Christian Gmeiner <christian.gmeiner@gmail.com>, Russell King	
 <linux+etnaviv@armlinux.org.uk>, David Airlie <airlied@gmail.com>, Simona
 Vetter <simona@ffwll.ch>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard	 <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>
Cc: kernel-dev@igalia.com, etnaviv@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, Christian
 Gmeiner	 <cgmeiner@igalia.com>
Date: Fri, 11 Dec 2026 10:35:25 +0100
In-Reply-To: <20261120-etnaviv-gpu-freq-trace-v1-3-445fc6eacddf@igalia.com>
References: <20261120-etnaviv-gpu-freq-trace-v1-0-445fc6eacddf@igalia.com>
 <20261120-etnaviv-gpu-freq-trace-v1-3-445fc6eacddf@igalia.com>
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
> The thermal core does not compare a new cooling state with the current
> one. The fair_share governor sets the state on every zone update, and
> the step_wise and bang_bang governors and sysfs can repeat a state as
> well. Return early in this case instead of programming the same clock
> again.
>=20
> Signed-off-by: Christian Gmeiner <cgmeiner@igalia.com>

Reviewed-by: Lucas Stach <l.stach@pengutronix.de>

> ---
>  drivers/gpu/drm/etnaviv/etnaviv_gpu.c | 5 +++++
>  1 file changed, 5 insertions(+)
>=20
> diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etna=
viv/etnaviv_gpu.c
> index 2a56bdf2510a..0a28e21feb8b 100644
> --- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
> +++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
> @@ -1786,6 +1786,11 @@ etnaviv_gpu_cooling_set_cur_state(struct thermal_c=
ooling_device *cdev,
>  	struct etnaviv_gpu *gpu =3D cdev->devdata;
> =20
>  	mutex_lock(&gpu->lock);
> +	if (state =3D=3D gpu->freq_scale) {
> +		mutex_unlock(&gpu->lock);
> +		return 0;
> +	}
> +
>  	gpu->freq_scale =3D state;
>  	if (!pm_runtime_suspended(gpu->dev))
>  		etnaviv_gpu_update_clock(gpu);
