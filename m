Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BA17606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 15:57:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UOLY1cMV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 773A9112744;
	Wed, 16 Dec 2026 15:57:17 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5249C10E0FC
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 15:57:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 51CDE6297D;
 Wed, 16 Dec 2026 15:57:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C86D81F01565;
 Wed, 16 Dec 2026 15:57:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797436630;
 bh=jR7stfbLhNX3xL6oIiXivAxhGXPEhCMZ7LW7J4IFjS4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=UOLY1cMVjLY3oQ8QdwtoaKyUBCRPS7CDSEYl1hchsaLYvSOa8572X8n0o5YqLfIeY
 uvpQ8scnR/ybY/T7tjuTZjEQvo3bQy/2CKzDIMIL2Fb5lfnDPVL7HJcAG3ASCK2fLD
 9VbKUfETokyciieeqacj6oQtxSSwrqtxOyLJhqv7qv/LfnzMe2WeSkIGZPo3P+M8C1
 4Qg4Leq+c/4BvPvptG0gHHxfo+Ee2ijapaAkiJDP+Lzg3vJAELWGsa/jfqzbtLPafO
 sD5VeQIaTq/Hacf9YcIMUyNOOsnv//qx7dfbBk42DJz2lkRF5YtqmH1KAvwzQXIRom
 kCJDi+3GY78Wg==
Message-ID: <sashiko-outbox-273380@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 05/13] drm/panel: panel-lg-lh400wv3: Convert to
 mipi_dbi_write_seq_multi()
To: "Svyatoslav Ryhel" <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216154956.405944-6-clamor95@gmail.com>
References: <20261216154956.405944-1-clamor95@gmail.com>
 <20261216154956.405944-6-clamor95@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 15:57:09 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/panel: lg_lh400wv3_disable() error return leaves
  panel->enabled stuck
--

commit 4dcdd49261875058de00fc486b293e03f9102d93
Author: Svyatoslav Ryhel <clamor95@gmail.com>

drm/panel: panel-lg-lh400wv3: Convert to mipi_dbi_write_seq_multi()

This commit removes the local panel_dbi_command() macro from
panel-lg-lh400wv3 and converts lg_lh400wv3_enable() and
lg_lh400wv3_disable() to use mipi_dbi_write_seq_multi() and return
ctx.accum_err.

> diff --git a/drivers/gpu/drm/panel/panel-lg-lh400wv3.c b/drivers/gpu/drm/=
panel/panel-lg-lh400wv3.c
> index 6fe9654a7c3e8..f2dad3a6a2b7e 100644
> --- a/drivers/gpu/drm/panel/panel-lg-lh400wv3.c
> +++ b/drivers/gpu/drm/panel/panel-lg-lh400wv3.c

[ ... ]

>  static int lg_lh400wv3_disable(struct drm_panel *panel)
>  {
>  	struct lg_lh400wv3 *priv =3D to_lg_lh400wv3(panel);
> +	struct mipi_dbi_multi_context ctx =3D { .dbidev =3D priv->dbidev };
> =20
> -	panel_dbi_command(priv, MIPI_DCS_SET_DISPLAY_OFF);
> -	panel_dbi_command(priv, MIPI_DCS_ENTER_SLEEP_MODE);
> +	mipi_dbi_write_seq_multi(&ctx, MIPI_DCS_SET_DISPLAY_OFF);
> +	mipi_dbi_write_seq_multi(&ctx, MIPI_DCS_ENTER_SLEEP_MODE);
>  	msleep(150);
> =20
> -	panel_dbi_command(priv, 0xc1, 0x01);
> +	mipi_dbi_write_seq_multi(&ctx, 0xc1, 0x01);
>  	usleep_range(10000, 11000);
> =20
> -	return 0;
> +	return ctx.accum_err;
>  }

[Severity: Medium]
Can returning ctx.accum_err from lg_lh400wv3_disable() leave
panel->enabled stuck as true?

When a DBI transfer fails here, drm_panel_disable() returns early on the
negative error before clearing panel->enabled, while atomic teardown
still calls drm_panel_unprepare() to power the panel off.

On the next enable, drm_panel_enable() sees panel->enabled still true
and skips lg_lh400wv3_enable() and backlight_enable(), leaving the
display dark.  Since mipi_dbi_write_buffer_multi() already logs transfer
errors, should lg_lh400wv3_disable() continue to return 0?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216154956.4059=
44-1-clamor95@gmail.com?part=3D5
