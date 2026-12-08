Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57A21606A336
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 11:42:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nemo0bxb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C22B810E0AD;
	Tue,  8 Dec 2026 11:42:02 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5DD4410E0AD
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 11:41:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4503143E9D;
 Tue,  8 Dec 2026 11:41:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15A321F0092B;
 Tue,  8 Dec 2026 11:41:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796730117;
 bh=aRNzg+DtpNdihfOLs2yv89eOu0SKl8NlyJ2WLPvNpLI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Nemo0bxbOlNsvuGb3GbD8RkDMgigJxnuwhdRKqkQlMTW+eNRDCt9VmcFFq7VpxZ1y
 bt3NNvvdYTrCuDkK++qe2rWUzm+vLjtSO+EI/LC76nq/sHIU9RE44SY8NIfmsRkuOD
 JYJpDYfENqbcLVBtFzfKyeFPsPhd5lsgNCI6oNtsbowQa/bPjwd4oymhMtg5UbRn9Y
 X7i1IIWp0HV7WtqIWdGAlRHFlwFwXGGP8XIGmwkKLPeMQVf4lCo2UbhgQQ9q5cb990
 8sBcjQ0wMoEanjue8CmvUqFB/0sw378GaEKShshzEfWWbM6FVbQmRJ2U2jK83VU6zs
 xLaBeDvAPZpjg==
Message-ID: <sashiko-outbox-256312@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 18/31] drm/msm/dp: add atomic stream handling for MST
To: "Yongxing Mou" <yongxing.mou@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261208-msm-dp-mst-v10-18-22c4606f51ac@oss.qualcomm.com>
References: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
 <20261208-msm-dp-mst-v10-18-22c4606f51ac@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 11:41:56 +0000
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] drm/msm/dp: msm_dp_mst_stream_disable() collects new_mst_state
  time_slots
- [Medium] drm/msm/dp: MST enable queries SST panel and connector for
  widebus and flush
- [Medium] drm/msm/dp: msm_dp_mst_stream_disable() polls ACT after
  failed stream enable
- [Medium] drm/msm/dp: msm_dp_display_is_plugged() races with unmarked
  unplug teardown
- [Medium] drm/msm/dp: unlocked link_caps read and zero pbn_div
  divide-by-zero
- [Medium] drm/msm/dp: msm_dp_mst_stream_atomic_check() uses stale
  link_caps pbn_div
- [Medium] drm/msm/dp: msm_dp_mst_stream_atomic_check() mishandles YUV
  4:2:0-only modes
--

commit 90db5e1ca9d9c836a2fc0d04f92bc6745de19dcc
Author: Yongxing Mou <yongxing.mou@oss.qualcomm.com>

drm/msm/dp: add atomic stream handling for MST

This commit wires up atomic check, enable, and disable callbacks for DP MST
streams, managing VC payload time slots and shared main-link setup and
teardown across streams.

> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c b/drivers/gpu/dr=
m/msm/disp/dpu1/dpu_encoder.c
> index 802cb62fc0102..edf30d7d3d169 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
> @@ -2745,16 +2745,27 @@ static const struct drm_encoder_helper_funcs dpu_=
encoder_helper_funcs =3D {
>  static void dpu_encoder_mst_atomic_enable(struct drm_encoder *enc,
>  				      struct drm_atomic_commit *state)
>  {
> +	msm_dp_mst_stream_enable(enc, state);
>  	dpu_encoder_virt_atomic_enable(enc, state);
>  }

[Severity: Medium]
Does dpu_encoder_virt_atomic_enable() read stale SST state here instead of
the active MST stream's panel and connector?

msm_dp_mst_stream_enable() configures dp->ctrl->wide_bus_en from the
per-stream MST panel in msm_dp_display_set_mode(), without updating the SST
dp->panel or root connector.  Immediately afterward,
dpu_encoder_virt_atomic_enable() queries msm_dp_wide_bus_available() and
msm_dp_needs_periph_flush(), which still inspect the SST dp->panel and
msm_dp_display->connector:

drivers/gpu/drm/msm/dp/dp_display.c:msm_dp_wide_bus_available() {
    ...
	if (dp->panel->msm_dp_mode.out_fmt_is_yuv_420)
		return false;

	return dp->wide_bus_supported;
}

If a YUV420-only mode was previously used on an SST sink,
dp->panel->msm_dp_mode.out_fmt_is_yuv_420 remains true across disable and
unplug, so later RGB MST streams enable widebus in the DP controller while
DPU leaves it disabled, corrupting display output.  A YUV420-only mode on an
MST connector hits the inverse mismatch, halving horizontal timings twice
and skipping the peripheral flush.

[ ... ]

> diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp=
/dp_display.c
> index 74a2c5e48d366..6ad5c398331d3 100644
> --- a/drivers/gpu/drm/msm/dp/dp_display.c
> +++ b/drivers/gpu/drm/msm/dp/dp_display.c
> @@ -457,6 +457,16 @@ static void msm_dp_display_handle_plugged_change(str=
uct msm_dp *msm_dp_display,
>  							plugged);
>  }
> =20
> +bool msm_dp_display_is_plugged(struct msm_dp *msm_dp_display)
> +{
> +	struct msm_dp_display_private *dp;
> +
> +	dp =3D container_of(msm_dp_display,
> +			  struct msm_dp_display_private, msm_dp_display);
> +
> +	return READ_ONCE(dp->plugged);
> +}

