Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10DCF606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 06:15:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dNJizLVQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 783B51127A7;
	Fri,  4 Dec 2026 06:14:59 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3BFA31127E7
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 06:14:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id EDE0A43739;
 Fri,  4 Dec 2026 06:14:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7105A1F000CE;
 Fri,  4 Dec 2026 06:14:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796364892;
 bh=pe7Kx5QSKoiGTW1qhyLEGXPxrXM4Lh0tJqHHI5SmUYE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=dNJizLVQoR5Hn+EnQxctdl7U0bROIeA4DSAPU4anMfhR6u8H9oHGc45a1bS8rmwOU
 DdGeFFTT6q39QlDn9AuRShtLEVem3hH2pB8xyS7IH1PbRJwNKN0EocyvPunkAsVWz5
 efRuVW1iinp5PmIIe/ATi0gBEylSoBcphPAddH0Xfx3K0X7DrtRFobo6YJakxSsIpL
 QKQrM9tubr/qEqXnJMZcqa+i7TxNwz2wDFM0J11gO6uXl/VkiCyIbOtmBLLQ5xuth6
 t8tCqQS/Z/bVgOtFe5Sdt8YU7qXTd1AjL7gBoQMt3GtShnCpQKq27JEZAA75lnI4J6
 2Cwpg8cZjxU5Q==
Message-ID: <sashiko-outbox-249199@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 1/4] dt-bindings: leds: Document Skyworks AAT2870
To: "Svyatoslav Ryhel" <clamor95@gmail.com>
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org, mfd@lists.linux.dev,
 dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org,
 lee@kernel.org
In-Reply-To: <20261204060605.20688-2-clamor95@gmail.com>
References: <20261204060605.20688-1-clamor95@gmail.com>
 <20261204060605.20688-2-clamor95@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 06:14:52 +0000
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
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: leds: non-canonical property order in
  skyworks,aat2870 example
--

commit 159c4325297acf20ce4712dd9ff17ec116c71379
Author: Svyatoslav Ryhel <clamor95@gmail.com>

dt-bindings: leds: Document Skyworks AAT2870

This commit adds the Device Tree binding schema for the Skyworks AAT2870
LED backlight driver and multiple LDO lighting management unit.

> diff --git a/Documentation/devicetree/bindings/leds/skyworks,aat2870.yaml=
 b/Documentation/devicetree/bindings/leds/skyworks,aat2870.yaml
> new file mode 100644
> index 0000000000000..3f3f3058af52d
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/leds/skyworks,aat2870.yaml
> @@ -0,0 +1,124 @@

[ ... ]

> +            backlight {
> +                compatible =3D "skyworks,aat2870-backlight";
> +
> +                skyworks,channels =3D /bits/ 8 <0xff>;
> +                led-max-microamp =3D <27900>;
> +            };

[Severity: Low]
Should led-max-microamp be listed before skyworks,channels here?

Standard properties precede vendor-specific ones under
Documentation/devicetree/bindings/dts-coding-style.rst (as in the schema's
properties block above), and placing skyworks,channels first triggers a
property-ordering warning from scripts/dtc/dt-check-style in strict mode.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204060605.2068=
8-1-clamor95@gmail.com?part=3D1
