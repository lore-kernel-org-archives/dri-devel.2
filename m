Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0EF0606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 14:08:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c2I08a98
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1167010EB18;
	Sun, 20 Dec 2026 14:08:11 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 70C2E10EB2A
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 14:08:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8537D60D7E;
 Sun, 20 Dec 2026 14:08:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 240C51F000D9;
 Sun, 20 Dec 2026 14:08:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797775683;
 bh=pLNIxTostqUxtRTz4qetb04WJ2XhLvqzxpjY3vjENBg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=c2I08a98Nz3lIORtareVnsLyJ9xBxcAISrzjBXDuefd4z+o50IOVDId5h9Gp3H1ya
 ibJKkSR0sZnR2UD8xEWzGTcsCqYipkvrtg4IIwYQpkxq1cxbX9hUdDaBsfJ65bCc78
 h0Z6OGMpNs+h/26JcE+6epZodqJuWDHi9rQ1TaRPhirVegr8cu/8rttr/tel8PCG8X
 FqEqaGO+W6ibdzmJ/Q/7DvD/u7kiNeTRe2e2nrdYCTEPP1CJfX3ZhG565Rpx/45csb
 HNGXHKNy/GelTnCBI1bGTJhR2+X6akGuyw9OwbBUBgsZsmTTokErLvbZ1nb0meXw4O
 dMqt4hM1ZHQcA==
Message-ID: <sashiko-outbox-280414@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 11/15] drm/msm/dp: sequence FEC and DSC with stream
 startup and teardown
To: "Balaji Kalkonda" <balaji.kalkonda@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261220-dp-dsc-v2-mst-v10-v2-11-2b43ad5759f6@oss.qualcomm.com>
References: <20261220-dp-dsc-v2-mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com>
 <20261220-dp-dsc-v2-mst-v10-v2-11-2b43ad5759f6@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 14:08:02 +0000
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

Thank you for your contribution! Sashiko AI review found 13 potential
issues to consider:
- [High] drm/msm/dp: OOB MMIO access on mst2link/mst3link in
  msm_dp_panel_config_dsc()
- [High] drm/msm/dp: AB-BA deadlock in msm_dp_ctrl_link_maintenance()
- [High] drm/msm/dp: deadlock setting link_status in
  msm_dp_display_enable_helper()
- [Medium] drm/msm/dp: leak link clocks, PHY power, and FEC on retrain
  failure
- [Medium] drm/msm/dp: hardware FEC bits stay set during link
  maintenance retraining
- [Medium] drm/msm/dp: stale dp->panel dsc_enabled breaks non-FEC MST
  after SST DSC
- [Medium] drm/msm/dp: push_idle and skipped training clear in
  link_maintenance() error
- [Medium] drm/msm/dp: uninitialized MST panel link_info breaks MST in
  patches 11-12
- [Medium] drm/msm/dp: unsynchronized FEC/DSC state race in link
  maintenance
- [Medium] drm/msm/dp: missing hotplug uevent after setting link status
  BAD
- [Medium] drm/msm/dp: msm_dp_display_prepare_link() races and clobbers
  ctrl->mst_fec
- [Medium] drm/msm/dp: msm_dp_ctrl_stop_dsc() writes pixel_base with
  stream clock off
- [Low] drm/msm/dp: stale mst_fec skips FEC cleanup in
  msm_dp_ctrl_link_maintenance()
--

commit 2420602fb934af9ac6661ce7971d352c6ba37d92
Author: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>

drm/msm/dp: sequence FEC and DSC with stream startup and teardown

This commit sequences DP FEC readiness, source FEC enablement, and sink
DSC decompression with link training, stream startup, link maintenance,
and teardown.  It also accounts for the MST FEC payload fraction in rate
governor calculations and propagates link-retrain and stream-start
failures.

> diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp=
_ctrl.c
> index de0aabdda68ba..e8b563e666684 100644
> --- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
> +++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c

[ ... ]

> @@ -1954,6 +1958,88 @@ static int msm_dp_ctrl_link_train(struct msm_dp_ct=
rl_private *ctrl,
>  	return ret;
>  }
> =20

[ ... ]

