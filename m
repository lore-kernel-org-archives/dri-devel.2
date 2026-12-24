Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C31F606A333
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 06:23:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iiyUBpdi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DA83510F2F3;
	Thu, 24 Dec 2026 06:22:55 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 449B310F2F3
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 06:22:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 717356060D;
 Thu, 24 Dec 2026 06:22:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFE941F000DA;
 Thu, 24 Dec 2026 06:22:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798093368;
 bh=lTEOiRfI6UswT3i26fMPHkaJdVmL0dpSgw4Ly//vy2s=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=iiyUBpdiA95qmORjOI0jTLvWXGREx4pWfcmSGghak4oZgRjEmLU6fyr4yP7fY/2qB
 NAGzmakZEuF0IXgfuWVgWLZyq4PNu8PjDRpDlc0tisLH5i45wrl+PnUK81/7vmGRLf
 h9G8kQ9dTStK/0ja8jGLtdFRaIiqMt3fuY2X8DlO7/bY6YSB+yxDyP2EtyNJGVLDTg
 ZCOR7zg/10evjeKvwWfjUje9EjnhFUbDgPhlG7qVQdd+8zKkrR/IHUFF3nsFEucPji
 U7INjn8FldksNcXkn0xTmfJzSeRk+X9br+ngwDnXlAdchaha17Tmt2cfUYPzU9mXW0
 fXZhEOVQ/Hszw==
Message-ID: <sashiko-outbox-286932@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 12/25] drm/msm/dcp: Add DCP CRTCs
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-12-cc623f1deaa0@oss.qualcomm.com>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
 <20261224-jshekhar-dcp-v4-v4-12-cc623f1deaa0@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 06:22:47 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 16 potential
issues to consider:
- [High] drm/msm/dcp: dcp_crtc_get_vblank_counter() returns software
  vblank count
- [High] drm/msm/dcp: unsynchronized drv->kms access and teardown UAF in
  HFI CRTC cbs
- [Medium] drm/msm/dcp: skipped drm_crtc_vblank_on() in
  dcp_crtc_atomic_enable()
- [Medium] drm/msm/dcp: stale cached timestamp in
  dcp_crtc_get_vblank_timestamp()
- [Medium] drm/msm/dcp: dcp_crtc_atomic_check() skips validation when
  active is false
- [Medium] drm/msm/dcp: dcp_crtc_atomic_disable() writes hfi_error to
  new crtc->state
- [Medium] drm/msm/dcp: pending_kickoff_cnt/pending_seq_id race and
  underflow in kickoff
- [Medium] drm/msm/dcp: raw firmware timestamp in
  dcp_crtc_get_vblank_timestamp()
- [Medium] drm/msm/dcp: stale timestamp and teardown order in
  dcp_crtc_atomic_disable()
- [Medium] drm/msm/dcp: dcp_crtc_atomic_begin() skips zero bandwidth
  vote updates
- [Low] drm/msm/dcp: private vblank->enabled read in
  dcp_crtc_vblank_callback()
- [Low] drm/msm/dcp: missing hfi_error and seq rollback in
  dcp_crtc_commit_kickoff()
- [Low] drm/msm/dcp: 64-bit READ_ONCE/WRITE_ONCE tearing on
  hw_vblank_timestamp_ns
- [Low] drm/msm/dcp: unvalidated firmware u64 timestamp_ns in vblank
  timestamp path
- [Low] drm/msm/dcp: unratelimited drm_warn() in
  dcp_crtc_hfi_frame_scan_start_cb()
- [Low] drm/msm/dcp: missing max_height checks in dcp_crtc_mode_valid()
  and check
--

commit 61c78c96f3a7ab2821bd5bc871ecd7e58948547d
Author: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

drm/msm/dcp: Add DCP CRTCs

This commit adds DRM CRTC objects for firmware-owned DCP displays,
handling display lookup, session tracking, atomic modesetting, and vblank
events.

