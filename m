Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 989C1606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 13:40:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PqllUdvs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F0B1210E782;
	Sat,  2 Jan 2027 13:40:52 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 27F8910E782
 for <dri-devel@lists.freedesktop.org>; Sat,  2 Jan 2027 13:40:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 46A4A60F9B;
 Sat,  2 Jan 2027 13:40:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B788B1F000C4;
 Sat,  2 Jan 2027 13:40:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798897246;
 bh=SL3k+yHaFEpJzQmABq43RFblcLttr95mLZ1OOETymoI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=PqllUdvs8xIR0I3ljO/+7dhLAWugLQmkJJfow7qUQomDmu+Ro886u24x+VC6Rw24u
 JIng5tmWFaSjJN4hZRV/IrUfq/BDa+CSRh9ccoT15P2Ox4xLiuDoOzJWYRiU1OM7nP
 YIXyiXcmNLg4RGJ07c2NZ7UnBLFfKpNkjzB0SRY8oyPNqPTywxYh4fa9tL655gpr2M
 2yBdxFJQmZaK8AcwX1KFEWkFjtW6u1puLMrzwEj4/4hmnbY0XGtq4rqobPF86LvfW6
 nQfV2HvEt2L78CoGUB9sPFsxjYheeHTztJL6uBu7iBz0PZK4oIB4Dp7+g2pX/pHhMH
 N023RG3Kla3hQ==
Message-ID: <sashiko-outbox-295477@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] dt-bindings: display: panel: novatek,nt36532:
 Add Xiaomi Pad 6 panel
To: "Illia Novikov" <illania22@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20270102133037.6712-2-illania22@gmail.com>
References: <20270102133037.6712-1-illania22@gmail.com>
 <20270102133037.6712-2-illania22@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 02 Jan 2027 13:40:45 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: nt36532: contradictory dvdd analogue rails and
  topology names
--

commit e4193b9c3b792cea497073d51798238648893a0e
Author: Illia Novikov <illania22@gmail.com>

dt-bindings: display: panel: novatek,nt36532: Add Xiaomi Pad 6 panel

This commit adds the xiaomi,pipa-nt36532 compatible to the Novatek
NT36532 panel binding and defines dvddbuck-supply and dvddldo-supply as
required supplies for it.

> diff --git a/Documentation/devicetree/bindings/display/panel/novatek,nt36=
532.yaml b/Documentation/devicetree/bindings/display/panel/novatek,nt36532.=
yaml
> index c1ab793dd718d..4e56707e275a9 100644
> --- a/Documentation/devicetree/bindings/display/panel/novatek,nt36532.yaml
> +++ b/Documentation/devicetree/bindings/display/panel/novatek,nt36532.yaml

[ ... ]

> @@ -32,6 +42,12 @@ properties:
>    vddio-supply:
>      description: regulator that supplies the I/O voltage
>=20
> +  dvddbuck-supply:
> +    description: regulator that supplies the 1.3V analogue buck rail
> +
> +  dvddldo-supply:
> +    description: regulator that supplies the 1.3V analogue LDO rail

[Severity: Low]
Are the dvddbuck-supply and dvddldo-supply names and analogue
descriptions consistent with the hardware rails?

In sibling Novatek bindings (novatek,nt35950.yaml and
novatek,nt37705.yaml), dvdd-supply denotes a digital voltage rail, while
analog rails use names like avdd-supply or vci-supply.  Describing these
dvdd-prefixed 1.3V rails as analogue contradicts that convention.

Encoding board regulator topology (buck and ldo) into supply names also
locks board details into permanent devicetree ABI.  Unless the panel
connector literally names those pins, supply names should reflect the
panel pin names with accurate electrical domain descriptions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102133037.6712=
-1-illania22@gmail.com?part=3D1
