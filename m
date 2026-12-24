Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97FDB606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 06:21:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=obaNvgi2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 09BA610F2F0;
	Thu, 24 Dec 2026 06:21:32 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7306110F2EE
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 06:21:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2B97D42FEF;
 Thu, 24 Dec 2026 06:21:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94C541F000DA;
 Thu, 24 Dec 2026 06:21:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798093285;
 bh=x2puV21jy4HdndArc7l6cqaOXvAD8/SdVWSe2WLBRh4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=obaNvgi2awtV94MyKLbcIAE/zKB0UuuxhUwBO4h7K6qRY+3Pz+hzDjUR8CGWt+adA
 sYx5BdhdX+WnxUAiwvBJp/pTGMzI+ocnP8vJbY/WUf88x7kJcqVhncUZWmtGbzdSEn
 SGxcojRNIkRGmclVn9enwpND7Qy8mZFH5Dnkg0Lm3M/ARj6PBlbd40E1ZvxWFFeok/
 FikUIg/r+wLClXKwGk6NZ1rod6JWdAGZm1foihWfZopulBg37gr/fDM95ujcRoGgx7
 OwPEqovWOE6REjsMUUWj13Ufg/PpFji0xklL3GW/+g7gGQgKBxZ8IFSK7cpxbj9SLh
 crhdvYAdsQxxg==
Message-ID: <sashiko-outbox-286930@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 14/25] drm/msm/dcp: Route HFI display events
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-14-cc623f1deaa0@oss.qualcomm.com>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
 <20261224-jshekhar-dcp-v4-v4-14-cc623f1deaa0@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 06:21:24 +0000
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

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] drm/msm/dcp: dcp_crtc_get_vblank_counter() returns software
  vblank count
- [High] drm/msm/dcp: unsynchronized frame scan-start kickoff state and
  underflow
- [High] drm/msm/dcp: UAF and unlocked drv->kms access in HFI CRTC
  callbacks
- [High] drm/msm/dcp: NULL dereference on uninitialized/zeroed
  caps_cache completions
- [High] drm/msm/dcp: work cancellation order bug in dcp_hfi_stop()
  causes UAF
- [Medium] drm/msm/dcp: missing payload validation in display event
  dispatch
- [Medium] drm/msm/dcp: DMA buffer double-fetch TOCTOU in HFI response
  unpacking
- [Medium] drm/msm/dcp: stale vblank timestamps across disable and
  vblank off/on
- [Low] drm/msm/dcp: unlocked 64-bit hw_vblank_timestamp_ns access tears
  on 32-bit
- [Low] drm/msm/dcp: undisclosed dma_dev NULL check in dcp_hfi_init()
--

commit 7d38dfc9057025ec00b4eface5e1948209ce4272
Author: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

drm/msm/dcp: Route HFI display events

This commit routes asynchronous HFI VSYNC, frame scan-start, and frame
scan-complete events from DCP firmware into the DRM CRTC callbacks, and
adds a NULL check for dma_dev in dcp_hfi_init().

> diff --git a/drivers/gpu/drm/msm/dcp/dcp_hfi_core.c b/drivers/gpu/drm/msm=
/dcp/dcp_hfi_core.c
> index 75261de74b202..506c7d792dda6 100644
> --- a/drivers/gpu/drm/msm/dcp/dcp_hfi_core.c
> +++ b/drivers/gpu/drm/msm/dcp/dcp_hfi_core.c

[ ... ]

