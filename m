Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 728B8606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 13:57:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eBjcsQ+S
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CB63F10EA5A;
	Sun, 20 Dec 2026 13:57:17 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9F8CD10EA81
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 13:57:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 853D743861;
 Sun, 20 Dec 2026 13:57:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E3B11F000D9;
 Sun, 20 Dec 2026 13:57:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797775031;
 bh=NyKorc4BhXiOA5JMzo5oCKeHRbV8s1mRQ55IYfuiLDM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=eBjcsQ+Shb1X/y47Fueqh612hbEST78FrhPzsu40ITHqC3yWT4jw9tcInswb0Oh3+
 Ri0uIhzWq07cbll0hXwShtLrm6grnh8nQLuXBKpeQ6WYw45VL3ZzhCARq0flb+Zjd6
 jvHeSe75z9FqJpjMpeGTmLOmfPLQeI7IlIIm7rjcy0fD7bgDCPunnKPu7Bxzr1jU2s
 mxefaHmBI8lUODmipn85qW7c5MGT0vCSqwXeCBBZMG0hZMLDS8V/5Kbgr/HBUsDrvB
 ZaqLBN0c2NUYKSvdPQZZUM36bzvHkIaeu4SIX+J8r+XpI4tCISWCcxztbzx9yDDaSJ
 VR5b1LY2VScYA==
Message-ID: <sashiko-outbox-280406@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 09/15] drm/msm/dpu: derive DP DSC state from the
 atomic commit
To: "Balaji Kalkonda" <balaji.kalkonda@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261220-dp-dsc-v2-mst-v10-v2-9-2b43ad5759f6@oss.qualcomm.com>
References: <20261220-dp-dsc-v2-mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com>
 <20261220-dp-dsc-v2-mst-v10-v2-9-2b43ad5759f6@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 13:57:10 +0000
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

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] drm/msm/dpu: color_mgmt_changed commits drop DP DSC
  reservations
- [High] drm/msm/dpu: stale hw_dsc[] pointers cause divide-by-zero on DP
  DSC
- [High] drm/msm/dpu: incompatible DP DSC 1.2 config enabled on DPU
  5.x/6.x DSC 1.1
- [High] drm/msm/dpu: DP DSC re-derivation diverges across link training
  and DPMS
- [Medium] drm/msm/dpu: premature DP DSC activation breaks bisectability
- [Medium] drm/msm/dp: swallowed mode build errors cause late pre_enable
  failure
- [Medium] drm/msm/dp: msm_dp_display_get_atomic_mode() races with HPD
  and link training
- [Low] drm/msm/dpu: unlocked read of dpu_enc->dsc in
  dpu_encoder_update_topology()
--

commit 22b24a8c41e9c394d5dac7fddff9a97c297f4f7a
Author: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>

drm/msm/dpu: derive DP DSC state from the atomic commit

This commit derives a caller-owned DP display mode from the connector and
CRTC state in the atomic commit and uses it when updating DPU topology,
publishing the active DP panel mode, and populating encoder-owned DSC
storage during atomic enable.

> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c b/drivers/gpu/dr=
m/msm/disp/dpu1/dpu_encoder.c
> index edf30d7d3d169..7d3893cf6cb77 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c

[ ... ]

