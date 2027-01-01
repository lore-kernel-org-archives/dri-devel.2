Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88C14606A696
	for <dri-devel@archiver.kernel.org>; Fri,  1 Jan 2027 00:11:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OEr8/72i
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B7E0010E916;
	Fri,  1 Jan 2027 00:11:19 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 962AD10E916
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 00:11:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 500A0400FF;
 Fri,  1 Jan 2027 00:11:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20EFE1F000C4;
 Fri,  1 Jan 2027 00:11:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798762273;
 bh=KLID1KJ7axapUradPLkJORE/tgcbQk6xGumkW7CBaS4=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=OEr8/72ieY580AIDeqLJR+Ra4wyjsKCAVF9k/E0QuIL8I9u5HnU9yv5jUcjR4anyo
 ZgkVDIdaXaaEjRNgQF05Q0ENNlbGLV/wy/eoCbxfSU+EiWKANLChFQpXM7VyUGz4TE
 AJ15bkx9D+TmSUZrz3HzxtQXYjmHjULIQ2JNU39I47IjcxuMEYE0Y9V6xaRy25Wkep
 tGXMdu2BrDgNs3v7+3A1xGd9KG3xGdNfElV2yLF2F4TNtAglnC/wMowNc/ikaE5Tpr
 RWvWdo61vAzTkxqhdjZVnbDw95HRV+uMqYGwByXHgNW9Ocz1Q5Sjna5jnvwz3ar1c+
 lnoA86BGtq2QQ==
Message-ID: <sashiko-outbox-294335@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/gma500: Register passive Poulsbo video decoder
 resource
To: "Gabriel Gama" <operatingsystemsdepression@gmail.com>,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261231235923.18841-3-operatingsystemsdepression@gmail.com>
References: <20261231235923.18841-1-operatingsystemsdepression@gmail.com>
 <20261231235923.18841-3-operatingsystemsdepression@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 00:11:12 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/gma500: unused Kconfig and auxiliary device without in-tree
  consumer
--

commit d4e0bd315d7d06785ba58ef392fb8953c791e0c1
Author: Gabriel Gama <operatingsystemsdepression@gmail.com>

drm/gma500: Register passive Poulsbo video decoder resource

This commit adds a default-off Kconfig option (DRM_GMA500_MTX) and registers
a passive auxiliary device for the Poulsbo video decoder aperture when a
matching PCI device and MMIO BAR are present.

> diff --git a/drivers/gpu/drm/gma500/Kconfig b/drivers/gpu/drm/gma500/Kcon=
fig
> index dc4c566388192..33ea1c7c1ce6e 100644
> --- a/drivers/gpu/drm/gma500/Kconfig
> +++ b/drivers/gpu/drm/gma500/Kconfig
> @@ -16,3 +16,15 @@ config DRM_GMA500
>  	  Say yes for an experimental 2D KMS framebuffer driver for the
>  	  Intel GMA500 (Poulsbo), Intel GMA600 (Moorestown/Oak Trail) and
>  	  Intel GMA3600/3650 (Cedar Trail).
> +
> +config DRM_GMA500_MTX
> +	bool "Poulsbo hardware video decoder resource identification"
> +	depends on DRM_GMA500
> +	select AUXILIARY_BUS
> +	default n
> +	help
> +	  Identify the internal video decoder aperture on supported Poulsbo
> +	  devices and register a passive auxiliary device for review.
> +	  No firmware, interrupt handler, DMA or video node is enabled.
> +	  The graphics driver remains responsible for PCI and display resources.
> +	  Say N unless developing or reviewing the video decoder infrastructure.

[ ... ]

> diff --git a/drivers/gpu/drm/gma500/msvdx_core.c b/drivers/gpu/drm/gma500=
/msvdx_core.c
> new file mode 100644
> index 0000000000000..54b2b4554553e
> --- /dev/null
> +++ b/drivers/gpu/drm/gma500/msvdx_core.c

[ ... ]

> +int gma500_msvdx_init(struct drm_device *dev)
> +{

[ ... ]

> +	auxdev =3D auxiliary_device_create(&pdev->dev, KBUILD_MODNAME, "mtx",
> +					 NULL, id);
> +	if (!auxdev) {
> +		ida_free(&msvdx_ids, id);
> +		return -ENODEV;
> +	}

[Severity: Low]
Should DRM_GMA500_MTX and the gma500_gfx.mtx auxiliary device be merged
without an in-tree consumer?

Adding a user-visible Kconfig option for review and exposing an auxiliary
bus device and modalias (auxiliary:gma500_gfx.mtx) with NULL platform_data
before any parent-child resource, locking, power-management, or teardown
contract exists introduces unused infrastructure and interface churn.

These should be introduced together with a concrete in-tree consumer driver
and its parent-child contract rather than as a standalone passive stub.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231235923.1884=
1-1-operatingsystemsdepression@gmail.com?part=3D2
