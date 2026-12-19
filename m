Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E01DD606A338
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 15:54:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UfVBH82X
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 43A4F10F337;
	Sat, 19 Dec 2026 15:54:50 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B5E5F10F339
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 15:54:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id DF41D61860;
 Sat, 19 Dec 2026 15:54:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8229C1F000DA;
 Sat, 19 Dec 2026 15:54:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797695682;
 bh=GXCOrYDW06hof/gYlYxuAq5/VbbEsxMCCBA2NVL/LQg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=UfVBH82XmQOiC/gtnUwzGkiHq+VYYRKvLsVd7YO6ioepyyMO9/BaZKG97dhR6A9sZ
 67fnXfFZeZ8QFnFxnN7CDzB7z42fMiyopi6WJTAgm1rNkEsOhS5DL6pzuUFDbo7pWD
 7xNeCkmouL5O8dKw9JN0R3z9Wc7J+D9HxZbRXjpfCmXLSJw5OsyXaNeD1xy7dZZp05
 NVUQXRtg6Bm4t5LAipPNVLWBjq1gGIeCFV10z/SMWee2sS+t/MH6uvUWU2b4VJyvL3
 2mI9vQgrSLGgB8+ud991ZUrBYM4TvqhIKnnGX16XnXzJh2EkHlsUATHIo46ucRsUnA
 hNhhEDyH60G8A==
Message-ID: <sashiko-outbox-279627@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/ast: Read EDID and hotplug state from IT66121
 HDMI transmitter
To: =?utf-8?b?VHJ1bmcgTMOq?= <8@tle.id.au>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261219153815.78015-3-8@tle.id.au>
References: <20261219153815.78015-1-8@tle.id.au>
 <20261219153815.78015-3-8@tle.id.au>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 15:54:42 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] drm/ast: unchecked writes and early return in
  ast_it66121_ddc_recover()
- [Medium] drm/ast: timeout amplification in
  ast_it66121_get_edid_block() stalls modeset
- [Low] drm/ast: IT66121 control I2C bus falsely exposed as
  connector->ddc
- [Low] drm/ast: tight polling in ast_it66121_ddc_wait() contends
  modeset_lock
- [Low] drm/ast: IT66121 bolted onto ast_vga.c instead of ast TX-chip
  architecture
--

commit d96fd3d75cbc8bb06c042134d5bd2476be480aa9
Author: Trung L=C3=AA <8@tle.id.au>

drm/ast: Read EDID and hotplug state from IT66121 HDMI transmitter

This commit probes the VGA DDC bus for an ITE IT66121 HDMI transmitter and,
when present, reads hotplug status and EDID blocks through the transmitter's
DDC master instead of probing address 0x50 directly.

> diff --git a/drivers/gpu/drm/ast/ast_drv.h b/drivers/gpu/drm/ast/ast_drv.h
> index 4f221b848d68b..68a54b744d5ab 100644
> --- a/drivers/gpu/drm/ast/ast_drv.h
> +++ b/drivers/gpu/drm/ast/ast_drv.h
> @@ -152,6 +152,9 @@ struct ast_connector {
>  	struct drm_connector base;
> =20
>  	enum drm_connector_status physical_status;
> +
> +	/* HDMI transmitter behind the VGA output, on the DDC bus */
> +	bool has_it66121;
>  };

[Severity: Low]
Should the IT66121 be modeled as its own ast transmitter type rather than
adding has_it66121 to the shared struct ast_connector and embedding the
transmitter code in ast_vga.c?

The driver already separates physical outputs via enum ast_tx_chip,
per-transmitter source files, and union ast->output, and
ast_2300_detect_tx_chip() already recognizes
AST_IO_VGACRD1_TX_ITE66121_VBIOS.  With this layout, IT66121 boards still
fall back to AST_TX_NONE (logging "Using analog VGA" and the unsupported
chip warning when VGACRD1 indicates IT66121), expose a physical HDMI output
as DRM_MODE_ENCODER_DAC and DRM_MODE_CONNECTOR_VGA, and skip IT66121 probing
entirely on boards detected as AST_TX_SIL164.

> diff --git a/drivers/gpu/drm/ast/ast_vga.c b/drivers/gpu/drm/ast/ast_vga.c
> index bc415ec915473..5c0984dad2292 100644
> --- a/drivers/gpu/drm/ast/ast_vga.c
> +++ b/drivers/gpu/drm/ast/ast_vga.c

[ ... ]

> +static int ast_it66121_ddc_wait(struct i2c_adapter *ddc)
> +{
> +	unsigned long timeout =3D jiffies + msecs_to_jiffies(AST_IT66121_DDC_TI=
MEOUT_MS);
> +	bool expired;
> +	u8 status;
> +	int ret;
> +
> +	for (;;) {
> +		expired =3D time_after(jiffies, timeout);
> +
> +		ret =3D ast_it66121_read_retry(ddc, AST_IT66121_REG_DDC_STATUS, &statu=
s, 1);
> +		if (ret)
> +			return ret;
> +		if (status & AST_IT66121_DDC_STATUS_ERROR)
> +			return -EIO;
> +		if (status & AST_IT66121_DDC_STATUS_DONE)
> +			return 0;
> +		if (expired)
> +			return -ETIMEDOUT;
> +
> +		usleep_range(1000, 2000);
> +	}
> +}

