Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 060AB606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 06:59:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BU3lwd5h
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 58DFA10E20E;
	Thu, 31 Dec 2026 06:59:51 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A3C6B10E20E
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 06:59:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6E0D342F22;
 Thu, 31 Dec 2026 06:59:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10F111F000DA;
 Thu, 31 Dec 2026 06:59:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798700384;
 bh=u0jwnCXF0lEMLNN4PsJszEza3NcmrfnpNQ1yYVHbaik=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=BU3lwd5hrCBkpdupqgHvp0ekt5K8sFqcXxYkoCHtqhK88PohtdIA9OKfLhbS88gAT
 pGpFUtjwPYpFMVaCR8RDT3n0dVibyTNo41+70seYI4rwSidGKC4ab6Oy4PcLrjMej2
 tWcnAT5ghhhMvnkyaZVeeRxlBb2Os+R4vmjyofvur/CxUo9Zjee+BND7Hc5V+vUNpa
 +ceoSE/LrisNWQ5vXbTGD5fn5zDQPQfxWArUv+gLAtaPsDZ4mbaYCedLCeD5a+bxQj
 iJ7uhZBpXcnEFvPK8dbrlkJdKZkI4QVrc8ar7QjvxmF5YV9X+Vu1m8pCMkBAhKe1iy
 yO/jnVIEOBdyw==
Message-ID: <sashiko-outbox-293653@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/5] drm/bridge: simple-bridge: keep CH7218A powered
 for HPD
To: "Xilin Wu" <sophon@radxa.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261231-b4-ps786-dts-v2-2-c78590cc480e@radxa.com>
References: <20261231-b4-ps786-dts-v2-0-c78590cc480e@radxa.com>
 <20261231-b4-ps786-dts-v2-2-c78590cc480e@radxa.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 06:59:43 +0000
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
- [High] drm/bridge: UAF in simple_bridge_detach() calling
  device_link_del()
- [Medium] drm/bridge: unsynchronized HPD power state in simple-bridge
--

commit a9f18821081fc3c8660a95c1e27bdf376a84d7c4
Author: Xilin Wu <sophon@radxa.com>

drm/bridge: simple-bridge: keep CH7218A powered for HPD

This commit keeps the CH7218A bridge powered from probe time and across
output blanking so HPD and DisplayPort AUX work before the first modeset.
It adds system sleep callbacks to power the bridge down during suspend and
links the display controller to the bridge to order suspend and resume.

> diff --git a/drivers/gpu/drm/bridge/simple-bridge.c b/drivers/gpu/drm/bri=
dge/simple-bridge.c
> index a1a1d8c4c035a..107a98803a06e 100644
> --- a/drivers/gpu/drm/bridge/simple-bridge.c
> +++ b/drivers/gpu/drm/bridge/simple-bridge.c

[ ... ]

