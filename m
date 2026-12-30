Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66911606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:34:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L217lFtP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BD56810E626;
	Wed, 30 Dec 2026 06:34:03 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1ECB210E626
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:33:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E1C6244339;
 Wed, 30 Dec 2026 06:33:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 540191F000D9;
 Wed, 30 Dec 2026 06:33:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798612436;
 bh=NaP+dbgFyTJsj51ztTILMO2BmgI1cBvZvloKWVy0ja8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=L217lFtPHfzim46XrznGtfXb3K8PpR5BxVqTGvU90/SECtWeT4hro4uex+qwlZ5Ut
 vXRAh1oFNkI+5UIbemSxVS3NOyIks5ova0RTPc3edThKZrwX7GoXxVcb7daq9O8Gco
 6VVMMnaKfW4wiIe8NVmxMeczCzum+2k0prQZmCbd0MHuK8aECJi23l1rRSLAXknN8q
 dYSvtgiJweuiNUDco4W/xyAp/p32pKzEJyGtpdooNm/lnXtC27jsCi6GYdLkKhQpx2
 X4WCfuD1WbkhKmr7fCmGllT0qFg2fJKUuPM03sf4ay9T0iwmqX/ktF64d5SGyj82nG
 x2lV0tx62reSQ==
Message-ID: <sashiko-outbox-292366@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 12/25] drm/msm/dcp: Add DCP CRTCs
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261230-jshekhar-dcp-v4-v5-12-a036104d5bbf@oss.qualcomm.com>
References: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
 <20261230-jshekhar-dcp-v4-v5-12-a036104d5bbf@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 06:33:55 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 15 potential
issues to consider:
- [High] drm/msm/dcp: component bind race and unbind UAF in
  dcp_crtc_hfi_kms_lock()
- [High] drm/msm/dcp: unsynchronized device-wide commit_pm_active races
  across commits
- [Medium] drm/msm/dcp: missing commit_pm_active checks in atomic
  enable/disable
- [Medium] drm/msm/dcp: vblank counter jump on first VSYNC after
  drm_crtc_vblank_on()
- [Medium] drm/msm/dcp: raw firmware timestamp in
  dcp_crtc_get_vblank_timestamp()
- [Medium] drm/msm/dcp: dcp_crtc_atomic_check() skips validation when
  inactive
- [Medium] drm/msm/dcp: inverted teardown order and missing PM check in
  atomic_disable()
- [Medium] drm/msm/dcp: dcp_crtc_atomic_disable() writes hfi_error to
  new crtc->state
- [Medium] drm/msm/dcp: dcp_crtc_atomic_enable() ignores
  commit_pm_active and hfi_error
- [Medium] drm/msm/dcp: vblank->enabled read and timestamp race in
  vblank_callback()
- [Medium] drm/msm/dcp: dcp_crtc_atomic_begin() skips zero bandwidth
  vote updates
- [Low] drm/msm/dcp: missing max_height checks in dcp_crtc_mode_valid()
  and check
- [Low] drm/msm/dcp: unvalidated u64 timestamp in
  dcp_crtc_get_vblank_timestamp()
- [Low] drm/msm/dcp: missing hfi_error and seq rollback in
  dcp_crtc_commit_kickoff()
- [Low] drm/msm/dcp: unratelimited drm_warn() in
  dcp_crtc_hfi_frame_scan_start_cb()
--

commit e9f07aeea7dae122d2529a4a6d3e96d12db60208
Author: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

drm/msm/dcp: Add DCP CRTCs

This commit adds the DCP CRTC implementation and display lookup helpers
to expose firmware-owned displays through the MSM DRM driver, including
topology tracking, HFI session management, atomic commit hooks, and
vblank handling.

> diff --git a/drivers/gpu/drm/msm/dcp/dcp_crtc.c b/drivers/gpu/drm/msm/dcp=
/dcp_crtc.c
> new file mode 100644
> index 0000000000000..05f699ae3beff
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/dcp/dcp_crtc.c

