Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82941606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 22:11:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k2K9oLME
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E349310E42B;
	Fri, 11 Dec 2026 22:11:34 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A0A1810E3B9
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 22:11:28 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 321AC4054C
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 22:11:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 023D11F01563;
 Fri, 11 Dec 2026 22:11:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797027088;
 bh=q+VHUlBxhXg9vBe7vT3yUkZ0CxXBmkouTBt7PGMZBRA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=k2K9oLMERUEAET6RYe/gt7udJQLnNEbABtVe51q/wjY+/wmDLMOhJowACHUo3rqkO
 xyBKUvaILiLqJSLYUGVmiMEh959es+c6D7hel0+uXXTSjVAoHyz9FDY/sa0CZDZPQy
 G81cBtdA+5diDqTfMrvjC53GLY6VKseCrAzTGhQVkHnpCW7m2+ytL/VSVwKF99mpJ9
 b5s32ZXhhy26XaYM0+0jCkf3Ak87lOxtUb9l6bshhOe628iaFmrEdiEnweZ08h+zQK
 BFGqLdw2L2b/hTgNvwtEAZdQF/maSMsOGn/niYNJULVfDCS3jYYXXJA/pGltrTCSqP
 7NbSwNQHfWwhw==
Message-ID: <sashiko-outbox-264659@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH DO NOT MERGE v11 29/30] drm/tidss: oldi: Implement
 hardware state readout
To: "Maxime Ripard" <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261211-drm-state-readout-v11-29-7f0b26824fa4@kernel.org>
References: <20261211-drm-state-readout-v11-0-7f0b26824fa4@kernel.org>
 <20261211-drm-state-readout-v11-29-7f0b26824fa4@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 22:11:27 +0000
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

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] drm/tidss: unchecked tidss_runtime_get() in
  tidss_oldi_read_config()
- [Medium] drm/tidss: connector readout binds inactive CRTC when
  OLDI_ENABLE set
- [Medium] drm/tidss: OLDI readout omits link-mode validation against
  link_type
- [Medium] drm/tidss: OLDI readout ignores OLDI_PD_CTRL IO and bandgap
  power state
- [Medium] drm/tidss: tidss_oldi_atomic_check() misses mode_changed on
  bus change
- [Low] drm/tidss: commit message falsely claims AM65x uses tidss_oldi
  bridge
- [Low] drm/tidss: unused bitfield.h and drm_panel.h includes in
  tidss_oldi.c
--

commit 6e9e4a87ce1ec7f7d7a4ffccaf99fb242aebfefe
Author: Maxime Ripard <mripard@kernel.org>

drm/tidss: oldi: Implement hardware state readout

This commit implements the atomic state readout and connector readout hooks
for the tidss OLDI bridge driver and wires up bridge state comparison.

> On the AM65x and the AM625, an OLDI transmitter sits between a video
> port and the panel or the bridge it drives.

[Severity: Low]
Does AM65x actually use the tidss_oldi bridge?

In tidss_kms.c:tidss_is_dpi_output(), AM65x models the OLDI TX as part of
the DSS itself on VP0 with no oldi-transmitters DT node, so
tidss_oldi_init() returns early there and AM65x OLDI readout is handled in
tidss_dispc.c:dispc_vp_get_bus_format() instead.

> diff --git a/drivers/gpu/drm/tidss/tidss_oldi.c b/drivers/gpu/drm/tidss/t=
idss_oldi.c
> index f767b0c115ac3..0ad4ef34ba640 100644
> --- a/drivers/gpu/drm/tidss/tidss_oldi.c
> +++ b/drivers/gpu/drm/tidss/tidss_oldi.c
> @@ -5,6 +5,7 @@
>   * Aradhya Bhatia <a-bhatia1@ti.com>
>   */
> =20
> +#include <linux/bitfield.h>
>  #include <linux/clk.h>
>  #include <linux/of.h>
>  #include <linux/of_graph.h>
> @@ -13,8 +14,12 @@
>  #include <linux/regmap.h>
> =20
>  #include <drm/drm_atomic_helper.h>
> +#include <drm/drm_atomic_state_readout.h>
> +#include <drm/drm_atomic_state_readout_helper.h>
>  #include <drm/drm_bridge.h>
> +#include <drm/drm_connector.h>
>  #include <drm/drm_of.h>
> +#include <drm/drm_panel.h>

