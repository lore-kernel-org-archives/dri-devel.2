Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4408C606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 13:54:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n3xH9HpG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9146310E0FF;
	Fri, 11 Dec 2026 13:53:54 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0246910E0FF
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 13:53:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0E49562810;
 Fri, 11 Dec 2026 13:53:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A70921F0092B;
 Fri, 11 Dec 2026 13:53:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796997226;
 bh=4J0ql6MSCTI/Jhn/8kT46eQxuFGn0wlHolS/BApzffE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=n3xH9HpGheHpvY4lhFqfHU5GGkeNuc27ry6xNFZ+2/LC1h+V1qjSThHY20oVFOBLv
 f/bUifs2c7toJq1DkNTfmTgqV1/tiQrz/BnfyyvPK2aay7xTRivX6QRGsaXnV+tOpw
 k73Hk5CYLXKlMAyQ47Y4Rk/VRqRYCgsi+nUDn6xEXS2WoMPHDpBn/BQNBvL9PvTiAq
 sug/YsT79sEHPuS9Vv3YndMhGoPTsaGiRYoUxQVtI95yDRhOPiKJA3hjWAj2uKi8B/
 Z+dn1TEq94NzOowxs1WFik56sgzJexKZoUWA4Nr/ndNalEVPZnjFJcyNXn6sS6Hzeq
 bST2tBQU8o2Bg==
Message-ID: <sashiko-outbox-263568@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 RESEND] drm/panel: panel-lg-ld070wx3: Add support for
 get_orientation() op
To: "Svyatoslav Ryhel" <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261211134127.167532-1-clamor95@gmail.com>
References: <20261211134127.167532-1-clamor95@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 13:53:46 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/panel: lg,ld070wx3-sl01 binding rejects newly parsed
  rotation property
--

commit 03f9824edd1aa43183538e74ec8ea6d09421f0d5
Author: Svyatoslav Ryhel <clamor95@gmail.com>

drm/panel: panel-lg-ld070wx3: Add support for get_orientation() op

This commit parses the devicetree panel orientation in lg_ld070wx3_probe()
and exposes it through a new get_orientation() panel callback.

> diff --git a/drivers/gpu/drm/panel/panel-lg-ld070wx3.c b/drivers/gpu/drm/=
panel/panel-lg-ld070wx3.c
> index 0280addb6500d..eed1dc1e1bc31 100644
> --- a/drivers/gpu/drm/panel/panel-lg-ld070wx3.c
> +++ b/drivers/gpu/drm/panel/panel-lg-ld070wx3.c

[ ... ]

> @@ -133,6 +143,10 @@ static int lg_ld070wx3_probe(struct mipi_dsi_device =
*dsi)
>  	if (ret < 0)
>  		return dev_err_probe(dev, ret, "failed to get supplies\n");
> =20
> +	ret =3D drm_of_get_panel_orientation(dev->of_node, &priv->orientation);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "failed to get orientation\n");

[Severity: Low]
Should Documentation/devicetree/bindings/display/panel/lg,ld070wx3-sl01.yaml
also be updated to allow the rotation property?

The binding references panel-common.yaml#, which defines rotation, but sets
additionalProperties: false without listing rotation under properties.  Any
devicetree adding rotation to an lg,ld070wx3-sl01 node will fail dtbs_check
unless rotation: true is listed there.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211134127.1675=
32-1-clamor95@gmail.com?part=3D1
