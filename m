Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FEF9606A320
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 16:19:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ADGruZKa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9EFAB10E8C6;
	Wed, 16 Dec 2026 16:19:28 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0C2B410E8C6
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 16:19:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 28B9562C61;
 Wed, 16 Dec 2026 16:19:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A7FC1F01562;
 Wed, 16 Dec 2026 16:19:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797437960;
 bh=8TQF8FtUMI17rr64CX7AS4oREjyWroPmkky3FNVrw4I=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ADGruZKaVXet18ltMDE4M/YBU1UM+Mnc4SbVcUYkciAHqP3z46H7N5vUPMv9/d9fj
 yD5LRTdY1WPl46toidAEocEjL53IihOitats3sIoalEUo6xidDxaUJkXxsGMOdsx+C
 1RNZT6XJFJVdf3Azh3QmEdGiir/cWHQ66IwfZ48a1zZ1wnTmGkWivnW79ZGyAXlLDt
 s00FMwv6W6aWAcvKiFpOljEdT8wA4zKRKNkA1aUPqJc8JMOrG9RdNVaSl9ktThimkD
 9PA2oNnZgOElCcpCui8m9BpLzsqNCyfdZ+gi7EUt8ZowhA28E+j6eW7Wdwk1Dr9EwU
 0nS2nwmrqb1vw==
Message-ID: <sashiko-outbox-273450@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 13/13] drm/tegra: Add support for 8-bit CPU interface
To: "Svyatoslav Ryhel" <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216154956.405944-14-clamor95@gmail.com>
References: <20261216154956.405944-1-clamor95@gmail.com>
 <20261216154956.405944-14-clamor95@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 16:19:20 +0000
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

Thank you for your contribution! Sashiko AI review found 13 potential
issues to consider:
- [High] drm/tegra: duplicate and out-of-order next_bridge
  enable/disable calls
- [High] drm/tegra: repeated vblank syncpt release on deferred DBI
  bridge attach
- [High] drm/tegra: lingering panel bridge in bridge_chain after DBI
  panel unbind
- [Medium] drm/tegra: hardcoded primary interface pins/SC0 in
  tegra_dbi_atomic_enable()
- [Medium] drm/tegra: tegra_dbi_atomic_disable() leaves DBI DC registers
  armed
- [Medium] drm/tegra: fatal probe failure on disabled port 1 remote and
  wrong DBI node
- [Medium] drm/tegra: unsynchronized priv->next_bridge access causes
  TOCTOU UAF
- [Medium] drm/tegra: cs_pin deasserted before rw_pin in
  tegra_dbi_write()
- [Medium] drm/tegra: cs_pin and rw_pin glitch low in
  tegra_dbi_init_interface()
- [Medium] drm/tegra: uncommitted DC_CMD_DISPLAY_COMMAND in
  tegra_dbi_atomic_enable()
- [Medium] drm/tegra: dbi pin data restore ignores PIN_UNMASK_BIT
- [Low] drm/tegra: tegra_dbi_host_attach() mutates foreign downstream
  bridge->type
- [Low] drm/tegra: arbitrary 800x800 resolution cap in
  tegra_dbi_mode_valid()
--

commit fac48c01fbcfb79dbdb6b01dcc911e1702338135
Author: Svyatoslav Ryhel <clamor95@gmail.com>

drm/tegra: Add support for 8-bit CPU interface

This commit adds a MIPI DBI Type B host bridge driver for the Tegra20/30
display controller's 8-bit CPU interface and hooks its probe into
tegra_dc_probe().

> diff --git a/drivers/gpu/drm/tegra/dbi.c b/drivers/gpu/drm/tegra/dbi.c
> new file mode 100644
> index 0000000000000..61da39cadfd54
> --- /dev/null
> +++ b/drivers/gpu/drm/tegra/dbi.c
> @@ -0,0 +1,508 @@

[ ... ]

> +	DC_COM_PIN_OUTPUT_DATA(0),
> +	DC_COM_PIN_OUTPUT_DATA(1),
> +	DC_COM_PIN_OUTPUT_DATA(2),
> +	DC_COM_PIN_OUTPUT_DATA(3),

