Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69660606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 14:02:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nz8gM6qO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D160710E411;
	Sun, 20 Dec 2026 14:02:31 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D2F9E10EA82
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 14:02:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 42E4F60D6A;
 Sun, 20 Dec 2026 14:02:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC5311F000D9;
 Sun, 20 Dec 2026 14:02:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797775345;
 bh=GGT4ue8uETKJKsjLTYWVQ4Szlyx9vr2rngeFnKZus4Y=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=nz8gM6qOo0R9aIG5QaWfKW1hXddNp9llnKiZymezL+6YphAEAiv/JYAacOLkQEDq1
 NJnH1xGZY2dZwnC6V8ydmQDzDw8OlElLtU/zcT++zkg1S1ur1YnkvQECH/qQ++hSwd
 r4moFjzQ7yFtvuzehgZmjpdGcPG/AURtwnXw8FzXA2fxawo3PBdlyU6WlyzaQIgn5e
 exDLB3+f0wxCTGQhSUN+qWusg+4UsTfQNgIkju91P9NRTXFXsv0T6bH8VisFlvbP/f
 lwwbHZKXqhwzFfK1ucIDEZ5yNPRbozBEjho5vTQZAOEkfmv8F8Uvra6AT0I9xpevSX
 67qi6kJDiXZiw==
Message-ID: <sashiko-outbox-280410@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 14/15] drm/msm/dp: sequence MST DSC with enable
 callbacks
To: "Balaji Kalkonda" <balaji.kalkonda@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261220-dp-dsc-v2-mst-v10-v2-14-2b43ad5759f6@oss.qualcomm.com>
References: <20261220-dp-dsc-v2-mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com>
 <20261220-dp-dsc-v2-mst-v10-v2-14-2b43ad5759f6@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 14:02:24 +0000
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

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] drm/msm/dp: deadlock in msm_dp_display_enable_helper_cb() link
  status update
- [High] drm/msm/dp: UAF on stale dsc_aux in
  msm_dp_mst_clear_dsc_state_locked()
- [Medium] drm/msm/dp: incomplete MST stream teardown on
  pre_post_enable() failure
- [Medium] drm/msm/dp: missing unprepare and BAD link status on MST
  pre-enable errors
- [Medium] drm/msm/dp: data race on dsc_aux/passthrough_aux during MST
  stream enable
- [Low] drm/msm/dp: post_disable() callback runs before
  msm_dp_display_disable()
- [Low] drm/msm/dp: unused static msm_dp_mst_clear_dsc_state() breaks
  Werror build
--

commit 6e9d51b2c91dd503823e219a148d21ed83c9b418
Author: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>

drm/msm/dp: sequence MST DSC with enable callbacks

This commit adds msm_dp_display_enable_helper_cb() with optional
pre-post-enable and rollback callbacks, and converts
msm_dp_mst_stream_enable() to enable MST DSC decompression through those
callbacks while centralizing stream error unwind in the helper.

> diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp=
/dp_display.c
> index 8ebecbd082ee4..e45ba1b100914 100644
> --- a/drivers/gpu/drm/msm/dp/dp_display.c
> +++ b/drivers/gpu/drm/msm/dp/dp_display.c

[ ... ]

> @@ -1967,21 +1968,44 @@ int msm_dp_display_enable_helper(struct msm_dp *m=
sm_dp_display,
>  	rc =3D msm_dp_display_enable(dp, msm_dp_panel, slots);
>  	if (rc) {
>  		DRM_ERROR("DP display enable failed, rc=3D%d\n", rc);
> -		drm_connector_set_link_status_property(connector, DRM_MODE_LINK_STATUS=
_BAD);
> -		msm_dp_display_unprepare(msm_dp_display);
> -		return rc;
> +		goto fail;
> +	}
> +
> +	if (cb && cb->pre_post_enable) {
> +		rc =3D cb->pre_post_enable(cb->data);
> +		if (rc) {
> +			DRM_ERROR("DP display pre-post enable failed, rc=3D%d\n", rc);
> +			goto disable;
> +		}
>  	}
> =20
>  	rc =3D msm_dp_display_post_enable(msm_dp_display);
>  	if (rc) {
>  		DRM_ERROR("DP display post enable failed, rc=3D%d\n", rc);
> -		msm_dp_display_disable(dp, msm_dp_panel);
> -		return rc;
> +		goto disable_cb;
>  	}
> =20
>  	drm_dbg_dp(msm_dp_display->drm_dev, "type=3D%d Done\n", msm_dp_display-=
>connector_type);
> =20
>  	return 0;
> +
> +disable_cb:
> +	if (cb && cb->post_disable)
> +		cb->post_disable(cb->data);

[Severity: Low]
Should cb->post_disable() run after msm_dp_display_disable() rather than
before it?  Running it here contradicts both the post_disable name and the
normal MST teardown order in msm_dp_mst_stream_post_disable(), which disabl=
es
the source stream before disabling downstream branch decompression.  This
path is currently unreachable because msm_dp_display_post_enable() always
returns 0.

> +disable:
> +	msm_dp_display_disable(dp, msm_dp_panel);

[Severity: Medium]
When cb->pre_post_enable() fails on an MST stream, does jumping to
msm_dp_display_disable() leave the DP controller's MST timeslots out of sync
with the hub?

msm_dp_display_disable() clears BIT(panel->stream_id) from
active_stream_mask and turns off DSC and pixel_clk[stream_id], without
calling msm_dp_ctrl_push_vcpf(), reprogramming MST timeslots, sending ACT,
or reverting drm_dp_add_payload_part1().  If another MST stream is active,
msm_dp_display_unprepare() returns early because active_stream_mask is still
non-zero.

When the failed CRTC is later disabled, msm_dp_display_disable_helper() also
returns early because the stream's active_stream_mask bit is already clear.
That skips the VCPF push, timeslot update, and ACT, causing
drm_dp_check_act_status() to time out for 3 seconds and leaving controller
and hub timeslots desynchronized until full link teardown.

> +fail:
> +	drm_connector_set_link_status_property(connector, DRM_MODE_LINK_STATUS_=
BAD);
> +	msm_dp_display_unprepare(msm_dp_display);
> +	return rc;
> +}

