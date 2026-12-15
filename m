Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A79ED606A33C
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 07:24:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fj9djBmG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 133B210E0A3;
	Tue, 15 Dec 2026 07:24:06 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B04E410E0A3
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 07:23:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 81DD543A18;
 Tue, 15 Dec 2026 07:23:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33CD01F00936;
 Tue, 15 Dec 2026 07:23:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797319439;
 bh=ZpaF3jM4gNyWeXqkH+FZcE2VEhz0HTBmN6AbTX25nvk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Fj9djBmGyoSdZczCIWWO8Om7yO4+1YRiDtlt9pnU6ZK2Wqf73F+AeMzQxpFyyELMV
 YQO9YSWlto7G+EOyvuvKLZB2ZLp5szPy4a1/IIMBdEk40detWLU3IG9vBxs7Xy5nmE
 VVMu31+2j3qrR9M1wVlFjjuemCy4+lxNoDzwGsPUVLADDHgSlcN+yVkFRBU957TJ4Q
 /IIOQkDe590i013ODKR9Lir5+Wxe8hJguOG4VzRJ9CN31EqXgkj/0OfLCYrI+8+LXb
 I1fPeZxqp9qZ2dF8mfGQBvBFtNllzDvlzAU3VhkQzpb4Ja15njsmEziu/OGWPA/w+x
 MUmfbK8lVT7qw==
Message-ID: <sashiko-outbox-270126@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/4] drm/bridge: Add a driver for the Parade PS195
To: "Nabige Aala" <nabige.aala@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215-mahua-hdmi-v3-2-be6111fdcc8e@oss.qualcomm.com>
References: <20261215-mahua-hdmi-v3-0-be6111fdcc8e@oss.qualcomm.com>
 <20261215-mahua-hdmi-v3-2-be6111fdcc8e@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 07:23:58 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/bridge: ps195_probe() leaves interlace_allowed and
  ycbcr_420_allowed unset
- [Medium] drm/bridge: ps195_pm_ops uses late/early sleep ops after
  suppliers suspend
- [Low] drm/bridge: ps195_i2c_ids uses positional initializer instead of
  .name
--

commit d39fc09018a450b4b049905876cdfd3ee287d86f
Author: Mahadevan P <mahadevan.p@oss.qualcomm.com>

drm/bridge: Add a driver for the Parade PS195

This commit adds an I2C DRM bridge driver for the Parade PS195
DisplayPort to HDMI converter to sequence its power supplies and optional
reset GPIO across probe and system sleep.

> diff --git a/drivers/gpu/drm/bridge/parade-ps195.c b/drivers/gpu/drm/brid=
ge/parade-ps195.c
> new file mode 100644
> index 0000000000000..6f92681497bef
> --- /dev/null
> +++ b/drivers/gpu/drm/bridge/parade-ps195.c

[ ... ]

> +static int ps195_suspend(struct device *dev)
> +{
> +	ps195_power_off(i2c_get_clientdata(to_i2c_client(dev)));
> +	return 0;
> +}
> +
> +static int ps195_resume(struct device *dev)
> +{
> +	return ps195_power_on(i2c_get_clientdata(to_i2c_client(dev)));
> +}
> +
> +static const struct dev_pm_ops ps195_pm_ops =3D {
> +	/* Keep AUX and HPD available until the display controller suspends. */
> +	LATE_SYSTEM_SLEEP_PM_OPS(ps195_suspend, ps195_resume)
> +};

[Severity: Medium]
Can ps195_suspend() and ps195_resume() fail when a supply or reset GPIO
depends on a normal-phase PM supplier?

ps195_power_off() and ps195_power_on() call gpiod_set_value_cansleep(),
regulator_disable(), and regulator_enable() from suspend_late and
resume_early.  Normal .suspend callbacks have already completed before
dpm_suspend_late() runs, normal .resume callbacks run after
dpm_resume_early(), and device_suspend_late() disables runtime PM.

Device links only order callbacks within the same PM phase, so they
cannot keep a normal-phase supplier (such as pinctrl-msm, gpio-pca953x,
or i2c-qup) active across phases.  If power-on fails on resume, the
bridge is left unpowered or held in reset, breaking HDMI output.

Using SYSTEM_SLEEP_PM_OPS() and relying on device links for ordering
relative to the display controller would avoid running across PM phases.

[ ... ]

> +	ps195->bridge.of_node =3D dev->of_node;
> +	ps195->bridge.type =3D DRM_MODE_CONNECTOR_HDMIA;
> +
> +	return devm_drm_bridge_add(dev, &ps195->bridge);
> +}

[Severity: Medium]
Should ps195_probe() set interlace_allowed and ycbcr_420_allowed on
ps195->bridge?

drm_bridge_connector_init() clears connector->interlace_allowed and
connector->ycbcr_420_allowed if any bridge in the chain leaves them
false.  That causes drm_mode_validate_ycbcr420() to prune YCbCr
4:2:0-only HDMI modes (such as 4K@60Hz modes requiring 4:2:0) with
MODE_NO_420, and filters out interlaced modes.

Even when upstream and downstream bridges support these modes (such as
msm_dp_bridge_init() on platforms with CDM), leaving both flags false
here disables them for the whole chain.  Unless the PS195 hardware
forbids them, setting both flags to true like aux-bridge.c avoids
overriding the rest of the chain.

[ ... ]

> +static const struct i2c_device_id ps195_i2c_ids[] =3D {
> +	{ "ps195" },
> +	{ }
> +};

[Severity: Low]
This isn't a bug, but new struct i2c_device_id entries should use named
initializers, i.e. { .name =3D "ps195" }.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-mahua-hdmi=
-v3-0-be6111fdcc8e@oss.qualcomm.com?part=3D2
