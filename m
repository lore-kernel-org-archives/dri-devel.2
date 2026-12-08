Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01B1E606A32D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 11:36:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZrQOR7u4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 686FE10F9CC;
	Tue,  8 Dec 2026 11:36:23 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5C8E410F9CC
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 11:36:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D37F1620AC;
 Tue,  8 Dec 2026 11:36:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 777A81F00A04;
 Tue,  8 Dec 2026 11:36:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796729775;
 bh=+ZIFoQIX2LBKFh2zeRaTQqymh4M6EEmBrY9NOi0hGw4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ZrQOR7u4MrJqj1mZAhXZRotk9ogl4hMhvI4LkjoxWO5xfI5GrsQpWqhRStfsfhCmV
 78KCFuYEzU0exH1HfLwTxzDACcjtZvGSlo2fnu1DhFG3DTN4NdeAO6TP3Qvs4O7/+z
 YuQ1xRZRVWu3mMma8KH5moHM2VhX87ZeienTuoiK2xh6pCF8ML1NaHScFLOuATVh+U
 YZzQtGQidZqmYyMi7G9SYPYay1eoBPpOy96qnU88GcagZYmZNHYzD+tGvwxhg6MHVK
 +Y3Ge5jkc4G7LaiXk6sElOCyTsi4h/WDyqZDJ+HetwZJoYFVLjKh1Vq3v5q5smwj2G
 XeRPE8P3U4AeA==
Message-ID: <sashiko-outbox-256296@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 16/31] drm/msm/dpu: add per-stream MST encoders
To: "Yongxing Mou" <yongxing.mou@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261208-msm-dp-mst-v10-16-22c4606f51ac@oss.qualcomm.com>
References: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
 <20261208-msm-dp-mst-v10-16-22c4606f51ac@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 11:36:15 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/msm/dpu: SST and MST stream 0 encoders alias hw_intf
  without exclusion
- [Medium] drm/msm/dp: MST panels copy uninitialized hw_revision in
  msm_dp_mst_attach_encoder()
- [Medium] drm/msm/dp: per-stream dp_panel devres leak in
  msm_dp_mst_attach_encoder()
- [Medium] drm/msm/dpu: MST encoders query SST state for widebus and
  periph flush
- [Medium] drm/msm/dpu: _dpu_kms_initialize_displayport() creates MST
  encoders for eDP
--

commit 0e59ec517e844f8384f69c2d7b99da2d3ec9acc1
Author: Yongxing Mou <yongxing.mou@oss.qualcomm.com>

drm/msm/dpu: add per-stream MST encoders

This commit creates a DRM_MODE_ENCODER_DPMST encoder for each DP MST
stream during displayport initialization, wires up MST encoder helper
callbacks, and attaches each encoder and its per-stream dp_panel via
msm_dp_mst_attach_encoder().

> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c b/drivers/gpu/dr=
m/msm/disp/dpu1/dpu_encoder.c
> index a8dcc8c684eb2..802cb62fc0102 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
> @@ -2742,6 +2742,24 @@ static const struct drm_encoder_helper_funcs dpu_e=
ncoder_helper_funcs =3D {
>  	.atomic_enable =3D dpu_encoder_virt_atomic_enable,
>  };
> =20
> +static void dpu_encoder_mst_atomic_enable(struct drm_encoder *enc,
> +				      struct drm_atomic_commit *state)
> +{
> +	dpu_encoder_virt_atomic_enable(enc, state);
> +}

[Severity: Medium]
Does calling dpu_encoder_virt_atomic_enable() for MST encoders query the
SST panel and connector for widebus and peripheral-flush decisions?

dpu_encoder_is_widebus_enabled() calls msm_dp_wide_bus_available(), which
checks the SST dp->panel->msm_dp_mode.out_fmt_is_yuv_420, and that flag is
never cleared on unplug or disable.  If an SST display runs a YUV420-only
mode, is unplugged, and an MST hub with RGB monitors is then connected,
the DP controller enables widebus and halves the stream pixel clock while
DPU INTF leaves INTF_CFG2_DATABUS_WIDEN clear and skips horizontal timing
halving, breaking MST video output.

Similarly, dpu_encoder_needs_periph_flush() calls
msm_dp_needs_periph_flush(), which inspects the SST root connector's
display_info instead of the MST connector, so a YUV420-only mode on an MST
connector would omit the peripheral flush and misconfigure widebus.

[ ... ]

> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c b/drivers/gpu/drm/ms=
m/disp/dpu1/dpu_kms.c
> index 554c61597a50e..f8175319c2db2 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
> @@ -707,6 +707,21 @@ static int _dpu_kms_initialize_displayport(struct dr=
m_device *dev,
>  				return rc;
>  			}
>  		}
> +
> +		for (int stream_id =3D 0; stream_cnt > 1 && stream_id < stream_cnt; st=
ream_id++) {
> +			info.stream_id =3D stream_id;
> +			encoder =3D dpu_encoder_init(dev, DRM_MODE_ENCODER_DPMST, &info);

[Severity: High]
Can the SST encoder and the MST stream 0 encoder be enabled concurrently
on the same dpu_hw_intf?

Both encoders use the same controller_id and stream_id 0, so
dpu_encoder_get_intf() returns the exact same dpu_hw_intf and IRQ slots.
Neither dpu_rm nor atomic_check prevents enabling both on separate CRTCs.

If a compositor enables a new MST connector before disabling a
disconnected SST connector, the second encoder hits WARN_ON(irq_entry->cb)
in dpu_core_irq_register_callback() and clobbers the shared INTF timing.
Disabling either encoder then tears down timing and IRQs for the sibling.

atomic_check should reject concurrent SST and MST activation on the same
DP controller, or dpu_rm should reserve DPU_HW_BLK_INTF.

[Severity: Medium]
Should this loop skip eDP controllers?

msm_dp_get_dt_stream_cnt() returns the raw DT pixel clock count without
checking is_edp, so a multi-stream DP controller with an aux-bus eDP panel
(as allowed on SA8775P, QCS8300, X1E80100, and Glymur) gets spurious
DRM_MODE_ENCODER_DPMST encoders and per-stream panels.

_dpu_kms_drm_obj_init() counts those extra encoders in num_encoders,
inflating max_crtc_count and converting SSPP overlay planes into primary
planes for unused CRTCs.  Returning 1 from msm_dp_get_dt_stream_cnt() when
is_edp is set (or gating MST setup on !is_edp) would avoid this.

[ ... ]

> diff --git a/drivers/gpu/drm/msm/dp/dp_mst_drm.c b/drivers/gpu/drm/msm/dp=
/dp_mst_drm.c
> index 94f1382b09af9..41ac73c38d20b 100644
> --- a/drivers/gpu/drm/msm/dp/dp_mst_drm.c
> +++ b/drivers/gpu/drm/msm/dp/dp_mst_drm.c
> @@ -147,6 +147,26 @@ static int msm_dp_mst_encoder_stream_id(struct msm_d=
p_mst *mst,
>  	return -1;
>  }
> =20
> +int msm_dp_mst_attach_encoder(struct msm_dp *dp_display, unsigned int st=
ream_id,
> +			      struct drm_encoder *encoder)
> +{
> +	struct msm_dp_mst *mst =3D dp_display->msm_dp_mst;
> +	struct msm_dp_panel *dp_panel;
> +
> +	dp_panel =3D msm_dp_display_get_panel(dp_display, stream_id);

[Severity: Medium]
Will each MST dp_panel permanently retain hw_revision =3D=3D 0 here?

msm_dp_display_get_panel() copies dp->panel->hw_revision during KMS init,
before an external DP controller has ever been runtime-resumed.
REG_DP_HW_VERSION is only read later in msm_dp_ctrl_reset() from
msm_dp_display_host_init(), which only updates the SST dp->panel.

With hw_revision stuck at 0, msm_dp_panel_update_sdp() silently skips
writing UPDATE_SDP to MMSS_DP_SDP_CFG3 on DP 1.0/1.1 controllers when
enabling or disabling VSC SDP on MST streams.

> +	if (!dp_panel) {
> +		drm_err(dp_display->drm_dev,
> +			"[MST] failed to allocate panel for stream %d\n", stream_id);
> +		return -ENOMEM;
> +	}
> +
> +	mst->mst_encoders[stream_id].enc =3D encoder;
> +	mst->mst_encoders[stream_id].stream_id =3D stream_id;
> +	mst->mst_encoders[stream_id].dp_panel =3D dp_panel;

[Severity: Medium]
Does this leak the per-stream dp_panel allocations across KMS init retries
or DRM master unbind/rebind?

msm_dp_display_get_panel() allocates each panel with devm_kzalloc_obj()
on the subordinate DP platform device, which outlives DRM master unbind
and failed KMS init attempts.

msm_dp_mst_mgr_destroy() frees mst and drops mst_encoders[i].dp_panel
without releasing those panels, so each retry or rebind leaks one panel
per stream until the DP platform driver is removed.

Allocating them against dp_display->drm_dev or freeing them in
msm_dp_mst_mgr_destroy() would match the MST manager's lifetime.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-msm-dp-mst=
-v10-0-22c4606f51ac@oss.qualcomm.com?part=3D16
