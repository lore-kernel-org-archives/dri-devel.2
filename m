Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DBC3606A331
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:49:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lQ2qGFy2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7B85310E339;
	Fri, 18 Dec 2026 11:49:09 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6DB9610E339
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:49:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1C18345994;
 Fri, 18 Dec 2026 11:49:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B93EE1F008B0;
 Fri, 18 Dec 2026 11:49:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797594543;
 bh=QCSMvVj1CPO+1Q7j3JyrGe9XQMBjtws9WAMtu7uL1u0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=lQ2qGFy2f835ujH6HIKoRY+dI8P8a4G3O+RTdZl7bNyCbYwi7aWxX264976jMSMCP
 WdjshEuypRZnv4seTyjj7n0PgXQ51em/XnWPxn/llfdEAVpIJNAhPKww1DYBnhrtt2
 mOMBjTD1OqkK+LsY5vAagO9X67EQxoeWbkKNBScHAQlw0yFiyexvH2HbJiw56ZzILO
 ycmVXr7/OqWWs0YSM26o050cmeB8KOM+HuaEIcLgBaogm5ouhyUZXo51BvTtsgQINQ
 oJM+kkcgk51sng0SNWr0uTGuuAMG3OpjOnE/OPHjDpHzvNmjfOtVWBL01dQUSOQ8R2
 fAsCSNgU2OFmg==
Message-ID: <sashiko-outbox-277505@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 08/13] drm: renesas: rz-du: Share the encoder of an
 output driven by several DUs
To: "Tommaso Merciai" <tommaso.merciai.xr@bp.renesas.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <aea4e0a9e4672c7f123b3cf5c3b41fcff2333545.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
References: <cover.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
 <aea4e0a9e4672c7f123b3cf5c3b41fcff2333545.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 11:49:02 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/rz-du: rzg2l_du_encoder_init() reuses failed
  connector-less encoder
- [Medium] drm: rz-du: rzg2l_du_modeset_init_finish() sets all encoders
  as clones
--

commit bae6f9f0ee84db09c02985f4d6d722232c3ff7d6
Author: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>

drm: renesas: rz-du: Share the encoder of an output driven by several DUs

This commit allows multiple DU instances sharing a DRM device to share an
encoder when they connect to the same drm_bridge, adding the second
instance's CRTC to possible_crtcs instead of trying to attach the bridge
again.

> diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_encoder.c b/drivers/g=
pu/drm/renesas/rz-du/rzg2l_du_encoder.c
> index 9bbeea9403d2f..e147db784785a 100644
> --- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_encoder.c
> +++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_encoder.c
> @@ -129,6 +129,20 @@ int rzg2l_du_encoder_init(struct rzg2l_du_device  *r=
cdu,
>  			return -EPROBE_DEFER;
>  	}
> =20
> +	/*
> +	 * A bridge can only be attached to one encoder. If another DU instance
> +	 * has already attached it, add this instance's CRTC to that encoder and
> +	 * reuse its connector. bridge->dev and bridge->encoder are set by
> +	 * drm_bridge_attach() and stay valid until the DRM device is released.
> +	 */
> +	if (bridge->dev =3D=3D rcdu->ddev && bridge->encoder) {
> +		const struct rzg2l_du_output_routing *route =3D
> +			&rcdu->info->routes[output];
> +
> +		bridge->encoder->possible_crtcs |=3D route->possible_outputs << rcdu->=
index;
> +		return 0;
> +	}

[Severity: Medium]
Can this reuse an encoder whose connector creation failed on the first DU
instance?

If drm_bridge_connector_init() fails after drm_bridge_attach() succeeds on
the first DU, bridge->dev and bridge->encoder remain set and
rzg2l_du_encoders_init() skips non-EPROBE_DEFER errors.

The second DU then matches this check, extends possible_crtcs on the
connector-less encoder, and returns 0.  That increments num_encoders and
can let rzg2l_du_modeset_init_du() succeed instead of failing with -EINVAL
when the shared output is the second DU's only enabled output.

> diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c b/drivers/gpu/d=
rm/renesas/rz-du/rzg2l_du_kms.c
> index ab99c17edf58c..ec2b7eb6d3c07 100644
> --- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c
> +++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c
> @@ -481,7 +481,7 @@ int rzg2l_du_modeset_init_finish(struct drm_device *d=
ev)
>  		const struct rzg2l_du_output_routing *route =3D
>  			&rcdu->info->routes[renc->output];
> =20
> -		encoder->possible_crtcs =3D route->possible_outputs << rcdu->index;
> +		encoder->possible_crtcs |=3D route->possible_outputs << rcdu->index;
>  		encoder->possible_clones =3D (1 << num_encoders) - 1;

[Severity: Medium]
Does setting encoder->possible_clones to all encoders still hold once a
DRM device has multiple DU instances?

On multi-DU SoCs such as RZ/G3E, exclusive outputs on different DUs have
disjoint possible_crtcs masks and cannot clone a CRTC together.
DRM_IOCTL_MODE_GETENCODER exposes possible_clones to userspace, so this
advertises impossible clone pairings against the drm_encoder contract.

Populating possible_crtcs for all encoders first and only setting clone
bits for encoders that share a CRTC (or leaving possible_clones as 0 if
cloning is not supported) would keep the UAPI accurate.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797591758.gi=
t.tommaso.merciai.xr@bp.renesas.com?part=3D8
