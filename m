Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F8D3606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 11:33:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z0W9zMxQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B150710E69B;
	Tue,  8 Dec 2026 11:33:39 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4D38510E69B
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 11:33:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1904945522;
 Tue,  8 Dec 2026 11:33:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCDF51F0092B;
 Tue,  8 Dec 2026 11:33:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796729613;
 bh=FXFYR4RHDw9rfUs+jIKbQH+Q+CEN7yvhq/Js9T/zyIY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Z0W9zMxQa5uMQDuMXzimIVDoub385tOoSUMdgeobUOHXREL3r0ebeFDgJ5lH2/Zfu
 eKQHqamZEusZfhVQTsGvVGiGtxmE0yWzFWn5L1oYgqmMYVc9uJaWHOlBgqYwG2kzB+
 Vto9feihqX6Qz04oA8D8owY0iUAwseBiAVj4HKLEgLaCTRo6BjxjkxL/ZpIhHvubFr
 UKWwbzZZcmtRHOda9+WqUT8tqkgoN6TRkSRyXRozgyAw9S08KoWaGB7tvR1bEEHvLI
 SgbkuOYRHp4XfF9vwV9TU1YHt8Df828QAkRhv80yemKsRJZOmXdnt+yhwyywBtelEw
 SbVxEdVUcKpQA==
Message-ID: <sashiko-outbox-256289@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 09/31] drm/msm/dp: factor out _helper variants of
 bridge ops accepting a panel
To: "Yongxing Mou" <yongxing.mou@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261208-msm-dp-mst-v10-9-22c4606f51ac@oss.qualcomm.com>
References: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
 <20261208-msm-dp-mst-v10-9-22c4606f51ac@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 11:33:32 +0000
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
- [Medium] drm/msm/dp: undisclosed move of msm_dp_display_prepare_link()
  to pre_enable
--

commit 90b5d8e01d02a8a99ad593957be3375a226576f7
Author: Abhinav Kumar <quic_abhinavk@quicinc.com>

drm/msm/dp: factor out _helper variants of bridge ops accepting a panel

This commit factors out panel-accepting _helper variants of the DP bridge
atomic callbacks and exposes msm_dp_display_prepare_link() and
msm_dp_display_unprepare() for reuse by MST.

> diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp=
/dp_display.c
> index 0a88df2bc1841..27811304be4b3 100644
> --- a/drivers/gpu/drm/msm/dp/dp_display.c
> +++ b/drivers/gpu/drm/msm/dp/dp_display.c

[ ... ]

> +void msm_dp_display_atomic_pre_enable(struct msm_dp *msm_dp_display,
> +				      struct drm_atomic_commit *state)
>  {
>  	int rc =3D 0;
>  	struct msm_dp_display_private *dp;
> =20
>  	dp =3D container_of(msm_dp_display, struct msm_dp_display_private, msm_=
dp_display);
> =20
> -	rc =3D msm_dp_display_prepare_link(dp);
> +	rc =3D msm_dp_display_set_mode_helper(msm_dp_display, state,
> +					    msm_dp_display->bridge->encoder, dp->panel);
>  	if (rc) {
> -		DRM_ERROR("DP display prepare failed, rc=3D%d\n", rc);
> +		DRM_ERROR("Failed to perform a mode set, rc=3D%d\n", rc);
>  		return;
>  	}
> =20
> -	rc =3D msm_dp_display_enable(dp, dp->panel, NULL);
> +	rc =3D msm_dp_display_prepare_link(msm_dp_display);
> +	if (rc)
> +		DRM_ERROR("DP display prepare failed, rc=3D%d\n", rc);
> +}
> +
> +void msm_dp_display_enable_helper(struct msm_dp *msm_dp_display,
> +				  struct msm_dp_panel *msm_dp_panel,
> +				  const struct msm_dp_mst_slot_info *slots)
> +{
> +	int rc =3D 0;
> +	struct msm_dp_display_private *dp;
> +
> +	dp =3D container_of(msm_dp_display, struct msm_dp_display_private, msm_=
dp_display);
> +
> +	rc =3D msm_dp_display_enable(dp, msm_dp_panel, slots);
>  	if (rc)
>  		DRM_ERROR("DP display enable failed, rc=3D%d\n", rc);
> =20
>  	rc =3D msm_dp_display_post_enable(msm_dp_display);
>  	if (rc) {
>  		DRM_ERROR("DP display post enable failed, rc=3D%d\n", rc);
> -		msm_dp_display_disable(dp, dp->panel);
> +		msm_dp_display_disable(dp, msm_dp_panel);
>  	}
> =20
>  	drm_dbg_dp(msm_dp_display->drm_dev, "type=3D%d Done\n", msm_dp_display-=
>connector_type);
>  }
> =20
> -void msm_dp_display_atomic_disable(struct msm_dp *dp)
> +void msm_dp_display_atomic_enable(struct msm_dp *msm_dp_display,
> +				  struct drm_atomic_commit *state)
>  {
> -	struct msm_dp_display_private *msm_dp_display;
> +	struct msm_dp_display_private *dp;
> =20
> -	msm_dp_display =3D container_of(dp, struct msm_dp_display_private, msm_=
dp_display);
> +	dp =3D container_of(msm_dp_display, struct msm_dp_display_private, msm_=
dp_display);
> +
> +	msm_dp_display_enable_helper(msm_dp_display, dp->panel, NULL);
> +}

[Severity: Medium]
Is the move of msm_dp_display_prepare_link() from
msm_dp_display_atomic_enable() into msm_dp_display_atomic_pre_enable()
intentional?

The commit message states there is no SST-path behaviour change, but
atomic_pre_enable() runs before CRTC and DPU encoder enable.  This shifts
runtime-PM resume, PHY init, link training, and stream preparation ahead
of encoder enable on all SST DP and eDP paths.

Because msm_dp_display_atomic_pre_enable() returns void, a link-prepare
failure no longer prevents msm_dp_display_atomic_enable() from calling
msm_dp_display_enable_helper().

In addition, msm_edp_bridge_ops shares msm_dp_bridge_atomic_pre_enable()
without checking self_refresh_active, so eDP PSR exit now invokes
msm_dp_display_prepare_link() and leaks a runtime-PM reference.

Commit "drm/msm/dp: add link_ready to manage link-level operations" later
mitigates the error-bailout and PSR exit regressions, while the bring-up
ordering change remains.

Consider keeping msm_dp_display_prepare_link() in
msm_dp_display_atomic_enable(), or documenting the move and avoiding the
intermediate regressions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-msm-dp-mst=
-v10-0-22c4606f51ac@oss.qualcomm.com?part=3D9