> @@ -649,6 +653,8 @@ struct drm_dsc_config *dpu_encoder_get_dsc_config(str=
uct drm_encoder *drm_enc)
> =20
>  	if (dpu_enc->disp_info.intf_type =3D=3D INTF_DSI)
>  		return msm_dsi_get_dsc_config(priv->kms->dsi[index]);
> +	if (dpu_enc->disp_info.intf_type =3D=3D INTF_DP)
> +		return dpu_enc->dsc;
> =20
>  	return NULL;
>  }
> @@ -674,6 +680,13 @@ void dpu_encoder_update_topology(struct drm_encoder =
*drm_enc,
>  			topology->num_intf++;
> =20
>  	dsc =3D dpu_encoder_get_dsc_config(drm_enc);
> +	if (disp_info->intf_type =3D=3D INTF_DP) {
> +		unsigned int index =3D disp_info->h_tile_instance[0];
> +
> +		msm_dp_get_dsc_config(priv->kms->dp[index], drm_enc, state, NULL,
> +				      &topology->num_dsc, NULL);
> +		dsc =3D NULL;
> +	}
> =20
>  	/* We only support 2 DSC mode (with 2 LM and 1 INTF) */
>  	if (dsc) {

[Severity: Low]
Does calling dpu_encoder_get_dsc_config() before checking for INTF_DP create
a data race on dpu_enc->dsc?

dpu_encoder_update_topology() runs during atomic_check without
dpu_enc->enc_lock, while nonblocking commit_work updates dpu_enc->dsc under
enc_lock in dpu_encoder_virt_atomic_enable() and
dpu_encoder_helper_phys_cleanup().  Because the DP branch immediately sets
dsc =3D NULL anyway, moving dpu_encoder_get_dsc_config() into an else branch
for non-DP interfaces avoids the unlocked read.

[Severity: High]
Can color_mgmt_changed commits drop active DP DSC reservations here?

dpu_crtc_atomic_check() calls dpu_crtc_assign_resources() whenever
color_mgmt_changed is set, such as a GAMMA_LUT update or replacing a
non-NULL CTM blob.  Because drm_atomic_crtc_needs_modeset() is false,
drm_atomic_helper_check_modeset() does not add the DP connector to state.

dpu_crtc_assign_resources() releases the CRTC's blocks via dpu_rm_release()
and then calls dpu_encoder_update_topology() -> msm_dp_get_dsc_config() ->
msm_dp_display_get_atomic_mode(), where
drm_atomic_get_new_connector_for_encoder() returns NULL and topology->num_d=
sc
is reset to 0.  dpu_rm_reserve() then succeeds with 0 DSC blocks while the
live DP encoder keeps driving its existing hw_dsc[] blocks, allowing another
CRTC to reserve and reprogram them.

[Severity: High]
Can dynamic DP topology->num_dsc changes leave stale pointers in
dpu_enc->hw_dsc[] and trigger a divide-by-zero?

dpu_encoder_virt_atomic_mode_set() populates dpu_enc->hw_dsc[0..num_dsc - 1]
but never clears remaining slots to NULL when num_dsc shrinks across DP
modesets.  Switching from a 2-DSC mode to a 1-DSC 1-slice mode leaves a
stale hw_dsc[1] entry, causing dpu_encoder_use_dsc_merge() to return true
and set DSC_MODE_MULTIPLEX.

In dpu_hw_dsc_config_1_2(), num_active_slice_per_enc =3D dsc->slice_count /=
 2
then evaluates to 0 and _dsc_calc_output_buf_max_addr() executes 2400 / 0.
Switching from a 2-DSC mode to an uncompressed dual-LM mode also leaves
stale hw_dsc[] pointers that make dpu_encoder_use_dsc_merge() return true,
breaking 3D merge in dpu_encoder_helper_get_3d_blend_mode().  Clearing
unused dpu_enc->hw_dsc[i] entries to NULL (matching hw_pp[]) would prevent
this.

> @@ -1341,12 +1354,26 @@ static void dpu_encoder_virt_atomic_enable(struct=
 drm_encoder *drm_enc,
>  	struct drm_display_mode *cur_mode =3D NULL;
> =20
>  	dpu_enc =3D to_dpu_encoder_virt(drm_enc);
> -	dpu_enc->dsc =3D dpu_encoder_get_dsc_config(drm_enc);
> =20
>  	atomic_set(&dpu_enc->frame_done_timeout_cnt, 0);
> =20
>  	mutex_lock(&dpu_enc->enc_lock);
> =20
> +	if (dpu_enc->disp_info.intf_type =3D=3D INTF_DP) {
> +		struct msm_drm_private *priv =3D drm_enc->dev->dev_private;
> +		unsigned int index =3D dpu_enc->disp_info.h_tile_instance[0];
> +
> +		if (msm_dp_get_dsc_config(priv->kms->dp[index],
> +					  drm_enc, state, &dpu_enc->dp_dsc,
> +					  NULL, &dpu_enc->dp_dsc_extra_pclk)) {
> +			dpu_enc->dsc =3D &dpu_enc->dp_dsc;
> +		} else {
> +			dpu_enc->dsc =3D NULL;
> +		}
> +	} else {
> +		dpu_enc->dsc =3D dpu_encoder_get_dsc_config(drm_enc);
> +	}
> +
>  	dpu_enc->commit_done_timedout =3D false;
> =20
>  	dpu_enc->connector =3D drm_atomic_get_new_connector_for_encoder(state, =
drm_enc);

[Severity: Medium]
Does activating dpu_enc->dsc here (and publishing mode.dsc_enabled in
msm_dp_display_set_mode_helper()) break git bisect for DSC-capable DP
monitors?

At this commit, drm_mode_to_intf_timing_params() and
dpu_hw_intf_setup_timing_engine() still skip INTF_DP for compressed timing,
and msm_dp_ctrl_on_stream() still clears the DSC DTO without programming DP
controller/sink DSC or FEC, even though dpu_encoder_prep_dsc() and
msm_dp_ctrl_calc_tu_parameters() now run with DSC enabled.  Any mode that
exceeds uncompressed capacity at default bpc (including modes that previous=
ly
worked via lower-bpc fallback) will produce blank or corrupted output.

The missing pieces are wired in later patches in this series: commit
"drm/msm/dpu: program DP DSC compressed interface timing", commit
"drm/msm/dp: sequence FEC and DSC with stream startup and teardown", and
commit "drm/msm/dpu: flush DP DSC peripherals at each frame commit".
Ordering live DP DSC activation after those patches would preserve
bisectability.

[Severity: High]
Does enabling DP DSC here program incompatible DSC 1.2 settings on DPU
5.x/6.x SoCs that only have DSC 1.1 hardware?

_dpu_kms_initialize_displayport() publishes DP DSC capabilities whenever
catalog->dsc_count is non-zero without checking core_major_ver >=3D 7, which
includes sc8180x, sm8150, sm8250, and sm6350.  On core_major_ver < 7,
dpu_rm_init() instantiates DSC 1.1 hardware via dpu_hw_dsc_init().

msm_dp_dsc_prepare_bpp() selects DSC 1.2 parameters and
msm_dp_dsc_pick_slices() can choose two soft slices per hard encoder,
neither of which dpu_hw_dsc_config() can program on DSC 1.1 hardware.  This
causes a bitstream-versus-PPS mismatch and blank or corrupted DP output on
those SoCs, regressing modes that previously worked via uncompressed
lower-bpc fallback.

> diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp=
/dp_display.c
> index c47173133ad54..98c5d0b36400e 100644
> --- a/drivers/gpu/drm/msm/dp/dp_display.c
> +++ b/drivers/gpu/drm/msm/dp/dp_display.c
> @@ -1847,6 +1847,34 @@ int msm_dp_modeset_init(struct msm_dp *msm_dp_disp=
lay, struct drm_device *dev,
>  	return 0;
>  }
> =20
> +int msm_dp_display_get_atomic_mode(struct msm_dp *dp,
> +				   struct drm_atomic_commit *state,
> +				   struct drm_encoder *encoder,
> +				   struct msm_dp_display_mode *dp_mode)
> +{
> +	struct drm_connector_state *conn_state;
> +	struct drm_connector *connector;
> +	struct drm_crtc_state *crtc_state;
> +	struct drm_crtc *crtc;
> +
> +	if (!dp || !state || !encoder || !dp_mode)
> +		return -EINVAL;
> +
> +	connector =3D drm_atomic_get_new_connector_for_encoder(state, encoder);
> +	crtc =3D drm_atomic_get_new_crtc_for_encoder(state, encoder);
> +	if (!connector || !crtc)
> +		return -EINVAL;
> +
> +	conn_state =3D drm_atomic_get_new_connector_state(state, connector);
> +	crtc_state =3D drm_atomic_get_new_crtc_state(state, crtc);
> +	if (!conn_state || !crtc_state)
> +		return -EINVAL;
> +
> +	return msm_dp_display_build_mode(dp, &connector->display_info,
> +					 &crtc_state->adjusted_mode,
> +					 conn_state->max_bpc, dp_mode);
> +}

[Severity: Medium]
Can msm_dp_display_get_atomic_mode() race with the HPD IRQ thread and
concurrent link training?

msm_dp_display_get_atomic_mode() is called without dp->plugged_lock or
dev->mode_config.mutex while reading connector->display_info,
dp->panel->dsc_dpcd, dp->panel->link_info, and dp->link->link_params.  In
parallel, msm_dp_panel_read_link_caps() runs in the HPD IRQ thread under
only dp->plugged_lock, zeroes dsc_dpcd, and sleeps on blocking AUX reads
before repopulating it:

atomic_check / commit              HPD IRQ thread
                                   msm_dp_display_irq_thread()
                                     ...
                                     msm_dp_panel_read_link_caps()
                                       memset(dsc_dpcd, 0, ...)
                                       drm_dp_dpcd_read(...) /* sleeps */
dpu_encoder_update_topology()
  msm_dp_display_get_atomic_mode()
    /* sees zeroed dsc_dpcd */
    topology->num_dsc =3D 0
                                       memcpy(dsc_dpcd, ...)
dpu_encoder_virt_atomic_enable()
  msm_dp_display_get_atomic_mode()
    /* sees populated dsc_dpcd */
    dpu_enc->dsc =3D &dpu_enc->dp_dsc
dpu_encoder_prep_dsc()
  intf_ip_w / num_dsc  <-- divide by zero (num_dsc =3D=3D 0)

Nonblocking atomic_check / TEST_ONLY callers also read dp->link->link_params
without synchronization while msm_dp_ctrl_on_link() mutates it during link
training.

> @@ -1855,6 +1883,24 @@ int msm_dp_display_set_mode_helper(struct msm_dp *=
msm_dp_display,
>  {
>  	struct drm_crtc *crtc;
>  	struct drm_crtc_state *crtc_state;
> +	struct msm_dp_display_mode mode;
> +	struct msm_dp_display_private *dp;
> +	int ret;
> +
> +	dp =3D container_of(msm_dp_display, struct msm_dp_display_private, msm_=
dp_display);
> +
> +	if (!msm_dp_display->is_edp &&
> +	    drm_encoder =3D=3D msm_dp_display->bridge->encoder) {
> +		ret =3D msm_dp_display_get_atomic_mode(msm_dp_display,
> +						     state, drm_encoder, &mode);
> +		if (ret)
> +			return ret;
> +
> +		msm_dp_panel->msm_dp_mode =3D mode;
> +		dp->ctrl->wide_bus_en =3D dp->wide_bus_supported &&
> +			!mode.out_fmt_is_yuv_420;
> +		return 0;
> +	}

[Severity: High]
Can re-deriving the DP mode separately in atomic_check,
msm_dp_display_set_mode_helper(), and dpu_encoder_virt_atomic_enable() cause
DPU DSC reservations, panel state, and encoder state to diverge?

msm_dp_display_build_mode() clamps against live dp->link->link_params.
During commit, msm_dp_display_atomic_pre_enable() calls
msm_dp_display_set_mode_helper() before msm_dp_display_prepare_link(), and
msm_dp_ctrl_on_link() then resets and may downshift link_params before
dpu_encoder_virt_atomic_enable() runs.

If atomic_check and set_mode_helper() chose uncompressed output (or a DPMS
active-only commit skipped dpu_crtc_assign_resources()) and link training
downshifts link_params, dpu_encoder_virt_atomic_enable() enables
dpu_enc->dsc with 0 reserved DSC blocks, causing dpu_encoder_prep_dsc() to
divide intf_ip_w / num_dsc by zero.  Conversely, if link_params recovers up
to link_caps, dpu_enc->dsc becomes NULL while dpu_enc->dsc_mask and
dp->panel->msm_dp_mode.dsc_enabled remain set.  Caching the computed DP mode
in atomic state during atomic_check would keep all three phases consistent.

[ ... ]

> diff --git a/drivers/gpu/drm/msm/dp/dp_drm.c b/drivers/gpu/drm/msm/dp/dp_=
drm.c
> index 7636da6ae2a62..cef3eb3f2888d 100644
> --- a/drivers/gpu/drm/msm/dp/dp_drm.c
> +++ b/drivers/gpu/drm/msm/dp/dp_drm.c
> @@ -101,6 +101,34 @@ void msm_dp_set_dsc_caps(struct msm_dp *dp, u8 num_e=
ncoders, u16 max_input_width
>  	dp->dsc_caps.max_input_width =3D max_input_width;
>  }
> =20
> +bool
> +msm_dp_get_dsc_config(struct msm_dp *dp, struct drm_encoder *encoder,
> +		      struct drm_atomic_commit *state,
> +		      struct drm_dsc_config *dsc, u32 *num_encoders,
> +		      u32 *extra_pclk)
> +{
> +	struct msm_dp_display_mode mode;
> +
> +	if (num_encoders)
> +		*num_encoders =3D 0;
> +	if (extra_pclk)
> +		*extra_pclk =3D 0;
> +	if (!dp || dp->is_edp || !dp->bridge || dp->bridge->encoder !=3D encode=
r)
> +		return false;
> +	if (msm_dp_display_get_atomic_mode(dp, state, encoder, &mode) ||
> +	    !mode.dsc_enabled)
> +		return false;
> +
> +	if (dsc)
> +		*dsc =3D mode.dsc;
> +	if (num_encoders)
> +		*num_encoders =3D mode.dsc_num_encoders;
> +	if (extra_pclk)
> +		*extra_pclk =3D mode.dsc_extra_pclk;
> +
> +	return true;
> +}

[Severity: Medium]
Does swallowing error returns from msm_dp_display_get_atomic_mode() here
allow invalid modes to pass atomic_check and fail late in atomic_pre_enable?

msm_dp_bridge_ops has no .atomic_check callback, and
msm_dp_display_mode_valid() checks against link_caps with max_bpc =3D 0,
whereas msm_dp_display_build_mode() checks clamped link_params and
conn_state->max_bpc (for example, max_bpc =3D 6 on a DSC-only mode returns
-ENOSPC).

Because msm_dp_get_dsc_config() ignores that error, atomic_check succeeds
and msm_dp_display_set_mode_helper() then fails in
msm_dp_display_atomic_pre_enable() before msm_dp_display_prepare_link(),
leaving link_ready false, dp->panel->msm_dp_mode stale, and the display
blank.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-dp-dsc-v2-=
mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com?part=3D9
