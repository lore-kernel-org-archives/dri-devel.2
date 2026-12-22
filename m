Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBB80606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 22:42:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h1aT9bT5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3232710F0C7;
	Tue, 22 Dec 2026 22:42:49 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BFE6E10F0C7
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 22:42:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8A91440E10;
 Tue, 22 Dec 2026 22:42:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 248F81F000D9;
 Tue, 22 Dec 2026 22:42:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797979363;
 bh=BGD6sub0Ei9dTdnJdp0jafHAYn1ecATSFHo1jglZcDs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=h1aT9bT5E57DZQRY/YW/q8ouIObFh5OCY1ahC5anXd/1yOMh2tqgc7EjI+SfQyKfX
 PHQoLQxUojpnPBuItlf7LXmlO71iVMy8wkQBZq8OshbrRJENRLF1ETBoBXJiuFvWn4
 r/A9W3KuBMSJzFvVg5H6BwONJ+Rb9zogCpXyEpYMztC9N9O1A224dSSMxXJu8NSRnB
 BYd6WrHyHzq7QB8MBVPzzyS30NvKMY1Wr06O/EqcQXNWLl912xr5OBC16r44+B0b48
 vSH/KIh6DTMk0zpD0xzaA8NMoQXnur+OK/zAw6tXJoKGdmn67+ATJr7UIkZn9cRu+U
 elKkOoCA4AEjA==
Message-ID: <sashiko-outbox-285117@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT 1/7] dt-bindings: display: amlogic,meson-vpu: add
 clocks and clock-names
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 neil.armstrong@linaro.org
In-Reply-To: <20261222-aml-drm-to-ccf-v1-1-da0a6effd5ab@aliel.fr>
References: <20261222-aml-drm-to-ccf-v1-0-da0a6effd5ab@aliel.fr>
 <20261222-aml-drm-to-ccf-v1-1-da0a6effd5ab@aliel.fr>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 22:42:42 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] dt-bindings: amlogic,meson-vpu: requiring clocks breaks DT
  ABI compatibility
- [Medium] dt-bindings: amlogic,meson-vpu: binding exposes 11 internal
  clkc stages
- [Medium] dt-bindings: amlogic,meson-vpu: missing vclk_div2 breaks HDMI
  480i/576i ENCI
- [Medium] dt-bindings: amlogic,meson-vpu: VCLK2_SEL assigned-clocks
  clashes with DSI
--

commit b1a172414fcb482a275b742164a7748931bbb93e
Author: Ronald Claveau <linux-kernel-dev@aliel.fr>

dt-bindings: display: amlogic,meson-vpu: add clocks and clock-names

This commit adds required clocks and clock-names properties describing 16
clocks to the Amlogic Meson VPU binding and updates the example node with
those clocks and assigned-clocks entries.

> diff --git a/Documentation/devicetree/bindings/display/amlogic,meson-vpu.=
yaml b/Documentation/devicetree/bindings/display/amlogic,meson-vpu.yaml
> index 3ae45db85ea79..285d1b7f4887c 100644
> --- a/Documentation/devicetree/bindings/display/amlogic,meson-vpu.yaml
> +++ b/Documentation/devicetree/bindings/display/amlogic,meson-vpu.yaml
> @@ -74,6 +74,28 @@ properties:
>        - const: vpu
>        - const: hhi
> =20
> +  clocks:
> +    maxItems: 16
> +
> +  clock-names:
> +    items:
> +      - const: hdmi_pll_dco
> +      - const: hdmi_pll_od
> +      - const: hdmi_pll_od2
> +      - const: hdmi_pll
> +      - const: vid_pll_div
> +      - const: vid_pll
> +      - const: vclk_div
> +      - const: vclk2_div
> +      - const: vclk_div1
> +      - const: vclk2_div1
> +      - const: cts_enci_sel
> +      - const: cts_enci
> +      - const: cts_encp
> +      - const: cts_vdac
> +      - const: hdmi_tx
> +      - const: vsync

[Severity: Medium]
Should the VPU binding expose the 11 internal HHI clock-controller stages
(hdmi_pll_dco through cts_enci_sel) as consumer clocks?

Only the last five entries (cts_enci, cts_encp, cts_vdac, hdmi_tx, and vsyn=
c)
are leaf clocks feeding the VPU logic.  The first 11 are intermediate PLL,
divider, and mux stages inside clkc, and exposing cts_enci_sel without
cts_encp_sel mirrors CLK_SET_RATE_NO_REPARENT in the Linux clock drivers.

Cementing these internal stages in the DT ABI ties device trees to the
current clock driver decomposition.  The binding should describe only the
hardware leaf inputs and handle internal propagation in the clock driver.

[Severity: Medium]
Does omitting vclk_div2 from clock-names break HDMI 480i/576i interlaced
modes?

In meson_vclk_set(), HDMI ENCI modes run vclk at 54 MHz and select vclk_div2
so ENCI runs at 27 MHz.  Because gxbb_cts_enci_sel and g12a_cts_enci_sel
carry CLK_SET_RATE_NO_REPARENT, clk_set_rate() on cts_enci cannot reparent
to vclk_div2 automatically.

Without vclk_div2 available for manual reparenting alongside vclk_div1 and
vclk2_div1, the driver cannot select the /2 divider and clocks ENCI at
54 MHz instead of 27 MHz.

[ ... ]

> @@ -109,6 +131,8 @@ properties:
>  required:
>    - compatible
>    - reg
> +  - clocks
> +  - clock-names
>    - interrupts

[Severity: Medium]
Can clocks and clock-names be added to required without breaking DT ABI
backwards compatibility?

Existing GX and G12A/G12B/SM1 device trees (including meson-gx.dtsi and
meson-g12-common.dtsi) define the vpu node without these properties, and the
commit message notes that older DTs remain supported by the driver fallback.

Making them required invalidates deployed DTBs and fails dtbs_check on
existing DTSIs.  Newly added properties on an established binding should
remain optional.

[ ... ]

> @@ -120,10 +144,34 @@ additionalProperties: false
> =20
>  examples:
>    - |
> +    #include <dt-bindings/clock/gxbb-clkc.h>
> +
>      vpu: vpu@d0100000 {
>          compatible =3D "amlogic,meson-gxbb-vpu", "amlogic,meson-gx-vpu";

[ ... ]

> +        assigned-clocks =3D <&clkc CLKID_VCLK_SEL>, <&clkc CLKID_VCLK2_S=
EL>,
> +                          <&clkc CLKID_CTS_VDAC_SEL>;
> +        assigned-clock-parents =3D <&clkc CLKID_VID_PLL>, <&clkc CLKID_V=
ID_PLL>,
> +                                 <&clkc CLKID_VCLK2_DIV1>;

[Severity: Medium]
Won't assigning CLKID_VCLK2_SEL to CLKID_VID_PLL on the vpu node collide wi=
th
MIPI DSI on G12A/G12B?

In arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi, mipi_dsi already
assigns CLKID_VCLK2_SEL to CLKID_GP0_PLL to drive CLKID_CTS_ENCL for DSI
panels.

Because g12a_vclk2_sel has CLK_SET_RATE_NO_REPARENT and of_clk_set_defaults=
()
runs at probe time for each node, whichever device probes last overwrites
CLKID_VCLK2_SEL's parent and breaks the other output.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-aml-drm-to=
-ccf-v1-0-da0a6effd5ab@aliel.fr?part=3D1
