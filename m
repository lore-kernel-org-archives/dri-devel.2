Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 585BA606A334
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 11:30:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dby9/vX1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BC89810E5E0;
	Tue,  8 Dec 2026 11:30:25 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DD15210E5E0
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 11:30:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D0BA2624FD;
 Tue,  8 Dec 2026 11:30:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 763C21F00936;
 Tue,  8 Dec 2026 11:30:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796729417;
 bh=ARazhQI62ilIzsXmQmt8mW2mYkGpActKQvjd0ooRgiQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Dby9/vX1qhyn82xMfYqTORHtZl+9BSiC6R1d+902EHvRkZmtwjTcBwnt1wFs3A1DP
 w9adTokMYG3i62JyX2gX3hcNA2C8ds5p4/2PKe+lD0vtt1MBrpmbhIpHH+xzODaKAG
 Tj8d4u8BNrf81GAdm8Xf3X1pgcg/cuQ549uoyyTNTPeJca7uNIn0NUT18fAzVWiKAz
 WxcqTTTrAmpmCOLUc3drbETUtRNPbzCxSSnoZDwn4eVLLVEH3Oe7DZ/U6PqdhDJmyd
 e2a9esdgjMiISGZGL3s7+pxdyIUSpahtX0yIo9dlLEJHbkmz9T/37X8PmxCXOtsGhW
 sUYsgL6qfhalw==
Message-ID: <sashiko-outbox-256277@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 12/31] drm/msm/dp: introduce dp_mst_drm module
To: "Yongxing Mou" <yongxing.mou@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261208-msm-dp-mst-v10-12-22c4606f51ac@oss.qualcomm.com>
References: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
 <20261208-msm-dp-mst-v10-12-22c4606f51ac@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 11:30:17 +0000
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
- [Medium] drm/msm/dp: missing is_edp guard before MST registration
- [Medium] drm/msm/dpu: stale dpu_kms->dev dereference in
  dpu_kms_destroy()
- [Low] drm/msm/dp: untyped void * msm_dp_mst and duplicate MST
  prototypes
--

commit 53fbfe57135a81baa242379785a3f14bfe318ef4
Author: Yongxing Mou <yongxing.mou@oss.qualcomm.com>

drm/msm/dp: introduce dp_mst_drm module

This commit adds the dp_mst_drm module with the core MST topology manager
data structures and hooks its registration and teardown into DPU KMS
initialization and destruction.

> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c b/drivers/gpu/drm/ms=
m/disp/dpu1/dpu_kms.c
> index 20bff9f61f4bc..554c61597a50e 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c

[ ... ]

> @@ -678,6 +691,22 @@ static int _dpu_kms_initialize_displayport(struct dr=
m_device *dev,
>  			DPU_ERROR("modeset_init failed for DP, rc =3D %d\n", rc);
>  			return rc;
>  		}
> +
> +		/*
> +		 * The DP block may describe more streams than the DPU can drive
> +		 * (e.g. SC8180X, whose 2nd-stream INTF is shared by DP0/DP1 and
> +		 * not modelled in the catalog). Only enable what both sides have.
> +		 */
> +		stream_cnt =3D min_t(int, msm_dp_get_dt_stream_cnt(priv->kms->dp[i]),
> +				   dpu_kms_catalog_dp_intf_cnt(dpu_kms->catalog, i));
> +
> +		if (stream_cnt > 1) {
> +			rc =3D msm_dp_mst_register(priv->kms->dp[i], stream_cnt);
> +			if (rc) {
> +				DPU_ERROR("dp_mst_init failed for DP, rc =3D %d\n", rc);
> +				return rc;
> +			}
> +		}
>  	}

[Severity: Medium]
Should this skip MST registration when the DP controller is wired as eDP?

On platforms like sa8775p, x1e80100, and glymur, multi-stream DP controllers
with multiple pixel clocks and DPU DP INTFs can be configured as eDP via an
aux-bus child node in DT, which sets is_edp.

Without checking is_edp here or in msm_dp_mst_register(), an eDP controller
initializes a drm_dp_mst_topology_mgr (with its workqueue and private state
object) and reports msm_dp_mst_get_max_streams() > 1 even though eDP is
single-stream only.

[ ... ]

> @@ -913,6 +944,14 @@ static void dpu_kms_destroy(struct msm_kms *kms)
> =20
>  	dpu_kms =3D to_dpu_kms(kms);
> =20
> +	if (dpu_kms->dev) {
> +		priv =3D dpu_kms->dev->dev_private;
> +
> +		for (i =3D 0; i < ARRAY_SIZE(priv->kms->dp); i++)
> +			if (priv->kms->dp[i])
> +				msm_dp_mst_unregister(priv->kms->dp[i]);
> +	}
> +
>  	_dpu_kms_hw_destroy(dpu_kms);

[Severity: Medium]
Can dpu_kms->dev be stale here and cause a use-after-free or NULL pointer
dereference?

dpu_kms survives component unbind/rebind via devres, and dpu_kms_destroy()
leaves dpu_kms->dev set after msm_drm_uninit() clears ddev->dev_private and
releases ddev.  If a later bind fails in msm_kms_init() (for example in
msm_atomic_init_pending_timer()), dpu_kms_init() returns before updating it.

The unwind path then calls dpu_kms_destroy() with dpu_kms->dev pointing to
the old drm_device, causing a use-after-free read or NULL pointer dereferen=
ce
on priv.  Since kms is already passed to dpu_kms_destroy(), iterating kms->=
dp
directly and clearing dpu_kms->dev =3D NULL avoids this.

[ ... ]

> diff --git a/drivers/gpu/drm/msm/dp/dp_display.h b/drivers/gpu/drm/msm/dp=
/dp_display.h
> index 96be45c3dc923..4aa7e71d109c5 100644
> --- a/drivers/gpu/drm/msm/dp/dp_display.h
> +++ b/drivers/gpu/drm/msm/dp/dp_display.h
> @@ -24,6 +24,8 @@ struct msm_dp {
>  	unsigned int connector_type;
>  	bool is_edp;
> =20
> +	void *msm_dp_mst;
> +
>  	struct msm_dp_audio *msm_dp_audio;
>  	bool psr_supported;
>  };
> @@ -59,6 +61,9 @@ int msm_dp_display_set_mode_helper(struct msm_dp *msm_d=
p_display,
>  int msm_dp_display_prepare_link(struct msm_dp *msm_dp_display);
>  void msm_dp_display_unprepare(struct msm_dp *dp);
> =20
> +int msm_dp_get_dt_stream_cnt(struct msm_dp *msm_dp_display);
> +int msm_dp_mst_register(struct msm_dp *msm_dp_display, unsigned int max_=
streams);
> +void msm_dp_mst_unregister(struct msm_dp *msm_dp_display);
>  struct msm_dp_panel *msm_dp_display_get_panel(struct msm_dp *msm_dp_disp=
lay,
>  					      enum msm_dp_stream_id stream_id);
>  #endif /* _DP_DISPLAY_H_ */

[Severity: Low]
Can msm_dp_mst be typed as struct msm_dp_mst * with a forward declaration,
matching struct msm_dp_audio * right below it, to keep compile-time type
checking?

Also, the declarations for msm_dp_get_dt_stream_cnt(), msm_dp_mst_register(=
),
and msm_dp_mst_unregister() duplicate the ones added in msm_drv.h (which
dp_display.c already includes and which provides the !CONFIG_DRM_MSM_DP
stubs).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-msm-dp-mst=
-v10-0-22c4606f51ac@oss.qualcomm.com?part=3D12