> diff --git a/drivers/gpu/drm/msm/dcp/dcp_crtc.c b/drivers/gpu/drm/msm/dcp=
/dcp_crtc.c
> new file mode 100644
> index 0000000000000..81ee894e54df8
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
> +	return MODE_OK;
> +}

[Severity: Low]
Should dcp_crtc_mode_valid() and dcp_crtc_atomic_check() also validate
mode->vdisplay against caps->max_height?

dcp_hfi_get_capabilities() requires both max_width and max_height from
firmware, and dcp_dpu_kms_hw_init() sets mode_config.max_height to
max(caps->max_width, caps->max_height).  When caps->max_width exceeds
caps->max_height, modes taller than max_height are not pruned here and
pass local CRTC validation.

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
Can this guard leave stale bandwidth and core clock votes pinned in
firmware when all planes on an active CRTC are disabled or clipped
off-screen?

In that case dcp_crtc_aggregate_bw() computes zero for all bandwidth and
clock fields while the CRTC remains active, so dcp_crtc_atomic_disable()
does not run and this check skips dcp_hfi_crtc_set_bw().  Firmware then
retains the previous plane votes until a visible plane is committed again
or the CRTC is disabled.

[ ... ]

> +	/* MSM serializes commits, so only one scan-start may be pending. */
> +	if (atomic_cmpxchg(&dcp_crtc->pending_kickoff_cnt, 0, 1)) {
> +		drm_err(crtc->dev,
> +			"CRTC%u: frame scan-start already pending (dropped commit_seq_id=3D%u=
, in-flight pending_seq_id=3D%u)\n",
> +			dcp_crtc->display_id, dcp_crtc->commit_seq_id,
> +			dcp_crtc->pending_seq_id);
> +		cstate->hfi_error =3D -EBUSY;
> +		return;
> +	}
> +	dcp_crtc->pending_seq_id =3D dcp_crtc->commit_seq_id;
> +
> +	ret =3D dcp_hfi_display_commit(dcp_kms->hfi, session_id);
> +	if (ret) {
> +		drm_err(crtc->dev,
> +			"HFI commit failed for CRTC%u (session=3D%u): %d\n",
> +			dcp_crtc->display_id, session_id, ret);
> +		atomic_dec(&dcp_crtc->pending_kickoff_cnt);
> +		wake_up(&dcp_crtc->frame_done_wq);
> +	}

[Severity: Medium]
Can a delayed FRAME_SCAN_START from a timed-out commit race with
dcp_crtc_commit_kickoff() and clear pending_kickoff_cnt for the next
commit, or cause atomic_dec() to underflow it to -1?

When commit N times out in dcp_crtc_wait_for_commit_done(),
pending_kickoff_cnt is reset to 0 while pending_seq_id stays at N:

CPU0 (commit N+1)              CPU1 (resp_work, late seq N)
dcp_crtc_commit_kickoff()      dcp_crtc_hfi_frame_scan_start_cb()
  atomic_cmpxchg(..., 0, 1)      if (seq !=3D pending_seq_id)  // N =3D=3D N
                                 atomic_cmpxchg(..., 1, 0)  <-- clears N+1
  pending_seq_id =3D N + 1
  dcp_hfi_display_commit()
    -> error
  atomic_dec(&pending_kickoff_cnt)  <-- underflow to -1

If the commit succeeds, dcp_crtc_wait_for_commit_done() returns early and
DRM can unpin active scanout buffers while hardware is still scanning
them.  If the commit fails, pending_kickoff_cnt underflows to -1 and
subsequent waits stall for the full timeout.  Even if pending_seq_id were
written before pending_kickoff_cnt, checking pending_seq_id and clearing
pending_kickoff_cnt in separate unlocked steps leaves the same race.
Updating and checking both fields under dcp_crtc->spin_lock would close
this.

[Severity: Low]
When dcp_hfi_display_commit() fails, should this error path also set
cstate->hfi_error =3D ret and restore pending_seq_id?

