Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C80E0606A32F
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 16:28:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=tinpp1Wx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 356AB10E8F7;
	Thu, 10 Dec 2026 16:27:57 +0000 (UTC)
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 59E2410E8F7
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 16:27:50 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id E0292C026DF;
 Thu, 10 Dec 2026 16:28:01 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 2D95160861;
 Thu, 10 Dec 2026 16:27:47 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 28D4211ED12CB; Thu, 10 Dec 2026 17:27:43 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796920066; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=s6k8OKonJCrw/RHSTaSJ9v12ymw1y1/DYdEl0TSHnAI=;
 b=tinpp1WxV3b0uPVaJ6pmwp40QwyH97ontPuH2FSFD2uaCOWQTKkK1bJvOApDUgQpWxYijY
 QA0eKDHmraoW13NFfNdDpezYOECCRLnJppOkLponE4e74BD4gC5V1GwdVlnkoZxJfLTU9W
 ywR0RCn7f4ENlZK42PC6x82B7Tx/5RSt/2Pu3+k+Q4jdMBK+cwlmPEvsGgElKt/OJDuzkb
 gZV4oP/NM7E4AuwdXTW13W2DonOfXPs7cnday1RMjx7TmI927t/7/UNOIbrBc2DE3RpuBK
 AIhOgtyDIfBcrOdTRWNaGUxBTTQcyzHSsHAlEf8b0BWlC16cqdXlMwzyQLr2Ww==
From: Benjamin Robin <benjamin.robin@bootlin.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
Subject: Re: [PATCH v3 06/21] phy: cadence-torrent: replace regmap with
 readw/writew
Date: Thu, 10 Dec 2026 17:27:43 +0100
Message-ID: <RuOfNt4sQgCv-otUw43b0Q@bootlin.com>
In-Reply-To: <sashiko-outbox-261565@kernel.org>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-6-2ccdd4be45dd@bootlin.com>
 <sashiko-outbox-261565@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-Last-TLS-Session-Version: TLSv1.3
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thursday, December 10, 2026 at 5:12=E2=80=AFPM, sashiko-bot@kernel.org w=
rote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] phy: cadence-torrent: dev_dbg() in tp_reg_read() floods polling
>   loops
> - [Low] phy: cadence-torrent: commit message contradicts polling and
>   dev_dbg diff
> --
>=20
> commit 22cb993df8fa38a0ef873243534a1dcd32d2d435
> Author: Benjamin Robin <benjamin.robin@bootlin.com>
>=20
> phy: cadence-torrent: replace regmap with readw/writew
>=20
> This commit replaces the regmap and regmap_field register access layer in
> the Cadence Torrent PHY driver with direct readw/writew and readl/writel
> helpers, adds per-access dev_dbg() tracing, and embeds the refclk structs
> in struct tp_data.
>=20
> > use readl()/writel() for the 32-bit DisplayPort registers. Regmap-based
> > polling (regmap_field_read_poll_timeout) is replaced by
> > readl_poll_timeout().
> >
> > Each access is traced with dev_dbg to aid validation of the driver.
>=20
> [Severity: Low]
> Does this description match the diff?  The regmap_field_read_poll_timeout=
()
> calls on 16-bit CDB registers in tp_dp_configure_rate() and tp_phy_on() a=
re
> replaced by read_poll_timeout(tp_reg_read, ...), while readl_poll_timeout=
()
> only replaces regmap_read_poll_timeout() on 32-bit DPTX registers.

Maybe the commit could be improved slightly to indicate that for polling
DPTX registers, we are not using the helper functions and we are directly
using readl_poll_timeout().
=20
> Because the four DPTX polling loops call readl_poll_timeout() directly
> instead of tp_reg_dptx_read(), those reads are also not traced with
> dev_dbg().

We are not really interested of logging the polling of the DPTX registers.
So this is fine.

>=20
> > diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/ca=
dence/phy-cadence-torrent.c
> > index 6f4a3579b0567..3aaf028e85389 100644
> > --- a/drivers/phy/cadence/phy-cadence-torrent.c
> > +++ b/drivers/phy/cadence/phy-cadence-torrent.c
>=20
> [ ... ]
>=20
> > @@ -693,6 +519,109 @@ static const struct coefficients vltg_coeff[4][4]=
 =3D {
>=20
> [ ... ]
>=20
> > +static void tp_reg_write(const struct tp_reg_base *ctx, u32 reg, u16 v=
al)
> > +{
> > +	u32 offset =3D reg << ctx->reg_offset_shift;
> > +
> > +	writew(val, ctx->base + offset);
> > +	dev_dbg(ctx->dev, "write: 0x%08X =3D 0x%04X", ctx->block_off + offset=
, val);
> > +}
> > +
> > +static u16 tp_reg_read(const struct tp_reg_base *ctx, u32 reg)
> > +{
> > +	u32 offset =3D reg << ctx->reg_offset_shift;
> > +	u16 val =3D readw(ctx->base + offset);
> > +
> > +	dev_dbg(ctx->dev, "read: 0x%08X =3D 0x%04X", ctx->block_off + offset,=
 val);
> > +	return val;
> > +}
>=20
> [ ... ]
>=20
> > +static void tp_reg_dptx_write(const struct tp_data *tp_data, u32 reg, =
u32 val)
> > +{
> > +	writel(val, tp_data->base + reg);
> > +	dev_dbg(tp_data->dev, "write (dptx): 0x%08X =3D 0x%04X", reg, val);
> > +}
> > +
> > +static u32 tp_reg_dptx_read(const struct tp_data *tp_data, u32 reg)
> > +{
> > +	u32 val =3D readl(tp_data->base + reg);
> > +
> > +	dev_dbg(tp_data->dev, "read (dptx): 0x%08X =3D 0x%04X", reg, val);
> > +	return val;
> > +}
>=20
> [Severity: Low]
> Can the dev_dbg() call in tp_reg_read() flood the log during polling?
> tp_dp_configure_rate() passes tp_reg_read to four zero-sleep
> read_poll_timeout() loops (up to 5 ms each), and tp_phy_on() passes it to
> two more.
>=20
> With dynamic debug or DEBUG enabled, those tight loops emit an unthrottled
> burst of messages that can evict earlier traced writes and distort timing
> into spurious -ETIMEDOUT failures during DisplayPort rate changes.

If the user enable debug for that driver, he know what he is doing. Yes
it might generate a few debug messages in that case, but it did not generate
any practical issue during testing.
=20
> All six dev_dbg() format strings also omit a trailing newline, and
> tp_reg_dptx_write()/tp_reg_dptx_read() format 32-bit u32 values with
> 0x%04X instead of 0x%08X.

This will be fixed in v4
=20
> Since readw()/writew()/readl()/writel() already provide rwmmio_read and
> rwmmio_write tracepoints, dropping these dev_dbg() calls would also allow
> removing the dev and block_off/reg_off fields from struct tp_reg_base and
> struct tp_reg_field.

We really care of logging the true register offset, not the hardware address
which is not convenient for analysing purpose.
The block_off/reg_off fields do not take any space in the structure (since
there are holes in it), and the field is not accessed if DEBUG is disabled.

=2D-=20
Benjamin Robin, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com



