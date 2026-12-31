Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65AA7606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 08:28:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V4lkbFEX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BF53A10E091;
	Thu, 31 Dec 2026 08:28:47 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B348810E091
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 08:28:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6E59440B00;
 Thu, 31 Dec 2026 08:28:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF3C11F000DA;
 Thu, 31 Dec 2026 08:28:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798705721;
 bh=oy9az+T89sC/Z6g4RuiXEjgLnJpo3Zhhc7hywsMndds=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=V4lkbFEXqAP0IpEF46t9XCt2i46X1RZ1vAVilYUeB1YmZUeeeTYiAi1Hb1hIdcQ/D
 jOhMJJ2/xGJjds1AjEONroYmhvODv03THOQQfdhncUvk96XpfHno9NC8Pha0btnnx/
 zv0Nzsw4QV26uTdcOS9b4rljEv0vRdQVBprRI/GACO2ko2b/HSH7MaQKs5boRUwd/I
 rvH+RkYO48CvyTfKhvzdY5gFeaVAYLXAbppezsX8h+ULN4epcOwpJMKjYohucO2CxA
 Bh58wPSGEQn5X83SkKe43857lmRjqiHwQSzD+C2TdIsEKV0L+a4NGfNtaJdUAjpdPC
 cIuPoZZKfAsKQ==
Message-ID: <sashiko-outbox-293722@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/8] drm/bridge: Add Pixelworks PX8618 bridge driver
To: "Luca Weiss" <luca.weiss@fairphone.com>
Cc: linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, robh@kernel.org,
 conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261231-px8618-v3-5-6d62359c07c0@fairphone.com>
References: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
 <20261231-px8618-v3-5-6d62359c07c0@fairphone.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 08:28:40 +0000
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/bridge: px8618 skips reset assertion on initial
  atomic_pre_enable()
- [Medium] drm/bridge: px8618: missing unplug guard in
  px8618_bridge_attach()
--

commit 06641815bd4f60d7c6df29467feb77e23b1069e8
Author: Luca Weiss <luca.weiss@fairphone.com>

drm/bridge: Add Pixelworks PX8618 bridge driver

This commit adds a basic DRM bridge driver for the Pixelworks PX8618 IC
that manages its clock, regulator, and GPIO resources so the chip can be
powered on in Analog Bypass mode and turned off with the display panel.

> diff --git a/drivers/gpu/drm/bridge/pixelworks-px8618.c b/drivers/gpu/drm=
/bridge/pixelworks-px8618.c
> new file mode 100644
> index 0000000000000..4c750e4ebfb0f
> --- /dev/null
> +++ b/drivers/gpu/drm/bridge/pixelworks-px8618.c

[ ... ]

> +static int px8618_bridge_attach(struct drm_bridge *bridge,
> +				struct drm_encoder *encoder,
> +				enum drm_bridge_attach_flags flags)
> +{
> +	if (!(flags & DRM_BRIDGE_ATTACH_NO_CONNECTOR))
> +		return -EINVAL;
> +
> +	struct drm_bridge *next_bridge __free(drm_bridge_put) =3D
> +		of_drm_get_bridge_by_endpoint(bridge->of_node, 1, 0);
> +	if (IS_ERR(next_bridge))
> +		return PTR_ERR(next_bridge);
> +
> +	return drm_bridge_attach(encoder, next_bridge, bridge,
> +				 DRM_BRIDGE_ATTACH_NO_CONNECTOR);
> +}

[Severity: Medium]
Can px8618_bridge_attach() use-after-free bridge->of_node if the I2C device
is removed concurrently?

px8618_bridge_probe() stores dev->of_node in px->bridge.of_node without
taking an extra reference, and drm_bridge_attach() neither checks
bridge->unplugged nor enters SRCU before invoking the attach callback.

When a dynamic DT overlay containing this device is removed while an
upstream driver holds a bridge reference, drm_bridge_unplug() does not wait
for px8618_bridge_attach():

CPU0                              CPU1
of_overlay_remove()               drm_bridge_attach()
  i2c_unregister_device()           px8618_bridge_attach()
    fwnode_handle_put(...)
    px8618_bridge_remove()
      drm_bridge_unplug()
        synchronize_srcu(...)
  free_overlay_changeset()
    of_node_put() -> kfree(node)
                                      of_drm_get_bridge_by_endpoint(...)
                                        <-- use-after-free

Guarding px8618_bridge_attach() with drm_bridge_enter() and
drm_bridge_exit(), or resolving px->bridge.next_bridge in
px8618_bridge_probe(), would avoid dereferencing a freed device_node.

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
Does the first px8618_bridge_atomic_pre_enable() skip asserting reset_gpio?

px8618_bridge_probe() requests reset_gpio with GPIOD_ASIS to preserve the
bootloader splash screen, and reset is only asserted later in
px8618_bridge_release_resources().  On the first enable, reset_gpio is
driven straight to logical 0 after enabling vdd and xin_clk.

Without an initial reset pulse, the chip can remain in a non-ABYP
bootloader state or power up with reset de-asserted across the power and
clock ramp until a full disable and re-enable cycle occurs.

Asserting reset with gpiod_direction_output(px->reset_gpio, 1) before
enabling vdd and xin_clk would give a clean reset on the first enable while
still keeping the splash screen intact until DRM takes over.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-px8618-v3-=
0-6d62359c07c0@fairphone.com?part=3D5
