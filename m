Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E91A3606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:32:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oGiXvF0j
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5E25F10E0C5;
	Wed, 30 Dec 2026 06:32:38 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B4EAF10E0C5
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:32:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id CA57861273;
 Wed, 30 Dec 2026 06:32:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2544D1F000D9;
 Wed, 30 Dec 2026 06:32:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798612350;
 bh=d9rpMp+6xcjV/QuBYJV9KkQPM1eSdATRiNL06lYH2Ds=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=oGiXvF0jH4awW4/dJqtsfKacWbSjvaiyXAaeaYLF6DdvFNz7c0gmRPyrnDF7fqWVT
 A7b2A9gQ9vc7mnOTzkxOSQrp1EGUteQ4waCabBM8cHw1pzI8Dsq4OslnNMC+NEbtg8
 8jvicG8tRLBnaGlr6/I97AoBnlDiN0Zjv/7iekp96kjWiRcuht4wr5twEkZ5DKyHtt
 tsIERwVEeMzeVQengeIZDb1YsGHq6STnTjCIj5Wk5MtvgGxFLOz0zdDOhhsyeg5YaC
 6uayuz9SXrp3NVR14ZdDrp07h7eWloxZpNLxDZyfc5SoYBZeLszj8KZt27v18DT1qS
 1Em7Ocxm3/P2Q==
Message-ID: <sashiko-outbox-292360@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 11/25] drm/msm/dcp: Add HFI DSI and panel commands
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261230-jshekhar-dcp-v4-v5-11-a036104d5bbf@oss.qualcomm.com>
References: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
 <20261230-jshekhar-dcp-v4-v5-11-a036104d5bbf@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 06:32:29 +0000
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

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] drm/msm/dcp: off-by-one DSC chroma_format and color_space enums
- [Medium] drm/msm/dcp: dcp_hfi_dsi_configure() hardcodes 8-bit mode for
  10-bit panels
- [Medium] drm/msm/dcp: dcp_hfi_dsi_configure() miscomputes DSI link
  clock
- [Medium] drm/msm/dcp: dcp_hfi_dcs_transfer() rejects 0-parameter
  generic DSI transfers
- [Medium] drm/msm/dcp: dcp_hfi_dsi_configure() hardcodes slices_per_pkt
  and h_sync_pulse
- [Low] drm/msm/dcp: dcp_hfi_dsi_configure() ignores cfg->dma_sched_line
- [Low] drm/msm/dcp: struct dcp_dsi_hfi_config kernel-doc omits all
  members
- [Low] drm/msm/dcp: dead clk_rate_hz stores and duplicate HFI log
  prefix
--

commit e78291993dba8596b0a162444f0d0485727e6043
Author: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

drm/msm/dcp: Add HFI DSI and panel commands

This commit adds HFI helpers for DSI display session management, panel
initialization, mode validation, and DCS transfers so Linux can drive DSI
panels owned by DCP firmware.

> diff --git a/drivers/gpu/drm/msm/dcp/dcp_dsi_config.h b/drivers/gpu/drm/m=
sm/dcp/dcp_dsi_config.h
> new file mode 100644
> index 0000000000000..cfd822fd2fc86
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/dcp/dcp_dsi_config.h
> @@ -0,0 +1,72 @@

[ ... ]

