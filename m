Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9B71606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 06:16:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gNuH1d1U
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2891A10F060;
	Thu, 24 Dec 2026 06:16:26 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 13FE810F060
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 06:16:20 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7E14060F2F;
 Thu, 24 Dec 2026 06:16:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD8C21F000D9;
 Thu, 24 Dec 2026 06:16:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798092979;
 bh=+RsxAO47qEt6bnyGeHAGS9PZilQ32o/1LGFufrTzEWA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=gNuH1d1UkmHrpWAjc3y77z7n8NC7CXG7Ae7a/q0Fw31cLRcwIsYYbPJ49ZlAUDnuo
 0pWEqIVnU8FyPct79QjtDTlaULKwb6ey8PQkCVjlqZzOg8Ex8O4ByRD9jBEuRpVMak
 X5PuhoETtQEIOsEMRdjyaXdvH0IaZwAJ8wBp/KzQRisqWbD/pND5aK8SW6lo8xLE4t
 FhDyaUBGFAygcU8vZ52QW+Y3+uHjOSpc/XuaDCsET/YpVaVnKPtF4DHs+ZmSn+t8nE
 +2Utxg8MruWY/pQe+k8RJnjuWTeRZb4169cKqJZl+U9W4QodmuvdF1N4SPm+sJOdxO
 jNk4viURDNPlA==
Message-ID: <sashiko-outbox-286922@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 10/25] drm/msm/dcp: Add generic HFI display commands
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-10-cc623f1deaa0@oss.qualcomm.com>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
 <20261224-jshekhar-dcp-v4-v4-10-cc623f1deaa0@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 06:16:18 +0000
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

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [High] drm/msm/dcp: stack UAF on timeout in dcp_hfi_send_sync_on_vq()
- [High] drm/msm/dcp: memset zeroes completions without caps_lock in
  dcp_hfi_kms.c
- [High] drm/msm/dcp: pipe count clobbering in
  dcp_hfi_parse_init_caps_kv()
- [Medium] drm/msm/dcp: uninitialized caps_cache completions in
  dcp_hfi_init()
- [Medium] drm/msm/dcp: dcp_hfi_get_capabilities() ignores pipe
  capability arrival
- [Medium] drm/msm/dcp: unlocked caps_cache reads in
  dcp_hfi_get_capabilities()
- [Medium] drm/msm/dcp: dcp_hfi_parse_kv_buf() skips properties when
  HFI_PROP_SZ is 0
- [Medium] drm/msm/dcp: uninitialized stack buffer in
  dcp_hfi_log_pipe_ids()
- [Medium] drm/msm/dcp: dcp_hfi_crtc_set_power_mode() omits
  HFI_TX_FLAGS_NON_DISCARDABLE
- [Low] drm/msm/dcp: event_id vs event_cmd mismatch in display event
  helpers
- [Low] drm/msm/dcp: dcp_hfi_crtc_set_resource() contradicts
  hfi_resource_cfg
- [Low] drm/msm/dcp: dcp_hfi_plane_disable() duplicates
  dcp_hfi_set_display_property()
--

commit 87bc876658c722b2e772f3f62aafef2064b387a7
Author: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

drm/msm/dcp: Add generic HFI display commands

This patch adds HFI display command helpers for CRTC properties, display
events, plane detach and property submission, frame commits, and device
capability parsing for the Qualcomm DCP driver.

> diff --git a/drivers/gpu/drm/msm/dcp/dcp_hfi_crtc.c b/drivers/gpu/drm/msm=
/dcp/dcp_hfi_crtc.c
> new file mode 100644
> index 0000000000000..4541e881830f0
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/dcp/dcp_hfi_crtc.c
> @@ -0,0 +1,169 @@

[ ... ]

> +#include "hfi/hfi_commands_display_events.h"
> +#include "hfi/hfi_defs_common.h"
> +#include "hfi/hfi_defs_display.h"
> +#include "hfi/hfi_properties_display.h"
> +
> +int dcp_hfi_display_event_register(struct dcp_hfi *hfi, u32 session_id,
> +				   u32 event_cmd)

