Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BDFF606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 10:49:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ue4ZT+ZF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5F19710F56D;
	Tue, 29 Dec 2026 10:49:10 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 432EB10E21F;
 Tue, 29 Dec 2026 10:48:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D6E3B43EF8;
 Tue, 29 Dec 2026 10:48:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95DB51F000D9;
 Tue, 29 Dec 2026 10:48:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798541338;
 bh=MOyHcezlZME91xstapsKoSBrT8goxtUK8rQ4Ip2S00k=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Ue4ZT+ZFsWNzJtkociM/ZndXhI9O/D2U6aBkdt0XY0ap2NhVQHtk51KyIoviNSWCd
 yvkl+fcBe9jUWYxX+c1JYYBKGfypzUmt45qSEQUIKW42T+VpNBbiQL3NIWBb2QNkPh
 +XfIGpilIvD6A1Nt0GgZ90xImdB6PX9JLneAkE7hX9sbtGzt7wwVG5R2oODVezNzj4
 F7XhL/EBfoK1KHUNn68pgDMdMTiEbPCZKYqOjVQiaV/WOILRbLqgvzfWALhbionKZE
 L+f1qalH432uRs2FjuCaMyT8W/V7qP7oT6FiIJqdJIdweESItSdim+SYjM+VokpGYp
 pz6qBdeIr4N3w==
Message-ID: <sashiko-outbox-291384@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 18/19] drm/i915/dp: Enable the DP symbol TG
To: "Arun R Murthy" <arun.r.murthy@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261229-vlk-64036-dp-symbol-tg-v9-18-b7226080d648@intel.com>
References: <20261229-vlk-64036-dp-symbol-tg-v9-0-b7226080d648@intel.com>
 <20261229-vlk-64036-dp-symbol-tg-v9-18-b7226080d648@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 10:48:58 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/i915/dp: eDP MSO bypass in intel_dp_use_symbol_tg()
  leaves UHBR+MSO broken
- [Medium] drm/i915/dp: missing 8b/10b DSC fallback in
  intel_dp_mode_valid_format()
- [Medium] drm/i915/dp: data race on dp_symbol_tg data_m/n in
  commit_tail vs check
--

commit 18e28166fd9b9f96e39dac2a9914bb143e9c03ce
Author: Arun R Murthy <arun.r.murthy@intel.com>

drm/i915/dp: Enable the DP symbol TG

This commit enables the DP symbol timing generator for 8b/10b MST and
128b/132b SST/MST on platforms that support it (excluding eDP MSO), and
adds an 8b/10b fallback check in intel_dp_mode_valid_format() when a mode
does not fit with UHBR.

> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i9=
15/display/intel_dp.c
> index 6b8781734692e..9fd54f0618ce2 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c
> @@ -1308,14 +1308,25 @@ bool intel_dp_has_dsc(const struct intel_connecto=
r *connector)
>  }
> =20
>  /*
> - * The symbol based timing generator is to be used for 8b/10b MST and 12=
8b/132b
> - * SST/MST, but only once all the pieces needed for that are in place, w=
hich is
> - * done by a later patch.
> + * The symbol based timing generator is used for 8b/10b MST and 128b/132b
> + * SST/MST, but not with eDP MSO, which is only supported with 8b/10b SS=
T.
>   */
>  bool intel_dp_use_symbol_tg(const struct intel_connector *connector,
>  			    bool is_mst, bool is_uhbr)
>  {
> -	return false;
> +	struct intel_display *display =3D to_intel_display(connector);
> +
> +	if (!HAS_DP_SYMBOL_TG(display))
> +		return false;
> +
> +	/*
> +	 * TODO: Revisit the MSO exclusion: either cap the eDP MSO link rates to
> +	 * 8b/10b, or add MSO support to the symbol TG.
> +	 */
> +	if (!connector->mst.dp && enc_to_intel_dp(connector->encoder)->mso_link=
_count)
> +		return false;

[Severity: Medium]
Does excluding eDP MSO here leave 128b/132b UHBR with MSO broken instead
of rejecting it?

When a UHBR rate is selected on an eDP MSO panel, returning false here
makes intel_dp_compute_symbol_tg() return 0 before reaching its
drm_WARN_ON(display->drm, crtc_state->splitter.enable) check, turning
that guard into dead code.

In intel_dp_compute_config(), UHBR dp_m_n is already computed using the
undivided crtc_clock by intel_dp_mtp_tu_compute_config(), and
intel_link_compute_m_n() is skipped for UHBR.  Letting the modeset
continue then executes pipe_config->dp_m_n.data_m *=3D
pipe_config->splitter.link_count, scaling data_m a second time by 2x or
4x and breaking display output.

Capping eDP MSO link rates to 8b/10b instead of bypassing
intel_dp_use_symbol_tg() would prevent UHBR from being selected.

> +
> +	return is_mst || is_uhbr;
>  }