[Severity: Medium]
Can saving and restoring DC_COM_PIN_OUTPUT_DATA(0..3) through a plain
readl/writel loop restore the pin output latches?

Each pin in DC_COM_PIN_OUTPUT_DATA uses an odd PIN_UNMASK_BIT to enable
writes, and tegra_rgb_encoder_enable() writes 0x00000000 to these registers
before tegra_dbi_atomic_enable() backs them up.  Writing com_pin_backup back
with all unmask bits clear is ignored by hardware, leaving bit-banged
latches such as PIN_LVP0 stuck at their last DBI level, while blindly
setting unmask bits would overwrite the cs_pin =3D 0 set before restore.

[ ... ]

> +	tegra_dbi_pin_set(dc, interface->dc_pin, signal);
> +
> +	tegra_dbi_pin_set(dc, interface->cs_pin, 0);
> +	tegra_dbi_pin_set(dc, interface->rw_pin, 0);
> +
> +	for (int i =3D 0; i < TEGRA_DBI_DATA_PINS_MAX; i++)
> +		tegra_dbi_pin_set(dc, interface->data_pins[i], field_get(BIT(i), value=
));
> +
> +	tegra_dbi_pin_set(dc, interface->cs_pin, 1);
> +	tegra_dbi_pin_set(dc, interface->rw_pin, 1);

[Severity: Medium]
Does deasserting cs_pin before rw_pin violate the MIPI DBI Type B write
protocol?

DBI Type B peripherals latch D[7:0] and D/CX on the rising edge of WRX while
CSX is low, so raising cs_pin first deselects the panel before the write
strobe completes and can drop or corrupt DCS bytes.  The back-to-back MMIO
writes also have no setup or hold delays between pin transitions.  rw_pin
should be raised before cs_pin with appropriate timing delays.

[ ... ]

> +static int tegra_dbi_host_attach(struct mipi_dbi_host *host, struct mipi=
_dbi_device *dbidev)
> +{
> +	struct tegra_dbi_priv *priv =3D dbi_host_to_tegra_dbi(host);
> +	struct drm_bridge *bridge;
> +
> +	bridge =3D of_drm_get_bridge_by_endpoint(priv->bridge.of_node, 1, -1);
> +	if (IS_ERR(bridge))
> +		return PTR_ERR(bridge);
> +
> +	bridge->type =3D DRM_MODE_CONNECTOR_DPI;
> +	priv->next_bridge =3D bridge;
> +
> +	return 0;
> +}

[Severity: Low]
Should tegra_dbi_host_attach() be overwriting bridge->type on a downstream
bridge owned by another driver?

The bridge is already registered when returned by
of_drm_get_bridge_by_endpoint(), so this unlocked write races with readers
like drm_bridge_debugfs_show_bridge() and would clobber the connector type
of any non-DPI downstream bridge or connector attached to port@1.  Existing
DBI panel drivers already set DRM_MODE_CONNECTOR_DPI when allocating their
panel.

> +
> +static void tegra_dbi_host_detach(struct mipi_dbi_host *host, struct mip=
i_dbi_device *dbidev)
> +{
> +	struct tegra_dbi_priv *priv =3D dbi_host_to_tegra_dbi(host);
> +
> +	drm_bridge_clear_and_put(&priv->next_bridge);
> +}

[Severity: High]
Can unbinding or unloading the MIPI DBI panel driver leave its panel bridge
attached in output->encoder.bridge_chain and cause a use-after-free?

tegra_dbi_host_detach() drops priv->next_bridge without removing
&priv->bridge or tearing down the pipeline, and drm_panel_remove() does not
detach panel->bridge from encoder->bridge_chain.  After the panel driver
unbinds, its devm-managed supplies and reset GPIO are freed (and module code
is unmapped on rmmod), so the next modeset, DPMS transition, or connector
probe walks encoder->bridge_chain into freed panel resources.

Rebinding the panel driver is also broken: tegra_dbi_host_attach() stores
the new unattached bridge in priv->next_bridge while encoder->bridge_chain
still points to the stale old bridge.

[ ... ]

