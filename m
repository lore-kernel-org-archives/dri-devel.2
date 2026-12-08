Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 821B1606A68B
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 11:57:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OhS2SJrx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DFB5510F9F4;
	Tue,  8 Dec 2026 11:57:26 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9211C10FA07
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 11:57:20 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 62253439D6;
 Tue,  8 Dec 2026 11:57:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31ED31F00A06;
 Tue,  8 Dec 2026 11:57:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796731040;
 bh=aaUwWfHqa5w5ZQ9EbZZ3WZpdae93WO66qtTYj9yMS1I=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=OhS2SJrxd4vuXdiG0Oiv1bVQFYx7enIoluKhMMy8Yx+IcqQVSjhezRd82chUxvrBB
 khkqw8TdvgVKwG3P/m2SY0Vg0bVh7bWuSzetWbcSuoT798xcM+7Dv+bZ17R0H5B6up
 aVJF/bzgXzJ8Jo8qsb6/+JzfUiMnjrA4q/4BEJN8R0eMhsNEiKqGAVr7c9CDWCNKI2
 k8WweNwKkkcN/xmlkfbYTR2wyby2efyrdBja7XElbkugbi6bG5ch5/C5VRjrjvvVAL
 8wH3MX6tR7gVL3WTsuXNV/nQL2RkBI+crXQrv/QOWRlOtDps3wiqmhjqkSwGHlBrme
 vaBEoWaf9bRdQ==
Message-ID: <sashiko-outbox-256370@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 30/31] drm/msm/dp: suspend and resume the MST
 topology across system sleep
To: "Yongxing Mou" <yongxing.mou@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261208-msm-dp-mst-v10-30-22c4606f51ac@oss.qualcomm.com>
References: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
 <20261208-msm-dp-mst-v10-30-22c4606f51ac@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 11:57:16 +0000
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
- [High] drm/msm/dp: stale mst_active causes NULL deref on suspend after
  unbind
- [High] drm/msm/dp: msm_dp_pm_resume() does not reprobe link after MST
  resume failure
- [Medium] drm/msm/dp: msm_dp_pm_resume() stalls MST resume while HPD
  IRQs are disabled
- [Medium] drm/msm/dp: race with OOB HPD across plugged_lock drop in PM
  sleep
- [Medium] drm/msm/dp: lockless dp->plugged check in
  msm_dp_display_prepare_link()
- [Low] drm/msm/dp: unused msm_dp_pm_suspend()/msm_dp_pm_resume() if
  !CONFIG_PM_SLEEP
--

commit f06f32a087a0ef2f7b883a77aed6e0bbde6cccca
Author: Joonhoe Kim <26rote@gmail.com>

drm/msm/dp: suspend and resume the MST topology across system sleep

This commit adds system sleep PM callbacks to suspend and resume the DP MST
topology manager and manage the DP PHY across sleep, handling topology resu=
me
failures as an unplug with a hotplug event. It also checks whether the link
is still plugged in msm_dp_display_prepare_link().

> diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp=
/dp_display.c
> index 1e34345d124a7..0993423e2c747 100644
> --- a/drivers/gpu/drm/msm/dp/dp_display.c
> +++ b/drivers/gpu/drm/msm/dp/dp_display.c
> @@ -732,6 +732,9 @@ int msm_dp_display_prepare_link(struct msm_dp *msm_dp=
_display)
>  	if (msm_dp_display->is_edp)
>  		msm_dp_hpd_plug_handle(dp);
> =20
> +	if (!msm_dp_display_is_plugged(msm_dp_display))
> +		return -ENOTCONN;
> +
>  	/* Serialized by modeset lock or mst_lock. */
>  	if (msm_dp_display->link_ready)
>  		return 0;

[Severity: Medium]
Can this lockless msm_dp_display_is_plugged() check race with a concurrent
hot-unplug in msm_dp_hpd_unplug_handle()?

msm_dp_hpd_unplug_handle() disables AUX transfers and exits the PHY under
dp->plugged_lock before clearing dp->plugged at the end of the function:

CPU0 (atomic commit)              CPU1 (HPD unplug)
msm_dp_display_prepare_link()     msm_dp_hpd_unplug_handle()
                                    lock(&dp->plugged_lock)
                                    msm_dp_aux_enable_xfers(..., false)
                                    msm_dp_display_host_phy_exit(dp)
  msm_dp_display_is_plugged()
    /* still true */
  msm_dp_display_host_phy_init()
  msm_dp_ctrl_on_link() -> fail
  pm_runtime_put_sync()  <-- PHY still initialized
                                    dp->plugged =3D false
                                    unlock(&dp->plugged_lock)