Right now pending_seq_id stays updated to commit_seq_id and hfi_error
remains 0, so dcp_crtc_complete_commit() logs a failed commit as
confirmed with hfi_error=3D0.

[ ... ]

> +	/* DRM owns the vblank enable state and filters late HFI callbacks. */
> +	if (!READ_ONCE(drm_crtc_vblank_crtc(crtc)->enabled))
> +		return;
> +
> +	if (timestamp_ns)
> +		WRITE_ONCE(dcp_crtc->hw_vblank_timestamp_ns, timestamp_ns);

[Severity: Low]
Why read the internal drm_vblank_crtc->enabled field directly here
without holding dev->vblank_time_lock or checking drm_dev_has_vblank()?

drm_crtc_vblank_crtc() indexes dev->vblank[pipe] without bounds checks,
and drm_handle_vblank() already checks drm_dev_has_vblank(), pipe bounds,
and vblank->enabled under the proper locks.  Reading vblank->enabled
locklessly also races with drm_vblank_disable_and_save(), allowing
hw_vblank_timestamp_ns and vblank_cb_count to be updated for a vblank
that drm_crtc_handle_vblank() will drop.

[Severity: Low]
Can 64-bit WRITE_ONCE()/READ_ONCE() on hw_vblank_timestamp_ns tear on
32-bit builds?

CONFIG_DRM_MSM_DCP does not depend on 64BIT, and on 32-bit architectures
without 64-bit single-instruction atomicity, concurrent 64-bit
WRITE_ONCE() here and READ_ONCE() in dcp_crtc_get_vblank_timestamp()
split into two 32-bit accesses.  Protecting hw_vblank_timestamp_ns with
dcp_crtc->spin_lock or using atomic64_t would avoid torn timestamps.

[ ... ]

> +void dcp_crtc_hfi_vblank_cb(struct dcp_drv *drv, u32 session_id, u64 tim=
estamp_ns)
> +{
> +	struct drm_crtc *crtc;
> +
> +	/* Ignore async events until KMS is linked during probe or teardown. */
> +	if (!drv || !drv->kms)
> +		return;
> +
> +	crtc =3D dcp_crtc_find_by_session_id(drv->kms, session_id);
> +	if (!crtc) {
> +		drm_err_ratelimited(drv->kms->dev,
> +				    "unknown CRTC for HFI VSYNC session %u\n",
> +				    session_id);
> +		return;
> +	}
> +
> +	dcp_crtc_vblank_callback(crtc, timestamp_ns);
> +}

[Severity: High]
Can asynchronous HFI callbacks race with driver teardown and trigger a
use-after-free on dcp_crtc and drm_device, or a NULL pointer dereference
on drv->kms?

dcp_crtc_hfi_vblank_cb(), dcp_crtc_hfi_frame_scan_start_cb(), and
dcp_crtc_hfi_frame_scan_complete_cb() run from dcp_hfi_resp_work without
any lock or drm_device reference, while dcp_virtio_remove() tears down
and frees DRM objects before stopping HFI:

CPU0 (remove)                     CPU1 (resp_work)
dcp_virtio_remove()               dcp_crtc_hfi_vblank_cb()
  dcp_component_unregister()        dcp_crtc_find_by_session_id()
    msm_drm_uninit()                  dcp_crtc_get_session(crtc)
      drm_dev_put(ddev) // frees        spin_lock(&dcp_crtc->spin_lock)
  dcp_virtio_hfi_cleanup()                <-- use-after-free
    dcp_hfi_stop()

These callbacks also reload drv->kms multiple times without READ_ONCE()
or smp_load_acquire(), so a concurrent clear of drv->kms can cause a NULL
pointer dereference, and probe publishes drv->kms and dcp_kms->crtcs[]
with plain stores after resp_work is already active.  Stopping HFI before
DRM teardown (or synchronizing drv->kms publication and teardown) would
prevent this.

[ ... ]