[Severity: High]
Can drm_connector_set_link_status_property() deadlock here on
dev->mode_config.connection_mutex?

drm_connector_set_link_status_property() unconditionally locks
dev->mode_config.connection_mutex with a NULL acquire context.  On blocking
atomic commits (such as drm_mode_atomic_ioctl() without
DRM_MODE_ATOMIC_NONBLOCK), drm_atomic_helper_commit() invokes
msm_atomic_commit_tail() synchronously while connection_mutex is already
held, so any failure in msm_dp_display_enable(), cb->pre_post_enable(), or
msm_dp_display_post_enable() immediately self-deadlocks.

In addition, nonblocking MST commits run on system_dfl_wq without
connection_mutex and take mst->mst_lock in msm_dp_mst_stream_enable() before
calling into drm_connector_set_link_status_property(), inverting the lock
order with blocking commits:

CPU0                              CPU1
----                              ----
lock(&dev->mode_config.connection_mutex)
                                  lock(&mst->mst_lock)
lock(&mst->mst_lock)
                                  lock(&dev->mode_config.connection_mutex)

 *** DEADLOCK ***

CPU0: drm_mode_atomic_ioctl() -> ... -> msm_dp_mst_stream_enable()
CPU1: commit_tail() -> msm_dp_mst_stream_enable() ->
      msm_dp_display_enable_helper_cb() ->
      drm_connector_set_link_status_property()

[ ... ]

> diff --git a/drivers/gpu/drm/msm/dp/dp_mst_drm.c b/drivers/gpu/drm/msm/dp=
/dp_mst_drm.c
> index 4cbf569d354b0..e054a00de5a4b 100644
> --- a/drivers/gpu/drm/msm/dp/dp_mst_drm.c
> +++ b/drivers/gpu/drm/msm/dp/dp_mst_drm.c
> @@ -681,6 +681,62 @@ static int msm_dp_mst_set_decompression(struct msm_d=
p_mst *mst,
>  	return ret;
>  }
> =20
> +static void msm_dp_mst_clear_dsc_state_locked(struct msm_dp_mst *mst)
> +{
> +	int i;
> +
> +	for (i =3D 0; i < mst->max_streams; i++) {
> +		struct msm_dp_mst_encoder *enc =3D &mst->mst_encoders[i];
> +		int ret =3D 0;
> +
> +		if (enc->dsc_aux)
> +			ret =3D msm_dp_mst_dsc_update(enc->dsc_aux,
> +						    DP_DECOMPRESSION_EN, false);
> +		if (enc->passthrough_aux) {
> +			int passthrough_ret;
> +
> +			passthrough_ret =3D
> +				msm_dp_mst_passthrough_update(enc->passthrough_aux, false);
> +			if (!ret)
> +				ret =3D passthrough_ret;
> +		}
> +		if (ret)
> +			drm_warn(mst->msm_dp->drm_dev,
> +				 "failed to clear MST DSC stream %d: %d\n",
> +				 enc->stream_id, ret);
> +
> +		enc->dsc_enabled =3D false;
> +		enc->dsc_aux =3D NULL;
> +		enc->passthrough_aux =3D NULL;
> +	}
> +}

[Severity: High]
Can msm_dp_mst_clear_dsc_state_locked() use-after-free enc->dsc_aux and
enc->passthrough_aux?

