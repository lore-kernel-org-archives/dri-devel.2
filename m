Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB0E4606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 07:06:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FEtB6FU0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2B60010E02B;
	Tue, 22 Dec 2026 07:06:32 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E20BE10E02B
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 07:06:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 16FE660E25;
 Tue, 22 Dec 2026 07:06:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADBDE1F000D9;
 Tue, 22 Dec 2026 07:06:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797923184;
 bh=Z+MBM563Da+MdgkMH6LR0FojVOspyIUkEwvfmjQqpkE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=FEtB6FU01X3WjG/fmibAcozRahhdLhCsfQfQRhM74UDSk9Osr7d4r3CfUgQtfG4Hu
 +LhIg3aWl+gyn9B8jOZoM9BfyXZw6YI9OipuEfC0wvPR80yQwSMX0RjrBRU/v7bthS
 3wBKH1j/GsC4zTI/9Tp0UvUHYVT4qVXXQd/cVEgOaGqb2YbM/rV6iOXb5jN3jK5HYX
 8ogzIpPP/W33R4AdY6TVhPSKcgmMVEi25n6OwT/DYdWpZy33nSoObqHqyEo2qqmQuM
 Adgn3mNmiAiQaZLifNI+vP578uuG3yrYS0fn5JQCKYgLRsK7GCYVvIbGXFOst4wV7F
 5ndFp+VWa/ZYQ==
Message-ID: <sashiko-outbox-283915@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] drm/panel: samsung-s6e63j0x03: Use
 mipi_dsi_*_multi() functions
To: "Linlin Yang" <yanglinlin@kylinos.cn>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261222065721.401338-5-yanglinlin@kylinos.cn>
References: <20261222065721.401338-1-yanglinlin@kylinos.cn>
 <20261222065721.401338-5-yanglinlin@kylinos.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 07:06:24 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/panel: s6e63j0x03 wrappers duplicate core and Samsung DSI
  helpers
--

commit 8695dacce1a6a8649afda3fd10fd7513ccdfc16b
Author: Linlin Yang <yanglinlin@kylinos.cn>

drm/panel: samsung-s6e63j0x03: Use mipi_dsi_*_multi() functions

This commit converts the s6e63j0x03 panel driver from deprecated MIPI DSI
helpers to the mipi_dsi_*_multi() variants and updates its local DCS write
wrappers to take a struct mipi_dsi_multi_context.

> diff --git a/drivers/gpu/drm/panel/panel-samsung-s6e63j0x03.c b/drivers/g=
pu/drm/panel/panel-samsung-s6e63j0x03.c
> index 1f825d9956861..56b1119da6db8 100644
> --- a/drivers/gpu/drm/panel/panel-samsung-s6e63j0x03.c
> +++ b/drivers/gpu/drm/panel/panel-samsung-s6e63j0x03.c
> @@ -116,32 +116,31 @@ static inline struct s6e63j0x03 *panel_to_s6e63j0x0=
3(struct drm_panel *panel)
>  	return container_of(panel, struct s6e63j0x03, panel);
>  }
> =20
> -static inline ssize_t s6e63j0x03_dcs_write_seq(struct s6e63j0x03 *ctx,
> -					const void *seq, size_t len)
> +static inline void s6e63j0x03_dcs_write_seq(struct mipi_dsi_multi_contex=
t *dsi_ctx,
> +					    const void *seq, size_t len)
>  {
> -	struct mipi_dsi_device *dsi =3D to_mipi_dsi_device(ctx->dev);
> -
> -	return mipi_dsi_dcs_write_buffer(dsi, seq, len);
> +	mipi_dsi_dcs_write_buffer_multi(dsi_ctx, seq, len);
>  }
> =20
> -#define s6e63j0x03_dcs_write_seq_static(ctx, seq...)			\
> -	({								\
> -		static const u8 d[] =3D { seq };				\
> -		s6e63j0x03_dcs_write_seq(ctx, d, ARRAY_SIZE(d));	\
> +#define s6e63j0x03_dcs_write_seq_static(dsi_ctx, seq...)			\
> +	({									\
> +		static const u8 d[] =3D { seq };					\
> +		s6e63j0x03_dcs_write_seq(dsi_ctx, d, ARRAY_SIZE(d));		\
>  	})
> =20
> -static inline int s6e63j0x03_enable_lv2_command(struct s6e63j0x03 *ctx)
> +static inline void s6e63j0x03_enable_lv2_command(struct mipi_dsi_multi_c=
ontext *dsi_ctx)
>  {
> -	return s6e63j0x03_dcs_write_seq_static(ctx, MCS_LEVEL2_KEY, 0x5a, 0x5a);
> +	s6e63j0x03_dcs_write_seq_static(dsi_ctx, MCS_LEVEL2_KEY, 0x5a, 0x5a);
>  }

[Severity: Low]
Can s6e63j0x03_dcs_write_seq(), s6e63j0x03_dcs_write_seq_static(), and
s6e63j0x03_enable_lv2_command() be dropped in favor of the existing helpers?

Now that these wrappers take struct mipi_dsi_multi_context and return void,
s6e63j0x03_dcs_write_seq() is a one-line passthrough to
mipi_dsi_dcs_write_buffer_multi() with a single direct caller in
s6e63j0x03_update_gamma().

s6e63j0x03_dcs_write_seq_static() duplicates mipi_dsi_dcs_write_seq_multi()
from include/drm/drm_mipi_dsi.h while keeping an unnecessary GNU statement
expression for a void macro.  s6e63j0x03_enable_lv2_command() also duplicat=
es
samsung_dsi_test_key_on_lvl2() in drivers/gpu/drm/panel/panel-samsung-dsi.h.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222065721.4013=
38-1-yanglinlin@kylinos.cn?part=3D4
