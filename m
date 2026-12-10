Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B98BD606A327
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 20:05:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YwXtrjIO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 21BC1112E66;
	Thu, 10 Dec 2026 20:05:22 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E7CEC112E69
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 20:05:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9B1E743D00;
 Thu, 10 Dec 2026 20:05:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44ED61F00A07;
 Thu, 10 Dec 2026 20:05:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796933115;
 bh=s5dlduGeq1s1gzriElYT9/VGDijwdalb7mLUWExT0yM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=YwXtrjIOMc55JZflOp+s6umjjTJTE1rAF4Km3/8jvrcZqBq4covpbv0uow5G1je+J
 C6t+RymZL/VSmYCn15zLGlY4d8xs0MhfMH2iFdTroHF8+/YwS/64gi3Xi7OFJigeBp
 jZWtyf91Wj6fsw29R1IU4E0re15lmBLpfUvTLXOuHnZ4/7sfTR2TJ4N3+kCrO+IG08
 Bdp3ASQM+CtakW2FsRHCIFdgXYmQ+DIOAMqBDzQyZPo8kQq7s9qhHoqj/C0nno2FR9
 //yBrMIQo/JCuflJ3XfpfkRwZ1gwjWb3kn5nngD9YCiq9ePk/hjv0qQofLIJfSoRNj
 +bn4Q8PJEiUog==
Message-ID: <sashiko-outbox-261976@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 1/3] drm/mipi-dbi: Handle command errors on non-SPI
 buses
To: "Fil Dunsky" <filipp.dunsky@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210-b4-almondplus-drm-gpio-rfc-v1-1-fe9a4d2abd2f@gmail.com>
References: <20261210-b4-almondplus-drm-gpio-rfc-v1-0-fe9a4d2abd2f@gmail.com>
 <20261210-b4-almondplus-drm-gpio-rfc-v1-1-fe9a4d2abd2f@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 20:05:14 +0000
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/mipi-dbi: mipi_dbi_command() breaks non-SPI builds and
  drops error logs
- [Low] drm/mipi-dbi: missing Fixes trailers for pre-existing command
  error bugs
--

commit 3b08aea3229c6cc5e34fcbe539864805ab3e8192
Author: Fil Dunsky <filipp.dunsky@gmail.com>

> drm/mipi-dbi: Handle command errors on non-SPI buses
>
> The DBI command callback is independent of SPI. Only use the SPI
> struct device for command error logging when there is a SPI device.
>
> Stop a frame or blanking transfer when a column or page address command
> fails. Writing pixels in that case can corrupt the previous window.
>
> Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>

[Severity: Low]
This fixes two pre-existing command error handling bugs: unchecked window
address commands before MIPI_DCS_WRITE_MEMORY_START and the unconditional
&(dbi)->spi->dev dereference in mipi_dbi_command().  Should this include:

  Fixes: 02dd95fe3169 ("drm/tinydrm: Add MIPI DBI support")
  Fixes: 3f5aa5ac0b0f ("drm/dbi: Print errors for mipi_dbi_command()")

[ ... ]

> diff --git a/include/drm/drm_mipi_dbi.h b/include/drm/drm_mipi_dbi.h
> index d93e25fdc2e1e..e63d0cdb58536 100644
> --- a/include/drm/drm_mipi_dbi.h
> +++ b/include/drm/drm_mipi_dbi.h
> @@ -194,11 +194,11 @@ int mipi_dbi_buf_copy(void *dst, struct iosys_map *=
src, struct drm_framebuffer *
>  #define mipi_dbi_command(dbi, cmd, seq...) \
>  ({ \
>  	const u8 d[] =3D { seq }; \
> -	struct device *dev =3D &(dbi)->spi->dev;	\
>  	int ret; \
>  	ret =3D mipi_dbi_command_stackbuf(dbi, cmd, d, ARRAY_SIZE(d)); \
> -	if (ret) \
> -		dev_err_ratelimited(dev, "error %d when sending command %#02x\n", ret,=
 cmd); \
> +	if (ret && (dbi)->spi) \
> +		dev_err_ratelimited(&(dbi)->spi->dev, \
> +				    "error %d when sending command %#02x\n", ret, cmd); \
>  	ret; \
>  })

[Severity: Medium]
Does &(dbi)->spi->dev still break compilation for non-SPI callers of
mipi_dbi_command()?

include/drm/drm_mipi_dbi.h only forward-declares struct spi_device and does
not include linux/spi/spi.h, so any non-SPI caller that omits linux/spi/spi=
.h
fails to compile with an incomplete type error even when dbi->spi is NULL at
runtime.

Skipping dev_err_ratelimited() when dbi->spi is NULL also drops command err=
or
logging on non-SPI buses, leaving callers such as mipi_dbi_blank() silent on
transfer failures.  In addition, the macro now evaluates dbi up to three
times.

Moving the error logging into mipi_dbi_command_stackbuf() in
drivers/gpu/drm/drm_mipi_dbi.c, which already includes linux/spi/spi.h, wou=
ld
avoid the header dependency, evaluate dbi once, and allow consistent logging
on non-SPI buses.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-b4-almondp=
lus-drm-gpio-rfc-v1-0-fe9a4d2abd2f@gmail.com?part=3D1
