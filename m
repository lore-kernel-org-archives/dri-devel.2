Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5049A606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 18:44:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZUXBqlCZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8491E10E879;
	Mon, 14 Dec 2026 18:44:48 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D388110E879
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 18:44:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 80B3A40AA7;
 Mon, 14 Dec 2026 18:44:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 336A81F01567;
 Mon, 14 Dec 2026 18:44:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797273881;
 bh=EIiZgdZyR5bomcxCAeFO7G3E074Sk3THCbssnq5HsT8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ZUXBqlCZt0IxawQWZjyVQHKv4frzZ/EX3ybILLixg61gY5esP10AjGoMWC5ABoKqj
 XBUA4GiRLjTgx3JbF3hPRwaV8ewH0T3gUECQdvI3lbN5/01YF0AKfxO2zKQwxauQHY
 Tv1PWcN9RIkWoo7fHeYjRYJQmdLj9QBLbH4UfVFRKqs4R0JmpEZ+rPHti5gb/maLAA
 K4FVAB+a2PZ+UWazc++V942U0BzUUSQGVayKTQ7dpMHHWTc8aBGnOEN6tOS9l/gsG0
 PRWNhCetmcwruHealgfY06t0pdnvDLqhWIA2eribifZ5Qiyoveb3gEv17cIfssEx5H
 h3Yk6LzNhxIwA==
Message-ID: <sashiko-outbox-269283@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: display: bridge: Add Rockchip RK628
 video interface bridge
To: "Gianfranco Mariotti" <gianfranco.mariotti94@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214183334.133780-2-gianfranco.mariotti94@gmail.com>
References: <20261214183334.133780-1-gianfranco.mariotti94@gmail.com>
 <20261214183334.133780-2-gianfranco.mariotti94@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 18:44:40 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: rk628: MIPI DSI0/DSI1 outputs lack DSI host
  child-node schema
- [Low] dt-bindings: rk628: port@1 8-lane GVI conflicts with Channel A
  and port@2
--

commit d91a0197376d85c9279f46ac2ad104d1d3c32aba
Author: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>

dt-bindings: display: bridge: Add Rockchip RK628 video interface bridge

This commit adds the Device Tree binding schema and MAINTAINERS entry for
the Rockchip RK628D/RK628F video interface bridge, describing its power
supplies, clock, interrupt, reset GPIO, and OF graph video ports.

> diff --git a/Documentation/devicetree/bindings/display/bridge/rockchip,rk=
628.yaml b/Documentation/devicetree/bindings/display/bridge/rockchip,rk628.=
yaml
> new file mode 100644
> index 0000000000000..5186a20da7124
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/display/bridge/rockchip,rk628.yaml
> @@ -0,0 +1,253 @@

[ ... ]

> +      port@1:
> +        $ref: /schemas/graph.yaml#/$defs/port-base
> +        unevaluatedProperties: false
> +        description:
> +          Combo TX PHY Channel A output port (TX0..TX4), configurable as
> +          single-link LVDS, dual-link LVDS Channel A, MIPI DSI0, MIPI CS=
I-2 TX,
> +          or GVI.
> +
> +        properties:
> +          endpoint:
> +            $ref: /schemas/media/video-interfaces.yaml#
> +            unevaluatedProperties: false
> +
> +            properties:
> +              data-lanes:
> +                minItems: 1
> +                maxItems: 8
> +                uniqueItems: true
> +                items:
> +                  minimum: 1
> +                  maximum: 8
> +                description:
> +                  Active serial data lanes when operating in MIPI DSI (1=
..4),
> +                  MIPI CSI-2 TX (1..4), or GVI (1..8) mode.
> +
> +      port@2:
> +        $ref: /schemas/graph.yaml#/$defs/port-base
> +        unevaluatedProperties: false
> +        description:
> +          Combo TX PHY Channel B output port (TX5..TX9), configurable as
> +          dual-link LVDS Channel B or MIPI DSI1.

[ ... ]

> +    dependencies:
> +      port@2: [port@1]

[Severity: Low]
Does 8-lane GVI on port@1 conflict with Channel A (TX0..TX4) and port@2?

port@1 is described as the 5 pairs of Channel A, so 5..8 GVI lanes spill
into Channel B (TX5..TX9).  Since dependencies does not forbid port@2 when
port@1 uses more than 4 data lanes, the schema accepts a device tree that
assigns 8 lanes on port@1 and 4 on port@2, double-allocating Channel B.

In addition, video-interfaces.yaml uses 0-based data-lanes indices when no
dedicated clock lane is present, so enforcing minimum: 1 imposes 1-based
numbering on clockless GVI without documenting the mapping to TX0..TX9.

[ ... ]

> +additionalProperties: false

[Severity: Medium]
Can a device tree attach a MIPI DSI panel or downstream DSI bridge when
additionalProperties: false forbids DSI child nodes and subnodes?

mipi_dsi_host_register() enumerates DSI peripherals from child nodes with
reg under host->dev->of_node.  Without referencing dsi-controller.yaml (with
unevaluatedProperties: false) or defining DSI host subnodes, any DT
attaching a DSI panel or bridge fails dtbs_check.

Exposing both DSI0 (port@1) and DSI1 (port@2) on one flat bridge node also
cannot disambiguate which host a panel@0 child or
of_find_mipi_dsi_host_by_node() lookup targets.

Adding dsi-controller.yaml at the root later would also conflict with its
^dsi(@.*)?$ nodename pattern against bridge@50 and bridge@51, so defining
separate DSI host subnodes up front avoids a future DT ABI break.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214183334.1337=
80-1-gianfranco.mariotti94@gmail.com?part=3D1
