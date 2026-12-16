Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C138606A324
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 14:57:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kMt14bz0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D726910E986;
	Wed, 16 Dec 2026 14:57:11 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8145F10E986
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 14:57:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C6160624FB;
 Wed, 16 Dec 2026 14:57:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 603A81F01566;
 Wed, 16 Dec 2026 14:57:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797433025;
 bh=pvI/obbkwZejVYiC2x57Qnyx+V9LracmTYE88qrqbm0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=kMt14bz0bfrntdQZaw9ProIK0Y9+DXxHU2IKYjRSEVxO9Q/HmhqqFLJwHC9xIY8A4
 hUdLFm8IXpY6wKhj0pCX8OXo2zRPIpo+el7tNacYtri6Wfht9lSTvf12A6Z4j0jkra
 cZY09mVXRnFhmRTkRuXp1NKn3EkL0TQwTOPmJ+G/gS9LRcyuHCsWA/dByvqVE9fA7b
 TYzA+01RG+/WC2hd9JDYRY0HtQCUFlZIzLp4ZcLDpOPNRNkFaxIB6lFx2xWUTjj7Uw
 Rfg8GdIoFSsRrEWfSL3z+Z2c1qAQO7ayK+p/JUVrHhRUqhO8Uz0v57AcOtEmJgiwKV
 96r7e+g4ALxtQ==
Message-ID: <sashiko-outbox-273256@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 02/11] drm/exynos: dpi: set the panel orientation on
 the connector
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, linux-sunxi@lists.linux.dev
In-Reply-To: <20261216-drm-panel-orientation-v2-2-10f900a0d5c8@oss.qualcomm.com>
References: <20261216-drm-panel-orientation-v2-0-10f900a0d5c8@oss.qualcomm.com>
 <20261216-drm-panel-orientation-v2-2-10f900a0d5c8@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 14:57:04 +0000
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
- [Medium] drm/exynos: missing drm_connector_cleanup() in
  exynos_dpi_create_connector()
--

commit 7389f031041f3866de0153685c6384cf9fe02c7a
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

drm/exynos: dpi: set the panel orientation on the connector

This commit calls drm_connector_set_orientation_from_panel() in
exynos_dpi_create_connector() so the panel orientation is configured on
the DPI connector during creation.

> diff --git a/drivers/gpu/drm/exynos/exynos_drm_dpi.c b/drivers/gpu/drm/ex=
ynos/exynos_drm_dpi.c
> index 69e945290096d..678912d2a052f 100644
> --- a/drivers/gpu/drm/exynos/exynos_drm_dpi.c
> +++ b/drivers/gpu/drm/exynos/exynos_drm_dpi.c
> @@ -109,6 +109,13 @@ static int exynos_dpi_create_connector(struct drm_en=
coder *encoder)
>  	}
>
>  	drm_connector_helper_add(connector, &exynos_dpi_connector_helper_funcs);
> +
> +	ret =3D drm_connector_set_orientation_from_panel(connector, ctx->panel);
> +	if (ret) {
> +		DRM_DEV_ERROR(ctx->dev, "failed to set panel orientation\n");
> +		return ret;
> +	}

[Severity: Medium]
Should this call drm_connector_cleanup(connector) before returning?

drm_connector_init() has already added the connector to
mode_config.connector_list, and exynos_dpi_bind() only cleans up the
encoder on error.

Because decon_bind() and fimd_bind() ignore the return value of
exynos_dpi_bind(), a failure here leaves an orphaned, encoderless
connector registered on the DRM device.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-drm-panel-=
orientation-v2-0-10f900a0d5c8@oss.qualcomm.com?part=3D2
