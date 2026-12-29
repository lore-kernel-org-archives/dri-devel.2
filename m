Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF315606A684
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 16:51:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HUFnRwHl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D787210E6EC;
	Tue, 29 Dec 2026 16:51:44 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7A44210E6EC
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 16:51:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 340DC44556;
 Tue, 29 Dec 2026 16:51:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0456D1F000DA;
 Tue, 29 Dec 2026 16:51:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798563098;
 bh=YC6KXWfESvSRKcNQtmIlNhY5DiMylogUpCCDfqjbJ7I=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=HUFnRwHlr2VWWmAi4bj3BXOT1n1s9ArLVg9He6/vXE++DnlHGIAAzNp7BN723+2tB
 88Eib25B3OdCP99W290kEVJG2rpO03CmtzJ6KdwihZbQ+jqbId6ekyP0rlbX287PBu
 ZpEZGYK2jIXKcuL3o6lhWSQGV73gySfME/PAvn93MfKND66Q/KP1TwI9kfOYrXlvqq
 uPHpdNkA5ctrZy6YhU8H8uEDj64ypoiAA7FyGACxLUIf9sm4r3PiLFzgjcR93xeO90
 GEk5s85l9rRzsSs3e0fAdXwdOU1M9MMUCgyIS5bRXTvjJFQf/p9mVa+twsBha5O6Ca
 luUQOF18paYfA==
Message-ID: <sashiko-outbox-291852@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 4/6] drm/bridge: fsl-ldb: Implement hw state readout
To: "Dario Binacchi" <dario.binacchi@amarulasolutions.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261229163429.400131-5-dario.binacchi@amarulasolutions.com>
References: <20261229163429.400131-1-dario.binacchi@amarulasolutions.com>
 <20261229163429.400131-5-dario.binacchi@amarulasolutions.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 16:51:37 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] drm/bridge: fsl-ldb: unpowered syscon MMIO read in
  fsl_ldb_readout_state()
- [Medium] drm/bridge: fsl-ldb: missing DRM SRO headers and vtable ops
  break build
- [Medium] drm/bridge: fsl-ldb: fsl_ldb_readout_state() skips LVDS_CTRL
  PHY checks
- [Medium] drm/bridge: fsl-ldb: fsl_ldb_readout_state() skips DI-select
  and VSYNC bits
- [Medium] drm/bridge: fsl-ldb: fsl_ldb_readout_state() ignores
  dual-link CH1 format
- [Medium] drm/bridge: fsl-ldb: fsl_ldb_readout_state() skips LDB clock
  rate checks
- [Medium] drm/bridge: fsl-ldb: fsl_ldb_readout_state() misreads bus
  flags directly
- [Medium] drm/bridge: fsl-ldb: clock leak if probe fails after
  fsl_ldb_install_state()
- [Medium] drm/bridge: fsl-ldb: unchecked clk_prepare_enable() in
  fsl_ldb_install_state()
--

commit b9891097adc3cb34682e41508ebfb2d687aa203e
Author: Dario Binacchi <dario.binacchi@amarulasolutions.com>

drm/bridge: fsl-ldb: Implement hw state readout

This commit adds hardware state readout and installation callbacks to the
Freescale LDB bridge driver so the first modeset can be skipped when the
bootloader has already configured the display.

> diff --git a/drivers/gpu/drm/bridge/fsl-ldb.c b/drivers/gpu/drm/bridge/fs=
l-ldb.c
> index 3ac9fbc46343d..5e37586de988d 100644
> --- a/drivers/gpu/drm/bridge/fsl-ldb.c
> +++ b/drivers/gpu/drm/bridge/fsl-ldb.c
> @@ -13,6 +13,8 @@
>  #include <linux/regmap.h>
> =20
>  #include <drm/drm_atomic_helper.h>
> +#include <drm/drm_atomic_state_readout.h>
> +#include <drm/drm_atomic_state_readout_helper.h>
>  #include <drm/drm_bridge.h>
>  #include <drm/drm_of.h>

[Severity: Medium]
Do these headers and the DRM atomic state readout APIs exist in this tree?

