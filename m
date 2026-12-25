Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25DFA606A31F
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 05:27:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QNnmfCU2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 62E9B10E094;
	Fri, 25 Dec 2026 05:27:23 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EDF5110E094
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 05:27:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id DFEE560238;
 Fri, 25 Dec 2026 05:27:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29BD21F000D9;
 Fri, 25 Dec 2026 05:27:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798176435;
 bh=wsUMY2d7CO9nAPOC+pHv+nKvrMgeP0ToMCcEKfaoJaY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=QNnmfCU2LxNYK+zjmHeH7AGz72eb754S8X3ny4Cayby6xGoGGAka+00Y930LISZ8Y
 /g31oGYuBsyaIBRmEk4RjGcdC5MBWVGIMdV6KvEzVraL/dce+SZzhCUoHUOdmPEJAz
 wIWNwYmVAXriFq4LzyaTCqZWosLhn78hjDvvo0ZSkQVJKj7Zz8BZ1PTsCu7NvEoYEv
 fWWt1d6bTyOR+DjnxnrNXSRGOMwfZwIHd/FDXtznP6PgrUSEEeYS6mxPgRIMYNSgaz
 GGs2dCqHfayrKdxSorTbYOAWoLqda2LJNtRXeXJlmMAAKFjNk75LhP4ciglwFgxBYe
 Q25N4Sdjgy7NQ==
Message-ID: <sashiko-outbox-287924@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/6] dt-bindings: phy: Add bindings for the Amlogic
 Meson CVBS DAC
To: "Cheng Li" <cheng.li@amlogic.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
 linux-amlogic@lists.infradead.org, dri-devel@lists.freedesktop.org,
 robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org,
 vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261225-cvbs-community-v1-1-d672929ce26f@amlogic.com>
References: <20261225-cvbs-community-v1-0-d672929ce26f@amlogic.com>
 <20261225-cvbs-community-v1-1-d672929ce26f@amlogic.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 05:27:14 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] dt-bindings: phy: invalid generic fallback
  amlogic,meson-cvbs-dac
- [Medium] dt-bindings: phy: wrong HHI syscon parent ref and schema
  conflict
- [Low] dt-bindings: phy: nvmem-cells uses minItems without maxItems
- [Low] dt-bindings: phy: hardware VDAC clocks property omitted from
  schema
- [Low] dt-bindings: phy: subject repeats redundant word bindings
- [Low] dt-bindings: phy: 2-space indent in examples fails
  dt-check-style
- [Low] dt-bindings: phy: schema filename and $id mismatch compatible
  strings
--

commit b9e4bd2e4bdc2c50e328a68fe0e502959263baab
Author: Martin Blumenstingl <martin.blumenstingl@googlemail.com>

dt-bindings: phy: Add bindings for the Amlogic Meson CVBS DAC

This commit adds a Devicetree binding schema for the Amlogic Meson CVBS
DAC PHY across Meson8, Meson8b, GXBB, GXL, G12A, and S4 SoCs.

> dt-bindings: phy: Add bindings for the Amlogic Meson CVBS DAC

[Severity: Low]
The dt-bindings: prefix already indicates a binding, so "bindings" in the
subject is redundant per Documentation/devicetree/bindings/submitting-patch=
es.rst
(for example: "dt-bindings: phy: Add Amlogic Meson CVBS DAC").

[ ... ]

> The VDAC clock is part of the VPU clock tree and is currently managed
> by the DRM CVBS encoder through the VPU node, so this binding does not
> describe a clock for the PHY.

[Severity: Low]
Should this binding still define an optional clocks property for the VDAC
clock?

Every covered SoC family exposes a dedicated VDAC clock gate in its clock
controller bindings (CLKID_CTS_VDAC0 on Meson8b, CLKID_CTS_VDAC on GXBB,
G12A, and S4).  Devicetree bindings describe hardware rather than current
Linux driver layering, and because this schema sets
additionalProperties: false without clocks, DTS nodes cannot describe the
VDAC clock input without a later schema change.

> diff --git a/Documentation/devicetree/bindings/phy/amlogic,meson-cvbs-dac=
-phy.yaml b/Documentation/devicetree/bindings/phy/amlogic,meson-cvbs-dac-ph=
y.yaml
> new file mode 100644
> index 0000000000000..240d4c1a4ed98
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/phy/amlogic,meson-cvbs-dac-phy.ya=
ml
> @@ -0,0 +1,85 @@
> +# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
> +# Copyright (C) 2026 Amlogic, Inc. All rights reserved
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/phy/amlogic,meson-cvbs-dac-phy.yaml#

[Severity: Low]
Should the filename and $id drop the -phy suffix so they match one of the
declared compatible strings?

All compatibles in this schema end in -cvbs-dac without -phy, and
Documentation/devicetree/bindings/writing-bindings.rst recommends naming
schema files after a compatible string (vendor,device.yaml).

[ ... ]

