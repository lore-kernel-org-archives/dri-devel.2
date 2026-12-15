Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EBA8606A327
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 07:29:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gKf0RXV6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D398110E818;
	Tue, 15 Dec 2026 07:29:09 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 68FD610E818
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 07:29:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2367244DC3;
 Tue, 15 Dec 2026 07:29:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1C5C1F00936;
 Tue, 15 Dec 2026 07:29:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797319743;
 bh=y6hXC6/1EaEpSuGR2oCIgl5tdROtofftZjpVsfv3Xkk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=gKf0RXV6I66MHraP/HbbGEMJitzzE/jprI7Zqn4FlBHKDXwaFx9aqrTTI2f/ijWCd
 ikMDmlMzQwoWjFaXklfOzE2sdJ6MKtEM+mIPkgtI955Hd5N5TPjOUvrGj/APVw/QFX
 fvv8UqDgf+Vy0ArtvBZnrqDZEXKQ4FKJQ5X+rPtdqU8PUjU7WK4FkY931JJlZ9dTWt
 scNjItIb5JnLcB6KDErQdJ/nazAV2nBseyMnF1Bij5hx9jHeJg5INUfHd8CnJmNzxs
 bnS6XBkdk3v2kktMQEGm+H9uxhmWmUMJPBa4v4GEYteK9QCVAkrWyCKBT2SuVMR2JB
 fQMFxrFf6nySA==
Message-ID: <sashiko-outbox-270127@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/msm/dp: Skip external DP detection when PHY is off
To: "naidu nama" <naidu.nama@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, dri-devel@lists.freedesktop.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261215071759.2700657-1-naidu.nama@oss.qualcomm.com>
References: <20261215071759.2700657-1-naidu.nama@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 07:29:02 +0000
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/msm/dp: skipping msm_dp_bridge_detect() breaks external DP
  detection
- [High] drm/msm/dp: msm_dp_irq_hpd_handle() drops valid sink and dongle
  IRQ_HPD
- [Medium] drm/msm/dp: commit message omits IRQ_HPD skip and contradicts
  detect()
- [Medium] drm/msm/dp: TOCTOU race on phy_initialized in IRQ_HPD and
  bridge detect
- [Low] drm/msm/dp: missing Fixes trailers for HPD and detect
  regressions
--

commit c9c225b7cc4f64a1abd5fd7bb3f514c2cdcf7e6c
Author: naidu nama <naidu.nama@oss.qualcomm.com>

> drm/msm/dp: Skip external DP detection when PHY is off
>
> A connected external DP sink can assert IRQ_HPD while the host DP PHY is
> powered down, including during a resolution switch, suspend/resume, or
> Type-C alt-mode transition. DRM may invoke the bridge detect callback
> while the link is being reconfigured.
>
> The normal detect path runtime-resumes the DP controller and probes the
> sink over AUX. If the DP PHY and its AUX path are not initialized, the
> controller may wait for an AUX completion that never arrives. Each
> transaction is retried, potentially taking around 16 seconds to time
> out. Because HPD processing performs this AUX work synchronously, the
> timeout holds up display recovery and can delay the eDP panel from
> lighting up.
>
> For external DP, check the PHY state before entering the runtime-PM and
> AUX probe path. When the PHY is off, return the cached plugged status
> instead. This avoids AUX access before the PHY is ready; normal link
> preparation can initialize the PHY before communicating with the sink.
>
> Signed-off-by: naidu nama <naidu.nama@oss.qualcomm.com>

[Severity: Medium]
Does the commit message match what this patch actually does?

It omits the new early return in msm_dp_irq_hpd_handle(), which drops
IRQ_HPD whenever phy_initialized is false (including for eDP).  It also
says msm_dp_bridge_detect() probes AUX while the PHY is uninitialized,
but msm_dp_bridge_detect() already calls msm_dp_display_host_phy_init()
before enabling AUX transfers; msm_dp_irq_hpd_handle() is the path that
uses AUX without initializing the PHY.

Finally, drm_bridge_connector_detect_ctx() immediately calls
msm_dp_bridge_hpd_notify(), which unconditionally calls
pm_runtime_resume_and_get(), so returning early in detect does not avoid
runtime-resuming the controller.

[Severity: Low]
This looks like a bug fix for AUX timeouts in IRQ_HPD and bridge
detection.  Should it include the applicable Fixes trailers?

  Fixes: 5043357e75ba ("drm/msm/dp: rework HPD handling")
  Fixes: 3ea2d1c3d154 ("drm/msm/dp: turn link_ready into plugged")

> diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp=
/dp_display.c
> index 3493cffb989a3..dfcab26d06f28 100644
> --- a/drivers/gpu/drm/msm/dp/dp_display.c
> +++ b/drivers/gpu/drm/msm/dp/dp_display.c
> @@ -531,6 +531,14 @@ static int msm_dp_irq_hpd_handle(struct msm_dp_displ=
ay_private *dp)
>  			dp->msm_dp_display.connector_type,
>  			dp->link->sink_count);
> =20
> +	/* IRQ_HPD handling accesses the sink over AUX; require an active PHY. =
*/
> +	if (!dp->phy_initialized) {
> +		drm_dbg_dp(dp->drm_dev,
> +			"skip IRQ_HPD: plugged=3D%d phy_initialized=3D%d\n",
> +			dp->plugged, dp->phy_initialized);
> +		return 0;
> +	}
> +
>  	/* check for any test request issued by sink */
>  	rc =3D msm_dp_link_process_request(dp->link);
>  	if (!rc) {

[Severity: High]
Does returning early here permanently drop valid IRQ_HPD events from
sinks and DP dongles?

msm_dp_aux_get_hpd_intr_status() already acknowledges the interrupt in
REG_DP_DP_HPD_INT_ACK in hardirq context before msm_dp_irq_hpd_handle()
runs, so returning 0 discards the event with no retry.

After a display is disabled while plugged, msm_dp_display_unprepare()
calls msm_dp_display_host_phy_exit(), leaving dp->phy_initialized false
while HPD IRQs stay enabled; any downstream DS_PORT_STATUS_CHANGED from
a branch device or hub is then dropped, leaving sink_count and EDID
stale until a full upstream replug.

Worse, when a downstream monitor is unplugged from a DP dongle
(sink_count =3D=3D 0), msm_dp_hpd_unplug_handle() clears dp->phy_initialized
and msm_dp_display_unprepare() later calls msm_dp_ctrl_reinit_phy(),
which runs phy_exit() and phy_init() without setting dp->phy_initialized
back to true.  Reconnecting a monitor to the dongle then drops its
IRQ_HPD until the dongle itself is physically removed.

> @@ -980,6 +988,16 @@ enum drm_connector_status msm_dp_bridge_detect(struc=
t drm_bridge *bridge,
>  	priv =3D container_of(dp, struct msm_dp_display_private, msm_dp_display=
);
> =20
>  	guard(mutex)(&priv->plugged_lock);
> +
> +	if (!dp->is_edp && !priv->phy_initialized) {
> +		status =3D priv->plugged ? connector_status_connected :
> +					connector_status_disconnected;
> +		drm_dbg_dp(dp->drm_dev,
> +			"detect skipped: external DP PHY is off, plugged=3D%d\n",
> +			priv->plugged);
> +		return status;
> +	}
> +
>  	ret =3D pm_runtime_resume_and_get(&dp->pdev->dev);
>  	if (ret) {
>  		DRM_ERROR("failed to pm_runtime_resume\n");

[Severity: High]
Does skipping AUX probing when phy_initialized is false break external
DP detection across boot, suspend/resume, DPMS-off, and branch devices?

msm_dp_bridge_detect() is only installed on external DP bridges
(msm_dp_bridge_ops), so !dp->is_edp is always true here.  When a sink is
already attached at boot or plugged in while suspended (with dp->irq
disabled), both priv->plugged and priv->phy_initialized are false; this
returns connector_status_disconnected to drm_bridge_connector_detect_ctx()
and drm_bridge_connector_hpd_notify(), so msm_dp_hpd_plug_handle() never
runs and the display stays undetected.

Conversely, disabling an active output calls msm_dp_display_host_phy_exit()
and clears phy_initialized while leaving priv->plugged true.  Subsequent
detect() calls then blindly return connector_status_connected without
probing AUX or DP_SINK_COUNT, missing cables unplugged while off and
reporting connected for dongles with sink_count =3D=3D 0.

Because !priv->phy_initialized now returns early, the
msm_dp_display_host_phy_init() call below always returns false and its
phy_deinit teardown path becomes unreachable dead code.

[Severity: Medium]
Can the new phy_initialized checks in msm_dp_irq_hpd_handle() and
msm_dp_bridge_detect() race with PHY teardown in atomic modesets?

Both checks hold plugged_lock, but msm_dp_display_unprepare() and
msm_dp_display_prepare_link() run from msm_atomic_commit_tail() without
taking plugged_lock.  In addition, msm_dp_display_host_phy_exit() runs
msm_dp_ctrl_phy_exit() (including the 1 ms reset sleep and phy_exit())
before clearing dp->phy_initialized:

CPU0                                CPU1
msm_dp_bridge_detect()              msm_atomic_commit_tail()
  lock(&priv->plugged_lock)           ...
  if (!priv->phy_initialized)         msm_dp_display_unprepare()
    /* true, passes guard */            msm_dp_display_host_phy_exit()
                                          msm_dp_ctrl_phy_exit()
                                            /* 1 ms reset + phy_exit() */
  drm_dp_read_dpcd_caps()  <-- AUX on powered-off PHY
    /* fails, priv->plugged =3D false */
                                          dp->phy_initialized =3D false

This allows AUX transfers to run against a resetting or powered-off PHY
and hit AUX timeouts anyway.  In msm_dp_bridge_detect(), the failed DPCD
read also clears priv->plugged, which makes a later
msm_dp_hpd_unplug_handle() return early and leak the runtime PM
reference from msm_dp_hpd_plug_handle().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215071759.2700=
657-1-naidu.nama@oss.qualcomm.com?part=3D1
