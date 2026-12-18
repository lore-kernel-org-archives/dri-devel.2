Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDD98606A33E
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:41:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NvA2YGSB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BC43D1138AE;
	Fri, 18 Dec 2026 16:41:47 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8330B1138AE
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 16:41:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3255B4385F;
 Fri, 18 Dec 2026 16:41:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9EE31F008B4;
 Fri, 18 Dec 2026 16:41:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797612101;
 bh=gW05o9OtaoAeYm9ERHXZjikvNXJ2WPY9Og7Wh+VxpG8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=NvA2YGSBlC06sKpmKHPGlMNw193ab0TJGiH64FtjCbjdm6NLJGUELtrRi224KoMQW
 tsIYk69G+4a9EbP5QcxwFpbIxqK8SM2LPfV1GRnCSv4VqDLl+r68CavQWZB0LZtMkI
 p/l9xrUwokmMB1jmQuoFRaIy6TtuN51RnS975NUVi23Sh1YZPAbiUG5VLTOb59PpWe
 cfDwuhLmZNWJ0OdoW7cIPntqEGq/Bn7dCB8C5UZ4oSQocWHtphrk6u3GfTVcHqdaTn
 0MGr/JLUFy6aBTvJQqLBDuImk/I866orxlsf1QXTiKAqQSlc/I/XGRu2OO46l3MWe7
 aaRLp+QCFzgPg==
Message-ID: <sashiko-outbox-278190@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 10/13] drm/tegra: Convert to use atomic versions of
 drm_encoder_helper_funcs
To: "Svyatoslav Ryhel" <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218162507.144870-11-clamor95@gmail.com>
References: <20261218162507.144870-1-clamor95@gmail.com>
 <20261218162507.144870-11-clamor95@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 16:41:40 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] drm/tegra: open-coded encoder-to-CRTC lookups duplicate DRM
  atomic helpers
- [Low] drm/tegra: incomplete atomic conversion in SOR enable helpers
--

commit a2f935011a987e6e60204b8284bd04ca1f162320
Author: Svyatoslav Ryhel <clamor95@gmail.com>

drm/tegra: Convert to use atomic versions of drm_encoder_helper_funcs

This commit converts the Tegra DSI, HDMI, RGB, and SOR encoders from
the legacy enable() and disable() encoder helper callbacks to
atomic_enable() and atomic_disable(), resolving the CRTC, mode, and
connector state from the atomic commit state.

> diff --git a/drivers/gpu/drm/tegra/dsi.c b/drivers/gpu/drm/tegra/dsi.c
> index 6d6adc485e51e..94406151ea2cd 100644
> --- a/drivers/gpu/drm/tegra/dsi.c
> +++ b/drivers/gpu/drm/tegra/dsi.c

[ ... ]

> @@ -855,14 +844,21 @@ static void tegra_dsi_unprepare(struct tegra_dsi *d=
si)
>  		dev_err(dsi->dev, "failed to suspend: %d\n", err);
>  }
> =20
> -static void tegra_dsi_encoder_disable(struct drm_encoder *encoder)
> +static void tegra_dsi_encoder_disable(struct drm_encoder *encoder,
> +				      struct drm_atomic_commit *comm_state)
>  {
>  	struct tegra_output *output =3D encoder_to_output(encoder);
> -	struct tegra_dc *dc =3D to_tegra_dc(encoder->crtc);
>  	struct tegra_dsi *dsi =3D to_dsi(output);
> +	struct drm_connector_state *conn_state;
> +	struct drm_connector *connector;
> +	struct tegra_dc *dc;
>  	u32 value;
>  	int err;
> =20
> +	connector =3D drm_atomic_get_old_connector_for_encoder(comm_state, enco=
der);
> +	conn_state =3D drm_atomic_get_old_connector_state(comm_state, connector=
);
> +	dc =3D to_tegra_dc(conn_state->crtc);

[Severity: Low]
Can this use drm_atomic_get_old_crtc_for_encoder() instead of open-coding
the encoder -> connector -> conn_state -> crtc lookup?

connector and conn_state are unused afterwards, and the core helper also
guards against a NULL connector or conn_state.  The same pattern appears
in tegra_hdmi_encoder_disable(), tegra_sor_hdmi_disable(), and
tegra_sor_dp_disable().

Similarly, tegra_hdmi_encoder_enable() and tegra_rgb_encoder_enable() only
fetch connector and conn_state to read conn_state->crtc and could use
drm_atomic_get_new_crtc_for_encoder().

[ ... ]

> diff --git a/drivers/gpu/drm/tegra/sor.c b/drivers/gpu/drm/tegra/sor.c
> index ebac9068b670f..8a4d5e30ea286 100644
> --- a/drivers/gpu/drm/tegra/sor.c
> +++ b/drivers/gpu/drm/tegra/sor.c

[ ... ]

> @@ -2244,22 +2251,30 @@ static void tegra_sor_hdmi_disable(struct drm_enc=
oder *encoder)
>  	host1x_client_suspend(&sor->client);
>  }
> =20
> -static void tegra_sor_hdmi_enable(struct drm_encoder *encoder)
> +static void tegra_sor_hdmi_enable(struct drm_encoder *encoder,
> +				  struct drm_atomic_commit *comm_state)
>  {
>  	struct tegra_output *output =3D encoder_to_output(encoder);
>  	unsigned int h_ref_to_sync =3D 1, pulse_start, max_ac;
> -	struct tegra_dc *dc =3D to_tegra_dc(encoder->crtc);
>  	struct tegra_sor_hdmi_settings *settings;
> +	struct drm_connector_state *conn_state;
>  	struct tegra_sor *sor =3D to_sor(output);
> +	struct drm_crtc_state *crtc_state;
> +	struct drm_connector *connector;
>  	struct tegra_sor_state *state;
>  	struct drm_display_mode *mode;
> +	struct tegra_dc *dc;
>  	unsigned long rate, pclk;
>  	unsigned int div, i;
>  	u32 value;
>  	int err;
> =20
> -	state =3D to_sor_state(output->connector.state);
> -	mode =3D &encoder->crtc->state->adjusted_mode;
> +	connector =3D drm_atomic_get_new_connector_for_encoder(comm_state, enco=
der);
> +	conn_state =3D drm_atomic_get_new_connector_state(comm_state, connector=
);
> +	crtc_state =3D drm_atomic_get_new_crtc_state(comm_state, conn_state->cr=
tc);
> +	dc =3D to_tegra_dc(conn_state->crtc);
> +	state =3D to_sor_state(conn_state);
> +	mode =3D &crtc_state->adjusted_mode;

[Severity: Low]
Should tegra_sor_mode_set() and tegra_sor_hdmi_scdc_start() also take the
atomic dc and mode from their callers, like tegra_dsi_configure() does?

Both helpers are only called from tegra_sor_hdmi_enable() and
tegra_sor_dp_enable(), which already resolve dc and mode from comm_state.
However, tegra_sor_mode_set() still reads sor->output.encoder.crtc and
tegra_sor_hdmi_scdc_start() reads encoder.crtc->state->adjusted_mode.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218162507.1448=
70-1-clamor95@gmail.com?part=3D10