> +static void tegra_dbi_init_interface(struct tegra_dbi_priv *priv)
> +{
> +	const struct tegra_dbi_interface *interface =3D priv->interface;
> +	struct tegra_dc *dc =3D priv->dc;
> +
> +	tegra_dbi_pin_configure(dc, interface->dc_pin);
> +	tegra_dbi_pin_configure(dc, interface->rw_pin);
> +	tegra_dbi_pin_configure(dc, interface->cs_pin);
> +
> +	for (int i =3D 0; i < TEGRA_DBI_DATA_PINS_MAX; i++)
> +		tegra_dbi_pin_configure(dc, interface->data_pins[i]);
> +}

[Severity: Medium]
Can tegra_dbi_init_interface() glitch active-low cs_pin and rw_pin low when
switching them to GPIO output mode?

DC_COM_PIN_OUTPUT_DATA defaults to 0 after DC reset, and
tegra_dbi_atomic_enable() explicitly leaves cs_pin low before disable runs.
Configuring rw_pin and cs_pin as outputs without first presetting their
output data bits to 1 drives both active-low control lines low with
uninitialized data pins, generating a spurious write condition before the
first DCS command.

[ ... ]

> +	reg_idx =3D PIN_SELECT_REGISTER_INDEX(PIN_LDC);
> +	value =3D tegra_dc_readl(dc, DC_COM_PIN_OUTPUT_SELECT(reg_idx));
> +	value &=3D ~PIN_OUTPUT_SELECT_MASK(PIN_SELECT_SHIFT(PIN_LDC));
> +	value |=3D PIN_OUTPUT_SELECT_F4(PIN_SELECT_SHIFT(PIN_LDC));
> +	tegra_dc_writel(dc, value, DC_COM_PIN_OUTPUT_SELECT(reg_idx));
> +
> +	/*
> +	 * Known users of this interface use LSB alignment, which
> +	 * corresponds to LD[23:0] =3D {R[7:0], G[7:0], B[7:0]} pin
> +	 * routing. There is no consensus on how to best represent
> +	 * this, so in case MSB users of DBI or LSB users of RGB appear
> +	 * later, this should be parameterized in RGB.
> +	 */
> +	value =3D tegra_dc_readl(dc, DC_DISP_DISP_INTERFACE_CONTROL);
> +	value |=3D DISP_ALIGNMENT_LSB;
> +	tegra_dc_writel(dc, value, DC_DISP_DISP_INTERFACE_CONTROL);
> +
> +	value =3D SC1_H_QUALIFIER(SC_H_QUALIFIER_NONE) |
> +		SC0_V_QUALIFIER(SC_V_QUALIFIER_VACTIVE) |
> +		SC0_H_QUALIFIER(SC_H_QUALIFIER_HACTIVE);
> +	tegra_dc_writel(dc, value, DC_DISP_SHIFT_CLOCK_OPTIONS);

[Severity: Medium]
Does hardcoding PIN_LDC and SC0 here break the secondary 8-bit CPU
interface?

tegra_dc_dbi_probe() accepts nvidia,interface =3D 1 (which uses PIN_LVP0 and
PIN_LSC1), but tegra_dbi_atomic_enable() unconditionally muxes V_PULSE1 onto
PIN_LDC and qualifies SC0 instead of SC1.  PIN_LVP0 stays in fixed GPIO
output mode from rgb_enable[] so per-frame D/C signaling never toggles on
the secondary panel, and SC1 stays unqualified during blanking while PIN_LDC
is clobbered.  This should either be parameterized for interface 1 or probe
should reject interface 1 with -EOPNOTSUPP until verified.

[ ... ]

> +	/*
> +	 * DBI requires that the next bridge be enabled here in order to
> +	 * send DCS commands, since the interface pins will subsequently be
> +	 * reconfigured for video data.
> +	 *
> +	 * Using the prepare_prev_first flag in the panel will not work,
> +	 * because the DBI bridge requires the panel to be enabled beforehand
> +	 * for proper configuration.
> +	 */
> +	if (next_bridge && next_bridge->funcs && next_bridge->funcs->atomic_ena=
ble)
> +		next_bridge->funcs->atomic_enable(next_bridge, state);
> +
> +	tegra_dbi_pin_set(dc, priv->interface->cs_pin, 0);
> +
> +	priv->active =3D false;

