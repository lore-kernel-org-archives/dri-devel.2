Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0629E606A321
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 08:53:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HnEivnfi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6C0E210EB28;
	Thu, 24 Dec 2026 08:53:33 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8984810EB56
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 08:53:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 435A5432EF;
 Thu, 24 Dec 2026 08:53:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E93D41F000D9;
 Thu, 24 Dec 2026 08:53:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798102406;
 bh=N8ui1OpmO1ULR5tEx6qqjmrPBddg87Emc5M7lrUkgKM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=HnEivnfis0Qf9ifgXnnb6cJsPyNhk1TODINkdr+zWv/u35Jw2blMQaHM/G4/+X05d
 u5NGY2L4R0ncNdhnNpTNvHq8S0nlOcI9sUigfQUYrAAWLRJQjaaVrOTQbJ5y1TatoE
 wORTpg+IJD8Hh1IP6Z/80ZJgjmesW4diBP5zQ/FPFECU2S9em9fiW48BPVfDNHrgP+
 j+qmeRYoMDqgZb5v+jzmbJJK5UQwzoCMz0bgJi9bId0LAr/m8Kk224dW/15AUDeyRb
 eJUxuSK9CDLjvuQsmr/ls+LzxqTnG2SjXBlwITNf1McvvJYhaE0NcmUy6+TVU5hKWz
 e41yvUVlirYFg==
Message-ID: <sashiko-outbox-287083@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/5] drm/panel: himax-hx83112a: Modularize panel config
To: "Aaron Kling" <webgeek1234@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261224-duolite-top-panel-v1-3-a06d7cbf8022@gmail.com>
References: <20261224-duolite-top-panel-v1-0-a06d7cbf8022@gmail.com>
 <20261224-duolite-top-panel-v1-3-a06d7cbf8022@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 08:53:25 +0000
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
- [Low] drm/panel: himax-hx83112a: non-const panel descriptor casts away
  const
--

commit ed27c14ae8ed7ce69eedab30105cd0918154e686
Author: Aaron Kling <webgeek1234@gmail.com>

drm/panel: himax-hx83112a: Modularize panel config

This commit moves the panel display mode, DSI mode flags, and init sequence
into a struct hx83112a_desc looked up via OF match data so the driver can
support additional HX83112A-based panels.

> diff --git a/drivers/gpu/drm/panel/panel-himax-hx83112a.c b/drivers/gpu/d=
rm/panel/panel-himax-hx83112a.c
> index bcc318b5e79f3..619a71da17e6d 100644
> --- a/drivers/gpu/drm/panel/panel-himax-hx83112a.c
> +++ b/drivers/gpu/drm/panel/panel-himax-hx83112a.c
> @@ -41,6 +41,14 @@ struct hx83112a_panel {
>  	struct regulator_bulk_data supplies[3];
>  	struct gpio_desc *reset_gpio;
>  	enum drm_panel_orientation orientation;
> +	struct hx83112a_desc *desc;
> +};
> +
> +struct hx83112a_desc {
> +	unsigned long mode_flags;
> +
> +	const struct drm_display_mode *mode;
> +	int (*init_sequence)(struct mipi_dsi_device *dsi);
>  };

[ ... ]

> @@ -252,10 +260,20 @@ static const struct drm_display_mode hx83112a_mode =
=3D {
>  	.type =3D DRM_MODE_TYPE_DRIVER,
>  };
> =20
> +static struct hx83112a_desc hx83112a_panel_desc =3D {
> +	.mode =3D &hx83112a_mode,
> +	.mode_flags =3D MIPI_DSI_MODE_VIDEO | MIPI_DSI_MODE_VIDEO_BURST |
> +		      MIPI_DSI_MODE_VIDEO_HSE |
> +		      MIPI_DSI_CLOCK_NON_CONTINUOUS,
> +	.init_sequence =3D hx83112a_on,
> +};

[ ... ]

> @@ -298,14 +316,16 @@ static int hx83112a_probe(struct mipi_dsi_device *d=
si)
>  		return dev_err_probe(dev, PTR_ERR(ctx->reset_gpio),
>  				     "Failed to get reset-gpios\n");
> =20
> +	ctx->desc =3D (struct hx83112a_desc *)of_device_get_match_data(dev);
> +	if (!ctx->desc)
> +		return -ENODEV;

[Severity: Low]
Can hx83112a_panel_desc and struct hx83112a_panel::desc be const?

of_device_get_match_data() returns const void *, so the cast in
hx83112a_probe() discards const (-Wcast-qual).  Leaving hx83112a_panel_desc
non-const also puts its init_sequence function pointer in writable .data
instead of read-only .rodata.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-duolite-to=
p-panel-v1-0-a06d7cbf8022@gmail.com?part=3D3
