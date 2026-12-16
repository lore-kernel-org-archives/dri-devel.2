Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 136E6606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 07:30:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GntbepZr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6FE3211246F;
	Wed, 16 Dec 2026 07:30:27 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5576211246F
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 07:30:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4ED6961F4F;
 Wed, 16 Dec 2026 07:30:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E73291F01562;
 Wed, 16 Dec 2026 07:30:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797406220;
 bh=4Z+ZsVnWcaz1bGJ9TvMmKNjoxxRgU1PnTEMwUbtjnjQ=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=GntbepZrsld2jVRZ5+sn47wnf/BqOyZlzz1rIxF97VGNO+Cur1EWnWj9KWu2/yOty
 0n+nWfllTEmnPimsMo+VAAziAmV4Gcq9QmlvAJnMm/wSwTkPylWMAKr37CKID54vYM
 DRGGRcJQKBtG7+BXeF8lwonQxL6d4kzdgtkvZ2b4pXSHhbUy2HA2F+rfTPNJinKwKq
 VwRC9J0HxfktGdvJusKw+RvtFPb1oe5feUe4PWn/f6UO3zx5wc6u7QzgsyaEa7O5JP
 qYAPaXYrbKDP0xC2W3m/AZDa4rTUFO2hj1NPt5c8Hzf22pizgxKw/8Z/6v2tgiXTJ5
 ewPhSF56Ave2w==
Message-ID: <sashiko-outbox-272376@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 07/10] drm/bridge: sii902x: Adds initial system pm
 support
To: "Sen Wang" <sen@ti.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261216071555.3538537-8-sen@ti.com>
References: <20261216071555.3538537-1-sen@ti.com>
 <20261216071555.3538537-8-sen@ti.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 07:30:19 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/bridge: sii902x: UAF of sii902x->link in
  sii902x_bridge_detach()
--

commit ac2ed3247b990abf726702bfc8618af3aaca3a86
Author: Sen Wang <sen@ti.com>

drm/bridge: sii902x: Adds initial system pm support

This commit adds system suspend and resume support for the sii902x bridge
driver, resetting the chip and restoring TPI mode and interrupts on resume.
It also adds a stateless device link from the DRM device to the bridge to
order suspend and resume between the display controller and the bridge.

> diff --git a/drivers/gpu/drm/bridge/sii902x.c b/drivers/gpu/drm/bridge/si=
i902x.c
> index 3e793274d0a73..f9a9ff82761c3 100644
> --- a/drivers/gpu/drm/bridge/sii902x.c
> +++ b/drivers/gpu/drm/bridge/sii902x.c

[ ... ]

> @@ -463,6 +484,20 @@ static void sii902x_bridge_atomic_enable(struct drm_=
bridge *bridge,
>  	mutex_unlock(&sii902x->mutex);
>  }
> =20
> +/*
> + * Make the display controller suspend before and resume after the bridg=
e, so
> + * that the chip is set up again before the bridge is re-enabled on resu=
me.
> + */
> +static void sii902x_add_drm_link(struct sii902x *sii902x, struct drm_dev=
ice *drm)
> +{
> +	struct device *dev =3D &sii902x->i2c->dev;
> +
> +	sii902x->link =3D device_link_add(drm->dev, dev, DL_FLAG_STATELESS);
> +	if (!sii902x->link)
> +		dev_warn(dev, "failed to create device link to %s\n",
> +			 dev_name(drm->dev));
> +}

[ ... ]

> +static void sii902x_bridge_detach(struct drm_bridge *bridge)
> +{
> +	struct sii902x *sii902x =3D bridge_to_sii902x(bridge);
> +
> +	if (sii902x->link) {
> +		device_link_del(sii902x->link);
> +		sii902x->link =3D NULL;
> +	}
> +}

[Severity: High]
Can device_link_del(sii902x->link) here trigger a use-after-free?

device_del() calls device_links_purge(), which unregisters and frees all
links on the removed device, including DL_FLAG_STATELESS links.

If the sii902x I2C device is unregistered while attached, sii902x_remove()
calls drm_bridge_remove() without detaching the bridge, leaving struct
sii902x alive with a dangling sii902x->link after device_del() frees it.

When drm_encoder_cleanup() later runs drm_bridge_detach() ->
sii902x_bridge_detach(), device_link_del() operates on freed memory.
Using a managed link flag such as DL_FLAG_AUTOREMOVE_CONSUMER instead of
caching the pointer for device_link_del() avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216071555.3538=
537-1-sen@ti.com?part=3D7
