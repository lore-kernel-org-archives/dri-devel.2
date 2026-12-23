Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADFCF606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 08:07:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KULn8AGk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0B54910E38F;
	Wed, 23 Dec 2026 08:07:10 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B7DC810E9BD
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 08:07:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 05C4360CB5;
 Wed, 23 Dec 2026 08:07:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6621B1F000D9;
 Wed, 23 Dec 2026 08:07:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798013222;
 bh=UPPfBxcdIPHvSDN6frxRdIuZj6h4BBasKWXdUT+TXk8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=KULn8AGkwqzfNEizI92R4CkaRwyWOCDPHAoBDhjuuQ4EiNGPUYlu9aKsmOmHmzqCJ
 MYbe3/ZLkjZWDFZ4zKfLSf7sJuoE29xgS3niRA1yWR6mrpl5TqQijPVP2owjamjK/h
 pGFdWbif5ZmlDGCoZ2SOBS4SJ96jdXfxhp1cMKRgyeY+TpfjUFO8UudH9eDQudkbZg
 5ju1ObPzS82J03MY/1R1AmnaRF2oKQ1ZUlhBZZqT+aF9AAwuLsUq4r44XWFuDrfQOU
 o2cnR6JU9GVD+YVP2PLvhnG/l1ODPEHLnHVEq0L5qHozfXeOx+TY/sLZ9+IHOgfUUz
 Sf8kZjUq1w57Q==
Message-ID: <sashiko-outbox-285764@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] arm64: dts: amlogic: add IVCS HDMI TX nodes on A9
 [2/3]
To: "Wenjie Qiao" <wenjie.qiao@amlogic.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 neil.armstrong@linaro.org
In-Reply-To: <20261223-ivcs-bridge-v1-2-fafd18e39de8@amlogic.com>
References: <20261223-ivcs-bridge-v1-0-fafd18e39de8@amlogic.com>
 <20261223-ivcs-bridge-v1-2-fafd18e39de8@amlogic.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 08:07:01 +0000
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

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] arm64: dts: amlogic: hdmi_tx pinctrl-names mismatches driver
  lookup
- [High] arm64: dts: amlogic: hdmi_tx omits mandatory hdmi PHY
  properties
- [Medium] arm64: dts: amlogic: hdmi_tx omits PWRC_A9_VPU_HDMI_ID
  power-domains
- [Low] arm64: dts: amlogic: hdmi_tx overlaps apb bus range and breaks
  ordering
- [Low] arm64: dts: amlogic: hdmi_tx uses undocumented compatible before
  binding
- [Low] arm64: dts: amlogic: non-generic hdmi-tx node name instead of
  hdmi
- [Low] arm64: dts: amlogic: a9 hdmi_tx omits OF-graph ports and
  sound-dai-cells
--

commit 311ef9a3b66f2bf277adde65d92b918c0f0b4e35
Author: Wenjie Qiao <wenjie.qiao@amlogic.com>

arm64: dts: amlogic: add IVCS HDMI TX nodes on A9 [2/3]

This commit adds the HDMI TX HPD and DDC pin groups and the Amlogic A9 HDMI
TX controller node to amlogic-a9.dtsi.

> diff --git a/arch/arm64/boot/dts/amlogic/amlogic-a9.dtsi b/arch/arm64/boo=
t/dts/amlogic/amlogic-a9.dtsi
> index 78ecf139b5c24..7d7f433f29ef9 100644
> --- a/arch/arm64/boot/dts/amlogic/amlogic-a9.dtsi
> +++ b/arch/arm64/boot/dts/amlogic/amlogic-a9.dtsi

[ ... ]