Neither drm/drm_atomic_state_readout.h nor
drm/drm_atomic_state_readout_helper.h is present in include/drm/, and
include/drm/drm_bridge.h does not declare struct drm_atomic_sro_state,
the .atomic_sro_* drm_bridge_funcs hooks, or
drm_atomic_helper_bridge_compare_state.  This breaks compilation whenever
CONFIG_DRM_FSL_LDB is enabled.

[ ... ]

> +static int fsl_ldb_readout_state(struct drm_bridge *bridge,
> +				 struct drm_atomic_sro_state *state,
> +				 struct drm_bridge_state *bridge_state,
> +				 struct drm_crtc_state *crtc_state,
> +				 struct drm_connector_state *conn_state)

[Severity: Medium]
Should fsl_ldb_readout_state() also verify that fsl_ldb->clk is enabled
and running at the expected serial link frequency?

fsl_ldb_atomic_enable() sets fsl_ldb->clk to
fsl_ldb_link_frequency(fsl_ldb, mode->clock) (7x the pixel clock in
single-link mode, 3.5x in dual-link mode), while fsl_ldb_install_state()
only calls clk_prepare_enable().  If the bootloader leaves LDB_CTRL
enabled with the clock off or at the wrong rate, readout succeeds and
skips clk_set_rate(), leaving the LVDS serializer misclocked.

[ ... ]

> +	ret =3D regmap_read(fsl_ldb->regmap, fsl_ldb->devdata->ldb_ctrl, &reg);
> +	if (ret)
> +		return ret;

[Severity: High]
Is the parent syscon power domain guaranteed to be powered on when
regmap_read() accesses ldb_ctrl here?

fsl_ldb->regmap comes from syscon_node_to_regmap(dev->of_node->parent),
which creates the regmap with a NULL device pointer and cannot
runtime-resume the parent power domain.  During readout,
lcdif_crtc_readout_state() and lcdif_plane_primary_readout_state() both
call pm_runtime_put_sync(drm->dev) before returning, which lets the media
blk-ctrl domain power off on i.MX8MP and i.MX93 (and imx95_bc_probe()
suspends lvds_csr in IMX94_PD_DISPLAY on i.MX94).

Reading LDB_CTRL while that domain is powered down can trigger an external
abort, a bus hang, or read reset-cleared zeros that break state readout.

> +
> +	mask =3D LDB_CTRL_CH0_ENABLE | LDB_CTRL_CH1_ENABLE | LDB_CTRL_SPLIT_MOD=
E;
> +	enabled =3D (fsl_ldb->ch0_enabled ? LDB_CTRL_CH0_ENABLE : 0) |
> +		  (fsl_ldb->ch1_enabled ? LDB_CTRL_CH1_ENABLE : 0) |
> +		  (fsl_ldb_is_dual(fsl_ldb) ? LDB_CTRL_SPLIT_MODE : 0);
> +
> +	/* The pipeline is active but the LVDS channels are not */
> +	if ((reg & mask) !=3D enabled)
> +		return -EINVAL;

[Severity: Medium]
On SoCs where devdata->single_ctrl_reg is false (i.MX8MP, i.MX93, i.MX94),
should fsl_ldb_readout_state() also read and validate devdata->lvds_ctrl?

fsl_ldb_atomic_enable() programs LVDS_CTRL_VBG_EN, LVDS_CTRL_CH0_EN and
LVDS_CTRL_CH1_EN, LVDS_CTRL_HS_EN (when use_termination_resistor is set),
and clears the active-low LVDS_CTRL_LVDS_EN disable bit on i.MX93 and
i.MX94.  Without checking lvds_ctrl, readout can succeed while the analog
LVDS PHY is powered down or missing termination, leaving the display blank
until a later modeset.

[Severity: Medium]
Does mask omit LDB_CTRL_CH0_DI_SELECT and LDB_CTRL_CH1_DI_SELECT, and
should readout also verify LDB_CTRL_DI0_VSYNC_POLARITY and
LDB_CTRL_DI1_VSYNC_POLARITY?

