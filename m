Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4F3C606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 07:36:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SSVZ0h5r
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 21E9D10FB93;
	Tue, 15 Dec 2026 07:36:19 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4C54810E1E2
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 07:36:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0349F437B8;
 Tue, 15 Dec 2026 07:36:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E6481F00936;
 Tue, 15 Dec 2026 07:36:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797320172;
 bh=JvqZdihRdWprjYbFw6ZpHF8OhY7yAEH8MEqy3fD4b7k=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=SSVZ0h5rW8+6Up/PWzztTwFVNMH0WGJr/Z7JqVW0AFUXAN/AG+GsxGg0S7ly226q9
 D2i5dm3rdiECN2ek9BWk/gP/qsGNjY6lnZwik4dafMCTw4NKuZH71XvL5v96oCkrcp
 6o0FvqpQ2EBC2I3hwLrVU80gogHwOfQkdQkW45KRV0ZNHkW9np1m+jQhN1SSWMHEoP
 iDE29QeFCGOVVTbk1s41RYDygIA6Xk48yPRg9GG19bThY3EAjjHakDiVHYB8n07msP
 stRHwEj8vLYS14I05Y09IOjUjcuvevpGigt5gcDUepaRfcz6lokmy8KTPFZV8WLCvm
 Ye484hmXAO4qg==
Message-ID: <sashiko-outbox-270136@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] drm/exynos: hdmi: Convert hdmi_mode_fixup() to
 atomic_check
To: "Chen-Yu Tsai" <wenst@chromium.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261215072415.2975393-2-wenst@chromium.org>
References: <20261215072415.2975393-1-wenst@chromium.org>
 <20261215072415.2975393-2-wenst@chromium.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 07:36:09 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/exynos: hdmi: fallback in hdmi_atomic_check() desyncs PHY
  and CRTC
--

commit 5bc1ff2ec685c949b43d1985da7abc2fc097f2b9
Author: Chen-Yu Tsai <wenst@chromium.org>

drm/exynos: hdmi: Convert hdmi_mode_fixup() to atomic_check

This commit converts hdmi_mode_fixup() to an encoder .atomic_check()
callback, uses &hdata->connector directly instead of scanning
connector->encoder, and skips adjustment when neither mode_changed nor
connectors_changed is set.  It also calls drm_mode_set_crtcinfo() after
copying a fallback mode into adjusted_mode.

> diff --git a/drivers/gpu/drm/exynos/exynos_hdmi.c b/drivers/gpu/drm/exyno=
s/exynos_hdmi.c
> index ad36446c6bbb7..a961bf3718e34 100644
> --- a/drivers/gpu/drm/exynos/exynos_hdmi.c
> +++ b/drivers/gpu/drm/exynos/exynos_hdmi.c
> @@ -993,34 +993,24 @@ static int hdmi_create_connector(struct drm_encoder=
 *encoder)
>  	return ret;
>  }
> =20
> -static bool hdmi_mode_fixup(struct drm_encoder *encoder,
> -			    const struct drm_display_mode *mode,
> -			    struct drm_display_mode *adjusted_mode)
> +static int hdmi_atomic_check(struct drm_encoder *encoder,
> +			     struct drm_crtc_state *crtc_state,
> +			     struct drm_connector_state *conn_state)
>  {
> -	struct drm_device *dev =3D encoder->dev;
> -	struct drm_connector *connector;
> +	struct hdmi_context *hdata =3D encoder_to_hdmi(encoder);
> +	struct drm_display_mode *adjusted_mode =3D &crtc_state->adjusted_mode;
> +	struct drm_connector *connector =3D &hdata->connector;
>  	struct drm_display_mode *m;
> -	struct drm_connector_list_iter conn_iter;
>  	int mode_ok;
> =20
> -	drm_mode_set_crtcinfo(adjusted_mode, 0);
> -
> -	drm_connector_list_iter_begin(dev, &conn_iter);
> -	drm_for_each_connector_iter(connector, &conn_iter) {
> -		if (connector->encoder =3D=3D encoder)
> -			break;
> -	}
> -	if (connector)
> -		drm_connector_get(connector);
> -	drm_connector_list_iter_end(&conn_iter);
> +	if (!crtc_state->mode_changed && !crtc_state->connectors_changed)
> +		return 0;
> =20
> -	if (!connector)
> -		return true;
> +	drm_mode_set_crtcinfo(adjusted_mode, 0);
> =20
>  	mode_ok =3D hdmi_mode_valid(connector, adjusted_mode);
> -
>  	if (mode_ok =3D=3D MODE_OK)
> -		goto cleanup;
> +		return 0;
> =20
>  	/*
>  	 * Find the most suitable mode and copy it to adjusted_mode.
> @@ -1032,20 +1022,18 @@ static bool hdmi_mode_fixup(struct drm_encoder *e=
ncoder,
>  			DRM_INFO("desired mode doesn't exist so\n");
>  			DRM_INFO("use the most suitable mode among modes.\n");
> =20
> -			DRM_DEV_DEBUG_KMS(dev->dev,
> +			DRM_DEV_DEBUG_KMS(hdata->dev,
>  					  "Adjusted Mode: [%d]x[%d] [%d]Hz\n",
>  					  m->hdisplay, m->vdisplay,
>  					  drm_mode_vrefresh(m));
> =20
>  			drm_mode_copy(adjusted_mode, m);
> +			drm_mode_set_crtcinfo(adjusted_mode, 0);
>  			break;
>  		}
>  	}
> =20
> -cleanup:
> -	drm_connector_put(connector);
> -
> -	return true;
> +	return 0;
>  }

[Severity: Medium]
Can substituting a fallback mode into crtc_state->adjusted_mode here leave
the HDMI PHY and CRTC programmed for different modes?

Switching to &hdata->connector enables this fallback on initial modesets
too, and hdmi_atomic_check() returns 0 even if connector->modes has no
valid mode.  On a custom mode with an unsupported pixel clock,
adjusted_mode gets a fallback mode while crtc_state->mode stays unchanged.

hdmiphy_conf_apply() and the HDMI timing callbacks read crtc->state->mode
rather than adjusted_mode.  At commit time, hdmiphy_conf_apply() fails PHY
setup and PLL lock, while mixer_commit() and exynos_plane_mode_set() use
the fallback adjusted_mode, leaving the display pipeline out of sync.

Rejecting unsupported pixel clocks via an encoder .mode_valid callback or
returning -EINVAL from hdmi_atomic_check() would avoid committing a
mismatched state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215072415.2975=
393-1-wenst@chromium.org?part=3D1
