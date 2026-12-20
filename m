Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E33CB606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 14:04:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NPwGzXtF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 22D6010EA82;
	Sun, 20 Dec 2026 14:04:49 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C70C310EA82
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 14:04:42 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id CF9AB60D6A;
 Sun, 20 Dec 2026 14:04:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B4B61F000D9;
 Sun, 20 Dec 2026 14:04:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797775481;
 bh=Bg0kqftV697CwzgqSzyQOEK6OcmBSdvEtmvwldlASx0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=NPwGzXtF5umcEQE9rqXQBupdOXZ4phrxWzD0cJ/d7frP3WU2nm2KjAC/M6DWDQW7Q
 pXg5PkrXTPjtqaT8LoZOo16ueBtKzKlWd+FWMDQNlHVO+KiYerEIoX1zYn2Evoh482
 rNb1LOZuOKBC6+LJs5JB6AGu+HcP4tc/SRHsPGFVKBcmMBRb/dtWQjmDum92H8k5ER
 O3BsK/A4o1+v3XaCQANjg4QAVHnQHq//kGzNECN+8D8hhdAQeq0DqrIO1hOWE8lvJA
 UWqrWhrDivruFfIEhwO2c5cXkIO4rd0hslzbbtYaePAAx1Mnw3AiyUsoTe/FF6UpjK
 GP5ozEUmtZEZw==
Message-ID: <sashiko-outbox-280412@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 13/15] drm/msm/dp: enable DSC for MST streams
To: "Balaji Kalkonda" <balaji.kalkonda@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261220-dp-dsc-v2-mst-v10-v2-13-2b43ad5759f6@oss.qualcomm.com>
References: <20261220-dp-dsc-v2-mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com>
 <20261220-dp-dsc-v2-mst-v10-v2-13-2b43ad5759f6@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 14:04:40 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 16 potential
issues to consider:
- [High] drm/msm/dpu: stale hw_dsc[] entries cause div-by-zero and DSC
  clobber
- [High] drm/msm/dp: gating MST allocation on active causes DSC
  div-by-zero
- [High] drm/msm/dp: peer mode_changed set after plane collection in
  check
- [High] drm/msm/dp: color_mgmt_changed drops live MST DPU DSC
  reservations
- [High] drm/msm/dp: deadlock in msm_dp_mst_stream_enable() error path
- [High] drm/msm/dp: out-of-bounds MMIO in msm_dp_panel_disable_dsc()
- [Medium] drm/msm/dpu: MST enable failure skips disable and leaks
  PM/IRQs/timer
- [Medium] drm/msm/dp: MST enable failure corrupts peer payload slots on
  disable
- [Medium] drm/msm/dp: YUV420 MST wide-bus mismatch between DPU and DP
  controller
- [Medium] drm/msm/dp: skip DSC mode_valid fallback on upstream link
  overflow
- [Medium] drm/msm/dp: mutate non-modeset peer payloads when mst_fec is
  false
- [Medium] drm/msm/dp: prepare_link failure unbalances MST payload
  removal
- [Medium] drm/msm/dp: race on dsc_aux/passthrough_aux during MST enable
- [Medium] drm/msm/dp: unsynchronized concurrent access to
  dp_display->mst_fec
- [Medium] drm/msm/dp: unconditional peer CRTC modesets in MST atomic
  check
- [Low] drm/msm/dp: dead DSC rate stepping contradicts hardcoded 8 bpp
--

commit c7665b42de2391f0d58681b40370f7f9d7e7538d
Author: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>

drm/msm/dp: enable DSC for MST streams

This commit adds Display Stream Compression support for DP MST streams by
reading endpoint and branch DSC capabilities, tracking per-stream modes in
connector atomic state, and coordinating payload and DSC encoder budgets
across active MST peers.  It also programs sink decompression and branch
pass-through paths during stream enable and teardown.

> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c b/drivers/gpu/dr=
m/msm/disp/dpu1/dpu_encoder.c
> index 62b061f6379b4..a0ed5b5806e2d 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
> @@ -2795,15 +2795,20 @@ static const struct drm_encoder_helper_funcs dpu_=
encoder_helper_funcs =3D {
>  static void dpu_encoder_mst_atomic_enable(struct drm_encoder *enc,
>  				      struct drm_atomic_commit *state)
>  {
> -	msm_dp_mst_stream_enable(enc, state);
> +	if (msm_dp_mst_stream_enable(enc, state))
> +		return;
> +
>  	dpu_encoder_virt_atomic_enable(enc, state);
>  }
> =20
>  static void dpu_encoder_mst_atomic_disable(struct drm_encoder *enc,
>  				       struct drm_atomic_commit *state)
>  {
> +	struct dpu_encoder_virt *dpu_enc =3D to_dpu_encoder_virt(enc);
> +
>  	msm_dp_mst_stream_disable(enc, state);
> -	dpu_encoder_virt_atomic_disable(enc, state);
> +	if (dpu_enc->enabled)
> +		dpu_encoder_virt_atomic_disable(enc, state);
>  	msm_dp_mst_stream_post_disable(enc, state);
>  }

[Severity: Medium]
Can an early return from dpu_encoder_mst_atomic_enable() leak DPU runtime
PM, IRQs, and frame_done_timer?

Because atomic_enable returns void, the commit still proceeds into
dpu_kms_flush_commit() -> dpu_crtc_commit_kickoff().  Since
dpu_encoder_is_valid_for_commit() always returns true for
DRM_MODE_ENCODER_DPMST, dpu_encoder_prepare_for_kickoff() runs
dpu_encoder_resource_control(DPU_ENC_RC_EVENT_KICKOFF) from
DPU_ENC_RC_STATE_OFF, taking pm_runtime_get_sync(), registering VSYNC and
UNDERRUN IRQs, and arming frame_done_timer.

When the encoder is later disabled, dpu_enc->enabled is still false, so
dpu_encoder_mst_atomic_disable() skips dpu_encoder_virt_atomic_disable()
and never sends DPU_ENC_RC_EVENT_STOP or calls timer_delete_sync().

> diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp=
/dp_display.c
> index e88972d5c213c..8ebecbd082ee4 100644
> --- a/drivers/gpu/drm/msm/dp/dp_display.c
> +++ b/drivers/gpu/drm/msm/dp/dp_display.c

[ ... ]

> @@ -1798,6 +1804,9 @@ bool msm_dp_wide_bus_available(const struct msm_dp =
*msm_dp_display)
> =20
>  	dp =3D container_of(msm_dp_display, struct msm_dp_display_private, msm_=
dp_display);
> =20
> +	if (msm_dp_display->mst_active)
> +		return dp->wide_bus_supported;
> +
>  	if (dp->panel->msm_dp_mode.out_fmt_is_yuv_420)
>  		return false;
> =20
> @@ -1886,6 +1895,7 @@ int msm_dp_display_set_mode_helper(struct msm_dp *m=
sm_dp_display,
>  	struct drm_crtc *crtc;
>  	struct drm_crtc_state *crtc_state;
>  	struct msm_dp_display_mode mode;
> +	const struct msm_dp_display_mode *mst_mode;
>  	struct msm_dp_display_private *dp;
>  	int ret;
> =20
> @@ -1904,6 +1914,14 @@ int msm_dp_display_set_mode_helper(struct msm_dp *=
msm_dp_display,
>  		return 0;
>  	}
> =20
> +	mst_mode =3D msm_dp_mst_get_mode(msm_dp_display, drm_encoder, state);
> +	if (mst_mode) {
> +		msm_dp_panel->msm_dp_mode =3D *mst_mode;
> +		dp->ctrl->wide_bus_en =3D dp->wide_bus_supported &&
> +			!mst_mode->out_fmt_is_yuv_420;
> +		return 0;
> +	}

[Severity: Medium]
Does a YUV420 MST stream create a wide-bus mismatch between DPU and the DP
controller here?

msm_dp_wide_bus_available() returns dp->wide_bus_supported unconditionally
when mst_active is set, while msm_dp_display_set_mode_helper() clears the
controller-wide dp->ctrl->wide_bus_en when mst_mode->out_fmt_is_yuv_420 is
true.  On a YUV420-only mode, DPU halves horizontal timings once for YUV420
in dpu_encoder_phys_vid_setup_timing_engine() and a second time for wide
bus in drm_mode_to_intf_timing_params(), while DP programs 32-bit
non-wide-bus.

Clearing the shared dp->ctrl->wide_bus_en also causes peer DSC MST streams
on the same controller to fail with -ENOSPC in msm_dp_ctrl_on_stream().

> diff --git a/drivers/gpu/drm/msm/dp/dp_drm.c b/drivers/gpu/drm/msm/dp/dp_=
drm.c
> index cef3eb3f2888d..da2869ef7c1eb 100644
> --- a/drivers/gpu/drm/msm/dp/dp_drm.c
> +++ b/drivers/gpu/drm/msm/dp/dp_drm.c

[ ... ]

> @@ -108,11 +109,26 @@ msm_dp_get_dsc_config(struct msm_dp *dp, struct drm=
_encoder *encoder,
>  		      u32 *extra_pclk)
>  {
>  	struct msm_dp_display_mode mode;
> +	const struct msm_dp_display_mode *mst_mode;
> =20
>  	if (num_encoders)
>  		*num_encoders =3D 0;
>  	if (extra_pclk)
>  		*extra_pclk =3D 0;
> +	if (dp && !dp->is_edp && dp->bridge && state &&
> +	    dp->bridge->encoder !=3D encoder) {
> +		mst_mode =3D msm_dp_mst_get_mode(dp, encoder, state);
> +		if (!mst_mode || !mst_mode->dsc_enabled)
> +			return false;
> +		if (dsc)
> +			*dsc =3D mst_mode->dsc;
> +		if (num_encoders)
> +			*num_encoders =3D mst_mode->dsc_num_encoders;
> +		if (extra_pclk)
> +			*extra_pclk =3D mst_mode->dsc_extra_pclk;
> +		return true;
> +	}

[Severity: High]
Can decreasing the dynamic MST DSC count across modesets trigger a
divide-by-zero or clobber a peer stream's DSC block due to stale
dpu_enc->hw_dsc[] pointers?

dpu_encoder_virt_atomic_mode_set() clears unused dpu_enc->hw_pp[] slots to
NULL, but leaves dpu_enc->hw_dsc[num_dsc..] populated from earlier modesets:

drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c:dpu_encoder_virt_atomic_mode_se=
t() {
	...
	for (i =3D 0; i < num_dsc; i++) {
		dpu_enc->hw_dsc[i] =3D to_dpu_hw_dsc(hw_dsc[i]);
		dsc_mask |=3D BIT(dpu_enc->hw_dsc[i]->idx - DSC_0);
	}
	...
}

When an MST encoder transitions from 2 DSC blocks to a 1-DSC 1-slice mode,
dpu_encoder_use_dsc_merge() counts the stale hw_dsc[1] and enables
DSC_MODE_MULTIPLEX, causing dpu_hw_dsc_config_1_2() to halve slice_count to
0 and divide by zero in _dsc_calc_output_buf_max_addr().

On 2-LM modes, stale hw_dsc[1] also causes dpu_encoder_prep_dsc() and
dpu_encoder_unprep_dsc() to reprogram and tear down a DSC block reassigned
to an active peer MST stream, and disables 3D merge when switching to a
0-DSC uncompressed mode.  Clearing dpu_enc->hw_dsc[i] for i >=3D num_dsc in
dpu_encoder_virt_atomic_mode_set() should avoid this.

> diff --git a/drivers/gpu/drm/msm/dp/dp_mst_drm.c b/drivers/gpu/drm/msm/dp=
/dp_mst_drm.c
> index 99516ae6e6456..4cbf569d354b0 100644
> --- a/drivers/gpu/drm/msm/dp/dp_mst_drm.c
> +++ b/drivers/gpu/drm/msm/dp/dp_mst_drm.c

[ ... ]

> @@ -110,6 +121,58 @@ static const struct drm_connector_funcs msm_dp_drm_m=
st_connector_funcs =3D {
>  	.atomic_destroy_state =3D msm_dp_mst_connector_destroy_state,
>  };
> =20
> +static void msm_dp_mst_read_dsc_caps(struct msm_dp_mst_connector *mst_co=
nn)
> +{
> +	struct drm_dp_aux *aux;
> +	u8 dpcd[DP_RECEIVER_CAP_SIZE];
> +
> +	mst_conn->dsc_aux =3D NULL;
> +	mst_conn->mst_port->passthrough_aux =3D NULL;
> +	memset(mst_conn->dsc_dpcd, 0, sizeof(mst_conn->dsc_dpcd));
> +	memset(mst_conn->dsc_branch_caps, 0, sizeof(mst_conn->dsc_branch_caps));
> +	if (!mst_conn->dp_mst->msm_dp->mst_fec)
> +		return;
> +
> +	aux =3D drm_dp_mst_dsc_aux_for_port(mst_conn->mst_port);

[Severity: Medium]
Is there a data race on mst_conn->dsc_aux and port->passthrough_aux between
connector probing and a non-blocking MST stream enable?

msm_dp_mst_connector_get_modes() calls msm_dp_mst_read_dsc_caps() under
mode_config.mutex and connection_mutex without holding mst->mst_lock, while
non-blocking commit_work runs msm_dp_mst_stream_enable() under
mst->mst_lock only:

CPU0 (probe)                        CPU1 (commit_work)
msm_dp_mst_connector_get_modes()
  msm_dp_mst_read_dsc_caps()
    mst_conn->dsc_aux =3D NULL;
    mst_port->passthrough_aux =3D NULL;
    drm_dp_mst_dsc_aux_for_port()
      /* sleeping remote AUX */
                                    msm_dp_mst_stream_enable()
                                      lock(&mst->mst_lock)
                                      mst_enc->dsc_aux =3D mst_conn->dsc_au=
x;
                                      msm_dp_mst_set_decompression()
                                        if (!aux)  <-- returns -EOPNOTSUPP

If commit_work reads a transiently NULL dsc_aux, stream enable aborts with
-EOPNOTSUPP after atomic_check succeeded; if it reads a transiently NULL
passthrough_aux, DP_DSC_PASSTHROUGH_EN is skipped on the upstream branch.

> +const struct msm_dp_display_mode *
> +msm_dp_mst_get_mode(struct msm_dp *dp, struct drm_encoder *encoder,
> +		    const struct drm_atomic_commit *state)
> +{
> +	struct drm_connector *connector;
> +	struct drm_connector_state *conn_state;
> +
> +	connector =3D drm_atomic_get_new_connector_for_encoder(state, encoder);
> +	if (!connector || connector->funcs !=3D &msm_dp_drm_mst_connector_funcs=
 ||
> +	    to_dp_mst_connector(connector)->dp_mst !=3D dp->msm_dp_mst)
> +		return NULL;
> +
> +	conn_state =3D drm_atomic_get_new_connector_state(state, connector);
> +
> +	return conn_state ? &to_dp_mst_state(conn_state)->mode : NULL;
> +}

[Severity: High]
Can a non-modeset GAMMA_LUT update drop a live MST stream's DPU DSC
reservations because msm_dp_mst_get_mode() returns NULL when the connector
is absent from state?

Updating GAMMA_LUT sets crtc_state->color_mgmt_changed without triggering a
modeset, so drm_atomic_helper_check_modeset() does not add the MST
connector to state.  dpu_crtc_atomic_check() still calls
dpu_crtc_assign_resources() -> dpu_rm_release() ->
dpu_encoder_update_topology() -> msm_dp_get_dsc_config() ->
msm_dp_mst_get_mode(), which returns NULL and reports 0 DSC encoders.

DPU then releases the active stream's DSC hardware blocks in
dpu_global_state while the CRTC keeps scanning out with DSC, allowing
another CRTC to claim and clobber the live DSC blocks.

[ ... ]

> @@ -178,14 +246,15 @@ static enum drm_mode_status msm_dp_mst_connector_mo=
de_valid(struct drm_connector
> =20
>  	if (required_pbn > mst_port->full_pbn) {
>  		drm_dbg_dp(dp_display->drm_dev, "mode:%s not supported.\n", mode->name=
);
> +		*try_dsc =3D true;
>  		return MODE_CLOCK_HIGH;
>  	}
> =20
>  	return msm_dp_display_mode_valid(dp_display, &connector->display_info, =
mode);
>  }

[Severity: Medium]
Should *try_dsc also be tried when msm_dp_display_mode_valid() rejects a
mode for exceeding the upstream physical DP link?

When a mode fits the downstream port's full_pbn (for example on a 4-lane
dock port) but exceeds a narrower upstream host link (such as 2-lane HBR2
DP Alt Mode), required_pbn <=3D mst_port->full_pbn leaves *try_dsc false.
msm_dp_display_mode_valid() then fails with MODE_BAD because
msm_dp_display_can_use_dsc() returns false while dp->mst_active is true, so
msm_dp_mst_connector_mode_valid() prunes the mode without calling
msm_dp_mst_connector_dsc_mode_valid().

[ ... ]

> +static int msm_dp_mst_next_dsc(struct msm_dp_mst_connector *mst_conn,
> +			       unsigned int max_bpc, int stream_id,
> +			       const struct msm_dp_link_info *link_info,
> +			       struct msm_dp_display_mode *mode)
> +{
> +	struct msm_dp_mst *mst =3D mst_conn->dp_mst;
> +	struct msm_dp_panel sink =3D {
> +		.link_info =3D *link_info,
> +		.fec_capability =3D DP_FEC_CAPABLE,
> +		.stream_id =3D stream_id,
> +	};
> +	unsigned int max_bpp;
> +	int ret;
> +
> +	if (!mst_conn->dsc_aux || !mst->msm_dp->mst_fec || stream_id < 0)
> +		return -EOPNOTSUPP;
> +
> +	max_bpp =3D mode->dsc_enabled ?
> +		(mode->dsc.bits_per_pixel >> 4) - 1 : 15;

[Severity: Low]
Is the DSC target-rate stepping here dead code, and does the commit message
need to be updated to match?

The commit message says to "lower eligible DSC target rates until the
complete topology fits", and this computes max_bpp =3D 7 when dsc_enabled is
already true.  However, msm_dp_dsc_prepare_bpp() only supports the single
hardcoded MSM_DP_DSC_TGT_BPP (8 bpp) and returns -ENOSPC for any
max_bpp < 8, so a second compressed rate can never be selected.

[ ... ]

> +static int msm_dp_mst_connector_atomic_check(struct drm_connector *conne=
ctor,
> +					     struct drm_atomic_commit *state)
> +{
> +	struct msm_dp_mst_connector *mst_conn =3D to_dp_mst_connector(connector=
);
> +	struct msm_dp_mst *mst =3D mst_conn->dp_mst;
> +	struct drm_connector_state *conn_state;
> +	struct drm_connector_state *old_conn_state;
> +	struct drm_crtc_state *crtc_state;
> +	struct drm_dp_mst_topology_state *mst_state;
> +	struct drm_dp_mst_atomic_payload *payload;
> +
> +	if (!mst->msm_dp->mst_fec)
> +		return msm_dp_mst_connector_atomic_check_raw(connector, state);
> +
> +	conn_state =3D drm_atomic_get_new_connector_state(state, connector);
> +	old_conn_state =3D drm_atomic_get_old_connector_state(state, connector);
> +	if (!conn_state->crtc && !old_conn_state->crtc)
> +		return msm_dp_mst_connector_atomic_check_raw(connector, state);
> +
> +	crtc_state =3D conn_state->crtc ?
> +		drm_atomic_get_new_crtc_state(state, conn_state->crtc) : NULL;
> +	if (!crtc_state || drm_atomic_crtc_needs_modeset(crtc_state)) {
> +		mst_state =3D drm_atomic_get_mst_topology_state(state, &mst->mst_mgr);
> +		if (IS_ERR(mst_state))
> +			return PTR_ERR(mst_state);
> +
> +		/* DSC decisions share the topology budget, so recheck active peers. */
> +		list_for_each_entry(payload, &mst_state->payloads, next) {
> +			struct drm_connector *payload_connector =3D payload->port->connector;
> +
> +			if (!payload_connector)
> +				continue;
> +
> +			conn_state =3D drm_atomic_get_connector_state(state, payload_connecto=
r);
> +			if (IS_ERR(conn_state))
> +				return PTR_ERR(conn_state);
> +			if (!conn_state->crtc)
> +				continue;
> +
> +			crtc_state =3D drm_atomic_get_crtc_state(state, conn_state->crtc);
> +			if (IS_ERR(crtc_state))
> +				return PTR_ERR(crtc_state);
> +			crtc_state->mode_changed =3D true;
> +		}
> +	}
> +
> +	return msm_dp_mst_connector_atomic_check_raw(connector, state);
> +}

[Severity: High]
Can setting crtc_state->mode_changed =3D true on peer CRTCs here leave their
planes out of the atomic state?

On a CRTC-only modeset of MST CRTC1, drm_atomic_helper_check_modeset() adds
conn1 in its CRTC loop after drm_atomic_add_affected_planes() has already
run for existing CRTCs, and then invokes msm_dp_mst_connector_atomic_check()
for conn1 in the final connector loop.  Pulling in peer CRTC0 and setting
mode_changed =3D true there never calls drm_atomic_add_affected_planes() for
CRTC0.

As a result, dpu_crtc_atomic_check() reallocates mixers, CTLs, and DSCs for
CRTC0 while skipping dpu_crtc_reassign_planes(), and the full CRTC0
disable/enable clears CTL blendstages without drm_atomic_helper_commit_plan=
es()
reprogramming CRTC0's planes, leaving the peer display blank or corrupted.

[Severity: Medium]
Does forcing mode_changed =3D true on every active peer CRTC here cause
unnecessary full modesets and blanking on unaffected MST monitors?

Because msm_dp_mst_display_set_mgr_state() sets mst_fec on all FEC-capable
hubs for DSC+widebus SoCs even when no stream uses DSC, any single-stream
modeset, DPMS toggle, or disable tears down and re-enables every active
peer monitor, incurring DPU resource reallocation and synchronous
drm_dp_check_act_status() AUX polling stalls.  It also causes mode_fixup()
to invoke msm_dp_mst_stream_atomic_check() N times per commit, rerunning
the full topology-wide allocation loop on each call.

[ ... ]

> @@ -301,25 +705,31 @@ void msm_dp_mst_stream_enable(struct drm_encoder *e=
ncoder,
> =20
>  	drm_connector_get(connector);
>  	panel->connector =3D connector;
> +	conn_state =3D drm_atomic_get_new_connector_state(state, connector);
> +	mst_state_data =3D to_dp_mst_state(conn_state);
> +	panel->link_info =3D mst_state_data->link_info;
> +	mst_enc->dsc_aux =3D mst_conn->dsc_aux;
> +	mst_enc->passthrough_aux =3D port->passthrough_aux;
> =20
> -	rc =3D msm_dp_display_set_mode_helper(dp_display, state, encoder, panel,
> -					mst_conn_state->bpp);
> +	rc =3D msm_dp_display_set_mode_helper(dp_display, state, encoder, panel=
, 0);
>  	if (rc) {
>  		drm_err(dp_display->drm_dev,
>  			"[MST] stream:%u set_mode failed rc=3D%d\n", panel->stream_id, rc);
> -		return;
> +		goto fail;
>  	}
> =20
>  	rc =3D msm_dp_display_prepare_link(dp_display);
> -	if (rc)
> +	if (rc) {
>  		drm_err(dp_display->drm_dev,
>  			"[MST] stream:%u prepare_link failed rc=3D%d\n", panel->stream_id, rc=
);
> +		goto fail;
> +	}

[Severity: Medium]
If msm_dp_display_prepare_link() fails and jumps to fail before
drm_dp_add_payload_part1(), can the subsequent disable corrupt active peer
payloads' vc_start_slot?

Leaving payload->vc_start_slot at -1 means that when
msm_dp_mst_stream_disable() unconditionally calls
drm_dp_remove_payload_part2(), every active peer payload satisfies
pos->vc_start_slot > new_payload->vc_start_slot (-1) and has
old_payload->time_slots subtracted from its vc_start_slot.

>  	drm_dp_mst_update_slots(mst_state, DP_CAP_ANSI_8B10B);
> =20
> -	rc |=3D drm_dp_add_payload_part1(&mst->mst_mgr, mst_state, payload);
> +	rc =3D drm_dp_add_payload_part1(&mst->mst_mgr, mst_state, payload);
>  	if (rc)
> -		return;
> +		goto fail;

[Severity: Medium]
On that same prepare_link failure path where drm_dp_add_payload_part1() is
skipped, does msm_dp_mst_stream_disable() unbalance the topology manager's
slot accounting?

Because atomic_enable returns void and fail: marks the connector
DRM_MODE_LINK_STATUS_BAD, userspace will disable the stream;
drm_dp_remove_payload_part2() then unconditionally decrements
mgr->payload_count and subtracts old_payload->time_slots from
mgr->next_start_slot even though drm_dp_add_payload_part1() never
incremented them, underflowing both counters.

[ ... ]

>  	rc =3D msm_dp_display_enable_helper(dp_display, panel, slots);
>  	if (rc)
> -		return;
> +		goto fail;

[Severity: High]
Does enabling an uncompressed DP_STREAM_2 or DP_STREAM_3 stream cause an
out-of-bounds MMIO access in msm_dp_panel_disable_dsc()?

msm_dp_display_enable_helper() -> msm_dp_ctrl_on_stream() calls
msm_dp_panel_config_dsc() unconditionally for every MST stream.  In
msm_dp_panel_config_dsc() (added in commit "drm/msm/dp: program the DSC PPS
and data transfer offset"), the !enable branch runs before the
stream_id > DP_STREAM_1 check:

drivers/gpu/drm/msm/dp/dp_panel.c:msm_dp_panel_config_dsc() {
	...
	if (!enable) {
		msm_dp_panel_disable_dsc(panel);
		return;
	}
	if (WARN_ON_ONCE(msm_dp_panel->stream_id > DP_STREAM_1))
		return;
	...
}

Because msm_dp_stream_reg() does not remap MMSS_DP_FLUSH (0x2f8) or
REG_DP_COMPRESSION_MODE_CTRL (0x180) for DP_STREAM_2 or DP_STREAM_3,
msm_dp_panel_disable_dsc() reads and writes offset 0x2f8 past the 0x23c
byte mst2link and mst3link MMIO windows on 4-stream SoCs, which can trigger
a bus error or SError.

> +fail:
> +	msm_dp_mst_set_decompression(mst, mst_enc, false);
> +	drm_connector_set_link_status_property(connector, DRM_MODE_LINK_STATUS_=
BAD);
> +	msm_dp_display_unprepare(dp_display);
> +	drm_err(dp_display->drm_dev, "MST stream %u enable failed: %d\n",
> +		panel->stream_id, rc);
> +
> +	return rc;
>  }

[Severity: High]
Does calling drm_connector_set_link_status_property() here deadlock on
dev->mode_config.connection_mutex?

On a synchronous atomic commit, drm_mode_atomic_ioctl() holds
connection_mutex across drm_atomic_helper_commit() -> commit_tail() ->
msm_dp_mst_stream_enable().  drm_connector_set_link_status_property() then
calls drm_modeset_lock(&dev->mode_config.connection_mutex, NULL), which is
non-reentrant and immediately self-deadlocks (the same call also exists in
msm_dp_display_enable_helper()).

With a concurrent non-blocking commit (where commit_work runs without
connection_mutex), this also creates an ABBA lock-order inversion:

CPU0 (synchronous commit)           CPU1 (non-blocking commit_work)
----                                ----
lock(&dev->mode_config.connection_mutex)
                                    lock(&mst->mst_lock)
lock(&mst->mst_lock)
                                    lock(&dev->mode_config.connection_mutex)

 *** DEADLOCK ***

CPU0: drm_mode_atomic_ioctl() -> ... -> msm_dp_mst_stream_enable()
CPU1: commit_work() -> msm_dp_mst_stream_enable() ->
      drm_connector_set_link_status_property()

[ ... ]

> @@ -422,38 +850,179 @@ int msm_dp_mst_stream_atomic_check(struct drm_enco=
der *enc,
>  				   struct drm_connector_state *conn_state)
>  {
>  	struct msm_dp_mst_connector *mst_conn =3D to_dp_mst_connector(conn_stat=
e->connector);
> -	struct msm_dp_mst_connector_state *mst_conn_state =3D
> -		to_msm_dp_mst_connector_state(conn_state);
>  	struct msm_dp_mst *mst =3D mst_conn->dp_mst;
> +	struct drm_atomic_commit *state =3D crtc_state->state;
>  	struct drm_dp_mst_topology_state *mst_state;
> -	u32 bpp, max_bpp;
> -	int rc;
> +	struct drm_dp_mst_port *failing_port;
> +	struct drm_connector *connector;
> +	struct drm_connector_state *peer_state, *best;
> +	struct msm_dp_display_mode candidate, selected;
> +	struct msm_dp_link_info link_info;
> +	int i, ret, saving, best_saving, stream_id;
> =20
> -	if (!conn_state->crtc)
> +	if (!conn_state->crtc || !crtc_state->active ||
> +	    !drm_atomic_crtc_needs_modeset(crtc_state))
>  		return 0;

[Severity: High]
Can gating MST allocation on !crtc_state->active (and !peer_crtc->active
below and in msm_dp_mst_dsc_resources_fit()) cause a divide-by-zero on
DPMS-ON or wedge CRTC disable?

On an enable=3Dtrue, active=3Dfalse commit for a DSC mode, this early return
skips payload creation and leaves dsc_enabled false, so
dpu_crtc_assign_resources() reserves 0 DPU DSC blocks.  A subsequent
DPMS-ON commit (active_changed only) then sets dsc_enabled =3D true while
dpu_crtc_atomic_check() skips resource reallocation, causing
dpu_encoder_prep_dsc() to divide by num_dsc =3D=3D 0.

If that enable=3Dtrue, active=3Dfalse CRTC is instead disabled,
drm_dp_atomic_release_time_slots() hits WARN_ON(!payload) and returns
-EINVAL.  Skipping !peer_crtc->active peers also allows overcommitting DPU
DSC encoders and branch throughput against DPMS-OFF peers that still hold
their reservations.

> +	/* Allocate raw modes first, then add compression only when required. */
> +	for_each_new_connector_in_state(state, connector, peer_state, i) {
> +		struct msm_dp_mst_connector_state *peer_mst_state;
> +		struct drm_crtc_state *peer_crtc;
> +		struct msm_dp_display_mode *mode;
> +
> +		if (!peer_state->crtc ||
> +		    connector->funcs !=3D &msm_dp_drm_mst_connector_funcs ||
> +		    to_dp_mst_connector(connector)->dp_mst !=3D mst)
> +			continue;
> +
> +		peer_crtc =3D drm_atomic_get_new_crtc_state(state, peer_state->crtc);
> +		if (!peer_crtc || !peer_crtc->active)
> +			continue;
> +
> +		peer_mst_state =3D to_dp_mst_state(peer_state);
> +		peer_mst_state->link_info =3D link_info;
> +		mode =3D &peer_mst_state->mode;

[Severity: Medium]
When mst_fec is false, can this loop mutate mode and payload->time_slots
for an active peer connector whose CRTC is not undergoing a modeset?

When !mst_fec, msm_dp_mst_connector_atomic_check() returns early without
setting mode_changed =3D true on peer CRTCs.  If an atomic commit modesets
one MST stream while also including an active non-modeset peer connector in
state, this loop (and the reduction loop below) overwrites the peer's mode
and calls msm_dp_mst_allocate() without checking
drm_atomic_crtc_needs_modeset(peer_crtc), desynchronizing mst_state from
the live stream and hub VC payload table.

[ ... ]

> @@ -496,11 +1065,18 @@ int msm_dp_mst_display_set_mgr_state(struct msm_dp=
 *dp_display, bool state)
>  {
>  	struct msm_dp_mst *mst =3D dp_display->msm_dp_mst;
>  	int rc;
> +	bool mst_fec;
> +
> +	mst_fec =3D state && drm_dp_sink_supports_fec(mst->panel->fec_capabilit=
y) &&
> +		dp_display->dsc_caps.num_encoders &&
> +		msm_dp_wide_bus_available(dp_display);
> +	dp_display->mst_fec =3D mst_fec;

[Severity: Medium]
Is dp_display->mst_fec accessed without a common lock between HPD
plug/unplug and atomic_check or stream enable?

msm_dp_mst_display_set_mgr_state() writes dp_display->mst_fec under
dp->plugged_lock only, while atomic_check readers such as
msm_dp_mst_mode_pbn() hold only modeset locks and
msm_dp_display_prepare_link() holds only mst->mst_lock:

CPU0 (HPD unplug)                   CPU1 (atomic_check)
msm_dp_hpd_unplug_handle()
  lock(&dp->plugged_lock)
  msm_dp_mst_display_set_mgr_state()
                                    msm_dp_mst_stream_atomic_check()
                                      msm_dp_mst_mode_pbn() /* sees true */
    dp_display->mst_fec =3D false;
                                      msm_dp_mst_mode_pbn() /* sees false */
                                        <-- inconsistent PBN across peers

The same race lets msm_dp_display_prepare_link() program
dp->ctrl->mst_fec =3D false for a stream whose bandwidth was allocated
assuming FEC.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-dp-dsc-v2-=
mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com?part=3D13
