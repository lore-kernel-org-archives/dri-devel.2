Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07DD8606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 09:54:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bPBLql0v
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5338710E8DB;
	Thu, 24 Dec 2026 09:54:02 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5F73910EBBC;
 Thu, 24 Dec 2026 09:53:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 57C7D60D54;
 Thu, 24 Dec 2026 09:53:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA1711F000D9;
 Thu, 24 Dec 2026 09:53:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798106030;
 bh=H5n/teJ1wEXgyieJr5HSB8dqwSDTvPfGIaJkxEYdGM0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=bPBLql0v+8jUSnqQuAgNP0Z98X2/+9pX7CgyyWpnJdJuX2lE9x0eRUm4i87oddHrs
 nAP/99H6vKD9FML9xErqZojWnOzGEr5djpaBOtOc+F/XACGfbsxQYiNTN1J+Xqeb+V
 d8kFQonmA/jflVf2eoEbCDIPn2IgtF1KDOR3F1P/oSbS+g7bAeko+vfzh7MSfCYuY+
 U9ZzhN76BUXSM1YLt/IgMhQFJDjOoFz1M+ExSKEdJ63fjXIoR536g/H2/C8BKzBeDV
 ZkSKBWaZ4H4Nm0yrX6A9MsKc5qv6GGJPPxlVf6HvDtbt9OJohKnnSSeIYmL1U2PNg/
 DbGVihGlraiLA==
Message-ID: <sashiko-outbox-287165@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 18/19] drm/i915/dp: Enable the DP symbol TG
To: "Arun R Murthy" <arun.r.murthy@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261224-vlk-64036-dp-symbol-tg-v8-18-c193173c6215@intel.com>
References: <20261224-vlk-64036-dp-symbol-tg-v8-0-c193173c6215@intel.com>
 <20261224-vlk-64036-dp-symbol-tg-v8-18-c193173c6215@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 09:53:49 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/i915/dp: NULL deref in intel_dp_stream_link_required() on
  MST tunnel
- [Medium] drm/i915/dp: data race on dp_symbol_tg data_m/n in
  commit_tail vs check
- [Medium] drm/i915/dp: intel_dp_mode_valid_format() only checks UHBR
  symbol TG rate
- [Low] drm/i915/dp: missing BPP step-down for UHBR eDP DSC in symbol TG
  check
- [Low] drm/i915/dp: missing UHBR rate filter for eDP MSO triggers
  symbol TG WARN
--

commit 33ac5fa3f579a1cb78e7ef0ad19e3383a025af69
Author: Arun R Murthy <arun.r.murthy@intel.com>

drm/i915/dp: Enable the DP symbol TG

This commit enables the DisplayPort symbol-based timing generator for
8b/10b MST and 128b/132b SST/MST streams on platforms that support it
(DISPLAY_VER >=3D 35).

> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i9=
15/display/intel_dp.c
> index 7afd3303b9922..0eaa10267ec3a 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c
> @@ -1307,15 +1307,13 @@ bool intel_dp_has_dsc(const struct intel_connecto=
r *connector)
>  	return true;
>  }
> =20
> -/*
> - * The symbol based timing generator is to be used for 8b/10b MST and 12=
8b/132b
> - * SST/MST, but only once all the pieces needed for that are in place, w=
hich is
> - * done by a later patch.
> - */
> +/* The symbol based timing generator is used for 8b/10b MST and 128b/132=
b SST/MST */
>  bool intel_dp_use_symbol_tg(const struct intel_connector *connector,
>  			    bool is_mst, bool is_uhbr)
>  {
> -	return false;
> +	struct intel_display *display =3D to_intel_display(connector);
> +
> +	return HAS_DP_SYMBOL_TG(display) && (is_mst || is_uhbr);
>  }

[Severity: High]
Can enabling intel_dp_use_symbol_tg() for MST trigger a NULL pointer
dereference in intel_dp_stream_link_required() during DP tunnel detection?

When an MST pipe is active, allocate_initial_tunnel_bw_for_pipes() calls
intel_dp_config_required_rate() with the root SST connector
(intel_dp->attached_connector), whose connector->mst.dp is NULL.
intel_dp_config_required_rate() then passes is_mst =3D true with that
connector to intel_dp_stream_link_required():

drivers/gpu/drm/i915/display/intel_dp.c:intel_dp_stream_link_required() {
    ...
	struct intel_dp *intel_dp =3D is_mst ? connector->mst.dp :
					     intel_attached_dp(connector);
    ...
}

