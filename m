Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC35E606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 05:13:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aUUM1ZTx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2221510E3F9;
	Mon,  7 Dec 2026 05:13:40 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 01B8B10E3F9
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 05:13:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5EB914214F;
 Mon,  7 Dec 2026 05:13:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEE081F00936;
 Mon,  7 Dec 2026 05:13:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796620413;
 bh=EWYLBiJhGUTY08IVkvSEbpAfPqdKbXX+xaFy7MnfImQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=aUUM1ZTxJJkcmIMZNFtAga3d2utCgU7FpBLk0y7Q5YjmniiBCU8aYR4qWE8hXTQyL
 Hp9elGr92849BAoYRHGf/cS2IzYTUacI1r363/5uayOuY1EXPNaiVqKUOABbtlbEbN
 6QfjlSMZrpb7azPHLpQvYXfqdoxtPqLuaLStFDhbCFiOc8ZE6z2mduQiF3KIw+pZNi
 yvEru8ZnIAQG7LidzC6UknIsLIaAjgU8gXNP2V32o1dPBfRBW0yyVVLH9fytX/or37
 wl4np6eirlGpdcAnNEdFeTfatOszfE05uKH2NJWwbyCAFuvpb+vIcza5Dbxh1JBTgV
 J3nL1MLTwAOkg==
Message-ID: <sashiko-outbox-253329@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/8] dt-bindings: display/msm: eliza-hdmi-phy: Add
 Eliza HDMI PHY
To: "Krzysztof Kozlowski" <krzysztof.kozlowski@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261207-drm-msm-hdmi-eliza-v2-2-844fad3d958d@oss.qualcomm.com>
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
 <20261207-drm-msm-hdmi-eliza-v2-2-844fad3d958d@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 05:13:32 +0000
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
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] dt-bindings: phy: commit subject prefix display/msm mismatches
  binding path
- [Low] dt-bindings: phy: inconsistent property ordering across schema
  sections
- [Low] dt-bindings: phy: outdated maintainer email address for Rob
  Clark
--

commit 5b4af85be87bf47dab206628bd3ede800a624f87
Author: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

dt-bindings: display/msm: eliza-hdmi-phy: Add Eliza HDMI PHY

This commit adds the Device Tree binding schema for the Qualcomm Eliza
SoC Synopsys HDMI PHY under Documentation/devicetree/bindings/phy/.

> dt-bindings: display/msm: eliza-hdmi-phy: Add Eliza HDMI PHY

[Severity: Low]
Should the subject prefix be "dt-bindings: phy:" rather than
"dt-bindings: display/msm:"?  The only file added is under
Documentation/devicetree/bindings/phy/, and submitting-patches.rst
specifies "dt-bindings: <binding dir>:" to match the binding directory.

> diff --git a/Documentation/devicetree/bindings/phy/qcom,eliza-hdmi-phy.ya=
ml b/Documentation/devicetree/bindings/phy/qcom,eliza-hdmi-phy.yaml
> new file mode 100644
> index 0000000000000..1d6dc5b2609d6
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/phy/qcom,eliza-hdmi-phy.yaml
> @@ -0,0 +1,71 @@

[ ... ]

> +maintainers:
> +  - Rob Clark <robdclark@gmail.com>
> +  - Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

[Severity: Low]
Should Rob Clark's email address be updated to robin.clark@oss.qualcomm.com?
Commit ee11d953fd23 ("MAINTAINERS: .mailmap: update Rob Clark's email
address") updated MAINTAINERS and .mailmap to replace the old gmail
address.

[ ... ]

> +properties:
> +  compatible:
> +    enum:
> +      - qcom,eliza-hdmi-phy
> +
> +  reg:
> +    maxItems: 1
> +
> +  '#clock-cells':
> +    const: 0
> +
> +  clocks:
> +    maxItems: 3
> +
> +  clock-names:
> +    items:
> +      - const: iface
> +      - const: ref
> +      - const: xo
> +
> +  power-domains:
> +    maxItems: 1
> +
> +  '#phy-cells':
> +    const: 0
> +
> +required:
> +  - compatible
> +  - reg
> +  - clocks
> +  - clock-names
> +  - '#clock-cells'
> +  - '#phy-cells'

[ ... ]

> +        #clock-cells =3D <0>;
> +        clocks =3D <&dispcc DISP_CC_MDSS_AHB_CLK>,
> +                 <&tcsr TCSR_HDMI_CLKREF_EN>,
> +                 <&bi_tcxo_div2>;
> +        clock-names =3D "iface",
> +                      "ref",
> +                      "xo";
> +
> +        #phy-cells =3D <0>;
> +
> +        power-domains =3D <&rpmhpd RPMHPD_CX>;
> +    };

[Severity: Low]
Should the property ordering be aligned across properties, required, and
examples?

writing-schema.rst asks for properties and required to follow the same
order.  Here, properties lists #clock-cells before clocks/clock-names and
power-domains before #phy-cells, while required places #clock-cells after
clocks/clock-names and the example places #phy-cells before power-domains.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-drm-msm-hd=
mi-eliza-v2-0-844fad3d958d@oss.qualcomm.com?part=3D2
