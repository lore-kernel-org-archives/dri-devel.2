Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5275606A6A4
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:42:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jX0Iq2/L
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 311191138B8;
	Fri, 18 Dec 2026 16:42:19 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1F9941138BA
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 16:42:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 07DFD40E17;
 Fri, 18 Dec 2026 16:42:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1BBD1F000DB;
 Fri, 18 Dec 2026 16:42:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797612132;
 bh=fkafYfCekME3WuSshZN3KbOoxt4ckGlf8FiAVo/aoGI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=jX0Iq2/LGb5XKRhi01C3Tjtxuembf8a10DobpWumK8VAoUQ4jJSmVf/1zyfwNmGny
 rtoIHAPq1xPZoanee+g7Xl8pw/AANGaMCqwrRfsTE47qhXQ7IELPpFB5v/6SVTjRid
 dUmztGut7G5r3JNaYQLzfJMm6mjYOgqekcL6krlh08IlbcbcNjY/S9vBJVaJQKLgGA
 w2lnITTo3fkTXSrA4F4sa8tEr2fcxjdECqDuui+nt87ShXcHjq3uZYVYjhNL1CSU+n
 1dwFPAIjXW2msGaIBlpE/HhP+TZ7zx/8CBBWO14lF4fmGWVxYi9BzqzoFmWtMdnJNc
 a0iLEy+7uUrkA==
Message-ID: <sashiko-outbox-278192@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 01/13] drm: Add MIPI DBI bus support for MIPI DBI
 Type A and B
To: "Svyatoslav Ryhel" <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218162507.144870-2-clamor95@gmail.com>
References: <20261218162507.144870-1-clamor95@gmail.com>
 <20261218162507.144870-2-clamor95@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 16:42:12 +0000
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
- [Medium] drm: module unload UAF of mipi_dbi_device_release() in
  mipi_dbi_bus_exit()
--

commit 3617af2775cfbfe15c09e027017c18036296b681
Author: Svyatoslav Ryhel <clamor95@gmail.com>

drm: Add MIPI DBI bus support for MIPI DBI Type A and B

This commit adds a MIPI DBI bus framework for Type A and Type B parallel
interfaces, allowing host drivers to register peripheral devices from
device tree nodes and peripheral drivers to attach and send DCS commands.

> diff --git a/drivers/gpu/drm/Kconfig b/drivers/gpu/drm/Kconfig
> index 61111d50b1c65..600b9aecbe8a7 100644
> --- a/drivers/gpu/drm/Kconfig
> +++ b/drivers/gpu/drm/Kconfig
> @@ -38,6 +38,13 @@ config DRM_MIPI_DBI
>  	depends on DRM
>  	select DRM_KMS_HELPER
> =20
> +config DRM_MIPI_DBI_BUS
> +	tristate
> +	depends on DRM && OF
> +	select DRM_MIPI_DBI
> +	help
> +	  MIPI DBI bus support for Type A and Type B parallel interfaces.
> +
>  config DRM_MIPI_DSI
>  	bool
>  	depends on DRM

[ ... ]

> diff --git a/drivers/gpu/drm/drm_mipi_dbi_bus.c b/drivers/gpu/drm/drm_mip=
i_dbi_bus.c
> new file mode 100644
> index 0000000000000..d6361bb48261b
> --- /dev/null
> +++ b/drivers/gpu/drm/drm_mipi_dbi_bus.c
> @@ -0,0 +1,272 @@

[ ... ]

> +	dbidev->dev.bus =3D &mipi_dbi_bus_type;
> +	dbidev->dev.release =3D mipi_dbi_device_release;

[ ... ]

> +static void __exit mipi_dbi_bus_exit(void)
> +{
> +	bus_unregister(&mipi_dbi_bus_type);
> +}
> +module_exit(mipi_dbi_bus_exit);

[Severity: Medium]
Can unloading drm_mipi_dbi_bus.ko cause a use-after-free in
mipi_dbi_device_release()?

CONFIG_DRM_MIPI_DBI_BUS is tristate with module_exit(), but
devm_mipi_dbi_device_register() sets dbidev->dev.bus and
dbidev->dev.release without pinning the module for the lifetime of
dbidev->dev, and bus_unregister() does not wait for device_release().

If an external reference to &dbidev->dev outlives host and panel unload,
such as a drm_panel_add_follower() consumer holding
get_device(panel->dev), rmmod frees the module text and rodata.  When
that reference later drops, device_release() jumps into freed text.

Making CONFIG_DRM_MIPI_DBI_BUS bool (like CONFIG_DRM_MIPI_DSI) or
removing module_exit() would prevent unloading the bus module while
devices may still be pending release.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218162507.1448=
70-1-clamor95@gmail.com?part=3D1
