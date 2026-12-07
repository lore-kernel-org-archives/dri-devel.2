Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 959CB606A31F
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 09:09:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SNsaJBuk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C961A10F0B5;
	Mon,  7 Dec 2026 09:09:27 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7EF9B10E3D3
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 09:09:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 28917447E0;
 Mon,  7 Dec 2026 09:09:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEDE21F00936;
 Mon,  7 Dec 2026 09:09:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796634561;
 bh=nff1WRSf4whsiGy2VwINOkNsfnXMD4gRwPZ9gq7qZOM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=SNsaJBuksw8vsy27o1MMNCQ2LZiaso44UVU8AI376VHrzoW/+iiQaDobNNQelZiJw
 gWmVrbwDy1ebzhEl7fgIy3AI1AJW4BE+0mAocsozwQvqDXOk7UEuVC+mmH4L45BGqG
 /0dzPI7k7lEQc96cX1Kqw3rEPAoTRKnj2wt2aTE7HsiEiRboe3YQmH70h3zb8jEZ6n
 BQTyVhrasjXvhvVfNmBz3yPgR8PDILqFyr6IHN2KEFcWeCbWqCL6bxcGDLPGcbiaum
 9RspBoGlBS4hiN2mvh5NNfl8V3ArSH6SZxyd61jdbu39fNpnz5VxAeWWyXxu4FtqcK
 eazCACzE8AUAg==
Message-ID: <sashiko-outbox-253658@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/panel: simple: Add Youritech ET050WV05 panel
To: "Frank Obergfell" <frank.obergfell@bytesatwork.ch>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207090242.410114-3-frank.obergfell@bytesatwork.ch>
References: <20261207090242.410114-1-frank.obergfell@bytesatwork.ch>
 <20261207090242.410114-3-frank.obergfell@bytesatwork.ch>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 09:09:20 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/panel: simple: accidental removal of connector_type from
  mchp_ac69t88a
--

commit 5263ac6b05a0327de58bc705f25f0fd9f4f2d12b
Author: Stephan D=C3=BCnner <stephan.duenner@bytesatwork.ch>

drm/panel: simple: Add Youritech ET050WV05 panel

This commit adds panel timing, descriptor, and compatible table entries
for the Youritech ET050WV05 5" 800x480 LVDS panel in panel-simple.

> diff --git a/drivers/gpu/drm/panel/panel-simple.c b/drivers/gpu/drm/panel=
/panel-simple.c
> index fe93f59c1d8ee..1fd2ed3fc7c38 100644
> --- a/drivers/gpu/drm/panel/panel-simple.c
> +++ b/drivers/gpu/drm/panel/panel-simple.c
> @@ -5666,6 +5666,33 @@ static const struct panel_desc mchp_ac69t88a =3D {
>  	},
>  	.bus_flags =3D DRM_BUS_FLAG_DE_HIGH,
>  	.bus_format =3D MEDIA_BUS_FMT_RGB888_1X7X4_JEIDA,
> +};
> +
> +static const struct drm_display_mode youritech_et050wv05_ct_mode =3D {
> +	.clock =3D 25000,
> +	.hdisplay =3D 800,
> +	.hsync_start =3D 800 + 8,
> +	.hsync_end =3D 800 + 8 + 8,
> +	.htotal =3D 800 + 8 + 8 + 4,
> +	.vdisplay =3D 480,
> +	.vsync_start =3D 480 + 8,
> +	.vsync_end =3D 480 + 8 + 8,
> +	.vtotal =3D 480 + 8 + 8 + 4,
> +};
> +
> +static const struct panel_desc youritech_et050wv05_ct =3D {
> +	.modes =3D &youritech_et050wv05_ct_mode,
> +	.bpc =3D 8,
> +	.num_modes =3D 1,
> +	.size =3D {
> +		.width =3D 108,
> +		.height =3D 64,
> +	},
> +	.delay =3D {
> +		.prepare =3D 50,
> +		.disable =3D 50,
> +	},
> +	.bus_format =3D MEDIA_BUS_FMT_RGB888_1X7X4_SPWG,
>  	.connector_type =3D DRM_MODE_CONNECTOR_LVDS,
>  };

[Severity: High]
Does inserting the new definitions here accidentally detach .connector_type
from mchp_ac69t88a and move it into youritech_et050wv05_ct?

With mchp_ac69t88a.connector_type left at 0, probing microchip,ac69t88a in
panel_simple_probe() warns about the missing connector type, registers the
panel as DRM_MODE_CONNECTOR_DPI instead of DRM_MODE_CONNECTOR_LVDS, and ski=
ps
LVDS data-mapping override handling.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207090242.4101=
14-1-frank.obergfell@bytesatwork.ch?part=3D2
