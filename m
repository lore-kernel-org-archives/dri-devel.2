Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0713606A32E
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:02:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U60HPgAK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 291641135CA;
	Fri, 18 Dec 2026 11:02:02 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6998C10F147
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:01:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 65D16600B4;
 Fri, 18 Dec 2026 11:01:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48BE01F000D9;
 Fri, 18 Dec 2026 11:01:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797591715;
 bh=994Ws5uDCE3nmY/amIif/KHdFwrJ+pyfXMkdaWqnboE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=U60HPgAK/4KG0oTl4l14EdXMsFBs/aCQCoHmaXbndOQU+FJPTtC/htU+A7sATTlxB
 TWLX9rFxZRo+wSqkhcRq3jF2JPZuF+Gvf85q2SXUdSmpRbb5p/r6Xv+wjYdkBP+gW9
 ZZvSKvq3ZI7CfHGJejgBwG3ijzVVSw6KeQWE3QmJT9fR0WMMpR7IAlyYeFWaBn1n6p
 cEKnt4Pm8pdtriPt/d93ixre5c9Ul0LRFSrRC1JZb6T/hmm8j9vkqZClQsMXiMuPla
 3564efOn7m47165O3hakvduN5V7uotJ8Oz9fcMpErthSkuokZzxIwiaobYpNw5VA5i
 9kxhksO4EpnUA==
Message-ID: <sashiko-outbox-277400@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 2/6] efi: bgrt: add accessors for the boot graphics
To: =?utf-8?b?TcOgeGltIFBlZHJhemEgUGFkaWxsYQ==?= <maximpedraza@gmail.com>,
 "Maarten Lankhorst" <maarten.lankhorst@linux.intel.com>,
 "Maxime Ripard" <mripard@kernel.org>, "Thomas
 Zimmermann" <tzimmermann@suse.de>, "David Airlie" <airlied@gmail.com>, "Simona
 Vetter" <simona@ffwll.ch>, "Ard Biesheuvel" <ardb@kernel.org>, "Jonathan
 Corbet" <corbet@lwn.net>, "Helge Deller" <deller@gmx.de>,
 "Peter Jones" <pjones@redhat.com>
Cc: "Francesco Valla" <francesco@valla.it>,
 "Jani Nikula" <jani.nikula@linux.intel.com>, "Mario
 Limonciello" <mario.limonciello@amd.com>,
 "Javier Martinez Canillas" <javierm@redhat.com>, "Jocelyn
 Falempe" <jfalempe@redhat.com>, "Sam Ravnborg" <sam@ravnborg.org>, "Ilias
 Apalodimas" <ilias.apalodimas@linaro.org>,
 "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, dri-devel@lists.freedesktop.org,
 linux-efi@vger.kernel.org
In-Reply-To: <20261218105200.1179158-3-maximpedraza@gmail.com>
References: <20261218105200.1179158-1-maximpedraza@gmail.com>
 <20261218105200.1179158-3-maximpedraza@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 11:01:53 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] efi: bgrt: incomplete/late range checks in
  efi_bgrt_has_image()
--

commit afdbd74832db4db6db2d924484f01d94ad024db2
Author: M=C3=A0xim Pedraza Padilla <maximpedraza@gmail.com>

efi: bgrt: add accessors for the boot graphics

This commit adds GPL-exported accessor functions for the BGRT image
address, size, offsets, and status, with CONFIG_ACPI_BGRT=3Dn stubs, and
marks bgrt_tab and bgrt_image_size __ro_after_init.

> diff --git a/drivers/firmware/efi/efi-bgrt.c b/drivers/firmware/efi/efi-b=
grt.c
> index 1da451582812a..8f5f5edf5edeb 100644
> --- a/drivers/firmware/efi/efi-bgrt.c
> +++ b/drivers/firmware/efi/efi-bgrt.c

[ ... ]

> @@ -89,3 +89,75 @@ void __init efi_bgrt_init(struct acpi_table_header *ta=
ble)
>  out:
>  	memset(bgrt, 0, sizeof(bgrt_tab));
>  }
> +
> +/**
> + * efi_bgrt_has_image() - Whether the firmware left a boot graphic
> + *
> + * Return: true if the BGRT points at a BMP image, which efi_bgrt_init()
> + * checked and reserved, at an address that phys_addr_t can hold. The
> + * other accessors only mean something when it returns true.
> + */
> +bool efi_bgrt_has_image(void)
> +{
> +	return bgrt_tab.image_address &&
> +	       bgrt_tab.image_address =3D=3D (phys_addr_t)bgrt_tab.image_addres=
s;
> +}
> +EXPORT_SYMBOL_GPL(efi_bgrt_has_image);

[Severity: Medium]
Is checking phys_addr_t truncation in efi_bgrt_has_image() too late on
32-bit non-PAE kernels?

Before efi_bgrt_has_image() runs, efi_bgrt_init() passes bgrt->image_address
to efi_mem_type(), early_memremap(), and efi_mem_reserve(), silently
truncating it to 32 bits and reserving the wrong low address.

Because bgrt_tab is left populated, bgrt_init() in drivers/acpi/bgrt.c then
maps that truncated address and exposes it via
/sys/firmware/acpi/bgrt/image.

efi_bgrt_has_image() also omits checks for bgrt_image_size > 0 (so it can
return true when efi_bgrt_image_size() returns 0) and for
bgrt_tab.image_address + bgrt_image_size wrapping past phys_addr_t.

Validating image_address, bgrt_image_size > 0, and
image_address + bgrt_image_size against phys_addr_t in efi_bgrt_init()
(jumping to out on failure) would prevent the early truncation and keep all
accessors and direct readers consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218105200.1179=
158-1-maximpedraza@gmail.com?part=3D2