When msm_dp_ctrl_on_link() fails because AUX transfers were disabled, the
error path drops runtime PM while leaving the PHY initialized (or, if unplug
exits the PHY after prepare_link() skips init, msm_dp_ctrl_on_link() powers
on an exited PHY).  In addition, msm_dp_display_is_plugged() reads
dp->plugged with READ_ONCE() while all writers use plain stores under
dp->plugged_lock, creating a data race on external DP enable paths.

[ ... ]

> @@ -1510,10 +1513,62 @@ static int msm_dp_pm_runtime_resume(struct device=
 *dev)
>  	return 0;
>  }
> =20
> +static int msm_dp_pm_suspend(struct device *dev)
> +{
> +	struct msm_dp_display_private *dp =3D dev_get_dp_display_private(dev);
> +	struct msm_dp *msm_dp_display =3D &dp->msm_dp_display;
> +	bool mst_active;
> +
> +	scoped_guard(mutex, &dp->plugged_lock)
> +		mst_active =3D msm_dp_display->mst_active;
> +
> +	if (mst_active) {
> +		msm_dp_mst_suspend(msm_dp_display);

[Severity: High]
Can msm_dp_pm_suspend() dereference a NULL dp_display->msm_dp_mst if the DRM
component is unbound while an MST sink is connected?

When msm_dpu or a sibling component is unbound, dpu_kms_destroy() ->
msm_dp_mst_unregister() -> msm_dp_mst_mgr_destroy() destroys and frees
msm_dp_mst and sets dp_display->msm_dp_mst =3D NULL without clearing
mst_active, and msm_dp_display_unbind() clears dp->drm_dev =3D NULL while t=
he
msm-dp-display platform device remains bound with msm_dp_pm_ops active.

On the next system suspend, msm_dp_mst_suspend() passes &mst->mst_mgr (NULL)
to drm_dp_mst_topology_mgr_suspend(), causing a NULL pointer dereference in
mutex_lock(&mgr->lock).  msm_dp_pm_resume() hits the same NULL dereference =
in
msm_dp_mst_resume(), and its error path would also pass a NULL dp->drm_dev =
to
drm_kms_helper_hotplug_event().

> +
> +		scoped_guard(mutex, &dp->plugged_lock) {
> +			if (!drm_WARN_ON(dp->drm_dev, msm_dp_display->link_ready))
> +				msm_dp_display_host_phy_exit(dp);
> +		}
> +	}
> +
> +	return pm_runtime_force_suspend(dev);
> +}

[Severity: Medium]
Can an out-of-band Type-C hotplug event race across the dp->plugged_lock
drop here and in msm_dp_pm_resume()?

drm_mode_config_helper_suspend() disables bridge->hpd_cb, but
drm_bridge_connector_oob_hotplug_event() calls msm_dp_bridge_hpd_notify()
directly without checking bridge->hpd_cb.  On Type-C platforms using
qcom_pmic_typec and dp_altmode, neither driver has PM sleep callbacks, and
runtime PM is still active before pm_runtime_force_suspend():

CPU0 (system suspend)             CPU1 (Type-C OOB HPD)
msm_dp_pm_suspend()
  lock(&dp->plugged_lock)
  mst_active =3D false
  unlock(&dp->plugged_lock)
                                  dp_altmode_status_update()
                                    ...
                                    msm_dp_hpd_plug_handle()
                                      msm_dp_display_host_phy_init()
                                      mst_active =3D true
  pm_runtime_force_suspend()  <-- MST unsuspended, PHY still active

Dropping dp->plugged_lock across msm_dp_mst_resume() and before
msm_dp_display_host_phy_exit() in msm_dp_pm_resume() has the same window
after pm_runtime_force_resume(), allowing a concurrent OOB replug to have i=
ts
newly attached sink torn down or its PHY exited while dp->plugged stays tru=
e.

> +
> +static int msm_dp_pm_resume(struct device *dev)
> +{
> +	struct msm_dp_display_private *dp =3D dev_get_dp_display_private(dev);
> +	struct msm_dp *msm_dp_display =3D &dp->msm_dp_display;
> +	bool mst_active;
> +	int ret;
> +
> +	ret =3D pm_runtime_force_resume(dev);
> +	if (ret)
> +		return ret;
> +
> +	scoped_guard(mutex, &dp->plugged_lock) {
> +		mst_active =3D msm_dp_display->mst_active;
> +		if (mst_active)
> +			msm_dp_display_host_phy_init(dp);
> +	}
> +
> +	if (!mst_active || msm_dp_mst_resume(msm_dp_display) >=3D 0)
> +		return 0;
> +
> +	drm_dbg_dp(dp->drm_dev, "Failed to resume MST topology\n");
> +
> +	msm_dp_hpd_unplug_handle(dp);
> +
> +	scoped_guard(mutex, &dp->plugged_lock)
> +		msm_dp_display_host_phy_exit(dp);
> +
> +	drm_kms_helper_hotplug_event(dp->drm_dev);
> +
> +	return 0;
> +}

