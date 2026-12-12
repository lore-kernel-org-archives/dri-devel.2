Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE4F8606A325
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 20:54:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ob/Eax45
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1CC4910F0AF;
	Sat, 12 Dec 2026 20:54:01 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BADC610F0AF
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 20:53:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2DBB66022B;
 Sat, 12 Dec 2026 20:53:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BD321F00936;
 Sat, 12 Dec 2026 20:53:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797108833;
 bh=OwXfo6Z6mRK9KiXBT4ZeXP0mIHL3avnZqnIkOBWrq5E=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ob/Eax45DH8GYg9yTvJ/jx2quLGWy4r9VbRhY37kyuyG5GYXoII/EsILqKHcJ+o7K
 iXcGEkOvOgyilHrZEnptZlvY0GACVuelLMDgkVJ73MUsyv5q8GMLox2r5NaxlaZfZ1
 m18SRzaqkIO2aSR+53goJryH8596bhqnj2Xuflc1Uh/VZk4Nb/rNkIhx8kJOVddCQs
 bkqyrIruZw0UIoVhlSj713sCfSf7YT/HAnyEaJYO8Z7e5+JEJmZprMfgTRZzmxtocV
 0Z5CZeRdpJzIbaUbcKprKiW1FpxjdnUJKQiLEf7WLjYij/c7qdnhlyEHl3ud3RXEZ1
 A3wxYLFSErKdg==
Message-ID: <sashiko-outbox-266002@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC/RFT v2 11/18] dt-bindings: display:
 amlogic,meson-vpu: add clocks and clock-names
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261212-aml_pll_clock-v2-11-e23b60e8a3d8@aliel.fr>
References: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr>
 <20261212-aml_pll_clock-v2-11-e23b60e8a3d8@aliel.fr>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 20:53:53 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: display: meson-vpu: making clocks required
  breaks DT ABI
- [Medium] dt-bindings: display: meson-vpu: exposes 21 internal clkc
  stages in DT ABI
--

commit edcbdf5a33f6e312f4193a3b03893b357da1c18d
Author: Ronald Claveau <linux-kernel-dev@aliel.fr>

dt-bindings: display: amlogic,meson-vpu: add clocks and clock-names

This commit adds clocks and clock-names properties describing 25 video
clock tree entries to the Amlogic Meson VPU binding and marks both
properties as required.

> diff --git a/Documentation/devicetree/bindings/display/amlogic,meson-vpu.=
yaml b/Documentation/devicetree/bindings/display/amlogic,meson-vpu.yaml
> index 3ae45db85ea79..98f955b2a9dc9 100644
> --- a/Documentation/devicetree/bindings/display/amlogic,meson-vpu.yaml
> +++ b/Documentation/devicetree/bindings/display/amlogic,meson-vpu.yaml
> @@ -74,6 +74,37 @@ properties:
>        - const: vpu
>        - const: hhi
> =20
> +  clocks:
> +    maxItems: 25
> +
> +  clock-names:
> +    items:
> +      - const: vclk_sel
> +      - const: vclk_div
> +      - const: vclk_div1
> +      - const: vclk_div2
> +      - const: vclk_div4
> +      - const: vclk_div6
> +      - const: vclk_div12
> +      - const: vclk2_sel
> +      - const: vclk2_div
> +      - const: vclk2_div1
> +      - const: cts_enci_sel
> +      - const: cts_encp_sel
> +      - const: cts_vdac_sel
> +      - const: hdmi_tx_sel
> +      - const: cts_enci
> +      - const: cts_encp
> +      - const: cts_vdac
> +      - const: hdmi_tx
> +      - const: hdmi_pll_dco
> +      - const: hdmi_pll_od
> +      - const: hdmi_pll_od2
> +      - const: hdmi_pll
> +      - const: vid_pll
> +      - const: vid_pll_sel
> +      - const: vid_pll_div
> +
>    interrupts:
>      maxItems: 1

[Severity: Medium]
Should the VPU binding expose 21 internal HHI clock-controller stages in
clocks and clock-names?

Only four of the 25 entries (cts_enci, cts_encp, cts_vdac, hdmi_tx) are
leaf gates leaving the clock controller toward the display pipeline.  The
remaining 21 are internal ancestor stages inside clkc: the sequential HDMI
PLL stages, the vid_pll chain, intermediate vclk/vclk2 muxes and dividers,
and the sole parent muxes of those four leaf gates.

Listing internal stages in a consumer binding freezes driver workarounds
into the DT ABI and couples it to SoC-internal clock topology (for
example, g12a_vid_pll_div in drivers/clk/meson/g12a.c is read-only).

Exposing vclk2_sel, vclk2_div, and vclk2_div1 also creates shared
ownership conflicts with mipi_dsi in meson-g12-common.dtsi, which consumes
only leaf clocks and sets internal muxes via assigned-clocks.

Rate propagation and parent selection across internal stages belong in the
clock controller driver, with DT listing only the physical VPU input
clocks.

> @@ -109,6 +140,8 @@ properties:
>  required:
>    - compatible
>    - reg
> +  - clocks
> +  - clock-names
>    - interrupts
>    - port@0
>    - port@1

[Severity: Medium]
Does adding clocks and clock-names to required break DT ABI backwards
compatibility for existing compatibles?

Deployed DTBs and the existing in-tree VPU nodes in meson-gx.dtsi and
meson-g12-common.dtsi omit both properties, so marking them required
invalidates existing device trees and fails dtbs_check.  Newly added
properties on existing compatibles should remain optional.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-aml_pll_cl=
ock-v2-0-e23b60e8a3d8@aliel.fr?part=3D11
