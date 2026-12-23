Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9CF5606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 16:57:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VjamshlJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 440CF10FD5F;
	Wed, 23 Dec 2026 16:57:32 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AB03410FD5F
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 16:57:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E274560125;
 Wed, 23 Dec 2026 16:57:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B36E1F000D9;
 Wed, 23 Dec 2026 16:57:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798045045;
 bh=Hjro7OMHog+CMTLTKzpS57FDOG706CB9kI8iIsWTRb4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=VjamshlJLktkfkL2kO+J167DXlGYd+DNea8Erq0kHpRq66cuOLF9jOJhfwzCEckIj
 1tIiCICwO1nCZfKfFyX3yg/UpT7ZOfqafupysb/5AUZQwvJ/DCLwy/S9Ltm1gcezWa
 wYJdwsAyRf+KhkMu3LWI0K0/JLOYpOll0U90b8ijN8J0bnunrwS/mAOLPZMvXliM7t
 BEY3/D6Ng7zyUT3pX+fcJHtI41+HGDw0eP0Z5//lpFbBLo5e3hTBvaoN/MUyluRi+P
 ot+kr+GjYJzqzn+c/TSBQbMd1Iz1/vKI39uoANhrq3X69LLZy/RjBQZrqKzPMX8pyC
 AXIXBRMbpfwVA==
Message-ID: <sashiko-outbox-286440@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/4] drm/bridge: Add THine THC63LVD827 LVDS encoder
To: "Francesco Dolcini" <francesco@dolcini.it>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261223164437.382072-3-francesco@dolcini.it>
References: <20261223164437.382072-1-francesco@dolcini.it>
 <20261223164437.382072-3-francesco@dolcini.it>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 16:57:24 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/bridge: UAF of devm supplies and GPIOs on thc63lvd827
  platform unbind
- [Medium] drm/bridge: thc63lvd827_atomic_check() clobbers bus flags and
  omits sync edge
- [Medium] drm/bridge: thc63lvd827_atomic_post_disable() leaks regulator
  count on error
- [Medium] drm/bridge: thc63lvd827 drives active-high GPIOs while
  supplies are disabled
- [Low] drm/bridge: thc63lvd827_probe() silently ignores dual-link
  port@2 in DT
--

commit 30290413997ea53c17a7a7f8926b86c1e38e11ed
Author: Francesco Dolcini <francesco.dolcini@toradex.com>

drm/bridge: Add THine THC63LVD827 LVDS encoder

This commit adds a DRM bridge driver for the THine THC63LVD827 DPI to
LVDS bridge, supporting configurable LVDS data mapping in single-link
mode.

> diff --git a/drivers/gpu/drm/bridge/thc63lvd827.c b/drivers/gpu/drm/bridg=
e/thc63lvd827.c
> new file mode 100644
> index 0000000000000..43d9e47559a9b
> --- /dev/null
> +++ b/drivers/gpu/drm/bridge/thc63lvd827.c

[ ... ]

> +static int thc63lvd827_atomic_check(struct drm_bridge *bridge,
> +				    struct drm_bridge_state *bridge_state,
> +				    struct drm_crtc_state *crtc_state,
> +				    struct drm_connector_state *conn_state)
> +{
> +	struct thc63lvd827 *thc63lvd827 =3D bridge_to_thc63lvd827(bridge);
> +
> +	bridge_state->input_bus_cfg.flags =3D thc63lvd827->timings.input_bus_fl=
ags;
> +
> +	return 0;
> +}

[Severity: Medium]
Does overwriting bridge_state->input_bus_cfg.flags here drop bus flags
propagated from the downstream panel?

drm_atomic_bridge_propagate_bus_flags() populates input_bus_cfg.flags
from the downstream bridge or connector before atomic_check() runs, so
assigning timings.input_bus_flags directly discards flags like
DRM_BUS_FLAG_DE_LOW.  Only the sampling-edge bits should be replaced.

thc63lvd827_probe() also omits the matching DRM_BUS_FLAG_SYNC_SAMPLE_*
flag, so controllers that configure sync edges independently (such as
tidss_dispc) can drive HSYNC/VSYNC on the wrong clock edge.

Finally, populating bridge.timings causes drivers like mxsfb and lcdif
to prefer bridge->timings->input_bus_flags over
bridge_state->input_bus_cfg.flags, which likewise drops downstream DE
polarity.

[ ... ]