[Severity: Medium]
Can msm_dp_display_is_plugged() race with hot-unplug teardown?

msm_dp_hpd_unplug_handle() disables AUX transfers, exits the PHY, and drops
runtime PM before clearing dp->plugged at the very end under
dp->plugged_lock, while msm_dp_mst_stream_disable() checks
msm_dp_display_is_plugged() without dp->plugged_lock:

CPU0                              CPU1
msm_dp_hpd_unplug_handle()
  lock(&dp->plugged_lock)
  msm_dp_aux_enable_xfers(..., false)
                                  msm_dp_mst_stream_disable()
                                    msm_dp_display_is_plugged() -> true
  msm_dp_display_host_phy_exit()
  pm_runtime_put_sync()
                                    msm_dp_display_disable_helper() <-- race
                                    drm_dp_check_act_status()
  dp->plugged =3D false
  unlock(&dp->plugged_lock)

This lets stream disable issue VCPF/timeslot/ACT writes and AUX polling
while unplug is already tearing down AUX, PHY, and runtime PM.  In addition,
the writers to dp->plugged in dp_display.c use plain stores rather than
WRITE_ONCE(), creating an unmarked data race with READ_ONCE().

[ ... ]

> diff --git a/drivers/gpu/drm/msm/dp/dp_mst_drm.c b/drivers/gpu/drm/msm/dp=
/dp_mst_drm.c
> index 41ac73c38d20b..94ab0ce4a16bb 100644
> --- a/drivers/gpu/drm/msm/dp/dp_mst_drm.c
> +++ b/drivers/gpu/drm/msm/dp/dp_mst_drm.c

[ ... ]

