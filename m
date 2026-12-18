Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C6F2606A33A
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:45:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kUQ8yDJT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7CEAA10F10F;
	Fri, 18 Dec 2026 11:45:02 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 18C5D113608
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:44:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id DDDEE43735;
 Fri, 18 Dec 2026 11:44:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84B4A1F000D9;
 Fri, 18 Dec 2026 11:44:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797594295;
 bh=i0MNhka0TwNdbLN+nb5+aHkVrakJeaOAVp4Fo7e00k0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=kUQ8yDJTFE1MjSLcvn6FdTA2/56GRlxtr/BYWkYRdVKgrtQXVJBBmLyUSsJ8uFyVE
 B89qwu5+jkWzzCmN77/bvqQUYhfs+E/L59hJCfy/ZIf1htpid7W/bAKbL3IReisZ03
 +V/aWxWocqa+f7ZJsjvYxIqekZ/xn37j/G1OWzr942o5G7kY8q+7K4I3r1XRPd7dss
 I0itrcLsq8fLOCWBifvdaGZlw9pWLX7+LWP83Z4ex4xuvT1Eig7e82XvBpgBJVV+c6
 JVDz3XVcxxiUf3wR4VNcn/o3dS6rEUBQm7v3cixp6LDCt+HvWlGQLRebxBU0zZ857W
 FuOEDKmplA/0A==
Message-ID: <sashiko-outbox-277497@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 07/13] drm: renesas: rz-du: Make the CRTC index
 relative to the DRM device
To: "Tommaso Merciai" <tommaso.merciai.xr@bp.renesas.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <73bd28c65b408c1cd1c4b0fcfebaf0a9f42bc339.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
References: <cover.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
 <73bd28c65b408c1cd1c4b0fcfebaf0a9f42bc339.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 11:44:55 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm: renesas: rz-du: possible_clones includes cross-DU encoders
--

commit 0222fa0c962a0b03be428fb4b8bd8f41a06737d3
Author: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>

drm: renesas: rz-du: Make the CRTC index relative to the DRM device

This commit adds a CRTC base index field to struct rzg2l_du_device and
offsets the VSP crtcs_mask and encoder possible_crtcs bitmasks by it in
preparation for sharing a DRM device across multiple DU instances.

> diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c b/drivers/gpu/d=
rm/renesas/rz-du/rzg2l_du_kms.c
> index 67690a5926d81..ab99c17edf58c 100644
> --- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c
> +++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c

[ ... ]

> @@ -481,7 +481,7 @@ int rzg2l_du_modeset_init_finish(struct drm_device *d=
ev)
>  		const struct rzg2l_du_output_routing *route =3D
>  			&rcdu->info->routes[renc->output];
> =20
> -		encoder->possible_crtcs =3D route->possible_outputs;
> +		encoder->possible_crtcs =3D route->possible_outputs << rcdu->index;
>  		encoder->possible_clones =3D (1 << num_encoders) - 1;
>  	}

[Severity: Low]
Should encoder->possible_clones also be restricted when multiple DU instanc=
es
share one DRM device?

Setting possible_clones to (1 << num_encoders) - 1 marks every encoder on t=
he
DRM device as cloneable with every other, even with disjoint possible_crtcs.
On RZ/G3E, LVDS0 on du0 (CRTC 0) and DPAD0 on du1 (CRTC 1) share no CRTC, y=
et
drm_mode_getencoder() advertises them as possible clones to userspace.

Computing possible_clones per encoder from the encoders whose possible_crtcs
overlaps its own, once all possible_crtcs masks are set, would avoid
advertising impossible cross-DU clones.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797591758.gi=
t.tommaso.merciai.xr@bp.renesas.com?part=3D7
