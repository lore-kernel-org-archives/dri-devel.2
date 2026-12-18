Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B21DF606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:51:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FwEOVbxW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1238C1138D9;
	Fri, 18 Dec 2026 16:51:38 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3DDC51138D9
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 16:51:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id ECCE14495C;
 Fri, 18 Dec 2026 16:51:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97C871F008B0;
 Fri, 18 Dec 2026 16:51:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797612691;
 bh=JvXIyFLXxZWP7Mh2zDMYT/a+ulvyl2i1340KouhBTI4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=FwEOVbxWQU4d7jw71DI9t5Oomj+S+m8lrjorSAO2uSBiSMTi1rpJSYjwz/yyghU4C
 8O+IQfq3m4bqNWFgq2hsvE8dDd8URj17KKP8ne18SeFbqQl5dkCEYWWYIqKOUx+evh
 WlHJ8ZG65pCN9KLuLp1hBSAaeUrkcDmPSVe4hd+6QUz26Wr7frgUqBZ8Xr1Dd1HlQg
 hyEVvMMiMZb11uQEIib66sIdYBMHs/Y7tcuYOcPb0D434QJJkyZkG0MHBb0paZD40c
 Rk3jk0IDs/TM9oXHxNdDfCLGAxEw4Wt1JC1KkXHykRNqtsS6oohsn2RS07+RmcVze9
 9msruMTeCZovQ==
Message-ID: <sashiko-outbox-278207@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 13/13] drm/tegra: Add support for 8-bit CPU interface
To: "Svyatoslav Ryhel" <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218162507.144870-14-clamor95@gmail.com>
References: <20261218162507.144870-1-clamor95@gmail.com>
 <20261218162507.144870-14-clamor95@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 16:51:31 +0000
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

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] drm/tegra: manual next_bridge enable/disable conflicts with
  bridge chain
- [High] drm/tegra: lingering panel bridge in bridge_chain after DBI
  panel unbind
- [High] drm/tegra: repeated vblank syncpt release on deferred DBI
  bridge attach
- [Medium] drm/tegra: tegra_dc_dbi_probe() leaks devm bridge and orphans
  it on -ENODEV
- [Medium] drm/tegra: tegra_dc_dbi_probe() registers port@1 remote
  instead of panel child
- [Medium] drm/tegra: unsynchronized priv->next_bridge access causes
  TOCTOU UAF
- [Medium] drm/tegra: hardcoded primary interface pins/SC0 in
  tegra_dbi_atomic_enable()
- [Medium] drm/tegra: DC_COM_PIN_OUTPUT_DATA save/restore ignores
  PIN_UNMASK_BIT
- [Medium] drm/tegra: tegra_dbi_atomic_disable() leaves DBI DC registers
  armed
- [Low] drm/tegra: missing strobe setup/hold delays in tegra_dbi_write()
- [Low] drm/tegra: ignored DT read error and %d mismatch in
  tegra_dc_dbi_probe()
--

commit 51d30a836f6e6d22527e1b1e0494d833a03146cd
Author: Svyatoslav Ryhel <clamor95@gmail.com>

drm/tegra: Add support for 8-bit CPU interface

This commit adds a bridge driver for the Tegra20/30 display controller
8-bit CPU (MIPI DBI Type B) interface and probes it from tegra_dc_probe().

> diff --git a/drivers/gpu/drm/tegra/dbi.c b/drivers/gpu/drm/tegra/dbi.c
> new file mode 100644
> index 0000000000000..f76e1d274923d
> --- /dev/null
> +++ b/drivers/gpu/drm/tegra/dbi.c
> @@ -0,0 +1,500 @@

[ ... ]

