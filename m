Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09D27606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 06:15:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i0RCM2jF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5748410E6DA;
	Thu, 24 Dec 2026 06:14:59 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 009B610E6DA
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 06:14:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2AA046110B;
 Thu, 24 Dec 2026 06:14:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 758BE1F000D9;
 Thu, 24 Dec 2026 06:14:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798092891;
 bh=AbBcDLwpwwpO9WdHy3gdn4Icz9bFllSWFW9R7mr4t8o=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=i0RCM2jFcKwON8K9FsjsN0imz6im8qkTWr0F8AmhZxSZPo7al35Hg+GGGOjS4KX1V
 yJuFefQUkNjRvAHoYWnL7g8b8Z5srJ9gH0dsN49B7m52KOPqYCKkER1vrZeK8ZPv+y
 yo7371TtF/yms0xxB3uzfcjh7klRON6FuiHOdVKwph/9mXEnck4ZCova7KnprK89XC
 29ZD5A1aj0yvm4z4ab/g3weA8Y9WqX4olElgkOnbkBArrdMXdM25WNkAY55vsCS95t
 o06mvGz++ZwmkFi+OqyRw4JLWdKCAOhCSQ2X2yrDh7wnM2p4kneIydHbssmC2UwmCM
 Bdf7NmRrthoMw==
Message-ID: <sashiko-outbox-286920@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 06/25] drm/msm/dcp: Add HFI display definitions
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-6-cc623f1deaa0@oss.qualcomm.com>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
 <20261224-jshekhar-dcp-v4-v4-6-cc623f1deaa0@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 06:14:51 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Low] drm/msm/dcp: HFI wire structs embed C enum members instead of
  u32
- [Low] drm/msm/dcp: hfi_dp_sink_capability_flags uses 0, 1, 2 instead
  of bitmasks
- [Low] drm/msm/dcp: copy-pasted comments misdescribe HFI property IDs
- [Low] drm/msm/dcp: hfi_display_ltm_event_resp reverses dcp_addr_h and
  dcp_addr_l
- [Low] drm/msm/dcp: HFI wire structs use host-endian types without
  CPU_LITTLE_ENDIAN
--

commit df8a404929fff3139149bd4423e704e1111e79b4
Author: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

drm/msm/dcp: Add HFI display definitions

This commit adds the HFI display protocol header files defining display
commands, events, payload structures, color-management types, and property
identifiers for the DCP firmware interface.

> diff --git a/drivers/gpu/drm/msm/dcp/hfi/hfi_defs_display.h b/drivers/gpu=
/drm/msm/dcp/hfi/hfi_defs_display.h
> new file mode 100644
> index 0000000000000..c01a001409ced
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/dcp/hfi/hfi_defs_display.h

[ ... ]

> +/* Dim-layer configuration. */
> +struct hfi_display_dim_layer {
> +	enum hfi_display_dim_layer_flag flags;
> +	u32 stage;
> +	struct hfi_display_color color_fill;
> +	struct hfi_display_roi rect;
> +};

[Severity: Low]
Should struct hfi_display_dim_layer use u32 instead of an enum for flags?
The same applies to hfi_display_power_event_data, hfi_display_hpd_status,
hfi_misr_config, and hfi_batch_mode_info in this header.

HFI payloads are copied byte-for-byte via memcpy() in hfi_create_packet(),
and C enum width and signedness are compiler-dependent, so a short-enum
firmware toolchain would shrink these fields and shift struct offsets.
Using fixed-width 32-bit types matches the other wire fields in this header.

[ ... ]