> +void msm_dp_ctrl_stop_dsc(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp=
_panel *panel)
> +{
> +	struct msm_dp_ctrl_private *ctrl =3D
> +		container_of(msm_dp_ctrl, struct msm_dp_ctrl_private, msm_dp_ctrl);
> +
> +	if (panel->msm_dp_mode.dsc_enabled)
> +		msm_dp_panel_config_dsc(panel, false, ctrl->mst_mode);

[Severity: Medium]
Can msm_dp_ctrl_stop_dsc() write pixel_base registers while the stream
pixel clock is disabled?

msm_dp_panel_config_dsc(panel, false, ...) calls msm_dp_panel_disable_dsc()
which writes MMSS_DP_DSC_DTO and MMSS_DP_DSC_DTO_COUNT in pixel_base
without checking ctrl->stream_clks_on[panel->stream_id].  On every normal
SST DSC disable, msm_dp_display_disable() turns off the pixel clock while
leaving dsc_enabled set, and msm_dp_display_unprepare() ->
msm_dp_ctrl_off_link() then calls msm_dp_ctrl_stop_dsc() again.

The same unclocked write happens on link-training failure in
msm_dp_ctrl_deinitialize_mainlink() and on early msm_dp_ctrl_on_stream()
error exits.  Gating the pixel_base DTO writes on
ctrl->stream_clks_on[panel->stream_id] avoids touching pixel_base while
stream_pixel is gated.

[ ... ]

> @@ -1966,6 +2052,15 @@ static int msm_dp_ctrl_setup_main_link(struct msm_=
dp_ctrl_private *ctrl,
>  	if (ctrl->link->sink_request & DP_TEST_LINK_PHY_TEST_PATTERN)
>  		return ret;
> =20
> +	if (panel->msm_dp_mode.dsc_enabled || ctrl->msm_dp_ctrl.mst_fec) {
> +		ret =3D drm_dp_dpcd_write_byte(ctrl->aux, DP_FEC_CONFIGURATION,
> +					     DP_FEC_READY);
> +		if (ret < 0)
> +			return ret;
> +		ctrl->fec_ready =3D true;
> +		ctrl->fec_enabled =3D false;
> +	}

[Severity: Medium]
Do the hardware FEC bits stay set in REG_DP_MAINLINK_CTRL when
msm_dp_ctrl_link_maintenance() retrains an active DSC link?

msm_dp_ctrl_link_maintenance() calls msm_dp_ctrl_setup_main_link() without
stopping source or sink FEC first.  msm_dp_ctrl_mainlink_enable() only
clears DP_MAINLINK_CTRL_RESET and DP_MAINLINK_CTRL_ENABLE via
read-modify-write, leaving DP_MAINLINK_CTRL_FEC_ENABLE and
DP_MAINLINK_CTRL_FEC_SEQ_MODE set while link training runs.

Resetting ctrl->fec_enabled =3D false here then desynchronizes software
state from hardware, so the subsequent msm_dp_ctrl_start_fec() has no
0-to-1 FEC enable transition and sink FEC detection fails.

[Severity: Medium]
Can stale dp->panel->msm_dp_mode.dsc_enabled from a prior SST DSC session
trigger DP_FEC_READY writes on a non-FEC MST hub?

Nothing clears dp->panel->msm_dp_mode.dsc_enabled on disable or unplug,
and MST link bringup trains the link using root dp->panel in
msm_dp_display_prepare_link() -> msm_dp_ctrl_on_link().  After unplugging
an SST DSC monitor and attaching a DP 1.2 MST hub where mst_fec is false,
this check still evaluates true, writing DP_FEC_READY to
DP_FEC_CONFIGURATION on the non-FEC hub and forcing 8 bpc during training.

The same stale flag also causes msm_dp_ctrl_off_link() to re-run
msm_dp_ctrl_stop_dsc() on every normal SST DSC disable, issuing duplicate
DSC teardown writes and a second DP_DSC_ENABLE =3D 0 AUX write.

[ ... ]

> @@ -2295,10 +2392,29 @@ static int msm_dp_ctrl_link_maintenance(struct ms=
m_dp_ctrl_private *ctrl,
> =20
>  	msm_dp_ctrl_clear_training_pattern(ctrl, panel, DP_PHY_DPRX);
> =20
> +	if (panel->msm_dp_mode.dsc_enabled &&
> +	    !msm_dp_dsc_fits_link(&panel->msm_dp_mode,
> +				  ctrl->link->link_params.rate,
> +				  ctrl->link->link_params.num_lanes)) {
> +		ret =3D -ENOSPC;
> +		goto end;
> +	}
> +
>  	msm_dp_write_link(ctrl, REG_DP_STATE_CTRL, DP_STATE_CTRL_SEND_VIDEO);
> =20
> +	if (panel->msm_dp_mode.dsc_enabled || ctrl->msm_dp_ctrl.mst_fec) {
> +		ret =3D msm_dp_ctrl_start_fec(ctrl, panel);
> +		if (ret)
> +			goto end;
> +	}

[Severity: Medium]
Is FEC and DSC state synchronized between msm_dp_ctrl_link_maintenance()
in the HPD IRQ thread and external DP SST modesets?

msm_dp_irq_hpd_handle() holds dp->plugged_lock, while external DP
atomic_enable and atomic_post_disable never take it:

CPU0 (HPD IRQ thread)              CPU1 (SST atomic_post_disable)
msm_dp_irq_hpd_handle()
  lock(&dp->plugged_lock)
  if (!ctrl->link_clks_on) ...
  msm_dp_ctrl_link_maintenance()
                                   msm_dp_ctrl_off_link()
                                     msm_dp_ctrl_stop_dsc()
                                     msm_dp_ctrl_stop_fec()
                                     msm_dp_ctrl_link_clk_disable()
    msm_dp_ctrl_start_fec()        <-- races on fec_ready/fec_enabled,
                                       REG_DP_MAINLINK_CTRL, and clocks

With no shared lock between these paths, an IRQ_HPD arriving during SST
enable or teardown races on ctrl->fec_ready, ctrl->fec_enabled,
REG_DP_MAINLINK_CTRL, DPCD FEC/DSC writes, and link clock state.

>  	ret =3D msm_dp_ctrl_wait4video_ready(ctrl);
>  end:
> +	if (ret && panel->msm_dp_mode.dsc_enabled) {
> +		msm_dp_ctrl_push_idle(&ctrl->msm_dp_ctrl);
> +		msm_dp_ctrl_stop_dsc(&ctrl->msm_dp_ctrl, panel);

[Severity: Medium]
Should the error path call msm_dp_ctrl_push_idle() when video was never
started, and does a setup_main_link() failure leave training patterns
active?

Both msm_dp_ctrl_setup_main_link() failure and the !msm_dp_dsc_fits_link()
check jump to end before DP_STATE_CTRL_SEND_VIDEO is written, so
msm_dp_ctrl_push_idle() stalls for 30 ms and logs a PUSH_IDLE timeout
warning.  On msm_dp_ctrl_setup_main_link() failure, jumping to end also
skips msm_dp_ctrl_clear_training_pattern(), leaving the sink in training
pattern mode.

[Severity: Low]
Why does the cleanup check only panel->msm_dp_mode.dsc_enabled when FEC
startup above checks (panel->msm_dp_mode.dsc_enabled ||
ctrl->msm_dp_ctrl.mst_fec)?

If an FEC-enabled MST hub is unplugged while MST CRTCs are still active,
msm_dp_hpd_unplug_handle() clears mst_active without clearing
dp->ctrl->mst_fec.  An IRQ_HPD from a newly connected SST sink before link
teardown then enters msm_dp_ctrl_link_maintenance() with stale
mst_fec =3D=3D true and dsc_enabled =3D=3D false, enables FEC on the SST si=
nk, and
skips msm_dp_ctrl_push_idle() and msm_dp_ctrl_stop_fec() when FEC
detection fails.

> +		drm_connector_set_link_status_property(panel->connector, DRM_MODE_LINK=
_STATUS_BAD);

[Severity: High]
Does calling drm_connector_set_link_status_property() here create an ABBA
deadlock between dp->plugged_lock and dev->mode_config.connection_mutex?

msm_dp_ctrl_link_maintenance() runs under dp->plugged_lock from
msm_dp_irq_hpd_handle(), while connector probing takes connection_mutex
first and calls into msm_dp_bridge_detect():

CPU0                              CPU1
----                              ----
lock(&dp->plugged_lock)
                                  lock(&dev->mode_config.connection_mutex)
lock(&dev->mode_config.connection_mutex)
                                  lock(&dp->plugged_lock)

 *** DEADLOCK ***

CPU0: msm_dp_irq_hpd_handle() -> msm_dp_ctrl_link_maintenance() ->
      drm_connector_set_link_status_property()
CPU1: drm_helper_probe_detect_ctx() -> drm_bridge_connector_detect_ctx()
      -> msm_dp_bridge_detect()

If DSC link maintenance fails concurrently with userspace connector
probing, both tasks deadlock permanently and block subsequent KMS
modesets.

[ ... ]

> @@ -2908,8 +3028,11 @@ int msm_dp_ctrl_prepare_stream_on(struct msm_dp_ct=
rl *msm_dp_ctrl,
>  		}
>  	}
> =20
> -	if (force_link_train || !msm_dp_ctrl_channel_eq_ok(ctrl))
> -		msm_dp_ctrl_link_retrain(ctrl, panel);
> +	if (force_link_train || !msm_dp_ctrl_channel_eq_ok(ctrl)) {
> +		ret =3D msm_dp_ctrl_link_retrain(ctrl, panel);
> +		if (ret)
> +			return ret;
> +	}

[Severity: Medium]
Does returning early on msm_dp_ctrl_link_retrain() failure leak link
clocks, PHY power, and FEC state?

Returning here skips msm_dp_ctrl_clear_training_pattern() and leaves the
mainlink, FEC readiness, link clocks, and PHY power active.  In the
caller, msm_dp_display_prepare_link() jumps to err_pm_put and drops
runtime PM without calling msm_dp_ctrl_off_link() or
msm_dp_display_host_phy_exit(), leaving link_ready false so
msm_dp_display_unprepare() never tears them down.

> @@ -2931,6 +3054,21 @@ int msm_dp_ctrl_on_stream(struct msm_dp_ctrl *msm_=
dp_ctrl, struct msm_dp_panel *
>  	ctrl =3D container_of(msm_dp_ctrl, struct msm_dp_ctrl_private, msm_dp_c=
trl);
> =20
>  	ctrl->mst_mode =3D mst_active;
> +	if (mst_active && (panel->link_info.rate !=3D ctrl->link->link_params.r=
ate ||
> +			   panel->link_info.num_lanes !=3D ctrl->link->link_params.num_lanes)=
) {
> +		drm_err(ctrl->drm_dev, "MST link changed after bandwidth allocation\n"=
);
> +		ret =3D -ENOSPC;
> +		goto stop_dsc;
> +	}

[Severity: Medium]
Does this check break all DP MST streams at this point in the series?

Per-stream MST panels allocated by msm_dp_display_get_panel() leave
panel->link_info zeroed until commit "drm/msm/dp: enable DSC for MST
streams" later in the series populates it.  Every MST stream enable fails
with -ENOSPC here, breaking git bisect across this commit and the next.

[ ... ]

> @@ -2959,7 +3097,7 @@ int msm_dp_ctrl_on_stream(struct msm_dp_ctrl *msm_d=
p_ctrl, struct msm_dp_panel *
>  	msm_dp_ctrl_config_msa(ctrl, panel,
>  		ctrl->link->link_params.rate);
> =20
> -	msm_dp_panel_clear_dsc_dto(panel);
> +	msm_dp_panel_config_dsc(panel, panel->msm_dp_mode.dsc_enabled, mst_acti=
ve);

[Severity: High]
Can calling msm_dp_panel_config_dsc() unconditionally for all streams
perform an out-of-bounds MMIO access on DP_STREAM_2 and DP_STREAM_3?

In msm_dp_panel_config_dsc(), the !enable branch invokes
msm_dp_panel_disable_dsc() before checking stream_id > DP_STREAM_1:

drivers/gpu/drm/msm/dp/dp_panel.c:msm_dp_panel_config_dsc() {
	if (!enable) {
		msm_dp_panel_disable_dsc(panel);
		return;
	}
	if (WARN_ON_ONCE(msm_dp_panel->stream_id > DP_STREAM_1))
		return;
}

Because streams 2 and 3 have dsc_enabled =3D=3D false,
msm_dp_panel_disable_dsc() runs and accesses MMSS_DP_FLUSH (0x2f8) and
REG_DP_COMPRESSION_MODE_CTRL (0x180) without remapping in
msm_dp_stream_reg().  On 4-stream controllers such as qcom,sa8775p-dp in
lemans.dtsi, mst2link_base and mst3link_base are only 0x23c bytes long, so
0x2f8 reads and writes 0xbc bytes past the end of the MMIO region and can
trigger a synchronous external abort or corrupt adjacent registers.

[ ... ]

> diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp=
/dp_display.c
> index 98c5d0b36400e..e88972d5c213c 100644
> --- a/drivers/gpu/drm/msm/dp/dp_display.c
> +++ b/drivers/gpu/drm/msm/dp/dp_display.c
> @@ -747,6 +747,7 @@ int msm_dp_display_prepare_link(struct msm_dp *msm_dp=
_display)
>  		return -ENOTCONN;
> =20
>  	/* Serialized by modeset lock or mst_lock. */
> +	dp->ctrl->mst_fec =3D msm_dp_display->mst_active && msm_dp_display->mst=
_fec;
>  	if (msm_dp_display->link_ready)
>  		return 0;

[Severity: Medium]
Can updating dp->ctrl->mst_fec before the link_ready check and without
dp->plugged_lock clobber live shared-link FEC state?

msm_dp_display->mst_active is modified under dp->plugged_lock in
msm_dp_hpd_unplug_handle(), not under modeset locks or mst_lock, and
dp->plugged remains true across subsequent blocking notifications:

CPU0 (HPD unplug)                  CPU1 (MST stream enable)
msm_dp_hpd_unplug_handle()
  lock(&dp->plugged_lock)
  mst_active =3D false
                                   msm_dp_mst_stream_enable()
                                     msm_dp_display_prepare_link()
                                       dp->ctrl->mst_fec =3D false
                                       if (link_ready) return 0
  dp->plugged =3D false

Flipping dp->ctrl->mst_fec to false on a live link makes
msm_dp_ctrl_mst_calculate_rg() omit the FEC payload fraction and causes
msm_dp_ctrl_stop_dsc() to stop shared-link FEC while peer MST streams are
still active.  Also, msm_dp_ctrl_off_link() clears ctrl->mst_mode without
resetting msm_dp_ctrl->mst_fec.

[ ... ]

> @@ -1946,6 +1949,8 @@ int msm_dp_display_enable_helper(struct msm_dp *msm=
_dp_display,
>  	rc =3D msm_dp_display_enable(dp, msm_dp_panel, slots);
>  	if (rc) {
>  		DRM_ERROR("DP display enable failed, rc=3D%d\n", rc);
> +		drm_connector_set_link_status_property(connector, DRM_MODE_LINK_STATUS=
_BAD);
> +		msm_dp_display_unprepare(msm_dp_display);
>  		return rc;
>  	}

[Severity: High]
Does calling drm_connector_set_link_status_property() from
msm_dp_display_enable_helper() self-deadlock on blocking atomic commits?

On a blocking atomic commit, drm_atomic_get_connector_state() already
holds dev->mode_config.connection_mutex across
drm_atomic_helper_commit() -> msm_atomic_commit_tail() ->
msm_dp_display_enable_helper().  drm_connector_set_link_status_property()
calls drm_modeset_lock(&dev->mode_config.connection_mutex, NULL), which
deadlocks immediately because ww_mutex_lock() does not nest.

On nonblocking commits, acquiring connection_mutex before
drm_atomic_helper_commit_hw_done() also deadlocks against any concurrent
commit waiting on commit->hw_done, and in MST mode it inverts
mst->mst_lock against connection_mutex.  Deferring the link-status update
to a work item outside atomic commit and mst_lock avoids these deadlocks.

[Severity: Medium]
Should setting DRM_MODE_LINK_STATUS_BAD here and in
msm_dp_ctrl_link_maintenance() also emit a hotplug uevent?

Per the drm_connector_set_link_status_property() contract, the caller must
send a hotplug uevent (such as drm_kms_helper_connector_hotplug_event()
outside modeset locks) after marking link_status BAD.  Without it,
userspace is never notified to reprobe modes and retry a fallback modeset,
leaving the display blank until a manual replug.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-dp-dsc-v2-=
mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com?part=3D11