> +static void tegra_dbi_write(struct tegra_dbi_priv *priv,
> +			    enum tegra_dbi_dc_signal signal, u8 value)
> +{
> +	struct tegra_dc *dc =3D priv->dc;
> +	const struct tegra_dbi_interface *interface =3D priv->interface;
> +
> +	tegra_dbi_pin_set(dc, interface->dc_pin, signal);
> +
> +	tegra_dbi_pin_set(dc, interface->cs_pin, 0);
> +	tegra_dbi_pin_set(dc, interface->rw_pin, 0);
> +
> +	for (int i =3D 0; i < TEGRA_DBI_DATA_PINS_MAX; i++)
> +		tegra_dbi_pin_set(dc, interface->data_pins[i], field_get(BIT(i), value=
));
> +
> +	tegra_dbi_pin_set(dc, interface->rw_pin, 1);
> +	tegra_dbi_pin_set(dc, interface->cs_pin, 1);
> +}

[Severity: Low]
Can these back-to-back posted MMIO writes violate the panel's data setup,
hold, or WR# pulse timing margins?

Setting data_pins[7] is immediately followed by raising rw_pin (WR#),
deasserting cs_pin, and starting the next byte without any delay or MMIO
readback flush, leaving the 8080 parallel bus timing dependent on
incidental bus latency.

[ ... ]

> +static void tegra_dbi_host_detach(struct mipi_dbi_host *host, struct mip=
i_dbi_device *dbidev)
> +{
> +	struct tegra_dbi_priv *priv =3D dbi_host_to_tegra_dbi(host);
> +
> +	drm_bridge_clear_and_put(&priv->next_bridge);
> +}

[Severity: High]
Does unbinding or unloading the DBI panel driver leave a stale panel
bridge attached to encoder->bridge_chain?

tegra_dbi_host_detach() only drops priv->next_bridge without removing
priv->bridge or tearing down the DRM encoder chain, and drm_panel_remove()
moves panel->bridge to the lingering list without detaching it or clearing
panel->funcs.  Once the panel driver's devm resources (such as supplies
and reset_gpio) are freed or its module is unloaded, any later modeset,
DPMS transition, or connector probe walks encoder->bridge_chain and hits a
use-after-free or unmapped module text.

Rebinding the panel driver later also breaks, because
tegra_dbi_host_attach() stores the new unattached bridge in
priv->next_bridge while encoder->bridge_chain still points to the old one.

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
Does tegra_dbi_atomic_enable() break when nvidia,interface =3D 1 is selected
in DT?

tegra_dc_dbi_probe() accepts interface 1 (which uses PIN_LVP0 and
PIN_LSC1), but this code unconditionally muxes V_PULSE1 onto primary
PIN_LDC and qualifies primary shift clock SC0 while leaving SC1
unqualified.  Since rgb_enable[] leaves PIN_LVP0 in GPIO output mode,
per-frame WRITE_MEMORY_START init sequences never toggle D/C on the
secondary interface while PIN_LDC is clobbered.

Until secondary-interface muxing and SC1 qualification are parameterized
and verified, should tegra_dc_dbi_probe() reject interface 1 with
-EOPNOTSUPP?

[ ... ]

> +	if (next_bridge && next_bridge->funcs && next_bridge->funcs->atomic_ena=
ble)
> +		next_bridge->funcs->atomic_enable(next_bridge, state);

[Severity: High]
As reported by Mikko Perttunen on v5 [1], does manually invoking
next_bridge->funcs->atomic_enable() and atomic_disable() conflict with the
DRM bridge chain?

Because tegra_dbi_attach() attaches priv->next_bridge to
encoder->bridge_chain, DRM core calls the panel bridge's callbacks too.
On disable, drm_atomic_bridge_chain_disable() walks the chain in reverse
and calls next_bridge->funcs->atomic_disable() before
tegra_dbi_atomic_disable() sets priv->active =3D true, so
tegra_dbi_dbi_command() rejects every DCS command with -ENODEV.  Because
in-tree DBI panel drivers return 0 anyway, drm_panel_disable() clears
panel->enabled on that failed first pass and skips the second call from
tegra_dbi_atomic_disable(), so display-off and sleep-in DCS commands are
never sent before power is cut.