> +	if (sequence_id !=3D dcp_crtc->pending_seq_id) {
> +		drm_warn(crtc->dev,
> +			 "CRTC%u: ignoring stale FRAME_SCAN_START seq=3D%u expected=3D%u\n",
> +			 dcp_crtc->display_id, sequence_id,
> +			 dcp_crtc->pending_seq_id);
> +		return;
> +	}

[Severity: Low]
Should this use drm_warn_ratelimited() like the other HFI RX callbacks?
If firmware sends repeated stale or desynchronized FRAME_SCAN_START
events, an unratelimited warning can flood the kernel log.

[ ... ]

> +	if (!crtc_state->enable || !crtc_state->active)
> +		return 0;

[Severity: Medium]
Does returning early on !crtc_state->active violate the DRM atomic
contract?

Userspace expects a DPMS ON transition (active false to true while enable
is already true) to always succeed.  Skipping topology_mixer_count,
mixer_roi setup, and max_width checks while active is false accepts
invalid modes during DPMS OFF and can then reject a later DPMS ON commit
with -EINVAL or -E2BIG.  Gating this early return only on
!crtc_state->enable avoids that.

[ ... ]

> +static u32 dcp_crtc_get_vblank_counter(struct drm_crtc *crtc)
> +{
> +	return drm_crtc_vblank_count(crtc);
> +}

[Severity: High]
Does returning drm_crtc_vblank_count(crtc) from .get_vblank_counter
corrupt DRM vblank sequence accounting?

.get_vblank_counter is expected to return a raw hardware frame counter,
not DRM core's software vblank->count.  On drm_crtc_vblank_on(),
drm_reset_vblank_timestamp() records vblank->last =3D N while advancing
vblank->count to N + 1.  With dev->max_vblank_count set to 0xffffffff in
dcp_dpu_kms_hw_init(), every subsequent drm_update_vblank_count() sees
cur_vblank - vblank->last =3D=3D 1 and spuriously increments vblank->count =
on
every vblank enable, disable, or query.  With max_vblank_count =3D=3D 0, it
instead triggers drm_WARN_ON_ONCE(dev, cur_vblank !=3D vblank->last).
Leaving .get_vblank_counter NULL and max_vblank_count at 0 lets DRM core
handle software vblank counting.

> +static bool dcp_crtc_get_vblank_timestamp(struct drm_crtc *crtc, int *ma=
x_error,
> +					  ktime_t *vblank_time, bool in_vblank_irq)
> +{
> +	struct dcp_crtc *dcp_crtc =3D to_dcp_crtc(crtc);
> +	u64 timestamp_ns =3D READ_ONCE(dcp_crtc->hw_vblank_timestamp_ns);
> +
> +	if (!timestamp_ns)
> +		return false;
> +
> +	*vblank_time =3D ns_to_ktime(timestamp_ns);
> +	return true;
> +}

[Severity: Medium]
Can dcp_crtc_get_vblank_timestamp() return a stale cached timestamp on
non-IRQ queries and corrupt vblank timing?

This function ignores in_vblank_irq and returns the last cached
hw_vblank_timestamp_ns even across idle vblank disable/enable cycles or
async commits, where drm_crtc_next_vblank_start() can then compute a
wakeup time in the past.  With max_vblank_count =3D=3D 0, returning a
non-zero timestamp on the first VSYNC after vblank->time was 0 also jumps
vblank->count by T1 / framedur_ns, and keeping the old timestamp when an
HFI VSYNC arrives with timestamp_ns =3D=3D 0 causes drm_update_vblank_count=
()
to see a zero delta and drop the vblank.

[Severity: Medium]
Is hw_vblank_timestamp_ns guaranteed to be in the Linux CLOCK_MONOTONIC
domain?

dcp_crtc_vblank_callback() stores the raw firmware VSYNC timestamp
without any clock-domain conversion or offset tracking, whereas DRM core
falls back to ktime_get() and delivers vblank->time as CLOCK_MONOTONIC to
userspace, retire fences, and absolute hrtimers in
msm_atomic_commit_tail().  Whenever the firmware timer epoch differs from
CLOCK_MONOTONIC (for example after system suspend/resume), frame pacing
and hrtimer wakeups will be miscomputed.

