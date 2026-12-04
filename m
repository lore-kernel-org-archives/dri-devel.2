Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5106606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 06:20:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WKvQG7hs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 09D301127E7;
	Fri,  4 Dec 2026 06:20:02 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AC7841127E7
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 06:19:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8C9A160141;
 Fri,  4 Dec 2026 06:19:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 038581F000CE;
 Fri,  4 Dec 2026 06:19:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796365194;
 bh=BZ8Q4mXBF/YSiv1ghdwpPm3+KRgRnnrAN+ATw5IGE9A=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=WKvQG7hs4dmlK2qNEczPkndikMq1b8rTTR5e8L3O4ZIK6aANhIBBleN2Hg1/6H4Ky
 qeoUUgmL4WtUNb7zq7NkT7tKFgZj/vH/FlzzhUP4H0Cog3KhxySHFt0nyajyUeWBzI
 gvNb44Pt/UvTl7bbP+jaPIZ10DJzXx+aHrCHvbfYEWFzIEJDv3Xr8nlIBQRk92HkUF
 mbFBsvS3HIQ4xn4bo2BvFJ0/0jybsNeKM0yQpag/L9ygQpAd+6hQuhDQNzg5xEHKxY
 qUugsdiUgTEpqOg2snwjjEr4APGV4twvQbj4/C6eLLXH37g08vhHE0EET6BzsdFF0B
 tHfh1Q7x/vy8A==
Message-ID: <sashiko-outbox-249205@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 4/4] mfd: aat2870: Add support for VIN and IN-LDO
 power supplies
To: "Svyatoslav Ryhel" <clamor95@gmail.com>
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org, mfd@lists.linux.dev,
 dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org,
 lee@kernel.org
In-Reply-To: <20261204060605.20688-5-clamor95@gmail.com>
References: <20261204060605.20688-1-clamor95@gmail.com>
 <20261204060605.20688-5-clamor95@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 06:19:53 +0000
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
- [Low] mfd: aat2870: combines MFD and regulator supply changes in one
  commit
--

commit 2458ac83db273f6f53662923eee50f2fd8a3f3f6
Author: Svyatoslav Ryhel <clamor95@gmail.com>

mfd: aat2870: Add support for VIN and IN-LDO power supplies

This commit enables the vin supply in the AAT2870 MFD core driver and
wires up the in-ldo supply for the AAT2870 LDO regulators.

> diff --git a/drivers/mfd/aat2870-core.c b/drivers/mfd/aat2870-core.c
> index f5409dd91efb3..9017960ee73b1 100644
> --- a/drivers/mfd/aat2870-core.c
> +++ b/drivers/mfd/aat2870-core.c

[ ... ]

> @@ -307,6 +308,10 @@ static int aat2870_i2c_probe(struct i2c_client *clie=
nt)
> =20
>  	aat2870->reg_cache =3D aat2870_regs;
> =20
> +	ret =3D devm_regulator_get_enable(&client->dev, "vin");
> +	if (ret)
> +		return dev_err_probe(&client->dev, ret, "Failed to enable regulator\n"=
);
> +
>  	aat2870->en_pin =3D devm_gpiod_get_optional(&client->dev, "enable",
>  						  GPIOD_OUT_HIGH);
>  	if (IS_ERR(aat2870->en_pin))
> diff --git a/drivers/regulator/aat2870-regulator.c b/drivers/regulator/aa=
t2870-regulator.c
> index c2d67f99498e5..aea9a5526a110 100644
> --- a/drivers/regulator/aat2870-regulator.c
> +++ b/drivers/regulator/aat2870-regulator.c
> @@ -105,6 +105,7 @@ static const unsigned int aat2870_ldo_voltages[] =3D {
>  #define AAT2870_LDO(ids, match, vsel, vmask) {		\
>  	.name =3D #ids,					\
>  	.of_match =3D (match),				\
> +	.supply_name =3D "in-ldo",			\
>  	.id =3D AAT2870_ID_##ids,				\
>  	.n_voltages =3D ARRAY_SIZE(aat2870_ldo_voltages),	\
>  	.volt_table =3D aat2870_ldo_voltages,		\

[Severity: Low]
As reported by Lee Jones on v7 [1], should this commit be split into
separate MFD and regulator patches?

The vin-supply lookup in aat2870_i2c_probe() and the in-ldo .supply_name
entry in AAT2870_LDO have no build or functional dependency on each
other.

Even though the regulator hunk depends on commit "mfd: aat2870: Convert
to use OF bindings", splitting them lets the MFD and regulator
maintainers review and take the changes independently.

[1] https://lore.kernel.org/r/20261126124719.GJ38590@joneslee-macbookpro.ro=
am.internal

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204060605.2068=
8-1-clamor95@gmail.com?part=3D4
