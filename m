Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9563606A333
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 08:07:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VyEdUgNv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3CEA010E973;
	Wed, 23 Dec 2026 08:07:31 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 723E910E9BD
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 08:07:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2BD1A43E3C;
 Wed, 23 Dec 2026 08:07:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3FA11F000D9;
 Wed, 23 Dec 2026 08:07:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798013244;
 bh=muHqv9uBwFHPx4cK1nDBUmRiYgJTb5n0utEmMLzBHic=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=VyEdUgNvSRljdopvH0eXLuri05FnlU9WZJvBHjdJLU1mEc3XvPDYgdMnTPrNOPZ6Z
 VDNLSAlO9kvzL+4ZWMAcKH/9K+OBOJofK5Q3XOV8hhraNapW+Gfyhef6rDOm8Pp0Le
 Y5s53spLgWYCSDVGyLMoKuoDCvXVU7UAlEXTy4pBNNVDNlTxlNxkwV7xAlZiHTqEXl
 6L3Y3V0KaRGPc6Ch3mc9220gmCN4bd42kqdXMNsm16Z9rvp048s/MPQ5pXJXJuvScO
 S03G9mVG/RiZDs4n/8nFluWOPoccAcRMnVTs1ezCUpwlXbUjzPaFXd+v6fZsL2cBLZ
 FCnEM5E+/9/mQ==
Message-ID: <sashiko-outbox-285765@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] drm/meson: add IVCS HDMI TX bridge support [1/3]
To: "Wenjie Qiao" <wenjie.qiao@amlogic.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 neil.armstrong@linaro.org
In-Reply-To: <20261223-ivcs-bridge-v1-1-fafd18e39de8@amlogic.com>
References: <20261223-ivcs-bridge-v1-0-fafd18e39de8@amlogic.com>
 <20261223-ivcs-bridge-v1-1-fafd18e39de8@amlogic.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 08:07:23 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 30 potential
issues to consider:
- [High] drm/meson: broken color_formats mask and missing 4:2:0 bus
  formats
- [High] drm/meson: UAF of mutexes and devm resources after
  meson_ivcs_hdmi_unbind()
- [High] drm/meson: double mutex_unlock() on DDC error in
  meson_ivcs_hdmi_ddcm_write()
- [High] drm/meson: unlocked connector->state UAF in
  meson_ivcs_hdmi_audio_prepare()
- [High] drm/meson: raw bpc written to 2-bit REG_PACK_MODE_MASK in
  P2T_CTRL_IVCTX
- [High] drm/meson: raw 64-bit divisions in
  meson_ivcs_hdmi_audio_set_acr()
- [High] drm/meson: IRQ requested with unmasked interrupts before
  drm_bridge_add()
- [Medium] drm/meson: missing select GENERIC_PHY for DRM_MESON_IVCS_HDMI
- [Medium] drm/meson: missing supported_hdmi_ver and scrambler callbacks
- [Medium] drm/meson: missing SPD and HDR DRM infoframe flags and
  callbacks
- [Medium] drm/meson: unnecessary component coupling in
  meson_ivcs_hdmi_probe()
- [Medium] drm/meson: wrong length limit and u8 truncation in
  tpi_infoframe_wrrd()
- [Medium] drm/meson: meson_ivcs_hdmi_bind() swallows
  devm_drm_of_get_bridge() errors
- [Medium] drm/meson: missing DAI validation, ignored error, and unmute
  glitch in audio
- [Medium] drm/meson: ignored poll timeout in
  meson_ivcs_hdmi_phase_check()
- [Medium] drm/meson: unreferenced next_bridge from deprecated
  devm_drm_of_get_bridge()
- [Medium] drm/meson: IRQ registered before drm_bridge_add() initializes
  hpd_mutex
- [Medium] drm/meson: IRQ left active during meson_ivcs_hdmi_unbind()
  teardown
- [Medium] drm/meson: DDC stall bit set outside ddc_mutex before
  transfers
- [Medium] drm/meson: unsynchronized audio callbacks race with bridge
  enable/disable
- [Medium] drm/meson: double-shifted HBLANK_REKEY_REG_CTRL_EN via
  FIELD_PREP()
- [Medium] drm/meson: meson_ivcs_hdmi_soft_reset() uses
  regmap_set_bits() on W1C reg
- [Medium] drm/meson: wrong ACR N value 4707 instead of 4704 in
  aud_44k1_para
- [Medium] drm/meson: ACR_CTRL_IVCTX_ACR_EN is never enabled for HDMI
  audio
- [Medium] drm/meson: infoframes written before HW TPI reset in
  atomic_enable()
- [Medium] drm/meson: meson_ivcs_hdmi_hardirq() clears status on
  IRQ_NONE path
- [Low] drm/meson: wrong hdmi_colorspace enum in
  bridge.supported_formats
