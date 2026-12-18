Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F3D8606A683
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:35:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SvmFXkAb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D7C4E113886;
	Fri, 18 Dec 2026 16:35:29 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BC5891138A7
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 16:35:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5E54643781;
 Fri, 18 Dec 2026 16:35:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12EF91F000DB;
 Fri, 18 Dec 2026 16:35:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797611723;
 bh=xiozGZEcxJj2v1hlQuEdYSO6blGRnADfhAPBlc7k/HI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=SvmFXkAbXrxJULJpM/yCEK+2BJz64WO6T3n0OvZVX2AdXbYFfwTYqEswBGPp0/aaE
 q58pXbAtGxBRTmoJ+BV9yWh4Oe1ayQbDQHGbRc95IHIgPDa94gW7qYjYTNQ++RMX1H
 NuhOIHIV6nzLttNGQRUxNmWlz98YwQT9LVuhDwRuYfFqrcp4kkGgSOZoM8CBSAeIk+
 YL0UbDdKTB0OIr4nCbr2b3DkBOJS4E82kfdyc9I3Hv3NFidv8HPsWOqfCFt5DPH5FA
 EjWwhuNBr5+jtf82EyWh3ngRr5Nwz2hluZ4MAcjreDqIkIvrHYCXI+L3YciLrC07OA
 eKKFM+YjSgQyA==
Message-ID: <sashiko-outbox-278183@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 03/13] drm/panel: panel-hitachi-tx10d07vm0baa:
 Convert to mipi_dbi_write_seq_multi()
To: "Svyatoslav Ryhel" <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218162507.144870-4-clamor95@gmail.com>
References: <20261218162507.144870-1-clamor95@gmail.com>
 <20261218162507.144870-4-clamor95@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 16:35:22 +0000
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
- [Low] drm/panel: hitachi_tx10d07vm0baa_disable() skips sleep mode on
  error
--

commit 69853fefcdde032560aeae259518ee4704bce181
Author: Svyatoslav Ryhel <clamor95@gmail.com>

drm/panel: panel-hitachi-tx10d07vm0baa: Convert to mipi_dbi_write_seq_multi=
()

This commit removes the local panel_dbi_command() macro and converts
hitachi_tx10d07vm0baa_enable() and hitachi_tx10d07vm0baa_disable() to use
mipi_dbi_write_seq_multi().

> diff --git a/drivers/gpu/drm/panel/panel-hitachi-tx10d07vm0baa.c b/driver=
s/gpu/drm/panel/panel-hitachi-tx10d07vm0baa.c
> index 8c17132728807..6a6c7cab5ff09 100644
> --- a/drivers/gpu/drm/panel/panel-hitachi-tx10d07vm0baa.c
> +++ b/drivers/gpu/drm/panel/panel-hitachi-tx10d07vm0baa.c

[ ... ]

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
>  	return 0;

[Severity: Low]
Can a failure on MIPI_DCS_SET_DISPLAY_OFF cause MIPI_DCS_ENTER_SLEEP_MODE
to be skipped here?

mipi_dbi_write_buffer_multi() returns early once ctx.accum_err is non-zero,
so sharing ctx across both commands without resetting ctx.accum_err means a
transient error on the first command turns MIPI_DCS_ENTER_SLEEP_MODE into a
no-op while still sleeping 85 ms and returning 0.

Previously each panel_dbi_command() ran independently on a best-effort
basis.  Clearing ctx.accum_err =3D 0 before MIPI_DCS_ENTER_SLEEP_MODE would
preserve that behavior during panel disable.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218162507.1448=
70-1-clamor95@gmail.com?part=3D3