[Severity: Low]
Neither linux/bitfield.h nor drm/drm_panel.h is used in tidss_oldi.c; both
includes can be dropped.

[ ... ]

> @@ -350,6 +355,154 @@ tidss_oldi_mode_valid(struct drm_bridge *bridge,
>  	return MODE_OK;
>  }
> =20
> +static u32 tidss_oldi_read_config(struct tidss_oldi *oldi)
> +{
> +	u32 cfg;
> +
> +	tidss_runtime_get(oldi->tidss);
> +	cfg =3D tidss_get_oldi_config(oldi->tidss, oldi->parent_vp);
> +	tidss_runtime_put(oldi->tidss);
> +
> +	return cfg;
> +}

[Severity: Medium]
Can tidss_runtime_get() fail here and leave the DSS suspended for the MMIO
read?

tidss_runtime_get() wraps pm_runtime_resume_and_get(), which drops its usage
reference on error. Ignoring a negative return both reads
DISPC_VP_DSS_OLDI_CFG while the DSS is powered down and underflows the
runtime PM usage count in the unconditional tidss_runtime_put() call.

Returning an error from tidss_oldi_read_config() and passing cfg out via a
pointer (matching tidss_plane_atomic_readout_state()) would let callers
abort readout on resume failure.

> +static int
> +tidss_oldi_bridge_readout_state(struct drm_bridge *bridge,
> +				struct drm_atomic_sro_state *state,
> +				struct drm_bridge_state *bridge_state,
> +				struct drm_crtc_state *crtc_state,
> +				struct drm_connector_state *conn_state)
> +{
> +	struct tidss_oldi *oldi =3D drm_bridge_to_tidss_oldi(bridge);
> +	const struct oldi_bus_format *bus_fmt =3D NULL;
> +	unsigned int i;
> +	u32 cfg, map, flags;
> +
> +	cfg =3D tidss_oldi_read_config(oldi);
> +
> +	/* The transmitter is off, there is nothing to read out. */
> +	if (!(cfg & OLDI_ENABLE))
> +		return 0;

[Severity: Medium]
Should readout also check OLDI_PD_CTRL through oldi->io_ctrl?

tidss_oldi_atomic_pre_enable() enables the PHY by clearing the active-low
lane and bandgap power-down bits in OLDI_PD_CTRL via tidss_oldi_tx_power().
If firmware sets OLDI_ENABLE while leaving those power-down bits asserted,
both tidss_oldi_bridge_readout_state() and
tidss_oldi_bridge_connector_readout() treat the transmitter as active, so
fastboot skips tidss_oldi_atomic_pre_enable() and leaves the display blank.

> +	/*
> +	 * The most significant bit of the data mapping field carries
> +	 * the dual-link flag rather than the LVDS mapping: mask it out
> +	 * before looking for the bus format the mapping corresponds
> +	 * to.
> +	 */
> +	map =3D cfg & (OLDI_MAP & ~BIT(3));

[Severity: Medium]
Should the link-mode bits in cfg be validated against oldi->link_type?

tidss_oldi_config() programs BIT(3), OLDI_DUALMODESYNC, and OLDI_CLONE_MODE
according to oldi->link_type (with OLDI_MASTERSLAVE and OLDI_SRC cleared).
Masking BIT(3) out without checking those bits lets readout succeed when
firmware configured a mismatched or unsupported link mode, causing fastboot
to skip reprogramming. If firmware left dual-link enabled on a single-link
DT setup, a later tidss_oldi_atomic_post_disable() will also leave the
companion lane powered on. Returning -EINVAL on mismatch would fall back to
a regular reset.

[ ... ]

> +	bridge_state->input_bus_cfg.format =3D bus_fmt->input_bus_fmt;
> +	bridge_state->output_bus_cfg.format =3D bus_fmt->bus_fmt;

[ ... ]

> +	flags =3D conn_state->connector->display_info.bus_flags;
> +
> +	if (cfg & OLDI_DEPOL) {
> +		flags &=3D ~DRM_BUS_FLAG_DE_HIGH;
> +		flags |=3D DRM_BUS_FLAG_DE_LOW;
> +	} else if (flags & DRM_BUS_FLAG_DE_LOW) {
> +		flags &=3D ~DRM_BUS_FLAG_DE_LOW;
> +		flags |=3D DRM_BUS_FLAG_DE_HIGH;
> +	}
> +
> +	bridge_state->output_bus_cfg.flags =3D flags;
> +
> +	flags &=3D ~(DRM_BUS_FLAG_PIXDATA_SAMPLE_NEGEDGE |
> +		   DRM_BUS_FLAG_SYNC_SAMPLE_NEGEDGE);
> +	flags |=3D DRM_BUS_FLAG_PIXDATA_SAMPLE_POSEDGE |
> +		 DRM_BUS_FLAG_SYNC_SAMPLE_POSEDGE;
> +	bridge_state->input_bus_cfg.flags =3D flags;
> +
> +	return 0;
> +}

