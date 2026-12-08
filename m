Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1691606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 11:54:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SKUm6g/t
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EBB2310E63D;
	Tue,  8 Dec 2026 11:54:50 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4D7E110E63D
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 11:54:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 072D943833;
 Tue,  8 Dec 2026 11:54:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C34501F0092B;
 Tue,  8 Dec 2026 11:54:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796730883;
 bh=Y6ShlugS0d+S4GHkCKmzLx42Pv4GeAktn7cDDZdYi94=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=SKUm6g/tdiUwOiz5gHKiXk2oqz8RV2HAYLlNMi+NhjD95jc5cidirsbgARY31Wbms
 tp5F96QX5/3S6/HwBftDVomTYFArJ35CgfSoo7D1jgK+UTgRTv7HJx1fiQhTq1BW1m
 PhSNG2Z8YzNZHE/RWTioOrh0BE/UKBY3b53hLDt+oW4+SZx7uX5FKWSR0301WZWNsH
 mmdVl14MH/5lj2gsa08b/6dukrlHjAIzNj5RT+6nV+Sd0h+Ds41eC+3DL3Uwa+P0Bc
 apAqPtkyw189RByr45CA205cutpHJRSLokUH/W5Q/ppsUShxr3TfX27ivIXsURX1RS
 ihVrmoHwQ9CUg==
Message-ID: <sashiko-outbox-256366@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 24/31] drm/msm/dp: enable MST on capable sinks
To: "Yongxing Mou" <yongxing.mou@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261208-msm-dp-mst-v10-24-22c4606f51ac@oss.qualcomm.com>
References: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
 <20261208-msm-dp-mst-v10-24-22c4606f51ac@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 11:54:43 +0000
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

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] drm/msm/dp: msm_dp_bridge_detect() setting plugged blocks MST
  enablement
- [High] drm/msm/dp: unsynchronized PHY and MST state race on unplug and
  unprepare
- [High] drm/msm/dp: HPD unplug races on PHY exit with
  msm_dp_display_prepare_link()
- [Medium] drm/msm/dp: incomplete MST enable error rollback wedges
  mst_mgr
- [Medium] drm/msm/dp: unlocked mst_active check in
  msm_dp_bridge_detect()
- [Medium] drm/msm/dp: unlocked mst_active read in
  msm_dp_display_enable()
- [Medium] drm/msm/dp: msm_dp_needs_periph_flush() checks SST connector
  in MST mode
- [Medium] drm/msm/dp: msm_dp_mst_unregister() races with OOB HPD and
  leaks mst_active
- [Medium] drm/msm/dp: unlocked mst_active check in
  msm_dp_bridge_detect()
- [Medium] drm/msm/dp: unsynchronized PHY/link teardown races with MST
  AUX transfers
--

commit db7014d32276adbe6e3ccee95a272d7fa2768dad
Author: Abhinav Kumar <quic_abhinavk@quicinc.com>

drm/msm/dp: enable MST on capable sinks

This commit enables MST mode on capable DisplayPort sinks during HPD
plug, activates and deactivates the MST topology manager on connect and
disconnect, and re-initializes the PHY instead of exiting it when
tearing down the last active MST stream.

> diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp=
/dp_display.c
> index 7357f20ada69e..e99d18ceff442 100644
> --- a/drivers/gpu/drm/msm/dp/dp_display.c
> +++ b/drivers/gpu/drm/msm/dp/dp_display.c

[ ... ]

> @@ -270,10 +271,37 @@ static int msm_dp_display_lttpr_init(struct msm_dp_=
display_private *dp, u8 *dpcd
>  	return lttpr_count;
>  }
> =20
> +static void msm_dp_display_mst_enable(struct msm_dp_display_private *dp)
> +{
> +	struct msm_dp *msm_dp =3D &dp->msm_dp_display;
> +	int ret;
> +
> +	/* Clear any pre-existing MST state before enabling MST. */
> +	ret =3D drm_dp_dpcd_write_byte(dp->aux, DP_MSTM_CTRL, 0);
> +	if (ret < 0) {
> +		DRM_ERROR("failed to clear DP_MSTM_CTRL, ret=3D%d\n", ret);
> +		return;
> +	}
> +
> +	ret =3D drm_dp_dpcd_write_byte(dp->aux, DP_MSTM_CTRL,
> +				     DP_MST_EN | DP_UP_REQ_EN | DP_UPSTREAM_IS_SRC);
> +	if (ret < 0) {
> +		DRM_ERROR("sink MST enablement failed\n");
> +		return;
> +	}
> +
> +	msm_dp->mst_active =3D true;
> +
> +	ret =3D msm_dp_mst_display_set_mgr_state(msm_dp, true);
> +	if (ret < 0)
> +		msm_dp->mst_active =3D false;
> +}

