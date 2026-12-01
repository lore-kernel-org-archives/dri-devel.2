Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE279606A320
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 04:12:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gdhQ9fJR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1B34E10E166;
	Tue,  1 Dec 2026 04:12:33 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D33A810E166
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 04:12:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9667A423D7;
 Tue,  1 Dec 2026 04:12:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65BA71F00897;
 Tue,  1 Dec 2026 04:12:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796098346;
 bh=9Apqpo7CavuoGUX46VMmms8nLF8bFew3IxhpAA307JM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=gdhQ9fJR28U+EgWnMCL8JuvczZKpLisdummjs+4N6WqFcJHYm8GdVk5iUEJOK1DQJ
 AAxzQ1qWXuebDXmvSAWs06j4m8dbQaXCxdDMUC+6taAlFZmudA/+N8/Vg3rosVVB/u
 W4D+NKITGqWgnQ3y6qVpn8AleL7/eahpKWujP8JxozJuApGWrIMd4akkUvqnL7RitY
 o5EGeHAkYLClaJLjc9jg60rRlV86haX9iHMprnbvEUk8Q5mjytDHPUE4CuCJ8Wm3bw
 4a6Wl8PXLxS7oT9VRVMi1aSpVJdyrNcAW/FCniktn3ASvRrD9t9dZ0crM+y+JgXRU4
 szMZ0qwkygwyw==
Message-ID: <sashiko-outbox-242480@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [V2] drm/panel-edp: Add edp panels used by mt8189 Chromebooks
To: "Haikun Zhou" <zhouhaikun5@huaqin.corp-partner.google.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261201040614.570131-1-zhouhaikun5@huaqin.corp-partner.google.com>
References: <20261201040614.570131-1-zhouhaikun5@huaqin.corp-partner.google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 04:12:25 +0000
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNWANTED_LANGUAGE_BODY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/panel-edp: generic commit subject line unaddressed from v1
  review
--

commit 9ffe9c6cf9d25711b28771044dcb67cbae51b533
Author: Haikun Zhou <zhouhaikun5@huaqin.corp-partner.google.com>

drm/panel-edp: Add edp panels used by mt8189 Chromebooks

This commit adds five generic eDP panel entries to edp_panels[] for panels
used on MT8189 Chromebooks.