> @@ -260,19 +261,57 @@ static void dcp_hfi_store_caps_payload(struct dcp_h=
fi *hfi,
>  	dev_dbg(hfi->dev, "%s: stored %u bytes\n", name, n);
>  }
> =20
> +static void dcp_hfi_dispatch_frame_event(struct dcp_hfi *hfi,
> +					 const struct hfi_packet_info *pkt_info,
> +					 bool scan_start)
> +{
> +	const struct hfi_display_frame_event_data *frame =3D NULL;
> +	u32 sequence_id =3D 0;
> +	u64 timestamp_ns =3D 0;
> +
> +	if (pkt_info->payload_ptr &&
> +	    pkt_info->payload_size >=3D sizeof(*frame)) {
> +		frame =3D pkt_info->payload_ptr;
> +		sequence_id =3D frame->bufferflip_index;
> +		timestamp_ns =3D ((u64)frame->timestamp_hi << 32) |
> +			       frame->timestamp_lo;
> +	}
> +	if (scan_start)
> +		dcp_crtc_hfi_frame_scan_start_cb(hfi->drv,
> +						 pkt_info->id & 0xFFFF,
> +						 sequence_id, timestamp_ns);
> +	else
> +		dcp_crtc_hfi_frame_scan_complete_cb(hfi->drv,
> +						    pkt_info->id & 0xFFFF,
> +						    sequence_id, timestamp_ns);
> +}

[Severity: Medium]
Should dcp_hfi_dispatch_frame_event() and the HFI_COMMAND_DISPLAY_EVENT_VSY=
NC
case below drop packets with a missing or truncated payload instead of
dispatching them with zeroed fields?

For FRAME_SCAN_START, a synthetic sequence_id of 0 matches
dcp_crtc->pending_seq_id when commit_seq_id wraps to 0, prematurely waking
frame_done_wq while scanout buffers are still in use.  For VSYNC, a
timestamp_ns of 0 leaves the previous hw_vblank_timestamp_ns cached, pairing
the new vblank with a stale timestamp.  Unlike
HFI_COMMAND_DEVICE_CALLBACK_RESOURCE_VOTE in the same switch, neither
handler warns or returns early on malformed payloads.

[Severity: Medium]
Can hfi_unpacker_get_packet_info() suffer a DMA double-fetch race that
underflows pkt_info->payload_size or reads out of bounds here?

dcp_hfi_resp_work() passes the coherent DMA buffer buf->data directly to the
unpacker without copying it first.  hfi_unpacker_get_packet_info() validates
the buffer in hfi_sanitize_cmd_buff(), then re-reads packet->payload_info
from shared DMA memory in hfi_packet_at() without bounds checks and computes
packet_size - sizeof(*packet) from a fresh read without checking
packet_size >=3D sizeof(*packet).  A concurrent write from firmware or the
VirtIO backend can underflow u32 payload_size past the sizeof(*frame) check
and cause out-of-bounds reads.

Copying the received len bytes into a private kernel buffer before unpacking
would avoid double-fetching from shared DMA memory.

