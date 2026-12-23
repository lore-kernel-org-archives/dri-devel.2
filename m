Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5502A606A689
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:56:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SqeeNyk3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B235D10F9A2;
	Wed, 23 Dec 2026 12:56:05 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 89FD710F99C
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 12:55:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 46D02409F2;
 Wed, 23 Dec 2026 12:55:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1644F1F000D9;
 Wed, 23 Dec 2026 12:55:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798030559;
 bh=yHrzrEIekHTvwCa6xPRQ4pp3a+bWazJ+egitsSKSFUM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=SqeeNyk39Ic26H6CTbfCzcvyLgJ3cHUqNohhzTach+7o7q/mhKIrfgKGD5QcKHCN5
 V7tlxA01Eev0wUMK2qE2nfeRp/cLK0UFmoqmbLeZP5J4OfxzJMNuAuFdA+T5CjGXhZ
 kLq/BSxvMMe3x7ADbaF1c/1QoQWIxP8coVWC7POf2mh7AtAk1jW9xsJdpy3+LvMMqG
 dBSD+aUw4nRJNAG9ZA5eVjh0zNzpx9LTrttjVU3q9NDqZYw0gYGGSPaKsFy7m9iQ+Q
 qxQ9r41X12s33LK7xukrx+/CXt5LRatY8553Ja95KxWrYtYzbhFobA6WXI8k1bU5vW
 Ee9sr3UlsmH+A==
Message-ID: <sashiko-outbox-286165@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 06/27] drm/display: hdmi-state-helper: Support HDMI 2.1
 FRL mode validation
To: "Cristian Ciocaltea" <cristian.ciocaltea@collabora.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261223-hdmi21-frl-v1-6-ec4c74878c2e@collabora.com>
References: <20261223-hdmi21-frl-v1-0-ec4c74878c2e@collabora.com>
 <20261223-hdmi21-frl-v1-6-ec4c74878c2e@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 12:55:58 +0000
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
- [High] drm/display: FRL check in hdmi_clock_valid() falsely rejects
  CTA-861 modes
- [Medium] drm/display: hdmi_clock_valid() selects HDMI 2.2 FRL rates
  rejected by SCDC
- [Medium] drm/display: drm_atomic_helper_connector_hdmi_check() misses
  FRL mode_changed
- [Medium] drm/display: hdmi_clock_valid() skips SCDC, HDMI, and DDC
  checks for FRL
- [Medium] drm/display: hdmi_clock_valid() picks TMDS over FRL without
  sink scrambling
--

commit a0bb38ad31046f80da403951b92cf3ce6ddbe6cf
Author: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

drm/display: hdmi-state-helper: Support HDMI 2.1 FRL mode validation

This commit updates hdmi_clock_valid() to validate modes exceeding TMDS
limits against HDMI 2.1 FRL source and sink capabilities, and populates the
FRL rate, lane count, and scrambler state in hdmi_compute_clock().

