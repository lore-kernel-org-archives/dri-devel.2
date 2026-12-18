Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 299A1606A332
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 10:30:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iFvD/Bl4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 736D5113579;
	Fri, 18 Dec 2026 10:29:58 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 03623113579
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 10:29:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9E6A844FBD;
 Fri, 18 Dec 2026 10:29:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EC2A1F000D9;
 Fri, 18 Dec 2026 10:29:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797589791;
 bh=lhoF6Dp6U6vTBr2BHtm5HBJwI4ZEm3ldjBGk58dq/1Q=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=iFvD/Bl4KCdtzw6MqYClmUZHiVfP06S9ppjJjrLaoC7ETI/PVFWlRY4sUFEgHY1sd
 fs7IQwDXhAj6hotuuinkVc2527zMHvZjhjAUlrC4W6Icku5umBeACuXq5X+H3W7LWn
 FPM2TDcwmwmMf/FvHq3rtMh1td86wk8GS8B/JLg3HhtI2lDsPyAjJL1DMVKLPEb+Ek
 DR09Rqu/iw44GOvIxKB9GLB+plXgGwuPYyF26xVenpsqQXhLdC+kTrluxDBXV/5k03
 k0Md00bXIxIShCMncqWlgbBHn29OF0yT9jbPzT/5dWdi0lZkBzSn8a/5rDAuGizQCa
 z4Wz0YGzcHHyA==
Message-ID: <sashiko-outbox-277318@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/panel: nt36523: round up Xiaomi Mi Pad 5 Pro 120
 Hz pixel clock
To: "Jialin Yang" <zeshimengxin71453@gmail.com>,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-nt36523-elish-clock-v2-1-76fba4ca4a74@gmail.com>
References: <20261218-nt36523-elish-clock-v2-1-76fba4ca4a74@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 10:29:51 +0000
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
- [Low] drm/panel: nt36523: DIV_ROUND_UP clock biases elish_csot_modes
  for userspace
--

commit 4f73ed24a4cfb6b457af3c91bcf577a4ff7dae29
Author: Jialin Yang <zeshimengxin71453@gmail.com>

drm/panel: nt36523: round up Xiaomi Mi Pad 5 Pro 120 Hz pixel clock

This commit changes the pixel clock calculations for the xiaomi,elish BOE
and CSOT 120 Hz display modes from integer division to DIV_ROUND_UP().

> diff --git a/drivers/gpu/drm/panel/panel-novatek-nt36523.c b/drivers/gpu/=
drm/panel/panel-novatek-nt36523.c
> index 34b9123d3fd75..6937a2a5129fd 100644
> --- a/drivers/gpu/drm/panel/panel-novatek-nt36523.c
> +++ b/drivers/gpu/drm/panel/panel-novatek-nt36523.c

[ ... ]

> @@ -889,7 +890,7 @@ static int j606f_boe_init_sequence(struct panel_info =
*pinfo)
> =20
>  static const struct drm_display_mode elish_boe_modes[] =3D {
>  	{
> -		.clock =3D (1600 + 60 + 8 + 60) * (2560 + 26 + 4 + 168) * 120 / 1000,
> +		.clock =3D DIV_ROUND_UP((1600 + 60 + 8 + 60) * (2560 + 26 + 4 + 168) *=
 120, 1000),
>  		.hdisplay =3D 1600,
>  		.hsync_start =3D 1600 + 60,
>  		.hsync_end =3D 1600 + 60 + 8,
> @@ -903,7 +904,7 @@ static const struct drm_display_mode elish_boe_modes[=
] =3D {
> =20
>  static const struct drm_display_mode elish_csot_modes[] =3D {
>  	{
> -		.clock =3D (1600 + 200 + 40 + 52) * (2560 + 26 + 4 + 168) * 120 / 1000,
> +		.clock =3D DIV_ROUND_UP((1600 + 200 + 40 + 52) * (2560 + 26 + 4 + 168)=
 * 120, 1000),

[Severity: Low]
Should this work around userspace truncation by biasing the pixel clock
upward with DIV_ROUND_UP()?

In the kernel, drm_mode_vrefresh() already uses DIV_ROUND_CLOSEST_ULL() and
reports 120 Hz for both modes.  For elish_csot_modes, the exact 120 Hz
clock is 626176.320 kHz, so DIV_ROUND_UP() selects 626177 kHz (+680 Hz)
instead of 626176 kHz (-320 Hz), more than doubling the clock error.

Per-board DIV_ROUND_UP() workarounds also stay inconsistent across DRM:
even j606f_boe_modes in this driver still truncates 167983.200 kHz to
167983 kHz (59.999929 Hz).  This belongs in userspace, or if kHz rounding
is wanted in mode tables, DIV_ROUND_CLOSEST() avoids biasing clocks upward.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-nt36523-el=
ish-clock-v2-1-76fba4ca4a74@gmail.com?part=3D1
