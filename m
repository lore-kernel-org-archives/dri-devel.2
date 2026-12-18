Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1DA6606A33F
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:41:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OvxoJUPQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0D7BB1138AD;
	Fri, 18 Dec 2026 16:41:43 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B64831138AD
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 16:41:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B028060606;
 Fri, 18 Dec 2026 16:41:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 342BE1F000DB;
 Fri, 18 Dec 2026 16:41:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797612095;
 bh=NPZrP4QklWx6zjb4Sn9XKpms3lLwgky15DQZbVpYSa0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=OvxoJUPQ+WS5Qn3htyL1YMWSq69o5e3LVBYjf92+qi86WmlUBAkU3P1YV+rE1IgrB
 NO2Kc62Vfxmgno7mhkuoYwAhEQdEokHyIS+03e6aw7L1dieElyunlHsYM4WnxF7T4I
 i2L6K/gzI7tJnEOoEYukPd/+kFsmxDVfCwepM1xNvuHyBPDXPIaDlBgCGci0xrNZs6
 fOIwGmCP0eyxISUhkHId0d287Xqud6UVM6LKY76VUw6L9/UUI78tZNplB2qKtOnwNR
 rLXp6nARua4GZnT0z9EVzx+auPR3FCnjv223qrVaWr42HyDl3l6A/+ys7wlrspyZVO
 0MOYY2w/USpxw==
Message-ID: <sashiko-outbox-278189@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 11/13] drm/tegra: rgb: Parameterize configuration
 based on bus flags and bus width
To: "Svyatoslav Ryhel" <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218162507.144870-12-clamor95@gmail.com>
References: <20261218162507.144870-1-clamor95@gmail.com>
 <20261218162507.144870-12-clamor95@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 16:41:34 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/tegra: rgb: tegra_rgb_encoder_enable() ignores bridge
  timings bus flags
- [Low] drm/tegra: rgb: commit message claims 24-bit default while code
  uses 18 bits
- [Low] drm/tegra: rgb: WARN() used for invalid DT bus-width in
  tegra_dc_rgb_probe()
--

commit 442a6d12c7cf62fb62ab4bbb20318235b5143e5f
Author: Svyatoslav Ryhel <clamor95@gmail.com>

drm/tegra: rgb: Parameterize configuration based on bus flags and bus width

This commit reads the RGB endpoint bus-width property during probe to
configure base_color_size and programs pixel clock sample edge and DE
polarities from bridge bus flags in tegra_rgb_encoder_enable().

> Read the RGB endpoint bus-width property during probe (defaulting to 24
> bits) to configure base_color_size for 16-, 18-, or 24-bit output,
> returning -EINVAL on unsupported widths.

[Severity: Low]
The commit message says bus-width defaults to 24 bits, while the code
defines TEGRA_DEFAULT_BUS_WIDTH as 18 (mapping to BASE_COLOR_SIZE_666).
Should the commit message be updated to say 18 bits?

> diff --git a/drivers/gpu/drm/tegra/rgb.c b/drivers/gpu/drm/tegra/rgb.c
> index aed9705dbf53c..5b173295b7818 100644
> --- a/drivers/gpu/drm/tegra/rgb.c
> +++ b/drivers/gpu/drm/tegra/rgb.c

[ ... ]

> @@ -117,12 +124,32 @@ static void tegra_rgb_encoder_enable(struct drm_enc=
oder *encoder,
>  	crtc_state =3D drm_atomic_get_new_crtc_state(state, conn_state->crtc);
>  	mode =3D &crtc_state->adjusted_mode;
> =20
> +	/*
> +	 * Read bus flags from the new bridge state during enable so hardware
> +	 * polarity registers are programmed alongside the atomic commit state.
> +	 */
> +	bridge_state =3D drm_atomic_get_new_bridge_state(state, output->bridge);
> +	if (bridge_state)
> +		bus_flags =3D bridge_state->input_bus_cfg.flags;
> +
> +	if (!bus_flags && output->bridge && output->bridge->timings)
> +		bus_flags =3D output->bridge->timings->input_bus_flags;

[Severity: Medium]
Does gating output->bridge->timings->input_bus_flags on !bus_flags
ignore bridge input timings when a downstream panel sets any bus flag?

drm_atomic_bridge_propagate_bus_flags() copies
connector->display_info.bus_flags into bridge_state->input_bus_cfg.flags
without reading bridge->timings->input_bus_flags.

For a bridge without atomic_check like lvds-codec paired with panel-lvds,
the panel always sets a data-order bit so bus_flags is non-zero and the
fallback is skipped.  A DT pclk-sample =3D <0> setting is then dropped and
DC_COM_PIN_OUTPUT_POLARITY(1) gets the posedge default instead.

[ ... ]

> @@ -247,6 +295,27 @@ int tegra_dc_rgb_probe(struct tegra_dc *dc)
>  	rgb->output.of_node =3D np;
>  	rgb->dc =3D dc;
> =20
> +	ep =3D of_graph_get_endpoint_by_regs(np, -1, -1);
> +	if (ep) {
> +		of_property_read_u32(ep, "bus-width", &bus_width);
> +		of_node_put(ep);
> +	}
> +
> +	switch (bus_width) {
> +	case 16:
> +		rgb->base_color_size =3D BASE_COLOR_SIZE_565;
> +		break;
> +	case 18:
> +		rgb->base_color_size =3D BASE_COLOR_SIZE_666;
> +		break;
> +	case 24:
> +		rgb->base_color_size =3D BASE_COLOR_SIZE_888;
> +		break;
> +	default:
> +		WARN(1, "%u bus width not supported\n", bus_width);
> +		return -EINVAL;
> +	}

[Severity: Low]
Should this use dev_err(dc->dev, ...) instead of WARN(1, ...)?

bus_width comes from the Device Tree, so an unsupported value would
trigger a kernel warning stack trace, set TAINT_WARN, and panic systems
running with panic_on_warn=3D1 instead of failing probe cleanly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218162507.1448=
70-1-clamor95@gmail.com?part=3D11
