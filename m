Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD700606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 13:57:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fqb2YuYt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0B9DC10EA40;
	Sun, 20 Dec 2026 13:56:55 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 374FD10EA40
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 13:56:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1F30243647;
 Sun, 20 Dec 2026 13:56:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E46171F000D9;
 Sun, 20 Dec 2026 13:56:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797775008;
 bh=kRhXavpW0qa2e8PBRJm4khg3t/1cEP4wpOc/KHokIgE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Fqb2YuYtu5+C3Jfr6y9TEJYtBLYiEn1q02pSY77BabmoolKZLIMW6g0IJBqbGj4iU
 B4rdUYiWcAdaSVMRXgMx7eP4MYOqKpxILu4AGllO7hAxNLcV804bCyVI4tvIf1sDdy
 TnUgDRY48yhippjEf4wf46TknJJo0fkheipqUEbJADCphh/1j+NngwEBVRiBrE2cEX
 Oiv5T0lyAgUEP8bQHdp6CUz6ewRL7CDE4jxfoJbt1KMxUC8vv8Rt4/X/pFzj+SezrB
 P4my7wm2n4k4P+E6sRTG8mRcz8n+wFudwfyuaO+SjvTAR4FWZMhcpQk6WFs6v1iID1
 4kUacPZwoWPmA==
Message-ID: <sashiko-outbox-280405@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 04/15] drm/msm/dp: calculate DSC candidates within
 source and sink limits
To: "Balaji Kalkonda" <balaji.kalkonda@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261220-dp-dsc-v2-mst-v10-v2-4-2b43ad5759f6@oss.qualcomm.com>
References: <20261220-dp-dsc-v2-mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com>
 <20261220-dp-dsc-v2-mst-v10-v2-4-2b43ad5759f6@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 13:56:47 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/msm/dp: msm_dp_dsc_prepare_bpp() ignores source DPU DSC
  hardware version
- [Medium] drm/msm/dp: msm_dp_dsc_line_bytes() underestimates MST slice
  padding and EOC
- [Medium] drm/msm/dp: msm_dp_panel_read_dpcd() caches stale or
  unvalidated link_info
- [Medium] drm/msm/dp: msm_dp_dsc_slice_height() picks slice_height < 8
  with offset 12
- [Low] drm/msm/dp: missing min slice width/area checks causes DSC RC
  truncation
--

commit 2446918e0637f205f0105e35c30d7c9e3e239a5f
Author: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>

drm/msm/dp: calculate DSC candidates within source and sink limits

This commit adds DP DSC helper functions to compute RGB DSC configurations
and transport accounting from sink DPCD and source encoder limits, and
caches the DP link capabilities in struct msm_dp_panel.

> diff --git a/drivers/gpu/drm/msm/dp/dp_dsc.c b/drivers/gpu/drm/msm/dp/dp_=
dsc.c
> new file mode 100644
> index 0000000000000..c6355c95e842f
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/dp/dp_dsc.c
> @@ -0,0 +1,240 @@

[ ... ]

> +u32 msm_dp_dsc_line_bytes(const struct drm_dsc_config *dsc, unsigned int=
 lanes)
> +{
> +	/* Each slice ends with lane padding and one EOC symbol per lane. */
> +	return (roundup(dsc->slice_chunk_size, lanes) + lanes) * dsc->slice_cou=
nt;
> +}
> +
> +u32 msm_dp_mode_bpp_x16(const struct msm_dp_display_mode *mode, unsigned=
 int lanes)
> +{
> +	if (mode->dsc_enabled)
> +		return DIV_ROUND_UP(msm_dp_dsc_line_bytes(&mode->dsc, lanes) * 8 * 16,
> +				    mode->drm_mode.hdisplay);
> +
> +	return (mode->bpp << 4) / (mode->out_fmt_is_yuv_420 ? 2 : 1);
> +}
> +
> +bool msm_dp_dsc_fits_link(const struct msm_dp_display_mode *mode,
> +			  unsigned int rate, unsigned int lanes)
> +{
> +	u64 required, available;
> +
> +	if (!rate || !is_lane_count_valid(lanes) || mode->drm_mode.hdisplay <=
=3D 0)
> +		return false;
> +
> +	required =3D (u64)mode->drm_mode.clock *
> +		   msm_dp_dsc_line_bytes(&mode->dsc, lanes) * 8 * MSM_DP_FEC_PAYLOAD_D=
EN;
> +	available =3D (u64)rate * lanes * 8 * mode->drm_mode.hdisplay * MSM_DP_=
FEC_PAYLOAD_NUM;
> +
> +	return required <=3D available;
> +}

[Severity: Medium]
Does msm_dp_dsc_line_bytes() undercount compressed line bytes on 1-lane
and 2-lane MST links?

Per DP 1.4a, MST MTP slots align each slice to 4 bytes across all lanes
and add 4 bytes of EOC per slice, whereas this aligns and adds EOC in
multiples of lanes (the SST rule).  That undercount propagates through
msm_dp_mode_bpp_x16() into MST PBN and rate-governor slot calculations,
while msm_dp_dsc_fits_link() also applies the SST FEC ratio (976/1000)
instead of the MST FEC ratio (97582/100000), risking timeslot
under-allocation and FIFO underflow on tight bandwidth margins.

Since DRM_MSM_DP already selects DRM_DISPLAY_DP_HELPER, could this reuse
drm_dp_link_symbol_cycles() and drm_dp_bw_overhead() instead?

[ ... ]

