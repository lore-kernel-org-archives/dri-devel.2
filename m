Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE9F4606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 13:52:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gUXvwxUT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5D8DB10E058;
	Sun, 20 Dec 2026 13:52:52 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 92D0A10E8C7
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 13:52:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 61D09402DB;
 Sun, 20 Dec 2026 13:52:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C45211F000D9;
 Sun, 20 Dec 2026 13:52:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797774765;
 bh=4wVXkQ/yqb+iGoc+pJBvh6K2zp3Q1xYDVQiSdOtkRq4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=gUXvwxUT/VQBrNPzkYp8/en3DewzkgwzAVoGBiWKnEx6Qr4p+Rd9f0tiVrj2ZWs42
 OyD9htYsVNWG7RNh0iKKbTMyEj7PALQ/ja9psQDuFKqoj6aKekV83zGKsOy3DjOPr8
 OK91xB9UdRBWoYmsTggHZH15R0P0MbGPE3yZ4TPVxopxTbAlkWbzX6lD4PLTu/1je/
 94CR+X1ztAvrki+cgUKxt9SRM6uZZJi8e1R0BysPYWbStO6mp6rSGUzFGHiwlbxfN8
 xkSKPhPQ/eabNYrmsZfgsnCUI9WkshWiF01jZ4KaBjthlXvwsVVz2v/sdyqhWlsDQ2
 jgV6aqjYrliNw==
Message-ID: <sashiko-outbox-280393@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 08/15] drm/msm/dp: build DSC mode candidates
To: "Balaji Kalkonda" <balaji.kalkonda@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261220-dp-dsc-v2-mst-v10-v2-8-2b43ad5759f6@oss.qualcomm.com>
References: <20261220-dp-dsc-v2-mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com>
 <20261220-dp-dsc-v2-mst-v10-v2-8-2b43ad5759f6@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 13:52:42 +0000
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

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] drm/msm/dp: stale link_params clamps sink in
  msm_dp_display_get_link_info()
- [High] drm/msm/dp: DSC 1.2 modes allowed on DPU < 7.0 DSC 1.1 hardware
- [Medium] drm/msm/dp: msm_dp_display_build_mode() accepts oversized
  modes in video_test
- [Medium] drm/msm/dp: msm_dp_display_build_mode() accepts zero-bpp mode
  in video_test
- [Medium] drm/msm/dp: msm_dp_display_mode_valid() advertises DSC modes
  before wiring
- [Medium] drm/msm/dp: unlocked HPD state reads in
  msm_dp_display_build_mode()
- [Medium] drm/msm/dp: data race on link_params in
  msm_dp_display_get_link_info()
- [Low] drm/msm/dp: msm_dp_display_build_mode() always logs 0 kHz on
  rejection
--

commit db05fab27624a11807db4bc5b25e98f815904dec
Author: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>

drm/msm/dp: build DSC mode candidates

This commit adds caller-owned DP mode builders (msm_dp_display_init_mode()
and msm_dp_display_build_mode()) along with msm_dp_display_get_link_info()
to evaluate uncompressed, DSC, and lower-bpc configurations.  It also uses
msm_dp_display_build_mode() as a fallback in msm_dp_display_mode_valid()
when an uncompressed mode exceeds link bandwidth.

> diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp=
/dp_display.c
> index 46d715de0fbf1..c47173133ad54 100644
> --- a/drivers/gpu/drm/msm/dp/dp_display.c
> +++ b/drivers/gpu/drm/msm/dp/dp_display.c
> @@ -618,6 +618,20 @@ struct msm_dp_panel *msm_dp_display_get_panel(struct=
 msm_dp *msm_dp_display,
>  	return dp_panel;
>  }
> =20
> +void msm_dp_display_get_link_info(struct msm_dp *msm_dp_display,
> +				  struct msm_dp_link_info *link_info)
> +{
> +	struct msm_dp_display_private *dp =3D
> +		container_of(msm_dp_display, struct msm_dp_display_private, msm_dp_dis=
play);
> +	const struct msm_dp_link_info *trained =3D &dp->link->link_params;
> +
> +	*link_info =3D dp->panel->link_info;
> +	if (trained->num_lanes && trained->num_lanes < link_info->num_lanes)
> +		link_info->num_lanes =3D trained->num_lanes;
> +	if (trained->rate && trained->rate < link_info->rate)
> +		link_info->rate =3D trained->rate;
> +}
> +
>  static void msm_dp_display_deinit_sub_modules(struct msm_dp_display_priv=
ate *dp)
>  {
>  	msm_dp_audio_put(dp->audio);

[Severity: High]
Can stale dp->link->link_params from a previously disconnected sink clamp a
newly connected monitor here?

Neither msm_dp_hpd_unplug_handle(), msm_dp_hpd_plug_handle(), nor
msm_dp_panel_read_dpcd() clears dp->link->link_params, and
msm_dp_display_get_link_info() does not check msm_dp_display->link_ready.
After unplugging a 2-lane or RBR/HBR sink and plugging in a 4-lane HBR3 DSC
monitor, link_params still holds the old sink's lower values until a modeset
runs msm_dp_ctrl_on_link().

During mode enumeration, msm_dp_display_mode_valid() checks uncompressed
modes against link_caps, but its DSC fallback calls
msm_dp_display_build_mode() -> msm_dp_display_get_link_info(), which clamps
the new monitor down to the old link_params and rejects valid DSC modes with
MODE_BAD.  Resetting link_params on unplug/plug (or only clamping when
link_ready is true) would avoid carrying over stale limits.

[Severity: Medium]
Can msm_dp_display_get_link_info() suffer a data race and read a torn
(num_lanes, rate) pair from dp->link->link_params?

For non-blocking atomic commits (drm_atomic_helper_commit()), DRM modeset
locks are released before commit_tail runs msm_dp_ctrl_on_link(), which
updates link_params in separate unlocked stores across sleeping AUX retries
(HPD IRQ test requests also update link_params under dp->plugged_lock).
Meanwhile, msm_dp_display_get_link_info() reads trained->num_lanes and
trained->rate without locking or READ_ONCE(), evaluating each field twice:

CPU0                                CPU1
msm_dp_ctrl_on_link()
  msm_dp_ctrl_link_lane_down_shift()
    link_params.num_lanes /=3D 2
                                    msm_dp_display_mode_valid()
                                      ...
                                      msm_dp_display_get_link_info()
                                        reads num_lanes + old rate <-- torn
    link_params.rate =3D
      link_caps.rate

Reading the halved lane count together with the old downshifted rate
underestimates link capacity, causing msm_dp_display_build_mode() to
spuriously reject valid modes or pick the wrong DSC/bpc configuration.

[ ... ]

> +static bool msm_dp_display_can_use_dsc(struct msm_dp *dp,
> +				       const struct msm_dp_display_private *display)
> +{
> +	return !dp->is_edp && !dp->mst_active && display->wide_bus_supported &&
> +	       !msm_dp_display_check_video_test(dp) &&
> +	       !drm_dp_is_branch(display->panel->dpcd);
> +}

[Severity: High]
Does msm_dp_display_can_use_dsc() allow DSC 1.2 modes on DPU < 7.0 hardware
that only has DSC 1.1 blocks?

SoCs with DPU 5.x/6.x (sm8150, sc8180x, sm8250, sm6350) bind to DP
compatibles with wide_bus_supported =3D true and have non-zero
catalog->dsc_count, so _dpu_kms_initialize_displayport() populates
dp->dsc_caps for them.  However, dpu_rm_init() only instantiates DSC 1.2
(dpu_hw_dsc_init_1_2()) when core_major_ver >=3D 7, while
msm_dp_dsc_prepare_bpp() selects DSC 1.2 and DRM_DSC_1_2_444 RC parameters
for DP 1.4 DSC 1.2 monitors.

As a result, msm_dp_display_mode_valid() advertises MODE_OK for unsupported
DSC 1.2 modes on DPU 5.x/6.x platforms, and once wired to DPU, drives DSC
1.1 hardware with DSC 1.2 parameters (and without
INTF_CFG2_DCE_DATA_COMPRESS), producing corrupted or blank output.  Gating
dp->dsc_caps publication or DP DSC enablement on DPU core_major_ver >=3D 7
would prevent this.

[ ... ]

> +	if (msm_dp_display_check_video_test(dp))
> +		dp_mode->bpp =3D msm_dp_display_get_test_bpp(dp);
> +
> +	return 0;
> +}

[Severity: Medium]
Can msm_dp_display_init_mode() leave dp_mode->bpp as 0 when video_test is
active?

When dp->panel->video_test is true and another IRQ_HPD runs
msm_dp_link_reset_data() (or debugfs sets dp_test_active =3D 1),
test_video.test_bit_depth is DP_TEST_BIT_DEPTH_UNKNOWN, for which
msm_dp_display_get_test_bpp() returns 0.  Unlike msm_dp_display_set_mode(),
which substitutes 24 for 0, msm_dp_display_init_mode() assigns 0 directly
and returns 0.

msm_dp_display_build_mode() then evaluates (u64)pclk * 0 <=3D capacity as
true, bypassing link budgeting and succeeding with a zero-bpp mode
candidate.

[ ... ]

> +	display =3D container_of(dp, struct msm_dp_display_private, msm_dp_disp=
lay);
> +	msm_dp_display_get_link_info(dp, &link);
> +	if (!link.num_lanes || !link.rate)
> +		return -EINVAL;
> +
> +	pclk =3D msm_dp_display_link_pclk(dp_mode);
> +	capacity =3D msm_dp_display_link_rate_khz(&link);
> +	if ((u64)pclk * dp_mode->bpp <=3D capacity)
> +		return 0;
> +
> +	if (msm_dp_display_can_use_dsc(dp, display) &&
> +	    !msm_dp_display_try_dsc(dp, display, &link, dp_mode))
> +		return 0;

