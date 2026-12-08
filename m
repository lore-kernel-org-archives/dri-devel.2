Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6835A606A330
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 11:30:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lZ39RA5d
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C689210E63E;
	Tue,  8 Dec 2026 11:30:29 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8A2F910E63E
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 11:30:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3F82040B1A;
 Tue,  8 Dec 2026 11:30:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CB901F00A11;
 Tue,  8 Dec 2026 11:30:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796729423;
 bh=poOyOh8bWUqgWjxJv++xjBpD/YH8kUVYWDEpDliSI24=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=lZ39RA5dbVbVuBeHkRf2ZT9D70a0WoWl/p9dkQv/Lo6JukHn+eWMPnI6jqosLrDpe
 FM+WyZ1O93D/3zHYWYhBJVQqL1t+o/dll1jrmQoQ0T4LPD/gKeRTYwQF8n50A5gJam
 tbwQadrOQdQTPU6BJy8jP41JcEdK9bYJNIb85zbIF6ljMqyEJTkP6flqDFzWNVIyv3
 3tWEcwb78TImrPAZb/5X3VNbcdGBCM0HxyHltxUiYijys0vvuqlff1RvaYGz/BYx5o
 VckCVvsOiSO3Tob5dHO9uIhttrWZ+hztizRazqloIgAp9InKuVQachEtf656YE7AXZ
 Jp7zYcZ1mynAw==
Message-ID: <sashiko-outbox-256279@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 11/31] drm/msm/dp: add msm_dp_display_get_panel() to
 initialize DP panel
To: "Yongxing Mou" <yongxing.mou@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261208-msm-dp-mst-v10-11-22c4606f51ac@oss.qualcomm.com>
References: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
 <20261208-msm-dp-mst-v10-11-22c4606f51ac@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 11:30:22 +0000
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
- [Medium] drm/msm/dp: msm_dp_display_get_panel() copies uninitialized
  hw_revision
- [Medium] drm/msm/dp: panel devm leak and widebus desync in
  msm_dp_display_get_panel()
- [Low] drm/msm/dp: msm_dp_display_get_panel() returns NULL instead of
  ERR_PTR
--

commit c33a1a850129d308f48ab936fa11d2718e81ef0d
Author: Abhinav Kumar <quic_abhinavk@quicinc.com>

drm/msm/dp: add msm_dp_display_get_panel() to initialize DP panel

This commit adds msm_dp_ctrl_get_stream_cnt() and msm_dp_display_get_panel()
to validate a stream ID and allocate a per-stream msm_dp_panel initialized
with private fields from dp_display for DP MST.

> diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp=
/dp_display.c
> index e60927d26a756..7d035240b6c3f 100644
> --- a/drivers/gpu/drm/msm/dp/dp_display.c
> +++ b/drivers/gpu/drm/msm/dp/dp_display.c
> @@ -536,6 +536,34 @@ static int msm_dp_irq_hpd_handle(struct msm_dp_displ=
ay_private *dp)
>  	return rc;
>  }
> =20
> +struct msm_dp_panel *msm_dp_display_get_panel(struct msm_dp *msm_dp_disp=
lay,
> +					      enum msm_dp_stream_id stream_id)
> +{
> +	struct msm_dp_display_private *dp;
> +	struct msm_dp_panel *dp_panel;
> +
> +	dp =3D container_of(msm_dp_display, struct msm_dp_display_private, msm_=
dp_display);
> +
> +	if (stream_id >=3D msm_dp_ctrl_get_stream_cnt(dp->ctrl)) {
> +		DRM_ERROR("invalid stream_id %d\n", stream_id);
> +		return NULL;
> +	}
> +
> +	dp_panel =3D msm_dp_panel_get(&dp->msm_dp_display.pdev->dev, dp->aux, d=
p->link,
> +				    dp->link_base, dp->mst2link_base, dp->mst3link_base,
> +				    dp->pixel_base[stream_id]);

[Severity: Medium]
Does attaching this panel allocation to &dp->msm_dp_display.pdev->dev leak
memory across DRM unbind or deferred probe?

msm_dp_panel_get() allocates struct msm_dp_panel_private with
devm_kzalloc_obj() and has no matching release helper.  When DRM master init
fails or unbinds via msm_drm_uninit() -> component_unbind_all(), the DP
platform device remains probed, so these allocations persist until the DP
device itself is removed.  Binding them to the DRM device (as
msm_dp_bridge_init() does) or providing a release helper would match the KMS
lifetime.

Separately, allocating new panels independent of dp->panel can desync wideb=
us
state between DPU and DP: msm_dp_display_set_mode() derives
dp->ctrl->wide_bus_en from the MST panel's out_fmt_is_yuv_420, whereas
msm_dp_wide_bus_available() still checks
dp->panel->msm_dp_mode.out_fmt_is_yuv_420.

> +
> +	if (IS_ERR(dp_panel)) {
> +		DRM_ERROR("failed to initialize panel\n");
> +		return NULL;
> +	}

[Severity: Low]
Should msm_dp_display_get_panel() return ERR_PTR(-errno) instead of NULL?

All sibling constructors (msm_dp_panel_get(), msm_dp_ctrl_get(),
msm_dp_aux_get()) return ERR_PTR() on failure.  Returning NULL here discards
the error code from msm_dp_panel_get() and prevents callers from
distinguishing an invalid stream_id (-EINVAL) from an allocation failure
(-ENOMEM).

Also, msm_dp_ctrl_get_stream_cnt() returns signed int for unsigned int
ctrl->num_pixel_clks despite never returning negative values, creating an
unnecessary signed/unsigned comparison against stream_id.

> +
> +	dp_panel->stream_id =3D stream_id;
> +	dp_panel->hw_revision =3D dp->panel->hw_revision;

[Severity: Medium]
Can dp->panel->hw_revision still be 0 when msm_dp_display_get_panel() copies
it?

During KMS init, msm_dp_display_get_panel() runs before the first
msm_dp_pm_runtime_resume() -> msm_dp_display_host_init() ->
msm_dp_ctrl_reset(dp->ctrl, dp->panel) reads REG_DP_HW_VERSION.  Because
msm_dp_ctrl_reset() is the only place that populates panel->hw_revision and
every caller passes dp->panel, MST panels permanently retain hw_revision =
=3D=3D 0.

In msm_dp_panel_update_sdp(), the DP_HW_VERSION_1_0 to DP_HW_VERSION_1_2
range check then evaluates to false, silently skipping the MMSS_DP_SDP_CFG3
UPDATE_SDP pulse on DP 1.0 and 1.1 controllers when updating VSC SDP.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-msm-dp-mst=
-v10-0-22c4606f51ac@oss.qualcomm.com?part=3D11
