Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0660C606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:59:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BgBTAY+9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 51A9710FFF6;
	Tue, 15 Dec 2026 14:59:49 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BEFC910FFF1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 14:59:42 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4CF00413A1;
 Tue, 15 Dec 2026 14:59:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 037B31F00936;
 Tue, 15 Dec 2026 14:59:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797346782;
 bh=akQESVYKwPGN7S9XB+YQBUQgfOeYnRZBZIIsTFl4mgc=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=BgBTAY+9sWs+hVwUVkYdd0WqmQU/W84zIvsDfE87v/zeHGS1UYG6U5+Njs3EzXg3F
 N5nvpfVyFEK/UnlKqZdbiH44a/SHFaFQWG6VTnHDfgyFKCOQ7EpObnn/Mm1TALQibG
 L6Xr+oF3d8h91iRAF4fkenCLxC//5hJX+VHIo7/UHYR729T3D/BOBCfYpzoklZH7/O
 8nplD6Rx4nxYQfzYRisRyFyng3n7d1yxTG68yJ6xbo+k+qs0m7SKK2Khnas15V1BC9
 MChkVFRr7bYKHDs/gn4iN34tFzSZtuHcqHvZX6E7EjW1wHQP7WHHqUHQGmQ1o+qVnN
 vp9mRu8NaN09g==
Date: Tue, 15 Dec 2026 14:59:38 +0000
From: Lee Jones <lee@kernel.org>
To: Svyatoslav Ryhel <clamor95@gmail.com>
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org,
 mfd@lists.linux.dev, dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v8 3/4] mfd: aat2870: Convert to use OF bindings
Message-ID: <20261215145938.GC4353@kernel.org>
References: <20261204060605.20688-1-clamor95@gmail.com>
 <20261204060605.20688-4-clamor95@gmail.com>
 <sashiko-outbox-249210@kernel.org>
 <CAPVz0n38607froq2HMBi_A8zzbyeviU4dbAp8eKy7szX_Fhahg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAPVz0n38607froq2HMBi_A8zzbyeviU4dbAp8eKy7szX_Fhahg@mail.gmail.com>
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 05 Dec 2026, Svyatoslav Ryhel wrote:

> пт, 4 груд. 2026 р. о 08:26 <sashiko-bot@kernel.org> пише:
> >
> > Thank you for your contribution! Sashiko AI review found 2 potential
> > issues to consider:
> > - [Medium] mfd: aat2870: unchecked NULL of_node in aat2870_i2c_probe()
> > - [Low] mfd: aat2870: unused MFD_CORE select and missing OF Kconfig
> >   dependency
> > --
> >
> > commit 8eae6697bf7acb1c55037a0723f2cae6756c9ef2
> > Author: Svyatoslav Ryhel <clamor95@gmail.com>
> >
> > mfd: aat2870: Convert to use OF bindings
> >
> > This commit converts the AAT2870 MFD core, regulator, and backlight drivers
> > to use Device Tree bindings and gpiod helpers, removing platform data
> > support and the MFD cell registration table.
> >
> > > diff --git a/drivers/mfd/Kconfig b/drivers/mfd/Kconfig
> > > index c7ff8997beb15..889155282b82f 100644
> > > --- a/drivers/mfd/Kconfig
> > > +++ b/drivers/mfd/Kconfig
> > > @@ -130,7 +130,6 @@ config MFD_AAT2870_CORE
> > >       select MFD_CORE
> > >       depends on I2C=y
> > >       depends on GPIOLIB || COMPILE_TEST
> > > -     depends on GPIOLIB_LEGACY
> > >       help
> > >         If you say yes here you get support for the AAT2870.
> > >         This driver provides common support for accessing the device,
> >
> > [Severity: Low]
> > Should MFD_AAT2870_CORE drop select MFD_CORE and add a dependency on OF
> > (or OF || COMPILE_TEST)?
> >
> > The driver no longer uses the MFD core API after switching to
> > devm_of_platform_populate().  Without CONFIG_OF_ADDRESS,
> > devm_of_platform_populate() compiles to a stub that unconditionally
> > returns -ENODEV, causing aat2870_i2c_probe() to always fail.
> >
> > > diff --git a/drivers/mfd/aat2870-core.c b/drivers/mfd/aat2870-core.c
> > > index 5d43fd1da96e9..f5409dd91efb3 100644
> > > --- a/drivers/mfd/aat2870-core.c
> > > +++ b/drivers/mfd/aat2870-core.c
> >
> > [ ... ]
> >
> > > @@ -347,60 +307,27 @@ static int aat2870_i2c_probe(struct i2c_client *client)
> >
> > [ ... ]
> >
> > > +     ret = devm_of_platform_populate(&client->dev);
> > > +     if (ret) {
> > > +             gpiod_set_value_cansleep(aat2870->en_pin, 0);
> > > +             return dev_err_probe(&client->dev, ret, "Failed to populate cells\n");
> > >       }
> >
> > [Severity: Medium]
> > Can this populate the root Device Tree node and leak child devices if
> > client->dev.of_node is NULL?
> >
> > Because aat2870_i2c_driver retains .id_table, an I2C client can still bind
> > without a Device Tree node (for example via sysfs new_device).  When root
> > is NULL, of_platform_populate() falls back to of_find_node_by_path("/")
> > and populates top-level DT nodes under &client->dev.
> >
> > On unbind, of_platform_depopulate() skips cleanup when parent->of_node is
> > NULL, leaking any devices populated during probe.  Dropping .id_table or
> > returning an error when client->dev.of_node is NULL would prevent this.
> >
> 
> Should I drop .id_table? Since this driver was set for removal due to
> lack of in-kernel users I see no benefit in keeping .id_table. The new
> device using this driver (LG Optimus 2X P990) I am going to upstream
> relies on device tree.

No complaints from me.

-- 
Lee Jones