- [Low] drm/meson: missing mutex_destroy() and mask cleanup on hw_init()
  failure
- [Low] drm/meson: unnamed MMIO regmaps collide in debugfs on same
  device
- [Low] drm/meson: meson_ivcs_hdmi_soft_reset() leaves reg_cp_resetn in
  reset
--

commit b46092eb85bc804c5c66d1810315a1bfb9ae9c9d
Author: Wenjie Qiao <wenjie.qiao@amlogic.com>

drm/meson: add IVCS HDMI TX bridge support [1/3]

This commit adds a DRM bridge driver for the Amlogic IVCS HDMI 2.x
transmitter used on T7C, S7D, and A9 SoCs, implementing HPD detection,
DDC EDID reads, infoframe handling, TMDS rate validation, and HDMI audio.

> diff --git a/drivers/gpu/drm/meson/Kconfig b/drivers/gpu/drm/meson/Kconfig
> index 417f79829cf8f..f5a6d8f4980dd 100644
> --- a/drivers/gpu/drm/meson/Kconfig
> +++ b/drivers/gpu/drm/meson/Kconfig
> @@ -27,3 +27,22 @@ config DRM_MESON_DW_MIPI_DSI
>  	default y if DRM_MESON
>  	select DRM_DW_MIPI_DSI
>  	select GENERIC_PHY_MIPI_DPHY
> +
> +config DRM_MESON_IVCS_HDMI
> +	tristate "Amlogic IVCS HDMI 2.x Controller support"
> +	depends on DRM_MESON
> +	default y if DRM_MESON
> +	select DRM_DISPLAY_HDMI_HELPER
> +	select DRM_DISPLAY_HDMI_STATE_HELPER
> +	select DRM_DISPLAY_HELPER
> +	select REGMAP_MMIO
> +	select SND_SOC_HDMI_CODEC if SND_SOC

[Severity: Medium]
Should DRM_MESON_IVCS_HDMI select GENERIC_PHY?  meson_ivcs_hdmi_bind()
unconditionally calls devm_phy_get(dev, "hdmi"), which returns
ERR_PTR(-ENOSYS) when CONFIG_GENERIC_PHY is disabled and causes HDMI TX
initialization to fail.

> diff --git a/drivers/gpu/drm/meson/meson_ivcs_hdmi.c b/drivers/gpu/drm/me=
son/meson_ivcs_hdmi.c
> new file mode 100644
> index 0000000000000..b6f56e799a516
> --- /dev/null
> +++ b/drivers/gpu/drm/meson/meson_ivcs_hdmi.c

[ ... ]

> +static const struct regmap_config meson_ivcs_hdmi_top_regmap_config =3D {
> +	.reg_bits =3D 32,
> +	.val_bits =3D 32,
> +	.reg_stride =3D 4,
> +	.max_register =3D MESON_IVCS_HDMI_TOP_BASE + MESON_IVCS_HDMI_TOP_SIZE -=
 4,
> +};
> +
> +static const struct regmap_config meson_ivcs_hdmi_core_regmap_config =3D=
 {
> +	.reg_bits =3D 32,
> +	.val_bits =3D 8,
> +	.reg_stride =3D 1,
> +	.max_register =3D MESON_IVCS_HDMI_CORE_BASE + MESON_IVCS_HDMI_CORE_SIZE=
 - 1,
> +};

[Severity: Low]
Both regmaps are registered on the same struct device without setting .name,
so regmap_debugfs_init() tries to create two debugfs directories with the
same dev_name(dev) and fails with -EEXIST on the second regmap.  Setting
.name =3D MESON_IVCS_HDMI_TOP_NAME and .name =3D MESON_IVCS_HDMI_CORE_NAME
avoids the collision.

[ ... ]

> +	.array[11] =3D { .tmds_clk =3D 297000,  .n =3D 4707,  .n_30bit =3D 4704=
, .n_36bit =3D 4704,
> +		       .n_48bit =3D 4704 },

[Severity: Medium]
Should .n be 4704 rather than 4707 here?  For 44.1 kHz at 297 MHz 8bpc, the
HDMI specification (and hdmi_acr_n_cts in drm_hdmi_helper.c) specifies N =3D
4704; programming 4707 introduces a +638 ppm audio clock error on 4K@30Hz
and 4K@60Hz YUV420 modes.

[ ... ]

