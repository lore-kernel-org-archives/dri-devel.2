Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 190ED606A334
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 11:52:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CtbpIILe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6FDE510E105;
	Tue,  8 Dec 2026 11:52:00 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 69C1D10E105
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 11:51:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5336840AAD;
 Tue,  8 Dec 2026 11:51:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 205BC1F00A04;
 Tue,  8 Dec 2026 11:51:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796730714;
 bh=FyASdU07lYH9LlS+Xo5jT1L/cbN+q1rxrRsITCc96qw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=CtbpIILeDCtOo5nm96ZxTTMCuanYhrFX/3jVPmNQIvWjBSjfiwiq4iYfB5yITohC4
 r5PNT3pb+WE+1vBos3WAHkgbpya/vIFH3iuJLXKaRx41L757730cZXhNORZtZY5SBf
 f6oeA26R8boTNzGAeu5BSrNsJbXch1tIw6oHlgsYhd1BLdERgRYDQp3GJ+wO4CKefk
 RnppEFuBM6cM9DWleOdKxR16/pZfu05AbFSpnDfUdDFmgwJwGOnTF2FW8zFfW6ljUs
 mZOJSQfjfQ3wSVcJV8xbIIfoEhc5f5GApjs6GsGcAuoUFk94RXjF2Vw9Ay/pEpI9HF
 5v+eo4Pd1rICQ==
Message-ID: <sashiko-outbox-256348@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 21/31] drm/msm/dp: add HPD callback for dp MST
To: "Yongxing Mou" <yongxing.mou@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261208-msm-dp-mst-v10-21-22c4606f51ac@oss.qualcomm.com>
References: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
 <20261208-msm-dp-mst-v10-21-22c4606f51ac@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 11:51:53 +0000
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

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] drm/msm/dp: UAF/NULL deref in msm_dp_mst_display_hpd_irq() on
  OOB HPD
- [Medium] drm/msm/dp: MST IRQ_HPD stalls IRQ thread on
  mode_config.mutex during probe
- [Medium] drm/msm/dp: msm_dp_irq_hpd_handle() ignores MST link status
  and retraining
- [Medium] drm/msm/dp: IRQ_HPD suppresses hotplug uevent on SST EDID
  updates
- [Medium] drm/msm/dp: msm_dp_mst_mgr_destroy() frees mst during active
  poll_hpd_irq()
- [Low] drm/msm/dp: dead store to rc in msm_dp_mst_display_hpd_irq()
--

commit 2854506c521fde4dbadaa3ea987547a98848a929
Author: Abhinav Kumar <quic_abhinavk@quicinc.com>

drm/msm/dp: add HPD callback for dp MST

This commit adds msm_dp_mst_display_hpd_irq() and the .poll_hpd_irq MST
topology callback, routes MST IRQ_HPD handling to it from
msm_dp_irq_hpd_handle(), switches native DP IRQ_HPD notifications to
DRM_CONNECTOR_DP_IRQ_HPD, and synchronizes dp->irq before tearing down the
MST topology manager.

> diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp=
/dp_display.c
> index 6ad5c398331d3..bed5005e0ff72 100644
> --- a/drivers/gpu/drm/msm/dp/dp_display.c
> +++ b/drivers/gpu/drm/msm/dp/dp_display.c
> @@ -529,6 +529,11 @@ static int msm_dp_irq_hpd_handle(struct msm_dp_displ=
ay_private *dp)
>  			dp->msm_dp_display.connector_type,
>  			dp->link->sink_count);
> =20
> +	if (dp->msm_dp_display.mst_active) {
> +		msm_dp_mst_display_hpd_irq(&dp->msm_dp_display);
> +		return 0;
> +	}
> +
>  	/* check for any test request issued by sink */
>  	rc =3D msm_dp_link_process_request(dp->link);
>  	if (!rc) {

[Severity: Medium]
Does returning early here leave MST links without link-status checks and
retraining?

In SST mode, msm_dp_irq_hpd_handle() calls msm_dp_link_process_request() and
msm_dp_display_handle_irq_hpd() to trigger link maintenance when
DP_LINK_STATUS_UPDATED is set.  In MST mode, this early return bypasses that
path, and msm_dp_mst_display_hpd_irq() reads four ESI bytes (including
DP_LINK_SERVICE_IRQ_VECTOR_ESI0 in esi[3]) but only handles and acknowledges
ack[1].

If the MST mainlink loses clock recovery, equalization, or symbol lock and
asserts IRQ_HPD, the driver ignores and never acknowledges the link service
IRQ, leaving active MST displays blank until a full modeset or replug.

> @@ -1079,10 +1084,10 @@ static irqreturn_t msm_dp_display_irq_thread(int =
irq, void *dev_id)
>  		drm_bridge_hpd_notify(dp->msm_dp_display.bridge,
>  				      connector_status_connected);
> =20
> -	/* Send HPD as connected and distinguish it in the notifier */
>  	if (hpd_isr_status & DP_DP_IRQ_HPD_INT_MASK)
> -		drm_bridge_hpd_notify(dp->msm_dp_display.bridge,
> -				      connector_status_connected);
> +		drm_bridge_hpd_notify_extra(dp->msm_dp_display.bridge,
> +					    connector_status_connected,
> +					    DRM_CONNECTOR_DP_IRQ_HPD);
> =20
>  	ret =3D IRQ_HANDLED;
> =20

[Severity: Medium]
Can routing MST short-pulse IRQ_HPD through drm_bridge_hpd_notify_extra()
stall the DP IRQ thread on dev->mode_config.mutex during MST connector
probes?

drm_bridge_connector_handle_hpd() unconditionally acquires
dev->mode_config.mutex after calling msm_dp_bridge_hpd_notify().  Meanwhile,
drm_helper_probe_single_connector_modes() holds dev->mode_config.mutex acro=
ss
drm_dp_mst_detect_port() and drm_dp_mst_edid_read() while issuing multiple
sequential MST sideband transactions:

CPU0 (connector probe)            CPU1 (msm_dp_display_irq_thread)
drm_helper_probe_single_connector_modes()
  mutex_lock(&dev->mode_config.mutex)
  drm_dp_mst_edid_read()
    drm_dp_mst_wait_tx_reply()
      wait_event_timeout(...)
                                  drm_bridge_hpd_notify_extra(...)
                                    drm_bridge_connector_handle_hpd()
                                      msm_dp_mst_display_hpd_irq()
                                      mutex_lock(&dev->mode_config.mutex)
                                        <-- blocks until probe finishes

Because msm_dp_display_irq_thread() is the sole threaded handler for dp->ir=
q,
every subsequent sideband reply during the probe misses interrupt delivery
and stalls for 50 ms until drm_dp_mst_wait_tx_reply() falls back to
msm_dp_mst_poll_hpd_irq().  Native DP plug and unplug IRQs are also blocked
until the probe completes.

[Severity: Medium]
Does switching native DP IRQ_HPD to DRM_CONNECTOR_DP_IRQ_HPD regress hotplug
notifications for SST EDID updates?

With commit "drm/bridge_connector: suppress hotplug for IRQ_HPD without
status changes", DRM_CONNECTOR_DP_IRQ_HPD sets level_hpd =3D false in
drm_bridge_connector_handle_hpd(), so drm_kms_helper_connector_hotplug_even=
t()
is only emitted when connector->status changes.

In SST mode, an IRQ_HPD with DS_PORT_STATUS_CHANGED runs
msm_dp_display_process_hpd_high(), which updates the EDID and increments
connector->epoch_counter while connector->status stays
connector_status_connected (for example, behind an SST DP KVM switch or a
DP-to-HDMI branch updating its EDID).  Because
drm_bridge_connector_handle_hpd() does not check connector->epoch_counter,
the hotplug uevent is suppressed and userspace keeps stale modes until a
manual reprobe or replug.

> @@ -1318,9 +1323,15 @@ int msm_dp_mst_register(struct msm_dp *msm_dp_disp=
lay, unsigned int max_streams)
> =20
>  void msm_dp_mst_unregister(struct msm_dp *msm_dp_display)
>  {
> +	struct msm_dp_display_private *dp;
> +
>  	if (!msm_dp_display->msm_dp_mst)
>  		return;
> =20
> +	dp =3D container_of(msm_dp_display, struct msm_dp_display_private, msm_=
dp_display);
> +
> +	/* HPD is disabled by drm_kms_helper_poll_fini() before KMS teardown. */
> +	synchronize_irq(dp->irq);
>  	msm_dp_mst_mgr_destroy(msm_dp_display);
>  }

[Severity: Medium]
Can msm_dp_mst_unregister() race with an out-of-band Type-C IRQ_HPD and cau=
se
a use-after-free or NULL pointer dereference in msm_dp_mst_display_hpd_irq(=
)?

drm_connector_dp_oob_status() invokes
drm_bridge_connector_oob_hotplug_event() directly, bypassing
drm_kms_helper_poll_fini() and synchronize_irq(dp->irq).  Because
msm_dp_mst_unregister() frees mst and clears dp_display->msm_dp_mst without
acquiring dp->plugged_lock or clearing mst_active, an in-flight OOB IRQ_HPD
can still enter msm_dp_mst_display_hpd_irq():

CPU0 (teardown)                   CPU1 (Type-C OOB HPD)
                                  drm_connector_dp_oob_status()
                                    drm_bridge_connector_oob_hotplug_event()
                                      ... -> msm_dp_irq_hpd_handle()
msm_dp_mst_unregister()
  synchronize_irq(dp->irq)
  msm_dp_mst_mgr_destroy()
    mutex_destroy(&mst->hpd_irq_lock)
    dp_display->msm_dp_mst =3D NULL
    kfree(mst)
                                        if (mst_active)
                                          msm_dp_mst_display_hpd_irq()
                                            guard(mutex)(&mst->hpd_irq_lock)
                                              <-- NULL deref / UAF

Clearing mst_active under dp->plugged_lock before calling
msm_dp_mst_mgr_destroy() and checking for a NULL mst in
msm_dp_mst_display_hpd_irq() would serialize teardown against OOB HPD
callers.

[ ... ]

> diff --git a/drivers/gpu/drm/msm/dp/dp_mst_drm.c b/drivers/gpu/drm/msm/dp=
/dp_mst_drm.c
> index 94ab0ce4a16bb..7e96339f95879 100644
> --- a/drivers/gpu/drm/msm/dp/dp_mst_drm.c
> +++ b/drivers/gpu/drm/msm/dp/dp_mst_drm.c

[ ... ]

> @@ -378,6 +382,42 @@ int msm_dp_mst_attach_encoder(struct msm_dp *dp_disp=
lay, unsigned int stream_id,
>  	return 0;
>  }
> =20
> +void msm_dp_mst_display_hpd_irq(struct msm_dp *dp_display)
> +{

[ ... ]

> +		rc =3D drm_dp_mst_hpd_irq_handle_event(&mst->mst_mgr, esi, ack, &handl=
ed);
> +		if (esi[1] & DP_CP_IRQ)
> +			ack[1] |=3D DP_CP_IRQ;
> +		if (!ack[1])
> +			break;
> +
> +		rc =3D drm_dp_dpcd_write_byte(mst->dp_aux, esi_res, ack[1]);

[Severity: Low]
Is the rc assignment from drm_dp_mst_hpd_irq_handle_event() dead?  rc is
never checked before either breaking out of the loop or being overwritten by
drm_dp_dpcd_write_byte().  Either drop the unused assignment to match other
DRM drivers, or log negative rc before proceeding to acknowledge ack[1].

[ ... ]

> @@ -570,6 +619,7 @@ void msm_dp_mst_mgr_destroy(struct msm_dp *dp_display)
>  		return;
> =20
>  	drm_dp_mst_topology_mgr_destroy(&mst->mst_mgr);
> +	mutex_destroy(&mst->hpd_irq_lock);
>  	mutex_destroy(&mst->mst_lock);
>  	dp_display->msm_dp_mst =3D NULL;
>  	kfree(mst);

[Severity: Medium]
Can msm_dp_mst_mgr_destroy() free mst while an MST connector probe is still
polling msm_dp_mst_poll_hpd_irq()?

During driver unbind, msm_drm_uninit() calls drm_dev_unregister() rather th=
an
drm_dev_unplug(), so a DRM master with an open fd can still probe an MST
connector via DRM_IOCTL_MODE_GETCONNECTOR while dpu_kms_destroy() runs
msm_dp_mst_unregister().

Because drm_dp_mst_i2c_xfer() holds mstb->topology_kref,
drm_dp_mst_topology_mgr_set_mst(mgr, false) drops the refcount to 1 instead
of 0 and returns without waking mgr->tx_waitq:

CPU0 (driver unbind)              CPU1 (DRM_IOCTL_MODE_GETCONNECTOR)
                                  drm_dp_mst_edid_read()
                                    drm_dp_mst_i2c_xfer()  /* holds mstb */
                                      drm_dp_mst_wait_tx_reply()
                                        wait_event_timeout(mgr->tx_waitq, .=
..)
msm_dp_mst_unregister()
  synchronize_irq(dp->irq)
  msm_dp_mst_mgr_destroy()
    drm_dp_mst_topology_mgr_destroy()
    dp_display->msm_dp_mst =3D NULL
    kfree(mst)
                                        /* 50 ms timeout */
                                        msm_dp_mst_poll_hpd_irq(mgr)  <-- U=
AF
                                          msm_dp_mst_display_hpd_irq(...)
                                            guard(mutex)(&mst->hpd_irq_lock)
                                              <-- NULL deref

Within 50 ms, drm_dp_mst_wait_tx_reply() wakes on the freed mgr, calls
msm_dp_mst_poll_hpd_irq() (use-after-free on mst), and enters
msm_dp_mst_display_hpd_irq() where dp_display->msm_dp_mst is now NULL.
Moving msm_dp_mst_mgr_destroy() to DRM-managed cleanup so it runs after open
fds close would keep mst alive until all MST connectors and sideband
transactions finish.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-msm-dp-mst=
-v10-0-22c4606f51ac@oss.qualcomm.com?part=3D21
