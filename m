Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0606606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 07:31:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PRrG6RhG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 62CE1112471;
	Wed, 16 Dec 2026 07:31:24 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7D0BC112471
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 07:31:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0028961F4F;
 Wed, 16 Dec 2026 07:31:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B60D1F00936;
 Wed, 16 Dec 2026 07:31:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797406277;
 bh=5ns5bDRjS3PtWRaPUteHHRYSrIJB8fsGBtWqrhdrHpA=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=PRrG6RhGvC7Nm5rCJJ+4Tn9FnhL2IlMccyKg1CM1UoB3TSUZQJ+MSXPB4QE7UfKkp
 Vv0xQMMbjrhalfKQIwXxeYeDfkttbNnS4eQuqg9bsN6sfT6rcSFvHLWvVv+60hVK9B
 nw8xmT5VFHu6D9uGGvWzUK6YJDXbw7aq2w4eOcXesQtpfQY/JA7OR9lIt4zV8P1zew
 n6RsXEfPLEceflIIvY8sko0gkfkEaI6+n/m8EwNU3fKnLU0/A18yW9bH2LIcTIMZw0
 OauOthV6S0EgcLBaNjk9DB48g4lI2BYPhopnmBTAirZ0BLIPFZse1DXjOVjRgc5Ffz
 c0e89LgdjECXg==
Message-ID: <sashiko-outbox-272378@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 03/10] drm/bridge: sii902x: Report each connection
 change only once
To: "Sen Wang" <sen@ti.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261216071555.3538537-4-sen@ti.com>
References: <20261216071555.3538537-1-sen@ti.com>
 <20261216071555.3538537-4-sen@ti.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 07:31:17 +0000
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/bridge: sii902x: HPD filter drops same-status HDMI
  hotplug pulses
- [Low] drm/bridge: sii902x: missing Fixes trailer for duplicate HPD
  event fix
--

commit d12ab0036ab8f442dcfaa5e114ae9ae9f84015b2
Author: Sen Wang <sen@ti.com>

> drm/bridge: sii902x: Report each connection change only once
>
> The hotplug interrupt handler currently reports duplicate hotplug event,
> including scenarios like duplicate connection status as last reported
> when it gets setup after poweroff in the case of system suspend,
> as well as duplicate reports of each event twice, via
> drm_helper_hpd_irq_event() and via drm_bridge_hpd_notify().
>
> Therefore, record the connection status at probe and report only changes =
of
> it once, either through drm_bridge_hpd_notify(), or through
> drm_helper_hpd_irq_event() for the connector the driver creates itself,
> which has no hotplug callback.
>
> Signed-off-by: Sen Wang <sen@ti.com>

[Severity: Low]
This fixes duplicate hotplug reporting where sii902x_interrupt() called
both drm_helper_hpd_irq_event() and drm_bridge_hpd_notify().  Should this
include:

  Fixes: f4319f72a9bc ("drm/bridge: sii902x: add support for DRM_BRIDGE_ATT=
ACH_NO_CONNECTOR")

> diff --git a/drivers/gpu/drm/bridge/sii902x.c b/drivers/gpu/drm/bridge/si=
i902x.c
> index f0e09174681f4..52111dae16be5 100644
> --- a/drivers/gpu/drm/bridge/sii902x.c
> +++ b/drivers/gpu/drm/bridge/sii902x.c

[ ... ]

> @@ -935,24 +936,44 @@ static const struct regmap_config sii902x_regmap_co=
nfig =3D {

[ ... ]

>  static irqreturn_t sii902x_interrupt(int irq, void *data)
>  {
>  	struct sii902x *sii902x =3D data;
> +	enum drm_connector_status hpd;
>  	unsigned int status =3D 0;
> +	bool changed;
> =20
>  	mutex_lock(&sii902x->mutex);
> =20
>  	regmap_read(sii902x->regmap, SII902X_INT_STATUS, &status);
>  	regmap_write(sii902x->regmap, SII902X_INT_STATUS, status);
> +	hpd =3D sii902x_hpd_status(status);
> +	changed =3D (status & SII902X_HOTPLUG_EVENT) && hpd !=3D sii902x->hpd_s=
tatus;
> +	if (changed)
> +		sii902x->hpd_status =3D hpd;
> =20
>  	mutex_unlock(&sii902x->mutex);
> =20
> -	if ((status & SII902X_HOTPLUG_EVENT) && sii902x->bridge.dev) {
> -		drm_helper_hpd_irq_event(sii902x->bridge.dev);
> -		drm_bridge_hpd_notify(&sii902x->bridge, (status & SII902X_PLUGGED_STAT=
US)
> -								? connector_status_connected
> -								: connector_status_disconnected);
> -	}
> +	if (changed)
> +		sii902x_hpd_report(sii902x, hpd);
> =20
>  	return IRQ_HANDLED;
>  }

[Severity: Medium]
Can gating hotplug reporting on hpd !=3D sii902x->hpd_status drop legitimate
HDMI hotplug pulses?

SII902X_HOTPLUG_EVENT is a latched edge flag, whereas SII902X_PLUGGED_STATUS
reads the live HPD pin.  Because sii902x_interrupt() waits on sii902x->mutex
while sii902x_edid_read() holds it across DDC transfers, a >=3D 100 ms HPD
pulse can return high before SII902X_INT_STATUS is read.

When that happens, SII902X_HOTPLUG_EVENT is cleared while hpd still matches
sii902x->hpd_status, so sii902x_hpd_report() is skipped.  Previously,
drm_bridge_hpd_notify() forwarded connected-to-connected events via
drm_bridge_connector_handle_hpd(), so dropping them leaves stale EDID state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216071555.3538=
537-1-sen@ti.com?part=3D3