[Severity: High]
If msm_dp_mst_resume() fails while an MST hub or replacement SST monitor is
still attached, does this teardown leave external displays permanently
disconnected until physical replug?

In msm/dp, only msm_dp_hpd_plug_handle() runs msm_dp_display_process_hpd_hi=
gh()
to read link caps, read SST EDID, and enable MST, and
drm_bridge_connector_detect_ctx() does not invoke
drm_bridge_connector_hpd_notify() for DisplayPort connectors with bridge_hpd
set.  On Type-C platforms (pmic_glink_altmode with drm_aux_hpd_bridge),
neither driver re-emits a plug event on resume when DP Alt Mode stayed acti=
ve
across sleep, and msm_dp_bridge_detect() returns disconnected whenever
!priv->plugged && !msm_dp_aux_is_link_connected(priv->aux).

On native DP, once drm_kms_helper_poll_enable() re-enables HPD during
dpm_complete(), msm_dp_bridge_detect() can also race ahead of
msm_dp_display_irq_thread() and set priv->plugged =3D true without enabling
MST, causing msm_dp_hpd_plug_handle() to return early and each subsequent
detect call to leak a runtime PM reference.

> +
>  static const struct dev_pm_ops msm_dp_pm_ops =3D {
>  	SET_RUNTIME_PM_OPS(msm_dp_pm_runtime_suspend, msm_dp_pm_runtime_resume,=
 NULL)
> -	SET_SYSTEM_SLEEP_PM_OPS(pm_runtime_force_suspend,
> -				pm_runtime_force_resume)
> +	SET_SYSTEM_SLEEP_PM_OPS(msm_dp_pm_suspend, msm_dp_pm_resume)
>  };

[Severity: Low]
Will msm_dp_pm_suspend() and msm_dp_pm_resume() trigger -Wunused-function
warnings when CONFIG_PM=3Dy and CONFIG_PM_SLEEP=3Dn?

DRM_MSM depends on PM rather than PM_SLEEP, and SET_SYSTEM_SLEEP_PM_OPS()
expands to nothing when CONFIG_PM_SLEEP is disabled, breaking the build und=
er
CONFIG_WERROR=3Dy.  Using SYSTEM_SLEEP_PM_OPS() alongside RUNTIME_PM_OPS() =
and
assigning .pm =3D pm_ptr(&msm_dp_pm_ops) on msm_dp_display_driver fixes the
build and lets the compiler drop the unused sleep callbacks cleanly.

> diff --git a/drivers/gpu/drm/msm/dp/dp_mst_drm.c b/drivers/gpu/drm/msm/dp=
/dp_mst_drm.c
> index a551602a8b728..99516ae6e6456 100644
> --- a/drivers/gpu/drm/msm/dp/dp_mst_drm.c
> +++ b/drivers/gpu/drm/msm/dp/dp_mst_drm.c
[ ... ]
> +int msm_dp_mst_resume(struct msm_dp *dp_display)
> +{
> +	struct msm_dp_mst *mst =3D dp_display->msm_dp_mst;
> +
> +	return drm_dp_mst_topology_mgr_resume(&mst->mst_mgr, true);
> +}

[Severity: Medium]
Does passing sync =3D true here stall system resume for 50 ms on every MST
sideband transaction?

msm_kms_pm_prepare() -> drm_mode_config_helper_suspend() disables HPD IRQs
and clears bridge->hpd_cb, and they are not re-enabled until
msm_kms_pm_complete() -> drm_mode_config_helper_resume() runs after
msm_dp_pm_resume().  While flush_work(&mgr->work) blocks synchronously insi=
de
dpm_resume(), no IRQ_HPD event can wake mgr->tx_waitq, so every sideband
request in drm_dp_mst_wait_tx_reply() sleeps for the full 50 ms timeout
before falling back to msm_dp_mst_poll_hpd_irq(), adding hundreds of
milliseconds of synchronous resume latency per active MST controller.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-msm-dp-mst=
-v10-0-22c4606f51ac@oss.qualcomm.com?part=3D30
