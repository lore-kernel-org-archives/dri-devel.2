Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC8B5606A685
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 19:59:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aF+mPsXO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 422C810E1F1;
	Wed, 30 Dec 2026 19:59:42 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 245BB10E1F1
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 19:59:35 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D07E54399F;
 Wed, 30 Dec 2026 19:59:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 796441F000DA;
 Wed, 30 Dec 2026 19:59:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798660774;
 bh=iq5J/m+P9Eo8a+k/qoTBqM6GolplQwlZNbH1R+DMHaU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=aF+mPsXO6wu1EmPSqcKz88fa5eRZCGWO/+dY8W98/BqZEWMmw0KwYCOcFx8f6Pzx6
 bSZ/Ab1BiA2uclZpq4Q/sP1PafUd3szCEIWtJfnXQFfqBSY1qbeFc9vT/1qVaP/5nJ
 iq1ALN46hYXTVo5+6utTdFI25n+Ny8hpdeFwgKwkH9cKhswTN7KsqQfkyz39EpXYWc
 m0fhhcGY2G0WgyQ+e4klFNTPJ5NhXAoQ+oPGuj+mgfR5Uyv6PLvMkD3R+oInpOOhfW
 +yVBti4IvaEs3D2+OSTZvNEIJjZJkMh6Jh0ujYIn9hi/eIp2V+LKEJwZ/TEqI7F5IJ
 2x6r+Eq253kdA==
Message-ID: <sashiko-outbox-293261@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/4] dt-bindings: display: panel: Add Samsung S6E3FA3
 and S6E3FA5
To: "Vladlen Grachev" <webholt@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261230-op3t-panel-v1-1-86800fa5ea80@gmail.com>
References: <20261230-op3t-panel-v1-0-86800fa5ea80@gmail.com>
 <20261230-op3t-panel-v1-1-86800fa5ea80@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 19:59:34 +0000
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
- [Medium] dt-bindings: display: panel: avoid bare DDIC compatibles for
  OnePlus panels
- [Low] dt-bindings: display: panel: port should not be required in
  samsung,s6e3fa5
- [Low] dt-bindings: display: panel: vddio/vdda supply roles mismatch
  example rails
--

commit b1646bf3fe8141ba04635572d28a3ad5c5ebfba0
Author: Vladlen Grachev <webholt@gmail.com>

dt-bindings: display: panel: Add Samsung S6E3FA3 and S6E3FA5

This commit adds a devicetree binding schema for the 1080x1920 AMOLED
command mode DSI panels with Samsung S6E3FA3 and S6E3FA5 controllers
used in the OnePlus 3, 3T, and 5.

> diff --git a/Documentation/devicetree/bindings/display/panel/samsung,s6e3=
fa5.yaml b/Documentation/devicetree/bindings/display/panel/samsung,s6e3fa5.=
yaml
> new file mode 100644
> index 0000000000000..fa0fc77205ef4
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/display/panel/samsung,s6e3fa5.yaml
> @@ -0,0 +1,72 @@

[ ... ]

> +description:
> +  1080x1920 AMOLED command mode DSI panels driven by the Samsung S6E3FA3
> +  or S6E3FA5 display driver IC, as used in the OnePlus 3, OnePlus 3T and
> +  OnePlus 5.
> +
> +allOf:
> +  - $ref: panel-common.yaml#
> +
> +properties:
> +  compatible:
> +    enum:
> +      - samsung,s6e3fa3
> +      - samsung,s6e3fa5

[Severity: Medium]
Should these compatibles include a board- or panel-specific identifier
instead of bare DDIC names?

A Samsung DDIC cannot auto-detect the attached glass.  Another device
using S6E3FA3 or S6E3FA5 with a different panel would conflict with these
compatibles and force deprecation, as in a16d739987d0 ("dt-bindings:
display: panel: s6e3ha8: Adjust to reflect the DDIC and panel used").

When the panel model number is unknown, existing bindings use a
board-scoped compatible (such as motorola,mot-panel), and the oneplus
vendor prefix is already registered in vendor-prefixes.yaml.

[ ... ]

> +  vddio-supply:
> +    description: I/O supply
> +
> +  vdda-supply:
> +    description: Analog supply
> +
> +required:
> +  - compatible
> +  - reg
> +  - vddio-supply
> +  - vdda-supply
> +  - enable-gpios
> +  - reset-gpios
> +  - port

[Severity: Low]
Should port be dropped from required?

Commit 2f50e0a0f9d3 ("dt-bindings: display: panel: Make DSI panels port
optional") removed port from required across DSI panel schemas because
requiring an OF graph port prevents reusing the binding on DSI hosts that
do not use OF graph (such as Exynos or Allwinner).

panel-common.yaml already defines port as optional, so dropping it from
required still allows DTS files and the example to include a port node.

[ ... ]

> +        panel@0 {
> +            compatible =3D "samsung,s6e3fa5";
> +            reg =3D <0>;
> +
> +            vddio-supply =3D <&vreg_l18a_3p3>;
> +            vdda-supply =3D <&vreg_s5a_2p15>;

[Severity: Low]
Are the vddio-supply and vdda-supply roles swapped or misidentified here?

The schema describes vddio-supply as the I/O supply and vdda-supply as the
analog supply, but the example wires vddio-supply to a 3.3 V LDO
(vreg_l18a_3p3) and vdda-supply to a 2.15 V buck (vreg_s5a_2p15), which is
the PM8994 1.8 V LDO pre-regulator on sibling MSM8996 boards.

Other Samsung AMOLED bindings use vddio-supply for the 1.8 V I/O rail and
vci-supply (or vdd3p3-supply) for the 2.8-3.3 V analog supply.  Verifying
the supply names against the hardware rails avoids locking mismatched
names into the DT ABI.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-op3t-panel=
-v1-0-86800fa5ea80@gmail.com?part=3D1