[Severity: High]
As reported by Mikko Perttunen on v5 [1], does calling
next_bridge->funcs->atomic_enable() and atomic_disable() manually here break
the DRM bridge chain lifecycle?

Because tegra_dbi_attach() links priv->next_bridge into
encoder->bridge_chain, drm_atomic_bridge_chain_enable() calls
next_bridge->funcs->atomic_enable() a second time right after
tegra_dbi_atomic_enable() returns, triggering a warning in
drm_panel_enable() on every modeset enable.

On disable, drm_atomic_bridge_chain_disable() walks the chain in reverse and
calls next_bridge->funcs->atomic_disable() first while priv->active is
false, so every DCS command fails with -ENODEV while the panel still runs
its shutdown sleeps (85 ms in hitachi_tx10d07vm0baa_disable()).  When
panel->funcs->disable() returns that error, drm_panel_disable() leaves
panel->enabled true and the manual call in tegra_dbi_atomic_disable() runs
the whole disable sequence and sleeps a second time; if tegra_dc_wait_idle()
times out and returns early, panel->enabled stays stuck true after
post_disable powers the panel off.

[ ... ]

> +	tegra_dc_commit(dc);
> +
> +	value =3D tegra_dc_readl(dc, DC_CMD_DISPLAY_COMMAND);
> +	value &=3D ~DISP_CTRL_MODE_MASK;
> +	value |=3D DISP_CTRL_MODE_C_DISPLAY;
> +	tegra_dc_writel(dc, value, DC_CMD_DISPLAY_COMMAND);
> +}

[Severity: Medium]
Should DISP_CTRL_MODE_C_DISPLAY be written to DC_CMD_DISPLAY_COMMAND before
tegra_dc_commit(dc)?

DC_CMD_DISPLAY_COMMAND is double-buffered and only takes effect on
GENERAL_ACT_REQ, so committing first leaves the display controller stopped
in hardware for the rest of drm_atomic_bridge_chain_enable() until a later
tegra_crtc_atomic_flush() happens to commit it.  In addition, if
tegra_dc_wait_idle() times out earlier in tegra_dbi_atomic_enable(), the
early return logs nothing and leaves DISP_CTRL_MODE_STOP latched
permanently.

[ ... ]

> +	tegra_dc_writel(dc, 0, DC_CMD_STATE_ACCESS);
> +
> +	for (int i =3D 0; i <  ARRAY_SIZE(tegra_dbi_pin_regs); i++)
> +		tegra_dc_writel(dc, priv->com_pin_backup[i],
> +				tegra_dbi_pin_regs[i]);
> +
> +	tegra_dc_commit(dc);
> +}

[Severity: Medium]
Does tegra_dbi_atomic_disable() leave DC_DISP_INIT_SEQ_CONTROL,
DC_DISP_DISP_SIGNAL_OPTIONS0, and DISP_ALIGNMENT_LSB armed in hardware?

On Tegra20, coupled runtime PM keeps DC0 out of reset whenever DC1 remains
active because dc0->client.usecount stays above 1 in
host1x_client_suspend().  If CRTC0 is later reassigned to HDMI or DSI while
DC1 stays enabled, none of dc.c, hdmi.c, or dsi.c clear
DC_DISP_INIT_SEQ_CONTROL, leaving per-frame DBI init-sequence generation
active on the non-DBI output.

[ ... ]

> +static int tegra_dbi_attach(struct drm_bridge *bridge,
> +			    struct drm_encoder *encoder,
> +			    enum drm_bridge_attach_flags flags)
> +{
> +	struct tegra_dbi_priv *priv =3D bridge_to_tegra_dbi(bridge);
> +
> +	if (!priv->next_bridge)
> +		return -EPROBE_DEFER;
> +
> +	return drm_bridge_attach(bridge->encoder, priv->next_bridge, bridge,
> +				 flags);
> +}

