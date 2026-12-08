Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6729F606A32D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 11:51:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nEuvkI8S
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BC3D210F9E5;
	Tue,  8 Dec 2026 11:51:04 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2C74310F9E6
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 11:50:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id F0934402C2;
 Tue,  8 Dec 2026 11:50:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C22451F0092B;
 Tue,  8 Dec 2026 11:50:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796730657;
 bh=5AGtCpr1UHvPCFkWw9OjGkK33av18XfpbqXmRCH6fN8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=nEuvkI8SeCeHWVONxK0bj/cgw1mAzveFFLYo5/bcDtMH4jP7tDfv3aJswVWb9wDan
 +44kjUlQ9fVa4KvPY9XxpoGyldIQRRBEQ6mL0wZz8voxrqWI5ovHxk/QBGxN57LI0P
 CAUDRVVgXHzb5dboVSi5IFT5lva9iawDIhfuhdbzG9xamsWrxUnfMTX2FUj4jvf/m9
 mDTC7jGoHhk1sNusdVLXVpwhKFxVSHasGb5R1KvEh2m5XzlHFDMdaE/bK0LZHqxolP
 ChBuKoiiIXrjDiyW+KCB0QXW4pZAxcdodTbygioKJkbTQ1sSK9YdpNVgybJ9W7iLZv
 VHBbQrP4cHl2g==
Message-ID: <sashiko-outbox-256332@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 25/31] drm/msm/dp: mark the SST bridge disconnected
 when an MST-capable sink is present
To: "Yongxing Mou" <yongxing.mou@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261208-msm-dp-mst-v10-25-22c4606f51ac@oss.qualcomm.com>
References: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
 <20261208-msm-dp-mst-v10-25-22c4606f51ac@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 11:50:57 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/msm/dp: msm_dp_bridge_detect() sets plugged and blocks boot
  MST enable
- [Medium] drm/msm/dp: unlocked dp->mst_active check in
  msm_dp_bridge_detect()
- [Medium] drm/msm/dp: unsynchronized msm_dp_mst access in
  msm_dp_bridge_detect()
--

commit ec7573dc53b59b97d3bc27bb3ebf3d6405b55919
Author: Abhinav Kumar <quic_abhinavk@quicinc.com>

drm/msm/dp: mark the SST bridge disconnected when an MST-capable sink is pr=
esent

This commit updates msm_dp_bridge_detect() to return
connector_status_disconnected when the controller supports multiple MST
streams and the attached sink advertises MST capability in DPCD.

> diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp=
/dp_display.c
> index e99d18ceff442..cb37ad9684355 100644
> --- a/drivers/gpu/drm/msm/dp/dp_display.c
> +++ b/drivers/gpu/drm/msm/dp/dp_display.c
> @@ -1067,6 +1067,11 @@ enum drm_connector_status msm_dp_bridge_detect(str=
uct drm_bridge *bridge,
>  			status =3D connector_status_disconnected;
>  	}
> =20
> +	/* Mark SST connector as disconnected in DP boot-up case */
> +	if (msm_dp_mst_get_max_streams(&priv->msm_dp_display) > 1 &&
> +	    drm_dp_read_mst_cap(priv->aux, dpcd) =3D=3D DRM_DP_MST)
> +		status =3D connector_status_disconnected;
> +
>  end:
>  	/*
>  	 * If we detected the DPRX, leave the controller on so that it doesn't

[Severity: High]
Does leaving priv->plugged set to true when overriding status to
connector_status_disconnected block MST activation at boot?

At boot, msm_drm_kms_post_init() -> drm_client_setup() can call
msm_dp_bridge_detect() before HPD plug handling runs.  Because
priv->plugged is already set to true earlier in the function, overriding
status here leaves priv->plugged true while dp->mst_active stays false.

When msm_dp_hpd_plug_handle() subsequently runs, its early check on
dp->plugged returns 0 and skips msm_dp_display_process_hpd_high() and
msm_dp_display_mst_enable().  Both SST and MST connectors then remain
disconnected until a physical unplug and replug.

In addition, skipping the cleanup under end: while dp->mst_active stays
false causes every later msm_dp_bridge_detect() call to leak another
pm_runtime_resume_and_get() reference.

Deciding SST disconnection from DP_MSTM_CAP rather than dp->mst_active also
leaves the SST connector disconnected if msm_dp_display_mst_enable() fails
and resets dp->mst_active to false.

[Severity: Medium]
Can the unlocked dp->mst_active check at the top of msm_dp_bridge_detect()
race with MST enablement in msm_dp_hpd_plug_handle()?

All writers of dp->mst_active hold priv->plugged_lock, but
msm_dp_bridge_detect() reads dp->mst_active before taking
guard(mutex)(&priv->plugged_lock) and never rechecks it under the lock:

CPU0                              CPU1
msm_dp_bridge_detect()
  if (dp->mst_active)  /* false */
                                  msm_dp_hpd_plug_handle()
                                    lock(&dp->plugged_lock)
                                    msm_dp_display_mst_enable()
                                      dp->mst_active =3D true
                                      msm_dp_mst_display_set_mgr_state(...)
                                    unlock(&dp->plugged_lock)
  lock(&priv->plugged_lock)
  pm_runtime_resume_and_get()     <-- leaks PM ref while MST is active
  drm_dp_read_dpcd_caps(...)

CPU0 then proceeds after MST is active, leaking a
pm_runtime_resume_and_get() reference and issuing native AUX transfers
concurrently with MST topology probing.  If a concurrent disconnect then
fails a DPCD read and clears priv->plugged, msm_dp_hpd_unplug_handle()
returns early on !dp->plugged without tearing down the MST manager.

The unlocked read can also observe the transient true value set in
msm_dp_display_mst_enable() before rollback on error.  Moving the
dp->mst_active check after guard(mutex)(&priv->plugged_lock) would close
both races.

[Severity: Medium]
Is the msm_dp_mst_get_max_streams() call in msm_dp_bridge_detect() safe
against a concurrent driver unbind freeing dp_display->msm_dp_mst?

msm_dp_mst_get_max_streams() loads dp_display->msm_dp_mst and dereferences
mst->max_streams without any lock shared with msm_dp_mst_mgr_destroy().
Because msm_drm_uninit() calls drm_dev_unregister() rather than
drm_dev_unplug(), open DRM fds can still issue DRM_IOCTL_MODE_GETCONNECTOR
during teardown, and msm_dp_mst_unregister() only calls
synchronize_irq(dp->irq):

CPU0                              CPU1
drm_mode_getconnector()
  ...
  msm_dp_bridge_detect()
    msm_dp_mst_get_max_streams()
      mst =3D dp_display->msm_dp_mst
                                  msm_drm_uninit()
                                    ...
                                    msm_dp_mst_unregister()
                                      synchronize_irq(dp->irq)
                                      msm_dp_mst_mgr_destroy()
                                        dp_display->msm_dp_mst =3D NULL
                                        kfree(mst)
      mst->max_streams  <-- use-after-free

This causes a slab use-after-free on mst->max_streams during KMS teardown.
Clearing dp_display->msm_dp_mst under dp->plugged_lock before freeing mst,
or storing max_streams directly in struct msm_dp, would avoid the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-msm-dp-mst=
-v10-0-22c4606f51ac@oss.qualcomm.com?part=3D25