[ ... ]

> +static enum drm_mode_status
> +dcp_crtc_mode_valid(struct drm_crtc *crtc,
> +		    const struct drm_display_mode *mode)
> +{
> +	struct dcp_dpu_kms *kms =3D dcp_crtc_get_kms(crtc);
> +
> +	if (mode->hdisplay > kms->caps->max_width)
> +		return MODE_BAD_WIDTH;
> +
> +	if (mode->vtotal <=3D mode->vdisplay)
> +		return MODE_BAD_VVALUE;
> +
> +	return MODE_OK;
> +}

[Severity: Low]
Should dcp_crtc_mode_valid() also check mode->vdisplay against
kms->caps->max_height (and dcp_crtc_atomic_check() likewise check
adjusted_mode.vdisplay)?

dcp_hfi_get_capabilities() parses and requires a non-zero
caps->max_height alongside caps->max_width, and mode_config.max_height is
set to max(caps->max_width, caps->max_height).  When caps->max_width >
caps->max_height, modes with vdisplay above max_height are neither pruned
here nor rejected locally in dcp_crtc_atomic_check().

[ ... ]

> +	if (cstate->core_clk > 0 || cstate->dram_ib > 0) {
> +		ret =3D dcp_hfi_crtc_set_bw(dcp_kms->hfi, session_id,
> +					  cstate->dram_ib,  cstate->dram_ab,
> +					  cstate->llcc_ib,  cstate->llcc_ab,
> +					  cstate->core_clk);
> +		if (ret) {
> +			cstate->hfi_error =3D ret;
> +			return;
> +		}
> +	}

[Severity: Medium]
Can this guard leave stale non-zero bandwidth and clock votes pinned in
firmware when all planes on an active CRTC are disabled?

When an active CRTC receives a commit with no visible planes (all planes
disabled or clipped off-screen), the aggregated bandwidth and clock
values drop to zero.  Because the CRTC stays active,
dcp_crtc_atomic_disable() does not run, and this check skips
dcp_hfi_crtc_set_bw() until a visible plane is committed again or the
CRTC is disabled.

[ ... ]

> +	ret =3D dcp_hfi_display_commit(dcp_kms->hfi, session_id);
> +	if (ret) {
> +		drm_err(crtc->dev,
> +			"HFI commit failed for CRTC%u (session=3D%u): %d\n",
> +			dcp_crtc->display_id, session_id, ret);
> +		spin_lock_irqsave(&dcp_crtc->spin_lock, flags);
> +		if (dcp_crtc->pending_seq_id =3D=3D sequence_id &&
> +		    atomic_read(&dcp_crtc->pending_kickoff_cnt) =3D=3D 1) {
> +			atomic_set(&dcp_crtc->pending_kickoff_cnt, 0);
> +			wake =3D true;
> +		}
> +		spin_unlock_irqrestore(&dcp_crtc->spin_lock, flags);
> +		if (wake)
> +			wake_up(&dcp_crtc->frame_done_wq);
> +	}

[Severity: Low]
Should this error path also record cstate->hfi_error =3D ret and restore
dcp_crtc->pending_seq_id?

Right now a failed dcp_hfi_display_commit() leaves cstate->hfi_error at 0
and pending_seq_id equal to commit_seq_id, so dcp_crtc_complete_commit()
reports hfi_error=3D0 and omits the MISMATCH-UNCONFIRMED-FRAME marker even
though the commit failed.

[ ... ]