[Severity: Medium]
Can unsynchronized access to priv->next_bridge between
tegra_dbi_host_detach() and tegra_dbi_attach() cause a use-after-free?

CPU0                            CPU1
tegra_dbi_attach()
  if (!priv->next_bridge)
                                tegra_dbi_host_detach()
                                  drm_bridge_clear_and_put(...)
                                drm_panel_remove()
                                  drm_bridge_remove(B)
                                  ... -> kfree(B->container)
  drm_bridge_attach(..., B)     <-- use-after-free

priv->next_bridge is updated under device_lock(&dbidev->dev) in
tegra_dbi_host_attach()/detach(), but tegra_dbi_attach(),
tegra_dbi_atomic_enable(), and tegra_dbi_atomic_disable() read it with no
shared lock or reference count.  Even without freeing B first, reloading
priv->next_bridge as NULL after the check passes NULL to drm_bridge_attach()
and turns a deferrable probe into a permanent -EINVAL.

> +
> +static enum drm_mode_status tegra_dbi_mode_valid(struct drm_bridge *brid=
ge,
> +						 const struct drm_display_info *info,
> +						 const struct drm_display_mode *mode)
> +{
> +	if (mode->hdisplay > 800)
> +		return MODE_H_ILLEGAL;
> +
> +	if (mode->vdisplay > 800)
> +		return MODE_V_ILLEGAL;
> +
> +	return MODE_OK;
> +}

[Severity: Low]
As reported by Mikko Perttunen on v5 [1], is there a hardware basis for this
800x800 resolution cap?

Pixel data goes over the standard Tegra20/30 RGB interface, which supports
up to 4096x4096 in tegra_dc_init(), so this undocumented limit rejects valid
RGB+DBI panels such as 480x854 or 540x960.

[ ... ]

> +	ret =3D devm_drm_bridge_add(dev, &priv->bridge);
> +	if (ret)
> +		return ret;

[Severity: High]
Can adding priv->bridge before the DBI panel attaches cause
host1x_syncpt_release_vblank_reservation() to underflow the VBLANK syncpoint
refcount on deferred probe?

When the DBI panel driver is a module or defers probe, priv->bridge is
already published, so tegra_dc_rgb_probe() finds it and succeeds instead of
deferring before host1x_client_register().  host1x_drm_probe() then runs
tegra_dc_init(), which unconditionally releases the VBLANK syncpoint
reservation via host1x_syncpt_release_vblank_reservation() before
tegra_dc_rgb_init() -> tegra_dbi_attach() sees !priv->next_bridge and
returns -EPROBE_DEFER.

On retry after the panel attaches, tegra_dc_init() calls kref_put() on the
already-released VBLANK syncpoint a second time, underflowing refcount_t (or
dropping another client's live reference), while the failed attempt also
leaks the tegra_plane allocations in tegra_dc_init().

> +
> +	np =3D of_graph_get_remote_node(dbi_np, 1, -1);
> +	if (!np)
> +		return -EINVAL;
> +
> +	dbidev =3D devm_mipi_dbi_device_register(dev, &priv->dbi_host, np);
> +	of_node_put(np);
> +	if (IS_ERR(dbidev))
> +		return dev_err_probe(dev, PTR_ERR(dbidev),
> +				     "Failed to register DBI device\n");

[Severity: Medium]
Does returning -EINVAL when of_graph_get_remote_node() returns NULL break
tegra_dc_probe() whenever the remote panel node is disabled?

of_graph_get_remote_node() returns NULL if the remote node has
status =3D "disabled", and tegra_dc_probe() treats any non-zero return from
tegra_dc_dbi_probe() as fatal, preventing HDMI or DSI outputs on that DC
from probing.

Also, per the DT binding, the DBI peripheral is a child node of dbi while
port@1 is a video port that can connect to a connector or bridge; passing
the port@1 remote node to devm_mipi_dbi_device_register() fails with -EBUSY
or misbinds non-DBI endpoints.

[1] https://lore.kernel.org/r/weWUeY3nRGCfNVcl2RuY5g@nvidia.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216154956.4059=
44-1-clamor95@gmail.com?part=3D13