> +	/* Default 8bit RGB fallback */
> +	output_fmts[i++] =3D MEDIA_BUS_FMT_RGB888_1X24;
> +
> +	if (max_bpc >=3D 16 && info->bpc =3D=3D 16) {
> +		if (info->color_formats & DRM_OUTPUT_COLOR_FORMAT_YCBCR444)
> +			output_fmts[i++] =3D MEDIA_BUS_FMT_YUV16_1X48;
> +
> +		output_fmts[i++] =3D MEDIA_BUS_FMT_RGB161616_1X48;
> +	}
> +
> +	if (max_bpc >=3D 12 && info->bpc >=3D 12) {
> +		if (info->color_formats & DRM_OUTPUT_COLOR_FORMAT_YCBCR422)
> +			output_fmts[i++] =3D MEDIA_BUS_FMT_UYVY12_1X24;
> +
> +		if (info->color_formats & DRM_OUTPUT_COLOR_FORMAT_YCBCR444)
> +			output_fmts[i++] =3D MEDIA_BUS_FMT_YUV12_1X36;
> +
> +		output_fmts[i++] =3D MEDIA_BUS_FMT_RGB121212_1X36;
> +	}

[Severity: High]
Are these info->color_formats checks missing BIT()?  drm_parse_cea_ext()
populates info->color_formats with BIT(DRM_OUTPUT_COLOR_FORMAT_*), so
masking against the raw enum values tests RGB444 (bit 0) for YCBCR444 and
YCBCR444 (bit 1) for YCBCR422, while never checking YCBCR422 (bit 2).

Putting MEDIA_BUS_FMT_RGB888_1X24 at index 0 also overrides the deep-color
and YUV priority described in the comment above.  In addition, 16-bpc
formats are advertised even though priv->bridge.max_bpc is 12, and neither
get_output_bus_fmts nor get_input_bus_fmts handles MEDIA_BUS_FMT_UYYVYY*
formats for YCbCr 4:2:0 negotiation.

[ ... ]

> +	if (bits_nr & RESET_CIPHER_ENGINE) {
> +		/* reset for the cipher engine */
> +		meson_ivcs_hdmi_reset_reg_bit(priv, HDCP_CTRL_IVCTX, 2);
> +	}

[Severity: Low]
Does meson_ivcs_hdmi_reset_reg_bit() leave the HDCP cipher engine held in
reset?  HDCP_CTRL_IVCTX bit 2 is documented in meson_ivcs_hdmi.h as
active-low reg_cp_resetn, but meson_ivcs_hdmi_reset_reg_bit() pulses 1 to 0
and leaves the bit cleared.

[ ... ]

> +	if (bits_nr & RESET_PFIFO) {
> +		/* PCLK to TCLK Video FIFO Software reset */
> +		meson_ivcs_hdmi_reset_reg_bit(priv, PWD_SRST_IVCTX, 1);
> +
> +		/* clear pfifo intr */
> +		regmap_set_bits(priv->regmap_core, INTR2_SW_TPI_IVCTX, BIT_INTR2_SW_TC=
LK_STABLE);
> +	}

[Severity: Medium]
Can regmap_set_bits() fail to clear BIT_INTR2_SW_TCLK_STABLE on this
write-1-to-clear register?  regmap_set_bits() passes force_write =3D false =
to
_regmap_update_bits(), which skips the write whenever the bit is already 1,
and when the bit is 0 the read-modify-write writes back any other set W1C
status bits (such as BIT_INTR2_SW_HASH_DONE).  A direct regmap_write() of
BIT_INTR2_SW_TCLK_STABLE avoids both issues.

[ ... ]

> +	/* Configure the pixel to TMDS path */
> +	regmap_write(priv->regmap_core, P2T_CTRL_IVCTX,
> +		     FIELD_PREP(REG_PACK_MODE_MASK, color_depth) |
> +		     FIELD_PREP(P2T_CTRL_IVCTX_DC_PKT_EN,
> +				color_depth !=3D COLORDEPTH_24B));

[Severity: High]
Does FIELD_PREP(REG_PACK_MODE_MASK, color_depth) corrupt 10-bpc and 12-bpc
deep-color modes?  color_depth holds raw bpc values (8, 10, 12), while
REG_PACK_MODE_MASK is GENMASK(1, 0), so 10 truncates to 2 (36-bit packing)
and 12 truncates to 0 (24-bit packing with DC_PKT_EN set).  color_depth
needs to be mapped to the 2-bit register encoding (0..3) first.

[ ... ]

> +	while (loop--) {
> +		regmap_read_poll_timeout(priv->regmap_core, SYS_STAT_IVCTX, rd_data,
> +					 (rd_data & SYS_STAT_P_STABLE) =3D=3D
> +					 SYS_STAT_P_STABLE,
> +					 10,
> +					 POLL_TIMEOUT_MS * USEC_PER_MSEC);
> +
> +		if (!meson_ivcs_hdmi_is_deep_phase_unstable(priv, cs, cd))
> +			break;
> +
> +		meson_ivcs_hdmi_soft_reset(priv, RESET_PFIFO);
> +	}

[Severity: Medium]
What happens if regmap_read_poll_timeout() returns -ETIMEDOUT here?  Because
the return value is ignored, YCbCr422, 8-bpc, and 10-bpc modes (whose
expected GCP_CUR_STAT phase value is 0x0) silently treat a 0 reset value as
a stable phase lock, while 12-bpc (expecting 0x2) repeats all 20 full 10 ms
polls at 10 us intervals, stalling atomic_enable for 200 ms.

