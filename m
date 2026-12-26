Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7A4A606A329
	for <dri-devel@archiver.kernel.org>; Sat, 26 Dec 2026 11:59:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H0pXnj1B
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 23E1F10E33F;
	Sat, 26 Dec 2026 11:59:25 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2654110E33F
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 11:59:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9B2C660605;
 Sat, 26 Dec 2026 11:59:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4118E1F000D9;
 Sat, 26 Dec 2026 11:59:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798286358;
 bh=2RfzulpEg371AHEIggTiUcxbMghKKz0VMFnxoWfWS98=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=H0pXnj1B2VqIqM/06kpQRDSrNM1Iu1vPTDEd627sCvN5Oxqj8eQj/kVOFJiLw9Wua
 r48NJZrc5kka7WdGMsjDu2vachHLOxvd45BgHQCIKOloI/x9K4bqV/i18n5MNCK3AF
 +DAYgoi5Om4iy26/pDIb0nWsADE6z+WORqznCYwEdvo5an71tu9sG7RGfe6ZC+WUM1
 06FTxuPTnmxFqPlb9D+xVVGJ7LLX18AzuvrgN36wM5Bxkn2sYqpEYyNT0YhpIlGtwr
 PaW+RF033nTb7ebqOZMXOF7RoFomomnMYkcE7XcKDRB8+Pdg32xjgfVvIAuEK5pssj
 Dh+NRDcQ0qjHA==
Message-ID: <sashiko-outbox-288884@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/exynos: fimd: Check exynos_dpi_bind() return value
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261226-drm-exynos-fimd-fixes-v1-2-0926487bf05e@gmail.com>
References: <20261226-drm-exynos-fimd-fixes-v1-0-0926487bf05e@gmail.com>
 <20261226-drm-exynos-fimd-fixes-v1-2-0926487bf05e@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 26 Dec 2026 11:59:17 +0000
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/exynos: fimd_bind() leaves dangling pointers for
  fimd_irq_handler()
- [Low] drm/exynos: missing Fixes trailer for unchecked
  exynos_dpi_bind() call
--

commit d79fce3ef0a350cab865446a3e8ff051b17152f7
Author: Jiang Tianyou <jiangtianyou189@gmail.com>

> drm/exynos: fimd: Check exynos_dpi_bind() return value
>
> fimd_bind() ignores the return value of exynos_dpi_bind(), allowing
> bind to succeed with an uninitialized or connector-less encoder when
> drm_encoder_init(), exynos_drm_set_possible_crtcs(), or
> exynos_dpi_create_connector() fails.
>
> Propagate the error from exynos_dpi_bind(). Do not call
> exynos_dpi_remove() on error here because ctx->panel's reference is
> acquired during fimd_probe() and releasing it during bind failure would
> leave a dangling pointer and cause a double-put on rebind; instead,
> exynos_drm_bind() cleans up DRM mode objects via
> drm_mode_config_cleanup().
>
> Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>

[Severity: Low]
This fixes an unchecked exynos_dpi_bind() call.  Should it include:

  Fixes: a2986e8032bd ("drm/exynos: remove exynos_drm_create_enc_conn()")

> diff --git a/drivers/gpu/drm/exynos/exynos_drm_fimd.c b/drivers/gpu/drm/e=
xynos/exynos_drm_fimd.c
> index 1b05dc3aac5db..22f6faa74e7b2 100644
> --- a/drivers/gpu/drm/exynos/exynos_drm_fimd.c
> +++ b/drivers/gpu/drm/exynos/exynos_drm_fimd.c
> @@ -1148,8 +1148,11 @@ static int fimd_bind(struct device *dev, struct de=
vice *master, void *data)
>  		ctx->crtc->pipe_clk =3D &ctx->dp_clk;
>  	}
> =20
> -	if (ctx->encoder)
> -		exynos_dpi_bind(drm_dev, ctx->encoder);
> +	if (ctx->encoder) {
> +		ret =3D exynos_dpi_bind(drm_dev, ctx->encoder);
> +		if (ret)
> +			return ret;
> +	}

[Severity: Medium]
Can this error return leave dangling ctx->drm_dev and ctx->crtc pointers
for fimd_irq_handler()?

fimd_probe() registers fimd_irq_handler() with devm_request_irq(), so the
handler stays active if component bind fails.  Earlier in fimd_bind(),
ctx->drm_dev and ctx->crtc are set, and returning here leaves them
populated while skipping fimd_clear_channels().

exynos_drm_bind() then frees ctx->crtc via drm_mode_config_cleanup() and
drm_dev via drm_dev_put().  Since fimd_irq_handler() only checks
!ctx->drm_dev before calling drm_crtc_handle_vblank(&ctx->crtc->base), a
later FIMD interrupt causes a use-after-free in hardirq context.

Resetting ctx->drm_dev and ctx->crtc on the error path (or only setting
ctx->drm_dev once bind succeeds) would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-drm-exynos=
-fimd-fixes-v1-0-0926487bf05e@gmail.com?part=3D2