On enable, drm_atomic_bridge_chain_enable() calls
next_bridge->funcs->atomic_enable() a second time right after
tegra_dbi_atomic_enable() clears priv->active =3D false, triggering a
drm_panel_enable() warning on every modeset (or double-enabling a
non-panel bridge).  Also, if tegra_dc_wait_idle() times out in
tegra_dbi_atomic_disable(), the early return skips the second disable
call.

> +
> +	tegra_dbi_pin_set(dc, priv->interface->cs_pin, 0);
> +
> +	priv->active =3D false;
> +
> +	tegra_dc_writel(dc, 0, DC_CMD_STATE_ACCESS);
> +
> +	for (int i =3D 0; i <  ARRAY_SIZE(tegra_dbi_pin_regs); i++)
> +		tegra_dc_writel(dc, priv->com_pin_backup[i],
> +				tegra_dbi_pin_regs[i]);

[Severity: Medium]
Can restoring DC_COM_PIN_OUTPUT_DATA(0..3) from priv->com_pin_backup[]
fail to restore the pin output latches?

Each pin in DC_COM_PIN_OUTPUT_DATA has an odd write-enable bit
(PIN_UNMASK_BIT) that hardware requires to latch writes.  Because
rgb_enable[] initializes DC_COM_PIN_OUTPUT_DATA(0..3) to 0 with all odd
unmask bits clear, saving and blindly writing back the raw values in both
tegra_dbi_atomic_enable() and tegra_dbi_atomic_disable() is ignored by
hardware, leaving pin latches modified during bit-banged DBI transfers
unrestored.

Note also that tegra_dbi_pin_set(dc, priv->interface->cs_pin, 0) runs
under WRITE_MUX | READ_MUX right before switching back to ASSEMBLY and
committing, so restoring DC_COM_PIN_OUTPUT_DATA with unmask bits set needs
to preserve cs_pin low on enable.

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
DC_DISP_DISP_SIGNAL_OPTIONS0, and DISP_ALIGNMENT_LSB in
DC_DISP_DISP_INTERFACE_CONTROL armed in DC0?

On Tegra20, coupled PM keeps DC0 out of reset whenever DC1 stays active
(host1x_client_suspend() skips tegra_dc_runtime_suspend() while usecount >
1).  If DC0 is then reassigned to HDMI or DSI, no other Tegra DRM path
clears DC_DISP_INIT_SEQ_CONTROL, leaving per-frame DBI init sequences and
signal options active on the non-DBI output.

[ ... ]

> +static int tegra_dbi_attach(struct drm_bridge *bridge,
> +			    struct drm_encoder *encoder,
> +			    enum drm_bridge_attach_flags flags)
> +{
> +	struct tegra_dbi_priv *priv =3D bridge_to_tegra_dbi(bridge);
> +
> +	if (!priv->next_bridge)
> +		return -EPROBE_DEFER;

[Severity: High]
Can returning -EPROBE_DEFER from tegra_dbi_attach() underflow the VBLANK
syncpoint refcount on Tegra20/30?

When the DBI panel driver is a module or defers probe,
tegra_dc_dbi_probe() has already published priv->bridge via
devm_drm_bridge_add(), so tegra_dc_rgb_probe() succeeds and
host1x_drm_probe() calls tegra_dc_init().  tegra_dc_init() releases the
reserved VBLANK syncpoint via host1x_syncpt_release_vblank_reservation()
before tegra_dc_rgb_init() hits -EPROBE_DEFER here.

On the next deferred probe retry,
host1x_syncpt_release_vblank_reservation() runs kref_put() a second time
on the already-released syncpoint (26 or 27), underflowing refcount_t or
dropping another host1x client's live reference.  Each retry also leaks
tegra_plane allocations in tegra_dc_init()'s cleanup path.

> +
> +	return drm_bridge_attach(bridge->encoder, priv->next_bridge, bridge,
> +				 flags);
> +}

