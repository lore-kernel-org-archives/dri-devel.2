Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61F47606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 21:22:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OuWKuzan
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A26AB10E9AB;
	Fri, 11 Dec 2026 21:21:57 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CA27A10E9EF
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 21:21:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0A8A960A8D
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 21:21:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A28DA1F01563;
 Fri, 11 Dec 2026 21:21:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797024110;
 bh=0FOlks56kPqzixdwbvxZVhqHi9r8JLFmh7QqWQ1/FNc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=OuWKuzansFpAaJPrHchMMhEiJVoaxCBSdAy8qLwQkdUjwAls5ilOw6IIk7j8OSV+k
 XO8qCeCC9Fbd3SPIupEqcjFDxmRKQ6IljMc1lApkSwmeWDxjWLiHvEC+Ngy7Z4QVMm
 3udVYlHLOGEsRSHxuZWb+byKONPJ42NAcgjTD2BDwnGZPpraH7bXs2eTJe5FfUe5o6
 MnakpLcdxPEYbcxdWjxG23Bcq1zPand07q7O0QdCJluHZiHQnJGKYXrXotKQ2Jtgqw
 ouuy6t5rS+ZRbOHei3sA11G6pee/ZByVsLLu0BTCA/N2M59Yg7FTNMZCxS4qETvzpg
 RWG5YB7OadG/g==
Message-ID: <sashiko-outbox-264616@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 25/30] drm/tidss: encoder: Implement
 atomic_sro_get_current_crtc
To: "Maxime Ripard" <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261211-drm-state-readout-v11-25-7f0b26824fa4@kernel.org>
References: <20261211-drm-state-readout-v11-0-7f0b26824fa4@kernel.org>
 <20261211-drm-state-readout-v11-25-7f0b26824fa4@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 21:21:50 +0000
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
- [Medium] drm/tidss: tidss_encoder_get_current_crtc() ignores video
  port enable state
--

commit 6a10efa0767ccb8d9b5bdae8aa7f18328a4159b0
Author: Maxime Ripard <mripard@kernel.org>

drm/tidss: encoder: Implement atomic_sro_get_current_crtc

This commit implements the atomic_sro_get_current_crtc callback for tidss
encoders by returning the single CRTC matching encoder->possible_crtcs.

> diff --git a/drivers/gpu/drm/tidss/tidss_encoder.c b/drivers/gpu/drm/tids=
s/tidss_encoder.c
> index 5034e601ac86b..1ca054a3cd878 100644
> --- a/drivers/gpu/drm/tidss/tidss_encoder.c
> +++ b/drivers/gpu/drm/tidss/tidss_encoder.c
> @@ -123,7 +123,22 @@ static const struct drm_bridge_funcs tidss_bridge_fu=
ncs =3D {
>  	.atomic_sro_compare_state	=3D drm_atomic_helper_bridge_compare_state,
>  };
> =20
> +static struct drm_crtc *tidss_encoder_get_current_crtc(struct drm_encode=
r *encoder)
> +{
> +	struct drm_crtc *crtc;
> +
> +	WARN_ON(hweight32(encoder->possible_crtcs) > 1);
> +
> +	drm_for_each_crtc(crtc, encoder->dev) {
> +		if (encoder->possible_crtcs =3D=3D (1 << drm_crtc_index(crtc)))
> +			return crtc;
> +	}
> +
> +	return NULL;
> +}
> +
>  static const struct drm_encoder_funcs tidss_encoder_funcs =3D {
> +	.atomic_sro_get_current_crtc =3D tidss_encoder_get_current_crtc,
>  	.destroy =3D drm_encoder_cleanup,
>  };

[Severity: Medium]
Should tidss_encoder_get_current_crtc() check whether the CRTC's DISPC video
port is enabled before returning it?

drm_encoder_funcs.atomic_sro_get_current_crtc is documented to return the
CRTC only when enabled, and NULL otherwise.  If firmware leaves a bridge
enabled while the DISPC video port is disabled, tidss_crtc_readout_state()
leaves crtc_state->enable false, yet this still returns the CRTC.

Callers like tidss_oldi_bridge_connector_readout() (commit "drm/tidss: oldi:
Implement hardware state readout") rely on NULL to abort with -ENODEV.  With
a non-NULL CRTC, readout binds the connector to a disabled CRTC and later
atomic commits fail with -EINVAL in drm_atomic_helper_check_modeset().

Checking dispc_vp_is_enabled() under tidss_runtime_get() and
tidss_runtime_put(), as tidss_crtc_readout_state() does, would satisfy the
callback contract.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-drm-state-=
readout-v11-0-7f0b26824fa4@kernel.org?part=3D25