[ ... ]

> +	drm_atomic_helper_connector_hdmi_update_infoframes(connector, state);
> +
> +	meson_ivcs_hdmi_setup(priv, crtc_state, &connector->display_info,
> +			      &conn_state->hdmi);

[Severity: Medium]
Should drm_atomic_helper_connector_hdmi_update_infoframes() be called after
meson_ivcs_hdmi_setup()?  Calling it beforehand programs the TPI infoframe
buffers before meson_ivcs_hdmi_setup() asserts RESET_SOFTWARE_LOGIC and
RESET_HW_TPI and enables TPI_SC_IVCTX_OUTPUT_MODE, risking cleared or
disabled infoframe transmission.

> +
> +	if (!priv->phy_is_on) {
> +		int ret;
> +
> +		ret =3D phy_power_on(priv->phy);
> +		if (ret)
> +			drm_err(bridge->dev, "Failed to turn on PHY\n");
> +		else
> +			priv->phy_is_on =3D true;
> +	}
> +}
> +
> +static void meson_ivcs_hdmi_bridge_atomic_disable(struct drm_bridge *bri=
dge,
> +						  struct drm_atomic_commit *state)
> +{
> +	struct meson_ivcs_hdmi *priv =3D bridge_to_meson_ivcs_hdmi(bridge);
> +
> +	if (priv->phy_is_on) {
> +		int ret;
> +
> +		ret =3D phy_power_off(priv->phy);
> +		if (ret) {
> +			drm_err(bridge->dev, "Failed to turn off PHY\n");
> +			return;
> +		}
> +
> +		priv->phy_is_on =3D false;
> +	}
> +}

[Severity: Medium]
Can concurrent HDMI audio callbacks race with atomic_enable() and
atomic_disable() on priv->phy_is_on and the shared hardware registers?

CPU0                                  CPU1
meson_ivcs_hdmi_audio_prepare()
  if (!priv->phy_is_on) /* false */
                                      meson_ivcs_hdmi_bridge_atomic_disable=
()
                                        phy_power_off(priv->phy)
                                        priv->phy_is_on =3D false
  meson_ivcs_hdmi_audio_set_interface()  <-- PHY off / regs race

Similarly, atomic_enable() pulses HDMITX_TOP_SW_RESET, RESET_SOFTWARE_LOGIC,
and RESET_HW_TPI without holding a lock shared with the audio callbacks, so
concurrent audio setup can be clobbered mid-programming.  A driver mutex
shared across atomic_enable, atomic_disable, and the hdmi_audio_* callbacks
would serialize these transitions.

[ ... ]

> +	if (meson_ivcs_hdmi_ddc_tx_err_check(priv)) {
> +		mutex_unlock(&priv->ddc_mutex);
> +		ret =3D -EINVAL;
> +	}
> +
> +	meson_ivcs_hdmi_ddc_tx_scdc_clr(priv, val);
> +	meson_ivcs_hdmi_ddc_tx_error_check(priv, ret);
> +
> +	meson_ivcs_hdmi_ddc_tx_disable(priv);
> +
> +	mutex_unlock(&priv->ddc_mutex);

[Severity: High]
Does meson_ivcs_hdmi_ddcm_write() double-unlock priv->ddc_mutex on a DDC
error?  When meson_ivcs_hdmi_ddc_tx_err_check() returns true, the function
unlocks priv->ddc_mutex without returning, runs the DDC abort/reset/disable
cleanup unlocked, and then calls mutex_unlock(&priv->ddc_mutex) a second
time.

[ ... ]

> +	u8 val =3D meson_ivcs_hdmi_ddc_tx_hdcp2x_check(priv);
> +	u8 seg_index;
> +
> +	/* One EDID block is 128 bytes; reject anything larger */
> +	if (len > 128)
> +		return -EINVAL;
> +
> +	mutex_lock(&priv->ddc_mutex);

[Severity: Medium]
Can calling meson_ivcs_hdmi_ddc_tx_hdcp2x_check() before acquiring
priv->ddc_mutex race on SCDC_CTL_REG_DDC_STALL_REQ?

CPU0                                  CPU1
meson_ivcs_hdmi_ddcm_write()
  ddc_tx_hdcp2x_check() /* sets bit */
  mutex_lock(&priv->ddc_mutex)
                                      meson_ivcs_hdmi_get_edid_block()
                                        ddc_tx_hdcp2x_check() /* sets bit */
                                        mutex_lock(&priv->ddc_mutex) /* wai=
ts */
  ddc_tx_scdc_clr() /* clears bit */
  mutex_unlock(&priv->ddc_mutex)
                                        /* runs DDC with stall bit clear */