>  /* Route asynchronous events and capability packets before flag handling=
. */
>  static bool dcp_hfi_dispatch_event(struct dcp_hfi *hfi,
>  				   const struct hfi_packet_info *pkt_info)
>  {
>  	switch (pkt_info->cmd) {
>  	case HFI_COMMAND_DISPLAY_EVENT_VSYNC: {
> +		const struct hfi_display_vsync_data *vsync =3D NULL;
> +		u64 timestamp_ns =3D 0;
> +
> +		if (pkt_info->payload_ptr &&
> +		    pkt_info->payload_size >=3D sizeof(*vsync)) {
> +			vsync =3D pkt_info->payload_ptr;
> +			timestamp_ns =3D ((u64)vsync->timestamp_hi << 32) |
> +				       vsync->timestamp_lo;
> +		}
> +		dcp_crtc_hfi_vblank_cb(hfi->drv, pkt_info->id & 0xFFFF,
> +				       timestamp_ns);
>  		return true;
>  	}

[Severity: High]
Does wiring VSYNC here expose a broken .get_vblank_counter contract in
dcp_crtc_get_vblank_counter()?

dcp_crtc_get_vblank_counter() returns drm_crtc_vblank_count(crtc) (the DRM
software counter) while HFI_COMMAND_DISPLAY_EVENT_VSYNC discards
vsync->vsync_index.  During drm_crtc_vblank_on() ->
drm_reset_vblank_timestamp(), DRM sets vblank->last =3D cur_vblank and
increments vblank->count by 1, so vblank->count stays 1 ahead of
vblank->last.

With max_vblank_count at 0, the next drm_update_vblank_count() with
diff =3D=3D 0 hits drm_WARN_ON_ONCE(dev, cur_vblank !=3D vblank->last).  Wh=
en
dev->max_vblank_count is set to 0xffffffff with vblank_disable_immediate,
every drm_vblank_disable_and_save() and drm_vblank_enable() instead computes
diff =3D 1 and fabricates a spurious vblank increment while failing to count
frames missed while idle.  Drivers without a queryable hardware counter
should leave .get_vblank_counter as NULL and keep max_vblank_count at 0.

[Severity: Medium]
Can dcp_crtc_get_vblank_timestamp() return stale vblank timestamps across
CRTC disable/enable and idle vblank off/on cycles?

dcp_crtc_atomic_disable() calls drm_crtc_vblank_off() without clearing
dcp_crtc->hw_vblank_timestamp_ns, and dcp_crtc_get_vblank_timestamp()
ignores in_vblank_irq and returns true whenever hw_vblank_timestamp_ns is
non-zero.  When drm_reset_vblank_timestamp() or drm_vblank_enable() queries
the timestamp with in_vblank_irq false, it receives the stale pre-disable or
pre-idle timestamp instead of false, and later delivers that stale timestamp
to userspace on vblank and page-flip events.

[Severity: Low]
Can the unlocked 64-bit WRITE_ONCE()/READ_ONCE() on
dcp_crtc->hw_vblank_timestamp_ns tear on 32-bit builds?

dcp_crtc_vblank_callback() writes hw_vblank_timestamp_ns without holding
dev->vblank_time_lock or dcp_crtc->spin_lock, while DRM core reads it
concurrently in dcp_crtc_get_vblank_timestamp().  DRM_MSM_DCP does not
depend on 64BIT, so on 32-bit architectures a 64-bit WRITE_ONCE()/READ_ONCE=
()
splits into two 32-bit accesses and can return a torn timestamp.  Using
atomic64_t or dcp_crtc->spin_lock would avoid tearing.

[Severity: High]
Can dcp_crtc_hfi_vblank_cb() and the frame-scan callbacks hit a
use-after-free on dcp_crtc and drm_device during driver removal or component
unbind?

dcp_hfi_resp_work() invokes these callbacks without any lock, RCU read-side
section, or drm_dev_enter() pinning dcp_kms, ddev, or dcp_crtc, while
dcp_virtio_remove() tears down the DRM device before stopping HFI work:

CPU0 (dcp_virtio_remove)          CPU1 (dcp_hfi_resp_work)
dcp_component_unregister()
  ...
  msm_drm_uninit()
    dcp_dpu_kms_destroy()
    drm_dev_put(ddev)             dcp_hfi_dispatch_event()
      /* frees ddev, vblank,        dcp_crtc_hfi_vblank_cb()
         and drmm dcp_crtc */         dcp_crtc_find_by_session_id()
                                      dcp_crtc_vblank_callback()
                                        /* uses freed dcp_crtc and
                                           dev->vblank */ <-- use-after-free
dcp_virtio_hfi_cleanup()

Additionally, all three callbacks reload drv->kms multiple times without
READ_ONCE(), leaving a TOCTOU NULL pointer dereference if drv->kms is
cleared concurrently.

>  	case HFI_COMMAND_DISPLAY_EVENT_FRAME_SCAN_START:
> +		dcp_hfi_dispatch_frame_event(hfi, pkt_info, true);
>  		return true;

[Severity: High]
Can dcp_crtc_hfi_frame_scan_start_cb() race with dcp_crtc_commit_kickoff()
to prematurely retire scanout buffers or underflow pending_kickoff_cnt
to -1?

dcp_crtc_commit_kickoff() arms pending_kickoff_cnt before updating
pending_seq_id with no lock held, and dcp_crtc_hfi_frame_scan_start_cb()
checks pending_seq_id separately from clearing pending_kickoff_cnt:

CPU0 (dcp_crtc_commit_kickoff)    CPU1 (dcp_hfi_resp_work)
atomic_cmpxchg(
  &pending_kickoff_cnt, 0, 1)
                                  dcp_crtc_hfi_frame_scan_start_cb(seq=3DN)
                                    /* pending_seq_id is still N */
                                    atomic_cmpxchg(
                                      &pending_kickoff_cnt, 1, 0)
                                    wake_up(&frame_done_wq) <-- early retire
dcp_crtc->pending_seq_id =3D N + 1
dcp_hfi_display_commit() -> err
  atomic_dec(&pending_kickoff_cnt)  <-- underflow to -1

A delayed scan-start for sequence N arriving in that window (or preempted
between checking pending_seq_id and the cmpxchg) clears the new commit's
pending_kickoff_cnt, allowing dcp_crtc_wait_for_commit_done() to return
before hardware switches framebuffers.  If dcp_hfi_display_commit() then
fails, the unconditional atomic_dec() drives pending_kickoff_cnt to -1,
stalling waits for 500 ms and failing subsequent kickoffs with -EBUSY.  Both
pending_seq_id and pending_kickoff_cnt should be updated and checked
together under dcp_crtc->spin_lock, with commit-failure cleanup only
clearing pending_kickoff_cnt if it is still armed for the failed sequence.

[ ... ]

> @@ -960,6 +999,9 @@ int dcp_hfi_init(struct dcp_drv *drv,
>  	struct dcp_hfi *hfi;
>  	int i, ret;
> =20
> +	if (!dma_dev)
> +		return -ENODEV;

[Severity: Low]
Why is this dma_dev NULL check in a patch whose commit message only
describes routing HFI display events?  It alters dcp_hfi_init() error
handling and looks like it belongs in commit "drm/msm/dcp: Add HFI VirtIO
transport" or in its own patch.

>  	hfi =3D devm_kzalloc(&vdev->dev, sizeof(*hfi), GFP_KERNEL);
>  	if (!hfi)
>  		return -ENOMEM;

[Severity: High]
Can dcp_hfi_store_caps_payload() trigger a NULL pointer dereference in
complete() on uninitialized or zeroed hfi->caps_cache completions?

dcp_hfi_init() allocates hfi with devm_kzalloc() without calling
init_completion() on hfi->caps_cache.device_done or display_done, and
dcp_hfi_caps_cache_stop() wipes the entire caps_cache with memset() without
holding hfi->caps_lock when dcp_hfi_get_capabilities() finishes or fails.
If a delayed or unsolicited DEVICE_INIT_DEVICE_CAPS or
DEVICE_INIT_DISPLAY_CAPS packet arrives while the completion's wait-queue
list head is zeroed, swake_up_locked() sees list_empty() return false and
dereferences a near-NULL curr->task.  Both completions should be initialized
in dcp_hfi_init() and reset with reinit_completion() under hfi->caps_lock
instead of memset().

[Severity: High]
Can dcp_hfi_stop() and dcp_hfi_quiesce_queues() leave resource_vote_work or
resp_repost_work running after devm_kzalloc() frees hfi?

dcp_hfi_stop() cancels resource_vote_work before resp_work, and
dcp_hfi_dispatch_event() schedules resource_vote_work (and
dcp_hfi_resp_work() schedules resp_repost_work) without checking
shutdown_in_progress.  dcp_hfi_quiesce_queues() later re-cancels only
resp_work:

CPU0 (dcp_virtio_remove)          CPU1 (dcp_hfi_resp_work)
dcp_hfi_stop()
  cancel_work_sync(
    &hfi->resource_vote_work)
                                  dcp_hfi_dispatch_event()
                                    schedule_work(
                                      &hfi->resource_vote_work)
  cancel_work_sync(
    &hfi->resp_work)
dcp_hfi_quiesce_queues()
  cancel_work_sync(
    &hfi->resp_work)
/* devres frees hfi */
                                  dcp_hfi_resource_vote_work()
                                    spin_lock_irqsave(
                                      &hfi->resource_vote_lock)
                                      <-- use-after-free

Both resource_vote_work and resp_repost_work need to be cancelled after
resp_work in dcp_hfi_quiesce_queues(), and dcp_hfi_resp_work() should check
shutdown_in_progress before scheduling them.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-jshekhar-d=
cp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com?part=3D14