Now that intel_dp_use_symbol_tg() returns true for MST,
intel_dp_stream_link_required() passes NULL to
intel_dp_symbol_tg_bw_params() -> intel_dp_symbol_tg_ssc_allowed(),
crashing on the NULL dereference.

Using intel_attached_dp(connector) directly in
intel_dp_stream_link_required() would handle both SST and MST connectors.

[Severity: Medium]
Is there a data race on dp_symbol_tg.data_m and data_n between
intel_atomic_commit_tail() and a concurrent intel_atomic_check()?

On a non-blocking Type-C modeset, commit 1 publishes crtc->state and
drops crtc->mutex before intel_atomic_commit_tail() runs.  Commit 1 then
updates intel_dpll and dp_symbol_tg.data_m/n in place without locking
while commit 2 is checking against the same state as old_crtc_state:

CPU0 (commit 1)                    CPU1 (commit 2)
intel_atomic_swap_state()
  publish crtc->state
  unlock crtc->mutex
intel_atomic_commit_tail()
  ...
  icl_set_active_port_dpll()
    crtc_state->intel_dpll =3D ...
                                   intel_atomic_check()
                                     intel_crtc_duplicate_state()
                                     xe3plpd_compute_tc_phy_dplls()
                                       reads old_crtc_state->intel_dpll
    intel_dp_symbol_tg_select_mn()
      tg->data_m[0..1] =3D ...
                                     intel_pipe_config_compare()
                                       reads dp_symbol_tg.data_m/n <-- race
      tg->data_n[0..1] =3D ...

For non-modeset CRTCs, intel_encoders_update_prepare() similarly copies
into new_crtc_state->dp_symbol_tg.data_m/n in intel_atomic_commit_tail()
without crtc->mutex.

Commit 2 can copy torn values in intel_crtc_duplicate_state() or see the
new intel_dpll with stale data_m/n in intel_pipe_config_compare(),
causing a spurious fastset mismatch that fails a non-modeset commit with
-EINVAL or forces an unnecessary full modeset.

[Severity: Medium]
Could intel_dp_mode_valid_format() spuriously prune valid uncompressed
SST modes over a DP tunnel when a sink supports UHBR?

With symbol TG enabled for UHBR SST, intel_dp_symbol_tg_bw_params() adds
symbol-cycle padding and the 0.6% SSC margin, so a UHBR config requires
more bandwidth than an 8b/10b pixel TG config for the same mode.

Over a bandwidth-allocated DP tunnel, intel_dp_max_link_data_rate()
clamps max_rate to drm_dp_tunnel_available_bw(), giving UHBR and 8b/10b
the same ceiling when tunnel bandwidth is below the 8b/10b link rate.

Because intel_dp_mode_valid_format() only checks max_bw_config (UHBR),
it rejects a mode with MODE_CLOCK_HIGH whenever tunnel bandwidth falls
between the 8b/10b and UHBR rates (e.g. 3840x2160@60Hz at 18 bpp needs
1,336,500 kB/s on HBR3 vs 1,349,188 kB/s on UHBR10).

[Severity: Low]
Will dsc_compute_compressed_bpp() reject valid UHBR eDP DSC modes when
max_bpp_x16 exceeds symbol TG bandwidth?

With intel_dp_use_symbol_tg() enabled for UHBR, the eDP path in
dsc_compute_compressed_bpp() checks is_bw_sufficient_for_dsc_config()
only at max_bpp_x16 and returns -EINVAL if it does not fit, rather than
stepping down toward min_bpp_x16 by bpp_step_x16 like the non-eDP loop.

[Severity: Low]
Should UHBR link rates be filtered out for eDP MSO panels now that
intel_dp_use_symbol_tg() enables the symbol TG for all UHBR streams?

On DISPLAY_VER >=3D 35, UHBR rates are included in intel_dp->source_rates
for eDP, and neither intel_edp_mso_init() nor link config selection
excludes them when intel_dp->mso_link_count is non-zero.

If an eDP MSO panel advertises UHBR, intel_dp_compute_config() can pick
a UHBR rate and then hit drm_WARN_ON(display->drm,
crtc_state->splitter.enable) and return -EINVAL in
intel_dp_compute_symbol_tg() instead of falling back to an 8b/10b rate.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-vlk-64036-=
dp-symbol-tg-v8-0-c193173c6215@intel.com?part=3D18