> +static void thc63lvd827_atomic_post_disable(struct drm_bridge *bridge,
> +					    struct drm_atomic_commit *commit)
> +{
> +	struct thc63lvd827 *thc63lvd827 =3D bridge_to_thc63lvd827(bridge);
> +	int ret;
> +
> +	if (!thc63lvd827->powered)
> +		return;
> +
> +	thc63lvd827->powered =3D false;
> +
> +	gpiod_set_value_cansleep(thc63lvd827->pd_gpio, 1);
> +
> +	ret =3D regulator_bulk_disable(ARRAY_SIZE(thc63lvd827_supplies),
> +				     thc63lvd827->supplies);
> +	if (ret)
> +		dev_err(thc63lvd827->dev, "failed to disable regulators: %d\n", ret);
> +}

[Severity: Medium]
Can clearing thc63lvd827->powered before regulator_bulk_disable()
succeeds leak a regulator enable count?

On error, regulator_bulk_disable() re-enables any supplies it already
disabled, leaving all four enabled.  The next pre_enable then calls
regulator_bulk_enable() again, leaking an enable reference so the
supplies cannot power down and _regulator_put() warns on unbind.

Clearing powered only when regulator_bulk_disable() returns 0 and
skipping regulator_bulk_enable() when powered is already true would keep
the counts balanced.

[ ... ]

> +	thc63lvd827->mode_gpio =3D devm_gpiod_get_optional(dev, "mode", GPIOD_O=
UT_HIGH);
> +	if (IS_ERR(thc63lvd827->mode_gpio))
> +		return dev_err_probe(dev, PTR_ERR(thc63lvd827->mode_gpio),
> +				     "failed to get MODE GPIO\n");

[Severity: Medium]
Does requesting mode_gpio with GPIOD_OUT_HIGH back-power the chip before
its supplies are enabled?

On boards with switchable regulators, driving active-high control inputs
while iovcc and vcc are off feeds current through the input ESD clamp
diodes.  thc63lvd827_atomic_post_disable() has the same issue, disabling
the regulators while mode_gpio, map_gpio, and b6b8_gpio remain high.

Requesting mode_gpio as GPIOD_OUT_LOW, asserting it after
regulator_bulk_enable() in atomic_pre_enable(), and driving all three
control GPIOs low before regulator_bulk_disable() would avoid this.

[ ... ]

> +	thc63lvd827->bridge.next_bridge =3D of_drm_get_bridge_by_endpoint(dev->=
of_node, 1, 0);
> +	if (IS_ERR(thc63lvd827->bridge.next_bridge))
> +		return dev_err_probe(dev, PTR_ERR(thc63lvd827->bridge.next_bridge),
> +				     "failed to get downstream bridge\n");

[Severity: Low]
Should thc63lvd827_probe() reject device trees that describe a dual-link
output on port@2 instead of silently probing in single-link mode?

The binding defines port@2 as the second LVDS link, but this driver only
supports single-link output and forces mode_gpio high.  Checking for a
connected port@2 endpoint and returning -EOPNOTSUPP would prevent silent
misconfiguration on dual-link hardware.

[ ... ]

> +	return devm_drm_bridge_add(dev, &thc63lvd827->bridge);
> +}

[Severity: High]
Can unbinding the platform device while the bridge is attached cause a
use-after-free on thc63lvd827->supplies and the GPIO descriptors?

The bridge struct stays alive via bridge.refcount until the encoder
detaches, while supplies and the four GPIOs are freed by devres on
unbind.  devm_drm_bridge_add() only registers drm_bridge_remove(), which
does not detach the bridge or synchronize with active callbacks:

CPU0 (platform unbind)            CPU1 (DRM modeset / teardown)
devres_release_all()
  drm_bridge_remove()
  gpiod_put()
  regulator_bulk_free()
    _regulator_put()
    kfree(regulator)
  kfree(thc63lvd827->supplies)
                                  thc63lvd827_atomic_post_disable()
                                    gpiod_set_value_cansleep(...)
                                    regulator_bulk_disable(supplies)
                                      <-- use-after-free

Unbinding while thc63lvd827->powered is true also leaves the regulators
enabled when devres puts them, hitting WARN_ON(regulator->enable_count)
in _regulator_put().

Guarding hardware access in pre_enable and post_disable with
drm_bridge_enter()/drm_bridge_exit() and calling drm_bridge_unplug()
(and disabling enabled supplies) on unbind would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223164437.3820=
72-1-francesco@dolcini.it?part=3D2
