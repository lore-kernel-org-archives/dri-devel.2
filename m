Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 039E7606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 05:55:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hO9LlcKO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5443410E096;
	Tue, 22 Dec 2026 05:54:57 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E60B510E096
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 05:54:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 19FBA60ABF;
 Tue, 22 Dec 2026 05:54:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FC311F000D9;
 Tue, 22 Dec 2026 05:54:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797918889;
 bh=29ZJOVdB+SIM88GkOOo63Y+vLqPWj4WaldbDpGXgsJs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=hO9LlcKOg4N/+c+eIQt/MZ0YEr5rSoqZnKNX7Gsp2waJ2zvOtMS7eEYk9fsYjBtg4
 Kfrvnp8gW5e7HUDu26Rfj61c5IC2DSOzSbnaL+ftE531wKyS53Y7B0kJvp2znG7cxc
 eG2VAWDw1vLwMPhYECc+6jYRtzMFjML8U+1XRXHcYWDdrNJo6umJG89kTj6AgeijTo
 uwd1YNb28JFufLm3I5qreMooljahhKMOHwLylrMRrv3q1c1QeWYajHiVypVKIDhEVI
 sg/iD0BnY2XaRsC9OH+uZbK0tp/RJCcpWslAgqWd8SFiZokTvmHLYim2JKR/9CdBvY
 y/mFM5Y4+DD5A==
Message-ID: <sashiko-outbox-283822@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 1/2] dt-bindings: display: Add ITE IT61620 MIPI DSI
 to HDMI bridge
To: "Pet Weng" <pet.weng@ite.com.tw>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222-it61620-0714-v11-1-99bf1cb8d366@ite.com.tw>
References: <20261222-it61620-0714-v11-0-99bf1cb8d366@ite.com.tw>
 <20261222-it61620-0714-v11-1-99bf1cb8d366@ite.com.tw>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 05:54:49 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dt-bindings: display: raw register dump blobs in
  ite,hdmi-afe-* properties
- [Low] dt-bindings: display: uint32-array bytes and count text in
  ite,hdmi-afe-*
- [Low] dt-bindings: display: #sound-dai-cells ordered after vendor
  properties
--

commit 9c5852cdc3d38abdbe9d895e8d7e2c0a1fd74d60
Author: Pet Weng <pet.weng@ite.com.tw>

dt-bindings: display: Add ITE IT61620 MIPI DSI to HDMI bridge

This commit adds a Devicetree binding schema for the ITE IT61620 MIPI DSI
to HDMI bridge.

> diff --git a/Documentation/devicetree/bindings/display/bridge/ite,it61620=
.yaml b/Documentation/devicetree/bindings/display/bridge/ite,it61620.yaml
> new file mode 100644
> index 0000000000000..49233fb085af3
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/display/bridge/ite,it61620.yaml

[ ... ]

> +  ite,hdmi-afe-mid:
> +    description: |
> +      HDMI TX AFE programming bytes when TMDS clock is above 150 MHz.
> +      Twenty-four values written in order to registers 0x280-0x297.
> +      Boards may need a different AFE profile for layout, connector,
> +      or cable. If omitted, the built-in mid-rate profile is used.
> +    $ref: /schemas/types.yaml#/definitions/uint32-array
> +    minItems: 24
> +    maxItems: 24
> +    items:
> +      minimum: 0
> +      maximum: 255
> +
> +  ite,hdmi-afe-low:
> +    description: |
> +      HDMI TX AFE programming bytes when TMDS clock is up to 150 MHz.
> +      Twenty-four values written in order to registers 0x280-0x297.
> +      Boards may need a different AFE profile for layout, connector,
> +      or cable. If omitted, the built-in low-rate profile is used.
> +    $ref: /schemas/types.yaml#/definitions/uint32-array
> +    minItems: 24
> +    maxItems: 24
> +    items:
> +      minimum: 0
> +      maximum: 255

[Severity: Medium]
Should ite,hdmi-afe-mid and ite,hdmi-afe-low describe physical electrical
parameters instead of raw register dumps?

Exposing 24 raw bytes for registers 0x280-0x297 and a 150 MHz threshold
locks an opaque internal register layout into the Devicetree ABI.  Any 24
values from 0 to 255 pass validation, risking clobbering reserved or
unrelated control bits and preventing future driver AFE sequence updates.

Describing board-level electrical characteristics such as voltage swing,
termination impedance, or pre-emphasis would avoid embedding register dumps
in DT.

[Severity: Low]
If byte arrays are kept for ite,hdmi-afe-mid and ite,hdmi-afe-low, should
they use /schemas/types.yaml#/definitions/uint8-array instead of
uint32-array?  uint32-array stores 24 bytes in 96 bytes of DTB cells, and
minimum: 0 is redundant on an unsigned array.

Also, the "Twenty-four values" text in both descriptions restates the
minItems and maxItems schema constraints.

> +
> +  "#sound-dai-cells":
> +    const: 0

[Severity: Low]
Should "#sound-dai-cells" be placed before the vendor-specific
ite,hdmi-afe-* properties?  dts-coding-style.rst orders standard properties
without vendor prefixes before vendor properties, matching the examples node
below.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-it61620-07=
14-v11-0-99bf1cb8d366@ite.com.tw?part=3D1
