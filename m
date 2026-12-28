Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4697606A684
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 11:38:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d+q/G58t
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4568E10EDF8;
	Mon, 28 Dec 2026 11:38:33 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 78F2810EDF8
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 11:38:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EC75E6120D;
 Mon, 28 Dec 2026 11:38:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 734221F000D9;
 Mon, 28 Dec 2026 11:38:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798457906;
 bh=bXW3eL49rr2dluz7RmzxhWMySeKla7qQ8JMbPqgTAOs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=d+q/G58tcA/9KwY0XnbzTNKsqN8u/cLgRSqf3U8VQhIWl039UngnDW4WBifhjHe/S
 gxw67XAb2i8EbrBvNZ1crkVktqB9YNjDmWFFyhM9ZvjjgYqBCdo4BXd3aP53r93Mhc
 4A/Ed329+aYrEwFQnZIKUsw68u4ILTrrdIXPV1h7KHqwyYagQCHhwu/7qp/gE/REYe
 veFt/2LJ+xGoEXMWS8nf1OsE5vhS+zE5SA74uDgpGtke1SmJtJAQzRRXcBJ6F5xJEl
 Sy3bt6fHLnSBfDWYUuJvJ5ePjzLIj8or61MzA0RqyhZnrZdzxC6ot9lf9R2ktq8ZnP
 AmOBE29+m9vxQ==
Message-ID: <sashiko-outbox-290317@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 10/11] ARM: dts: ti/omap: embt2: add eeprom
To: "Andreas Kemnade" <andreas@kemnade.info>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261228-b2-panel-via-bridge-v2-10-d33db8c0c0b5@kemnade.info>
References: <20261228-b2-panel-via-bridge-v2-0-d33db8c0c0b5@kemnade.info>
 <20261228-b2-panel-via-bridge-v2-10-d33db8c0c0b5@kemnade.info>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 11:38:26 +0000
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
- [Medium] ARM: dts: omap4-epson-embt2ws: serial-number@204 unit-address
  mismatches reg
- [Low] ARM: dts: omap4-epson-embt2ws: unnecessary addr/size-cells on
  eeprom@50
--

commit 60c68679db9b2a514f94da84902d5ef5762f1d3d
Author: Andreas Kemnade <andreas@kemnade.info>

ARM: dts: ti/omap: embt2: add eeprom

This commit adds an atmel,24c08 eeprom node on i2c2 with a fixed nvmem
layout for the left/right panel configs and serial number on the Epson
Moverio BT-200.

> diff --git a/arch/arm/boot/dts/ti/omap/omap4-epson-embt2ws.dts b/arch/arm=
/boot/dts/ti/omap/omap4-epson-embt2ws.dts
> index d51913620f06b..8137792dfdf41 100644
> --- a/arch/arm/boot/dts/ti/omap/omap4-epson-embt2ws.dts
> +++ b/arch/arm/boot/dts/ti/omap/omap4-epson-embt2ws.dts

[ ... ]

> @@ -350,6 +349,39 @@ gpio_head: gpio@20 {
>  	 * and <&gpio_head 5> low
>  	 */
> =20
> +	eeprom@50 {
> +		/*
> +		 * According to vendor sources, it seems to be a br24t08,
> +		 * but according to address usage there is something more
> +		 * or bigger, so there is some incertainity here, just
> +		 * stick to the nearest defined compatible.
> +		 */
> +		compatible =3D "atmel,24c08";
> +		reg =3D <0x50>;
> +		#address-cells =3D <1>;
> +		#size-cells =3D <1>;
> +		read-only;
> +
> +		nvmem-layout {
> +			compatible =3D "fixed-layout";
> +			#address-cells =3D <1>;
> +			#size-cells =3D <1>;

[Severity: Low]
Are #address-cells and #size-cells needed on eeprom@50?  All cells live
under nvmem-layout, which defines its own #address-cells and #size-cells,
and nvmem-layout itself has neither reg nor ranges.  This triggers the dtc
avoid_unnecessary_addr_size warning under W=3D1 and dtbs_check.

[ ... ]

> +			serial-number@204 {
> +				reg =3D <0x203 0xb>;
> +			};

[Severity: Medium]
Should the unit-address @204 match the reg base address 0x203 here?

nvmem_add_cells_from_dt() takes the offset directly from reg, so if the
serial number starts at 0x204 this reads shifted data by one byte;
otherwise the node should be named serial-number@203 to satisfy the
devicetree unit-address rule.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-b2-panel-v=
ia-bridge-v2-0-d33db8c0c0b5@kemnade.info?part=3D10