[Severity: Medium]
Can a failure in msm_dp_mst_display_set_mgr_state() wedge mst->mst_mgr
until driver reload?

drm_dp_mst_topology_mgr_set_mst() sets mgr->mst_state =3D true before
reading DPCD caps, adding mgr->mst_primary, and writing DP_MSTM_CTRL,
and does not revert mgr->mst_state or release mgr->mst_primary on error.
When msm_dp_display_mst_enable() only clears msm_dp->mst_active on
failure, msm_dp_hpd_unplug_handle() later skips calling
msm_dp_mst_display_set_mgr_state(..., false).  Every subsequent MST
hotplug then hits the early return on mst_state =3D=3D mgr->mst_state in
drm_dp_mst_topology_mgr_set_mst() and silently does nothing.

Writing DP_MSTM_CTRL directly here also duplicates the write inside
drm_dp_mst_topology_mgr_set_mst() and leaves MST enabled on the sink if
manager setup fails, while the void return hides the failure from
msm_dp_display_process_hpd_high().  Dropping the duplicate DP_MSTM_CTRL
write and calling msm_dp_mst_display_set_mgr_state(msm_dp, false) on
error would unwind both mgr and sink state.

[Severity: Medium]
Can msm_dp_bridge_detect() race with msm_dp->mst_active =3D true here and
leak a runtime PM reference?

msm_dp_bridge_detect() checks dp->mst_active before taking
priv->plugged_lock and does not recheck it after acquiring the lock:

CPU0                                  CPU1
msm_dp_bridge_detect()                msm_dp_hpd_plug_handle()
  if (dp->mst_active) // false          lock(&dp->plugged_lock)
  lock(&priv->plugged_lock) // blocks   ...
                                        msm_dp_display_mst_enable()
                                          msm_dp->mst_active =3D true
                                        dp->plugged =3D true
                                        unlock(&dp->plugged_lock)
  pm_runtime_resume_and_get(...)
  ... // SST DPCD/desc reads
  if (!priv->plugged) // false        <-- skips pm_runtime_put_sync()

Once CPU0 acquires priv->plugged_lock, it leaks the runtime PM
reference, runs SST DPCD probes concurrently with the active MST
topology manager, and reports connector_status_connected on the primary
SST bridge while MST is active.  Checking dp->mst_active after taking
priv->plugged_lock avoids the race.

[ ... ]

