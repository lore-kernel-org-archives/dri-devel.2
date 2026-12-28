Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3994606A6A0
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 17:04:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BMPOCUQH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 345E010EF15;
	Mon, 28 Dec 2026 17:04:18 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6E9C410EF15
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 17:04:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2ABB742F78;
 Mon, 28 Dec 2026 17:04:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFA301F000D9;
 Mon, 28 Dec 2026 17:04:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798477448;
 bh=Bj+MT8BbtKsfFDnaD7gPtzZbuT6nPASaB48aYWHpMiU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=BMPOCUQH65UkBm9HE019W/3z/j2nRSoXtyBpHHdZbc3cYwUVh1pQZedGx4jA5LUOu
 SwJMKn+ZeuoKxbT9uEMRmX1tmdt1BaYl8VHfVZMAbDB+Z2D13BPWtLSHMoWw+zpnP5
 OkUSW6dy4cpg/KktNe47y8cDCgYlfTPbvig/PlglXiW8abWKYiZfMZ2tR3apHiLBdB
 YPTbM5gJ27mQHUU67+LNs6fP2DFm8TSP85IQO5MwS4WgJ39X+J4/QRG94/c7SURLz2
 S4hcJ2rWpkJekqi2RW/tJ++lT5MJEyoemuqDUfbSPtfjbH3WtQPcj4LWtu1QA7pjKD
 CajI+2yRKODPg==
Message-ID: <sashiko-outbox-290647@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/4] drm/fl2000: Add ITE IT66121 HDMI transmitter
 support
To: "Angel Gabriel Crispin Valdivia" <angelcrispinvaldivia@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261228-fl2000-upstream-v4-2-57ea7be1f93f@gmail.com>
References: <20261228-fl2000-upstream-v4-0-57ea7be1f93f@gmail.com>
 <20261228-fl2000-upstream-v4-2-57ea7be1f93f@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 17:04:07 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/fl2000: NULL regmap_bus bypasses IT66121 bank paging
- [Medium] drm/fl2000: priv->client UAF via regmap debugfs on teardown
- [Low] drm/fl2000: duplicate IT66121 bridge driver instead of reusing
  ite-it66121
- [Low] drm/fl2000: stale devres comment in it66121_i2c_init()
--

commit 1016c9594c51a2500376137894eba506586112f7
Author: Angel Gabriel Crispin Valdivia <angelcrispinvaldivia@gmail.com>

drm/fl2000: Add ITE IT66121 HDMI transmitter support

This commit probes the ITE IT66121 HDMI transmitter on the FL2000 I2C bus
and registers it as a DRM bridge with detect, EDID read, and atomic mode
programming support.

> diff --git a/drivers/gpu/drm/fl2000/fl2000_it66121.c b/drivers/gpu/drm/fl=
2000/fl2000_it66121.c
> new file mode 100644
> index 0000000000000..e6ba4934125a5
> --- /dev/null
> +++ b/drivers/gpu/drm/fl2000/fl2000_it66121.c

[ ... ]

> +static int it66121_regs_init(struct it66121_priv *priv, struct device *d=
ev)
> +{
> +	priv->regmap =3D devm_regmap_init(dev, NULL, priv, &it66121_regmap_conf=
ig);
> +	if (IS_ERR(priv->regmap))
> +		return PTR_ERR(priv->regmap);

[Severity: High]
Does passing a NULL regmap_bus here bypass bank paging in
it66121_regmap_banks?

When bus is NULL and config->read/write are unset, __regmap_init() installs
config->reg_read and config->reg_write directly:

drivers/base/regmap/regmap.c:__regmap_init() {
    ...
	} else if (!bus) {
		map->reg_read  =3D config->reg_read;
		map->reg_write =3D config->reg_write;
		map->reg_update_bits =3D config->reg_update_bits;

		map->defer_caching =3D false;
		goto skip_format_initialization;
    ...
}

Because _regmap_select_page() only runs in bus-backed helpers,
it66121_write_avi_infoframe() never selects Bank 1 for 0x158-0x165.
i2c_smbus_write_byte_data() truncates them to 0x58-0x65, overwriting
Bank 0 clock, PLL, and AFE registers and leaving Bank 1 unprogrammed.

Passing a static const struct regmap_bus with .reg_read and .reg_write
to devm_regmap_init() routes accesses through the paged bus helpers.

[ ... ]

> +static struct i2c_client *it66121_i2c_init(struct i2c_adapter *adapter)
> +{
> +	/*
> +	 * Not "it66121": that name would make the ite-it66121 driver, if built,
> +	 * try to bind this client and release our devres when its probe fails.
> +	 */
> +	struct i2c_board_info board_info =3D { I2C_BOARD_INFO("fl2000-it66121",=
 0) };

[Severity: Low]
Is this comment still accurate about releasing fl2000's devres?  In
it66121_create(), all devm allocations are attached to adapter->dev.parent
(the USB interface), not to client->dev, so a failed ite-it66121 probe on
this client would not release them.

[ ... ]

> +void it66121_destroy(struct drm_bridge *bridge)
> +{
> +	struct it66121_priv *priv =3D container_of(bridge, struct it66121_priv,=
 bridge);
> +
> +	drm_bridge_unplug(bridge);
> +
> +	/*
> +	 * The regmap and the devm reference to the bridge go with the USB inte=
rface, once it is
> +	 * unbound: nothing reaches the chip after drm_bridge_unplug().
> +	 */
> +	i2c_unregister_device(priv->client);
> +}

[Severity: Medium]
Can unregistering priv->client here cause a use-after-free if regmap
debugfs is read concurrently during USB disconnect?

CPU0                              CPU1
fl2000_disconnect()               regmap_read_debugfs()
  it66121_destroy()                 regmap_read()
    drm_bridge_unplug()               it66121_reg_read()
    i2c_unregister_device(client)
      kfree(client)
                                        i2c_smbus_read_byte_data(
                                            priv->client, ...)
                                            <-- use-after-free
devres_release_all()
  regmap_exit()
    regmap_debugfs_exit()

it66121_reg_read() does not call drm_bridge_enter(), so drm_bridge_unplug()
does not block debugfs reads, and devres only tears down priv->regmap after
fl2000_disconnect() returns.  The same window exists in it66121_create() if
devm_regmap_field_alloc() fails after devm_regmap_init().

Registering i2c_unregister_device() with devm_add_action_or_reset() before
it66121_regs_init() would ensure regmap_exit() runs before client is freed.

[ ... ]

> +	priv->bridge.type =3D DRM_MODE_CONNECTOR_HDMIA;
> +	priv->bridge.ops =3D DRM_BRIDGE_OP_DETECT | DRM_BRIDGE_OP_EDID;
> +
> +	drm_bridge_add(&priv->bridge);

[Severity: Low]
As reported by Jie Feng on v3 [1], could this reuse or extend
drivers/gpu/drm/bridge/ite-it66121.c instead of adding a separate IT66121
bridge driver?

Mainline ite-it66121.c already supports the same chip using
DRM_BRIDGE_OP_HDMI helpers rather than hand-rolled AVI InfoFrame packing.
Extending it via platform_data for non-DT probing, bridge unplug guards,
single-byte regmap I/O, and external DDC reads would avoid this duplication.

[1] https://lore.kernel.org/r/CABOQOSXsGJk8eu3J-P3wiKDrPQtVqyiMhNEq=3Ddup7h=
jXhtB3=3Dw@mail.gmail.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-fl2000-ups=
tream-v4-0-57ea7be1f93f@gmail.com?part=3D2