[Severity: Medium]
Is there a data race between msm_dp_display_build_mode() and concurrent HPD
updates to panel->dpcd, panel->dsc_dpcd, panel->fec_capability, and
panel->link_info?

drm_bridge_connector_handle_hpd() invokes HPD notify callbacks before
acquiring dev->mode_config.mutex, so msm_dp_hpd_plug_handle() ->
msm_dp_panel_read_dpcd() updates those fields under dp->plugged_lock only.
Meanwhile, msm_dp_display_mode_valid() -> msm_dp_display_build_mode() reads
them under DRM modeset locks without holding dp->plugged_lock:

CPU0 (HPD)                          CPU1 (modeset/probe)
drm_bridge_connector_handle_hpd()
  ...
  msm_dp_hpd_plug_handle()
    lock(&dp->plugged_lock)
    msm_dp_panel_read_dpcd()
      memset(panel->dsc_dpcd, 0, ...)
      drm_dp_dpcd_read(...)  /* sleeps */
                                    msm_dp_display_mode_valid()
                                      msm_dp_display_build_mode()
                                        msm_dp_dsc_prepare()
                                          reads zeroed dsc_dpcd <-- race
      memcpy(panel->dsc_dpcd, ...)
    unlock(&dp->plugged_lock)

This can cause spurious MODE_BAD rejections while dsc_dpcd or
fec_capability are temporarily zeroed across sleeping AUX reads, or torn
dsc_dpcd reads combining old and new sink bytes.  Because
msm_dp_hpd_unplug_handle() calls DRM connector helpers under
dp->plugged_lock, protecting these cached sink fields with a dedicated inner
lock or snapshot would avoid lock-order inversion.

> +	/* Retain the uncompressed lower-bpc fallback for sinks without DSC. */
> +	if (!msm_dp_display_check_video_test(dp))
> +		dp_mode->bpp =3D msm_dp_display_choose_bpp(&link, dp_mode->bpp, pclk);
> +	if (!dp_mode->bpp) {
> +		drm_dbg_dp(dp->drm_dev,
> +			   "mode %s rejected: needs %llu kHz, link carries %llu kHz (%u lanes=
 @ %u)\n",
> +			   mode->name,
> +			   (unsigned long long)pclk * dp_mode->bpp,
> +			   (unsigned long long)capacity,
> +			   link.num_lanes, link.rate);
> +		return -ENOSPC;
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
Does msm_dp_display_build_mode() accept over-bandwidth modes when video_test
is active?

When (u64)pclk * dp_mode->bpp > capacity during video_test,
msm_dp_display_can_use_dsc() returns false and the check above skips
msm_dp_display_choose_bpp().  Because dp_mode->bpp stays non-zero, the
if (!dp_mode->bpp) branch is not taken and the function falls through to
return 0, causing msm_dp_display_mode_valid() to return MODE_OK instead of
MODE_BAD.

[Severity: Low]
Inside the if (!dp_mode->bpp) block, dp_mode->bpp is always 0, so
(unsigned long long)pclk * dp_mode->bpp will unconditionally log
"needs 0 kHz" instead of the required rate.

[ ... ]

> @@ -901,8 +1086,12 @@ enum drm_mode_status msm_dp_display_mode_valid(stru=
ct msm_dp *dp,
>  	mode_rate_khz =3D link_pclk_khz * mode_bpp;
>  	supported_rate_khz =3D link_info->num_lanes * link_info->rate * 8;
> =20
> -	if (mode_rate_khz > supported_rate_khz)
> +	if (mode_rate_khz > supported_rate_khz) {
> +		if (!msm_dp_display_build_mode(dp, info, mode, 0, &dp_mode))
> +			return MODE_OK;
> +
>  		return MODE_BAD;
> +	}
> =20
>  	return MODE_OK;
>  }

[Severity: Medium]
Does advertising DSC-only modes as MODE_OK here break bisectability before
the rest of the DP/DPU DSC plumbing is wired up?

Commit "drm/msm: pass DP DSC capabilities from DPU to DP" already populates
dp->dsc_caps, so msm_dp_display_mode_valid() now accepts DSC-only modes at
this commit even though msm_dp_display_set_mode() still configures an
uncompressed stream and dpu_encoder_get_dsc_config() still returns NULL for
INTF_DP until later commits in this series.  On a DSC-capable DP monitor
whose preferred mode exceeds uncompressed link bandwidth, userspace or fbcon
will pick a DSC-only mode and fail to drive the display instead of falling
back to an uncompressed mode.  Deferring this mode_valid change until the
DP/DPU DSC and FEC paths are in place would keep every commit bisectable.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-dp-dsc-v2-=
mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com?part=3D8