[Severity: Low]
Can an out-of-range or non-monotonic firmware timestamp_ns overflow
signed ktime_t or wrap vblank delta calculations?

timestamp_ns is passed directly to ns_to_ktime() without checking
timestamp_ns <=3D S64_MAX or monotonicity.  A value above S64_MAX becomes a
negative ktime_t in UAPI vblank events, and a backwards timestamp wraps
the unsigned diff_ns subtraction in drm_update_vblank_count() when
max_vblank_count is 0.

> +static void dcp_crtc_atomic_enable(struct drm_crtc *crtc,
> +				   struct drm_atomic_commit *state)
> +{
> +	struct dcp_dpu_kms *dcp_kms =3D dcp_crtc_get_kms(crtc);
> +	struct dcp_crtc_state *cstate =3D to_dcp_crtc_state(crtc->state);
> +	u32 session_id;
> +	int ret;
> +
> +	if (!dcp_crtc_get_session(crtc, &session_id))
> +		return;
> +
> +	ret =3D dcp_hfi_crtc_set_power_mode(dcp_kms->hfi, session_id,
> +					  HFI_MODE_DPMS_ON);
> +	if (ret) {
> +		drm_err(crtc->dev, "CRTC%u: DPMS ON failed: %d\n",
> +			to_dcp_crtc(crtc)->display_id, ret);
> +		cstate->hfi_error =3D ret;
> +	}
> +
> +	drm_crtc_vblank_on(crtc);
> +}

[Severity: Medium]
Can returning early here without calling drm_crtc_vblank_on(crtc) corrupt
vblank->refcount?

dcp_crtc_atomic_disable() unconditionally calls drm_crtc_vblank_off(),
which sets vblank->inmodeset =3D 1 and holds vblank->refcount at 1.  If a
later enable commit has no published session (for example after a runtime
PM resume or session-setup failure) and returns early here,
msm_atomic_commit_tail() still calls vblank_get() and vblank_put() for
the active CRTC: drm_crtc_vblank_get() fails with -EINVAL without keeping
a reference, and vblank_put() drops the inmodeset reference to 0.  On the
next successful drm_crtc_vblank_on(), drm_crtc_vblank_on_config() sees
inmodeset =3D=3D 1 and decrements vblank->refcount to -1.  Calling
drm_crtc_vblank_on(crtc) unconditionally (and recording
cstate->hfi_error =3D -ENODEV) keeps the lifecycle balanced.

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
Does writing cstate->hfi_error here contaminate the new CRTC state on an
active-to-active modeset?

drm_atomic_helper_swap_state() has already run before atomic_disable(),
so crtc->state points to new_crtc_state.  If clearing bandwidth or
setting HFI_MODE_DPMS_OFF fails while tearing down the old mode,
new_crtc_state->hfi_error stays non-zero through atomic_begin() and
atomic_enable(), causing atomic_flush() to skip setting the scan sequence
ID and dcp_crtc_commit_kickoff() to suppress FRAME_TRIGGER for the new
mode.

[Severity: Medium]
Should dcp_crtc_atomic_disable() clear hw_vblank_timestamp_ns to 0, turn
vblank off before HFI_MODE_DPMS_OFF, and clear bandwidth votes after
HFI_MODE_DPMS_OFF?

Because hw_vblank_timestamp_ns is never cleared on disable, the next
drm_crtc_vblank_on() -> drm_reset_vblank_timestamp() reads the stale
pre-disable timestamp into vblank->time instead of leaving it zeroed
until the first VSYNC.  Calling dcp_hfi_crtc_set_bw(0) before
HFI_MODE_DPMS_OFF and drm_crtc_vblank_off() after HFI_MODE_DPMS_OFF also
inverts the hardware power-down order.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-jshekhar-d=
cp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com?part=3D12