[Severity: Medium]
Can priv->next_bridge race with tegra_dbi_host_detach() and cause a
use-after-free in drm_bridge_attach()?

priv->next_bridge is written in tegra_dbi_host_attach() and cleared and
put via drm_bridge_clear_and_put() in tegra_dbi_host_detach() with no lock
shared with tegra_dbi_attach() or tegra_dbi_atomic_{enable,disable}().
Because tegra_dbi_attach() does not hold a lock or take a local bridge
reference before calling drm_bridge_attach(), concurrent panel unbind can
free the bridge in between:

CPU0                              CPU1
tegra_dbi_attach()
  if (!priv->next_bridge) // !NULL
                                  panel unbind
                                    tegra_dbi_host_detach()
                                      drm_bridge_clear_and_put(...)
                                    drm_panel_remove()
                                    ... // panel/bridge freed
  drm_bridge_attach(..., bridge)
    drm_bridge_get(bridge)        <-- use-after-free

If the compiler reloads priv->next_bridge as NULL for the call,
drm_bridge_attach() also returns -EINVAL instead of -EPROBE_DEFER.

[ ... ]

> +	of_property_read_u32(dbi_np, "nvidia,interface", &interface);
> +	if (interface !=3D 0 && interface !=3D 1)
> +		return dev_err_probe(dev, -EINVAL, "Wrong interface value: %d\n", inte=
rface);

[Severity: Low]
Should the return value of of_property_read_u32() be checked for errors
other than -EINVAL, so a malformed nvidia,interface property (-ENODATA or
-EOVERFLOW) does not silently fall back to interface 0?  Also, interface
is a u32, so the format specifier should be %u rather than %d.

[ ... ]

> +	ret =3D devm_drm_bridge_add(dev, &priv->bridge);
> +	if (ret)
> +		return ret;
> +
> +	np =3D of_graph_get_remote_node(dbi_np, 1, -1);
> +	if (!np)
> +		return -ENODEV;

[Severity: Medium]
Does returning -ENODEV after devm_drm_bridge_add() leak the devm
allocations and leave an orphaned bridge registered?

If the port@1 remote panel node is missing or disabled,
of_graph_get_remote_node() returns NULL (or
devm_mipi_dbi_device_register() returns -ENODEV), and tegra_dc_probe()
ignores -ENODEV so devres cleanup never runs.  tegra_dc_rgb_probe() then
binds to the orphaned bridge whose priv->next_bridge is permanently NULL,
causing tegra_dc_rgb_init() to fail with -EPROBE_DEFER.

Resolving and checking the remote node before allocating and adding the
bridge avoids both the leak and the orphaned bridge.

> +
> +	dbidev =3D devm_mipi_dbi_device_register(dev, &priv->dbi_host, np);
> +	of_node_put(np);
> +	if (IS_ERR(dbidev))
> +		return dev_err_probe(dev, PTR_ERR(dbidev),
> +				     "Failed to register DBI device\n");

[Severity: Medium]
Should devm_mipi_dbi_device_register() register the panel child node of
dbi_np rather than the port@1 video graph remote node?

The DT binding (nvidia,tegra20-dbi.yaml) models panel as a required child
of dbi while allowing port@1 to connect to a connector or panel.  When
port@1 points to a connector or intermediate bridge already populated on
another bus, devm_mipi_dbi_device_register() fails with -EBUSY on
OF_POPULATED (aborting tegra_dc_probe()) or binds the wrong node onto
mipi_dbi_bus_type while leaving the actual DBI panel child unregistered.

[1] https://lore.kernel.org/r/weWUeY3nRGCfNVcl2RuY5g@nvidia.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218162507.1448=
70-1-clamor95@gmail.com?part=3D13
