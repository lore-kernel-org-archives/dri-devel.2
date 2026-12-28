Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4353D606A686
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 11:37:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MTVGx3rr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9720C10EDEF;
	Mon, 28 Dec 2026 11:37:14 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EB83B10EDFD
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 11:37:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 92FB340FFA;
 Mon, 28 Dec 2026 11:37:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41E721F000DB;
 Mon, 28 Dec 2026 11:37:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798457824;
 bh=yAyDpgElakWuSzw22jGDyvvhiYd7Os9sqNKL/bwq+wo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=MTVGx3rry7lJkf5gyIbwpQAWj/0IfwUAqInSWP9uWoMGPpZCohip0jzHZfFyktJE8
 dc/yRhQ5iwVf4rul/4AE6vue92qxYvQSmJPaAgWrdzfXaAxAyH6ty+KSV0wifSEEFK
 AuvML1AcSObTNGGBlp/vLbN9pX0/D4J5+ZyMsU/FFsM9kyhGiDfgNQBbO93njK9amY
 /Rt/mcDo4zojz09M2afviIFc8Rooius8HnbmzlU7LygxLVgPm3hfwDZau02qEUi56n
 vqrQgPoKdjwDnQQyH69THxDh306dzjypEVDkiJ1NLcuJ0NOpEjJarAzRRoSKF0Z1T5
 OpFZ556AZcBvQ==
Message-ID: <sashiko-outbox-290315@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 05/11] drm/bridge: tc358762: add SPI master support
 to control panels
To: "Andreas Kemnade" <andreas@kemnade.info>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261228-b2-panel-via-bridge-v2-5-d33db8c0c0b5@kemnade.info>
References: <20261228-b2-panel-via-bridge-v2-0-d33db8c0c0b5@kemnade.info>
 <20261228-b2-panel-via-bridge-v2-5-d33db8c0c0b5@kemnade.info>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 11:37:03 +0000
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

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] drm/bridge: tc358762: circular probe deferral deadlock in
  tc358762_probe()
- [High] drm/bridge: tc358762: positive return in
  tc358762_spi_transfer_one() times out
- [Medium] drm/bridge: tc358762: unchecked NULL from
  devm_spi_alloc_host()
- [Medium] drm/bridge: tc358762: missing SPI controller capability
  fields in probe
- [Medium] drm/bridge: tc358762: missing of_device_is_available() check
  on spi subnode
- [Medium] drm/bridge: tc358762: spi_node refcount leak and fwnode
  mismatch in probe
- [Medium] drm/bridge: tc358762: DSI detached before SPI unregister
  during devm teardown
- [Medium] drm/bridge: tc358762: unlocked DSI write in tc358762_enable()
  races with SPI
- [Medium] drm/bridge: tc358762: mark pre_enabled true after init
  failure
--

commit 4b9f6e00877d0cedddf4d35b50675c95b225ca58
Author: Andreas Kemnade <andreas@kemnade.info>

drm/bridge: tc358762: add SPI master support to control panels

This commit adds an optional SPI host controller to the tc358762 DSI-to-DPI
bridge driver so downstream panels with an SPI control interface can be
driven through the bridge's WCMDQUE register.

> diff --git a/drivers/gpu/drm/bridge/tc358762.c b/drivers/gpu/drm/bridge/t=
c358762.c
> index 58f798b2bc024..c5ddfce549bfb 100644
> --- a/drivers/gpu/drm/bridge/tc358762.c
> +++ b/drivers/gpu/drm/bridge/tc358762.c

[ ... ]

