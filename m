Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4C0A606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 08:54:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TJ6zmM5S
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2475110E72A;
	Thu, 24 Dec 2026 08:54:05 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3C17F10EB41
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 08:53:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 30EC061B60;
 Thu, 24 Dec 2026 08:53:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9F891F000DD;
 Thu, 24 Dec 2026 08:53:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798102436;
 bh=ywDsRM3xkOvx03NAT98PEaMGNTM9G7DBWzw8gE15RNw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=TJ6zmM5SAvZCpXosYsjHCBdrDpXJt8RtffcxLr9BJuhd+XMAuq4t2KkFO+Px5oUEN
 uGPOi43NOuNb1ZokP200NRvyalBOmVu5tNhgyYfZtPaopsddEi5LD0LbwiFwLHl9pa
 DHXR8sSSFiSAsvg3DYXyrf6svICZPDhhgQc1mvqLmUESJHMEcO1ND2gXG3Cf09ZPp7
 VwfrgKUTTYPhj0nmp/mqmqdBm5g813oFAQI0ixPg9mTA6zJHMGJXpxgmbaUHp6zZXg
 Pevwg4npBm8hzhCvdStGvahXv7HPOc8oP678zfMYF+MFyEZCLkhYSjpeWf/S3K30kG
 trSqLmCnAzfjA==
Message-ID: <sashiko-outbox-287084@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/5] drm/panel: himax-hx83112a: Add Retroid Pocket Duo
 Lite Top Panel
To: "Aaron Kling" <webgeek1234@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261224-duolite-top-panel-v1-5-a06d7cbf8022@gmail.com>
References: <20261224-duolite-top-panel-v1-0-a06d7cbf8022@gmail.com>
 <20261224-duolite-top-panel-v1-5-a06d7cbf8022@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 08:53:56 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] drm/panel: duplicated gamma LUT payload in
  retroidpocket_duolite_top_on()
- [Low] drm/panel: retroidpocket_duolite_panel_top_desc is not declared
  const
--

commit 89e5064f393dba0bc6cb35f44c2a8bb03eb1fe0f
Author: Aaron Kling <webgeek1234@gmail.com>

drm/panel: himax-hx83112a: Add Retroid Pocket Duo Lite Top Panel

This commit adds support for the 1080x1920 top panel used in the Retroid
Pocket Duo Lite, including its initialization sequence, display mode, power
supply sequence, and device tree match entry.

> diff --git a/drivers/gpu/drm/panel/panel-himax-hx83112a.c b/drivers/gpu/d=
rm/panel/panel-himax-hx83112a.c
> index 61f1c5908b219..d0f7a160bf484 100644
> --- a/drivers/gpu/drm/panel/panel-himax-hx83112a.c
> +++ b/drivers/gpu/drm/panel/panel-himax-hx83112a.c

[ ... ]

> +static int retroidpocket_duolite_top_on(struct mipi_dsi_device *dsi)
> +{

[ ... ]

> +	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, HX83112A_SETBANK, 0x01);
> +	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, HX83112A_SETDGCLUT,
> +				     0xff, 0xfa, 0xf5, 0xef, 0xeb, 0xe6, 0xe1, 0xd7,
> +				     0xd2, 0xcd, 0xc7, 0xc2, 0xbe, 0xb8, 0xb3, 0xae,
> +				     0xa9, 0xa3, 0x9e, 0x95, 0x8c, 0x83, 0x7b, 0x73,
> +				     0x6b, 0x63, 0x5b, 0x54, 0x4d, 0x47, 0x40, 0x3a,
> +				     0x33, 0x2d, 0x26, 0x20, 0x1a, 0x14, 0x0e, 0x09,
> +				     0x06, 0x04, 0x02, 0x01, 0x00, 0x03, 0x56, 0xaf,
> +				     0x24, 0x3d, 0x14, 0x0e, 0x1d, 0x5a, 0xb8, 0x3a,
> +				     0x40);
> +	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, HX83112A_SETBANK, 0x02);
> +	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, HX83112A_SETDGCLUT,
> +				     0xff, 0xfa, 0xf5, 0xef, 0xeb, 0xe6, 0xe1, 0xd7,
> +				     0xd2, 0xcd, 0xc7, 0xc2, 0xbe, 0xb8, 0xb3, 0xae,
> +				     0xa9, 0xa3, 0x9e, 0x95, 0x8c, 0x83, 0x7b, 0x73,
> +				     0x6b, 0x63, 0x5b, 0x54, 0x4d, 0x47, 0x40, 0x3a,
> +				     0x33, 0x2d, 0x26, 0x20, 0x1a, 0x14, 0x0e, 0x09,
> +				     0x06, 0x04, 0x02, 0x01, 0x00, 0x03, 0x56, 0xaf,
> +				     0x24, 0x3d, 0x14, 0x0e, 0x1d, 0x5a, 0xb8, 0x3a,
> +				     0x40);
> +	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, HX83112A_SETBANK, 0x03);
> +	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, HX83112A_SETDGCLUT,
> +				     0xff, 0xfa, 0xf5, 0xef, 0xeb, 0xe6, 0xe1, 0xd7,
> +				     0xd2, 0xcd, 0xc7, 0xc2, 0xbe, 0xb8, 0xb3, 0xae,
> +				     0xa9, 0xa3, 0x9e, 0x95, 0x8c, 0x83, 0x7b, 0x73,
> +				     0x6b, 0x63, 0x5b, 0x54, 0x4d, 0x47, 0x40, 0x3a,
> +				     0x33, 0x2d, 0x26, 0x20, 0x1a, 0x14, 0x0e, 0x09,
> +				     0x06, 0x04, 0x02, 0x01, 0x00, 0x03, 0x56, 0xaf,
> +				     0x24, 0x3d, 0x14, 0x0e, 0x1d, 0x5a, 0xb8, 0x3a,
> +				     0x40);

[Severity: Low]
Can this identical 57-byte HX83112A_SETDGCLUT sequence for banks 1, 2, and 3
be shared in a single static const u8 array?

Because mipi_dsi_dcs_write_seq_multi() defines a block-local static const
array at each call site, repeating it three times emits three copies in
.rodata.  Writing a shared array with mipi_dsi_dcs_write_buffer_multi() over
banks 1 through 3 avoids the duplication.

[ ... ]

> +static struct hx83112a_desc retroidpocket_duolite_panel_top_desc =3D {
> +	.mode =3D &retroidpocket_duolite_top_mode,
> +	.mode_flags =3D MIPI_DSI_MODE_VIDEO | MIPI_DSI_CLOCK_NON_CONTINUOUS,
> +	.supplies_desc =3D retroidpocket_duolite_panel_top_supply_descs,
> +	.num_supplies =3D ARRAY_SIZE(retroidpocket_duolite_panel_top_supply_des=
cs),
> +	.init_sequence =3D retroidpocket_duolite_top_on,
> +};

[Severity: Low]
Can retroidpocket_duolite_panel_top_desc be declared static const?  Leaving
it non-const places the descriptor and its init_sequence function pointer in
writable .data instead of .rodata.

Making struct hx83112a_desc instances static const and changing ctx->desc to
const struct hx83112a_desc * would keep the descriptors read-only and remove
the const-stripping cast on of_device_get_match_data() in hx83112a_probe().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-duolite-to=
p-panel-v1-0-a06d7cbf8022@gmail.com?part=3D5
