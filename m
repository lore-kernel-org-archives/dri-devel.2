Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 212DD606A323
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 08:42:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z/lG0Pgu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7EFB110E575;
	Thu, 10 Dec 2026 08:42:17 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 37DC710E1B3;
 Thu, 10 Dec 2026 08:42:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0CDE560E12;
 Thu, 10 Dec 2026 08:42:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F8351F00A04;
 Thu, 10 Dec 2026 08:42:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796892129;
 bh=zTPV/uUeRfotd2HICRidJZsc3ImBK4t/GBKAVwMAVc0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Z/lG0Pgu4urGXEPwj2JK+J3qG1hmy/qhzcQ8eNAp1YMk1ZucApktEbiNrYX+suSbs
 1LQtlG8TvgM1GDaUZDzuKUnt19IIarT+UhSctYJkcQNV4QhC6p6qH+SIadIu1KWdPJ
 VdReQBTfy8oR7/Gi1n2Hlqjw6pRMxsok+g3CNzh6iID5xRtkORbMeJVw71HyB7bmzu
 Gs0WYESsIZg/wk5X3cna2D5hsjKcy4wxTsfO6mXn3fkA7wNVURDhoLsCCq5eexLg3n
 fEEuVVMxkhE1+8SDXwJX+qb9mVah9NUY+ZM7MHKnbeACIQnO3a3bmLceFRKNQHgdAv
 4sAkoFU9HUmpg==
Message-ID: <sashiko-outbox-260553@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 06/13] drm/i915/dp: Compute the DP symbol based
 timing generator parameters
To: "Arun R Murthy" <arun.r.murthy@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261210-vlk-64036-dp-symbol-tg-v7-6-3565f5ad9bf3@intel.com>
References: <20261210-vlk-64036-dp-symbol-tg-v7-0-3565f5ad9bf3@intel.com>
 <20261210-vlk-64036-dp-symbol-tg-v7-6-3565f5ad9bf3@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 08:42:09 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/i915/dp: 128b/132b SST omits SSC overhead enforced by
  symbol TG
- [Low] drm/i915/dp: intel_dp_read_rx_min_hblank() ignores DPCD read
  error returns
--

commit 6a8517015f44d47a5290e0643d0ff49d10eb3008
Author: Arun R Murthy <arun.r.murthy@intel.com>

drm/i915/dp: Compute the DP symbol based timing generator parameters

This commit computes the DP link layer symbol based timing generator
timings and 128-bit Data M/N values for 8b/10b MST and 128b/132b SST/MST,
reads the sink's Rx minimum Hblank DPCD registers, and skips the Min
Hblank computation when the symbol timing generator is enabled.

> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i9=
15/display/intel_dp.c
> index d441f1d2d29e3..83541b3d560d3 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c

[ ... ]

> +	ssc_den =3D 100000;
> +	ssc_allowed =3D intel_panel_use_ssc(display) &&
> +		      intel_dp->dpcd[DP_MAX_DOWNSPREAD] & DP_MAX_DOWNSPREAD_0_5;
> +
> +	/* The link rate in Mbps, port_clock is in 10 kbps units */
> +	link_rate_mbps =3D crtc_state->port_clock / 100;
> +
> +	rate_gcd =3D gcd(adjusted_mode->crtc_clock, link_rate_mbps);
> +
> +	for (ssc =3D 0; ssc < 2; ssc++) {
> +		spread_x1000 =3D ssc && ssc_allowed ? 500 : 0;
> +		ssc_num =3D ssc_den - DIV_ROUND_CLOSEST(ssc_den * spread_x1000, 200 * =
1000);
> +		ssc_gcd =3D gcd(ssc_num, ssc_den);
> +
> +		intel_dp_mul_u64_u64((u64)(adjusted_mode->crtc_clock / rate_gcd) *
> +				     LL_SYMBOLS_PER_CYCLE * symbol_size * ch_den,
> +				     (u64)(hactive_cycles + hblank_cycles) * (ssc_den / ssc_gcd),
> +				     data_m[ssc]);
> +		intel_dp_mul_u64_u64((u64)(link_rate_mbps / rate_gcd) * crtc_state->la=
ne_count *
> +				     adjusted_mode->crtc_htotal * 1000,
> +				     (u64)ch_num * (ssc_num / ssc_gcd),
> +				     data_n[ssc]);
> +
> +		if (intel_dp_cmp_u128(data_m[ssc], data_n[ssc]) > 0) {
> +			drm_dbg_kms(display->drm,
> +				    "LL symbol data M/N ratio exceeds 1.0 (SSC %s), using pixel TG\n=
",
> +				    str_enabled_disabled(ssc));
> +			return 0;
> +		}
> +	}