> @@ -253,15 +264,30 @@ static void tc358762_pre_enable(struct drm_bridge *=
bridge,
>  	if (bridge_state->output_bus_cfg.flags & DRM_BUS_FLAG_DE_LOW)
>  		ctx->lcdctrl |=3D LCDCTRL_DE_POL;
> =20
> +	/*
> +	 * value just copied from vendor driver, no idea which settings
> +	 * are configured
> +	 */
> +	if (ctx->spi)
> +		tc358762_write(ctx, SPITCR1, 0x00000122);
> +
>  	tc358762_write(ctx, PPI_STARTPPI, PPI_STARTPPI_STARTPPI);
>  	tc358762_write(ctx, DSI_STARTDSI, DSI_STARTDSI_STARTDSI);
> =20
>  	msleep(100);
> =20
> +	/*
> +	 * no idea when CS is actually asserted, maybe once per handling of
> +	 * one packet written to WCMDQUE? Maybe just after setting SPI_SEL_CS0
> +	 */
> +	if (ctx->spi)
> +		tc358762_write(ctx, SPICMR, SPI_SEL_CS0);
> +
>  	ret =3D tc358762_clear_error(ctx);
>  	if (ret < 0)
>  		dev_err(ctx->dev, "error initializing bridge (%d)\n", ret);
> =20
> +	guard(mutex)(&ctx->spi_lock);
>  	ctx->pre_enabled =3D true;
>  }

[Severity: Medium]
Should ctx->pre_enabled be set to true when regulator_enable() or
tc358762_clear_error() fails?

tc358762_spi_transfer_one() relies solely on ctx->pre_enabled to decide
whether the bridge is ready for WCMDQUE writes.  If regulator_enable() or
any register write fails during tc358762_pre_enable(), setting
ctx->pre_enabled unconditionally allows SPI transfers to be sent to an
unpowered bridge or an unconfigured SPI master.  Tracking SPI readiness
separately from regulator balance avoids this.

[Severity: Medium]
Can tc358762_enable() race with tc358762_spi_transfer_one() on the MIPI DSI
host?

Once tc358762_pre_enable() sets ctx->pre_enabled and releases ctx->spi_lock,
SPI transfers can run concurrently with tc358762_enable(), which calls
tc358762_write(ctx, LCDCTRL, ctx->lcdctrl) without holding ctx->spi_lock:

CPU0 (modeset)                    CPU1 (SPI transfer)
tc358762_pre_enable()
  lock(&ctx->spi_lock)
  ctx->pre_enabled =3D true
  unlock(&ctx->spi_lock)
                                  tc358762_spi_transfer_one()
                                    lock(&ctx->spi_lock)
tc358762_enable()                   mipi_dsi_generic_write()
  tc358762_write(ctx, LCDCTRL, ...)   ...
    mipi_dsi_generic_write()  <-- concurrent unlocked DSI transfer

mipi_dsi_device_transfer() provides no core serialization, and DSI hosts
such as vc4_dsi and nwl-dsi do not lock ops->transfer() internally, so
concurrent transfers can corrupt FIFO or transfer state.  Acquiring
ctx->spi_lock in tc358762_enable() would serialize its write with SPI
transfers.

[ ... ]

> @@ -317,6 +343,41 @@ static int tc358762_parse_dt(struct tc358762 *ctx)
>  	return 0;
>  }
> =20
> +static int tc358762_spi_transfer_one(struct spi_controller *ctlr,
> +				     struct spi_device *spi,
> +				     struct spi_transfer *t)
> +{

[ ... ]

> +	put_unaligned_le16(WCMDQUE, data);
> +	memcpy(data + 2, t->tx_buf, t->len);
> +
> +	return mipi_dsi_generic_write(dsi, data, t->len + 2);
> +}

[Severity: High]
Can this return value cause every SPI transfer to time out?

mipi_dsi_generic_write() returns the positive number of bytes transmitted on
success (for example, dw_mipi_dsi_host_transfer() returns packet.size).
spi_transfer_one_message() treats any positive return from transfer_one() as
an in-flight asynchronous transfer and waits in spi_transfer_wait() for
spi_finalize_current_transfer(), which tc358762_spi_transfer_one() never
calls.

As a result, every successful SPI write stalls for at least 200 ms and fails
with -ETIMEDOUT on spec-compliant DSI hosts.  Storing the ssize_t result and
returning 0 on non-negative success (or the negative error code on failure)
would match the transfer_one() contract.

[ ... ]

