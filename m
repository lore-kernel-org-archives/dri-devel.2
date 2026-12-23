Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CCDC606A333
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 08:00:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eedG5ZH2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C936710E499;
	Wed, 23 Dec 2026 08:00:20 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8395E10E499
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 08:00:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3BB304220F;
 Wed, 23 Dec 2026 08:00:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0B0D1F000D9;
 Wed, 23 Dec 2026 08:00:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798012814;
 bh=s5sqXlYPmupMuTZYmsdLD3tvktWJeHusef6vfyvBze4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=eedG5ZH2mqrwdxSZwylhHMWKzzWxbtskNS248/PCO+1id/GftrEv3UWc+gs0vtzJe
 KOGl8so3uXPrAeI6w6dF8tqoN8vyshvQJ8gsQhG4NQHKUyqeIbU+TCZhgPYzacfpum
 3WLICeusCM0kl5pEyffiJ6hNXIBT6x4mYBjzFekySDAv3ttDPTzZ//4IYE2y6HdVNZ
 aE+A9l+5guyWy0zvMElkxNqaBImhc7qyB3kf1bkTneWTO8tW8ZF3bU/ekcZZlmIqQY
 JeyIZjEIQdrAyhVSI60sAu01Quohlgtq7lPL6mrpmtD2WwfC46XMG5IoMF3nwbZl8u
 by8uZUJ6c0OQA==
Message-ID: <sashiko-outbox-285753@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] dt-bindings: display: add Amlogic IVCS HDMI TX [3/3]
To: "Wenjie Qiao" <wenjie.qiao@amlogic.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 neil.armstrong@linaro.org
In-Reply-To: <20261223-ivcs-bridge-v1-3-fafd18e39de8@amlogic.com>
References: <20261223-ivcs-bridge-v1-0-fafd18e39de8@amlogic.com>
 <20261223-ivcs-bridge-v1-3-fafd18e39de8@amlogic.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 08:00:13 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] dt-bindings: display: missing phys and phy-names in
  amlogic,ivcs-hdmi-tx.yaml
- [Medium] dt-bindings: display: missing OF graph ports and DAI
  properties in HDMI schema
- [Medium] dt-bindings: display: 4-cell reg in example lacks parent bus
  cells
- [Medium] dt-bindings: display: pinctrl-names default mismatches
  meson_ivcs_hdmi_bind()
--

commit 1d07446aff01b00073a5dcd04cfe71a39f9026b7
Author: Wenjie Qiao <wenjie.qiao@amlogic.com>

dt-bindings: display: add Amlogic IVCS HDMI TX [3/3]

This commit adds the Device Tree binding schema for the Amlogic IVCS
HDMI transmitter found on the T7C, S7D and A9 SoCs.

> diff --git a/Documentation/devicetree/bindings/display/amlogic,ivcs-hdmi-=
tx.yaml b/Documentation/devicetree/bindings/display/amlogic,ivcs-hdmi-tx.ya=
ml
> new file mode 100644
> index 0000000000000..70b3906f5f864
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/display/amlogic,ivcs-hdmi-tx.yaml
> @@ -0,0 +1,98 @@

[ ... ]

> +  Pixel data arrives in "4:4:4" format from the VENC block and the VPU
> +  interface block feeds it to the HDMI TX core. The TMDS output is driven
> +  by the external HDMI PHY connected through the "hdmi" PHY.

[Severity: Medium]
Should this schema declare phys and phy-names (const: hdmi) in
properties: and required:, and include them in the example?

drivers/gpu/drm/meson/meson_ivcs_hdmi.c:meson_ivcs_hdmi_bind()
unconditionally calls devm_phy_get(dev, "hdmi") and fails bind if the
PHY is absent.  Because additionalProperties: false is set, any DT node
providing the PHY fails dtbs_check, while a schema-compliant node fails
to bind with -ENODEV.

[ ... ]

> +  pinctrl-names:
> +    const: default

[Severity: Medium]
Does pinctrl-names =3D "default" match what the driver expects?

meson_ivcs_hdmi_bind() calls pinctrl_lookup_state() for
"hdmitx-pinctrl" and aborts bind if it is missing, so any DT node
conforming to this binding fails to bind with -ENODEV.  Aligning the
driver to use the standard "default" state would resolve the mismatch.

[ ... ]

> +  "#address-cells":
> +    const: 1
> +
> +  "#size-cells":
> +    const: 0
> +
> +required:
> +  - compatible
> +  - reg
> +  - reg-names
> +  - interrupts
> +  - "#address-cells"
> +  - "#size-cells"
> +  - pinctrl-names
> +  - pinctrl-0
> +
> +additionalProperties: false

[Severity: Medium]
Are the OF graph ports and sound DAI properties (#sound-dai-cells or
/schemas/sound/dai-common.yaml#) missing before
additionalProperties: false?

The description documents VENC pixel input and a sound DAI on port@2,
and meson_ivcs_hdmi_bind() queries port 1 via devm_drm_of_get_bridge()
and sets hdmi_audio_dai_port =3D 2.

Without port definitions, any DT node wiring the display or audio graph
fails dtbs_check, and requiring #address-cells/#size-cells with no
allowed child nodes triggers dtc avoid_unnecessary_addr_size warnings.

[ ... ]

> +    hdmi_tx: hdmi-tx@fe300000 {
> +        compatible =3D "amlogic,a9-hdmi-tx";
> +        reg =3D <0x0 0xfe300000 0x0 0x10000>,
> +              <0x0 0xfe310000 0x0 0x10000>;

[Severity: Medium]
Does this example fail dt_binding_check because reg uses 4-cell entries
without a parent bus setting #address-cells =3D <2> and #size-cells =3D <2>?

Top-level examples default to 1 address cell and 1 size cell, so these
8 cells are parsed as four reg entries, failing reg: maxItems: 2 and
triggering a dtc unit_address_vs_reg warning.  Either wrap the node in a
parent bus with 2-cell addressing or use 1-cell reg tuples.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-ivcs-bridg=
e-v1-0-fafd18e39de8@amlogic.com?part=3D3
