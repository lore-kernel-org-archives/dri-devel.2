Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEFD7606A335
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 15:22:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TYBLz8Wp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 58BD710E686;
	Tue, 29 Dec 2026 15:22:02 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E57A810E108;
 Tue, 29 Dec 2026 15:21:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id F349460E90;
 Tue, 29 Dec 2026 15:21:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 824161F000D9;
 Tue, 29 Dec 2026 15:21:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798557714;
 bh=tWPDa7kGRBcL+lFFTeoMtpNdoJywlCFZlTglcdHgdDc=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=TYBLz8Wpo6Zkn5evGvSChexki3zDhWMt0OZj7tCgqzkiLrza5kWdn0RJyYnjZMjlO
 RBLAEk8DDfjymWrjww4gGOW4mIR3fruVCNc3LFGImm2/GMR7GNvFpNQYVZGNKiMQua
 VEjb7MLPkI49bLhufAT7Uv5IRGaxcsy9rEZMirYNNIazzqqg4n0asXLSfXiYrT4R1c
 DVdH5potEhMcAG/MujSL0Q0dOdKA2FUYbEIeXNd8eeECdNXfANrX5oijkIQYUO1xFc
 QIzevbV7RhgnJfoGDR9z85Vn0FDsc/GWAT29KAer3/QG4keI93WKodOyLLkjncTSjN
 6P1Qnzo4Qg+sQ==
Message-ID: <sashiko-outbox-291715@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 18/19] drm/i915/dp: Enable the DP symbol TG
To: "Arun R Murthy" <arun.r.murthy@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261229-vlk-64036-dp-symbol-tg-v10-18-cdaa1f51f953@intel.com>
References: <20261229-vlk-64036-dp-symbol-tg-v10-0-cdaa1f51f953@intel.com>
 <20261229-vlk-64036-dp-symbol-tg-v10-18-cdaa1f51f953@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 15:21:54 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/i915/dp: unlocked dp_symbol_tg data_m/n writes race with
  atomic check
- [Low] drm/i915/dp: 8b/10b mode_valid fallback ignores use_max_params
--

commit 348001a5938799c4d275a51167af16147515d7ea
Author: Arun R Murthy <arun.r.murthy@intel.com>

drm/i915/dp: Enable the DP symbol TG

This commit enables the symbol-based timing generator for 8b/10b MST and
128b/132b SST/MST on platforms that support it, excluding eDP MSO, and
adds an 8b/10b mode validation fallback when a UHBR symbol TG config does
not fit.

> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i9=
15/display/intel_dp.c
> index ae9131fb875ff..c1199038b73fb 100644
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
> +
> +	return is_mst || is_uhbr;
>  }

[Severity: Medium]
Can enabling dp_symbol_tg introduce a data race on
crtc_state->dp_symbol_tg.data_m and data_n during non-blocking Type-C
modesets?

After intel_atomic_swap_state() publishes new_crtc_state and drops
crtc->mutex, intel_atomic_commit_tail() updates the published state
without locking.  icl_set_active_port_dpll() writes intel_dpll and then
calls intel_dp_symbol_tg_set_mn() to store data_m[0..1] and data_n[0..1].

On non-modeset CRTCs, intel_encoders_update_prepare() similarly writes
data_m and data_n with memcpy() without crtc->mutex.

kworker (commit 1)                  CPU1 (commit 2)
intel_atomic_commit_tail()
  commit_modeset_enables()
    ...
      icl_set_active_port_dpll()
        crtc_state->intel_dpll =3D ...
                                    intel_atomic_check()
                                      intel_crtc_duplicate_state()
                                      xe3plpd_compute_tc_phy_dplls()
                                        /* reads new intel_dpll */
                                      intel_pipe_config_compare()
                                        /* reads stale/torn data_m/n */
                                        <-- spurious fastset mismatch
        intel_dp_symbol_tg_set_mn()
          tg->data_m[0..1] =3D ...
          tg->data_n[0..1] =3D ...

If commit 2 sees the updated old_crtc_state->intel_dpll paired with stale
or torn data_m/data_n words, intel_pipe_config_compare() can fail the
fastset check, rejecting a non-modeset atomic commit with -EINVAL or
forcing an unnecessary full modeset.

[ ... ]

> @@ -1551,6 +1563,53 @@ intel_dp_mode_valid_format(struct intel_connector =
*connector,
>  						  mode->htotal, 0, output_format,
>  						  link_bpp_x16, 0);
> =20
> +	/*
> +	 * A UHBR config with the symbol TG can require more BW than an 8b/10b
> +	 * config with the pixel TG for the same mode. If the available BW is
> +	 * limited (e.g. by a DP tunnel) so that the mode only fits with 8b/10b,
> +	 * validate the mode with the max 8b/10b config, both without and with
> +	 * DSC.
> +	 */
> +	if (drm_dp_is_uhbr_rate(max_link_clock)) {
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
> +
> +			fallback_link_clock =3D config.rate;
> +			fallback_lanes =3D config.lane_count;
> +
> +			req =3D intel_dp_stream_link_required(connector, false,
> +							    config.rate, config.lane_count,
> +							    target_clock, mode->hdisplay,
> +							    mode->htotal, 0, output_format,
> +							    link_bpp_x16, 0);
> +			if ((mode_rate < 0 || mode_rate > max_rate) &&
> +			    req >=3D 0 && req <=3D rate) {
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

[Severity: Low]
Should this 8b/10b fallback be skipped when intel_dp->use_max_params is
set?

On a UHBR eDP panel, intel_dp_get_link_train_fallback_values() sets
intel_dp->use_max_params after a link training failure, causing
intel_dp_compute_config_limits() to restrict link selection to the single
max UHBR config.

Without a !intel_dp->use_max_params guard here, a mode that only fits an
uncompressed 8b/10b config can pass mode validation as MODE_OK and then
fail atomic modeset with -EINVAL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-vlk-64036-=
dp-symbol-tg-v10-0-cdaa1f51f953@intel.com?part=3D18