> diff --git a/drivers/gpu/drm/panel/panel-edp.c b/drivers/gpu/drm/panel/pa=
nel-edp.c
> index fe2c1ce998475..ee1f669fe3553 100644
> --- a/drivers/gpu/drm/panel/panel-edp.c
> +++ b/drivers/gpu/drm/panel/panel-edp.c
> @@ -2073,6 +2073,7 @@ static const struct edp_panel_entry edp_panels[] =
=3D {
>  	EDP_PANEL_ENTRY('B', 'O', 'E', 0x388c, &delay_200_500_e80, "NV116FH1-M3=
0"),
>  	EDP_PANEL_ENTRY('B', 'O', 'E', 0x38ae, &delay_200_500_e50, "NV140WU2-M7=
0"),
>  	EDP_PANEL_ENTRY('B', 'O', 'E', 0x38ea, &delay_200_500_e50, "NV140FHM-T0=
A"),
> +	EDP_PANEL_ENTRY('B', 'O', 'E', 0x3902, &delay_200_500_e50_d100, "NV122W=
U0-M40"),
>  	EDP_PANEL_ENTRY('B', 'O', 'E', 0x3910, &delay_200_500_e50, "NV116WH2-M3=
2"),
> =20
>  	EDP_PANEL_ENTRY('C', 'M', 'N', 0x1130, &delay_200_500_e50, "N116BGE-EB2=
"),
> @@ -2101,6 +2102,7 @@ static const struct edp_panel_entry edp_panels[] =
=3D {
>  	EDP_PANEL_ENTRY('C', 'M', 'N', 0x117a, &delay_200_500_e80_d50, "N116BCL=
-EAK"),
>  	EDP_PANEL_ENTRY('C', 'M', 'N', 0x1247, &delay_200_500_e80_d50, "N120ACA=
-EA1"),
>  	EDP_PANEL_ENTRY('C', 'M', 'N', 0x124c, &delay_200_500_e80_d50, "N122JCA=
-ENK"),
> +	EDP_PANEL_ENTRY('C', 'M', 'N', 0x124d, &delay_200_500_e80_pu100, "N122J=
CA-ENLC1"),
>  	EDP_PANEL_ENTRY('C', 'M', 'N', 0x142b, &delay_200_500_e80_d50, "N140HCA=
-EAC"),
>  	EDP_PANEL_ENTRY('C', 'M', 'N', 0x142e, &delay_200_500_e80_d50, "N140BGA=
-EA4"),
>  	EDP_PANEL_ENTRY('C', 'M', 'N', 0x1441, &delay_200_500_e80_d50, "N140JCA=
-ELK"),
> @@ -2126,6 +2128,7 @@ static const struct edp_panel_entry edp_panels[] =
=3D {
>  	EDP_PANEL_ENTRY('C', 'S', 'W', 0x110a, &delay_200_500_e50, "PNB601LS1-2=
"),
>  	EDP_PANEL_ENTRY('C', 'S', 'W', 0x110d, &delay_200_500_e50, "MNB601LS1-8=
"),
>  	EDP_PANEL_ENTRY('C', 'S', 'W', 0x1110, &delay_200_500_e50, "PNB601LS1-3=
"),
> +	EDP_PANEL_ENTRY('C', 'S', 'W', 0x1206, &delay_200_500_e50, "MNC207QS3-2=
"),
>  	EDP_PANEL_ENTRY('C', 'S', 'W', 0x143f, &delay_200_500_e50, "MNE007QS3-6=
"),
>  	EDP_PANEL_ENTRY('C', 'S', 'W', 0x1448, &delay_200_500_e50, "MNE007QS3-7=
"),
>  	EDP_PANEL_ENTRY('C', 'S', 'W', 0x144b, &delay_200_500_e80, "MNE001BS1-4=
"),
> @@ -2147,6 +2150,7 @@ static const struct edp_panel_entry edp_panels[] =
=3D {
>  	EDP_PANEL_ENTRY('H', 'K', 'C', 0x2d51, &delay_200_500_e200, "Unknown"),
>  	EDP_PANEL_ENTRY('H', 'K', 'C', 0x2d5b, &delay_200_500_e200, "MB116AN01"=
),
>  	EDP_PANEL_ENTRY('H', 'K', 'C', 0x2d5c, &delay_200_500_e200, "MB116AN01-=
2"),
> +	EDP_PANEL_ENTRY('H', 'K', 'C', 0x3601, &delay_200_500_e80, "MB122DS01-1=
"),
> =20
>  	EDP_PANEL_ENTRY('I', 'V', 'O', 0x048e, &delay_200_500_e200_d10, "M116NW=
R6 R5"),
>  	EDP_PANEL_ENTRY('I', 'V', 'O', 0x057d, &delay_200_500_e200, "R140NWF5 R=
H"),
> @@ -2202,6 +2206,7 @@ static const struct edp_panel_entry edp_panels[] =
=3D {
>  	EDP_PANEL_ENTRY('T', 'M', 'A', 0x2094, &delay_200_500_e50_d100, "TL140V=
DMS03-01"),
>  	EDP_PANEL_ENTRY('T', 'M', 'A', 0x2137, &delay_200_500_e50, "TM140VDXP15=
"),
>  	EDP_PANEL_ENTRY('T', 'M', 'A', 0x2139, &delay_200_500_e80_pu100, "TM156=
VDXP25"),
> +	EDP_PANEL_ENTRY('T', 'M', 'A', 0x2161, &delay_200_500_e80_pu100, "TM122=
VDXP01"),
> =20
>  	{ /* sentinal */ }
>  };

[Severity: Low]
As reported by Doug Anderson on v1 [1], the commit subject line is still the
generic "drm/panel-edp: Add edp panels used by mt8189 Chromebooks" rather
than naming the panels being added or splitting these five panel additions
into separate patches.

[1] https://lore.kernel.org/r/CAD=3DFV=3DW0Ho5W=3DS60JMApwatsGAtYNjdJekHNMD=
9+BLn-tNEW9Q@mail.gmail.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201040614.5701=
31-1-zhouhaikun5@huaqin.corp-partner.google.com?part=3D1