> @@ -288,14 +316,19 @@ static int msm_dp_display_process_hpd_high(struct m=
sm_dp_display_private *dp)
>  	if (rc)
>  		goto end;
> =20
> -	drm_edid =3D drm_edid_read_ddc(connector, &dp->aux->ddc);
> -	drm_edid_connector_update(connector, drm_edid);
> +	if (msm_dp_mst_get_max_streams(&dp->msm_dp_display) > 1)
> +		mst_mode =3D drm_dp_read_mst_cap(dp->aux, dp->panel->dpcd);
> +
> +	if (mst_mode !=3D DRM_DP_MST) {
> +		drm_edid =3D drm_edid_read_ddc(connector, &dp->aux->ddc);
> +		drm_edid_connector_update(connector, drm_edid);
> =20
> -	if (!drm_edid) {
> -		DRM_ERROR("panel edid read failed\n");
> -		/* check edid read fail is due to unplug */
> -		if (!msm_dp_aux_is_link_connected(dp->aux))
> -			return -ETIMEDOUT;
> +		if (!drm_edid) {
> +			DRM_ERROR("panel edid read failed\n");
> +			/* check edid read fail is due to unplug */
> +			if (!msm_dp_aux_is_link_connected(dp->aux))
> +				return -ETIMEDOUT;
> +		}
>  	}

[Severity: Medium]
Does skipping drm_edid_connector_update() on the primary connector break
peripheral flush detection for MST YUV420-only modes?

In MST mode, downstream EDIDs populate each MST connector's display_info
in msm_dp_mst_connector_get_modes(), leaving the primary connector's
display_info unpopulated.  During stream enable,
dpu_encoder_needs_periph_flush() calls msm_dp_needs_periph_flush(),
which checks drm_mode_is_420_only(&msm_dp_display->connector->display_info,
mode) instead of dpu_enc->connector->display_info.  As a result, DPU
always skips update_pending_flush_periph() for MST YUV420-only modes and
fails to flush VSC SDP packets.

[ ... ]

> @@ -317,6 +350,9 @@ static int msm_dp_display_process_hpd_high(struct msm=
_dp_display_private *dp)
>  	 */
>  	msm_dp_link_psm_config(dp->link, &dp->link->link_caps, false);
> =20
> +	if (mst_mode =3D=3D DRM_DP_MST)
> +		msm_dp_display_mst_enable(dp);
> +
>  	msm_dp_link_reset_phy_params_vx_px(dp->link);

[Severity: High]
Can msm_dp_bridge_detect() running before HPD plug prevent
msm_dp_display_mst_enable() from ever being called?

During boot, drm_client_setup() probes connectors via
drm_bridge_connector_detect_ctx() -> msm_dp_bridge_detect().  Because
drm_bridge_connector_detect_ctx() skips drm_bridge_connector_hpd_notify()
for DisplayPort connectors with bridge_hpd, msm_dp_bridge_detect() sets
priv->plugged =3D true without running msm_dp_display_process_hpd_high().
When msm_dp_hpd_plug_handle() subsequently runs, if (dp->plugged)
returns early, so MST topology discovery never starts until the cable is
unplugged and replugged.

[ ... ]

> @@ -489,7 +525,7 @@ static int msm_dp_hpd_unplug_handle(struct msm_dp_dis=
play_private *dp)
>  		drm_edid_connector_update(dp->msm_dp_display.connector, NULL);
> =20
>  	/* triggered by irq_hdp with sink_count =3D 0 */
> -	if (dp->link->sink_count =3D=3D 0)
> +	if (dp->link->sink_count =3D=3D 0 || !dp->msm_dp_display.link_ready)
>  		msm_dp_display_host_phy_exit(dp);

[Severity: High]
Can the new !dp->msm_dp_display.link_ready check call phy_exit() while
msm_dp_display_prepare_link() has the PHY powered on for link training?

msm_dp_hpd_unplug_handle() holds dp->plugged_lock, while
msm_dp_display_prepare_link() runs without dp->plugged_lock and leaves
link_ready false until link training and msm_dp_ctrl_prepare_stream_on()
complete:

CPU0                                  CPU1
msm_dp_display_prepare_link()         msm_dp_hpd_unplug_handle()
  msm_dp_display_host_phy_init(dp)      lock(&dp->plugged_lock)
  msm_dp_ctrl_on_link()                 if (... || !link_ready) // true
    phy_power_on(phy)                     msm_dp_display_host_phy_exit()
    ... // link training                    msm_dp_ctrl_phy_reset()
                                            phy_exit(phy) // clocks off
  msm_dp_ctrl_deinitialize_mainlink()
    phy_power_off(phy)                <-- MMIO write to unclocked PHY
    phy_exit(phy)                     <-- phy->init_count underflow (-1)

Asserting PHY resets and disabling PHY clocks and regulators while
phy->power_count =3D=3D 1 violates the PHY core contract.  The subsequent
phy_power_off() writes to unclocked, reset-asserted PHY registers
(risking an SError, NOC hang, or SoC reset on Qualcomm platforms), and
phy_exit() underflows phy->init_count to -1 so the following phy_init()
skips phy->ops->init().

[ ... ]

> @@ -502,6 +538,11 @@ static int msm_dp_hpd_unplug_handle(struct msm_dp_di=
splay_private *dp)
>  						 dp->panel->dpcd,
>  						 dp->panel->downstream_ports);
> =20
> +	if (dp->msm_dp_display.mst_active) {
> +		msm_dp_mst_display_set_mgr_state(&dp->msm_dp_display, false);
> +		dp->msm_dp_display.mst_active =3D false;
> +	}
> +

[Severity: Medium]
Is msm_dp_display->mst_active read without locking in
msm_dp_display_enable() while plug and unplug mutate it under
dp->plugged_lock?

