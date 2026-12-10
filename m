Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A96CD606A323
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 09:08:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ak1HKLiu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0D531112924;
	Thu, 10 Dec 2026 09:08:24 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A1DF2112920;
 Thu, 10 Dec 2026 09:08:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B160D6138A;
 Thu, 10 Dec 2026 09:08:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4492A1F0092B;
 Thu, 10 Dec 2026 09:08:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796893696;
 bh=W7f1AGxoMYfn/g+FH245UyC2qr22k2qHReRH6KMqgpQ=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Ak1HKLiuKd/PEQTkDgE/wZs5to9uWZ56rVijuErISuMb+q5KwyxP9hIfXaLUefi2p
 eKeHseT8532ALyOcWpnKbkZDOOOx5SdlpcYJmDz3ohds7tus7Hue5N2KUDqaAfEv6x
 RMdi0+RJQVQmfbpE2xZgqgQWmfIdkbwT+IoWV4ZQEvugClOjyhccFtKTiH7ouRGHXy
 QcmTummBK5bDq1VuuhIm3HIY5QdPAVALqUQHpWo5+ZZEvW7suOaTh9ABGAL0Lg1MEE
 J2BLJfMl9tJeCxI3Pjyqric6fV5RJM/FBCNutxEaSuf0SblN51BdToyd2CWE0mW0w+
 bJKKr8dFNGX8Q==
Message-ID: <sashiko-outbox-260618@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 13/13] drm/i915/dp: Enable the DP symbol TG
To: "Arun R Murthy" <arun.r.murthy@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261210-vlk-64036-dp-symbol-tg-v7-13-3565f5ad9bf3@intel.com>
References: <20261210-vlk-64036-dp-symbol-tg-v7-0-3565f5ad9bf3@intel.com>
 <20261210-vlk-64036-dp-symbol-tg-v7-13-3565f5ad9bf3@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 09:08:14 +0000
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

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] drm/i915/dp: UHBR SST link search omits SSC overhead for symbol
  TG
- [Medium] drm/i915/dp: commit message claims debugfs knob dropped while
  diff adds it
- [Medium] drm/i915/dp: unlocked debugfs disable_symbol_tg races with
  atomic check
- [Medium] drm/i915/dp: 32-bit overflow and 16-bit truncation with
  symbol TG bpp
- [Medium] drm/i915/dp: eDP DSC shortcut bypasses symbol TG checks for
  UHBR rates
- [Medium] drm/i915/dp: intel_dp_mst_dsc_get_slice_count() uses clock,
  not crtc_clock
--

commit 3fbeb1e2d16e5c5b5468d0a1ecb39e42c1234e7b
Author: Arun R Murthy <arun.r.murthy@intel.com>

drm/i915/dp: Enable the DP symbol TG

This commit enables the DP link layer symbol-based timing generator for
8b/10b MST and 128b/132b SST/MST on platforms that support it, adds a
debugfs knob to disable it, and converts out-of-range checks in
intel_dp_compute_symbol_tg() from debug fallbacks into drm_WARN() errors.

> v6: dropped debugfs knob (Jani N)

[Severity: Medium]
Was the debugfs knob meant to be removed in this patch?  The v6 note says
it was dropped, but the diff still adds display->dp.disable_symbol_tg,
registers i915_dp_disable_symbol_tg in intel_display_debugfs_register(),
and checks it in intel_dp_use_symbol_tg().

> diff --git a/drivers/gpu/drm/i915/display/intel_display_debugfs.c b/drive=
rs/gpu/drm/i915/display/intel_display_debugfs.c
> index 3289535650aa2..08e11700d4ea9 100644
> --- a/drivers/gpu/drm/i915/display/intel_display_debugfs.c
> +++ b/drivers/gpu/drm/i915/display/intel_display_debugfs.c
> @@ -838,6 +838,9 @@ void intel_display_debugfs_register(struct intel_disp=
lay *display)
>  	debugfs_create_file("i915_fifo_underrun_reset", 0644, debugfs_root,
>  			    display, &i915_fifo_underrun_reset_ops);
> =20
> +	debugfs_create_bool("i915_dp_disable_symbol_tg", 0644, debugfs_root,
> +			    &display->dp.disable_symbol_tg);
> +

