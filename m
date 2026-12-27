Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79F18606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 15:38:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fJ3T33Qo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9033E10E528;
	Sun, 27 Dec 2026 15:38:52 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 639AC10E528
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 15:38:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8D9DB600F8;
 Sun, 27 Dec 2026 15:38:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15FBD1F000D9;
 Sun, 27 Dec 2026 15:38:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798385924;
 bh=953JlF506NC94X0c3JK9t+Xt0pcKXbXt/6gbqfEH1dI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=fJ3T33Qoc5Gmi8wbVOEIN1nVlgUGtAHGkuYqVM+JD0M6pXSV9ZYASBpEHKcBRxh65
 X/lnXHhkhUZa0ULEgVJJyWskpNsnWnuzSKynocER3ixdQByVGQadIfQvgrIw0vqNBI
 2krwvaEQy2a0vDcHvLmLtVFHCPQp7rPXClTGcZeOMLfwSx1V9GbcU+VELZ1KR6uj+t
 iEN8PCSwKHDswid42+ab41yrXt/mnKggjWdONsPEBwNCAQgb7bwXjN1DEc9x28MnQ0
 UQjDS1DNF0JE4SdKzgR10Z61oxiccivE1sU+x+6Ps0q7KF2bnmdVlVxY/bIwi1ZpE0
 quEm82tYQH7iQ==
Message-ID: <sashiko-outbox-289653@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: display: vop2: require the output
 interface id in port endpoints
To: "Brad Fitzpatrick" <brad@danga.com>, devicetree@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261227-bradfitz-vop2-endpoint-interface-id-v1-1-e8f250e11f17@danga.com>
References: <20261227-bradfitz-vop2-endpoint-interface-id-v1-0-e8f250e11f17@danga.com>
 <20261227-bradfitz-vop2-endpoint-interface-id-v1-1-e8f250e11f17@danga.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 27 Dec 2026 15:38:43 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: display: vop2: endpoint reg lacks upper bound and
  per-SoC IDs
--

commit 048a517c82d7c66cf2d2cc9179f9a4461cfc026f
Author: Brad Fitzpatrick <brad@danga.com>

dt-bindings: display: vop2: require the output interface id in port endpoin=
ts

This commit updates the Rockchip VOP2 DT binding schema to require a reg
property with minimum 1 on port endpoints and documents that reg holds the
output interface id.

> diff --git a/Documentation/devicetree/bindings/display/rockchip/rockchip-=
vop2.yaml b/Documentation/devicetree/bindings/display/rockchip/rockchip-vop=
2.yaml
> index 93da1fb9adc47..4805b4a49e7f7 100644
> --- a/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.ya=
ml
> +++ b/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.ya=
ml
> @@ -112,6 +112,24 @@ properties:
>          $ref: /schemas/graph.yaml#/properties/port
>          description: Output endpoint of VP0/1/2/3.
> =20
> +        patternProperties:
> +          "^endpoint(@[0-9a-f]+)?$":
> +            $ref: /schemas/graph.yaml#/properties/endpoint
> +            description: |
> +              Connection to one of the VOP2 output interfaces. The reg
> +              value is the interface id, one of the ROCKCHIP_VOP2_EP_*
> +              defines from dt-bindings/soc/rockchip,vop2.h, and not an
> +              endpoint index: the rockchip DRM code parses it to decide
> +              which interface mux to program. Interface id 0 is not
> +              valid, and a missing reg parses as 0, so both leave the
> +              interface never enabled behind a misleading port mux
> +              timeout.
> +            properties:
> +              reg:
> +                minimum: 1
> +            required:
> +              - reg

[Severity: Low]
Should reg also have an upper bound, and be constrained per SoC in the
existing allOf blocks?

include/dt-bindings/soc/rockchip,vop2.h defines interface IDs 1 through 11,
so without maximum: 11 any larger value still passes dtbs_check.

Each SoC in drivers/gpu/drm/rockchip/rockchip_vop2_reg.c also accepts only
a subset: rk3566/rk3568 accept 1..7, rk3576 accepts 2, 3, 4, 10, 11, and
rk3588 accepts 2, 3, 4, 6, 8, 9, 10, 11.

On rk3576 or rk3588, reg =3D <1> (ROCKCHIP_VOP2_EP_RGB0) passes minimum: 1
but hits the default error path in rk3576_set_intf_mux() or
rk3588_set_intf_mux(), leaving the interface disabled behind a port mux
timeout.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-bradfitz-v=
op2-endpoint-interface-id-v1-0-e8f250e11f17@danga.com?part=3D1