[Severity: Low]
Is a 1-2 ms polling interval too tight here given the cost of each
bit-banged I2C read?

ast_ddc_algo_bit_data_pre_xfer() holds ast->modeset_lock across every
i2c_transfer() with bit->udelay =3D 20, so each 1-byte status read busy-spi=
ns
in udelay() for roughly 1.6-1.8 ms while holding that lock.  Sleeping only
1-2 ms between reads keeps the CPU spinning and ast->modeset_lock held for
about half the wait duration, contending with atomic page flips and cursor
updates in ast_mode_config_helper_atomic_commit_tail().

Using a coarser interval, such as the 20 ms used in
drivers/gpu/drm/bridge/ite-it66121.c, would cut that contention
substantially.

[ ... ]

> +static void ast_it66121_ddc_recover(struct i2c_adapter *ddc)
> +{
> +	ast_it66121_ddc_wait(ddc);
> +
> +	ast_it66121_write(ddc, AST_IT66121_REG_MASTER_SEL, AST_IT66121_MASTER_S=
EL_HOST);
> +	ast_it66121_write(ddc, AST_IT66121_REG_DDC_COMMAND, AST_IT66121_DDC_COM=
MAND_ABORT);
> +	if (ast_it66121_ddc_wait(ddc) !=3D -ETIMEDOUT)
> +		return;
> +
> +	ast_it66121_write(ddc, AST_IT66121_REG_DDC_COMMAND, AST_IT66121_DDC_COM=
MAND_PULSE);
> +	ast_it66121_ddc_wait(ddc);
> +	ast_it66121_write(ddc, AST_IT66121_REG_DDC_COMMAND, AST_IT66121_DDC_COM=
MAND_ABORT);
> +	ast_it66121_ddc_wait(ddc);
> +}

[Severity: Medium]
Can unchecked writes and the !=3D -ETIMEDOUT check leave the IT66121 DDC
master stuck in its error state?

Every ast_it66121_write() call here is unretried and discards its return
value, even though bit-banged transfers on this bus fail spuriously.  If the
MASTER_SEL or DDC_COMMAND_ABORT write fails, AST_IT66121_DDC_STATUS_ERROR
remains latched and ast_it66121_ddc_wait() returns -EIO.

The !=3D -ETIMEDOUT check then returns early as if recovery succeeded,
skipping both retrying the abort and the pulse-and-abort fallback (which
also happens if DDC_STATUS_ERROR stays latched during a monitor DDC bus
hang).  On the timeout fallback path, ignoring failed PULSE or ABORT writes
also causes 200 ms waits on commands that were never sent.

[ ... ]

> +static int ast_it66121_get_edid_block(void *context, u8 *buf, unsigned i=
nt block, size_t len)
> +{
> +	struct i2c_adapter *ddc =3D context;
> +	unsigned int i;
> +	int ret;
> +
> +	/* The EDID core does not call again after an error, so retry here. */
> +	for (i =3D 0; i < AST_IT66121_NUM_TRIES; ++i) {
> +		ret =3D ast_it66121_read_edid_block(ddc, buf, block, len);
> +		if (!ret || ret =3D=3D -ENXIO)
> +			break;
> +
> +		ast_it66121_ddc_recover(ddc);
> +	}
> +
> +	return ret;
> +}

[Severity: Medium]
Can retry and recovery timeouts here stall DRM modesetting for up to 5
seconds per failing EDID block?

When a sink or KVM asserts HPD while holding DDC busy, each attempt can time
out after 200 ms in ast_it66121_read_edid_block(), and
ast_it66121_ddc_recover() then runs up to four more 200 ms waits (starting
with a redundant ast_it66121_ddc_wait() even after -ETIMEDOUT), including on
the final iteration.  Across AST_IT66121_NUM_TRIES (5), that stalls
drm_helper_probe_single_connector_modes() for roughly 5 seconds per block
while it holds dev->mode_config.mutex and dev->mode_config.connection_mutex,
blocking compositors and other modeset operations.

[ ... ]

> @@ -118,6 +361,10 @@ int ast_vga_output_init(struct ast_device *ast)
> =20
>  	ast_connector->physical_status =3D connector->status;
> =20
> +	ast_connector->has_it66121 =3D ast_it66121_probe(ddc);
> +	if (ast_connector->has_it66121)
> +		drm_info(dev, "Using ITE IT66121 HDMI transmitter on the DDC bus\n");
> +
>  	ret =3D drm_connector_attach_encoder(connector, encoder);
>  	if (ret)
>  		return ret;

[Severity: Low]
Does probing after drm_connector_init_with_ddc() falsely expose the IT66121
control bus as the connector's DDC bus?

Because connector->ddc is already set, drm_sysfs_connector_add_late()
creates /sys/class/drm/<connector>/ddc pointing to the transmitter's I2C
control adapter rather than a display DDC bus, which misleads userspace
tools such as ddcutil.  Probing before connector initialization and storing
the control adapter in a driver-private field while leaving connector->ddc
unset (as ast_dp501_output_init() and ast_astdp_output_init() do) would
avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219153815.7801=
5-1-8@tle.id.au?part=3D2
