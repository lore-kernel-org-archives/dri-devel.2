Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDE29606A32D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 11:40:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Auq5NRZO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D491F10F9D6;
	Tue,  8 Dec 2026 11:40:40 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A7A9D10F9D6
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 11:40:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4D5EF415BF;
 Tue,  8 Dec 2026 11:40:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E59E1F0092B;
 Tue,  8 Dec 2026 11:40:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796730034;
 bh=G3DLbz2FpMKIHIsu+idN2Hidq73G1Yw15mC1ecSWmLQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Auq5NRZOQYBzRa6qJnFJUYAGAQPXcRAguP2mJ8k1fXHv7c+xkB2rd6c0Qrm0Y/1CA
 2nONqqVtXYA4OIfuDn2L/jfGHnB8MOvu2dNV/uD8D34FJRhIUTHa7f1am0Ew77FRhD
 NsDcCT7UicaN77tQQckAZ+sw7PQMe5PKmdCBt6whKWjxAz4rSV7C3tW46COkFLBJle
 sl0xkSP4hLK1mrUUQmBRi+e25gMUgXQgDpOePyrtofZuC7r3JkvghE6Z4jO9FWR9OG
 fH6sHURV8WcuJVoND507wvq8ApQvrHhjCjLRz8sB/11M5lcoTDr7RgNRk7hdo2h6m4
 CNikjf9iXkPXA==
Message-ID: <sashiko-outbox-256307@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 23/31] drm/msm/dp: mark the SST bridge disconnected
 when mst is active
To: "Yongxing Mou" <yongxing.mou@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261208-msm-dp-mst-v10-23-22c4606f51ac@oss.qualcomm.com>
References: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
 <20261208-msm-dp-mst-v10-23-22c4606f51ac@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 11:40:33 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/msm/dp: unlocked mst_active check in
  msm_dp_bridge_detect()
--

commit 47adc8ff3e88488b591c5ed10da1a10fcb65218d
Author: Abhinav Kumar <quic_abhinavk@quicinc.com>

drm/msm/dp: mark the SST bridge disconnected when mst is active

This commit makes msm_dp_bridge_detect() return disconnected immediately
when dp->mst_active is set, skipping SST connector detection in MST mode.

> diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp=
/dp_display.c
> index bed5005e0ff72..7357f20ada69e 100644
> --- a/drivers/gpu/drm/msm/dp/dp_display.c
> +++ b/drivers/gpu/drm/msm/dp/dp_display.c
> @@ -977,7 +977,11 @@ enum drm_connector_status msm_dp_bridge_detect(struc=
t drm_bridge *bridge,
> =20
>  	priv =3D container_of(dp, struct msm_dp_display_private, msm_dp_display=
);
> =20
> +	if (dp->mst_active)
> +		return status;
> +
>  	guard(mutex)(&priv->plugged_lock);
> +
>  	ret =3D pm_runtime_resume_and_get(&dp->pdev->dev);
>  	if (ret) {
>  		DRM_ERROR("failed to pm_runtime_resume\n");

[Severity: Medium]
Can reading dp->mst_active before taking priv->plugged_lock race with
msm_dp_hpd_plug_handle()?

drm_bridge_connector_handle_hpd() invokes HPD notifications outside
dev->mode_config.mutex, so userspace connector probing via
drm_bridge_connector_detect_ctx() can run concurrently with HPD plug
handling.  priv->plugged_lock is the only lock serializing the two paths:

CPU0                                CPU1
drm_bridge_connector_detect_ctx()   drm_bridge_connector_handle_hpd()
  msm_dp_bridge_detect()              ...
                                      msm_dp_hpd_plug_handle()
                                        lock(&priv->plugged_lock)
  if (dp->mst_active) /* false */
  lock(&priv->plugged_lock)             dp->mst_active =3D true
    /* blocks */                        priv->plugged =3D true
                                        unlock(&priv->plugged_lock)
  pm_runtime_resume_and_get()       <-- runs SST detect while MST active

Once CPU0 acquires priv->plugged_lock, it runs SST detection while MST is
active, reporting the SST bridge as connected and leaking the runtime PM
reference from pm_runtime_resume_and_get() because priv->plugged is true.

If a transient AUX read fails instead, it clears priv->plugged while
dp->mst_active stays true, causing msm_dp_hpd_unplug_handle() to return
early without disabling MST.

Moving guard(mutex)(&priv->plugged_lock) above the dp->mst_active check
closes this race and matches msm_dp_irq_hpd_handle().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-msm-dp-mst=
-v10-0-22c4606f51ac@oss.qualcomm.com?part=3D23
