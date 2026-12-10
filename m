Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B16E606A334
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 16:12:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZAEcpkXF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8F93110E0BE;
	Thu, 10 Dec 2026 16:12:31 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 215DB10E0BE
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 16:12:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CBBC9457CE;
 Thu, 10 Dec 2026 16:12:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 779311F00A06;
 Thu, 10 Dec 2026 16:12:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796919144;
 bh=S1d0clrphyjjg4Sdu3eODPsrdfazbA5xnKFo7ZEK/Pw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ZAEcpkXFXXbDzsplx9UiMI0S15ZExoeh/WTtzvBJNIAKc2yprAZnqlZh/6nO1ZWv6
 PHInDm9v7mnySY11xGLUwyHDxDrC5bT8DO0aQCE/iM914E6cxKDiBHCCMCUvyFg2Vo
 czEkiQeQgqmtZQthEWaDG4UDaW3OCT0TluUuZhwoHCiC+H72Ou/pdtkgbMUTtnvdXL
 bpigBsNxykflrUUeeunL8doafwBGcIDQznnx8PTElalE7UBPP39lxb3tDklvRNDGYK
 F3Q2IuUFGMm2jKacFzwNFW1IBSJaAV0qMICioNTnkNiJFqdPDBwoWd184rmuKbwwe3
 yOct2Tt2LGmjw==
Message-ID: <sashiko-outbox-261565@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 06/21] phy: cadence-torrent: replace regmap with
 readw/writew
To: "Benjamin Robin" <benjamin.robin@bootlin.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261210-phy-cadence-torrent-ng-v3-6-2ccdd4be45dd@bootlin.com>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-6-2ccdd4be45dd@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 16:12:23 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] phy: cadence-torrent: dev_dbg() in tp_reg_read() floods polling
  loops
- [Low] phy: cadence-torrent: commit message contradicts polling and
  dev_dbg diff
--

commit 22cb993df8fa38a0ef873243534a1dcd32d2d435
Author: Benjamin Robin <benjamin.robin@bootlin.com>

phy: cadence-torrent: replace regmap with readw/writew

This commit replaces the regmap and regmap_field register access layer in
the Cadence Torrent PHY driver with direct readw/writew and readl/writel
helpers, adds per-access dev_dbg() tracing, and embeds the refclk structs
in struct tp_data.

> use readl()/writel() for the 32-bit DisplayPort registers. Regmap-based
> polling (regmap_field_read_poll_timeout) is replaced by
> readl_poll_timeout().
>
> Each access is traced with dev_dbg to aid validation of the driver.

[Severity: Low]
Does this description match the diff?  The regmap_field_read_poll_timeout()
calls on 16-bit CDB registers in tp_dp_configure_rate() and tp_phy_on() are
replaced by read_poll_timeout(tp_reg_read, ...), while readl_poll_timeout()
only replaces regmap_read_poll_timeout() on 32-bit DPTX registers.

Because the four DPTX polling loops call readl_poll_timeout() directly
instead of tp_reg_dptx_read(), those reads are also not traced with
dev_dbg().

> diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cade=
nce/phy-cadence-torrent.c
> index 6f4a3579b0567..3aaf028e85389 100644
> --- a/drivers/phy/cadence/phy-cadence-torrent.c
> +++ b/drivers/phy/cadence/phy-cadence-torrent.c

[ ... ]

> @@ -693,6 +519,109 @@ static const struct coefficients vltg_coeff[4][4] =
=3D {

[ ... ]

> +static void tp_reg_write(const struct tp_reg_base *ctx, u32 reg, u16 val)
> +{
> +	u32 offset =3D reg << ctx->reg_offset_shift;
> +
> +	writew(val, ctx->base + offset);
> +	dev_dbg(ctx->dev, "write: 0x%08X =3D 0x%04X", ctx->block_off + offset, =
val);
> +}
> +
> +static u16 tp_reg_read(const struct tp_reg_base *ctx, u32 reg)
> +{
> +	u32 offset =3D reg << ctx->reg_offset_shift;
> +	u16 val =3D readw(ctx->base + offset);
> +
> +	dev_dbg(ctx->dev, "read: 0x%08X =3D 0x%04X", ctx->block_off + offset, v=
al);
> +	return val;
> +}

[ ... ]

> +static void tp_reg_dptx_write(const struct tp_data *tp_data, u32 reg, u3=
2 val)
> +{
> +	writel(val, tp_data->base + reg);
> +	dev_dbg(tp_data->dev, "write (dptx): 0x%08X =3D 0x%04X", reg, val);
> +}
> +
> +static u32 tp_reg_dptx_read(const struct tp_data *tp_data, u32 reg)
> +{
> +	u32 val =3D readl(tp_data->base + reg);
> +
> +	dev_dbg(tp_data->dev, "read (dptx): 0x%08X =3D 0x%04X", reg, val);
> +	return val;
> +}

[Severity: Low]
Can the dev_dbg() call in tp_reg_read() flood the log during polling?
tp_dp_configure_rate() passes tp_reg_read to four zero-sleep
read_poll_timeout() loops (up to 5 ms each), and tp_phy_on() passes it to
two more.

With dynamic debug or DEBUG enabled, those tight loops emit an unthrottled
burst of messages that can evict earlier traced writes and distort timing
into spurious -ETIMEDOUT failures during DisplayPort rate changes.

All six dev_dbg() format strings also omit a trailing newline, and
tp_reg_dptx_write()/tp_reg_dptx_read() format 32-bit u32 values with
0x%04X instead of 0x%08X.

Since readw()/writew()/readl()/writel() already provide rwmmio_read and
rwmmio_write tracepoints, dropping these dev_dbg() calls would also allow
removing the dev and block_off/reg_off fields from struct tp_reg_base and
struct tp_reg_field.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-phy-cadenc=
e-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com?part=3D6
