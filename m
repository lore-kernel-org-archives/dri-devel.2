Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AA71606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 06:26:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LPZAHyED
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 692B110E18B;
	Fri,  4 Dec 2026 06:26:22 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AF96910E18B
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 06:26:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7E82443442;
 Fri,  4 Dec 2026 06:26:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 207A91F000CE;
 Fri,  4 Dec 2026 06:26:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796365575;
 bh=0EI/4p1gYcWrJh+6UmSWWisRcn6q0Z3D3rG9KGUJfus=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=LPZAHyED8X+vzTsN6CLrnqr0Vv9ea314acyyACRqo+fhXr+5tRt64eHQv8JF96IwN
 OQ4BXFEqF0HRIqz8eXBR8+3S5UsdQXy+kd1yQ078fEMDIP48O4S7ERk6+68Pyfjb0c
 GzwqLb0gzySltG2sAONna3a+lviGLmqeDP44qLQSZxEsjEe0PRsfAbRtAqyOt7Hg05
 NFqpFLAiFY7x+nWxLkw9Q6wDowl4ihjbz8sXvZBRhty80fwThsZimrASp+WW4RKQ1W
 k607jWnUQ9oshJhuZgcd4zSZK5hySRfZynQzKphTYInqzYTc/pPcNyJbRzrSqTb1lD
 xPcdix+ESmBOQ==
Message-ID: <sashiko-outbox-249210@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 3/4] mfd: aat2870: Convert to use OF bindings
To: "Svyatoslav Ryhel" <clamor95@gmail.com>
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org, mfd@lists.linux.dev,
 dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org,
 lee@kernel.org
In-Reply-To: <20261204060605.20688-4-clamor95@gmail.com>
References: <20261204060605.20688-1-clamor95@gmail.com>
 <20261204060605.20688-4-clamor95@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 06:26:14 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mfd: aat2870: unchecked NULL of_node in aat2870_i2c_probe()
- [Low] mfd: aat2870: unused MFD_CORE select and missing OF Kconfig
  dependency
--

commit 8eae6697bf7acb1c55037a0723f2cae6756c9ef2
Author: Svyatoslav Ryhel <clamor95@gmail.com>

mfd: aat2870: Convert to use OF bindings

This commit converts the AAT2870 MFD core, regulator, and backlight drivers
to use Device Tree bindings and gpiod helpers, removing platform data
support and the MFD cell registration table.

> diff --git a/drivers/mfd/Kconfig b/drivers/mfd/Kconfig
> index c7ff8997beb15..889155282b82f 100644
> --- a/drivers/mfd/Kconfig
> +++ b/drivers/mfd/Kconfig
> @@ -130,7 +130,6 @@ config MFD_AAT2870_CORE
>  	select MFD_CORE
>  	depends on I2C=3Dy
>  	depends on GPIOLIB || COMPILE_TEST
> -	depends on GPIOLIB_LEGACY
>  	help
>  	  If you say yes here you get support for the AAT2870.
>  	  This driver provides common support for accessing the device,

[Severity: Low]
Should MFD_AAT2870_CORE drop select MFD_CORE and add a dependency on OF
(or OF || COMPILE_TEST)?

The driver no longer uses the MFD core API after switching to
devm_of_platform_populate().  Without CONFIG_OF_ADDRESS,
devm_of_platform_populate() compiles to a stub that unconditionally
returns -ENODEV, causing aat2870_i2c_probe() to always fail.

> diff --git a/drivers/mfd/aat2870-core.c b/drivers/mfd/aat2870-core.c
> index 5d43fd1da96e9..f5409dd91efb3 100644
> --- a/drivers/mfd/aat2870-core.c
> +++ b/drivers/mfd/aat2870-core.c

[ ... ]

> @@ -347,60 +307,27 @@ static int aat2870_i2c_probe(struct i2c_client *cli=
ent)

[ ... ]

> +	ret =3D devm_of_platform_populate(&client->dev);
> +	if (ret) {
> +		gpiod_set_value_cansleep(aat2870->en_pin, 0);
> +		return dev_err_probe(&client->dev, ret, "Failed to populate cells\n");
>  	}

[Severity: Medium]
Can this populate the root Device Tree node and leak child devices if
client->dev.of_node is NULL?

Because aat2870_i2c_driver retains .id_table, an I2C client can still bind
without a Device Tree node (for example via sysfs new_device).  When root
is NULL, of_platform_populate() falls back to of_find_node_by_path("/")
and populates top-level DT nodes under &client->dev.

On unbind, of_platform_depopulate() skips cleanup when parent->of_node is
NULL, leaking any devices populated during probe.  Dropping .id_table or
returning an error when client->dev.of_node is NULL would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204060605.2068=
8-1-clamor95@gmail.com?part=3D3
