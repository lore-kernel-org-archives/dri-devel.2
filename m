Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ED3B606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 20:19:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XPVAnTZc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D6D1510E755;
	Mon, 21 Dec 2026 20:19:20 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C843310E755
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 20:19:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 95C9D44698;
 Mon, 21 Dec 2026 20:19:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A97A1F000D9;
 Mon, 21 Dec 2026 20:19:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797884354;
 bh=iNFyPeFTFfltdmK1bNNVeaqt/q7eft+cnMTD2aqB/+M=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=XPVAnTZcDeXTE3oOAEsLHcZC+RG/ryCCxh4OA+h7bvwtzdFlWA83ndwIWZU3Wn5Wc
 HAfH7pZteYpT0SiRN4H0e/RFN50Z26k5doQksm9+8XPTaXqoUTpfLFR/TgvI5nmbO6
 /rcN3uf5DftrqWrCkInzXXoAdhtXChM70lbSvKl7g5mqz6mEKMYImuJo70u3qHEIyj
 qrXcu6YCM6aS0/iUo5hWGNQj5Ln28eh4/oo+LSvdfY2774ZzFjtCftB0XwJx0Hk9Jr
 MjEWMjFRxZqAfLvmorhdDxs++9dTUj0Z0dZRIZ7s1TWYfWSLZqfdAvC7Jeg6CQXxUn
 nWI4IyqjGrk9g==
Message-ID: <sashiko-outbox-283220@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/4] dt-bindings: display: panel: Document LG
 LH500WX1-SD03 properly
To: "Alexandre Hamamdjian" <azkali.limited@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222-lg-lh500wx1-panel-v2-1-6d3c57df97a5@gmail.com>
References: <20261222-lg-lh500wx1-panel-v2-0-6d3c57df97a5@gmail.com>
 <20261222-lg-lh500wx1-panel-v2-1-6d3c57df97a5@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 20:19:13 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: display: panel: incompatible power-supply change
  breaks DT ABI
- [Low] dt-bindings: display: panel: missing reg in required for
  lg,lh500wx1-sd03
--

commit 50afcc9c4fbfb081574d7db63ee02a0fb462b65c
Author: Alexandre Hamamdjian <azkali.limited@gmail.com>

dt-bindings: display: panel: Document LG LH500WX1-SD03 properly

This commit moves the lg,lh500wx1-sd03 compatible out of
panel-simple-dsi.yaml into a dedicated schema with vdd-supply,
vcc-supply, and reset-gpios properties.

> diff --git a/Documentation/devicetree/bindings/display/panel/lg,lh500wx1-=
sd03.yaml b/Documentation/devicetree/bindings/display/panel/lg,lh500wx1-sd0=
3.yaml
> new file mode 100644
> index 0000000000000..ab56fbab63665
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/display/panel/lg,lh500wx1-sd03.ya=
ml
> @@ -0,0 +1,66 @@

[ ... ]

> +properties:
> +  compatible:
> +    items:
> +      - const: lg,lh500wx1-sd03
> +
> +  reg:
> +    maxItems: 1
> +
> +  vdd-supply:
> +    description: 2.8 V analog supply
> +
> +  vcc-supply:
> +    description: 1.8 V logic supply

[ ... ]

> +required:
> +  - compatible
> +  - vdd-supply
> +  - vcc-supply

[Severity: Low]
Should reg be listed under required, right after compatible?

panel-simple-dsi.yaml previously required reg for lg,lh500wx1-sd03, and
mipi_dsi_host_register() skips MIPI DSI child nodes that lack a reg
property.  Omitting it lets dtbs_check accept an unprobeable panel node.

> +
> +additionalProperties: false

[Severity: Medium]
Does replacing power-supply with required vdd-supply and vcc-supply on the
existing lg,lh500wx1-sd03 compatible break DT ABI backwards compatibility?

Existing tegra114-roth.dtb files pass power-supply =3D <&vdd_lcd> instead.
With commit "drm/panel: Add LG LH500WX1-SD03 panel driver" only requesting
vdd and vcc, an older DTB leaves vdd_lcd with no consumers, so
regulator_late_cleanup() disables the 1.8 V logic supply after boot.

Either backwards compatibility should be preserved (for example by allowing
power-supply as a fallback or using a new compatible), or the commit message
should justify breaking existing DTBs per
Documentation/devicetree/bindings/ABI.rst.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-lg-lh500wx=
1-panel-v2-0-6d3c57df97a5@gmail.com?part=3D1