> @@ -101,6 +108,16 @@ static const struct drm_connector_funcs simple_bridg=
e_con_funcs =3D {
>  	.atomic_destroy_state	=3D drm_atomic_helper_connector_destroy_state,
>  };
> =20
> +static void simple_bridge_detach(struct drm_bridge *bridge)
> +{
> +	struct simple_bridge *sbridge =3D drm_bridge_to_simple_bridge(bridge);
> +
> +	if (sbridge->link) {
> +		device_link_del(sbridge->link);
> +		sbridge->link =3D NULL;
> +	}
> +}
> +
>  static int simple_bridge_attach(struct drm_bridge *bridge,
>  				struct drm_encoder *encoder,
>  				enum drm_bridge_attach_flags flags)
> @@ -108,10 +125,18 @@ static int simple_bridge_attach(struct drm_bridge *=
bridge,
>  	struct simple_bridge *sbridge =3D drm_bridge_to_simple_bridge(bridge);
>  	int ret;
> =20
> +	/* Restore HPD before the display controller resumes sink detection. */
> +	if (sbridge->info->needs_power_for_hpd) {
> +		sbridge->link =3D device_link_add(bridge->dev->dev, sbridge->dev,
> +						DL_FLAG_STATELESS);
> +		if (!sbridge->link)
> +			return -EINVAL;
> +	}

[Severity: High]
Can simple_bridge_detach() trigger a use-after-free on sbridge->link?

When either bridge->dev->dev or sbridge->dev is removed via device_del(),
device_links_purge() unconditionally unregisters and frees all supplier and
consumer links, including stateless links.

With a DRM driver using drmm_mode_config_init() (such as msm),
drm_encoder_cleanup() -> drm_bridge_detach() -> simple_bridge_detach() is
deferred to drm_dev_release().  If bridge->dev->dev is removed while
userspace holds /dev/dri/cardX open, device_links_purge() frees
sbridge->link and closing the fd later calls device_link_del() on freed
memory.  Removing sbridge->dev while the bridge is still attached hits the
same problem because a stateless link does not unbind the consumer.

Using DL_FLAG_AUTOREMOVE_CONSUMER without caching the link pointer or
calling device_link_del() in simple_bridge_detach() avoids this.

[ ... ]

> +static int simple_bridge_power_on_for_hpd(struct simple_bridge *sbridge)
> +{
> +	int ret;
> +
> +	if (sbridge->hpd_powered)
> +		return 0;
> +
> +	if (sbridge->vdd && !sbridge->hpd_vdd_enabled) {
> +		ret =3D regulator_enable(sbridge->vdd);
> +		if (ret)
> +			return ret;
> +
> +		sbridge->hpd_vdd_enabled =3D true;
> +	}
> +
> +	ret =3D gpiod_set_value_cansleep(sbridge->enable, 1);
> +	if (ret) {
> +		simple_bridge_disable_vdd(sbridge);
> +		return ret;
> +	}
> +
> +	sbridge->hpd_powered =3D true;
> +	return 0;
> +}

[ ... ]

> @@ -138,6 +214,14 @@ static void simple_bridge_enable(struct drm_bridge *=
bridge,
>  	struct simple_bridge *sbridge =3D drm_bridge_to_simple_bridge(bridge);
>  	int ret;
> =20
> +	if (sbridge->info->needs_power_for_hpd) {
> +		/* Retry if the supply or the enable GPIO failed on resume. */
> +		ret =3D simple_bridge_power_on_for_hpd(sbridge);
> +		if (ret)
> +			drm_err(bridge->dev, "Failed to power on bridge: %d\n", ret);
> +		return;
> +	}

[ ... ]

> +static int simple_bridge_suspend(struct device *dev)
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
> +	sbridge->hpd_powered =3D false;
> +	ret =3D simple_bridge_disable_vdd(sbridge);
> +	if (ret)
> +		simple_bridge_power_on_for_hpd(sbridge);
> +
> +	return ret;
> +}

[Severity: Medium]
Can simple_bridge_enable() race with simple_bridge_suspend(),
simple_bridge_resume(), or simple_bridge_power_off() on hpd_powered and
hpd_vdd_enabled?

The PM and devm callbacks run under device_lock(sbridge->dev), while
simple_bridge_enable() runs in DRM atomic commit context without that lock.
A stateless device link only orders PM callbacks and does not stop
non-freezable output_poll_work on system_wq for DRM drivers that suspend
without drm_kms_helper_poll_disable() (such as atmel-hlcdc):

CPU0                                CPU1
simple_bridge_suspend()
  gpiod_set_value_cansleep(..., 0)
  hpd_powered =3D false
  simple_bridge_disable_vdd()
    regulator_disable(vdd) (sleeps)
                                    simple_bridge_enable()
                                      simple_bridge_power_on_for_hpd()
                                        sees !hpd_powered
                                        sees hpd_vdd_enabled =3D=3D true
                                        skips regulator_enable(vdd)
                                        gpiod_set_value_cansleep(..., 1)
                                        hpd_powered =3D true
    hpd_vdd_enabled =3D false         <-- vdd off while hpd_powered =3D=3D =
true

With hpd_powered left true, later resume or enable calls return early and
never re-enable vdd.  A similar race between simple_bridge_resume() and
simple_bridge_enable() can call regulator_enable() twice and permanently
leak a regulator reference.

On driver unbind, simple_bridge_power_off() can also race with
simple_bridge_enable() from a still-attached consumer right before devm
releases vdd and enable, causing a regulator imbalance or use-after-free.

Serializing the HPD power helpers with a mutex in struct simple_bridge and
guarding callbacks with drm_bridge_enter() and drm_bridge_unplug() avoids
these races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-b4-ps786-d=
ts-v2-0-c78590cc480e@radxa.com?part=3D2
