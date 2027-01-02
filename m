Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3D89606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 13:41:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IwtUWId1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1687C10E801;
	Sat,  2 Jan 2027 13:41:00 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C4A1410E801
 for <dri-devel@lists.freedesktop.org>; Sat,  2 Jan 2027 13:40:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 488B860F9B;
 Sat,  2 Jan 2027 13:40:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72B191F000D1;
 Sat,  2 Jan 2027 13:40:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798897253;
 bh=KCh9TTxHUdfDxXHDNw+AF1tO74yehArAiifvKVAGmLc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=IwtUWId14/6fgxWnGQgKnZ2XC6DZoUEH5qmOi96JfvsyVTabsT1BcOgYYAKW9Bfy3
 Qe+T9I6yqfF4FnRSdd3emM6deCc6IuaCcniju7V7qPrZGt3CQ6c6VhMvw5oL9AUady
 93iBu/bj9yzNZo0eF5WNlmY5fTsZlqchU6rRmjpf65pU0gUL5buQ5HyLcj4tiPcA4J
 85U+dW/WN0ijPVUxRMD6YCKFcVYrMNvl93CcSKYmOKrbbYCCg0Mvd0lSfSfSn0KYm0
 qHy1eq5jxjvkOptNxl3RhOD9sA4OGGDYPhdYC6R6snP/ODN+Gcj/1LMc9FS0V0aXwf
 IYmhr0x/q/Slg==
Message-ID: <sashiko-outbox-295478@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] drm/panel: novatek-nt36532: Add support for
 Xiaomi Pad 6 panel
To: "Illia Novikov" <illania22@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20270102133037.6712-3-illania22@gmail.com>
References: <20270102133037.6712-1-illania22@gmail.com>
 <20270102133037.6712-3-illania22@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 02 Jan 2027 13:40:51 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/panel: nt36532_get_refresh() uses internal bridge and
  legacy encoder->crtc
- [Low] drm/panel: novatek-nt36532: misuse of pixel format helper on
  vendor page 0x23
- [Low] drm/panel: novatek-nt36532: redundant reset_gpio_flags field in
  panel_info
--

commit 69e163653751c524b58b5eab6ff40d9b02fbd33f
Author: Illia Novikov <illania22@gmail.com>

drm/panel: novatek-nt36532: Add support for Xiaomi Pad 6 panel

This commit extends panel_info with per-panel supplies, reset GPIO flags,
and reset/off callbacks, and adds a descriptor and initialization sequence
for the Xiaomi Pad 6 dual-DSI NT36532 panel.

> diff --git a/drivers/gpu/drm/panel/panel-novatek-nt36532.c b/drivers/gpu/=
drm/panel/panel-novatek-nt36532.c
> index 41d2721e0513f..f196a3141e33b 100644
> --- a/drivers/gpu/drm/panel/panel-novatek-nt36532.c
> +++ b/drivers/gpu/drm/panel/panel-novatek-nt36532.c

[ ... ]

> @@ -37,16 +41,23 @@ struct panel_info {
>  	enum mipi_dsi_pixel_format format;
>  	unsigned long mode_flags;
> =20
> -	const struct drm_display_mode display_mode;
> +	const struct drm_display_mode *modes;
> +	unsigned int num_modes;
> =20
>  	const struct drm_dsc_config *dsc_cfg;
> =20
> +	const struct regulator_bulk_data *supplies;
> +	unsigned int num_supplies;
> +
> +	enum gpiod_flags reset_gpio_flags;
> +	void (*reset)(struct nt36532 *ctx);
>  	int (*init_sequence)(struct nt36532 *ctx);
> +	int (*off)(struct nt36532 *ctx);
> =20
>  	bool is_dual_dsi;
>  };

[Severity: Low]
Is reset_gpio_flags needed in struct panel_info?  Both csot_panel_info and
pipa_panel_info set it to GPIOD_OUT_LOW, so nt36532_probe() can keep
passing GPIOD_OUT_LOW directly to devm_gpiod_get().

[ ... ]

> +static unsigned int nt36532_get_refresh(struct nt36532 *ctx)
> +{
> +	struct drm_encoder *encoder =3D ctx->panel.bridge.encoder;
> +	struct drm_crtc *crtc;
> +
> +	if (!encoder)
> +		return 120;
> +
> +	crtc =3D encoder->crtc;
> +	if (crtc && crtc->state)
> +		return drm_mode_vrefresh(&crtc->state->mode);
> +
> +	return 120;
> +}

[Severity: Medium]
Can nt36532_get_refresh() silently fall back to 120 Hz when 90 Hz mode is
active?

ctx->panel.bridge.encoder is internal drm_panel plumbing and encoder->crtc
is a legacy non-atomic pointer.  Hosts that call drm_panel_prepare()
without attaching panel->bridge (such as sun6i_dsi_encoder_enable()), or
pure atomic drivers, leave those pointers NULL.

When that happens in 90 Hz mode, pipa_init_sequence() programs the
120/60 Hz scan-sync registers (0xb3=3D0x40, 0xb2=3D0x91) instead of the 90 =
Hz
values.

[ ... ]

> +	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xff, 0x23);
> +	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xfb, 0x01);

[ ... ]

> +	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x38, 0xf2);
> +	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x39, 0xf2);
> +
> +	mipi_dsi_dcs_set_pixel_format_multi(&dsi_ctx, 0xef);
> +
> +	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x3b, 0xec);

[Severity: Low]
Should this be mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x3a, 0xef)?

This writes register 0x3a in the vendor page 0x23 dimming table, as
csot_init_sequence() does, rather than a standard MIPI DCS Set Pixel
Format command.  Using the pixel format helper obscures the table and logs
a misleading "Failed to set pixel format" error on transfer failure.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102133037.6712=
-1-illania22@gmail.com?part=3D2
