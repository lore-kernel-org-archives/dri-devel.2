Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49513606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:52:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TajtTk6v
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AE8C410E545;
	Wed, 23 Dec 2026 12:52:22 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F1BC810E545
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 12:52:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 31D5360CF5;
 Wed, 23 Dec 2026 12:52:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5DB81F000D9;
 Wed, 23 Dec 2026 12:52:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798030334;
 bh=cP4Q9EllsHf9bVBwukg4V7+pOpMEJV0OhAlNl49MwtU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=TajtTk6vN5haAzIEk8X6q63o0GmGR6YoMipisW0QQMNih6BbTFsfZSVlJN7rDYxrM
 pPFDP8oxb5IiqK3RXO8aQ5oFgo2h/yxHboA7YN4DaiRPmtdteMYijjMTlcWgDnExW8
 nQ4aE/5iB5vtUPfPET2ogDQmXjvv21PZKzPArxzvtiUEfq4cdvzgg5hVhSfJY8N3ra
 f4PiDe3ZayzH04ws5FGf4dfa1T/KEa+4w3G+SuXeGydCNw/7d6eUFLZV2c/JeVIRYC
 3irLe7QPTU4o0nh+bzuMLazfPab8fLmUMStFUiur7UeWl4t532MxAQldG+hFYocQD3
 k0uR2a44V7fTw==
Message-ID: <sashiko-outbox-286149@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 02/27] drm/connector: Add HDMI 2.1 FRL infrastructure
To: "Cristian Ciocaltea" <cristian.ciocaltea@collabora.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261223-hdmi21-frl-v1-2-ec4c74878c2e@collabora.com>
References: <20261223-hdmi21-frl-v1-0-ec4c74878c2e@collabora.com>
 <20261223-hdmi21-frl-v1-2-ec4c74878c2e@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 12:52:14 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] drm/connector: FRL validation in drmm_connector_hdmi_init()
  lacks rollback
- [Low] drm/connector: missing locking and context docs for HDMI 2.1 FRL
  callbacks
--

commit a3d59729300b287e9ee4d80d0804c2aa9e821f44
Author: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

drm/connector: Add HDMI 2.1 FRL infrastructure

This commit adds the HDMI 2.1 FRL callbacks, rate and lane limit fields,
state tracking, and helper infrastructure to the DRM HDMI connector
framework, and updates drmm_connector_hdmi_init() to validate the new
callbacks and limits.

> diff --git a/drivers/gpu/drm/drm_connector.c b/drivers/gpu/drm/drm_connec=
tor.c
> index 1af1fbb816b3f..a853cbeeb015d 100644
> --- a/drivers/gpu/drm/drm_connector.c
> +++ b/drivers/gpu/drm/drm_connector.c

[ ... ]

> @@ -643,6 +668,34 @@ int drmm_connector_hdmi_init(struct drm_device *dev,
>  		connector->hdmi.max_tmds_char_rate =3D hdmi_funcs->supported_tmds_char=
_rate;
>  	}
> =20
> +	if (hdmi_funcs->supported_frl_rate_per_lane) {
> +		if (hdmi_funcs->supported_frl_rate_per_lane >
> +				connector->hdmi.max_frl_rate_per_lane) {
> +			drm_err(dev, "Enforced max_frl_rate_per_lane exceeds %u spec limit\n",
> +				connector->hdmi.max_frl_rate_per_lane);
> +			return -EINVAL;
> +		}
> +
> +		connector->hdmi.max_frl_rate_per_lane =3D hdmi_funcs->supported_frl_ra=
te_per_lane;
> +	}
> +
> +	if (hdmi_funcs->supported_frl_lanes) {
> +		if (hdmi_funcs->supported_frl_lanes > connector->hdmi.max_frl_lanes) {
> +			drm_err(dev, "Enforced max_frl_lanes exceeds %u spec limit\n",
> +				connector->hdmi.max_frl_lanes);
> +			return -EINVAL;
> +		}
> +
> +		connector->hdmi.max_frl_lanes =3D hdmi_funcs->supported_frl_lanes;
> +	}
> +
> +	if (connector->hdmi.max_frl_lanes &&
> +	    !hdmi_is_valid_frl_config(connector->hdmi.max_frl_rate_per_lane,
> +				      connector->hdmi.max_frl_lanes)) {
> +		drm_err(dev, "Invalid FRL rate/lanes configuration\n");
> +		return -EINVAL;
> +	}
> +

[Severity: Low]
Can these -EINVAL returns leave a partially initialized drm_connector
registered on dev->mode_config.connector_list and object_idr?

drmm_connector_init() has already added the connector and registered
drm_connector_cleanup_action().  If a caller treats a connector init
failure as non-fatal or frees non-drmm connector storage on error, the
partially initialized connector is exposed or cleaned up after free.

Validating the TMDS and FRL limits into local variables before calling
drmm_connector_init() would avoid registering the connector on -EINVAL.

[ ... ]

> diff --git a/include/drm/drm_connector.h b/include/drm/drm_connector.h
> index be7b4b4a12b63..c9f0dda2fdb2f 100644
> --- a/include/drm/drm_connector.h
> +++ b/include/drm/drm_connector.h

[ ... ]

> @@ -1592,6 +1627,84 @@ struct drm_connector_hdmi_funcs {
>  	 */
>  	int (*scrambler_disable)(struct drm_connector *connector);
> =20
> +	/**
> +	 * @frl_configure:
> +	 *
> +	 * This callback is invoked by the FRL helpers to configure the source
> +	 * PHY for a given FRL operating point, i.e. @rate_per_lane, in Gbps,
> +	 * and the number of @lanes (3 or 4).
> +	 *
> +	 * The @frl_configure callback is mandatory if HDMI 2.1 FRL is to be
> +	 * supported.
> +	 *
> +	 * Returns:
> +	 * 0 on success, a negative error code otherwise.
> +	 */
> +	int (*frl_configure)(struct drm_connector *connector,
> +			     u8 rate_per_lane, u8 lanes);

[ ... ]

> +	/**
> +	 * @frl_fallback_tmds:
> +	 *
> +	 * This callback is invoked by the FRL helpers when FRL is not supported
> +	 * by the sink, not required for the current mode, or when FRL link
> +	 * training has failed so that the link operation mode falls back to
> +	 * TMDS.
> +	 *
> +	 * The @frl_fallback_tmds callback is mandatory if HDMI 2.1 FRL is to
> +	 * be supported.
> +	 *
> +	 * Returns:
> +	 * 0 on success, a negative error code otherwise.
> +	 */
> +	int (*frl_fallback_tmds)(struct drm_connector *connector);

[Severity: Low]
Should the kernel-doc comments for frl_configure, frl_set_ltp,
frl_tx_start, frl_tx_stop, and frl_fallback_tmds document their calling
context and locking constraints?

Because connector->hdmi.scdc_work now drives the FRL link training state
machine asynchronously without modeset locks held, dereferencing
connector->state from these callbacks risks a use-after-free.

In addition, drm_connector_cleanup() cancels scdc_work synchronously via
cancel_delayed_work_sync().  Drivers like vc4_hdmi hold a driver mutex
across disable helpers; doing the same in frl_* callbacks would cause an
ABBA deadlock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-hdmi21-frl=
-v1-0-ec4c74878c2e@collabora.com?part=3D2
