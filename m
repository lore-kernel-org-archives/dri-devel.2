Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08C5E606A335
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 09:03:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mV+Sc52c
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6D47110E14C;
	Tue, 29 Dec 2026 09:03:04 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 91D9C10E14C
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 09:02:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 15A8E605D9;
 Tue, 29 Dec 2026 09:02:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BFB71F000DA;
 Tue, 29 Dec 2026 09:02:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798534977;
 bh=sdHeEZO29QzQ7Aw+4MJj9JvIdut4/SKWa2wSdASmh0w=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=mV+Sc52cPGsXqF/DOlq86Bj7uO9eXtG4Jjf4+Ooy7i9J5zkTBqFhwppquJ40Co9W9
 s5Dpe7BsRnPNHwbnDikR/uPB3bvB/qUhAobdERIz6n8DEUXKW9IkfNo0cph7hk43Ad
 IE84pFjxntkqkyFScunxjfCBK/Uxl7F4Q2EUxDohzQ7J/+aVPvo9b8+Yr96U7TzcJE
 KhqlQmkaSJWla9kUbWEnHMyn7g/5A2Kps9WZD+dLydSjkbvtaiNPmT3iX3iiX7HAXJ
 EGTxPQUKNgXVdgMXii/PcLpfhh8EYukGwjSOgJZ/T+ZVJrB/kME/FpeLZ7gDmAB8aq
 XZW0UVgXkdd6w==
Message-ID: <sashiko-outbox-291305@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/6] dt-bindings: phy: Add bindings for the Amlogic
 Meson CVBS DAC
To: "Cheng Li" <cheng.li@amlogic.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
 linux-amlogic@lists.infradead.org, dri-devel@lists.freedesktop.org,
 robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org,
 vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261229-cvbs-community-v3-1-04e920cf14ea@amlogic.com>
References: <20261229-cvbs-community-v3-0-04e920cf14ea@amlogic.com>
 <20261229-cvbs-community-v3-1-04e920cf14ea@amlogic.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 09:02:56 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] dt-bindings: phy: commit subject repeats redundant word bindings
- [Low] dt-bindings: soc: amlogic: new allOf rules omit contains on
  compatible
- [Low] dt-bindings: phy: CVBS DAC schema omits hardware clocks and S4
  reset
--

commit bf2d07ac567e8b9dbb6a12c1d76e0d87983a7c29
Author: Martin Blumenstingl <martin.blumenstingl@googlemail.com>

dt-bindings: phy: Add bindings for the Amlogic Meson CVBS DAC

This commit adds the DT binding schema for the Amlogic Meson Composite
Video Baseband Signal (CVBS) DAC PHY and updates the Amlogic HHI system
controller schema to allow video-dac child nodes on supported SoCs.

> dt-bindings: phy: Add bindings for the Amlogic Meson CVBS DAC

[Severity: Low]
The dt-bindings: prefix already indicates this patch adds a binding, so
the word "bindings" in the subject is redundant (for example,
"dt-bindings: phy: Add Amlogic Meson CVBS DAC").

> diff --git a/Documentation/devicetree/bindings/phy/amlogic,meson-cvbs-dac=
.yaml b/Documentation/devicetree/bindings/phy/amlogic,meson-cvbs-dac.yaml
> new file mode 100644
> index 0000000000000..fffaf816d543d
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/phy/amlogic,meson-cvbs-dac.yaml
> @@ -0,0 +1,65 @@
[ ... ]
> +  "#phy-cells":
> +    const: 0
> +
> +required:
> +  - compatible
> +  - reg
> +  - "#phy-cells"
> +
> +additionalProperties: false

[Severity: Low]
Should this binding allow clocks and resets properties instead of
forbidding them with additionalProperties: false?

The commit message omits clocks because the DRM CVBS encoder currently
manages the VDAC clock through the VPU node, but DT bindings should
describe the hardware rather than current driver ownership.

For S4 specifically, drivers/clk/meson/s4-peripherals.c defines a
dedicated CVBS DAC clock (s4_cdac) outside the VPU clock tree in addition
to s4_cts_vdac.  S4 also has a dedicated RESET_VDAC line in
include/dt-bindings/reset/amlogic,meson-s4-reset.h that is not owned by
amlogic,meson-s4-pwrc.

Without clocks or resets properties in the schema, DTS nodes cannot
describe these hardware inputs.

[ ... ]

> diff --git a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-=
gx-hhi-sysctrl.yaml b/Documentation/devicetree/bindings/soc/amlogic/amlogic=
,meson-gx-hhi-sysctrl.yaml
> index f3a85c67ce8a8..05955be81c26c 100644
> --- a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-=
sysctrl.yaml
> +++ b/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-=
sysctrl.yaml
[ ... ]
> @@ -77,6 +87,11 @@ allOf:
> =20
>          power-controller: false
>          phy: false
> +        "#address-cells": false
> +        "#size-cells": false
> +
> +      patternProperties:
> +        "^video-dac@[0-9a-f]+$": false
> =20
>    - if:
>        properties:
> @@ -99,6 +114,12 @@ allOf:
>              - $ref: /schemas/phy/amlogic,g12a-mipi-dphy-analog.yaml
>              - $ref: /schemas/phy/amlogic,meson-axg-mipi-pcie-analog.yaml
> =20
> +        "#address-cells": false
> +        "#size-cells": false
> +
> +      patternProperties:
> +        "^video-dac@[0-9a-f]+$": false

[Severity: Low]
Are these newly added restrictions under the AO and AXG allOf branches
ever enforced?

Top-level properties.compatible requires a three-element array (the SoC
compatible, simple-mfd, and syscon), but both if clauses match compatible
with a bare enum instead of contains.  Under dtschema, a bare enum only
matches a single-element compatible array.

As a result, neither branch triggers on valid nodes, and forbidden
#address-cells, #size-cells, or video-dac children pass dtbs_check
silently (just as the phy child in meson-g12-common.dtsi does not trigger
the similar bare-enum phy: false branch in this schema).

Wrapping compatible's enum inside contains in the modified if blocks
would allow these restrictions to take effect.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-cvbs-commu=
nity-v3-0-04e920cf14ea@amlogic.com?part=3D1