[Severity: Medium]
Will a first commit that changes only the LVDS mapping or DE polarity
trigger a modeset to reprogram the OLDI?

If firmware leaves the pipeline active at the panel's native timings with a
different mapping (for example JEIDA instead of SPWG) or inverted
OLDI_DEPOL, drm_atomic_bridge_chain_check() updates bridge_state to the
panel's negotiated format and flags, but tidss_oldi_atomic_check() never
compares old and new bridge state to set crtc_state->mode_changed.
tidss_oldi_atomic_pre_enable() is then skipped, leaving DISPC_VP_DSS_OLDI_C=
FG
misprogrammed and causing a readout comparison mismatch.

> +static int
> +tidss_oldi_bridge_connector_readout(struct drm_bridge *bridge,
> +				    struct drm_atomic_sro_state *state,
> +				    struct drm_connector_state *conn_state)
> +{
> +	struct tidss_oldi *oldi =3D drm_bridge_to_tidss_oldi(bridge);
> +	struct drm_connector *connector =3D conn_state->connector;
> +	struct drm_crtc_state *crtc_state;
> +	struct drm_encoder *encoder;
> +	struct drm_crtc *crtc;
> +
> +	/* The transmitter is off, there is nothing to read out. */
> +	if (!(tidss_oldi_read_config(oldi) & OLDI_ENABLE))
> +		return 0;
> +
> +	encoder =3D bridge->encoder;
> +	if (!encoder->funcs || !encoder->funcs->atomic_sro_get_current_crtc)
> +		return -ENODEV;
> +
> +	crtc =3D encoder->funcs->atomic_sro_get_current_crtc(encoder);
> +	if (!crtc)
> +		return -ENODEV;
> +
> +	crtc_state =3D drm_atomic_sro_get_crtc_state(state, crtc);
> +	if (!crtc_state)
> +		return -ENODEV;
> +
> +	crtc_state->encoder_mask |=3D drm_encoder_mask(encoder);
> +	crtc_state->connector_mask |=3D drm_connector_mask(connector);
> +
> +	/*
> +	 * drm_atomic_set_crtc_for_connector() takes a connector
> +	 * reference when setting the crtc pointer, which is later
> +	 * released by __drm_atomic_helper_connector_destroy_state().
> +	 * The readout bypasses that path, so take the reference
> +	 * explicitly.
> +	 */
> +	drm_connector_get(connector);
> +	conn_state->crtc =3D crtc;
> +	conn_state->best_encoder =3D encoder;
> +
> +	return 0;
> +}

[Severity: Medium]
Can this bind the connector to an inactive CRTC if firmware left
OLDI_ENABLE set while the video port is disabled?

Because tidss_encoder_get_current_crtc() returns the statically wired CRTC
from possible_crtcs, skipping a check on crtc_state->active leaves
crtc_state->enable false while crtc_state->connector_mask and
conn_state->crtc are populated. Subsequent atomic commits on that CRTC will
then fail with -EINVAL in drm_atomic_helper_check_modeset() on the
enabled/connectors mismatch check.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-drm-state-=
readout-v11-0-7f0b26824fa4@kernel.org?part=3D29
