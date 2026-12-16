Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECE07606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 15:03:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OByxGMSi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 558ED10E397;
	Wed, 16 Dec 2026 15:02:55 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 623BA10E397
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 15:02:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 31FDA41609;
 Wed, 16 Dec 2026 15:02:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAE811F01562;
 Wed, 16 Dec 2026 15:02:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797433369;
 bh=jkLqA5x7tW76YltExqdBPMO2dgLACpskEaVdiFbxhcA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=OByxGMSi6vpq7cSqhWq4PJZFXgUPJgV7gbceHQGhKiU4Ysb8Dynz69egnyVI0vsbG
 bhWIlaXv5OvuhMOeRfCRYvmdATLXEwCicptoFMiF8/MLZlHTTx4spk9UJtGMxIRmpg
 fZ2/70UD0wSCEgP4Or7XnKBUcYDRueuK33+RV7HIiDfa2l8n1EzP99rrBZd9R3hKGP
 U1Bsl7piFAxpbFfWSYUFQktUFXvtAAHXz633nxfG6lA/85B1mONnXSu4UfBdWD2mvm
 Mm1JP18tYz9+3qJyNDNDOLOkXTsRxjuQzQcDPfwpxd5j91zEBVtp9V+97LyE4E9mi4
 AbrCX9HR27fUg==
Message-ID: <sashiko-outbox-273264@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 10/11] drm/panel: use the orientation from the panel
 core
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, linux-sunxi@lists.linux.dev
In-Reply-To: <20261216-drm-panel-orientation-v2-10-10f900a0d5c8@oss.qualcomm.com>
References: <20261216-drm-panel-orientation-v2-0-10f900a0d5c8@oss.qualcomm.com>
 <20261216-drm-panel-orientation-v2-10-10f900a0d5c8@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 15:02:48 +0000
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
- [Low] drm/panel: nt36850: unused drm/drm_of.h header include left
  behind
--

commit 1cd5e6b5011c0d52a6ba3284f5502762e01a92fd
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

drm/panel: use the orientation from the panel core

This commit removes redundant per-driver panel orientation parsing and
get_orientation() callbacks across 25 panel drivers now that the panel
core handles the rotation property.

[ ... ]

> diff --git a/drivers/gpu/drm/panel/panel-novatek-nt36850.c b/drivers/gpu/=
drm/panel/panel-novatek-nt36850.c
> index 0d1eeba539dbd..a649bf9c93a4b 100644
> --- a/drivers/gpu/drm/panel/panel-novatek-nt36850.c
> +++ b/drivers/gpu/drm/panel/panel-novatek-nt36850.c

[ ... ]

> @@ -298,12 +289,6 @@ static int nt36850_probe(struct mipi_dsi_device *dsi)
>  	pinfo->dsi[0] =3D dsi;
>  	mipi_dsi_set_drvdata(dsi, pinfo);
> =20
> -	ret =3D drm_of_get_panel_orientation(dev->of_node, &pinfo->orientation);
> -	if (ret < 0) {
> -		dev_err(dev, "%pOF: failed to get orientation %d\n", dev->of_node, ret=
);
> -		return ret;
> -	}
> -
>  	pinfo->panel.prepare_prev_first =3D true;
> =20
>  	ret =3D drm_panel_of_backlight(&pinfo->panel);

[Severity: Low]
Can #include <drm/drm_of.h> be dropped from panel-novatek-nt36850.c as
well?  drm_of_get_panel_orientation() was the only user of drm/drm_of.h
in this driver, while the other converted drivers removed the unused
include.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-drm-panel-=
orientation-v2-0-10f900a0d5c8@oss.qualcomm.com?part=3D10
