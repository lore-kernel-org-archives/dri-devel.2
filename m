Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1A20606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 17:28:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dTGNM0PO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1F30B10EC47;
	Fri,  4 Dec 2026 17:28:33 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C1E5C10EC43
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 17:28:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A1AED441BF;
 Fri,  4 Dec 2026 17:28:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D8791F00936;
 Fri,  4 Dec 2026 17:28:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796405306;
 bh=M7mF8u/ogPj2FgbiM1/gAnmtY5wUjmWhwHaalSk47Nk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=dTGNM0PO5pA0SSM4hZ3ppAmEQ1o0/exQ+j3xNv8zD56crmckbSSUG4n2RWqp2geun
 9sYdCYeGz/qTHjPXMW/34u8eJRQpjWKTcDxLel9A5OYpkav17qEhE2UJqhVXYE0S95
 x81fS8Y7XE5Ut/jpMe0ZDQ6tiKqOo3drYSfOVwivVuLQFU7jVmXVEGZnMvrjjQ3KLQ
 HlctDZaaHEd2V0SZoaEPNgWDBvrGBSZsyFgehGDDMErwUjuODaTMgBC7smW3+KeXE4
 azsK97LGCVC/nBWBkwHmDcVM1jEXJCrSnDG42RmETL3Ef6jzbE5OZ+wAaYZp3zSEuM
 ysLa/sT5Th33w==
Message-ID: <sashiko-outbox-250316@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/3] drm/panel: ilitek-ili9881c: Add support for
 two-lane configuration
To: "Kory Maincent" <kory.maincent@bootlin.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261204-feature_sfto340xc-v3-2-2417aeda6126@bootlin.com>
References: <20261204-feature_sfto340xc-v3-0-2417aeda6126@bootlin.com>
 <20261204-feature_sfto340xc-v3-2-2417aeda6126@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 17:28:25 +0000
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
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/panel: ilitek-ili9881c: ili9881c_dsi_probe() attaches with
  0 lanes
- [Low] drm/panel: ilitek-ili9881c: missing newlines in
  ili9881c_dsi_probe() logs
--

commit e899140e568f50f7b97bce08c9f86acfc451c3c2
Author: Kory Maincent <kory.maincent@bootlin.com>

drm/panel: ilitek-ili9881c: Add support for two-lane configuration

This commit adds support for two-lane configuration in the ILI9881c panel
driver and reads the lane count from the remote DSI endpoint when the panel
descriptor omits it.

> diff --git a/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c b/drivers/gpu/=
drm/panel/panel-ilitek-ili9881c.c
> index 0854c4cf7ebd7..a858830c9f520 100644
> --- a/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
> +++ b/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c

[ ... ]

> @@ -3012,13 +3024,22 @@ static int ili9881c_dsi_probe(struct mipi_dsi_dev=
ice *dsi)
>  	if (ret)
>  		return ret;
> =20
> -	ret =3D devm_drm_panel_add(&dsi->dev, &ctx->panel);
> -	if (ret)
> -		return ret;
> -
>  	dsi->mode_flags =3D ctx->desc->mode_flags;
>  	dsi->format =3D MIPI_DSI_FMT_RGB888;
>  	dsi->lanes =3D ctx->desc->lanes;
> +	if (!dsi->lanes) {
> +		ret =3D drm_of_get_data_lanes_count_remote(dsi->dev.of_node, 0, -1, 2,=
 4);
> +		if (ret < 0)
> +			dev_info(&dsi->dev, "No lanes number described");
> +		else if (ret !=3D 2 && ret !=3D 4)
> +			dev_warn(&dsi->dev, "Wrong lanes number");

[Severity: Low]
Both dev_info() and dev_warn() strings are missing a trailing '\n', unlike
the other log messages in this driver.

> +		else
> +			dsi->lanes =3D ret;
> +	}
> +
> +	ret =3D devm_drm_panel_add(&dsi->dev, &ctx->panel);
> +	if (ret)
> +		return ret;
> =20
>  	return devm_mipi_dsi_attach(&dsi->dev, dsi);
>  }

[Severity: High]
Can this call devm_mipi_dsi_attach() with dsi->lanes set to 0?

When ctx->desc->lanes is 0 and the remote endpoint omits data-lanes or
specifies an unsupported count such as 3, ili9881c_dsi_probe() logs a
message and falls through without setting dsi->lanes or returning an error.

DSI host drivers assume device->lanes >=3D 1: vc4_dsi_host_attach() divides
by dsi->lanes directly, causing a divide-by-zero oops during attach, and
dw_mipi_dsi_get_minimum_lbcc() indexes minimum_lbccs[dsi->lanes - 1],
causing an out-of-bounds read.

Also, drm_of_get_data_lanes_count_remote() returns -EINVAL for out-of-range
counts as well as missing properties, so the ret < 0 branch misreports
invalid lane counts as missing.  Returning an error on both failure
branches, as jadard_dsi_probe() does, avoids attaching with zero lanes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-feature_sf=
to340xc-v3-0-2417aeda6126@bootlin.com?part=3D2
