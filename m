Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED37B606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 17:39:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GmgrAoqR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4EC1710F0B8;
	Mon, 28 Dec 2026 17:39:18 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7FD9110F0C4
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 17:39:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 69936418C3;
 Mon, 28 Dec 2026 17:39:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D65021F000D9;
 Mon, 28 Dec 2026 17:39:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798479552;
 bh=7lyLUd9g3Gy/iE3JvnPk3//rUkL0UxA/qLa3AyXCsbY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=GmgrAoqRVzAI5X8CndLWBf9iSWo3+famtCwN8MWtN/uzIaUWiNrYewM+akXZcrkjS
 ENkJCIaSlQKWuYjTyB4B3s1Ef+iHYxR6LpXCW0oM/XgiUCVvm6O/ZtkFody4CKFH/2
 upQ+5jDoLQXvCBnKU7+vYX2Bf3cnUc6GO+ZsvLVY0JyVYUuqoKKrVpBR9VLxTv6lEu
 i4RawZg9Zq9o5Brrc04xRxdZFTM1rJYuAHy/rjo+w4wNcA1I6qG2KFjWwPO49zm9pB
 0EM3wpuPEokT+BudevxmwZZo4/v06tVmrLXPl1ARPofqjcBuXtvlzovVJjgzNLC+xg
 RnyWVfI25kpFg==
Message-ID: <sashiko-outbox-290681@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 03/11] dt-bindings: soc: amlogic:
 meson-gx-hhi-sysctrl: Add hdmi-phy child node
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org,
 linux-phy@lists.infradead.org, dri-devel@lists.freedesktop.org,
 robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org,
 vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261228-meson-drm-create-hdmitx-phy-v7-3-69cab331c28c@aliel.fr>
References: <20261228-meson-drm-create-hdmitx-phy-v7-0-69cab331c28c@aliel.fr>
 <20261228-meson-drm-create-hdmitx-phy-v7-3-69cab331c28c@aliel.fr>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 17:39:11 +0000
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: soc: amlogic: allow addr/size-cells on variants
  forbidding hdmi-phy
- [Low] dt-bindings: soc: amlogic: GXBB example mixes G12A hdmi-phy
  compatible and size
--

commit c24206658768db5f6673ab978694bcd78b192d7a
Author: Ronald Claveau <linux-kernel-dev@aliel.fr>

dt-bindings: soc: amlogic: meson-gx-hhi-sysctrl: Add hdmi-phy child node

This commit adds an optional hdmi-phy child node along with #address-cells
and #size-cells to the Amlogic Meson HHI system controller binding, while
forbidding hdmi-phy on the AO and AXG variants.

> diff --git a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-=
gx-hhi-sysctrl.yaml b/Documentation/devicetree/bindings/soc/amlogic/amlogic=
,meson-gx-hhi-sysctrl.yaml
> index 285edac4c0821..137d3b6aad9f8 100644
> --- a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-=
sysctrl.yaml
> +++ b/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-=
sysctrl.yaml

[ ... ]

> @@ -80,6 +91,8 @@ allOf:
>
>          power-controller: false
>          phy: false
> +      patternProperties:
> +        "^hdmi-phy@[0-9a-f]+$": false
>
>    - if:
>        properties:
> @@ -104,6 +117,8 @@ allOf:
>            oneOf:
>              - $ref: /schemas/phy/amlogic,g12a-mipi-dphy-analog.yaml
>              - $ref: /schemas/phy/amlogic,meson-axg-mipi-pcie-analog.yaml
> +      patternProperties:
> +        "^hdmi-phy@[0-9a-f]+$": false

[Severity: Low]
Should these two blocks also set "#address-cells": false and
"#size-cells": false?

None of the remaining allowed children on the AO or AXG variants have a
reg property, so a DTS specifying #address-cells and #size-cells on those
nodes triggers a dtc warning (check_avoid_unnecessary_addr_size()).
Forbidding both properties here would keep the schema from accepting
invalid nodes.

[ ... ]

> @@ -155,6 +172,12 @@ examples:
>                  clocks =3D <&clk_vpu>, <&clk_vapb>;
>                  clock-names =3D "vpu", "vapb";
>              };
> +
> +            hdmi-phy@3a0 {
> +                compatible =3D "amlogic,meson-g12a-hdmi-tx-phy";
> +                reg =3D <0x3a0 0x1c>;
> +                #phy-cells =3D <0>;
> +            };
>          };
>      };

[Severity: Low]
Should this example node use compatible =3D "amlogic,meson-gxbb-hdmi-tx-phy"
and reg =3D <0x3a0 0x10> instead?

The enclosing system-controller example models a GXBB SoC (using
amlogic,gxbb-clkc and amlogic,meson-gxbb-pwrc), where the HDMI PHY
register block spans 0x10 bytes rather than G12A's 0x1c.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-meson-drm-=
create-hdmitx-phy-v7-0-69cab331c28c@aliel.fr?part=3D3