[Severity: Low]
Should the third parameter of these four display event helpers be typed as
enum hfi_display_event_id event_id?

dcp_hfi.h declares it as u32 event_id, while dcp_hfi_crtc.c names it
event_cmd and includes the unused hfi/hfi_commands_display_events.h header,
which defines a different HFI_COMMAND_DISPLAY_EVENT_* value range.  Typing
it as enum hfi_display_event_id in both files and dropping the unused
include prevents callers from silently passing the wrong namespace.

[ ... ]

> +int dcp_hfi_crtc_set_resource(struct dcp_hfi *hfi, u32 session_id,
> +			      u32 lm_idx, u32 width, u32 height,
> +			      u32 roi_x, u32 roi_y)
> +{
> +	u32 payload[7];
> +
> +	payload[0] =3D 1;
> +	HFI_PACK(&payload[1], HFI_PROPERTY_DISPLAY_SET_RESOURCE_DATA,
> +		 HFI_RESOURCE_LM, lm_idx, width, height,
> +		 (roi_x << 16) | (roi_y & 0xFFFF));

[Severity: Low]
Does this fifth payload word match the firmware layout in struct
hfi_resource_cfg?

struct hfi_resource_cfg in hfi/hfi_defs_display.h defines that fifth u32
word as reserved rather than packed ROI coordinates.  Either struct
hfi_resource_cfg should be updated to document the packed ROI field (and
used here), or this should pass 0 if firmware expects a reserved field.

[ ... ]

> +int dcp_hfi_crtc_set_power_mode(struct dcp_hfi *hfi, u32 session_id,
> +				enum hfi_display_power_mode mode)
> +{
> +	u32 payload[3];
> +
> +	payload[0] =3D 1;
> +	payload[1] =3D HFI_PACK_KEY(HFI_PROPERTY_DISPLAY_POWER_MODE, 0, 1);
> +	payload[2] =3D (u32)mode;
> +
> +	return dcp_hfi_send_no_wait(hfi,
> +				      HFI_COMMAND_DISPLAY_SET_PROPERTY,
> +				      HFI_CMD_BUFF_DISPLAY,
> +				      session_id,
> +				      HFI_PAYLOAD_U32_ARRAY,
> +				      payload, sizeof(payload));
> +}

[Severity: Medium]
Should dcp_hfi_crtc_set_power_mode() pass HFI_TX_FLAGS_NON_DISCARDABLE?

dcp_hfi_send_no_wait() transmits with HFI_TX_FLAGS_NONE, unlike the other
stateful display helpers in this file.  Because power mode transitions are
sent once on CRTC enable or disable rather than refreshed every frame,
firmware discarding this packet under queue pressure would leave the
display power state out of sync with DRM.

[ ... ]

> diff --git a/drivers/gpu/drm/msm/dcp/dcp_hfi_kms.c b/drivers/gpu/drm/msm/=
dcp/dcp_hfi_kms.c
> new file mode 100644
> index 0000000000000..82a7fb420e650
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/dcp/dcp_hfi_kms.c
> @@ -0,0 +1,325 @@

[ ... ]

> +static void dcp_hfi_caps_cache_start(struct dcp_hfi *hfi)
> +{
> +	memset(&hfi->caps_cache, 0, sizeof(hfi->caps_cache));
> +	dcp_hfi_caps_cache_init(&hfi->caps_cache);
> +}
> +
> +static void dcp_hfi_caps_cache_stop(struct dcp_hfi *hfi)
> +{
> +	memset(&hfi->caps_cache, 0, sizeof(hfi->caps_cache));
> +}

[Severity: High]
Can memset() on hfi->caps_cache cause a NULL pointer dereference in
complete()?

hfi->caps_cache embeds struct completion device_done and display_done.
dcp_hfi_caps_cache_stop() zeroes both structs without holding
hfi->caps_lock and leaves their swait_queue_head task_list pointers NULL.
It runs on DEVICE_INIT failure and unconditionally at the end of
dcp_hfi_get_capabilities(), including after a non-fatal display_done
timeout.

Meanwhile, dcp_hfi_resp_work() only takes hfi->caps_lock before calling
complete():

CPU0                              CPU1
dcp_hfi_get_capabilities()
  wait_for_completion_timeout()
  dcp_hfi_caps_cache_stop()
    memset(&hfi->caps_cache, 0)
                                  dcp_hfi_resp_work()
                                    dcp_hfi_dispatch_event()
                                      spin_lock(&hfi->caps_lock)
                                      dcp_hfi_store_caps_payload()
                                        complete(&cache->display_done)
                                          swake_up_locked() <-- NULL deref

In swake_up_locked(), list_empty() sees next =3D=3D NULL !=3D &q->task_list=
 and
dereferences a near-NULL pointer.  dcp_hfi_caps_cache_start() also zeroes
the live completions without hfi->caps_lock.  Initializing the completions
once in dcp_hfi_init(), avoiding memset() over them, and resetting them
with reinit_completion() under hfi->caps_lock behind an active flag would
prevent this.

> +int dcp_hfi_send_device_init(struct dcp_hfi *hfi)
> +{
> +	int ret;
> +
> +	mutex_lock(&hfi->caps_cache_lock);
> +	dcp_hfi_caps_cache_start(hfi);

[Severity: Medium]
Are hfi->caps_cache.device_done and display_done initialized before
response buffers are armed in dcp_hfi_init()?

In commit "drm/msm/dcp: Add HFI VirtIO transport", dcp_hfi_init()
allocates hfi with devm_kzalloc() and calls dcp_hfi_prepost_resp_bufs()
without calling init_completion() on either completion; they are only
initialized here in dcp_hfi_caps_cache_start().  If an early or
unsolicited DEVICE_INIT_DEVICE_CAPS or DEVICE_INIT_DISPLAY_CAPS event
arrives before dcp_hfi_send_device_init() runs, dcp_hfi_store_caps_payload()
calls complete() on a zeroed struct completion and crashes with a NULL
pointer dereference in swake_up_locked().

[ ... ]

> +	ret =3D dcp_hfi_send_sync(hfi,
> +				HFI_COMMAND_DEVICE_INIT,
> +				HFI_CMD_BUFF_DEVICE, 0,
> +				HFI_PAYLOAD_NONE, NULL, 0,
> +				HFI_TX_FLAGS_RESPONSE_REQUIRED |
> +				HFI_TX_FLAGS_NON_DISCARDABLE,
> +				NULL, 0,
> +				DCP_HFI_TIMEOUT_INIT_MS);

[Severity: High]
Can the synchronous HFI helpers introduced in this patch trigger a stack
use-after-free in dcp_hfi_send_sync_on_vq() on timeout?

In commit "drm/msm/dcp: Add HFI VirtIO transport",
dcp_hfi_send_sync_on_vq() puts struct dcp_hfi_completion comp on the stack
and inserts &comp into hfi->pending_xa.  In dcp_hfi_resp_work(),
hfi->resp_drain_lock is dropped before calling dcp_hfi_complete_pending(),
so the timeout path does not serialize against completion:

CPU0                              CPU1
dcp_hfi_send_sync_on_vq()
  wait_for_completion_timeout()
                                  dcp_hfi_resp_work()
                                    spin_unlock(&hfi->resp_drain_lock)
                                    dcp_hfi_complete_pending()
                                      dcp_hfi_pending_find()
  /* timeout */
  spin_lock(&hfi->resp_drain_lock)
  dcp_hfi_pending_find() -> NULL
  spin_unlock(&hfi->resp_drain_lock)
  return -ETIMEDOUT
  /* stack frame unwound */
                                      comp->status =3D status;  <-- UAF
                                      complete(&comp->done);  <-- UAF

Because dcp_hfi_send_sync_on_vq() ignores the NULL return from
dcp_hfi_pending_find(), it unwinds comp while CPU1 is still writing to it.
When dcp_hfi_pending_find() returns NULL on timeout, another thread has
already removed comp, so dcp_hfi_send_sync_on_vq() must wait for
wait_for_completion(&comp.done) before returning.

[ ... ]

> +	case HFI_PROPERTY_DEVICE_INIT_VIG_INDICES:
> +		if (max_words < 1)
> +			break;
> +		count =3D payload[0];
> +		if (count > max_words - 1)
> +			count =3D max_words - 1;
> +		caps->num_vig_pipes =3D 0;
> +		caps->virt_vig_count =3D 0;

[ ... ]

> +	case HFI_PROPERTY_DEVICE_INIT_DMA_INDICES:
> +		if (max_words < 1)
> +			break;
> +		count =3D payload[0];
> +		if (count > max_words - 1)
> +			count =3D max_words - 1;
> +		caps->num_dma_pipes =3D 0;
> +		caps->virt_dma_count =3D 0;

[Severity: High]
Do these resets clobber rect-0 pipe counts when vig_r1_buf and dma_r1_buf
are parsed?

dcp_hfi_get_capabilities() parses device_buf, vig_buf, dma_buf,
vig_r1_buf, and dma_r1_buf sequentially into the same struct dcp_caps, and
both rect-0 and rect-1 pipes use HFI_PROPERTY_DEVICE_INIT_VIG_INDICES and
HFI_PROPERTY_DEVICE_INIT_DMA_INDICES.  When vig_r1_buf and dma_r1_buf are
parsed last, zeroing caps->num_vig_pipes and caps->num_dma_pipes wipes out
the rect-0 counts, causing caps->max_planes to become 0 and probe to fail
with -EINVAL.

[ ... ]

> +static void dcp_hfi_log_pipe_ids(struct device *dev, const char *label,
> +				 const u32 *ids, u32 count)
> +{
> +	char buf[128];
> +	int pos =3D 0;
> +	u32 i;
> +
> +	for (i =3D 0; i < count && pos < (int)sizeof(buf) - 8; i++)
> +		pos +=3D scnprintf(buf + pos, sizeof(buf) - pos,
> +				  "%s0x%x", i ? "," : "", ids[i]);
> +
> +	dev_dbg(dev, "%s: count=3D%u ids=3D[%s]\n", label, count, buf);
> +}

[Severity: Medium]
Does dev_dbg() read an uninitialized stack buffer when count is 0?

buf is never NUL-terminated before the loop (for example, buf[0] =3D '\0').
If any non-empty pipe capability buffer parses cleanly with zero matching
entries, dev_dbg() formats uninitialized stack memory with %s and can read
past the end of buf.

[ ... ]

> +	while (!ret && prop_key) {
> +		dcp_hfi_parse_init_caps_kv(caps, prop_key,
> +					   prop_payload, max_words);
> +		last_read =3D HFI_PROP_SZ(prop_key) ?: max_words;
> +		ret =3D hfi_util_kv_parser_get_next(&kv_parser, last_read,
> +						  &prop_key, &prop_payload,
> +						  &max_words);
> +	}

[Severity: Medium]
Does falling back to max_words drop the remaining properties in the buffer
when HFI_PROP_SZ(prop_key) is 0?

In hfi_util_kv_parser_get_next(), a zero HFI_PROP_SZ leaves *max_words set
to all remaining words in the buffer and expects the caller to pass the
actual number of consumed words in move.  Passing max_words instead jumps
cur_offset straight to the end of the buffer, silently skipping any
subsequent capability properties.

[ ... ]

> +	if (!cache->device_len) {
> +		dev_err(hfi->dev, "DEVICE_INIT_DEVICE_CAPS: empty payload\n");
> +		ret =3D -ENODATA;
> +		goto out_free_cache;
> +	}
> +
> +	ret =3D dcp_hfi_parse_kv_buf(hfi, caps, cache->device_buf,
> +				   cache->device_len);

[Severity: Medium]
Is there a data race between dcp_hfi_get_capabilities() reading
hfi->caps_cache and dcp_hfi_resp_work() writing it?

dcp_hfi_get_capabilities() holds only hfi->caps_cache_lock while reading
cache->*_len and parsing the live cache->*_buf arrays, whereas
dcp_hfi_dispatch_event() -> dcp_hfi_store_caps_payload() writes them under
hfi->caps_lock alone.  For the pipe capability buffers there is no
completion wait either, so on ARM64 the reader can see a non-zero length
before the payload bytes are visible or parse a buffer while
dcp_hfi_resp_work() overwrites it.  Acquiring hfi->caps_lock to snapshot
the lengths and copy out the buffers before parsing would close the race.

> +	if (!wait_for_completion_timeout(&cache->display_done,
> +					 msecs_to_jiffies(DCP_HFI_TIMEOUT_CAPS_MS))) {
> +		dev_warn(hfi->dev,
> +			 "DEVICE_INIT_DISPLAY_CAPS not received\n");
> +	} else if (cache->display_len > 0) {
> +		opt_ret =3D dcp_hfi_parse_kv_buf(hfi, caps, cache->display_buf,
> +					       cache->display_len);
> +		if (opt_ret) {
> +			dev_warn(hfi->dev,
> +				 "DISPLAY_CAPS parse failed: %d (non-fatal)\n",
> +				 opt_ret);
> +		}
> +	}
> +	if (cache->vig_len > 0) {

[Severity: Medium]
Can dcp_hfi_get_capabilities() miss pipe capability events that arrive
after display_done completes?

In dcp_hfi_dispatch_event(), the VIG, DMA, VIG_R1, and DMA_R1 capability
events do not signal any completion and only set bits in
hfi->caps_cache.pipe_caps_received, which is never checked.  Because
dcp_hfi_get_capabilities() reads cache->vig_len and friends immediately
after display_done and then clears caps_cache, any pipe capability event
processed afterward is silently lost, which can drop rect-1 pipes or fail
probe with -EINVAL when max_planes is zero.

[ ... ]

> diff --git a/drivers/gpu/drm/msm/dcp/dcp_hfi_plane.c b/drivers/gpu/drm/ms=
m/dcp/dcp_hfi_plane.c
> new file mode 100644
> index 0000000000000..960628ccd98e3
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/dcp/dcp_hfi_plane.c
> @@ -0,0 +1,63 @@

[ ... ]

> +int dcp_hfi_plane_disable(struct dcp_hfi *hfi, u32 session_id, u32 pipe_=
idx)
> +{
> +	u32 payload[3];
> +	int ret;
> +
> +	payload[0] =3D 1;
> +	payload[1] =3D HFI_PACK_KEY(HFI_PROPERTY_DISPLAY_DETACH_LAYER, 0, 1);
> +	payload[2] =3D pipe_idx;
> +
> +	ret =3D dcp_hfi_send_sync(hfi,
> +				HFI_COMMAND_DISPLAY_SET_PROPERTY,
> +				HFI_CMD_BUFF_DISPLAY,
> +				session_id,
> +				HFI_PAYLOAD_U32_ARRAY,
> +				payload, sizeof(payload),
> +				HFI_TX_FLAGS_RESPONSE_REQUIRED |
> +				HFI_TX_FLAGS_NON_DISCARDABLE,
> +				NULL, 0,
> +				DCP_HFI_TIMEOUT_DISPLAY_MS);
> +	if (ret)
> +		dev_warn(hfi->dev,
> +			 "HFI DETACH_LAYER pipe=3D%u failed: %d\n",
> +			 pipe_idx, ret);
> +	return ret;
> +}

[Severity: Low]
This isn't a bug, but dcp_hfi_plane_disable() duplicates the payload
packing and dcp_hfi_send_sync() call from dcp_hfi_set_display_property()
in dcp_hfi_encoder.c.  Could it delegate to
dcp_hfi_set_display_property(hfi, session_id,
HFI_PROPERTY_DISPLAY_DETACH_LAYER, pipe_idx)?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-jshekhar-d=
cp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com?part=3D10