> +/* DSI command descriptor. */
> +struct hfi_dsi_cmd_desc {
> +	u32 size;
> +
> +	u8 channel;
> +	u8 type;
> +	u16 flags;
> +
> +		u32 tx_len;
> +	u32 tx_buff_addr_lsb;
> +	u32 tx_buff_addr_msb;

[Severity: Low]
Should the HFI wire structs in hfi_defs_display.h and
hfi_defs_display_color.h use explicit __le16/__le32 types, or should
CONFIG_DRM_MSM_DCP depend on CPU_LITTLE_ENDIAN?

These structs are copied verbatim to firmware via memcpy() without
byte-swapping, and neither DRM_MSM_DCP nor its Kconfig dependencies enforce
CPU_LITTLE_ENDIAN, so multi-byte fields would be byte-swapped on a
big-endian kernel.

[ ... ]

> +enum hfi_dp_sink_capability_flags {
> +	HFI_DP_SINK_CAP_MST,
> +	HFI_DP_SINK_CAP_DSC,
> +	HFI_DP_SINK_CAP_FEC,
> +};
> +
> +/* EDID and mode information. */
> +struct hfi_display_event_edid_info {
> +	u32 controller_id;
> +	u32 stream_id;
> +	u32 link_rate;
> +	u32 lane_count;
> +	u32 bits_per_pixel;
> +	u32 flags;
> +	struct hfi_buff edid_modes_buf;
> +};

[Severity: Low]
Should enum hfi_dp_sink_capability_flags define bitmasks (BIT(0), BIT(1),
BIT(2)) instead of sequential values 0, 1, and 2?

Every other flag enum in the HFI headers uses pre-shifted bitmasks.  Testing
hfi_display_event_edid_info.flags directly against these constants would
never match HFI_DP_SINK_CAP_MST and would test the wrong bits for DSC and
FEC.  If firmware instead encodes these as bit positions, renaming or
documenting them as shifts would avoid confusion.

> diff --git a/drivers/gpu/drm/msm/dcp/hfi/hfi_defs_display_color.h b/drive=
rs/gpu/drm/msm/dcp/hfi/hfi_defs_display_color.h
> new file mode 100644
> index 0000000000000..7a474e0c55b75
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/dcp/hfi/hfi_defs_display_color.h

[ ... ]

> +struct hfi_display_ltm_event_resp {
> +	u32 event_type;
> +	u32 dcp_addr_h;
> +	u32 dcp_addr_l;
> +};

[Severity: Low]
Are dcp_addr_h and dcp_addr_l reversed in struct hfi_display_ltm_event_resp?

Its paired request descriptor (hfi_display_ltm_buffer) and the sibling
histogram responses (hfi_display_rgb_hist_event_resp and
hfi_display_pa_hist_event_resp) all place the low word before the high word.
If firmware uses low-word-first order here as well, consumers would
reconstruct a word-swapped 64-bit address and fail to match the completed
LTM buffer.  If firmware genuinely reverses them for LTM events, a comment
documenting that quirk would help.

> diff --git a/drivers/gpu/drm/msm/dcp/hfi/hfi_properties_display.h b/drive=
rs/gpu/drm/msm/dcp/hfi/hfi_properties_display.h
> new file mode 100644
> index 0000000000000..34a4220393f41
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/dcp/hfi/hfi_properties_display.h

[ ... ]

> +/* The DPU LLCC IB vote for LLCC(SDE_master_on_MNOC->LLCC). */
> +#define HFI_PROPERTY_DISPLAY_LLCC_AB                                 0x0=
0020014

[Severity: Low]
Several copy-pasted comments in this header describe a different property
than the macro they precede: HFI_PROPERTY_DISPLAY_LLCC_AB says "IB vote",
HFI_PROPERTY_DISPLAY_MISR_CONFIG says "dim layer parameters",
HFI_PROPERTY_DISPLAY_COLOR_LTM_QUEUE_BUF and
HFI_PROPERTY_DISPLAY_COLOR_LTM_CLEAR_BUFS both say "Setup LTM initial
params", and HFI_PROPERTY_DISPLAY_COLOR_AIQE_COPR says "SPR partial update".

There are also truncated placeholder comments ("Configure." and "Attach
output layer before.") on HFI_PROPERTY_DISPLAY_LSR_WB_REPROJ_CONFIG_EXT,
HFI_PROPERTY_DISPLAY_INPUT_FENCE, and
HFI_PROPERTY_DISPLAY_ATTACH_OUTPUT_LAYER.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-jshekhar-d=
cp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com?part=3D6
