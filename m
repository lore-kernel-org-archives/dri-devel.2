Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D5D8606A333
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:14:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C1HD9tL9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BCDBB10E41A;
	Wed, 23 Dec 2026 12:14:04 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5F1B910E41A
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 12:13:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3490C4078B;
 Wed, 23 Dec 2026 12:13:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D33531F000D9;
 Wed, 23 Dec 2026 12:13:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798028038;
 bh=2pCZp8h/cPztkfY2zK6tNvBIRgvfDjYs9GeCqQAKv0M=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=C1HD9tL9hA8FwSRdvo32BWR8uuGm7+1DZkJUGJJrHEuYGxwXwtmH5cxzBlWLg/0m7
 r0K3h469ju61pmVtzyBP8jIb3lYgxuIIYCEtN4azZcgbIsPGmZurjUyFjWbImyBmUS
 HQToav7Tz16JZA7/4gRXkhproAiRwBPUTWqCqOHGd97PpPhHgnIC047iQ6j0rV97Zw
 mkffmi35HejsMPxGlEtqcJAZerYCwkeqhB9hQlSVwrdUsWHOoAh1wMlDqi53V45u6v
 ajvohZPjc/hbszJWB7PPwlYEKbD3wJiMZkAak4UZ+V6hCSS4hQte8z7Vflfyt0Dd54
 pWSl1Dcnu0oqw==
Message-ID: <sashiko-outbox-286067@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 08/13] drm: renesas: rz-du: Share the encoder of an
 output driven by several DUs
To: "Tommaso Merciai" <tommaso.merciai.xr@bp.renesas.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <f1df3d73975104d67650b8e052a9ec70c800e299.1798024270.git.tommaso.merciai.xr@bp.renesas.com>
References: <cover.1798024270.git.tommaso.merciai.xr@bp.renesas.com>
 <f1df3d73975104d67650b8e052a9ec70c800e299.1798024270.git.tommaso.merciai.xr@bp.renesas.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 12:13:57 +0000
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
- [Medium] drm/rz-du: rzg2l_du_encoder_init() reuses failed
  connector-less encoder
- [Medium] drm: rz-du: rzg2l_du_modeset_init_finish() sets all encoders
  as clones
--

commit f8183afb53595014a6b649848a2b91458619fc87
Author: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>

drm: renesas: rz-du: Share the encoder of an output driven by several DUs

This commit allows multiple DU instances sharing a DRM device to reuse an
encoder when they connect to the same drm_bridge, by ORing each DU's CRTC
mask into encoder->possible_crtcs in rzg2l_du_encoder_init() and
rzg2l_du_modeset_init_finish().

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
Can this reuse an encoder that failed connector creation on an earlier DU?

If drm_bridge_connector_init() fails after drm_bridge_attach() succeeds on
the first DU, rzg2l_du_encoder_init() returns the error without detaching
the bridge, leaving bridge->dev and bridge->encoder populated with no
connector attached.

Because rzg2l_du_encoders_init() skips non-EPROBE_DEFER errors, a second DU
sharing that bridge hits this check, extends possible_crtcs on the
connector-less encoder, and returns 0.  When that bridge is the second DU's
only output, rzg2l_du_modeset_init_du() succeeds instead of returning -EINV=
AL.

[ ... ]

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
Should possible_clones still mark every encoder as a clone once multiple
DUs share a DRM device?

On a multi-DU SoC such as RZ/G3E, exclusive outputs on different DUs have
disjoint possible_crtcs (LVDS0 on CRTC 0 and DPAD0 on CRTC 1) and cannot
clone a CRTC together.  Setting possible_clones to (1 << num_encoders) - 1
advertises those impossible pairings via DRM_IOCTL_MODE_GETENCODER.

Populating possible_crtcs for all encoders first and setting clone bits
only for encoders that share at least one CRTC would keep the UAPI
accurate.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798024270.gi=
t.tommaso.merciai.xr@bp.renesas.com?part=3D8