> +/**
> + * struct dcp_dsi_hfi_config - DSI configuration passed to HFI.
> + *
> + * This contains the DSI output configuration plus mode-dependent values
> + * assembled before the HFI configuration commands are sent.
> + */
> +struct dcp_dsi_hfi_config {

[Severity: Low]
This kernel-doc comment uses /** without documenting any of the 36 fields in
struct dcp_dsi_hfi_config, which triggers scripts/kernel-doc warnings on W=
=3D1
and htmldocs builds.  Either document the members or change /** to a plain =
/*
comment.

> diff --git a/drivers/gpu/drm/msm/dcp/dcp_hfi_dsi.c b/drivers/gpu/drm/msm/=
dcp/dcp_hfi_dsi.c
> new file mode 100644
> index 0000000000000..2f8aaca6f3470
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/dcp/dcp_hfi_dsi.c
> @@ -0,0 +1,166 @@

[ ... ]

> +	info->refresh_rate    =3D drm_mode_vrefresh(mode);
> +	info->clk_rate_hz_lo =3D lower_32_bits((u64)mode->clock * 1000);
> +	info->clk_rate_hz_hi =3D upper_32_bits((u64)mode->clock * 1000);
> +}
> +
> +static void dcp_hfi_dump_mode_info(struct dcp_hfi *hfi, const char *cmd,
> +				   u32 session_id,
> +				   const struct hfi_display_mode_info *info)
> +{
> +	dev_dbg(hfi->dev,
> +		"HFI %s s=3D%u h=3D%u/%u/%u/%u v=3D%u/%u/%u/%u p=3D%u/%u r=3D%u clk=3D=
%llu sz=3D%u\n",

[ ... ]

> +	dcp_hfi_fill_mode_info(&info, mode);
> +	info.clk_rate_hz_lo =3D lower_32_bits(clk_rate_hz);
> +	info.clk_rate_hz_hi =3D upper_32_bits(clk_rate_hz);
> +	dcp_hfi_dump_mode_info(hfi, "HFI MODE_VALIDATE", session_id, &info);

[Severity: Low]
Can dcp_hfi_fill_mode_info() take clk_rate_hz directly instead of computing
clk_rate_hz_lo and clk_rate_hz_hi from mode->clock?  Both of its callers
(dcp_hfi_display_mode_validate() and dcp_hfi_display_set_mode()) immediately
overwrite those fields unconditionally.

Also, dcp_hfi_dump_mode_info() already prepends "HFI " to its format string,
while both callers pass "HFI MODE_VALIDATE" and "HFI SET_MODE", producing a
duplicated "HFI HFI " prefix in dev_dbg() logs.

> diff --git a/drivers/gpu/drm/msm/dcp/dcp_hfi_dsi_config.c b/drivers/gpu/d=
rm/msm/dcp/dcp_hfi_dsi_config.c
> new file mode 100644
> index 0000000000000..f98b6a4d0c9c4
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/dcp/dcp_hfi_dsi_config.c
> @@ -0,0 +1,629 @@

[ ... ]

> +	num_props++;
> +	p +=3D HFI_PACK(p, HFI_PROPERTY_PANEL_OPERATING_MODE,
> +		       is_cmd_mode ? HFI_PANEL_CMD_MODE_8_BIT :
> +		       HFI_PANEL_VIDEO_MODE_8_BIT);

[Severity: Medium]
Does HFI_PROPERTY_PANEL_OPERATING_MODE misconfigure 10-bit panels?

dcp_bpp_to_hfi() maps 30 bpp (MIPI_DSI_FMT_RGB101010) to HFI_PANEL_BPP_30,
and HFI_PROPERTY_PANEL_COMPRESSION_DATA forwards 10-bpc DSC via
cfg->dsc->bits_per_component, while enum hfi_panel_modes in
drivers/gpu/drm/msm/dcp/hfi/hfi_defs_panel.h defines distinct
HFI_PANEL_VIDEO_MODE_10_BIT and HFI_PANEL_CMD_MODE_10_BIT values.  Always
sending an 8-bit operating mode gives firmware conflicting color-depth
settings and can cause panel init rejection or wrong pipeline setup.

[ ... ]

> +	num_props++;
> +	p +=3D HFI_PACK(p, HFI_PROPERTY_PANEL_DMA_SCHEDULE_WINDOW, dma_win);
> +	payload[0] =3D num_props;

[Severity: Low]
Should dcp_hfi_dsi_configure() also pack cfg->dma_sched_line as
HFI_PROPERTY_PANEL_DMA_SCHEDULE_LINE?  struct dcp_dsi_hfi_config exposes
dma_sched_line alongside dma_sched_window and hfi_properties_panel.h defines
HFI_PROPERTY_PANEL_DMA_SCHEDULE_LINE, but cfg->dma_sched_line is never read
or sent to firmware, so any caller setting it would have it silently droppe=
d.

[ ... ]

> +	/* HFI PANEL_CLOCKRATE carries the selected DSI bit clock per lane. */
> +	if (cfg->dsc && cfg->dsc->bits_per_pixel)
> +		link_bpp_x16 =3D cfg->dsc->bits_per_pixel;
> +	clk_hz =3D dsi->hs_rate ? dsi->hs_rate :
> +		div_u64((u64)mode->clock * 1000 * link_bpp_x16,
> +			num_lanes * 16);

[Severity: Medium]
Does this clk_hz calculation produce the wrong per-lane DSI bit clock for
video-mode DSC panels and for panels that set dsi->hs_rate?

In video mode, DSC compresses only active pixels (hdisplay) while horizontal
blanking (htotal - hdisplay) stays uncompressed (see
dsi_adjust_pclk_for_compression() in drivers/gpu/drm/msm/dsi/dsi_host.c), so
scaling the entire mode->clock by cfg->dsc->bits_per_pixel under-calculates
the required link clock.

Also, dsi->hs_rate in struct mipi_dsi_device is documented as the
peripheral's maximum HS lane frequency rather than a forced mode bit clock,
so selecting it unconditionally whenever non-zero overrides the mode-comput=
ed
clock with the hardware maximum.  The calculation also does not account for
cfg->num_ctrls (dual-DSI link splitting) or cfg->cphy_mode (16/7
symbol-to-bit encoding) even though dcp_hfi_dsi_configure() accepts and pac=
ks
both.

[ ... ]

> +	if (cfg->dsc) {
> +		u32 chroma_format =3D 0;
> +		u32 color_space =3D 0;
> +
> +		if (cfg->dsc->native_422)
> +			chroma_format =3D 1;
> +		else if (cfg->dsc->native_420)
> +			chroma_format =3D 2;
> +		if (cfg->dsc->native_422 || cfg->dsc->native_420)
> +			color_space =3D 1;

[Severity: High]
Are chroma_format and color_space off by one compared to the HFI wire enums?

Both enums in drivers/gpu/drm/msm/dcp/hfi/hfi_defs_panel.h are 1-based:

drivers/gpu/drm/msm/dcp/hfi/hfi_defs_panel.h:
enum hfi_panel_chroma_format_type {
	HFI_PANEL_CHROMA_FORMAT_444     =3D 1,
	HFI_PANEL_CHROMA_FORMAT_422     =3D 2,
	HFI_PANEL_CHROMA_FORMAT_420     =3D 3,
};

enum hfi_panel_color_space_type {
	HFI_PANEL_COLOR_SPACE_RGB     =3D 1,
	HFI_PANEL_COLOR_SPACE_YUV     =3D 2,
};

Every DSC panel therefore receives invalid or misclassified values in
HFI_PROPERTY_PANEL_COMPRESSION_DATA (for example, standard RGB 4:4:4 sends 0
for both fields, and YUV 4:2:2 sends HFI_PANEL_CHROMA_FORMAT_444 and
HFI_PANEL_COLOR_SPACE_RGB), breaking DSC display bringup.  Use the
HFI_PANEL_CHROMA_FORMAT_* and HFI_PANEL_COLOR_SPACE_* constants directly.

[ ... ]

> +		*p++ =3D cfg->dsc->slice_height;
> +		*p++ =3D cfg->dsc->slice_width;
> +		*p++ =3D 1; /* one slice per packet */
> +		*p++ =3D cfg->dsc->bits_per_component;

[Severity: Medium]
Should slices_per_pkt check MIPI_DSI_MODE_DSC_ALL_SLICES_IN_PKT and use
cfg->dsc->slice_count instead of hardcoding 1?  Upstream DSC panels that set
MIPI_DSI_MODE_DSC_ALL_SLICES_IN_PKT (as handled by dsi_host_attach() in
drivers/gpu/drm/msm/dsi/dsi_host.c) will otherwise get the wrong DSC packet
framing.

Similarly, in HFI_PROPERTY_PANEL_RESOLUTION_DATA just above, h_sync_pulse is
left hardcoded to 0 with a "TODO: confirm" comment instead of being derived
from dsi->mode_flags (such as MIPI_DSI_MODE_VIDEO_HSE).

[ ... ]

> +	if (!msg || !msg->tx_buf || !msg->tx_len)
> +		return -EINVAL;

[Severity: Medium]
Does this check reject valid 0-parameter generic MIPI DSI transfers?

mipi_dsi_generic_write() with size =3D=3D 0 and mipi_dsi_generic_read() with
num_params =3D=3D 0 build MIPI_DSI_GENERIC_SHORT_WRITE_0_PARAM and
MIPI_DSI_GENERIC_READ_REQUEST_0_PARAM messages with msg->tx_len =3D=3D 0 (a=
nd
potentially a NULL msg->tx_buf), which fail here with -EINVAL.  Only
requiring msg->tx_buf and copying into tx_buf when msg->tx_len > 0 would
allow these transfers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-jshekhar-d=
cp-v4-v5-0-a036104d5bbf@oss.qualcomm.com?part=3D11