Both meson_ivcs_hdmi_ddcm_write() and meson_ivcs_hdmi_get_edid_block() call
meson_ivcs_hdmi_ddc_tx_hdcp2x_check() outside priv->ddc_mutex, and here it
also runs before the len > 128 check, leaving SCDC_CTL_REG_DDC_STALL_REQ
stuck set on an early -EINVAL return.

[ ... ]

> +static int tpi_infoframe_wrrd(struct meson_ivcs_hdmi *priv, u16 info_typ=
e,
> +			      const u8 *body, u8 len)
> +{
> +	u8 sel;
> +
> +	if (len > HDMI_MAX_INFOFRAME_SIZE)
> +		return -EINVAL;

[Severity: Medium]
Does checking len > HDMI_MAX_INFOFRAME_SIZE reject valid packed infoframes?
write_infoframe() in drm_hdmi_state_helper.c passes the full packed length
(4-byte header plus payload, up to HDMI_INFOFRAME_SIZE(MAX) =3D 31 bytes),
whereas HDMI_MAX_INFOFRAME_SIZE is payload-only (27 bytes), so every SPD
(29 bytes) and HDR DRM (30 bytes) infoframe is rejected with -EINVAL even
though the hardware buffer holds TPI_INFO_PACKET_SIZE (31) bytes.  In
addition, meson_ivcs_hdmi_infoframe_set() narrows size_t len to u8 before
this check.

[ ... ]

> +	/* CTS is generated from the measured TMDS clock, no FRL */
> +	regmap_clear_bits(priv->regmap_core, ACR_CTS_CLK_DIV_IVCTX,
> +			  ACR_CTS_CLK_DIV_IVCTX_FRL_SEL);

[Severity: Medium]
Should ACR_CTRL_IVCTX_ACR_EN be enabled here?  meson_ivcs_hdmi.h documents
that the vendor audio flow programs 0x02 into ACR_CTRL_IVCTX to enable ACR
and automatic CTS generation, but ACR_CTRL_IVCTX is never written anywhere
in the driver, leaving HDMI audio clock recovery disabled if reset clears
it.

> +
> +	if (cs =3D=3D DRM_OUTPUT_COLOR_FORMAT_YCBCR420)
> +		/* half of the pixels are carried by the TMDS link */
> +		pixel_freq =3D tmds_char_rate * 16 / bpc;
> +	else if (cs !=3D DRM_OUTPUT_COLOR_FORMAT_YCBCR422)
> +		pixel_freq =3D tmds_char_rate * 8 / bpc;
> +
> +	if (cs =3D=3D DRM_OUTPUT_COLOR_FORMAT_YCBCR422)
> +		n =3D meson_ivcs_hdmi_audio_get_n_paras(sample_rate,
> +						      COLORDEPTH_24B,
> +						      pixel_freq / 1000);
> +	else if (cs =3D=3D DRM_OUTPUT_COLOR_FORMAT_YCBCR420)
> +		n =3D meson_ivcs_hdmi_audio_get_n_paras(sample_rate, bpc,
> +						      pixel_freq / 2 / 1000);
> +	else
> +		n =3D meson_ivcs_hdmi_audio_get_n_paras(sample_rate, bpc,
> +						      pixel_freq / 1000);

[Severity: High]
Do these raw 64-bit divisions break 32-bit builds?  DRM_MESON supports 32-b=
it
ARM and COMPILE_TEST (with DRM_MESON_IVCS_HDMI defaulting to y), so dividing
unsigned long long tmds_char_rate and pixel_freq directly instead of using
div_u64() causes undefined __aeabi_uldivmod / __udivdi3 link failures.

[ ... ]

> +	regmap_write(priv->regmap_core, AUD_MODE_IVCTX, aud_mode);
> +	regmap_write(priv->regmap_core, AUD_EN_IVCTX,
> +		     AUD_EN_IVCTX_AUD_IN_EN | AUD_EN_IVCTX_AUD_PKT_EN);
> +
> +	/* Release the audio input path from reset */
> +	regmap_clear_bits(priv->regmap_core, AIP_RST_IVCTX,
> +			  AIP_RST_IVCTX_AIP_SOFT_RST);
> +
> +	/* Restore the mute state */
> +	meson_ivcs_hdmi_audio_mute_op(priv, priv->audio_muted);
> +}

[Severity: Medium]
Can releasing AIP_RST_IVCTX_AIP_SOFT_RST with AUD_EN_IVCTX_AUD_PKT_EN set
and mute bits cleared emit an unmuted audio glitch before
meson_ivcs_hdmi_audio_mute_op() restores priv->audio_muted?