> @@ -279,5 +293,19 @@ uart_b: serial@1e000 {
>  				status =3D "disabled";
>  			};
>  		};
> +
> +		hdmi_tx: hdmi-tx@fe300000 {

[Severity: Low]
Should this use the generic Devicetree node name hdmi instead of hdmi-tx?

> +			compatible =3D "amlogic,a9-hdmi-tx";

[Severity: Low]
Does this commit use compatible =3D "amlogic,a9-hdmi-tx" before its binding=
 is
added in commit "dt-bindings: display: add Amlogic IVCS HDMI TX [3/3]"?

Documentation/devicetree/bindings/submitting-patches.rst requires binding
documentation to precede DTS patches that use a new compatible string so
every commit passes dtbs_check and checkpatch.

> +			reg =3D <0x0 0xfe300000 0x0 0x10000>,
> +			      <0x0 0xfe310000 0x0 0x10000>;

[Severity: Low]
Should hdmi_tx live under apb: bus@fe000000 rather than directly under /soc?

apb: bus@fe000000 already covers 0xfe000000..0xfe47ffff, so placing hdmi_tx
at 0xfe300000..0xfe31ffff as a sibling overlaps apb's MMIO window and breaks
ascending unit-address order after aobus@ffa00000.  Moving it inside apb
with offsets 0x300000 and 0x310000 would match the bus hierarchy.

> +			reg-names =3D "top",
> +				    "core";
> +			status =3D "disabled";
> +			interrupts =3D <GIC_SPI 204 IRQ_TYPE_LEVEL_HIGH>;
> +			#address-cells =3D <1>;
> +			#size-cells =3D <0>;

[Severity: Low]
Should hdmi_tx also define #sound-dai-cells =3D <0> and its OF-graph port
nodes (port@0 for VPU input, port@1 for TMDS output, and port@2 for HDMI
audio)?

meson_ivcs_hdmi_bind() in drivers/gpu/drm/meson/meson_ivcs_hdmi.c queries
port@1 via devm_drm_of_get_bridge() and sets hdmi_audio_dai_port =3D 2, and
commit "dt-bindings: display: add Amlogic IVCS HDMI TX [3/3]" describes
port@2 as the audio DAI port.  Omitting the ports and #sound-dai-cells
leaves the node incomplete for wiring display and audio graph endpoints.

> +			pinctrl-names =3D "default";
> +			pinctrl-0 =3D <&hdmitx_hpd_pins>, <&hdmitx_ddc_pins>;

[Severity: High]
Will meson_ivcs_hdmi_bind() fail unconditionally with -ENODEV because
pinctrl-names only defines "default"?

drivers/gpu/drm/meson/meson_ivcs_hdmi.c:meson_ivcs_hdmi_bind() {
    ...
	priv->pinctrl_default =3D pinctrl_lookup_state(priv->pinctrl, "hdmitx-pinc=
trl");
	if (IS_ERR(priv->pinctrl_default))
		return dev_err_probe(dev, PTR_ERR(priv->pinctrl_default),
				     "Failed to lookup hdmitx-pinctrl state\n");
    ...
}

Because no "hdmitx-pinctrl" state exists in pinctrl-names,
pinctrl_lookup_state() returns -ENODEV and breaks HDMI TX bringup whenever
the node is enabled.  The driver and DTS/binding should agree on the state
name, preferably using the standard "default" pinctrl state.

> +		};

[Severity: High]
Will enabling hdmi_tx fail unconditionally in meson_ivcs_hdmi_bind() because
phys and phy-names =3D "hdmi" are missing?

meson_ivcs_hdmi_bind() calls non-optional devm_phy_get(dev, "hdmi") and
aborts bind on error, and neither amlogic-a9.dtsi nor the A9 board DTS files
provide an HDMI PHY reference.

[Severity: Medium]
Should hdmi_tx also specify power-domains =3D <&pwrc PWRC_A9_VPU_HDMI_ID>?

amlogic-a9.dtsi already defines pwrc and includes amlogic,a9-pwrc.h, while
drivers/pmdomain/amlogic/meson-secure-pwrc.c registers A9_VPU_HDMI without
GENPD_FLAG_ALWAYS_ON.  Without a power-domains reference, genpd will not
power the domain on before HDMI MMIO accesses and genpd_power_off_unused()
can power it off during late_initcall, risking bus hangs or SErrors.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-ivcs-bridg=
e-v1-0-fafd18e39de8@amlogic.com?part=3D2