> +static void dcp_crtc_vblank_callback(struct drm_crtc *crtc, u64 timestam=
p_ns)
> +{
> +	struct dcp_crtc *dcp_crtc =3D to_dcp_crtc(crtc);
> +	unsigned long flags;
> +
> +	/* Serialize the timestamp with disable and recheck after taking the lo=
ck. */
> +	spin_lock_irqsave(&dcp_crtc->spin_lock, flags);
> +	if (!READ_ONCE(drm_crtc_vblank_crtc(crtc)->enabled)) {
> +		spin_unlock_irqrestore(&dcp_crtc->spin_lock, flags);
> +		return;
> +	}
> +	dcp_crtc->hw_vblank_timestamp_ns =3D timestamp_ns;
> +	spin_unlock_irqrestore(&dcp_crtc->spin_lock, flags);

[Severity: Medium]
Can async vblank disable work race with dcp_crtc_vblank_callback() on
hw_vblank_timestamp_ns?

msm_crtc_disable_vblank() defers dcp_crtc_vblank(crtc, false) onto
priv->kms->wq, while dcp_crtc_vblank_callback() runs on system_wq and
releases dcp_crtc->spin_lock before drm_crtc_handle_vblank() reads the
timestamp:

CPU0                   CPU1 (system_wq)         CPU2 (kms->wq)
drm_vblank_disable_and_save()
  queue W_off
  vblank->enabled =3D 0
drm_vblank_enable()
  queue W_on
  vblank->enabled =3D 1
                       dcp_crtc_vblank_callback()
                         lock(&spin_lock)
                         vblank->enabled =3D=3D 1
                         hw_vblank_ts =3D T1
                         unlock(&spin_lock)
                                                W_off: dcp_crtc_vblank(fals=
e)
                                                  clear_vblank_timestamp()
                                                    hw_vblank_ts =3D 0
                       drm_crtc_handle_vblank()
                         get_vblank_timestamp()
                           reads 0  <-- drops T1

In the other direction, drm_vblank_disable_and_save() queues W_off before
clearing vblank->enabled, so W_off can clear hw_vblank_timestamp_ns while
vblank->enabled is still true and a concurrent callback can repopulate a
stale timestamp.

Reading drm_crtc_vblank_crtc(crtc)->enabled directly also reaches into
private DRM core state outside vblank_time_lock and without the
drm_dev_has_vblank() and pipe bounds checks that drm_handle_vblank()
performs.

[ ... ]

> +static struct drm_crtc *dcp_crtc_find_by_session_id(struct dcp_dpu_kms *=
dcp_kms,
> +						    u32 session_id)
> +{
> +	struct drm_crtc *crtc;
> +	u32 active_session_id;
> +	unsigned int i;
> +
> +	for (i =3D 0; i < dcp_kms->num_crtcs; i++) {
> +		crtc =3D dcp_kms->crtcs[i].crtc;
> +		if (crtc && dcp_crtc_get_session(crtc, &active_session_id) &&
> +		    active_session_id =3D=3D session_id)
> +			return crtc;
> +	}
> +
> +	return NULL;
> +}
> +
> +/* Returns KMS with drv->hfi_cb_lock held; callers must unlock it. */
> +static struct dcp_dpu_kms *dcp_crtc_hfi_kms_lock(struct dcp_drv *drv)
> +{
> +	if (!drv)
> +		return NULL;
> +
> +	down_read(&drv->hfi_cb_lock);
> +	if (!drv->hfi_cb_enabled || !drv->kms) {
> +		up_read(&drv->hfi_cb_lock);
> +		return NULL;
> +	}
> +
> +	return drv->kms;
> +}

[Severity: High]
Can HFI callbacks use-after-free dcp_crtc and drm_device when a DRM
subcomponent unbinds?

drv->hfi_cb_enabled is controlled by virtio probe/remove rather than DRM
component bind/unbind.  When a matched subcomponent detaches (for example
a DSI panel driver unbind calling component_del()), msm_drm_unbind()
tears down KMS and calls drm_dev_put(), freeing ddev and every
drmm-allocated struct dcp_crtc while drv->hfi_cb_enabled stays true:

CPU0 (subcomponent unbind)        CPU1 (HFI RX kworker)
component_del()
  msm_drm_unbind()
    msm_drm_uninit()
      dcp_dpu_kms_destroy()
      drm_dev_put(ddev)
        [frees ddev, dcp_crtc]
                                  dcp_crtc_hfi_vblank_cb()
                                    dcp_crtc_hfi_kms_lock()
                                      hfi_cb_enabled =3D=3D true
                                    dcp_crtc_find_by_session_id()
                                      dcp_crtc_get_session(crtc)
                                        spin_lock(&dcp_crtc->spin_lock)
                                          <-- use-after-free

During deferred component bind, dcp_kms->dev, crtcs[], and num_crtcs are
also populated without taking hfi_cb_lock while hfi_cb_enabled is already
true.  Gating hfi_cb_enabled and clearing dcp_kms->crtcs[]/num_crtcs/dev
under down_write(&drv->hfi_cb_lock) in dcp_kms_init() and
dcp_dpu_kms_destroy() would keep the callback lifetime tied to the DRM
device.

[ ... ]

> +	if (stale) {
> +		drm_warn(crtc->dev,
> +			 "CRTC%u: ignoring stale FRAME_SCAN_START seq=3D%u expected=3D%u\n",
> +			 dcp_crtc->display_id, sequence_id, expected_seq_id);
> +		goto out;
> +	}

[Severity: Low]
Should this use drm_warn_ratelimited()?

The other HFI RX callbacks in this file use drm_err_ratelimited(), and
repeated stale FRAME_SCAN_START packets from firmware can flood the
kernel log.

[ ... ]

> +static int dcp_crtc_atomic_check(struct drm_crtc *crtc,
> +				 struct drm_atomic_commit *state)
> +{
> +	struct dcp_dpu_kms *dcp_kms =3D dcp_crtc_get_kms(crtc);
> +	struct drm_crtc_state *crtc_state =3D
> +		drm_atomic_get_new_crtc_state(state, crtc);
> +	struct dcp_crtc_state *cstate =3D to_dcp_crtc_state(crtc_state);
> +	u32 mixer_count;
> +	int ret;
> +
> +	drm_dbg_atomic(crtc->dev, "CRTC%u: atomic_check enable=3D%d active=3D%d=
 mode=3D%s\n",
> +		       crtc->base.id, crtc_state->enable, crtc_state->active,
> +		       crtc_state->mode.name[0] ? crtc_state->mode.name : "none");
> +
> +	if (!crtc_state->enable || !crtc_state->active)
> +		return 0;

[Severity: Medium]
Does returning early on !crtc_state->active violate the DRM atomic
contract?

Per struct drm_crtc_state documentation, drivers must not consult active
in atomic_check to reject a commit, because userspace expects a later
DPMS ON transition on an already-enabled CRTC to succeed.  Skipping
topology_mixer_count, dcp_crtc_setup_mixer_rois(), and max_width
validation when enable is true and active is false accepts invalid modes
and leaves mixer_roi stale until DPMS ON fails with -EINVAL or -E2BIG;
gating only on !crtc_state->enable avoids this.

[ ... ]

> +static bool dcp_crtc_get_vblank_timestamp(struct drm_crtc *crtc, int *ma=
x_error,
> +					  ktime_t *vblank_time, bool in_vblank_irq)
> +{
> +	struct dcp_crtc *dcp_crtc =3D to_dcp_crtc(crtc);
> +	unsigned long flags;
> +	u64 timestamp_ns;
> +
> +	if (!in_vblank_irq)
> +		return false;

[Severity: Medium]
Does returning false when !in_vblank_irq cause a large vblank->count jump
on the first HFI VSYNC after every drm_crtc_vblank_on()?

With max_vblank_count =3D=3D 0 and framedur_ns populated,
drm_crtc_vblank_on() -> drm_reset_vblank_timestamp() calls this hook with
in_vblank_irq =3D=3D false, gets false, and stores vblank->time =3D 0.  On =
the
first HFI VSYNC, drm_update_vblank_count() computes
DIV_ROUND_CLOSEST_ULL(timestamp_ns - 0, framedur_ns) and adds that to
vblank->count, breaking vblank sequence continuity for userspace.

> +	spin_lock_irqsave(&dcp_crtc->spin_lock, flags);
> +	timestamp_ns =3D dcp_crtc->hw_vblank_timestamp_ns;
> +	spin_unlock_irqrestore(&dcp_crtc->spin_lock, flags);
> +	if (!timestamp_ns)
> +		return false;
> +
> +	*vblank_time =3D ns_to_ktime(timestamp_ns);
> +	return true;
> +}

[Severity: Medium]
Does this return a raw firmware timestamp directly as a Linux
CLOCK_MONOTONIC ktime_t?

DRM core expects get_vblank_timestamp() to return CLOCK_MONOTONIC values
matching ktime_get().  Returning the unconverted DCP hardware timer
domain breaks compositor frame pacing and causes unsigned diff_ns
wraparound in drm_update_vblank_count() if the firmware timestamp falls
behind vblank->time (such as after suspend/resume or a ktime_get()
fallback).

[Severity: Low]
Can an unvalidated u64 timestamp_ns from firmware produce a negative
ktime_t or wrap vblank delta accounting?

ns_to_ktime() casts u64 timestamp_ns directly to signed s64 without
checking timestamp_ns <=3D S64_MAX or monotonicity.  A malformed or
backwards firmware timestamp exposes negative timestamps in DRM vblank
events and wraps ktime_sub() into a huge u64 diff_ns in
drm_update_vblank_count().

> +static void dcp_crtc_atomic_enable(struct drm_crtc *crtc,
> +				   struct drm_atomic_commit *state)
> +{
> +	struct dcp_dpu_kms *dcp_kms =3D dcp_crtc_get_kms(crtc);
> +	struct dcp_crtc_state *cstate =3D to_dcp_crtc_state(crtc->state);
> +	u32 session_id;
> +	int ret;
> +
> +	if (dcp_crtc_get_session(crtc, &session_id)) {
> +		ret =3D dcp_hfi_crtc_set_power_mode(dcp_kms->hfi, session_id,
> +						  HFI_MODE_DPMS_ON);
> +		if (ret) {
> +			drm_err(crtc->dev, "CRTC%u: DPMS ON failed: %d\n",
> +				to_dcp_crtc(crtc)->display_id, ret);
> +			cstate->hfi_error =3D ret;
> +		}
> +	} else {
> +		cstate->hfi_error =3D -ENODEV;
> +	}
> +
> +	/* Always balance vblank_off's modeset reference, even without a sessio=
n. */
> +	drm_crtc_vblank_on(crtc);
> +}

[Severity: Medium]
Should dcp_crtc_atomic_enable() skip HFI_MODE_DPMS_ON when
cstate->hfi_error is already set or dcp_kms->commit_pm_active is false?

In msm_atomic_commit_tail(), drm_atomic_helper_commit_planes() runs
dcp_crtc_atomic_begin() and dcp_crtc_atomic_flush() before
drm_atomic_helper_commit_modeset_enables() runs dcp_crtc_atomic_enable().
If an earlier HFI staging call failed after session setup, this still
powers the display on while dcp_crtc_commit_kickoff() suppresses
FRAME_TRIGGER.

> +static void dcp_crtc_atomic_disable(struct drm_crtc *crtc,
> +				    struct drm_atomic_commit *state)
> +{
> +	struct dcp_dpu_kms *dcp_kms =3D dcp_crtc_get_kms(crtc);
> +	struct dcp_crtc_state *cstate =3D to_dcp_crtc_state(crtc->state);
> +	u32 session_id;
> +	int ret;
> +
> +	if (dcp_crtc_get_session(crtc, &session_id)) {
> +		ret =3D dcp_hfi_crtc_set_bw(dcp_kms->hfi, session_id, 0, 0, 0, 0, 0);
> +		if (ret) {
> +			drm_err(crtc->dev,
> +				"CRTC%u: clearing bandwidth vote failed: %d\n",
> +				to_dcp_crtc(crtc)->display_id, ret);
> +			cstate->hfi_error =3D ret;
> +		}
> +
> +		ret =3D dcp_hfi_crtc_set_power_mode(dcp_kms->hfi, session_id,
> +						  HFI_MODE_DPMS_OFF);
> +		if (ret) {
> +			drm_err(crtc->dev, "CRTC%u: DPMS OFF failed: %d\n",
> +				to_dcp_crtc(crtc)->display_id, ret);
> +			cstate->hfi_error =3D ret;
> +		}
> +	}
> +
> +	drm_crtc_vblank_off(crtc);
> +}

[Severity: Medium]
Can an HFI teardown error here contaminate new_crtc_state->hfi_error
during an active-to-active modeset?

drm_atomic_helper_swap_state() runs before msm_atomic_commit_tail(), so
crtc->state already points to new_crtc_state here.  If set_bw(0) or
HFI_MODE_DPMS_OFF fails while tearing down the old mode, storing the
error in cstate->hfi_error causes dcp_crtc_atomic_flush() to skip setting
the scan sequence ID and dcp_crtc_commit_kickoff() to suppress
FRAME_TRIGGER for the newly enabled mode.

[Severity: Medium]
Should dcp_crtc_atomic_disable() and dcp_crtc_atomic_enable() check
dcp_kms->commit_pm_active before issuing HFI commands?

dcp_crtc_atomic_begin() skips HFI traffic when commit_pm_active is false
after a failed pm_runtime_resume_and_get() in enable_commit().  Without
that guard here, both callbacks still submit bandwidth and power-mode HFI
commands while runtime PM is inactive.

[Severity: Medium]
Is the teardown order in dcp_crtc_atomic_disable() inverted?

Zeroing bandwidth and clock votes (via discardable dcp_hfi_send_no_wait())
happens before HFI_MODE_DPMS_OFF while the display is still active, and
drm_crtc_vblank_off() is called only after HFI_MODE_DPMS_OFF, leaving
vblank enabled across power-down and queuing async HFI_EVENT_VSYNC
deregistration after DPMS OFF.  It also omits the commit_pm_active check
before sending HFI teardown commands.

> diff --git a/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.h b/drivers/gpu/drm/msm/=
dcp/dcp_dpu_kms.h
> new file mode 100644
> index 0000000000000..82a356f6dedfc
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.h

[ ... ]

> +struct dcp_dpu_kms {
> +	struct msm_kms		 base;
> +	struct drm_device	*dev;
> +	struct device		*pm_dev;
> +	struct dcp_drv		*drv;
> +	struct dcp_hfi		*hfi;
> +	struct dcp_caps		*caps;
> +	struct device_node	*dpus_np;
> +	struct device		*iommu_dev;
> +	bool			 commit_pm_active;

[Severity: High]
Can concurrent commits on different CRTCs race on the single device-wide
commit_pm_active flag?

dcp_dpu_kms supports up to DCP_DPU_MAX_CRTCS CRTCs, and
msm_atomic_commit_tail() calls enable_commit() and disable_commit()
outside the per-CRTC commit_lock:

CPU0 (CRTC 0 commit)              CPU1 (CRTC 1 commit)
msm_atomic_commit_tail()
  enable_commit()
    commit_pm_active =3D true
  lock_crtcs(CRTC 0)
                                  msm_atomic_commit_tail()
                                    enable_commit()
                                      commit_pm_active =3D true
                                    lock_crtcs(CRTC 1)
  unlock_crtcs(CRTC 0)
  disable_commit()
    commit_pm_active =3D false
                                    dcp_crtc_atomic_begin()
                                      if (!commit_pm_active)
                                        hfi_error =3D -EIO  <-- spurious ab=
ort

When CPU0 clears commit_pm_active, CPU1 spuriously aborts its HFI commit
with -EIO and later skips pm_runtime_put_autosuspend(), leaking a runtime
PM reference (or racing into a double put).  Tracking commit PM state per
commit or with a synchronized reference count would avoid this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-jshekhar-d=
cp-v4-v5-0-a036104d5bbf@oss.qualcomm.com?part=3D12