msm_dp_display_enable() passes msm_dp_display->mst_active to
msm_dp_ctrl_on_stream() without holding dp->plugged_lock:

CPU0                                  CPU1
msm_dp_mst_stream_enable()            msm_dp_hpd_unplug_handle()
  ... // prepare_link, payload alloc    lock(&dp->plugged_lock)
                                        mst_active =3D false
                                        unlock(&dp->plugged_lock)
  msm_dp_display_enable()
    msm_dp_ctrl_on_stream(..., false,
                          slots)      <-- programs SST TU for MST stream

An MST enable racing with unplug programs SST transfer-unit registers
instead of MST stream setup and ACT; conversely, an SST enable racing
with MST plug sets ctrl->mst_mode =3D true with slots =3D=3D NULL and trigg=
ers
msm_dp_ctrl_mst_send_act() on an SST stream, corrupting controller
stream state.

[Severity: Medium]
Can a racing msm_dp_bridge_detect() that fails an AUX read clear
priv->plugged and cause msm_dp_hpd_unplug_handle() to skip MST teardown
here?

Because msm_dp_bridge_detect() checks dp->mst_active before acquiring
priv->plugged_lock, it can run the SST probe path right after
msm_dp_hpd_plug_handle() enables MST and sets dp->plugged =3D true:

CPU0                                  CPU1
msm_dp_bridge_detect()                msm_dp_hpd_plug_handle()
  if (dp->mst_active) // false          lock(&dp->plugged_lock)
  lock(&priv->plugged_lock) // blocks   msm_dp_display_mst_enable()
                                        dp->plugged =3D true
                                        unlock(&dp->plugged_lock)
  drm_dp_read_dpcd_caps() // fails
  priv->plugged =3D false
  unlock(&priv->plugged_lock)
                                      msm_dp_hpd_unplug_handle()
                                        if (!dp->plugged)
                                          return 0; <-- skips teardown

msm_dp_hpd_unplug_handle() then returns early without calling
msm_dp_mst_display_set_mgr_state(..., false) or clearing mst_active,
leaving the MST topology manager enabled after disconnect.  Moving the
dp->mst_active check inside priv->plugged_lock prevents this.

[ ... ]

> @@ -1689,7 +1730,7 @@ void msm_dp_display_unprepare(struct msm_dp *msm_dp=
_display)
> =20
>  	msm_dp_ctrl_off_link(dp->ctrl, dp->panel);
> =20
> -	if (dp->link->sink_count =3D=3D 0)
> +	if (dp->link->sink_count =3D=3D 0 || msm_dp_display->mst_active)
>  		/* re-init the PHY so that we can listen to Dongle disconnect */
>  		msm_dp_ctrl_reinit_phy(dp->ctrl);
>  	else

[Severity: High]
Can msm_dp_display_unprepare() and msm_dp_hpd_unplug_handle() race on
link_ready and mst_active and leave the PHY initialized across suspend?

msm_dp_display_unprepare() runs without dp->plugged_lock, checks
mst_active, re-initializes the PHY, and clears link_ready only at the
end:

CPU0                                  CPU1
msm_dp_display_unprepare()            msm_dp_hpd_unplug_handle()
  msm_dp_ctrl_off_link()                lock(&dp->plugged_lock)
  if (... || mst_active) // true
    msm_dp_ctrl_reinit_phy()            if (... || !link_ready) // false
                                        // skips host_phy_exit()
                                        mst_active =3D false
                                        pm_runtime_put_sync()
                                        unlock(&dp->plugged_lock)
  pm_runtime_put_sync()
  link_ready =3D false                  <-- PHY stays initialized

Neither path calls msm_dp_display_host_phy_exit(), and
msm_dp_pm_runtime_suspend() only exits the PHY for eDP.  Leaving
phy->init_count =3D=3D 1 across suspend breaks shared USB3+DP QMP combo PHY
teardown and can trigger a TrustZone SOCCP/ADSP force-stop and SoC reset
on Snapdragon X2 Elite.  Also, when sink_count =3D=3D 0, both paths can call
phy_exit() concurrently before msm_dp_ctrl_reinit_phy() calls
phy_init(), underflowing phy->init_count to -1.

[Severity: Medium]
Does msm_dp_display_unprepare() reset the controller and cycle the PHY
concurrently with active MST AUX transfers?

