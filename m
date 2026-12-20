Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B699F606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 14:07:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DRenxBqO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 27C6D10EB01;
	Sun, 20 Dec 2026 14:07:07 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B1CA610EB01
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 14:07:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id CF19260D6A;
 Sun, 20 Dec 2026 14:06:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7118F1F000D9;
 Sun, 20 Dec 2026 14:06:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797775619;
 bh=pW4+0ggI3ufr2KLBQQCNMJTKdW4BnaQbD/lJOd5KvLg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=DRenxBqOgOobenE/JdOz2xMq9ZSNg2A7MRh2dzSYHIbY/ykjVr5XNWuc0TZZQE8Y9
 L8SgOBmkhF2N5T2QCUtlIhLUBtlXBVAYVcJD99kErBd9ZemnY0dNo71iFCQ+5MOVWs
 bL+KmR3D56MX6ZWN73A6cDziH9Ps6uQEUagUxVuis9iLq5h+GayafIBL0zV1dyWKup
 rgosmrXZqUvgV8tha/JMFTDdU/8ImqPOH6evNNpIniZEbVpjIll0dF47tRzR5UkcNo
 7ro/Qmb6lhaGs8yEazRwM0rDZ9Kk1ncu/tusMH3h6W2vxNY+t3b60NAaI0bDM8N9DR
 bP0aV2afHQ6+w==
Message-ID: <sashiko-outbox-280413@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 15/15] drm/msm/dp: clear MST DSC state before AUX
 teardown
To: "Balaji Kalkonda" <balaji.kalkonda@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261220-dp-dsc-v2-mst-v10-v2-15-2b43ad5759f6@oss.qualcomm.com>
References: <20261220-dp-dsc-v2-mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com>
 <20261220-dp-dsc-v2-mst-v10-v2-15-2b43ad5759f6@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 14:06:59 +0000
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

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] drm/msm/dp: AUX/sideband timeouts on unplug in
  msm_dp_hpd_unplug_handle()
- [High] drm/msm/dp: UAF of freed port AUX in
  msm_dp_mst_clear_dsc_state_locked()
- [High] drm/msm/dp: UAF on dangling dsc_aux/passthrough_aux in MST DSC
  teardown
- [High] drm/msm/dp: lock ordering inversion via
  msm_dp_mst_clear_dsc_state()
- [Medium] drm/msm/dp: physical branch DP_DECOMPRESSION_EN leaked across
  link teardown
- [Medium] drm/msm/dp: race between MST DSC clear and concurrent stream
  enable
--

commit 0d55dc3184e627e328041cb79322bd47b4c37d82
Author: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>

drm/msm/dp: clear MST DSC state before AUX teardown

This commit moves MST topology teardown before disabling AUX transfers
during HPD unplug, clears cached MST DSC state when disabling the MST
manager, keeps physical branch decompression enabled across individual
stream modesets, and skips redundant DP_DSC_ENABLE writes.

> diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp=
/dp_display.c
> index e45ba1b100914..057783cae4eac 100644
> --- a/drivers/gpu/drm/msm/dp/dp_display.c
> +++ b/drivers/gpu/drm/msm/dp/dp_display.c
> @@ -508,19 +508,26 @@ static int msm_dp_hpd_unplug_handle(struct msm_dp_d=
isplay_private *dp)
> =20
>  	dp->panel->video_test =3D false;
> =20
> -	msm_dp_aux_enable_xfers(dp->aux, false);
> -
>  	drm_dbg_dp(dp->drm_dev, "Before, type=3D%d sink_count=3D%d\n",
>  			dp->msm_dp_display.connector_type,
>  			dp->link->sink_count);
> =20
> -	if (!dp->plugged)
> +	if (!dp->plugged) {
> +		msm_dp_aux_enable_xfers(dp->aux, false);
>  		return 0;
> +	}
> =20
>  	/* Don't forget modes for eDP */
>  	if (!dp->msm_dp_display.is_edp)
>  		drm_edid_connector_update(dp->msm_dp_display.connector, NULL);
> =20
> +	if (dp->msm_dp_display.mst_active) {
> +		msm_dp_mst_display_set_mgr_state(&dp->msm_dp_display, false);
> +		dp->msm_dp_display.mst_active =3D false;
> +	}
> +
> +	msm_dp_aux_enable_xfers(dp->aux, false);

[Severity: High]
Will keeping AUX transfers enabled here cause multi-second stalls on
physical MST unplug?