Each channel mode in LDB_CTRL is a 2-bit field whose upper bit selects
DI1, and fsl_ldb_atomic_enable() clears both DI_SELECT bits while setting
the VSYNC polarity bits from mode->flags.  If the bootloader left a
channel routed to DI1 or VSYNC polarity mismatched with
crtc_state->adjusted_mode.flags, readout accepts the state and skips
reprogramming, leaving the display blank or out of sync.

> +
> +	if (fsl_ldb->ch0_enabled) {
> +		lvds_format_24bpp =3D reg & LDB_CTRL_CH0_DATA_WIDTH;
> +		lvds_format_jeida =3D reg & LDB_CTRL_CH0_BIT_MAPPING;
> +	} else {
> +		lvds_format_24bpp =3D reg & LDB_CTRL_CH1_DATA_WIDTH;
> +		lvds_format_jeida =3D reg & LDB_CTRL_CH1_BIT_MAPPING;
> +	}

[Severity: Medium]
In dual-link mode, does this skip validating the channel 1 data-width and
bit-mapping bits?

When both ch0_enabled and ch1_enabled are true, only the ch0_enabled
branch runs, so an inconsistent LDB_CTRL_CH1_DATA_WIDTH or
LDB_CTRL_CH1_BIT_MAPPING left by the bootloader is accepted instead of
returning -EINVAL, corrupting odd/even pixel bit packing.

[ ... ]

> +	/* Rebuild the rest of the configuration the atomic helpers negotiate */
> +	bridge_state->output_bus_cfg.flags =3D info->bus_flags;
> +	bridge_state->input_bus_cfg.format =3D MEDIA_BUS_FMT_RGB888_1X24;
> +	bridge_state->input_bus_cfg.flags =3D info->bus_flags;

[Severity: Medium]
Can copying conn_state->connector->display_info.bus_flags directly here
diverge from what drm_atomic_bridge_propagate_bus_flags() negotiates?

fsl_ldb_probe() requires a non-NULL next_bridge, so fsl-ldb is never the
last bridge in the chain.  drm_atomic_bridge_propagate_bus_flags()
propagates next_bridge_state->input_bus_cfg.flags (or 0 if next_bridge has
no atomic state) rather than conn->display_info.bus_flags.  In addition,
lcdif_load() calls drm_mode_config_create_initial_state() before
get_modes() runs, so panel drivers such as panel-lvds have not yet
populated display_info.bus_flags.  A mismatch breaks bridge state
comparison and defeats skipping the first modeset.

[ ... ]

> +static void fsl_ldb_install_state(struct drm_bridge *bridge,
> +				  struct drm_bridge_state *bridge_state,
> +				  struct drm_crtc_state *crtc_state,
> +				  struct drm_connector_state *conn_state)
> +{
> +	struct fsl_ldb *fsl_ldb =3D to_fsl_ldb(bridge);
> +
> +	/* Take the reference fsl_ldb_atomic_enable() would have taken */
> +	clk_prepare_enable(fsl_ldb->clk);
> +}

[Severity: Medium]
What happens if clk_prepare_enable(fsl_ldb->clk) fails here?

On failure, clk_prepare_enable() leaves both prepare and enable counts
unchanged, but fsl_ldb_install_state() ignores the return value and the
bridge is still installed as active.  On i.MX94, fsl_ldb->clk is a
runtime-PM-managed lvds_csr gate with an SCMI parent clock whose
prepare/enable path can fail, which would cause a later
fsl_ldb_atomic_disable() to trigger an unbalanced
clk_disable_unprepare().

[Severity: Medium]
Can this leak the fsl_ldb->clk prepare/enable reference if the DRM driver
fails to probe after drm_mode_config_create_initial_state()?

In lcdif_load() and lcdif_probe(), failures in platform_get_irq(),
devm_request_irq(), or drm_dev_register() unwind without calling
drm_atomic_helper_shutdown().  Teardown detaches the bridge via
drm_bridge_detach() without invoking fsl_ldb_atomic_disable(), leaving
fsl-ldb bound with no detach callback to release the clock reference.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229163429.4001=
31-1-dario.binacchi@amarulasolutions.com?part=3D4