While MST is active, MST topology workers and
msm_dp_mst_display_hpd_irq() run msm_dp_aux_transfer(), which only holds
aux->mutex.  msm_dp_display_unprepare() does not take aux->mutex before
running msm_dp_ctrl_off_link() and msm_dp_ctrl_reinit_phy():

CPU0                                  CPU1
msm_dp_display_unprepare()            msm_dp_aux_transfer()
  msm_dp_ctrl_off_link()                msm_dp_aux_cmd_fifo_tx() // fails
    DP_SW_RESET, phy_power_off()
  msm_dp_ctrl_reinit_phy()
    phy_exit(phy) // clocks off
                                        phy_calibrate(aux->phy)
                                          writel(...) <-- unclocked MMIO
    phy_init(phy)

On SoCs implementing calibrate_dp_phy (such as SDM845 and QCS615),
phy_calibrate() writes QSERDES_DP_PHY_AUX_CFG1 while PHY clocks and
regulators are off and resets are asserted, risking an SError or NOC
hang; on all MST SoCs, the reset aborts in-flight AUX transactions and
clears pending HPD interrupts.  The same unclocked phy_calibrate() race
can also happen on unplug because msm_dp_aux_enable_xfers(dp->aux,
false) does not acquire aux->mutex to drain an in-flight transfer before
msm_dp_display_host_phy_exit().  Serializing AUX enable/disable and
link/PHY teardown with aux->mutex avoids both races.

> diff --git a/drivers/gpu/drm/msm/dp/dp_mst_drm.c b/drivers/gpu/drm/msm/dp=
/dp_mst_drm.c
> index d0cb9f9434080..0347a9456d62d 100644
> --- a/drivers/gpu/drm/msm/dp/dp_mst_drm.c
> +++ b/drivers/gpu/drm/msm/dp/dp_mst_drm.c
> @@ -383,6 +383,21 @@ int msm_dp_mst_attach_encoder(struct msm_dp *dp_disp=
lay, unsigned int stream_id,
>  	return 0;
>  }
> =20
> +int msm_dp_mst_display_set_mgr_state(struct msm_dp *dp_display, bool sta=
te)
> +{
> +	struct msm_dp_mst *mst =3D dp_display->msm_dp_mst;
> +	int rc;
> +
> +	rc =3D drm_dp_mst_topology_mgr_set_mst(&mst->mst_mgr, state);
> +	if (rc < 0) {
> +		drm_err(dp_display->drm_dev,
> +			"[MST] failed to set topology mgr state to %d rc:%d\n", state, rc);
> +	}
> +
> +	drm_dbg_kms(dp_display->drm_dev, "[MST] set_mgr_state state:%d\n", stat=
e);
> +	return rc;
> +}

[Severity: Medium]
Can msm_dp_mst_unregister() free dp_display->msm_dp_mst while leaving
mst_active set, causing a NULL pointer dereference or use-after-free
here?

During KMS teardown, msm_dp_mst_unregister() calls
synchronize_irq(dp->irq) and msm_dp_mst_mgr_destroy() without taking
dp->plugged_lock or clearing dp_display->mst_active.  Because
synchronize_irq() does not drain in-flight out-of-band Type-C HPD
callbacks, an unplug or IRQ_HPD can race with teardown:

CPU0                                  CPU1
msm_dp_mst_unregister()               drm_connector_dp_oob_status()
  synchronize_irq(dp->irq)              ...
  msm_dp_mst_mgr_destroy()              msm_dp_hpd_unplug_handle()
    dp_display->msm_dp_mst =3D NULL         lock(&dp->plugged_lock)
    kfree(mst)                            if (dp->...mst_active) // true
                                            msm_dp_mst_display_set_mgr_stat=
e()
                                              &mst->mst_mgr <-- NULL deref

If CPU1 reads dp_display->msm_dp_mst before it is cleared, it hits a
use-after-free on mst instead.  In addition, because struct
msm_dp_display_private survives component unbind/rebind, stale
mst_active =3D=3D true persists after msm_dp_mst_mgr_destroy(), causing a
NULL pointer dereference on unplug or IRQ_HPD and breaking MST after
rebind.  Acquiring dp->plugged_lock and clearing mst_active in
msm_dp_mst_unregister() before destroying mst would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-msm-dp-mst=
-v10-0-22c4606f51ac@oss.qualcomm.com?part=3D24