[Severity: Medium]
Can enabling dp_symbol_tg here expose a data race on dp_symbol_tg.data_m
and data_n between intel_atomic_commit_tail() and a concurrent
intel_atomic_check()?

On a non-blocking Type-C modeset, intel_atomic_swap_state() publishes
new_crtc_state as crtc->state and releases crtc->mutex before
intel_atomic_commit_tail() runs on a worker:

kworker (Commit 1)                    CPU1 (Commit 2)
intel_atomic_commit_tail()
  ...
  icl_set_active_port_dpll()
    crtc_state->intel_dpll =3D ...
                                      intel_atomic_check()
                                        intel_crtc_duplicate_state()
                                        xe3plpd_compute_tc_phy_dplls()
                                        intel_pipe_config_compare()
                                          <-- stale/torn data_m/n
    intel_dp_symbol_tg_select_mn()
      intel_dp_symbol_tg_set_mn()
        tg->data_m/n[...] =3D ...

If Commit 2 observes the updated old_crtc_state->intel_dpll paired with
stale or torn dp_symbol_tg.data_m/data_n values, intel_pipe_config_compare()
can spuriously fail the fastset check and reject a non-modeset commit with
-EINVAL or force an unnecessary full modeset.

For non-modeset CRTCs, intel_encoders_update_prepare() similarly copies
into the published new_crtc_state->dp_symbol_tg.data_m and data_n without
holding crtc->mutex.

[ ... ]

> @@ -1551,6 +1562,48 @@ intel_dp_mode_valid_format(struct intel_connector =
*connector,
>  						  mode->htotal, 0, output_format,
>  						  link_bpp_x16, 0);
> =20
> +	/*
> +	 * A UHBR config with the symbol TG can require more BW than an 8b/10b
> +	 * config with the pixel TG for the same mode. If the available BW is
> +	 * limited (e.g. by a DP tunnel) so that the mode only fits with 8b/10b,
> +	 * validate the mode with the max 8b/10b config.
> +	 */
> +	if (drm_dp_is_uhbr_rate(max_link_clock) &&
> +	    (mode_rate < 0 || mode_rate > max_rate)) {
> +		struct intel_dp_link_caps_iter iter;
> +		struct intel_dp_link_config config;
> +		struct intel_dp_link_caps_order order =3D {
> +			.key =3D INTEL_DP_LINK_CAPS_ORDER_KEY_BW,
> +			.dir =3D INTEL_DP_LINK_CAPS_ORDER_DIR_DESC,
> +		};
> +
> +		intel_dp_link_caps_iter_start(&iter, intel_dp->link.caps, order,
> +					      INTEL_DP_LINK_CAPS_FILTER_ALL);
> +		for_each_dp_link_config(&iter, &config) {
> +			int rate, req;
> +
> +			if (drm_dp_is_uhbr_rate(config.rate))
> +				continue;
> +
> +			rate =3D intel_dp_max_link_data_rate(intel_dp, config.rate,
> +							   config.lane_count);
> +			req =3D intel_dp_stream_link_required(connector, false,
> +							    config.rate, config.lane_count,
> +							    target_clock, mode->hdisplay,
> +							    mode->htotal, 0, output_format,
> +							    link_bpp_x16, 0);
> +			if (req >=3D 0 && req <=3D rate) {
> +				max_link_clock =3D config.rate;
> +				max_lanes =3D config.lane_count;
> +				max_rate =3D rate;
> +				mode_rate =3D req;
> +			}
> +
> +			break;
> +		}
> +		intel_dp_link_caps_iter_end(&iter);
> +	}

[Severity: Medium]
What happens when a mode requires DSC and fails UHBR symbol TG validation,
but would fit with DSC on 8b/10b?

For a DSC-requiring mode, the uncompressed 8b/10b check here also fails
(req > rate), so max_link_clock and max_lanes remain at UHBR when the loop
breaks.  Later in for_each_joiner_candidate(), intel_dp_mode_valid_with_dsc=
()
is only called with those UHBR parameters and never retries the max 8b/10b
config.

On a bandwidth-limited link such as a DP tunnel, UHBR symbol TG DSC can
require more bandwidth than 8b/10b pixel TG DSC (due to per-slice EOC
cycles, symbol-cycle rounding, and the SSC margin), causing valid external
DP modes that dsc_compute_link_config() supports on 8b/10b to be pruned
with MODE_CLOCK_HIGH.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-vlk-64036-=
dp-symbol-tg-v9-0-b7226080d648@intel.com?part=3D18