> diff --git a/drivers/gpu/drm/display/drm_hdmi_state_helper.c b/drivers/gp=
u/drm/display/drm_hdmi_state_helper.c
> index 40f5b76a1cf47..19b174fd4b5ae 100644
> --- a/drivers/gpu/drm/display/drm_hdmi_state_helper.c
> +++ b/drivers/gpu/drm/display/drm_hdmi_state_helper.c
> @@ -553,17 +553,42 @@ sink_supports_format_bpc(const struct drm_connector=
 *connector,
>  static enum drm_mode_status
>  hdmi_clock_valid(const struct drm_connector *connector,
>  		 const struct drm_display_mode *mode,
> -		 unsigned long long clock)
> +		 unsigned long long clock,
> +		 unsigned int *frl_gbps_out)
>  {
> -	const struct drm_connector_hdmi_funcs *funcs =3D connector->hdmi.funcs;
>  	const struct drm_display_info *info =3D &connector->display_info;
> +	const struct drm_connector_hdmi *hdmi =3D &connector->hdmi;
> +	const struct drm_connector_hdmi_funcs *funcs =3D hdmi->funcs;
> +	int ret;
> +
> +	if (clock > HDMI_2_0_TMDS_CHAR_RATE_MAX_HZ ||
> +	    (hdmi->max_tmds_char_rate && clock > hdmi->max_tmds_char_rate) ||
> +	    (info->max_tmds_clock && clock > info->max_tmds_clock * 1000)) {

[Severity: Medium]
Does this miss routing modes above 340 MHz to FRL when the sink does not
support TMDS scrambling?

An HDMI 2.1 sink whose EDID omits or zeroes H14b-VSDB Max_TMDS_Clock and
sets HF-VSDB Max_TMDS_Character_Rate to 0 leaves info->max_tmds_clock at 0
and info->hdmi.scdc.scrambling.supported false while advertising FRL.  For
a 594 MHz mode like 4K@60Hz 8bpc RGB, hdmi_clock_valid() skips the FRL
branch, hdmi_compute_clock() sets scrambler_needed, and
drm_connector_hdmi_enable_scrambling() then fails with -EINVAL at enable
time even though FRL could carry the mode.

Clocks above HDMI_1_3_TMDS_CHAR_RATE_MAX_HZ should enter the FRL branch
when the sink does not support scrambling.

> +		unsigned int src_gbps =3D hdmi->max_frl_rate_per_lane * hdmi->max_frl_=
lanes;
> +		unsigned int sink_gbps =3D info->hdmi.max_frl_rate_per_lane * info->hd=
mi.max_lanes;
> +		unsigned int min_frl_gbps, max_frl_gbps;
> +
> +		if (!drm_connector_hdmi_frl_supported(connector) ||
> +		    !hdmi_is_valid_frl_config(info->hdmi.max_frl_rate_per_lane,
> +					      info->hdmi.max_lanes))
> +			return MODE_CLOCK_HIGH;

[Severity: Medium]
Should this also verify connector->ddc, info->is_hdmi, and
info->hdmi.scdc.supported before accepting an FRL mode?

drmm_connector_hdmi_init() allows a NULL ddc adapter, and
drm_parse_hdmi_forum_scds() populates the sink FRL fields without checking
SCDC_Present or setting info->is_hdmi.  Without these checks, validation
accepts FRL modes instead of falling back to lower bpc or YCbCr 4:2:0 TMDS,
only for FRL enable and SCDC link training to fail at commit time.

> =20
> -	if (info->max_tmds_clock && clock > info->max_tmds_clock * 1000)
> -		return MODE_CLOCK_HIGH;
> +		ret =3D hdmi_frl_bandwidth_range_from_clock(clock, src_gbps, sink_gbps,
> +							  &min_frl_gbps, &max_frl_gbps);
> +		if (ret)
> +			return MODE_CLOCK_HIGH;

[Severity: High]
Does this reject standard CTA-861 HDMI 2.1 modes on the exact FRL tiers
designed to carry them?

hdmi_frl_bandwidth_range_from_clock() checks clock * 27 against
gbps * 1000000000ULL, charging blanking at the full active-video rate
instead of the lower FRL blanking cost.  Because standard CTA-861 4K and 8K
pixel clocks are multiples of 297 MHz, multiplying by 27 overshoots every
FRL tier by 0.24%: for example, 4K@120Hz 12bpc RGB (1782 MHz) yields
48.114 Gbps and is rejected even on a 48 Gbps 12x4 link, and 4K@120Hz 8bpc
RGB (1188 MHz) yields 32.076 Gbps and is rejected on 32 Gbps links.

Conversely, for tight reduced-blanking modes just below cap_max_gbps,
omitting the ~2.2% FRL link-layer overhead can accept modes that will not
fit on max_frl_gbps.  Since hdmi_clock_valid() already has mode, FRL
capacity should be evaluated from active and blanking timings plus
link-layer overhead per the HDMI 2.1 specification.

> =20
> -	if (connector->hdmi.max_tmds_char_rate &&
> -	    clock > connector->hdmi.max_tmds_char_rate)
> -		return MODE_CLOCK_HIGH;
> +		/*
> +		 * Use the highest FRL bandwidth allowed by both source and sink,
> +		 * as the minimum one above is only an estimate that doesn't
> +		 * account for the FRL link layer overhead beyond the 16b/18b
> +		 * encoding.
> +		 */
> +		if (frl_gbps_out)
> +			*frl_gbps_out =3D max_frl_gbps;

[Severity: Medium]
Can this select HDMI 2.2 FRL rates that the SCDC helpers reject?

drmm_connector_hdmi_init() accepts HDMI_VERSION_2_2 (setting 24x4 =3D 96 Gb=
ps)
and drm_get_max_frl_rate() parses 16x4, 20x4, and 24x4 from EDID, so
max_frl_gbps can be 64, 80, or 96 Gbps.  However, drm_scdc_frl_rates[] in
drivers/gpu/drm/display/drm_scdc_helper.c only supports up to 12x4
(48 Gbps), causing drm_scdc_set_frl() to reject any higher rate and force
every FRL mode on an HDMI 2.2 link to fall back to TMDS.

Until HDMI 2.2 SCDC encoding is supported, FRL bandwidth selection should
be capped to 48 Gbps.

[ ... ]

> @@ -584,21 +612,32 @@ hdmi_compute_clock(const struct drm_connector *conn=
ector,
>  {
>  	enum drm_mode_status status;
>  	unsigned long long clock;
> +	unsigned int frl_gbps;
> =20
>  	clock =3D drm_hdmi_compute_mode_clock(mode, bpc, fmt);
>  	if (!clock)
>  		return -EINVAL;
> =20
> -	status =3D hdmi_clock_valid(connector, mode, clock);
> +	status =3D hdmi_clock_valid(connector, mode, clock, &frl_gbps);
>  	if (status !=3D MODE_OK)
>  		return -EINVAL;
> =20
>  	conn_state->hdmi.tmds_char_rate =3D clock;
> =20
> -	/* TODO: also check drm_display_info.hdmi.scdc.scrambling.low_rates */
> -	conn_state->hdmi.scrambler_needed =3D (clock > HDMI_1_3_TMDS_CHAR_RATE_=
MAX_HZ);
> +	if (!frl_gbps) {
> +		/* TODO: also check drm_display_info.hdmi.scdc.scrambling.low_rates */
> +		conn_state->hdmi.scrambler_needed =3D (clock > HDMI_1_3_TMDS_CHAR_RATE=
_MAX_HZ);
> =20
> -	return 0;
> +		conn_state->hdmi.frl_rate_per_lane =3D 0;
> +		conn_state->hdmi.frl_lanes =3D 0;
> +		return 0;
> +	}
> +
> +	conn_state->hdmi.scrambler_needed =3D false;
> +
> +	return hdmi_frl_config_from_bandwidth(frl_gbps,
> +					      &conn_state->hdmi.frl_rate_per_lane,
> +					      &conn_state->hdmi.frl_lanes);
>  }

[Severity: Medium]
Should drm_atomic_helper_connector_hdmi_check() also set
crtc_state->mode_changed when frl_rate_per_lane, frl_lanes, or
scrambler_needed changes?

Now that these fields depend on connector->display_info rather than solely
on mode, bpc, and format, a sink change while the CRTC stays active on the
same mode (such as swapping a 48 Gbps sink for a 32 Gbps sink on 4K@60Hz
10bpc RGB) followed by a connector property commit updates the new state
without changing broadcast_rgb, output_bpc, or output_format.  Because
drm_atomic_helper_connector_hdmi_check() only compares those three fields,
no modeset is triggered and the PHY stays programmed with the old TMDS or
FRL operating point.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-hdmi21-frl=
-v1-0-ec4c74878c2e@collabora.com?part=3D6
