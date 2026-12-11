Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20714606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 09:16:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=eQe3Dgei
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8612611325F;
	Fri, 11 Dec 2026 09:16:28 +0000 (UTC)
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de
 [185.203.200.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 111FA113259;
 Fri, 11 Dec 2026 09:16:22 +0000 (UTC)
Received: from [IPv6:::1] (ptz.office.stw.pengutronix.de
 [IPv6:2a0a:edc0:0:900:1d::77])
 (Authenticated sender: lst@pengutronix.de)
 by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 5282A202AD3;
 Fri, 11 Dec 2026 10:16:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
 s=20260414; t=1796980580;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=09mzLME2LKdq68DrPMq44/4TAf/XN8hZDXIMLoaOrFg=;
 b=eQe3DgeiKa21je27OqSKkYcC+i7zZa6bHMQdsTOL7DsUIJ7t3XP/i310rhQepvwGHCX6Vh
 2Xhy3Bi0WguK4cQn7ySLy4951vT2ceR47pCLj3bF/dDYzQftNBlaasKuoEo+MOBWxNAXWp
 bk05GpbaXwbKmnkd+VBOhAoMyckY0IqLHULZI8T8D2Kt+eQZVPqlkWsgEeUJX85qBhDjPS
 N1SZXyVOQ2EpEVZKH1Mn3J8HMCz8bjKW6oPUiK2R9q7zKcbdiM0bY3Z7YDKtDoCc9UH6ug
 2kjJieu6Gp+cnb7/THGmEmRUVe5s+0VezvhgS1sPBFTftXYuVsccTum9a9aAVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de; 
 s=20260414; t=1796980580;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=09mzLME2LKdq68DrPMq44/4TAf/XN8hZDXIMLoaOrFg=;
 b=E74kS2UfZJ7+roD6QIvVCKZarT3PV+4VaOfCJxhpTuNy0nlh73GlF1FbU7CvshKowqvRYk
 VAqLWSPi3INlCfL6IwlZG75yDeefjBzI986lRdkzwuQDele2yfiEHqdcD5e6gxVcu2J/ko
 DRqEXKdzn6v/gwyKd3v2Vp8MV+v0qX59uoT+vwov9t2Zym0biYnTzfxtj+kN1BFFOvT19h
 i0a4VjFlpK+iHacR6oSExDwtMamCAhV9WLaWXy3Mg7oUb7cA6xmv3whzKHpYTf09OApHIR
 a0mH9cyR91ld/wsiO407/k3kWDryfH0YijTv4Qwy0EdJXAWPqowM8LEf2tJTCg==
ARC-Authentication-Results: i=1; ORIGINATING;
 auth=pass smtp.auth=lst@pengutronix.de smtp.mailfrom=l.stach@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796980580; a=rsa-sha256;
 cv=none;
 b=DzRMfRQPo3oJa1hGVgz6pci/zSn9GLj/tFGTaBzKbgVHNTGXXIsCwL0A+c9zU3CmeJ+tEq
 h1B7G5IZuT5r/MuwFMTGaesV1ftDJi2fsZ2Mq3IaJ3WqFRmiUi2GHWQ19iwihEf9VTmbxN
 KikWiQFfxggnvOEbtfRJ1km6xOMmlysAVNN28e8XpTuVO2qDOfueHZrXjY6oEzssXcVl30
 bSbQd4CztJm1VoPpgvmz3uDhZ76RXvi6aMYy6mg17AQT7W/g46ne+pR8LTU9xAecCUmx8T
 XYNNCd9Cd3+JWRFhqlMZODV1+lqZ2keMAPM95p07MuIv1mxX2sX0sADr5bmyoQ==
Message-ID: <33cecbe10f52b5af38e2cf965b75e65ce51b69fb.camel@pengutronix.de>
Subject: Re: [PATCH 1/7] drm/etnaviv: Don't set up a GPU on resume that is
 not initialized
From: Lucas Stach <l.stach@pengutronix.de>
To: Christian Gmeiner <christian.gmeiner@gmail.com>, Russell King	
 <linux+etnaviv@armlinux.org.uk>, David Airlie <airlied@gmail.com>, Simona
 Vetter <simona@ffwll.ch>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard	 <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>
Cc: kernel-dev@igalia.com, etnaviv@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, Christian
 Gmeiner	 <cgmeiner@igalia.com>, stable@vger.kernel.org
Date: Fri, 11 Dec 2026 10:16:20 +0100
In-Reply-To: <20261120-etnaviv-gpu-freq-trace-v1-1-445fc6eacddf@igalia.com>
References: <20261120-etnaviv-gpu-freq-trace-v1-0-445fc6eacddf@igalia.com>
 <20261120-etnaviv-gpu-freq-trace-v1-1-445fc6eacddf@igalia.com>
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
> etnaviv_gpu_init(..) can fail, for example for a VG core with FE2.0,
> which is ignored on purpose. The device stays bound and is runtime
> suspended and resumed later.
>=20
> etnaviv_gpu_rpm_suspend(..) sets the state to identified without
> looking at the old state. So the next resume programs the clock and
> runs etnaviv_gpu_hw_init(..) on a GPU that is not initialized. An
> unbound GPU keeps the identified state as well, so the next bind sets
> it up before it is reset.
>=20
> Go back to the unknown state when etnaviv_gpu_init(..) fails and in
> etnaviv_gpu_unbind(..), and keep it in etnaviv_gpu_rpm_suspend(..).
>=20
> Seen on an i.MX6Q with its ignored GC355, and with its GC320 on every
> bind after the first.
>=20
> Fixes: 647d817d8071 ("drm/etnaviv: better track GPU state")
> Cc: stable@vger.kernel.org # 6.6+
> Signed-off-by: Christian Gmeiner <cgmeiner@igalia.com>
> ---
>  drivers/gpu/drm/etnaviv/etnaviv_gpu.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etna=
viv/etnaviv_gpu.c
> index 6a4aab75ebba..2a15ae6135f5 100644
> --- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
> +++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
> @@ -951,6 +951,8 @@ int etnaviv_gpu_init(struct etnaviv_gpu *gpu)
>  	return 0;
> =20
>  fail:
> +	/* the GPU is not used, a resume must not set it up */

I don't really like the resume part of the comment. That's the issue
you are fixing here, but the GPU state is supposed to be a global
thing. Maybe just say the driver should treat the GPU as in unknown
state if the init failed?

> +	gpu->state =3D ETNA_GPU_STATE_UNKNOWN;
>  	pm_runtime_mark_last_busy(gpu->dev);
>  pm_put:
>  	pm_runtime_put_autosuspend(gpu->dev);
> @@ -1874,6 +1876,9 @@ static void etnaviv_gpu_unbind(struct device *dev, =
struct device *master,
>  		etnaviv_gpu_clk_disable(gpu);
>  	}
> =20
> +	/* the GPU is not initialized any more, a resume must not set it up */
> +	gpu->state =3D ETNA_GPU_STATE_UNKNOWN;
> +
>  	if (gpu->mmu_context)
>  		etnaviv_iommu_context_put(gpu->mmu_context);
> =20
> @@ -2019,7 +2024,8 @@ static int etnaviv_gpu_rpm_suspend(struct device *d=
ev)
> =20
>  	etnaviv_gpu_hw_suspend(gpu);
> =20
> -	gpu->state =3D ETNA_GPU_STATE_IDENTIFIED;
> +	if (gpu->state !=3D ETNA_GPU_STATE_UNKNOWN)

The GPU states are ordered, so I think it would be clearer to write
this as

if (gpu->state > ETNA_GPU_STATE_IDENTIFIED)
> +		gpu->state =3D ETNA_GPU_STATE_IDENTIFIED;
> =20
IMHO this better tells that the suspend drops the GPU down into
identified state, when it was in a higher operation state before.

Regards,
Lucas
>  	return etnaviv_gpu_clk_disable(gpu);
>  }