[Severity: Medium]
As reported by Borah, Chaitanya Kumar on v4 [1], can 128b/132b SST modes
with SSC enabled pass link config and TU sizing, then fail this Data M/N
check?

intel_dp_compute_symbol_tg() enforces data_m[1] <=3D data_n[1] with the
0.25% SSC reduction when ssc_allowed is true, whereas for 128b/132b SST
intel_dp_compute_link_config_wide() passes bw_overhead_flags =3D 0 and
intel_dp_mtp_tu_compute_config() computes local_bw_overhead with
ssc =3D false while skipping the remote_bw_overhead block.  Even after
commit "drm/i915/dp: Account for the symbol TG in the DP BW calculations",
DRM_DP_BW_OVERHEAD_SSC_REF_CLK is only applied for MST.

As a result, UHBR SST modes between roughly 99.75% and 100% of nominal
link bandwidth pass mode validation and link config search, then fail
here (and hit drm_WARN() plus -EINVAL once commit "drm/i915/dp: Enable
the DP symbol TG" enables it) instead of selecting a lower bpp, DSC, or
a higher link rate.  UHBR SST modes near a 1/64 TU boundary can also end
up with crtc_state->dp_m_n.tu undersized by one slot relative to the
SSC-enabled Data M/N ratio.

[ ... ]

> @@ -4735,6 +4945,18 @@ static u8 intel_dp_read_dprx_feature_enum(struct i=
ntel_dp *intel_dp)
>  	return dprx;
>  }
> =20
> +static void intel_dp_read_rx_min_hblank(struct intel_dp *intel_dp)
> +{
> +	/* 8b/10b, 128b/132b */
> +	intel_dp->rx_min_hblank[0] =3D 0;
> +	intel_dp->rx_min_hblank[1] =3D 0;
> +
> +	drm_dp_dpcd_read_byte(&intel_dp->aux, DP_RX_MIN_HBLANK_8B10B,
> +			      &intel_dp->rx_min_hblank[0]);
> +	drm_dp_dpcd_read_byte(&intel_dp->aux, DP_RX_MIN_HBLANK_128B132B,
> +			      &intel_dp->rx_min_hblank[1]);
> +}

[Severity: Low]
Can ignoring the drm_dp_dpcd_read_byte() return value leave an
unvalidated byte in intel_dp->rx_min_hblank[]?

intel_dp_aux_transfer() copies rxbuf + 1 into msg->buffer whenever
intel_dp_aux_xfer() returns more than one byte, before
drm_dp_dpcd_access() checks msg.reply and returns -EIO without clearing
the buffer.  On a non-ACK reply that carries a payload byte with
DP_RX_MIN_HBLANK_ENABLE set, intel_dp_compute_symbol_tg() would inflate
hblank_cycles by up to 15 LL symbol cycles and could prune valid modes
or program wrong hblank timing.

Reading into a local temporary and storing the value only when
drm_dp_dpcd_read_byte() returns 0 avoids keeping unvalidated data.

[1] https://lore.kernel.org/r/c39e99be-d923-4648-9fcc-b7d64421a250@intel.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-vlk-64036-=
dp-symbol-tg-v7-0-3565f5ad9bf3@intel.com?part=3D6
