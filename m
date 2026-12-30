Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D34A9606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 10:33:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b8de3t6i
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4EE1C10E44A;
	Wed, 30 Dec 2026 10:33:05 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7C7FF10E44A
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 10:32:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id AF3536020D;
 Wed, 30 Dec 2026 10:32:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D2FC1F000D9;
 Wed, 30 Dec 2026 10:32:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798626778;
 bh=gtkFYfQ9ocR4ElPWRBnKJg0RtwPJwrHXNRA0alDRea8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=b8de3t6iy2pLhTaQr2ZPSf5xkEaqXpOKIfqcSkMntZA5Y1uGKBUZTbsC+BxytY6YN
 LxyuKDPkLgNHuVPhZ1a+Z/kbkDNsjwZw/gR/thn5ViYMwqRYHRefEmmwOjc8Sbs1G7
 w3TiBNb98/YM4FV4wtXzWyWjXESqo/CFtXmQoA2Fi322Toy2BusElQo6Oo8ZUREENW
 KamiQNjqu+lhI12s4vXBZWkRUIhVGE8MQDkbrOSdLaGXZnMISLDyWGOQO/0XUBKYIY
 wo1hJbTm8mvgrrN3rWkbArLfNt+fxhlcjm2Z3RBzqbX4m6YFTzF9beM9aYY2KhOVEd
 FbtYszizzIeRg==
Message-ID: <sashiko-outbox-292698@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/5] drm/bridge: simple-bridge: keep CH7218A powered for
 HPD
To: "Xilin Wu" <sophon@radxa.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261230-b4-ps786-dts-v1-2-75d7b44a4204@radxa.com>
References: <20261230-b4-ps786-dts-v1-0-75d7b44a4204@radxa.com>
 <20261230-b4-ps786-dts-v1-2-75d7b44a4204@radxa.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 10:32:57 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/bridge: simple-bridge: PM phase violation in late
  suspend/early resume
--

commit 05cae11155c69660250cf5479d3ad82352ee7920
Author: Xilin Wu <sophon@radxa.com>

drm/bridge: simple-bridge: keep CH7218A powered for HPD

This commit keeps the CH7218A bridge powered from probe time and skips
toggling power in atomic enable/disable so HPD and AUX work before
modeset.  It adds late-suspend and early-resume PM callbacks to power
the bridge down during system sleep.

> diff --git a/drivers/gpu/drm/bridge/simple-bridge.c b/drivers/gpu/drm/bri=
dge/simple-bridge.c
> index a1a1d8c4c035a..fcbf48ca7cc28 100644
> --- a/drivers/gpu/drm/bridge/simple-bridge.c
> +++ b/drivers/gpu/drm/bridge/simple-bridge.c

[ ... ]

> @@ -322,11 +391,50 @@ static const struct of_device_id simple_bridge_matc=
h[] =3D {
>  };
>  MODULE_DEVICE_TABLE(of, simple_bridge_match);
> =20
> +static int simple_bridge_suspend_late(struct device *dev)
> +{
> +	struct simple_bridge *sbridge =3D dev_get_drvdata(dev);
> +	int ret;
> +
> +	if (!sbridge->info->needs_power_for_hpd)
> +		return 0;
> +
> +	ret =3D gpiod_set_value_cansleep(sbridge->enable, 0);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D simple_bridge_disable_vdd(sbridge);
> +	if (ret)
> +		gpiod_set_value_cansleep(sbridge->enable, 1);
> +
> +	return ret;
> +}
> +
> +static int simple_bridge_resume_early(struct device *dev)
> +{
> +	struct simple_bridge *sbridge =3D dev_get_drvdata(dev);
> +
> +	if (!sbridge->info->needs_power_for_hpd)
> +		return 0;
> +
> +	return simple_bridge_power_on_for_hpd(sbridge);
> +}
> +
> +/*
> + * Keep the bridge powered until the display controller is quiesced, and
> + * restore power before it resumes HPD handling and AUX transfers.
> + */
> +static const struct dev_pm_ops simple_bridge_pm_ops =3D {
> +	LATE_SYSTEM_SLEEP_PM_OPS(simple_bridge_suspend_late,
> +				 simple_bridge_resume_early)
> +};

[Severity: Medium]
Can calling gpiod_set_value_cansleep() and regulator_disable()/enable()
from LATE_SYSTEM_SLEEP_PM_OPS fail when the GPIO or regulator supplier
suspends in the normal PM phase?

dpm_suspend_start() runs all normal .suspend callbacks before
dpm_suspend_late(), and dpm_resume_early() runs before any normal
.resume callback.  Device links only order callbacks within the same PM
phase, so normal-phase suppliers are already suspended here.

If vdd-supply or enable-gpios sits behind a normal-phase supplier (such
as an I2C GPIO expander or PMIC whose I2C adapter suspends in .suspend),
simple_bridge_suspend_late() can fail with -ESHUTDOWN and abort suspend.

On resume, a failed simple_bridge_resume_early() leaves hpd_vdd_enabled
false and enable low.  Because simple_bridge_enable() returns early when
needs_power_for_hpd is set, later modesets never power the bridge back
on, leaving the output dead until another sleep cycle or re-probe.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-b4-ps786-d=
ts-v1-0-75d7b44a4204@radxa.com?part=3D2