msm_dp_mst_stream_enable() caches raw pointers to struct drm_dp_aux embedded
inside heap-allocated struct drm_dp_mst_port objects in mst_enc->dsc_aux and
mst_enc->passthrough_aux, even when DSC is disabled, and
msm_dp_mst_stream_post_disable() drops the connector reference without
clearing them.  After a port is hot-unplugged and freed via
dp_mst_connector_destroy() -> drm_dp_mst_put_port_malloc(), those pointers
dangle.  If a later stream fails msm_dp_display_enable_helper_cb() with
!dp_display->active_stream_mask, this loop passes the freed AUX pointers to
drm_dp_dpcd_access(), locking aux->hw_mutex and calling aux->transfer() on
freed memory.

Even when all ports remain live, skipping an enc->dsc_enabled check issues
DPCD writes to non-DSC or already-disabled streams after
msm_dp_display_unprepare() has already torn down the link and dropped runti=
me
PM.

> +
> +static void msm_dp_mst_clear_dsc_state(struct msm_dp_mst *mst)
> +{
> +	guard(mutex)(&mst->mst_lock);
> +
> +	msm_dp_mst_clear_dsc_state_locked(mst);
> +}

[Severity: Low]
msm_dp_mst_clear_dsc_state() has no callers in this commit, which triggers
-Wunused-function and breaks CONFIG_WERROR=3Dy builds.  Its first caller is
added later in commit "drm/msm/dp: clear MST DSC state before AUX teardown",
so introducing this wrapper there keeps each patch building cleanly.

[ ... ]

> @@ -738,15 +804,15 @@ int msm_dp_mst_stream_enable(struct drm_encoder *en=
coder,
>  		    panel->stream_id, payload->vc_start_slot,
>  		    payload->time_slots, payload->pbn);
> =20
> -	if (panel->msm_dp_mode.dsc_enabled) {
> -		rc =3D msm_dp_mst_set_decompression(mst, mst_enc, true);
> -		if (rc)
> -			goto fail;
> -	}
> +	if (panel->msm_dp_mode.dsc_enabled)
> +		cb =3D &enable_cb;
> =20
> -	rc =3D msm_dp_display_enable_helper(dp_display, panel, slots);
> -	if (rc)
> +	rc =3D msm_dp_display_enable_helper_cb(dp_display, panel, slots, cb);

[Severity: Medium]
Is there a data race on mst_conn->dsc_aux and port->passthrough_aux between
msm_dp_mst_stream_enable() and msm_dp_mst_read_dsc_caps()?

CPU0 (commit_work)                CPU1 (connector probe)
------------------                ----------------------
                                  drm_helper_probe_single_connector_modes()
                                    msm_dp_mst_read_dsc_caps()
                                      mst_conn->dsc_aux =3D NULL
                                      port->passthrough_aux =3D NULL
                                      drm_dp_mst_dsc_aux_for_port() (sleeps)
msm_dp_mst_stream_enable()
  lock(&mst->mst_lock)
  mst_enc->dsc_aux =3D mst_conn->dsc_aux        <-- reads NULL
  mst_enc->passthrough_aux =3D port->passthrough_aux
  msm_dp_display_enable_helper_cb()
    msm_dp_mst_set_decompression()            <-- -EOPNOTSUPP

Connector probing calls msm_dp_mst_read_dsc_caps() under mode_config.mutex
and connection_mutex without mst->mst_lock, while a nonblocking commit runs
msm_dp_mst_stream_enable() on system_dfl_wq under mst->mst_lock without
modeset locks.  Because msm_dp_mst_read_dsc_caps() clears both pointers and
sleeps across AUX reads before repopulating them, msm_dp_mst_stream_enable()
can observe NULL (failing cb->pre_post_enable() with -EOPNOTSUPP) or a torn
pair that enables endpoint decompression without upstream passthrough.

[ ... ]

> @@ -755,9 +821,6 @@ int msm_dp_mst_stream_enable(struct drm_encoder *enco=
der,
>  	return 0;
> =20
>  fail:
> -	msm_dp_mst_set_decompression(mst, mst_enc, false);
> -	drm_connector_set_link_status_property(connector, DRM_MODE_LINK_STATUS_=
BAD);
> -	msm_dp_display_unprepare(dp_display);
>  	drm_err(dp_display->drm_dev, "MST stream %u enable failed: %d\n",
>  		panel->stream_id, rc);

[Severity: Medium]
Does removing msm_dp_display_unprepare() from fail: leak the prepared link
and runtime PM reference when drm_dp_add_payload_part1() fails?

On first-stream bringup, msm_dp_display_prepare_link() acquires runtime PM,
powers the PHY and mainlink, and sets link_ready =3D true.  If
drm_dp_add_payload_part1() then fails and jumps to fail: before
msm_dp_display_enable_helper_cb() runs, msm_dp_display_unprepare() is never
called, leaking the runtime PM reference and leaving link_ready set so a
later msm_dp_pm_suspend() hits drm_WARN_ON() and skips
msm_dp_display_host_phy_exit().

Those pre-helper failure paths, as well as the early !link_ready return in
msm_dp_display_enable_helper_cb(), also no longer set the connector link
status to DRM_MODE_LINK_STATUS_BAD.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-dp-dsc-v2-=
mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com?part=3D14
