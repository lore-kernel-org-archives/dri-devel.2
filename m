Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62526606A6B7
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 11:33:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AyIqdJnZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C04D589C55;
	Mon, 28 Dec 2026 11:33:44 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BD79589C55
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 11:33:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 976EF410BC;
 Mon, 28 Dec 2026 11:33:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A2851F000DC;
 Mon, 28 Dec 2026 11:33:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798457618;
 bh=+FlQb/oOWchcJ8iVGiOzBEcY/AEVvKXLYp5ar62kkGk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=AyIqdJnZ5tWV+pLqIRrhU2hV/zLVPw60TbgEt+piBUnIyprn+u2Mjmy4t7ZyIwxEo
 +pestFRTRov4heeIbfS2UyMrG8LVU/o3hvDQvCJ3V33pBXmIy+M3bnxXAd3PHyhY0V
 eZMmZt8jMqgYp9cfF8MRiNMOFwFPeLCyEFYub63X0MSj1bdAd6gvJ9ck02CmQVzx0o
 noB2I4Uvh1CJlPxbDI2KP/1F5oOyNUs60tGURRDtYzPs42D1KziFENVZNubA9tVRmc
 dRefdaoZID9T1lI/fSTafjTfUFi1vRARuPMCFelFnXsmnZ8ocTjGZ3BHGVV0DPf4/X
 NPqf+Rrn8WDYg==
Message-ID: <sashiko-outbox-290310@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 03/11] dt-bindings: display: bridge: tc358762: Add
 some missing properties
To: "Andreas Kemnade" <andreas@kemnade.info>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261228-b2-panel-via-bridge-v2-3-d33db8c0c0b5@kemnade.info>
References: <20261228-b2-panel-via-bridge-v2-0-d33db8c0c0b5@kemnade.info>
 <20261228-b2-panel-via-bridge-v2-3-d33db8c0c0b5@kemnade.info>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 11:33:37 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dt-bindings: display: tc358762: non-standard dsi-lanes
  instead of data-lanes
- [Medium] dt-bindings: display: tc358762: raw register
  toshiba,lptxtimecnt in DT ABI
- [Low] dt-bindings: display: tc358762: clocks ordering, description,
  2-lane rule
--

commit c9df46daf2d9a79e0a335c4dfc7b1e1807b80efe
Author: Andreas Kemnade <andreas@kemnade.info>

dt-bindings: display: bridge: tc358762: Add some missing properties

This patch adds spi, dsi-lanes, toshiba,lptxtimecnt, and clocks
properties to the Toshiba TC358762 MIPI DSI to MIPI DPI bridge binding.

> diff --git a/Documentation/devicetree/bindings/display/bridge/toshiba,tc3=
58762.yaml b/Documentation/devicetree/bindings/display/bridge/toshiba,tc358=
762.yaml
> index 6c1de0b217228..56a54aca00f42 100644
> --- a/Documentation/devicetree/bindings/display/bridge/toshiba,tc358762.y=
aml
> +++ b/Documentation/devicetree/bindings/display/bridge/toshiba,tc358762.y=
aml
> @@ -44,6 +44,22 @@ properties:
>      required:
>        - port@1
> =20
> +  spi:
> +    $ref: /schemas/spi/spi-controller.yaml#
> +    unevaluatedProperties: false
> +
> +  dsi-lanes:
> +    $ref: /schemas/types.yaml#/definitions/uint32
> +    enum: [1, 2]

[Severity: Medium]
Should this use the standard data-lanes property from
/schemas/media/video-interfaces.yaml# under ports/port@0/endpoint instead
of adding a non-standard, unprefixed top-level dsi-lanes property?

Sibling Toshiba DSI bridge bindings (toshiba,tc358767.yaml and
toshiba,tc358775.yaml) use data-lanes on the input endpoint, which DRM
drivers parse with drm_of_get_data_lanes_count().  Keeping data-lanes
optional preserves compatibility with existing devicetrees.

As written, dsi-lanes also lacks a description and a default value (the
driver defaults to 1 lane when omitted).

> +
> +  toshiba,lptxtimecnt:
> +    $ref: /schemas/types.yaml#/definitions/uint32
> +    description:
> +      Register value for LPTXTIMECNT

[Severity: Medium]
Does toshiba,lptxtimecnt belong in the devicetree binding at all, given
that it exposes an unconstrained raw register value without units, bounds,
or a default?

Sibling Toshiba MIPI bridge drivers show that LPTXTIMECNT is the standard
MIPI D-PHY T_LPX (> 50 ns) counter derived from the DSI HS byte clock
(see tc358768_bridge_pre_enable() in drivers/gpu/drm/bridge/tc358768.c
and tc358746_apply_dphy_config() in drivers/media/i2c/tc358746.c).

tc358762_enable() currently hardcodes PPI_LPTXTIMECNT to LPX_PERIOD (3),
which only matches a single DSI clock rate.  Instead of locking a raw
register dump into the DT ABI, the driver can compute PPI_LPTXTIMECNT
from the DSI HS byte clock and D-PHY timings.

> +
> +  clocks:
> +    maxItems: 1

[Severity: Low]
Should clocks be placed right after reg to follow the canonical DT
binding property order (compatible, reg, clocks, ...)?

It would also help to add a description noting that this is the external
reference clock input.  Since 2-lane mode requires the external clock,
an allOf conditional requiring clocks when two lanes are configured
would enforce that constraint in the schema.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-b2-panel-v=
ia-bridge-v2-0-d33db8c0c0b5@kemnade.info?part=3D3
