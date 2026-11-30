Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 658FA606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 11:55:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q7W5Rk+n
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 60A9110EF39;
	Mon, 30 Nov 2026 11:55:45 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 97D4C10EF2B
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 11:55:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5ED7E402A4;
 Mon, 30 Nov 2026 11:55:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C1DD1F00924;
 Mon, 30 Nov 2026 11:55:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796039702;
 bh=RpneZLPn71uAgSvPNio/5oX7DXfkhgfMwTmskQG7iFE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Q7W5Rk+nJEzdCVzeMwvq2AESKeziQLjks0vrDbrMbQEMK62llnfucLHishoap+afq
 k2YK85lua83qvNVvf5Jq+CYZ7vrb5pF95q/HQvapSMjP+g+TmAsPnD1COT5z9pQZEX
 CIqOl8+weqNjxe/L+K/k1cpWvKKMKA1Yrr2X1fCitVL1j8Tp2ECbvtBMGkR9Yi4lcV
 IWtmoLML5aBQ3FerhZuWSDdWVRdja/B2m8wA1GX+dK9fmdATymQ0zL+TYL3rAgDtXN
 ylqcwMyx4YeiCUdAvMfn+jHpfLrCsEMzGf8UHAu4iMsEC4N/ULF8PT4ljSCLyyurlA
 jwGKvjKTcJneg==
Message-ID: <sashiko-outbox-240986@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 01/13] drm: Add MIPI DBI bus support for MIPI DBI
 Type A and B
To: "Svyatoslav Ryhel" <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261130114155.72920-2-clamor95@gmail.com>
References: <20261130114155.72920-1-clamor95@gmail.com>
 <20261130114155.72920-2-clamor95@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 11:55:02 +0000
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm: NULL pointer dereference in mipi_dbi_bus_shutdown() on
  unbound device
--

commit a575546c0815e7093e5a3e166f417f51579ae7fa
Author: Svyatoslav Ryhel <clamor95@gmail.com>

drm: Add MIPI DBI bus support for MIPI DBI Type A and B

This commit adds a Linux driver model bus and helpers for MIPI DBI Type A
and Type B hosts and peripherals.

> diff --git a/drivers/gpu/drm/drm_mipi_dbi_bus.c b/drivers/gpu/drm/drm_mip=
i_dbi_bus.c
> new file mode 100644
> index 0000000000000..0c9b93d72021b
> --- /dev/null
> +++ b/drivers/gpu/drm/drm_mipi_dbi_bus.c
> @@ -0,0 +1,265 @@

[ ... ]

> +static void mipi_dbi_bus_shutdown(struct device *dev)
> +{
> +	struct mipi_dbi_driver *drv =3D to_mipi_dbi_driver(dev->driver);
> +	struct mipi_dbi_device *dbidev =3D to_mipi_dbi_device(dev);
> +
> +	if (drv->shutdown)
> +		drv->shutdown(dbidev);
> +}
> +
> +static const struct bus_type mipi_dbi_bus_type =3D {
> +	.name =3D "mipi-dbi",
> +	.match =3D of_driver_match_device,
> +	.uevent =3D of_device_uevent_modalias,
> +	.probe =3D mipi_dbi_bus_probe,
> +	.remove =3D mipi_dbi_bus_remove,
> +	.shutdown =3D mipi_dbi_bus_shutdown,
> +};

[Severity: High]
Can mipi_dbi_bus_shutdown() cause a NULL pointer dereference when a
registered mipi_dbi_device has no bound driver?

device_shutdown() invokes dev->bus->shutdown(dev) unconditionally without
checking whether dev->driver is set:

drivers/base/core.c:device_shutdown() {
    ...
		if (dev->bus && dev->bus->shutdown) {
			if (initcall_debug)
				dev_info(dev, "shutdown\n");
			dev->bus->shutdown(dev);
		} else if (dev->driver && dev->driver->shutdown) {
    ...
}

Because driver is the first member of struct mipi_dbi_driver,
to_mipi_dbi_driver(NULL) evaluates to NULL and checking drv->shutdown
dereferences NULL during system shutdown if a peripheral driver was not
loaded, deferred probing, or was unbound.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130114155.7292=
0-1-clamor95@gmail.com?part=3D1