> +void msm_dp_mst_stream_disable(struct drm_encoder *encoder,
> +			       struct drm_atomic_commit *state)
> +{

[ ... ]

> +	drm_dp_remove_payload_part1(&mst->mst_mgr, new_mst_state, new_payload);
> +
> +	drm_dp_remove_payload_part2(&mst->mst_mgr, new_mst_state, old_payload, =
new_payload);
> +
> +	msm_dp_mst_collect_slots(mst, new_mst_state, slots);

[Severity: High]
Does collecting slots from new_mst_state during disable mix shifted
old-layout start slots with not-yet-active new time_slots?

When an atomic commit disables stream A while changing the mode of stream B,
msm_dp_mst_stream_atomic_check() has already updated stream B's time_slots
in new_mst_state.  Because all disables run before enables,
drm_dp_remove_payload_part2() shifts stream B's vc_start_slot using the old
layout, and msm_dp_mst_collect_slots() then pairs that shifted start slot
with stream B's new time_slots and writes them to hardware via
msm_dp_ctrl_mst_update_timeslot():

drivers/gpu/drm/msm/dp/dp_ctrl.c:msm_dp_ctrl_mst_update_timeslot() {
    ...
	if (ch_start_slot && tot_slot_cnt) {
		u64 mask =3D GENMASK_ULL(ch_start_slot + tot_slot_cnt - 2, ch_start_slot =
- 1);
    ...
}

This programs mismatched or overlapping timeslot masks relative to the hub,
and with three or more streams (for example, stream 1 at start slot 31
expanding to 50 slots while stream 2 disables) GENMASK_ULL() evaluates a
shift >=3D 64, causing undefined behavior.  During disable, the currently
active time_slots should come from old_mst_state rather than new_mst_state.

[ ... ]

> +	if (!msm_dp_display_is_plugged(mst->msm_dp))
> +		return;
> +
> +	msm_dp_display_disable_helper(mst->msm_dp, panel, slots);
> +
> +	drm_dp_check_act_status(&mst->mst_mgr);
> +}

[Severity: Medium]
Can drm_dp_check_act_status() stall for 3 seconds under mst->mst_lock when
msm_dp_display_disable_helper() never sent an ACT?

In msm_dp_mst_stream_enable(), if msm_dp_display_prepare_link() fails,
execution still falls through to drm_dp_add_payload_part1() before returning
early with active_stream_mask unset (and enable_helper failures likewise
leave the bit unset).  When that stream is later disabled while plugged,
msm_dp_display_disable_helper() returns early on the unset
active_stream_mask without updating hardware timeslots or calling
msm_dp_ctrl_mst_send_act(), and it also ignores errors from
msm_dp_ctrl_mst_send_act().

Because drm_dp_check_act_status() runs unconditionally afterward, it polls
DPCD over AUX for the full 3000 ms timeout while holding mst->mst_lock, and
any surviving higher-slot streams shifted down by
drm_dp_remove_payload_part2() are left desynchronized in DP controller
hardware.

[ ... ]

> +int msm_dp_mst_stream_atomic_check(struct drm_encoder *enc,
> +				   struct drm_crtc_state *crtc_state,
> +				   struct drm_connector_state *conn_state)
> +{

[ ... ]

> +	bpp =3D (conn_state->connector->display_info.bpc * 3) ?: 24; /* fallbac=
k: assume 8bpc */
> +	pbn =3D drm_dp_calc_pbn_mode(crtc_state->mode.clock, bpp << 4);

[Severity: Medium]
Does msm_dp_mst_stream_atomic_check() mishandle YUV 4:2:0-only modes?

MST connectors leave ycbcr_420_allowed false, and
dpu_mst_encoder_helper_funcs defines no .mode_valid callback or bridge
chain, so a custom user mode matching a CEA Y420VDB VIC bypasses connector
probing and is accepted here with PBN computed from the unhalved mode clock.

On commit, msm_dp_panel_init_panel_info() enables out_fmt_is_yuv_420 without
checking ycbcr_420_allowed, halving the pixel clock and MVID while the MST
payload and msm_dp_ctrl_mst_calculate_rg() still use the unhalved clock and
2x PBN.  If VSC SDP is unsupported, DPU outputs YUV 4:2:0 while DP transmits
RGB.

> +	mst_state =3D drm_atomic_get_mst_topology_state(crtc_state->state, &mst=
->mst_mgr);
> +	if (IS_ERR(mst_state))
> +		return PTR_ERR(mst_state);
> +
> +	if (!dfixed_trunc(mst_state->pbn_div)) {
> +		mst_state->pbn_div =3D
> +			drm_dp_get_vc_payload_bw(mst->link->link_caps.rate,
> +						 mst->link->link_caps.num_lanes);
> +	}

[Severity: Medium]
Can mst_state->pbn_div remain stale across MST hub swaps or diverge from
downshifted link training parameters?

drm_dp_mst_atomic_check_payload_alloc_limits() only resets pbn_div to 0 when
payload_count drops to 0.  If userspace swaps from a connector on an
unplugged high-bandwidth hub to a lower-bandwidth hub in a single atomic
commit, dfixed_trunc(mst_state->pbn_div) is still non-zero, so the new hub
inherits the old pbn_div and under-allocates time slots.

In addition, msm_dp_ctrl_on_link() can downshift link_params.rate or
link_params.num_lanes without changing link_caps, and
msm_dp_ctrl_mst_calculate_rg() computes hardware rate-governor targets from
link_params.  Reading link_caps here (despite the commit message saying
negotiated link parameters) allows atomic check to oversubscribe a
downshifted link.

> +	slots =3D drm_dp_atomic_find_time_slots(crtc_state->state, &mst->mst_mg=
r,
> +					      mst_conn->mst_port, pbn);

[Severity: Medium]
Can drm_dp_atomic_find_time_slots() divide by zero if mst->link->link_caps
is zeroed concurrently?

msm_dp_mst_stream_atomic_check() reads mst->link->link_caps under DRM
modeset locks without dp->plugged_lock, while msm_dp_hpd_plug_handle() ->
msm_dp_panel_read_dpcd() zeroes link->link_caps under dp->plugged_lock
before repopulating it (and may return early on a DPCD error):

CPU0                              CPU1
msm_dp_hpd_plug_handle()
  lock(&dp->plugged_lock)
  msm_dp_panel_read_dpcd()
    memset(&link->link_caps, 0)
                                  msm_dp_mst_stream_atomic_check()
                                    drm_dp_get_vc_payload_bw(0, 0) -> 0
                                    drm_dp_atomic_find_time_slots()
                                      DIV_ROUND_UP(..., pbn_div.full)
                                        <-- divide by zero

When pbn_div.full is 0, drm_dp_atomic_find_time_slots() divides directly by
zero, causing a kernel oops on 32-bit ARM or x86 and silently reserving 0
time slots on AArch64.  Validate that pbn_div.full is non-zero before
calling drm_dp_atomic_find_time_slots() and synchronize the link_caps read.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-msm-dp-mst=
-v10-0-22c4606f51ac@oss.qualcomm.com?part=3D18
