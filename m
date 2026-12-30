Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAABC606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:25:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R9c5BzHf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5261B10E368;
	Wed, 30 Dec 2026 16:25:13 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AD9E010E368
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 16:25:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1EE1660F60;
 Wed, 30 Dec 2026 16:25:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95ABB1F000D9;
 Wed, 30 Dec 2026 16:25:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798647905;
 bh=I/Giw2GN5OGAcK0HjIO5BoledEsgaWYZY60TuhdV6HU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=R9c5BzHficFPVc3gBOA55BsRaq0aY1PjM2k8rKaDiTLOqc6pM/sA1l/eNSzxtQdLF
 QUwfVGNYK7bqlMkYzoyJX4DHvZFWKw4FjXT5nMPWsBtCMn9l4hlfi7A2VRJOEJVxhG
 KUPKuGNzXLFRQ00TZ7BR+9W1GM0h9UHc1BhpiWkaPcmlPVM1OZDFY5ubIi0dG5C6J2
 Dl7V8IS3DfDL4MtkvhtxrTeD125rKNoTwe/24pVseVJ9N7bgOsfaLLYV/Cu7MXreF1
 AFAoMKQI+KJ+dC+murRfL9JdpodoJdN60DRMco9iNgwPplMGtAhZ083WgsbybFbyI8
 zzN+yZ7RPRs8g==
Message-ID: <sashiko-outbox-293063@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/3] dt-bindings: display: vop2: require the output
 interface id in port endpoints
To: "Brad Fitzpatrick" <brad@danga.com>, devicetree@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261230-bradfitz-vop2-endpoint-interface-id-v5-1-b5e00755bbb9@danga.com>
References: <20261230-bradfitz-vop2-endpoint-interface-id-v5-0-b5e00755bbb9@danga.com>
 <20261230-bradfitz-vop2-endpoint-interface-id-v5-1-b5e00755bbb9@danga.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 16:25:05 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: display: vop2: missing upper bound on endpoint reg
--

commit 26a315a6ca99c8ee4441526c9c70b36a3805a1f9
Author: Brad Fitzpatrick <brad@danga.com>

dt-bindings: display: vop2: require the output interface id in port endpoin=
ts

This patch adds an endpoint subschema under VOP2 video ports requiring a reg
property with a minimum value of 1 to match the ROCKCHIP_VOP2_EP_* output
interface IDs.

> diff --git a/Documentation/devicetree/bindings/display/rockchip/rockchip-=
vop2.yaml b/Documentation/devicetree/bindings/display/rockchip/rockchip-vop=
2.yaml
> index 93da1fb9adc47..0ad3a7ba79425 100644
> --- a/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.ya=
ml
> +++ b/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.ya=
ml
> @@ -112,6 +112,19 @@ properties:
>          $ref: /schemas/graph.yaml#/properties/port
>          description: Output endpoint of VP0/1/2/3.
> =20
> +        patternProperties:
> +          "^endpoint(@[0-9a-f]+)?$":
> +            $ref: /schemas/graph.yaml#/properties/endpoint
> +            description: |
> +              The reg value is the VOP2 output interface id, one of the
> +              ROCKCHIP_VOP2_EP_* defines from
> +              dt-bindings/soc/rockchip,vop2.h.
> +            properties:
> +              reg:
> +                minimum: 1
> +            required:
> +              - reg

[Severity: Low]
Should reg also have an upper bound such as maximum: 11?

include/dt-bindings/soc/rockchip,vop2.h only defines interface IDs 1 through
11.  Without a maximum (or per-SoC constraints in allOf), an out-of-range
endpoint reg still passes dtbs_check and hits the default branch in
rk3568_set_intf_mux(), leaving the interface mux unprogrammed at runtime.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-bradfitz-v=
op2-endpoint-interface-id-v5-0-b5e00755bbb9@danga.com?part=3D1
