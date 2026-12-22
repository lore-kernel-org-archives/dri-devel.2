Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EC06606A698
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 14:44:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hOby3FIi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C8F8E10E857;
	Tue, 22 Dec 2026 14:44:28 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BD8FD10E857
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 14:44:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 947A3620B5;
 Tue, 22 Dec 2026 14:44:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 696641F000D9;
 Tue, 22 Dec 2026 14:44:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797950661;
 bh=ZuuCWkoRAb4u/2u5bMWaOvrVMJCfoBYTy7hEnkptX4I=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=hOby3FIi69SD1g+E09yF8rW3+IbCrsCGItNcWWzhMq9UYSi/XmV0BFUNt4YUS3iOF
 2s4AOUXB+ryC90d23QEWkc80ArQQIG5S+E+IpTdEL7/GYxwKha97FDirb+BAJc6RK4
 7iRWZ7kksHAXJVBfb9DNJaAS6UGTz8KX6s4ECh3+mj0vcEarkn6IbBZ7hF2sdf8C0W
 X8KQTs8y8J2l4CXw/4BdxT8TtwEeIt56636fAcEIrYUBSxvzZclnn/+VrqjrwYcpKO
 PJlSl2GazMtsu9V7qpQVWYe7c9J7p2/HZC2i99Yp6RkBr8C8iO/JHAu/beIYbvld+g
 M0ELfLcqGpF9w==
Message-ID: <sashiko-outbox-284480@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/8] drm/bridge: Add Pixelworks PX8618 bridge driver
To: "Luca Weiss" <luca.weiss@fairphone.com>
Cc: linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, robh@kernel.org,
 conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261222-px8618-v2-5-5b8052d07339@fairphone.com>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
 <20261222-px8618-v2-5-5b8052d07339@fairphone.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 14:44:18 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/bridge: px8618 double drm_bridge_remove() and UAF on device
  unbind
- [Medium] drm/bridge: px8618 missing reset assertion on initial
  atomic_pre_enable()
--

commit 12a2bf2bd45688c2db11b405abd37ac3e25debc2
Author: Luca Weiss <luca.weiss@fairphone.com>

drm/bridge: Add Pixelworks PX8618 bridge driver

This commit adds a DRM bridge driver for the Pixelworks PX8618 IC that
manages its power, clock, and reset sequence across display enable and
disable transitions.

> diff --git a/drivers/gpu/drm/bridge/pixelworks-px8618.c b/drivers/gpu/drm=
/bridge/pixelworks-px8618.c
> new file mode 100644
> index 0000000000000..eb0ca8941a831
> --- /dev/null
> +++ b/drivers/gpu/drm/bridge/pixelworks-px8618.c
> @@ -0,0 +1,227 @@

[ ... ]

> +static void px8618_bridge_atomic_pre_enable(struct drm_bridge *bridge,
> +					    struct drm_atomic_commit *state)
> +{
> +	struct px8618_bridge *px =3D bridge_to_px8618_bridge(bridge);
> +	int ready_asserted;
> +	int ret;
> +	int idx;
> +
> +	if (!drm_bridge_enter(bridge, &idx))
> +		return;
> +
> +	ret =3D regulator_enable(px->vdd);
> +	if (ret) {
> +		dev_err(px->dev, "Failed to enable regulator: %d\n", ret);
> +		goto err_exit;
> +	}
> +
> +	ret =3D clk_prepare_enable(px->xin_clk);
> +	if (ret) {
> +		dev_err(px->dev, "Failed to enable xin clk: %d\n", ret);
> +		goto err_disable_reg;
> +	}
> +
> +	fsleep(3000);
> +
> +	ret =3D gpiod_direction_output(px->reset_gpio, 0);

[Severity: Medium]
Should reset_gpio be asserted at the start of
px8618_bridge_atomic_pre_enable() before enabling vdd and xin_clk?

px8618_bridge_probe() acquires reset_gpio with GPIOD_ASIS to preserve the
bootloader splash screen, so on the first enable after probe reset_gpio is
driven straight to de-asserted (0) without ever being asserted.  That skips
the reset pulse on initial bring-up and can leave the PX8618 in an
indeterminate or non-ABYP bootloader state until a full disable and
re-enable cycle occurs.

Calling gpiod_direction_output(px->reset_gpio, 1) before enabling vdd and
xin_clk would preserve the bootloader splash during probe while ensuring a
clean power-on reset on the first modeset.

[ ... ]

> +	px->bridge.of_node =3D dev->of_node;
> +	px->bridge.pre_enable_prev_first =3D true;
> +
> +	return devm_drm_bridge_add(dev, &px->bridge);
> +}
> +
> +static void px8618_bridge_remove(struct i2c_client *client)
> +{
> +	struct px8618_bridge *px =3D i2c_get_clientdata(client);
> +
> +	drm_bridge_unplug(&px->bridge);
> +}

[Severity: High]
Does pairing devm_drm_bridge_add() with drm_bridge_unplug() cause a double
drm_bridge_remove() and use-after-free on device unbind?

drm_bridge_unplug() calls drm_bridge_remove(), and devm_drm_bridge_add()
also registers drm_bridge_remove_void() as a devres action.  During unbind
or module unload, i2c_device_remove() calls px8618_bridge_remove() before
releasing devres, so drm_bridge_remove() runs twice on &px->bridge.

The second call destroys hpd_mutex and hpd_state_mutex again and drops an
extra bridge reference, freeing px prematurely before the earlier
drm_bridge_put_void() devres action runs on it.  Registering the bridge
with drm_bridge_add(&px->bridge) instead of devm_drm_bridge_add() avoids
the duplicate removal.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-px8618-v2-=
0-5b8052d07339@fairphone.com?part=3D5