> +description: |+
> +  On Meson8, Meson8b, GXBB, GXL and G12A SoCs the CVBS DAC node should be
> +  the child of a syscon node with the required property:
> +
> +  compatible =3D "amlogic,meson-hhi-sysctrl", "simple-mfd", "syscon"
> +
> +  Refer to the bindings described in
> +  Documentation/devicetree/bindings/mfd/syscon.yaml
> +
> +  On S4 the CVBS DAC registers are located in the ANACTRL register area
> +  which is not modeled as a syscon. The CVBS DAC node is then a standalo=
ne
> +  node with its own reg property describing the VDAC registers.
> +
> +properties:
> +  $nodename:
> +    pattern: "^video-dac@[0-9a-f]+$"

[Severity: Medium]
Does the parent syscon description match the in-tree HHI syscon bindings
and DTS files?

Only Meson8 and Meson8b use "amlogic,meson-hhi-sysctrl"; GXBB, GXL
(meson-gx.dtsi) and G12A (meson-g12-common.dtsi) use
"amlogic,meson-gx-hhi-sysctrl", and both are documented in
Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.=
yaml
rather than mfd/syscon.yaml.

In addition, amlogic,meson-gx-hhi-sysctrl.yaml sets
additionalProperties: false and does not permit video-dac@* child nodes or
#address-cells/#size-cells (which the in-tree HHI syscon nodes also omit).
Any DTS following this binding will fail dtbs_check and trigger dtc
warnings unless the parent schema and syscon nodes are updated to match.

> +  compatible:
> +    items:
> +      - enum:
> +          - amlogic,meson8-cvbs-dac
> +          - amlogic,meson8b-cvbs-dac
> +          - amlogic,meson-gxbb-cvbs-dac
> +          - amlogic,meson-gxl-cvbs-dac
> +          - amlogic,meson-g12a-cvbs-dac
> +          - amlogic,meson-s4-cvbs-dac
> +      - const: amlogic,meson-cvbs-dac

[Severity: Medium]
Can these six SoCs validly share the generic fallback compatible
"amlogic,meson-cvbs-dac"?

In drivers/gpu/drm/meson/meson_encoder_cvbs.c, GXBB, GXL, and G12A require
different VDAC enable values (0x1, 0xf0001, and 0x906001) and G12A also
uses a different disable value (0 vs 8):

drivers/gpu/drm/meson/meson_encoder_cvbs.c:meson_encoder_cvbs_atomic_enable=
() {
    ...
	if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXBB)) {
		regmap_write(priv->hhi, HHI_VDAC_CNTL0, 1);
		regmap_write(priv->hhi, HHI_VDAC_CNTL1, 0);
	} else if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXM) ||
		 meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXL)) {
		regmap_write(priv->hhi, HHI_VDAC_CNTL0, 0xf0001);
		regmap_write(priv->hhi, HHI_VDAC_CNTL1, 0);
	} else if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) {
		regmap_write(priv->hhi, HHI_VDAC_CNTL0_G12A, 0x906001);
		regmap_write(priv->hhi, HHI_VDAC_CNTL1_G12A, 0);
	}
    ...
}

On top of that, S4 is a standalone MMIO node rather than an HHI syscon
child, so software cannot bind to a single generic fallback across these
SoCs.  Incompatible variants should stand alone or fall back only to a
concrete SoC compatible with the same programming interface and bus model.

[ ... ]

> +  nvmem-cells:
> +    minItems: 1
> +
> +  nvmem-cell-names:
> +    items:
> +      - const: cvbs_trimming

[Severity: Low]
Should nvmem-cells use maxItems: 1 instead of minItems: 1?

Phandle-array properties already require at least one entry, so minItems: 1
leaves the upper bound unconstrained even though nvmem-cell-names allows
only a single "cvbs_trimming" entry.  Also,
Documentation/devicetree/bindings/nvmem/nvmem-consumer.yaml only enforces
nvmem-cell-names -> nvmem-cells and not the reverse, so a dependentRequired
rule is needed if nvmem-cell-names must be present whenever nvmem-cells is
specified.

[ ... ]

> +examples:
> +  - |
> +    video-dac@2f4 {
> +      compatible =3D "amlogic,meson8-cvbs-dac", "amlogic,meson-cvbs-dac";
> +      reg =3D <0x2f4 0x8>;
> +
> +      #phy-cells =3D <0>;
> +
> +      nvmem-cells =3D <&cvbs_trimming>;
> +      nvmem-cell-names =3D "cvbs_trimming";
> +    };
> +  - |
> +    video-dac@2ec {
> +      compatible =3D "amlogic,meson-g12a-cvbs-dac", "amlogic,meson-cvbs-=
dac";
> +      reg =3D <0x2ec 0x8>;
> +
> +      #phy-cells =3D <0>;
> +    };
> +  - |
> +    video-dac@82c0 {
> +        compatible =3D "amlogic,meson-s4-cvbs-dac", "amlogic,meson-cvbs-=
dac";
> +        reg =3D <0x82c0 0x8>;
> +
> +        #phy-cells =3D <0>;
> +    };

[Severity: Low]
The first two examples use 2-space indentation while the third uses 4-space
indentation.  scripts/dtc/dt-check-style in strict mode rejects 2-space
indentation in YAML DTS examples, so all three examples should use 4 spaces.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-cvbs-commu=
nity-v1-0-d672929ce26f@amlogic.com?part=3D1
