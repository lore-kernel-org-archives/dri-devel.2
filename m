Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9856D606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 00:13:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gbfnsO5C
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0F5F310ECD1;
	Thu, 10 Dec 2026 00:13:13 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7E8BF10ECD1
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 00:13:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 39C7944D4A;
 Thu, 10 Dec 2026 00:13:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BC401F0092B;
 Thu, 10 Dec 2026 00:13:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796861587;
 bh=2DRQP5nr25jodcVAkqYQl+oRD1Nw2VJuo9pIJtDlkJc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=gbfnsO5C4VQEp2nuoRK8b6cY1w/q4WYxOcbNGoyVRNto4/EvQfDu27V+DD7P0Ef5/
 bdtOKcJCaUz4tSpBUWzzIc2tGTollT0RD4aojpDe8WvKSmmvpfSIWvb7A0AEShms49
 BzC5ZoOVmxmLjrWQIP4ZWgL5oSV1sTpCRsZbzZHUoxZObAT8lhGpA/phY6eMWVZlzk
 GMaOpJzbgxM0+/A+ZR5F6hk0R8s4O2hvDx4p1+vs3AQJqiGAovz8uWHrHhtHJB+bVB
 hbpNffcdSG02lsXorLQtscsUgdcls+rARlMxPLm1dE0asK15QTgkZPaoUn5qLnBtB1
 jEsYXnAQAH9Bg==
Message-ID: <sashiko-outbox-259904@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/panel: chipone-icna35xx: Fix picture parameter set
To: "Aaron Kling" <webgeek1234@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261209-icna35xx-pps-v2-1-6353f7f478c7@gmail.com>
References: <20261209-icna35xx-pps-v2-1-6353f7f478c7@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 00:13:06 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/panel: icna35xx: mipi_dsi_dcs_write() bypasses dsi_ctx
  error handling
--

commit f4868ccb341497758db2aa6ec65ebd40da98bebf
Author: Aaron Kling <webgeek1234@gmail.com>

drm/panel: chipone-icna35xx: Fix picture parameter set

This commit replaces mipi_dsi_picture_parameter_set_multi() in
icna3512_init_sequence() and icna3520_init_sequence() with vendor register
writes that send the packed DSC picture parameter set in chunks via
mipi_dsi_dcs_write().

> diff --git a/drivers/gpu/drm/panel/panel-chipone-icna35xx.c b/drivers/gpu=
/drm/panel/panel-chipone-icna35xx.c
> index 2cc16494a4cef..b2422ffc1d1c5 100644
> --- a/drivers/gpu/drm/panel/panel-chipone-icna35xx.c
> +++ b/drivers/gpu/drm/panel/panel-chipone-icna35xx.c

[ ... ]

> @@ -91,7 +92,14 @@ static int icna3512_init_sequence(struct panel_info *p=
info)
>  	mipi_dsi_generic_write_seq_multi(&dsi_ctx, 0x48, 0x20);
> =20
>  	drm_dsc_pps_payload_pack(&pps, &pinfo->desc->dsc);
> -	mipi_dsi_picture_parameter_set_multi(&dsi_ctx, &pps);
> +	mipi_dsi_generic_write_seq_multi(&dsi_ctx, 0x9F, 0x01);
> +	mipi_dsi_generic_write_seq_multi(&dsi_ctx, 0xC6, 0x11, 0x88);
> +
> +	mipi_dsi_dcs_write(dsi_ctx.dsi, 0xC7, pps_ptr, 32);
> +	mipi_dsi_dcs_write(dsi_ctx.dsi, 0xC8, pps_ptr + 32, 32);
> +	mipi_dsi_dcs_write(dsi_ctx.dsi, 0xC9, pps_ptr + 64, 24);

[Severity: Medium]
Do these mipi_dsi_dcs_write() calls bypass dsi_ctx.accum_err and silently
drop errors?  icna3520_init_sequence() has the same issue.

mipi_dsi_dcs_write() uses kmalloc() for payloads over 7 bytes and returns
negative errors on allocation or transfer failure, which are ignored here.
dsi_ctx.accum_err stays 0, so icna35xx_prepare() skips
regulator_bulk_disable() and enables the panel with partial PPS state.

Conversely, if an earlier mipi_dsi_*_multi() command fails, these calls
still transmit to the failed link or wrong register page instead of
short-circuiting on dsi_ctx.accum_err.

A small helper with a 33-byte stack buffer calling
mipi_dsi_dcs_write_buffer_multi(&dsi_ctx, ...) would preserve error
accumulation and logging while avoiding the heap allocations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-icna35xx-p=
ps-v2-1-6353f7f478c7@gmail.com?part=3D1
