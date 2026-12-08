Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2924606A32D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 11:35:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O20KaYKQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D9F0610F9C8;
	Tue,  8 Dec 2026 11:35:36 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4F06610F9B0
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 11:35:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E33B84489A;
 Tue,  8 Dec 2026 11:35:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B36AF1F00A06;
 Tue,  8 Dec 2026 11:35:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796729729;
 bh=a2FNF9FAe0w2LBnx5EKspyR7H8jYVhxO1oz4DuAYZ6c=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=O20KaYKQzeSDqzWY97LxK6ZG/0Fy7y1EektR9pduUqtWzkxhLAywUBLmdMKUHxVIU
 G2sYoN5ZuXno+b15Sr4Dw3zBISp26H5V69tactR9QmWvp+t46/ZaBKWPbxrJeI7hl7
 WguWCWlqs3gbAvJwdr3KdU7TRGuz5rBK1YqeatXeSyH66kIfTFaIQhVohyMdLByc+p
 8vA1DTD92eZhTOOEBZmJOTqrjEVfKIr2TeyX8fRG+bUBX5NYbyA0aMKVyZsnBUUdw1
 IfKkbhZ9mXn4Sc5BiNu99AO02uIXqv9NgxMB5cSQIwwW+UMWfb0B7MT6RvXC1QUm0n
 QaRE9g75IyGaA==
Message-ID: <sashiko-outbox-256294@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 10/31] drm/msm/dp: add link_ready to manage
 link-level operations
To: "Yongxing Mou" <yongxing.mou@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261208-msm-dp-mst-v10-10-22c4606f51ac@oss.qualcomm.com>
References: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
 <20261208-msm-dp-mst-v10-10-22c4606f51ac@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 11:35:29 +0000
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
- [Medium] drm/msm/dp: leak PHY init on msm_dp_display_prepare_link()
  failure
--

commit 9e4ac785499fce49b087509bef6d5e6a4cbe357a
Author: Yongxing Mou <yongxing.mou@oss.qualcomm.com>

drm/msm/dp: add link_ready to manage link-level operations

This commit adds a link_ready flag to struct msm_dp to track whether
link-level setup has completed, so msm_dp_display_prepare_link() and
msm_dp_display_unprepare() only run once per link.

> diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp=
/dp_display.c
> index 27811304be4b3..e60927d26a756 100644
> --- a/drivers/gpu/drm/msm/dp/dp_display.c
> +++ b/drivers/gpu/drm/msm/dp/dp_display.c
> @@ -645,15 +645,19 @@ int msm_dp_display_prepare_link(struct msm_dp *msm_=
dp_display)

[ ... ]

>  	if (!msm_dp_display->active_stream_mask) {
>  		msm_dp_display_host_phy_init(dp);
>  		force_link_train =3D true;
> @@ -662,11 +666,22 @@ int msm_dp_display_prepare_link(struct msm_dp *msm_=
dp_display)
>  		if (rc) {
>  			DRM_ERROR("Failed link training (rc=3D%d)\n", rc);
>  			// TODO: schedule drm_connector_set_link_status_property()
> -			return rc;
> +			goto err_pm_put;
>  		}
>  	}
> =20
> -	return msm_dp_ctrl_prepare_stream_on(dp->ctrl, dp->panel, force_link_tr=
ain);
> +	rc =3D msm_dp_ctrl_prepare_stream_on(dp->ctrl, dp->panel, force_link_tr=
ain);
> +	if (rc)
> +		goto err_pm_put;
> +
> +	msm_dp_display->link_ready =3D true;
> +
> +	return 0;
> +
> +err_pm_put:
> +	pm_runtime_put_sync(&msm_dp_display->pdev->dev);
> +
> +	return rc;
>  }

[Severity: Medium]
Does the err_pm_put path leak the PHY initialization from
msm_dp_display_host_phy_init()?

If an external DP display is disabled while plugged,
msm_dp_display_unprepare() exits the PHY.  If a later
msm_dp_display_prepare_link() re-initializes the PHY and fails, err_pm_put
drops runtime PM with dp->phy_initialized set and link_ready false.

Because msm_dp_display_unprepare() now returns early when !link_ready and
msm_dp_pm_runtime_suspend() only exits the PHY for eDP, the external DP PHY
stays initialized across disable and suspend.  This keeps PHY clocks active
and risks firmware faults on SoCs that reject DP suspend with the PHY on.

Recording the bool return value of msm_dp_display_host_phy_init() and
calling msm_dp_display_host_phy_exit() in err_pm_put when it initialized
the PHY would avoid the leak.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-msm-dp-mst=
-v10-0-22c4606f51ac@oss.qualcomm.com?part=3D10
