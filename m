Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0166606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:38:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cEmIhtI2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1BAE110E670;
	Wed, 30 Dec 2026 06:38:18 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 99CB510E4E2
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:38:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 81C2A40628;
 Wed, 30 Dec 2026 06:38:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E637A1F000D9;
 Wed, 30 Dec 2026 06:38:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798612691;
 bh=8QOm0mzRf/QmsJv14DZEMArYop5q9o/9GhWrurk3Zhw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=cEmIhtI2D/niUcWy70J0Hj28hiMa4t7zxsQo5lu4lUP0VD4pKT1y6zTJB3rwekKtj
 fSVQqANZPDi5Ud/P/njRbRzOGtrr6oiWBglucUgMNkdaTuhbkz3GeVGKKj/8byFSqn
 ybb2swr+k2CLe9XqrOIneiKI1cAxjF40QOBdcECuJxIdp4g2coStrcOzrbqi2FIHXp
 41eR52zF83PAZhYzuSEL4dH5nq2E1WCDoacZbgcVHCYzwDUxH3bSxbj167om7MSm8Y
 Z/fWdZ7Rs2LDftUj2JFU2zxLSeV/zrqeREQ0rXnfkVLDtesq0I5hOW/iGmfkVccWLU
 9qb0w/2E8xxdQ==
Message-ID: <sashiko-outbox-292370@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 14/25] drm/msm/dcp: Route HFI display events
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261230-jshekhar-dcp-v4-v5-14-a036104d5bbf@oss.qualcomm.com>
References: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
 <20261230-jshekhar-dcp-v4-v5-14-a036104d5bbf@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 06:38:10 +0000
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

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] drm/msm/dcp: bogus vblank count jump on first VSYNC after CRTC
  enable
- [High] drm/msm/dcp: raw firmware VSYNC timestamp used without
  CLOCK_MONOTONIC
- [High] drm/msm/dcp: UAF of dcp_crtc and drm_device in HFI callbacks
  after unbind
- [Medium] drm/msm/dcp: async disable_vblank worker races with VSYNC
  timestamp
- [Medium] drm/msm/dcp: VSYNC and scan-start events use system_wq and
  GFP_KERNEL kmemdup()
- [Low] drm/msm/dcp: lockless read of internal vblank->enabled races
  with disable
- [Low] drm/msm/dcp: un-ratelimited drm_warn() on stale FRAME_SCAN_START
  event
- [Low] drm/msm/dcp: potential unaligned payload_ptr dereference in HFI
  event dispatch
- [Low] drm/msm/dcp: missing sync_vblank allows stale
  dcp_crtc_vblank_callback()
--

commit d813a788bec00a3d1a4378eea79776ca9bd19a92
Author: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

drm/msm/dcp: Route HFI display events

This commit routes asynchronous HFI VSYNC and frame-scan events from DCP
firmware to the corresponding CRTC callbacks and clears cached hardware
vblank timestamps on CRTC enable and disable.

