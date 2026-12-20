Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0141606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 06:30:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SoFy7xMO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1AD3C10E206;
	Sun, 20 Dec 2026 06:30:42 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ED3BD10E206
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 06:30:35 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A2693404D9;
 Sun, 20 Dec 2026 06:30:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7824A1F000D9;
 Sun, 20 Dec 2026 06:30:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797748235;
 bh=ON4kXxapjgaBS8VKugw51i4RyfMDIgo8hGEZDqZWeMk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=SoFy7xMOVa/q7+6jO7D7kt3ifZKW9dBi8mDWmVCya2NcScmQIWsrL+5bQNnsjeHWM
 s01UuccuOINCsZU7bKhVS1KeeSQ2dAtykJk+mSZovZqcTUziOQ+48w+BkZnMj8ZziQ
 Ma3/bL6bcP8rSn9/EcPe7+/GnR2aOtOPZ8745A7ATFkcyGb94plhhgOsJTaowXSy51
 /WYRKya9M/VEIVP9avYOj59bzspMJor2P3eUHoJu0QXtxUoB2fvaDgPMkvxa5kK8AU
 DVoGo2HkR4RI2l+hrT4u/QbFdoQ25lB0NBzsqxO7CIY4K1oQm2lFjmHSwfEmHwxMAt
 XZdiire1yUPhA==
Message-ID: <sashiko-outbox-280134@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/panthor: Unregister the devfreq cooling device
To: "Jason Perlow" <jperlow@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261220062121.67302-1-jperlow@gmail.com>
References: <20261220062121.67302-1-jperlow@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 06:30:33 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/panthor: duplicate devfreq cooling lifecycle instead of
  is_cooling_device
--

commit 756b3c9d2b029d2c3abe49ceb7cfa9a93407956c
Author: Jason Perlow <jperlow@gmail.com>

drm/panthor: Unregister the devfreq cooling device

This commit adds a devm action in panthor_devfreq_init() to unregister
the devfreq cooling device when the device is unbound or probe fails.

> diff --git a/drivers/gpu/drm/panthor/panthor_devfreq.c b/drivers/gpu/drm/=
panthor/panthor_devfreq.c
> index 8b215e24b02c3..eb88f71d07aa5 100644
> --- a/drivers/gpu/drm/panthor/panthor_devfreq.c
> +++ b/drivers/gpu/drm/panthor/panthor_devfreq.c
> @@ -131,6 +131,11 @@ static struct devfreq_dev_profile panthor_devfreq_pr=
ofile =3D {
>  	.get_cur_freq =3D panthor_devfreq_get_cur_freq,
>  };
> =20
> +static void panthor_devfreq_unregister_cooling(void *data)
> +{
> +	devfreq_cooling_unregister(data);
> +}
> +
>  int panthor_devfreq_init(struct panthor_device *ptdev)
>  {
>  	/* There's actually 2 regulators (mali and sram), but the OPP core only
> @@ -261,10 +266,18 @@ int panthor_devfreq_init(struct panthor_device *ptd=
ev)
>  	}
> =20
>  	cooling =3D devfreq_cooling_em_register(pdevfreq->devfreq, NULL);
> -	if (IS_ERR(cooling))
> +	if (IS_ERR(cooling)) {
>  		DRM_DEV_INFO(dev, "Failed to register cooling device\n");
> +		return 0;
> +	}
> =20
> -	return 0;
> +	/*
> +	 * The devfreq device is device-managed: unregister the cooling device
> +	 * with it, so a later probe failure or unbind does not leave the
> +	 * thermal core holding a cooling device that points at a freed devfreq.
> +	 */
> +	return devm_add_action_or_reset(dev, panthor_devfreq_unregister_cooling,
> +					cooling);
>  }
> =20
>  void panthor_devfreq_resume(struct panthor_device *ptdev)

[Severity: Low]
Can panthor_devfreq_profile set .is_cooling_device =3D true instead of
managing the cooling device manually here?

devfreq_add_device() already calls devfreq_cooling_em_register(devfreq,
NULL) when profile->is_cooling_device is set and ignores registration
errors, and devfreq_remove_device() calls devfreq_cooling_unregister()
before stopping the governor and removing the devfreq device.

Besides duplicating that lifecycle management, returning the result of
devm_add_action_or_reset() turns a devres allocation failure for an
optional cooling device into a -ENOMEM probe failure.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220062121.6730=
2-1-jperlow@gmail.com?part=3D1