Previously, disabling AUX transfers first let msm_dp_aux_transfer()
fast-fail with -ENXIO as added in 5d1a7493343c ("drm/msm/dp: Avoid a long
timeout for AUX transfer if nothing connected").  Now, on physical cable
disconnect (msm_dp_display_irq_thread() -> msm_dp_bridge_hpd_notify() ->
msm_dp_hpd_unplug_handle()), msm_dp_mst_display_set_mgr_state() runs with
aux->enable_xfers still true and issues per-stream DPCD reads in
msm_dp_mst_clear_dsc_state_locked() plus the DP_MSTM_CTRL write in
drm_dp_mst_topology_mgr_set_mst().

Each disconnected native DPCD access retries 32 times against the 250 ms
timeout in msm_dp_aux_cmd_fifo_tx() (~8 seconds each, plus up to 4 seconds
for remote sideband waits), stalling HPD IRQ processing and system resume
(msm_dp_pm_resume()) for tens of seconds while holding dp->plugged_lock
and mst->mst_lock.  Checking link presence via
msm_dp_aux_is_link_connected() before attempting teardown AUX writes and
bailing out on timeout would avoid this regression.

> diff --git a/drivers/gpu/drm/msm/dp/dp_mst_drm.c b/drivers/gpu/drm/msm/dp=
/dp_mst_drm.c
> index e054a00de5a4b..3bd81810a6d34 100644
> --- a/drivers/gpu/drm/msm/dp/dp_mst_drm.c
> +++ b/drivers/gpu/drm/msm/dp/dp_mst_drm.c

[ ... ]

> @@ -663,7 +667,8 @@ static int msm_dp_mst_set_decompression(struct msm_dp=
_mst *mst,
>  		enc->dsc_enabled =3D true;
>  	} else {
>  		enc->dsc_enabled =3D false;
> -		if (!msm_dp_mst_aux_in_use(mst, aux, false))
> +		/* Keep physical branch decompression on until link teardown. */
> +		if (aux !=3D mst->dp_aux && !msm_dp_mst_aux_in_use(mst, aux, false))
>  			ret =3D msm_dp_mst_dsc_update(aux, DP_DECOMPRESSION_EN, false);

[Severity: Medium]
Can skipping the DP_DECOMPRESSION_EN clear on mst->dp_aux leave physical
branch decompression latched across link teardown?

When the last MST stream stops while the hub remains connected (such as
DPMS off or system suspend), msm_dp_mst_stream_post_disable() tears down
the link via msm_dp_display_unprepare() -> msm_dp_ctrl_off_link(), where
msm_dp_ctrl_stop_dsc() returns early whenever msm_dp_ctrl->mst_fec is set.
Neither msm_dp_mst_stream_post_disable() nor msm_dp_pm_suspend() calls
msm_dp_mst_clear_dsc_state(), so DP_DECOMPRESSION_EN remains asserted
after FEC and the mainlink are disabled.

In addition, msm_dp_mst_clear_dsc_state_locked() only clears AUX channels
still cached in mst_encoders[].dsc_aux, so reusing an encoder for a
non-DSC connector overwrites mst_enc->dsc_aux and orphans mst->dp_aux
even on full MST teardown, breaking later uncompressed output on
physical-branch hubs.

[ ... ]

> @@ -1130,6 +1135,9 @@ int msm_dp_mst_display_set_mgr_state(struct msm_dp =
*dp_display, bool state)
>  	int rc;
>  	bool mst_fec;
> =20
> +	if (!state)
> +		msm_dp_mst_clear_dsc_state(mst);
> +
>  	mst_fec =3D state && drm_dp_sink_supports_fec(mst->panel->fec_capabilit=
y) &&
>  		dp_display->dsc_caps.num_encoders &&
>  		msm_dp_wide_bus_available(dp_display);

[Severity: High]
Can msm_dp_mst_clear_dsc_state() dereference freed struct drm_dp_mst_port
memory via cached dsc_aux or passthrough_aux pointers?

msm_dp_mst_stream_enable() stores raw pointers mst_enc->dsc_aux and
mst_enc->passthrough_aux without taking a port reference, and
msm_dp_mst_stream_post_disable() drops the connector reference via
drm_connector_put() without clearing them.  When a downstream MST monitor
or branch is unplugged and disabled, dp_mst_connector_destroy() ->
drm_dp_mst_put_port_malloc() -> drm_dp_free_mst_port() frees the port
containing port->aux.

On later hub teardown, msm_dp_mst_clear_dsc_state_locked() passes those
dangling pointers to msm_dp_mst_dsc_update() and
msm_dp_mst_passthrough_update(), causing a use-after-free when
drm_dp_dpcd_access() locks aux->hw_mutex and invokes aux->transfer().

[Severity: High]
Does iterating all mst_encoders[] slots in
msm_dp_mst_clear_dsc_state_locked() also trigger a use-after-free in
drm_dp_dpcd_read() for remote port AUX channels?

Because mst_enc->dsc_aux and mst_enc->passthrough_aux are not cleared in
msm_dp_mst_stream_post_disable(), any encoder slot previously used for a
disconnected remote MST port retains pointers into freed slab memory.
Calling msm_dp_mst_clear_dsc_state_locked() here (or from the
msm_dp_mst_stream_enable() error path when active_stream_mask is zero)
passes those pointers into drm_dp_dpcd_read(), dereferencing
aux->is_remote and port fields after kfree(port).  Clearing the cached
AUX pointers on stream disable, or holding a drm_dp_mst_get_port_malloc()
reference while cached, would avoid this.

[Severity: Medium]
Can a concurrent msm_dp_mst_stream_enable() repopulate DSC state right
after msm_dp_mst_clear_dsc_state() releases mst->mst_lock?

CPU0 (HPD unplug)                  CPU1 (atomic commit)
msm_dp_hpd_unplug_handle()
  lock(&dp->plugged_lock)
  msm_dp_mst_display_set_mgr_state(false)
    msm_dp_mst_clear_dsc_state()
      lock(&mst->mst_lock)
      clear enc->dsc_*
      unlock(&mst->mst_lock)
                                   msm_dp_mst_stream_enable()
                                     lock(&mst->mst_lock)
                                     mst_enc->dsc_aux =3D mst_conn->dsc_aux
                                     mst_enc->passthrough_aux =3D ...
                                     msm_dp_mst_set_decompression(true)
                                       <-- repopulates DSC state
                                     unlock(&mst->mst_lock)
    drm_dp_mst_topology_mgr_set_mst(false)
  dp->msm_dp_display.mst_active =3D false
  dp->plugged =3D false

msm_dp_mst_clear_dsc_state() drops mst->mst_lock before mst_fec,
mst_mgr.mst_state, mst_active, aux->enable_xfers, or dp->plugged are
cleared, while msm_dp_mst_stream_enable() only synchronizes on
mst->mst_lock.  Because msm_dp_hpd_unplug_handle() does not clear DSC
state again, a racing stream enable (even one that later fails in
msm_dp_display_prepare_link() or drm_dp_add_payload_part1()) leaves stale
dsc_enabled state and dangling port AUX pointers across unplug.

[Severity: High]
Does calling msm_dp_mst_clear_dsc_state() under dp->plugged_lock
introduce a 3-lock circular locking dependency with connection_mutex?

CPU0                     CPU1                     CPU2
----                     ----                     ----
lock(&connection_mutex)
                         lock(&dp->plugged_lock)
                                                  lock(&mst->mst_lock)
lock(&dp->plugged_lock)
                         lock(&mst->mst_lock)
                                                  lock(&connection_mutex)

 *** DEADLOCK ***

CPU0: drm_helper_probe_detect_ctx() -> msm_dp_bridge_detect()
CPU1: msm_dp_hpd_unplug_handle() -> msm_dp_mst_display_set_mgr_state()
      -> msm_dp_mst_clear_dsc_state()
CPU2: msm_dp_mst_stream_enable() -> msm_dp_display_enable_helper_cb()
      -> drm_connector_set_link_status_property()

During a non-blocking atomic commit, msm_dp_mst_stream_enable() runs
without connection_mutex, takes mst->mst_lock, and on failure in
msm_dp_display_enable_helper_cb() calls
drm_connector_set_link_status_property(), which acquires
dev->mode_config.connection_mutex with a NULL acquire context.
Meanwhile, drm_helper_probe_detect_ctx() holds connection_mutex when
calling msm_dp_bridge_detect(), which checks dp->mst_active unlocked and
takes dp->plugged_lock.

Adding the dp->plugged_lock -> mst->mst_lock edge via
msm_dp_mst_clear_dsc_state() closes the cycle, triggering a lockdep splat
and risking a deadlock across connector probing, HPD unplug, and atomic
commits.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-dp-dsc-v2-=
mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com?part=3D15