> diff --git a/drivers/gpu/drm/msm/dcp/dcp_crtc.c b/drivers/gpu/drm/msm/dcp=
/dcp_crtc.c
> index 55286ef2a8b13..527a73fb566ac 100644
> --- a/drivers/gpu/drm/msm/dcp/dcp_crtc.c
> +++ b/drivers/gpu/drm/msm/dcp/dcp_crtc.c
> @@ -708,6 +708,7 @@ static void dcp_crtc_atomic_enable(struct drm_crtc *c=
rtc,
>  	u32 session_id;
>  	int ret;
> =20
> +	dcp_crtc_clear_vblank_timestamp(to_dcp_crtc(crtc));
>  	if (dcp_crtc_get_session(crtc, &session_id)) {
>  		ret =3D dcp_hfi_crtc_set_power_mode(dcp_kms->hfi, session_id,
>  						  HFI_MODE_DPMS_ON);

[Severity: High]
Can the first VSYNC after CRTC enable cause a large bogus jump in
vblank->count?

During a modeset, drm_atomic_helper_calc_timestamping_constants() sets a
non-zero vblank->framedur_ns before dcp_crtc_atomic_enable() calls
drm_crtc_vblank_on().  Because dcp_crtc_get_vblank_timestamp() returns false
when !in_vblank_irq, drm_reset_vblank_timestamp() stores vblank->time =3D 0.

When the first HFI VSYNC arrives via dcp_hfi_dispatch_event(),
drm_crtc_handle_vblank() runs drm_update_vblank_count() with in_vblank_irq
set.  With max_vblank_count =3D=3D 0, rc =3D=3D true, and framedur_ns !=3D =
0, DRM
divides timestamp_ns - 0 by framedur_ns and adds the result to
vblank->count, corrupting vblank sequence accounting (and potentially
overflowing or truncating u32 diff).

In addition, setting dev->vblank_disable_immediate =3D true in
dcp_dpu_kms_hw_init() without a queryable non-IRQ hardware counter or
non-IRQ timestamp leaves vblank->count stale across idle periods.  Without
one, .get_vblank_timestamp should be left NULL and vblank_disable_immediate
left false.

> @@ -751,6 +752,7 @@ static void dcp_crtc_atomic_disable(struct drm_crtc *=
crtc,
>  	}
> =20
>  	drm_crtc_vblank_off(crtc);
> +	dcp_crtc_clear_vblank_timestamp(to_dcp_crtc(crtc));
>  }
> =20
>  static const struct drm_crtc_funcs dcp_crtc_funcs =3D {

[Severity: Low]
Can a preempted dcp_crtc_vblank_callback() still deliver a stale vblank
after drm_crtc_vblank_off()?

dcp_crtc_funcs does not implement .sync_vblank, so drm_crtc_vblank_off()
returns without draining an in-flight dcp_hfi_resp_work() callback.  In
dcp_crtc_vblank_callback(), dcp_crtc->spin_lock is dropped before calling
drm_crtc_handle_vblank():

CPU0 (dcp_hfi_resp_work)          CPU1
dcp_crtc_vblank_callback()
  check vblank->enabled =3D=3D true
  hw_vblank_timestamp_ns =3D ts
  spin_unlock(&dcp_crtc->spin_lock)
  <preempted>
                                  dcp_crtc_atomic_disable()
                                    drm_crtc_vblank_off(crtc)
                                    hw_vblank_timestamp_ns =3D 0
                                  dcp_crtc_atomic_enable()
                                    drm_crtc_vblank_on(crtc)
                                    drm_crtc_vblank_get(crtc)
  drm_crtc_handle_vblank(crtc)    <-- stale VSYNC with ts =3D=3D 0

If dcp_crtc_atomic_begin() returns early before a synchronous HFI round-trip
(or on non-modeset vblank off/on when drm.vblankoffdelay < 0), the resumed
callback sees vblank->enabled =3D=3D true and hw_vblank_timestamp_ns =3D=3D=
 0,
falling back to ktime_get() and spuriously advancing vblank->count by one.
Implementing .sync_vblank to drain hfi->resp_work avoids this.

> diff --git a/drivers/gpu/drm/msm/dcp/dcp_hfi_core.c b/drivers/gpu/drm/msm=
/dcp/dcp_hfi_core.c
> index c33cb1e708286..9b976cfccffcf 100644
> --- a/drivers/gpu/drm/msm/dcp/dcp_hfi_core.c
> +++ b/drivers/gpu/drm/msm/dcp/dcp_hfi_core.c

[ ... ]

> @@ -287,19 +288,67 @@ static void dcp_hfi_mark_pipe_caps_received(struct =
dcp_hfi_caps_cache *cache,
>  		complete(&cache->pipe_done);
>  }
> =20
> +static void dcp_hfi_dispatch_frame_event(struct dcp_hfi *hfi,
> +					 const struct hfi_packet_info *pkt_info,
> +					 bool scan_start)
> +{
> +	const struct hfi_display_frame_event_data *frame;
> +	u32 sequence_id;
> +	u64 timestamp_ns;
> +
> +	if (!pkt_info->payload_ptr ||
> +	    pkt_info->payload_size < sizeof(*frame)) {
> +		dev_warn_ratelimited(hfi->dev,
> +				     "dropping malformed frame event cmd=3D0x%x size=3D%u\n",
> +				     pkt_info->cmd, pkt_info->payload_size);
> +		return;
> +	}
> +
> +	frame =3D pkt_info->payload_ptr;
> +	sequence_id =3D frame->bufferflip_index;
> +	timestamp_ns =3D ((u64)frame->timestamp_hi << 32) |
> +		       frame->timestamp_lo;

[Severity: Low]
Can pkt_info->payload_ptr be unaligned here (and in the VSYNC handler
below)?

hfi_sanitize_cmd_buff() validates packet_size bounds before advancing with
hfi_packet_next(), but does not check IS_ALIGNED(packet_size, sizeof(u32)).
In a multi-packet response where an earlier packet has a non-4-byte-aligned
size, casting pkt_info->payload_ptr directly to struct
hfi_display_frame_event_data * or struct hfi_display_vsync_data * and
reading u32 fields triggers CONFIG_UBSAN_ALIGNMENT warnings (or alignment
traps on strict-alignment architectures).  Copying into a local struct with
memcpy() and enforcing 4-byte alignment on packet_size in
hfi_sanitize_cmd_buff() avoids this.

> +	if (scan_start)
> +		dcp_crtc_hfi_frame_scan_start_cb(hfi->drv,
> +						 pkt_info->id & 0xFFFF,
> +						 sequence_id, timestamp_ns);
> +	else
> +		dcp_crtc_hfi_frame_scan_complete_cb(hfi->drv,
> +						    pkt_info->id & 0xFFFF,
> +						    sequence_id, timestamp_ns);
> +}

[Severity: Low]
Should the stale sequence_id warning in dcp_crtc_hfi_frame_scan_start_cb()
be ratelimited?

All surrounding malformed or unexpected HFI event paths use
dev_warn_ratelimited() or drm_err_ratelimited(), whereas
dcp_crtc_hfi_frame_scan_start_cb() calls plain drm_warn().  Repeated stale
FRAME_SCAN_START packets from firmware can flood the console synchronously
from the single dcp_hfi_resp_work() worker and stall subsequent HFI event
and reply processing.

>  /* Route asynchronous events and capability packets before flag handling=
. */
>  static bool dcp_hfi_dispatch_event(struct dcp_hfi *hfi,
>  				   const struct hfi_packet_info *pkt_info)
>  {
>  	switch (pkt_info->cmd) {
>  	case HFI_COMMAND_DISPLAY_EVENT_VSYNC: {
> +		const struct hfi_display_vsync_data *vsync;
> +		u64 timestamp_ns;
> +
> +		if (!pkt_info->payload_ptr ||
> +		    pkt_info->payload_size < sizeof(*vsync)) {
> +			dev_warn_ratelimited(hfi->dev,
> +					     "dropping malformed VSYNC payload size=3D%u\n",
> +					     pkt_info->payload_size);
> +			return true;
> +		}
> +
> +		vsync =3D pkt_info->payload_ptr;
> +		timestamp_ns =3D ((u64)vsync->timestamp_hi << 32) |
> +			       vsync->timestamp_lo;
> +		dcp_crtc_hfi_vblank_cb(hfi->drv, pkt_info->id & 0xFFFF,
> +				       timestamp_ns);
>  		return true;
>  	}

[Severity: High]
Is the raw firmware VSYNC timestamp in Linux CLOCK_MONOTONIC?

dcp_crtc_get_vblank_timestamp() passes timestamp_ns verbatim to
ns_to_ktime(), which DRM core and userspace compositors expect to be in
CLOCK_MONOTONIC (matching the ktime_get() fallback in
drm_crtc_get_last_vbltimestamp()).  There is no host-to-firmware clock
synchronization or offset conversion in the DCP driver, so differing epochs,
suspend offsets, or NTP slewing break presentation timing and can make
ktime_sub(t_vblank, vblank->time) negative when mixed with ktime_get(),
wrapping unsigned diff_ns in drm_update_vblank_count().

[Severity: High]
Can HFI event callbacks hit a use-after-free on dcp_crtc and drm_device
after a sub-component unbinds?

dcp_crtc_hfi_kms_lock() guards KMS access with drv->hfi_cb_lock and checks
drv->hfi_cb_enabled && drv->kms, but drv->hfi_cb_enabled is only cleared in
dcp_virtio_remove().  When a matched sub-component unbinds independently
(such as a DSI panel detach or GPU unbind), msm_drm_unbind() calls
dcp_dpu_kms_destroy() and drm_dev_put() without stopping HFI, taking
drv->hfi_cb_lock, or clearing dcp_kms->crtcs[], dcp_kms->num_crtcs, or
dcp_kms->dev:

CPU0 (dcp_hfi_resp_work)          CPU1 (sub-component unbind)
                                  msm_drm_unbind() -> msm_drm_uninit()
                                    dcp_dpu_kms_destroy()
                                    drm_dev_put(ddev)
                                      /* frees ddev and dcp_crtc */
dcp_crtc_hfi_vblank_cb()
  dcp_crtc_hfi_kms_lock()
    /* hfi_cb_enabled still true */
  dcp_crtc_find_by_session_id()
    dcp_crtc_get_session(crtc)    <-- use-after-free on dcp_crtc

dcp_virtio_probe() also sets drv->hfi_cb_enabled =3D true before deferred
binding completes, so dcp_dpu_setup_pipeline() mutates dcp_kms->crtcs[] and
dcp_kms->num_crtcs without drv->hfi_cb_lock and leaves dangling pointers if
msm_drm_init() fails partway through.  Tying hfi_cb_enabled and dcp_kms
teardown to component bind/unbind under drv->hfi_cb_lock would close both
windows.

[Severity: Medium]
Can an asynchronous disable_vblank worker clobber hw_vblank_timestamp_ns
while a VSYNC callback is in flight?

msm_crtc_disable_vblank() queues vblank_ctrl_worker(enable=3Dfalse)
asynchronously onto priv->kms->wq.  If vblank is re-enabled before that
worker runs, a live VSYNC callback can store hw_vblank_timestamp_ns and drop
dcp_crtc->spin_lock just before the stale worker unconditionally zeroes it:

CPU0 (dcp_hfi_resp_work)          CPU1 (priv->kms->wq)
dcp_crtc_vblank_callback()
  spin_lock(&dcp_crtc->spin_lock)
  hw_vblank_timestamp_ns =3D ts
  spin_unlock(&dcp_crtc->spin_lock)
                                  vblank_ctrl_worker(enable=3Dfalse)
                                    dcp_crtc_vblank(crtc, false)
                                      hw_vblank_timestamp_ns =3D 0  <-- clo=
bber
  drm_crtc_handle_vblank(crtc)
    dcp_crtc_get_vblank_timestamp()
      /* sees 0, returns false */

This forces DRM to fall back to the delayed workqueue ktime_get() timestamp
and skip timestamp-based missed-vblank calculation.

[Severity: Medium]
Will running per-frame VSYNC and FRAME_SCAN_START events through system_wq
with GFP_KERNEL kmemdup() cause latency stalls and dropped commits under
memory pressure?

Now that high-frequency VSYNC and commit-retirement events run on
dcp_hfi_resp_work(), the per-packet kmemdup(buf->data, len, GFP_KERNEL) in
dcp_hfi_resp_work() can stall in direct reclaim across all displays, and an
allocation failure silently drops the buffer without logging.  If
FRAME_SCAN_START is dropped, dcp_crtc_wait_for_commit_done() stalls for the
full 500 ms timeout.  Since hfi->resp_work is a single non-reentrant work
item and len is bounded by DCP_HFI_BUF_SIZE, a pre-allocated scratch buffer
on struct dcp_hfi and a dedicated WQ_HIGHPRI workqueue would avoid both
allocation stalls and normal-priority system_wq contention.

[Severity: Low]
Does dcp_crtc_vblank_callback() have a KCSAN data race reading
drm_crtc_vblank_crtc(crtc)->enabled without DRM's vblank locks?

dcp_crtc_vblank_callback() reads
READ_ONCE(drm_crtc_vblank_crtc(crtc)->enabled) under only
dcp_crtc->spin_lock, reaching into DRM core's internal struct
drm_vblank_crtc while drm_vblank_disable_and_save() writes
vblank->enabled =3D false with a plain store under dev->vblank_time_lock.
Tracking driver-owned vblank enabled state inside struct dcp_crtc under
dcp_crtc->spin_lock avoids both the data race and the internal field access.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-jshekhar-d=
cp-v4-v5-0-a036104d5bbf@oss.qualcomm.com?part=3D14
