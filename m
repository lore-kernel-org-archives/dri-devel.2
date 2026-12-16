Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09CE1606A321
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 16:08:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PyFqFRa+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 612FB112A95;
	Wed, 16 Dec 2026 16:08:50 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B1F77112A6B
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 16:08:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7CAE945809;
 Wed, 16 Dec 2026 16:08:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 282B11F00936;
 Wed, 16 Dec 2026 16:08:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797437324;
 bh=XuyMUP+FBpmb4cl3ez0/Q8wSl76fywI5tNL7O6KopSk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=PyFqFRa+MmNIFM94Vika+1apKVVfqhrARiRIX6Jps7QJzF/VM+x41DBB/jDiwKKMB
 jEczM4uqtsSwgu1MOfUn2PID+vtOd6wyK3GiV431sA074oPmzNFGdZsxkIIZYSUHOs
 zG7r2XmopDl76BzTPrdjlt5EK4DBH2s4ZB7weJ/zv5nghcraeytVPctlNtCY+Ma2NG
 LXirV8QLS45/QAdDHEfht9shWvfrYAArTR5HTwNOIoEIOPZsGQhEtkyNU/W8YQExPV
 1eb5cpAoUHwXpfSYId1zoAKcjMBMQpb4bT9vTW508CTK6DvFrthacuSBT22s/YdKEw
 jszXrOysVlm3w==
Message-ID: <sashiko-outbox-273418@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 01/13] drm: Add MIPI DBI bus support for MIPI DBI
 Type A and B
To: "Svyatoslav Ryhel" <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216154956.405944-2-clamor95@gmail.com>
References: <20261216154956.405944-1-clamor95@gmail.com>
 <20261216154956.405944-2-clamor95@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 16:08:43 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Low] drm: commit message describes nonexistent DBI host registration
  and ops
- [Low] drm: OF-only drm_mipi_dbi_bus coupled to CONFIG_DRM_MIPI_DBI
- [Low] drm: mipi_dbi_write_buffer_multi() drops cmd from log and uses
  EXPORT_SYMBOL
- [Low] drm: undocumented host->dbi->cmdlock init requirement in MIPI
  DBI bus API
--

commit a24a81bcdbf782bf111bab92e689b7a4a24882a3
Author: Svyatoslav Ryhel <clamor95@gmail.com>

drm: Add MIPI DBI bus support for MIPI DBI Type A and B

This commit adds a Linux driver model bus, peripheral registration API,
and multi-command write helpers for MIPI DBI Type A and Type B parallel
display interfaces.

> DBI hosts are registered by their respective drivers. During
> registration, DBI peripherals are created from the device tree nodes
> provided by the host.
>
> DBI hosts expose operations that can be used by peripheral drivers to
> access associated devices.

[Severity: Low]
Does this description match the implemented API?  There is no host
registration API here; host drivers register individual peripheral
devices directly from a device tree node via
devm_mipi_dbi_device_register().  Likewise, struct mipi_dbi_host_ops
only provides attach and detach callbacks, while command transport goes
through host->dbi->command via mipi_dbi_write_buffer_multi().

> diff --git a/drivers/gpu/drm/Makefile b/drivers/gpu/drm/Makefile
> index 2c6bc093a923a..880f0dc930b85 100644
> --- a/drivers/gpu/drm/Makefile
> +++ b/drivers/gpu/drm/Makefile
> @@ -166,7 +166,7 @@ obj-$(CONFIG_DRM_KMS_HELPER) +=3D drm_kms_helper.o
> =20
>  obj-y			+=3D tests/
> =20
> -obj-$(CONFIG_DRM_MIPI_DBI) +=3D drm_mipi_dbi.o
> +obj-$(CONFIG_DRM_MIPI_DBI) +=3D drm_mipi_dbi.o drm_mipi_dbi_bus.o
>  obj-$(CONFIG_DRM_MIPI_DSI) +=3D drm_mipi_dsi.o

[Severity: Low]
Should drm_mipi_dbi_bus.o have its own Kconfig option depending on OF?
CONFIG_DRM_MIPI_DBI has no OF dependency and selects DRM_KMS_HELPER for
the Type C SPI helpers, whereas drm_mipi_dbi_bus.c relies on
of_driver_match_device and of_device_is_available().

When CONFIG_DRM_MIPI_DBI=3Dy and CONFIG_OF=3Dn, this still runs
mipi_dbi_bus_init() at subsys_initcall and registers a non-functional
mipi-dbi bus.  When CONFIG_DRM_MIPI_DBI=3Dm, a single Kconfig symbol also
produces two separate modules (drm_mipi_dbi.ko and drm_mipi_dbi_bus.ko),
and Type A/B drivers are forced to pull in DRM_KMS_HELPER and the Type C
SPI helpers.  A separate symbol (similar to CONFIG_DRM_DISPLAY_DP_AUX_BUS)
would avoid coupling the two.

> diff --git a/drivers/gpu/drm/drm_mipi_dbi_bus.c b/drivers/gpu/drm/drm_mip=
i_dbi_bus.c
> new file mode 100644
> index 0000000000000..3362b5d4cd5a6
> --- /dev/null
> +++ b/drivers/gpu/drm/drm_mipi_dbi_bus.c

[ ... ]

> +struct mipi_dbi_device *
> +devm_mipi_dbi_device_register(struct device *dev, struct mipi_dbi_host *=
host,
> +			      struct device_node *np)
> +{
> +	struct mipi_dbi_device *dbidev;
> +	int ret;
> +
> +	if (!host || !host->dev || !host->dbi || !host->dbi->command ||
> +	    !host->ops || !host->ops->attach || !host->ops->detach || !np)
> +		return ERR_PTR(-EINVAL);

[Severity: Low]
Should this API provide a host/dbi initialization helper or document
that host drivers must call mutex_init(&host->dbi->cmdlock) before
registering devices?  mipi_dbi_write_buffer_multi() calls
mipi_dbi_command_stackbuf() -> mipi_dbi_command_buf(), which
unconditionally locks dbi->cmdlock around dbi->command().  Previously
only mipi_dbi_spi_init() initialized cmdlock, and neither struct
mipi_dbi_host nor devm_mipi_dbi_device_register() mentions this
requirement.

[ ... ]

> +void mipi_dbi_write_buffer_multi(struct mipi_dbi_multi_context *ctx,
> +				 u8 cmd, const u8 *data, size_t len)
> +{
> +	struct mipi_dbi_device *dbidev =3D ctx->dbidev;
> +	struct device *dev =3D &dbidev->dev;
> +	int ret;
> +
> +	if (ctx->accum_err)
> +		return;
> +
> +	ret =3D mipi_dbi_command_stackbuf(dbidev->dbi, cmd, data, len);
> +	if (ret < 0) {
> +		ctx->accum_err =3D ret;
> +		dev_err(dev, "sending dcs data %*ph failed: %d\n",
> +			(int)len, data, ctx->accum_err);
> +	}
> +}
> +EXPORT_SYMBOL(mipi_dbi_write_buffer_multi);

[Severity: Low]
Should this error message also log cmd?  Unlike
mipi_dsi_dcs_write_buffer_multi(), cmd is passed separately and data
contains only the optional parameters, so parameterless commands such as
MIPI_DCS_EXIT_SLEEP_MODE (len =3D=3D 0) log "sending dcs data  failed: <err=
>"
without identifying which command failed.

Also, should this use EXPORT_SYMBOL_GPL() to match every other export in
this file?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216154956.4059=
44-1-clamor95@gmail.com?part=3D1