> +		slice_width =3D drm_mode->hdisplay / count;
> +		slice_clock =3D DIV_ROUND_UP(drm_mode->clock, count);
> +		if (slice_width > max_width || slice_clock > throughput)
> +			continue;

[Severity: Low]
Should msm_dp_dsc_pick_slices() also enforce a minimum slice width or
slice area?

Without a lower bound, small modes (such as 16x8 or 2x8) passed into
drm_dsc_compute_rc_parameters() can silently truncate u16
slice_bpg_offset when groups_total <=3D 71, or underflow the unsigned
subtraction (slice_bits - num_extra_mux_bits) when slice_bits is smaller
than num_extra_mux_bits.  Very small slice widths can also push
dpu_encoder_dsc_initial_line_calc() past 255, which dpu_hw_dsc_config_1_2()
silently masks to 8 bits.

[ ... ]

> +static u16 msm_dp_dsc_slice_height(u16 height)
> +{
> +	u16 slice_height;
> +
> +	/* Prefer the DSC 1.2 recommendation, then an even divisor of the frame=
. */
> +	if (!(height % 108))
> +		return 108;
> +	for (slice_height =3D min_t(u16, height, 16) & ~1; slice_height >=3D 2;
> +	     slice_height -=3D 2)
> +		if (!(height % slice_height))
> +			return slice_height;
> +
> +	return 0;
> +}

[Severity: Medium]
Can msm_dp_dsc_slice_height() pick a slice_height below 8 that is
incompatible with the static 8 bpp RC tables?

For even heights not divisible by 108, 16, 14, 12, 10, or 8 (such as
3024x1964 or 3456x2234), this returns 6, 4, or 2, while
drm_dsc_setup_rc_params() loads first_line_bpg_offset =3D 12.  VESA DSC
requires slice_height >=3D 8 for first_line_bpg_offset =3D 12 (or capping
first_line_bpg_offset to 2 * (slice_height - 1)); otherwise
drm_dsc_compute_rc_parameters() computes out-of-spec nfl_bpg_offset
values that can break DSC rate control.

Also, if height is 0, !(height % 108) evaluates to true and returns 108
instead of 0.

[ ... ]

> +	dsc->dsc_version_major =3D (rev & DP_DSC_MAJOR_MASK) >> DP_DSC_MAJOR_SH=
IFT;
> +	dsc->dsc_version_minor =3D min_t(u8, (rev & DP_DSC_MINOR_MASK) >> DP_DS=
C_MINOR_SHIFT, 2);
> +	if (dsc->dsc_version_major !=3D 1 || !dsc->dsc_version_minor)
> +		return -EOPNOTSUPP;

[ ... ]

> +	ret =3D drm_dsc_setup_rc_params(dsc, dsc->dsc_version_minor >=3D 2 ?
> +				    DRM_DSC_1_2_444 : DRM_DSC_1_1_PRE_SCR);

[Severity: High]
Is dsc_version_minor capped against the source DPU DSC hardware version?

In dpu_rm_init(), only DPU core_major_ver >=3D 7 instantiates the DSC 1.2
driver (dpu_hw_dsc_init_1_2()); older DPU platforms with wide-bus DP and
DSC blocks (such as SC8180X, DPU 5.1) use the DSC 1.1 driver
(dpu_hw_dsc_init()), which lacks DSC 1.2 support and 2-soft-slices-per-
encoder configuration.  Deriving dsc_version_minor solely from the sink
DPCD selects DRM_DSC_1_2_444 RC QP tables (which differ from
DRM_DSC_1_1_PRE_SCR at 8 bpp) and emits a DSC 1.2 PPS on DSC 1.1 source
hardware, causing an encoder/decoder mismatch and broken display output.

Carrying the source DSC version (and soft-slices-per-encoder limit) in
struct msm_dp_dsc_caps would let this clamp the version or reject
unsupported configurations.

[ ... ]

> diff --git a/drivers/gpu/drm/msm/dp/dp_panel.c b/drivers/gpu/drm/msm/dp/d=
p_panel.c
> index bc8f12f8fb090..883521229e767 100644
> --- a/drivers/gpu/drm/msm/dp/dp_panel.c
> +++ b/drivers/gpu/drm/msm/dp/dp_panel.c
> @@ -321,6 +321,7 @@ static int msm_dp_panel_read_dpcd(struct msm_dp_panel=
 *msm_dp_panel)
>  	if (drm_dp_enhanced_frame_cap(dpcd))
>  		link_info->capabilities |=3D DP_LINK_CAP_ENHANCED_FRAMING;
> =20
> +	msm_dp_panel->link_info =3D *link_info;
>  	msm_dp_panel_read_psr_cap(panel);
> =20
>  	return rc;

[Severity: Medium]
Could msm_dp_panel->link_info retain stale or unvalidated link parameters
when DPCD reading or link-cap validation fails?

msm_dp_panel_read_dpcd() zeroes link->link_caps but never clears
msm_dp_panel->link_info, so an early error return leaves the previous
sink's rate and lane count cached.  It also copies *link_info before
msm_dp_panel_read_link_caps() validates is_link_rate_valid(),
is_lane_count_valid(), and max_bw_code, so a rejected sink leaves
out-of-range values in msm_dp_panel->link_info for msm_dp_dsc_prepare_bpp()
to consume.

Clearing msm_dp_panel->link_info at entry and populating it only after
msm_dp_panel_read_link_caps() validates link_caps would avoid both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-dp-dsc-v2-=
mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com?part=3D4