[Severity: Medium]
Can concurrent writes to i915_dp_disable_symbol_tg race with an atomic
modeset check?

debugfs_write_file_bool() writes display->dp.disable_symbol_tg without
modeset locks or WRITE_ONCE(), while intel_dp_use_symbol_tg() re-reads it
across multiple dependent phases of a single compute_config pass
(intel_dp_get_max_m_n_ratio(), intel_dp_stream_link_required(),
intel_dp_mtp_tu_compute_config(), and intel_dp_compute_symbol_tg()):

CPU0 (atomic check)                 CPU1 (debugfs write)
intel_dp_compute_config()
  link config search
    intel_dp_use_symbol_tg() -> false
                                    debugfs_write_file_bool()
                                      disable_symbol_tg =3D false
  intel_dp_compute_symbol_tg()
    intel_dp_use_symbol_tg() -> true
    drm_WARN(...) -> -EINVAL        <-- spurious warn / failure

Toggling the flag the other way mid-check can trigger drm_WARN_ON() in
intel_dp_mtp_tu_compute_config() or program the pixel TG with Link M/N
ratio limits bypassed and symbol-TG TU parameters.

Dropping the knob avoids this; if kept, serialize writes with modeset
locks or sample it once per CRTC check with READ_ONCE().

> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i9=
15/display/intel_dp.c
> index d812078de245a..efcc704f18693 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c
> @@ -1308,13 +1308,13 @@ bool intel_dp_has_dsc(const struct intel_connecto=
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
> + * SST/MST, unless disabled by the i915_dp_disable_symbol_tg debugfs kno=
b.
>   */
>  bool intel_dp_use_symbol_tg(struct intel_display *display, bool is_mst, =
bool is_uhbr)
>  {
> -	return false;
> +	return HAS_DP_SYMBOL_TG(display) && !display->dp.disable_symbol_tg &&
> +		(is_mst || is_uhbr);
>  }

[Severity: Medium]
Can enabling intel_dp_use_symbol_tg() cause 32-bit overflow in
intel_dp_effective_data_rate() and 16-bit truncation in
intel_link_compute_m_n()?

For a custom userspace mode with a small htotal,
intel_cpu_transcoder_mode_valid() does not run during atomic modeset
check, so intel_dp_symbol_tg_bw_params() can produce an effective
bw_bpp_x16 up to 8192 on UHBR, or up to 268288 when sink rx_min_hblank is
enabled.

intel_dp_effective_data_rate() multiplies int pixel_clock * bpp_x16 in
32-bit signed arithmetic before widening, which can overflow and wrap to
zero.  Similarly, intel_dp_mst_compute_m_n() passes int local_bw_bpp_x16
to intel_link_compute_m_n()'s u16 bits_per_pixel_x16 parameter, silently
truncating values >=3D 65536.

Both allow impossible modes past the link config search, hitting the new
drm_WARN() in intel_dp_compute_symbol_tg() instead of rejecting the mode
cleanly.

[ ... ]

> @@ -4075,12 +4075,11 @@ int intel_dp_compute_symbol_tg(struct intel_dp *i=
ntel_dp,
>  	hblank_cycles =3D cycles.hblank;
>  	chunk_cycles =3D cycles.chunk;
> =20
> -	if (!intel_dp_symbol_tg_cycles_in_range(&cycles)) {
> -		drm_dbg_kms(display->drm,
> -			    "LL symbol timings out of range (hactive %d, hblank %d, chunk %d)=
, using pixel TG\n",
> -			    hactive_cycles, hblank_cycles, chunk_cycles);
> -		return 0;
> -	}
> +	/* The link config search already checked that the timings fit. */
> +	if (drm_WARN(display->drm, !intel_dp_symbol_tg_cycles_in_range(&cycles),
> +		     "LL symbol timings out of range (hactive %d, hblank %d, chunk %d)=
\n",
> +		     hactive_cycles, hblank_cycles, chunk_cycles))
> +		return -EINVAL;

[Severity: Medium]
Does the eDP DSC shortcut in dsc_compute_compressed_bpp() bypass the link
config search for UHBR eDP panels?

On DISPLAY_VER >=3D 35, mtl_max_source_rate() returns 2000000 kHz for eDP
(intel_encoder_is_c10phy() is false and intel_dp_is_edp() is not checked)
and intel_edp_set_sink_rates() does not cap sink rates to HBR3.  When an
eDP panel advertises a UHBR rate without a VBT rate cap,
dsc_compute_compressed_bpp() takes the intel_dp_is_edp() shortcut and
picks max_link_config and max_bpp_x16 without calling
dsc_compute_link_config() or intel_dp_mtp_tu_compute_config().

Because intel_lt_phy_pll_calc_state() only runs later in
intel_crtc_compute_config(), such a mode reaches
intel_dp_compute_symbol_tg() unvalidated and can trip the new drm_WARN()
checks and fail with -EINVAL.

[ ... ]

> @@ -4133,12 +4132,11 @@ int intel_dp_compute_symbol_tg(struct intel_dp *i=
ntel_dp,
>  				     (u64)ch_num * (ssc_num / ssc_gcd),
>  				     data_n[ssc]);
> =20
> -		if (intel_dp_cmp_u128(data_m[ssc], data_n[ssc]) > 0) {
> -			drm_dbg_kms(display->drm,
> -				    "LL symbol data M/N ratio exceeds 1.0 (SSC %s), using pixel TG\n=
",
> -				    str_enabled_disabled(ssc));
> -			return 0;
> -		}
> +		/* The link config search already checked that the stream fits. */
> +		if (drm_WARN(display->drm, intel_dp_cmp_u128(data_m[ssc], data_n[ssc])=
 > 0,
> +			     "LL symbol data M/N ratio exceeds 1.0 (SSC %s)\n",
> +			     str_enabled_disabled(ssc)))
> +			return -EINVAL;
>  	}

[Severity: High]
Does the 128b/132b SST link config search account for the 0.5% SSC
overhead checked here?

For 128b/132b SST (is_mst =3D=3D false), intel_dp_compute_link_config_wide()
calls intel_dp_stream_link_required() with bw_overhead_flags =3D 0, and
intel_dp_mtp_tu_compute_config() calls intel_dp_mst_bw_params() with
ssc =3D false while skipping the if (is_mst) block that checks ssc =3D true.
Both accept utilization up to 100% of drm_dp_max_dprx_data_rate().

Here, when ssc_allowed is true, the ssc =3D 1 iteration reduces data_n[1]
by 0.9975.  A valid UHBR SST mode near link saturation (especially with
DSC, where dsc_compute_compressed_bpp() steps down in 1/16 bpp increments
to fill 64 TUs) will pass link config search, then trip this drm_WARN()
and fail atomic check with -EINVAL instead of selecting a lower
compressed bpp or higher link config.

[Severity: Medium]
Can intel_dp_mst_dsc_get_slice_count() also disagree with the slice count
used here when a custom mode sets DRM_MODE_FLAG_3D_FRAME_PACKING?

intel_modeset_pipe_config() calls drm_mode_set_crtcinfo() with
CRTC_STEREO_DOUBLE, doubling adjusted_mode->crtc_clock while leaving
adjusted_mode->clock unchanged, and neither DP nor DP MST compute_config
rejects 3D stereo flags.

intel_dp_mtp_tu_compute_config() obtains the DSC slice count via
intel_dp_mst_dsc_get_slice_count() using adjusted_mode->clock, whereas
intel_dp_compute_dsc_slices_and_link_bpp() uses adjusted_mode->crtc_clock.
When the doubled clock requires more DSC slices, hactive_cycles increases
here and a mode near link capacity can trip this drm_WARN() and fail with
-EINVAL.

Using adjusted_mode->crtc_clock in intel_dp_mst_dsc_get_slice_count() (or
rejecting 3D stereo flags when !connector->base.stereo_allowed) would
prevent the mismatch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-vlk-64036-=
dp-symbol-tg-v7-0-3565f5ad9bf3@intel.com?part=3D13