Two related issues in meson_ivcs_hdmi_audio_set_interface() and
meson_ivcs_hdmi_audio_prepare(): fmt->fmt is checked only via
fmt->fmt !=3D HDMI_SPDIF without rejecting unsupported DAI formats or
inverted clock polarities (bit_clk_inv/frame_clk_inv), and
meson_ivcs_hdmi_audio_prepare() ignores the return value of
drm_atomic_helper_connector_hdmi_update_audio_infoframe().

> +
> +static int meson_ivcs_hdmi_audio_prepare(struct drm_bridge *bridge,
> +					 struct drm_connector *connector,
> +					 struct hdmi_codec_daifmt *fmt,
> +					 struct hdmi_codec_params *hparms)
> +{
> +	struct meson_ivcs_hdmi *priv =3D bridge_to_meson_ivcs_hdmi(bridge);
> +	struct drm_connector_hdmi_state *hdmi =3D &connector->state->hdmi;
> +
> +	/* N/CTS generation needs an active TMDS clock */
> +	if (!priv->phy_is_on || !hdmi->tmds_char_rate)
> +		return -ENODEV;

[Severity: High]
Can dereferencing connector->state without holding
drm_mode_config.connection_mutex cause a use-after-free?  ALSA invokes
hdmi_audio_prepare() without DRM modeset locks:

CPU0                                  CPU1
meson_ivcs_hdmi_audio_prepare()
  hdmi =3D &connector->state->hdmi
                                      drm_atomic_helper_swap_state()
                                        connector->state =3D new_conn_state
                                      drm_atomic_state_default_clear()
                                        kfree(old_conn_state)
  meson_ivcs_hdmi_audio_set_interface(..., hdmi)
    meson_ivcs_hdmi_audio_set_acr(..., hdmi->output_bpc, ...)
      ... / bpc                       <-- use-after-free (and possible / 0)

Caching the active HDMI parameters under a driver mutex in atomic_enable()
and atomic_disable() avoids reading connector->state from audio callbacks.

[ ... ]

> +	.hdmi_clear_audio_infoframe =3D meson_ivcs_hdmi_clear_audio_infoframe,
> +	.hdmi_write_audio_infoframe =3D meson_ivcs_hdmi_write_audio_infoframe,
> +	.hdmi_clear_avi_infoframe =3D meson_ivcs_hdmi_clear_avi_infoframe,
> +	.hdmi_write_avi_infoframe =3D meson_ivcs_hdmi_write_avi_infoframe,
> +	.hdmi_clear_spd_infoframe =3D meson_ivcs_hdmi_clear_spd_infoframe,
> +	.hdmi_write_spd_infoframe =3D meson_ivcs_hdmi_write_spd_infoframe,
> +	.hdmi_clear_hdmi_infoframe =3D meson_ivcs_hdmi_clear_hdmi_infoframe,
> +	.hdmi_write_hdmi_infoframe =3D meson_ivcs_hdmi_write_hdmi_infoframe,

[Severity: Medium]
Are SPD and HDR DRM infoframes ever actually wired up?  priv->bridge.ops
omits both DRM_BRIDGE_OP_HDMI_SPD_INFOFRAME and
DRM_BRIDGE_OP_HDMI_HDR_DRM_INFOFRAME, so drm_bridge_connector_init() never
installs the SPD handler (leaving the SPD callbacks as dead code), and
hdmi_clear/write_hdr_drm_infoframe callbacks are missing altogether despite
the commit message claiming AVI/SPD/Audio/Vendor/DRM infoframe generation
and max_bpc =3D 12 advertising HDR_OUTPUT_METADATA.

[ ... ]

> +	regmap_write(priv->regmap_core, INTR3_MASK_IVCTX, 0xff);
> +
> +	/* Clear all interrupts */
> +	regmap_write(priv->regmap_top, HDMITX_TOP_INTR_STAT_CLR, 0x1ff);

[Severity: High]
Should meson_ivcs_hdmi_hw_init() mask HDMITX_TOP_INTR_MASKN to 0 before
enabling INTR3_MASK_IVCTX and requesting the IRQ?  If firmware leaves
HDMITX_TOP_INTR_MASKN unmasked, an HPD or core interrupt can fire between
devm_request_threaded_irq() and drm_bridge_add(), waking
meson_ivcs_hdmi_irq() to lock an uninitialized priv->bridge.hpd_mutex, and
an unmasked HDMITX_TOP_INTR_CORE is never cleared in INTR3_IVCTX by the
handlers, risking an interrupt storm on boot.

[ ... ]

> +	/* Control signals for the repeat count */
> +	regmap_update_bits(priv->regmap_core, HBLANK_REKEY_CONTROL_IVCTX,
> +			   HBLANK_REKEY_REG_CTRL_EN_MASK,
> +			   FIELD_PREP(HBLANK_REKEY_REG_CTRL_EN_MASK,
> +				      HBLANK_REKEY_REG_CTRL_EN));

[Severity: Medium]
Does FIELD_PREP() double-shift HBLANK_REKEY_REG_CTRL_EN here?
HBLANK_REKEY_REG_CTRL_EN_MASK is GENMASK(7, 3) and HBLANK_REKEY_REG_CTRL_EN
is defined as BIT(3) (8), so FIELD_PREP() shifts it left by 3 again and
writes BIT(6) (0x40) instead of BIT(3).

[ ... ]

> +static void meson_ivcs_hdmi_hw_exit(struct meson_ivcs_hdmi *priv)
> +{
> +	phy_exit(priv->phy);
> +
> +	regmap_write(priv->regmap_core, INTR3_MASK_IVCTX, 0);
> +
> +	mutex_destroy(&priv->tpi_mutex);
> +	mutex_destroy(&priv->ddc_mutex);
> +}

[Severity: High]
Can tearing down priv->phy, tpi_mutex, ddc_mutex, and devm-managed regmaps
on component unbind cause a use-after-free if userspace still holds an open
DRM file descriptor?

CPU0                                  CPU1
meson_drv_unbind()
  drm_dev_put(drm) /* fd still open */
  component_unbind_all()
    meson_ivcs_hdmi_unbind()
      drm_bridge_remove(&priv->bridge)
      meson_ivcs_hdmi_hw_exit(priv)
        mutex_destroy(&priv->tpi_mutex)
    devres_release_group() /* frees regmaps */
                                      ALSA -> hdmi-audio-codec
                                        meson_ivcs_hdmi_audio_prepare()
                                          regmap_write(...)  <-- use-after-=
free

The child hdmi-audio-codec platform device is only unregistered in
drm_connector_cleanup() on the final drm_dev_put().  Using
drm_bridge_unplug() with drm_bridge_enter()/drm_bridge_exit() guards around
hardware accesses and destroying the mutexes in drm_bridge_funcs.destroy
would prevent post-unbind accesses.

[ ... ]

> +	/* Get the interrupt status firstly */
> +	regmap_read(priv->regmap_top, HDMITX_TOP_INTR_STAT, &top_intr_state);
> +
> +	/* unexpected irq, clear the interrupts and return IRQ_NONE */
> +	if (!(top_intr_state & (HDMITX_TOP_INTR_HPD_FALL |
> +				HDMITX_TOP_INTR_HPD_RISE |
> +				HDMITX_TOP_INTR_CORE))) {
> +		/* Clear the interrupts */
> +		meson_ivcs_intr_status_init_clear(priv);
> +		return IRQ_NONE;
> +	}

[Severity: Medium]
Can calling meson_ivcs_intr_status_init_clear() on the IRQ_NONE path drop
HPD interrupts?  meson_ivcs_intr_status_init_clear() performs a second read
of HDMITX_TOP_INTR_STAT and clears every set bit, so an HPD interrupt
arriving during a shared IRQ from another device is cleared and lost while
returning IRQ_NONE.  Clearing non-HPD TOP interrupts while returning
IRQ_NONE also violates IRQF_SHARED semantics; the handler should return
IRQ_NONE without touching HDMITX_TOP_INTR_STAT_CLR and clear only the
sampled top_intr_state bits on the handled path.

[ ... ]

> +	priv->next_bridge =3D devm_drm_of_get_bridge(dev, dev->of_node, 1, 0);

[Severity: Medium]
Does devm_drm_of_get_bridge() leave priv->next_bridge unreferenced?
devm_drm_of_get_bridge() is deprecated for new drivers and delegates to
of_drm_find_bridge(), which calls drm_bridge_put() before returning, so
priv->next_bridge can become a dangling pointer if the downstream bridge is
removed.  Obtaining a counted reference with
of_drm_get_bridge_by_endpoint() and storing it in priv->bridge.next_bridge
keeps the lifetime pinned.

> +	if (IS_ERR(priv->next_bridge)) {
> +		/*
> +		 * No panel/bridge behind port@1 (e.g. only an hdmi-connector
> +		 * node). This bridge itself provides detect/EDID/HPD/HDMI ops,
> +		 * so it can be the end of the chain: DRM core will create a
> +		 * bridge connector for it.
> +		 */
> +		dev_warn(dev, "No next bridge from port@1, use bridge connector");
> +		priv->next_bridge =3D NULL;
> +	}

[Severity: Medium]
Should this fallback check PTR_ERR(priv->next_bridge) =3D=3D -ENODEV instea=
d of
catching every error?  If a downstream bridge on port@1 has not probed yet,
devm_drm_of_get_bridge() returns -EPROBE_DEFER, which is silently swallowed
here and permanently drops the downstream bridge from the chain.  The
dev_warn() format string is also missing a trailing newline.

> +
> +	mutex_init(&priv->tpi_mutex);
> +	mutex_init(&priv->ddc_mutex);
> +
> +	ret =3D meson_ivcs_hdmi_hw_init(priv, dev);
> +	if (ret)
> +		return ret;

[Severity: Low]
If phy_init() fails inside meson_ivcs_hdmi_hw_init(), this error path
returns without clearing INTR3_MASK_IVCTX back to 0 or calling
mutex_destroy() on tpi_mutex and ddc_mutex, unlike meson_ivcs_hdmi_hw_exit(=
).

[ ... ]

> +	ret =3D devm_request_threaded_irq(dev, irq, meson_ivcs_hdmi_hardirq,
> +					meson_ivcs_hdmi_irq, IRQF_SHARED,
> +					dev_name(dev), priv);
> +	if (ret)
> +		goto err_hw_exit;

[Severity: Medium]
Can meson_ivcs_hdmi_irq() run before drm_bridge_add() initializes
priv->bridge.hpd_mutex?  devm_drm_bridge_alloc() zero-initializes the
bridge without calling mutex_init(&bridge->hpd_mutex), which only happens
later in drm_bridge_add(), so an interrupt firing in this window calls
drm_bridge_hpd_notify() on an uninitialized mutex.

[ ... ]

> +	priv->bridge.ops =3D DRM_BRIDGE_OP_DETECT | DRM_BRIDGE_OP_EDID |
> +			   DRM_BRIDGE_OP_HPD | DRM_BRIDGE_OP_HDMI |
> +			   DRM_BRIDGE_OP_HDMI_AUDIO;
> +	priv->bridge.type =3D DRM_MODE_CONNECTOR_HDMIA;

[Severity: Medium]
Should priv->bridge.supported_hdmi_ver be set (for example to
HDMI_VERSION_2_0) and hdmi_scrambler_enable/disable wired up?  Leaving
supported_hdmi_ver at HDMI_VERSION_UNKNOWN triggers DRM_WARN() in
drm_bridge_add() on every bind, leaves connector->hdmi.max_tmds_char_rate
at 0, and bypasses DRM core SCDC scrambling and hotplug resync helpers.

[ ... ]

> +	priv->bridge.supported_formats =3D BIT(HDMI_COLORSPACE_RGB) |
> +					 BIT(HDMI_COLORSPACE_YUV422) |
> +					 BIT(HDMI_COLORSPACE_YUV444) |
> +					 BIT(HDMI_COLORSPACE_YUV420);

[Severity: Low]
priv->bridge.supported_formats is documented as a bitmask of
enum drm_output_color_format rather than enum hdmi_colorspace, which swaps
the bit positions of YUV422 and YUV444.  All four bits happen to be set
today, so it evaluates to 0xf, but using BIT(DRM_OUTPUT_COLOR_FORMAT_*)
avoids a latent bug if one format is ever removed.

[ ... ]

> +static void meson_ivcs_hdmi_unbind(struct device *dev, struct device *ma=
ster,
> +				   void *data)
> +{
> +	struct meson_ivcs_hdmi *priv =3D dev_get_drvdata(dev);
> +
> +	meson_ivcs_hdmi_disable_hpd(&priv->bridge);
> +
> +	drm_bridge_remove(&priv->bridge);
> +
> +	meson_ivcs_hdmi_hw_exit(priv);
> +}

[Severity: Medium]
Can an in-flight or newly arriving IRQ race with drm_bridge_remove() and
meson_ivcs_hdmi_hw_exit() during unbind?  component_unbind() releases the
devm-managed IRQ only after meson_ivcs_hdmi_unbind() returns:

CPU0                                  CPU1
meson_ivcs_hdmi_unbind()
  meson_ivcs_hdmi_disable_hpd()
  drm_bridge_remove(&priv->bridge)
    mutex_destroy(&bridge->hpd_mutex)
  meson_ivcs_hdmi_hw_exit(priv)
                                      meson_ivcs_hdmi_irq()
                                        drm_bridge_hpd_notify()
                                          mutex_lock(&bridge->hpd_mutex)
                                            <-- destroyed mutex

Calling devm_free_irq() before drm_bridge_remove() (as meson_dw_hdmi_unbind=
()
does) synchronizes and stops the IRQ handler before teardown.

[ ... ]

> +static int meson_ivcs_hdmi_probe(struct platform_device *pdev)
> +{
> +	return component_add(&pdev->dev, &meson_ivcs_hdmi_ops);
> +}

[Severity: Medium]
Does deferring registration to component_ops.bind() prevent this bridge from
ever binding under meson_drv?  meson_drv.c only matches legacy
meson-*-dw-hdmi compatibles in components_dev_match[] and expects newer
standalone bridges to call drm_bridge_add() directly in probe(); because
meson_ivcs_hdmi_bind() never uses master or data, registering the bridge in
probe() (like meson_dw_mipi_dsi.c) avoids deferring indefinitely.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-ivcs-bridg=
e-v1-0-fafd18e39de8@amlogic.com?part=3D1
