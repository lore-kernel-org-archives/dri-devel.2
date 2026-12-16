Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E509606A680
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 16:01:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=izw1Dy0h
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BEC4A112A79;
	Wed, 16 Dec 2026 16:01:14 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CFB73112A77
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 16:01:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 14CAD62C1D;
 Wed, 16 Dec 2026 16:01:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C42A1F01562;
 Wed, 16 Dec 2026 16:01:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797436867;
 bh=7zYFi8s94Erehuzl43gj+dY3Fl8b3NFsUOLeuocUsTc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=izw1Dy0heU4TIPPGZMUCXB56xCrN2r6togFzY8cRiug9JxTnPuA85nBC7+ZtpQcQ7
 EcfCUpbx2fA3+sp/pFtLhWvcm5m1B6R/cHUASQD/sg5132GFDufbkPJjNvqYIJGx9B
 zUHwScHiBGUdb1jSM6y0FI7Cms6xP2lcPABiVpuI9yZES8U9Y6AzHbxCLmbPh9VHtE
 XzBR91kWvBGHppOrUqr2Fu04LDk4vvu3oOxs22Sq4BcD1+vmd8tD3mgyVGhmI1S4+G
 UPtLk9gGljSf96oa6lOQxJzQ2zehZIwKGkU6xqObU3O7CKbgZydy07Tcg2dNI/FZ++
 pNbziy6Vhjb3w==
Message-ID: <sashiko-outbox-273398@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 03/13] drm/panel: panel-hitachi-tx10d07vm0baa:
 Convert to mipi_dbi_write_seq_multi()
To: "Svyatoslav Ryhel" <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216154956.405944-4-clamor95@gmail.com>
References: <20261216154956.405944-1-clamor95@gmail.com>
 <20261216154956.405944-4-clamor95@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 16:01:07 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/panel: returning error in hitachi_tx10d07vm0baa_disable()
  wedges enable
- [Low] drm/panel: mipi_dbi_write_buffer_multi() omits command opcode in
  error logs
--

commit aa862b50aa1839166b4d9b58febadd8f0c49f793
Author: Svyatoslav Ryhel <clamor95@gmail.com>

drm/panel: panel-hitachi-tx10d07vm0baa: Convert to mipi_dbi_write_seq_multi=
()

This commit replaces the driver-local panel_dbi_command() macro with
mipi_dbi_write_seq_multi() in hitachi_tx10d07vm0baa_enable() and
hitachi_tx10d07vm0baa_disable().

> diff --git a/drivers/gpu/drm/panel/panel-hitachi-tx10d07vm0baa.c b/driver=
s/gpu/drm/panel/panel-hitachi-tx10d07vm0baa.c
> index 8c17132728807..37bbd93edd8d0 100644
> --- a/drivers/gpu/drm/panel/panel-hitachi-tx10d07vm0baa.c
> +++ b/drivers/gpu/drm/panel/panel-hitachi-tx10d07vm0baa.c

[ ... ]

> @@ -73,118 +60,120 @@ static int hitachi_tx10d07vm0baa_prepare(struct drm=
_panel *panel)
>  static int hitachi_tx10d07vm0baa_enable(struct drm_panel *panel)

[ ... ]

> +	mipi_dbi_write_seq_multi(&ctx, MIPI_DCS_EXIT_SLEEP_MODE);
>  	msleep(110);
> =20
> -	panel_dbi_command(priv, MIPI_DCS_SET_DISPLAY_ON);
> +	mipi_dbi_write_seq_multi(&ctx, MIPI_DCS_SET_DISPLAY_ON);
> =20
> -	return 0;
> +	return ctx.accum_err;
>  }

[Severity: Low]
Does mipi_dbi_write_buffer_multi() drop the command opcode from error logs?

Unlike the removed panel_dbi_command() macro, mipi_dbi_write_buffer_multi()
takes cmd separately from data[] but only formats data[]:

drivers/gpu/drm/drm_mipi_dbi_bus.c:mipi_dbi_write_buffer_multi() {
	...
	if (ret < 0) {
		ctx->accum_err =3D ret;
		dev_err(dev, "sending dcs data %*ph failed: %d\n",
			(int)len, data, ctx->accum_err);
	}
}

When a transfer fails, the failing opcode is missing from the log, and
zero-parameter commands like MIPI_DCS_EXIT_SLEEP_MODE print an empty payload
("sending dcs data  failed: <err>").  Including cmd in the dev_err() format
string would preserve the diagnostic.

>  static int hitachi_tx10d07vm0baa_disable(struct drm_panel *panel)
>  {
>  	struct hitachi_tx10d07vm0baa *priv =3D to_hitachi_tx10d07vm0baa(panel);
> +	struct mipi_dbi_multi_context ctx =3D { .dbidev =3D priv->dbidev };
> =20
> -	panel_dbi_command(priv, MIPI_DCS_SET_DISPLAY_OFF);
> +	mipi_dbi_write_seq_multi(&ctx, MIPI_DCS_SET_DISPLAY_OFF);
>  	msleep(35);
> =20
> -	panel_dbi_command(priv, MIPI_DCS_ENTER_SLEEP_MODE);
> +	mipi_dbi_write_seq_multi(&ctx, MIPI_DCS_ENTER_SLEEP_MODE);
>  	msleep(50);
> =20
> -	return 0;
> +	return ctx.accum_err;
>  }

[Severity: Medium]
Can returning ctx.accum_err here leave panel->enabled stuck at true?

If a DBI transfer fails during disable, returning a negative error causes
drm_panel_disable() to exit before clearing panel->enabled, even though
backlight_disable() already ran and drm_panel_unprepare() will still power
off the panel.  Every later drm_panel_enable() then sees panel->enabled
still set and skips re-enabling the panel and backlight.

Sharing ctx across both calls also skips MIPI_DCS_ENTER_SLEEP_MODE if
MIPI_DCS_SET_DISPLAY_OFF fails.  Clearing ctx.accum_err between the commands
and returning 0 (as done in panel-feiyang-fy07024di26a30d.c) would keep
panel->enabled consistent while letting the helper log failures.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216154956.4059=
44-1-clamor95@gmail.com?part=3D3