> @@ -341,6 +403,22 @@ static int tc358762_probe(struct mipi_dsi_device *ds=
i)
> =20
>  	ctx->dev =3D dev;
>  	ctx->pre_enabled =3D false;
> +	mutex_init(&ctx->spi_lock);
> +
> +	if (IS_ENABLED(CONFIG_SPI)) {
> +		spi_node =3D of_get_child_by_name(dev->of_node, "spi");
> +		if (spi_node) {

[Severity: Medium]
Should tc358762_probe() check of_device_is_available(spi_node) before
registering the SPI controller?

of_get_child_by_name() returns disabled nodes as well, so a spi child node
with status =3D "disabled" still registers an SPI host and causes
tc358762_pre_enable() to program SPITCR1 and SPICMR.

> +			ctx->spi =3D devm_spi_alloc_host(dev, 0);
> +			spi_controller_set_devdata(ctx->spi, ctx);

[Severity: Medium]
Can devm_spi_alloc_host() return NULL here?

If allocation or devres registration fails, spi_controller_set_devdata()
immediately triggers a NULL pointer dereference and spi_node is leaked.

> +			ctx->spi->transfer_one =3D tc358762_spi_transfer_one;
> +			ctx->spi->dev.of_node =3D spi_node;

[Severity: Medium]
Does assigning ctx->spi->dev.of_node =3D spi_node leak the spi_node referen=
ce
and leave dev.fwnode out of sync?

of_node_put(spi_node) is only called if devm_spi_register_controller()
fails, and spi_controller_release() does not drop dev.of_node, so spi_node
leaks on every successful probe, later probe deferral or error, and unbind.
In addition, __spi_alloc_controller() sets both dev.fwnode and dev.of_node
to the parent bridge node, so overwriting only dev.of_node leaves dev.fwnode
pointing to the parent.  Using device_set_node(&ctx->spi->dev,
of_fwnode_handle(spi_node)) together with a devm action calling
of_node_put(spi_node) fixes both.

> +			ret =3D devm_spi_register_controller(dev, ctx->spi);
> +			if (ret < 0) {
> +				of_node_put(spi_node);
> +				return dev_err_probe(dev, ret, "register spi controller  failed\n");
> +			}
> +		}
> +	}

[Severity: Medium]
Should ctx->spi initialize bits_per_word_mask, flags, and max transfer size
callbacks before registration?

Leaving bits_per_word_mask at 0 bypasses word-width checks in
__spi_validate_bits_per_word(), so non-8-bit transfers are accepted and
tc358762_spi_transfer_one() silently copies raw host-endian bytes without
checking t->bits_per_word.  Leaving flags at 0 allows TX+RX messages to pass
__spi_validate(), execute the TX write on hardware, and fail mid-message on
the RX transfer instead of being rejected upfront via
SPI_CONTROLLER_HALF_DUPLEX | SPI_CONTROLLER_NO_RX.  Leaving
max_transfer_size and max_message_size NULL also makes the SPI core report
SIZE_MAX instead of the 6-byte limit enforced in
tc358762_spi_transfer_one().

[Severity: High]
Can registering the SPI controller before tc358762_parse_dt() deadlock
display bringup when the child SPI panel defers or is built as a module?

devm_spi_register_controller() instantiates the child panel spi_device, and
tc358762_parse_dt() -> devm_drm_of_get_bridge() immediately looks up that
panel.  If the panel driver is a loadable module (or probes asynchronously,
or defers), devm_drm_of_get_bridge() returns -EPROBE_DEFER, unwinding devres
and calling devm_spi_unregister_controller(), which destroys the child
spi_device before the panel driver can bind.

When the panel module loads later, bus_add_driver() only scans currently
registered SPI devices and never re-triggers deferred probe of tc358762, so
the display never comes up.  Decoupling the SPI host controller lifetime
from the bridge consumer probe (for example via an auxiliary_device) would
break this cycle.

[Severity: Medium]
Does registering the SPI controller before devm_mipi_dsi_attach() allow SPI
transfers to run after the DSI device is detached during unbind?

On unbind, devres unwinds in LIFO order: devm_mipi_dsi_detach() detaches
dsi from its host and devm_drm_bridge_remove() removes the bridge without
clearing ctx->pre_enabled, before devm_spi_unregister_controller()
unregisters child SPI devices and drains the transfer queue.  Any concurrent
SPI transfer or child .remove() transfer in that window passes the
ctx->pre_enabled check and calls mipi_dsi_generic_write() on an
already-detached DSI device.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-b2-panel-v=
ia-bridge-v2-0-d33db8c0c0b5@kemnade.info?part=3D5
