Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E3AA606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 06:16:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DQWuuy+E
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B6AD910E6DF;
	Thu, 24 Dec 2026 06:15:59 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3CE9D10E6DF
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 06:15:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8F6846110B;
 Thu, 24 Dec 2026 06:15:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE8331F000D9;
 Thu, 24 Dec 2026 06:15:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798092953;
 bh=7FdoAPi0SZjjJB7QSMSHUa0FKlTFesdL9aMAen1n+Fc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=DQWuuy+ExUwbjMt6rB6f8/3xa3YrUbc5ZJokXCjIPKJ45CgDsMgQv/IbNTBEpp9A4
 WVezF2Md8Qv3SwNj5Yd1sIdpHp9sZjeT87MzRC1bfwPzmH7k/zU8fe+FXlA8A1TTPM
 0vRH/O2ePVh4QpiwY/uHJT6LwF1lv1Kpdyr091tPegpvHIASoslE129AORtuNwVpnG
 idhtWKGB5roPcnmCjVT7ouv1LvMw1VjtR86PhX/FHmnP5BYui94ZVts5JSRgorUNj3
 ha+2xmRagjziFHRMUW74sm8xZUnLyQ6oIWsfyrXAhE7HJkyIutCyM/3R68T/IdkCsr
 5/b5+QOUFlhiA==
Message-ID: <sashiko-outbox-286921@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 09/25] drm/msm/dcp: Handle asynchronous HFI responses
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-9-cc623f1deaa0@oss.qualcomm.com>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
 <20261224-jshekhar-dcp-v4-v4-9-cc623f1deaa0@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 06:15:52 +0000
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
- [High] drm/msm/dcp: uninitialized caps_cache completions crash in
  complete()
- [High] drm/msm/dcp: cancel resource_vote_work after resp_work on
  teardown
- [High] drm/msm/dcp: missing resource_vote_work cancel in
  dcp_hfi_quiesce_queues()
- [High] drm/msm/dcp: stack UAF on timeout in dcp_hfi_send_sync_on_vq()
- [Medium] drm/msm/dcp: malformed RESOURCE_VOTE clobbers pending valid
  resource vote
- [Medium] drm/msm/dcp: unlocked double read of resource_vote_cb in
  worker
- [Medium] drm/msm/dcp: DMA double-fetch OOB read in
  hfi_unpacker_get_packet_info()
- [Low] drm/msm/dcp: duplicate resource_vote_cb run on overlapping votes
- [Low] drm/msm/dcp: embedding caps_cache forces order-3 devm_kzalloc()
- [Low] drm/msm/dcp: commit message claims unimplemented power-control
  HFI handling
--

commit e1e32cc4b1475848eb5e30dd3185fb139be4650e
Author: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

drm/msm/dcp: Handle asynchronous HFI responses

This commit adds asynchronous HFI event dispatch to the response worker,
caching device and pipe capability payloads and deferring resource-vote
processing to a work item before falling through to synchronous command
completions.

> Capability discovery, resource voting, and display power
> control produce asynchronous responses that must not be mistaken for
> ordinary command replies.
>
> Dispatch display events, cache capability payloads, deliver
> power-control notifications, and defer resource-vote processing while
> preserving the existing completion path for synchronous commands.

[Severity: Low]
Does this commit actually handle display power-control responses?
dcp_hfi_dispatch_event() has no cases for HFI_COMMAND_DISPLAY_POWER_CONTROL
or HFI_COMMAND_DISPLAY_EVENT_POWER, and struct dcp_hfi has no power-control
notification callback, so any such packet falls through to the synchronous
or unhandled-packet paths.  Either the dispatch cases are missing or the
commit message should drop the power-control claims.

> diff --git a/drivers/gpu/drm/msm/dcp/dcp_hfi.h b/drivers/gpu/drm/msm/dcp/=
dcp_hfi.h
> index f660c86137055..fee1be5d4f06d 100644
> --- a/drivers/gpu/drm/msm/dcp/dcp_hfi.h
> +++ b/drivers/gpu/drm/msm/dcp/dcp_hfi.h

[ ... ]

> @@ -136,6 +162,21 @@ struct dcp_hfi {
>  	atomic_t packet_id;
>  	/* Blocks new work once transport teardown begins. */
>  	atomic_t shutdown_in_progress;
> +	struct work_struct resource_vote_work;
> +	/* Protects resource_vote_buf, resource_vote_len, and callback state. */
> +	spinlock_t resource_vote_lock;
> +	u8 resource_vote_buf[DCP_HFI_RESOURCE_VOTE_BUF_SIZE];
> +	u32 resource_vote_len;
> +	u32 resource_vote_generation;
> +	void (*resource_vote_cb)(struct dcp_drv *drv,
> +				 const struct dcp_resource_vote_pair *pairs,
> +				 u32 count);
> +	/* Protects capability payload buffers during event delivery. */
> +	spinlock_t caps_lock;
> +	/* Serializes capability transactions. */
> +	struct mutex caps_cache_lock;
> +	struct dcp_hfi_caps_cache caps_cache;
> +
>  };

[Severity: Low]
Should caps_cache be allocated separately instead of embedded by value in
struct dcp_hfi?

Embedding six 4096-byte arrays pushes sizeof(*hfi) past 25 KB, turning
devm_kzalloc() in dcp_hfi_init() into an order-3 (32 KB,
PAGE_ALLOC_COSTLY_ORDER on 4 KB-page kernels) contiguous page allocation and
retaining 24 KB of init-only buffers for the lifetime of the device.
Allocating it with kvzalloc() during capability discovery and freeing it
afterward avoids both.

> diff --git a/drivers/gpu/drm/msm/dcp/dcp_hfi_core.c b/drivers/gpu/drm/msm=
/dcp/dcp_hfi_core.c
> index 22a9e9e613d23..75261de74b202 100644
> --- a/drivers/gpu/drm/msm/dcp/dcp_hfi_core.c
> +++ b/drivers/gpu/drm/msm/dcp/dcp_hfi_core.c

[ ... ]

> @@ -228,6 +233,191 @@ void dcp_hfi_cmd_callback(struct virtqueue *vq)
>  	spin_unlock_irqrestore(&hfi->cmd_lock, flags);
>  }
> =20
> +static void dcp_hfi_store_caps_payload(struct dcp_hfi *hfi,
> +				       struct completion *done,
> +				       u8 *dst, u32 *dst_len,
> +				       const struct hfi_packet_info *pkt_info,
> +				       const char *name)
> +{
> +	u32 n;
> +
> +	if (!pkt_info->payload_ptr || !pkt_info->payload_size) {
> +		dev_dbg(hfi->dev, "%s: empty payload\n", name);
> +		return;
> +	}
> +
> +	if (pkt_info->payload_size > DCP_HFI_CAPS_BUF_SIZE) {
> +		dev_warn(hfi->dev, "%s: payload too large: %u\n",
> +			 name, pkt_info->payload_size);
> +		return;
> +	}
> +
> +	n =3D pkt_info->payload_size;
> +	memcpy(dst, pkt_info->payload_ptr, n);

[Severity: Medium]
Can this memcpy() read past the coherent DMA response buffer if the device
or VirtIO host modifies buf->data during unpacking?

dcp_hfi_resp_work() passes coherent DMA memory (buf->data) directly to
hfi_unpacker_get_packet_info(), which re-reads hdr->cmd_buff_info,
hdr->num_packets, and packet->payload_info multiple times across
hfi_sanitize_cmd_buff(), hfi_packet_at(), and the payload_size calculation
without checking that payload_ptr + payload_size stays within
cmd_buf_hdl->size.  A concurrent DMA write between validation and those
re-reads can advance hfi_packet_at() past buf->data or underflow
packet_size - sizeof(*packet), causing out-of-bounds reads here as well as
in the resource-vote and completion paths.  Copying len bytes from buf->data
into a private non-DMA bounce buffer before unpacking avoids the
double-fetch.

[ ... ]

> +	case HFI_COMMAND_DEVICE_CALLBACK_RESOURCE_VOTE: {
> +		unsigned long vote_flags;
> +		u32 payload_size =3D pkt_info->payload_size;
> +		bool valid =3D pkt_info->payload_ptr && payload_size &&
> +			payload_size <=3D DCP_HFI_RESOURCE_VOTE_BUF_SIZE &&
> +			payload_size % sizeof(struct dcp_resource_vote_wire) =3D=3D 0;
> +
> +		if (!valid) {
> +			dev_warn_ratelimited(hfi->dev,
> +					     "dropping malformed RESOURCE_VOTE payload size=3D%u max=3D%u\n=
",
> +					     payload_size, DCP_HFI_RESOURCE_VOTE_BUF_SIZE);
> +			payload_size =3D 0;
> +		}
> +
> +		spin_lock_irqsave(&hfi->resource_vote_lock, vote_flags);
> +		if (payload_size)
> +			memcpy(hfi->resource_vote_buf, pkt_info->payload_ptr,
> +			       payload_size);
> +		hfi->resource_vote_len =3D payload_size;
> +		hfi->resource_vote_generation++;
> +		spin_unlock_irqrestore(&hfi->resource_vote_lock, vote_flags);
> +
> +		if (payload_size)
> +			schedule_work(&hfi->resource_vote_work);
> +		return true;
> +	}

[Severity: Medium]
Does falling through on !valid clobber a previously buffered valid resource
vote?

Setting payload_size =3D 0 and continuing overwrites hfi->resource_vote_len
with 0 and bumps hfi->resource_vote_generation.  If a malformed packet
arrives before dcp_hfi_resource_vote_work() snapshots an earlier valid vote,
the worker observes len =3D=3D 0 and exits without applying that vote.
Returning true immediately when !valid leaves any pending vote intact.

[ ... ]

> @@ -298,6 +488,8 @@ static void dcp_hfi_resp_work(struct work_struct *wor=
k)
>  						"HFI error: cmd=3D0x%x pkt_id=3D%u\n",
>  						pkt_info.cmd, pkt_info.packet_id);
>  					dcp_hfi_complete_pending(hfi, &pkt_info, -EIO);
> +				} else if (dcp_hfi_dispatch_event(hfi, &pkt_info)) {
> +					/* Event dispatch runs before flag handling. */
>  				} else if (pkt_info.flags & HFI_RX_FLAGS_SUCCESS) {

[Severity: High]
Can dcp_hfi_complete_pending() write to a popped stack frame when
dcp_hfi_send_sync_on_vq() times out?

dcp_hfi_resp_work() drops hfi->resp_drain_lock before unpacking packets and
calling dcp_hfi_complete_pending(), while dcp_hfi_send_sync_on_vq() takes
resp_drain_lock on timeout and ignores a NULL return from
dcp_hfi_pending_find():

CPU0                                 CPU1
dcp_hfi_resp_work()                  dcp_hfi_send_sync_on_vq()
  spin_unlock(&resp_drain_lock)
  dcp_hfi_complete_pending()
    dcp_hfi_pending_find()
      (erases comp)
                                       wait_for_completion_timeout() =3D=3D=
 0
                                       spin_lock(&resp_drain_lock)
                                       dcp_hfi_pending_find() -> NULL
                                       spin_unlock(&resp_drain_lock)
                                       return -ETIMEDOUT  (pops comp)
    memcpy(comp->resp_data, ...)     <-- use-after-free
    comp->status =3D status;
    complete(&comp->done);

Because resp_drain_lock does not serialize against completion delivery,
comp on CPU1's stack (and caller resp_data) can be freed before CPU0 writes
to it and calls complete().  On timeout, if dcp_hfi_pending_find() returns
NULL, dcp_hfi_send_sync_on_vq() should wait on comp.done (or pending_lock
should be held across the completion update).

[ ... ]

> @@ -651,6 +844,47 @@ int dcp_hfi_send_no_wait(struct dcp_hfi *hfi,
>  			payload_type, payload, payload_size, HFI_TX_FLAGS_NONE);
>  }
> =20
> +static void dcp_hfi_resource_vote_work(struct work_struct *work)
> +{
> +	struct dcp_hfi *hfi =3D container_of(work, struct dcp_hfi,
> +					     resource_vote_work);
> +	u8 buf[DCP_HFI_RESOURCE_VOTE_BUF_SIZE];
> +	struct dcp_resource_vote_pair pairs[DCP_HFI_RESOURCE_VOTE_BUF_SIZE /
> +							 sizeof(struct dcp_resource_vote_wire)];
> +	const struct dcp_resource_vote_wire *wire;
> +	u32 len, generation, count, i;
> +	bool dirty;
> +	unsigned long flags;
> +
> +	do {
> +		spin_lock_irqsave(&hfi->resource_vote_lock, flags);
> +		len =3D hfi->resource_vote_len;
> +		generation =3D hfi->resource_vote_generation;
> +		if (len)
> +			memcpy(buf, hfi->resource_vote_buf, len);
> +		spin_unlock_irqrestore(&hfi->resource_vote_lock, flags);
> +
> +		if (!len || !hfi->resource_vote_cb)
> +			return;
> +		if (len % sizeof(struct dcp_resource_vote_wire)) {
> +			dev_warn_ratelimited(hfi->dev,
> +					     "dropping malformed RESOURCE_VOTE size=3D%u\n", len);
> +			return;
> +		}
> +		count =3D len / sizeof(struct dcp_resource_vote_wire);
> +		wire =3D (const struct dcp_resource_vote_wire *)buf;
> +		for (i =3D 0; i < count; i++) {
> +			pairs[i].key =3D le32_to_cpu(wire[i].key);
> +			pairs[i].value =3D get_unaligned_le64(&wire[i].value);
> +		}
> +
> +		hfi->resource_vote_cb(hfi->drv, pairs, count);

[Severity: Medium]
Can the unlocked double read of hfi->resource_vote_cb dereference a NULL
function pointer if a writer clears the callback concurrently?

struct dcp_hfi documents resource_vote_lock as protecting callback state,
but dcp_hfi_resource_vote_work() reads hfi->resource_vote_cb twice outside
the lock (once for the NULL check and again for the indirect call).
Snapshotting resource_vote_cb into a local variable under
resource_vote_lock avoids this race.

> +		spin_lock_irqsave(&hfi->resource_vote_lock, flags);
> +		dirty =3D generation !=3D hfi->resource_vote_generation;
> +		spin_unlock_irqrestore(&hfi->resource_vote_lock, flags);
> +	} while (dirty);
> +}

[Severity: Low]
Does an overlapping vote cause dcp_hfi_resource_vote_work() to invoke
resource_vote_cb() twice with the same vote?

If a second vote arrives while run 1 is executing, dcp_hfi_dispatch_event()
queues a second run of resource_vote_work and run 1 also drains that new
generation in its do/while (dirty) loop.  Because hfi->resource_vote_len is
never cleared and the applied generation is not persisted on hfi, the queued
run 2 then reads the unchanged buffer and delivers the same vote again.
Clearing hfi->resource_vote_len =3D 0 when snapshotting (or recording the
applied generation) avoids the duplicate work.

[ ... ]

> @@ -738,7 +972,10 @@ int dcp_hfi_init(struct dcp_drv *drv,
> =20
>  	spin_lock_init(&hfi->cmd_lock);
>  	spin_lock_init(&hfi->pending_lock);
> +	spin_lock_init(&hfi->resource_vote_lock);
>  	spin_lock_init(&hfi->resp_drain_lock);
> +	spin_lock_init(&hfi->caps_lock);
> +	mutex_init(&hfi->caps_cache_lock);

[Severity: High]
Are hfi->caps_cache.device_done and hfi->caps_cache.display_done left
uninitialized here?

hfi is allocated with devm_kzalloc(), so both completions remain all-zero
(wait.task_list.next is NULL and wait.lock is uninitialized) when
dcp_hfi_prepost_resp_bufs() arms resp_vq.  If
HFI_COMMAND_DEVICE_INIT_DEVICE_CAPS or HFI_COMMAND_DEVICE_INIT_DISPLAY_CAPS
arrives before init_completion() is called, dcp_hfi_store_caps_payload()
calls complete(done) -> swake_up_locked(), where list_empty(&q->task_list)
sees NULL !=3D &q->task_list and dereferences a near-NULL pointer.

Similarly, dcp_hfi_deinit() zeroes the entire hfi->caps_cache with memset(),
which clobbers the embedded completions' spinlocks and waitqueue heads.

[ ... ]

> @@ -818,6 +1059,7 @@ void dcp_hfi_stop(struct dcp_hfi *hfi)
>  	atomic_set(&hfi->shutdown_in_progress, 1);
>  	spin_unlock_irqrestore(&hfi->cmd_lock, flags);
> =20
> +	cancel_work_sync(&hfi->resource_vote_work);
>  	cancel_work_sync(&hfi->resp_work);
>  	cancel_delayed_work_sync(&hfi->resp_repost_work);
>  	dcp_hfi_cancel_pending(hfi, -ENODEV);

[Severity: High]
Can cancelling resource_vote_work before resp_work leave resource_vote_work
running after hfi is freed?

dcp_hfi_resp_work() checks shutdown_in_progress only once on entry, and
dcp_hfi_dispatch_event() schedules resource_vote_work unconditionally:

CPU0                                 CPU1
dcp_hfi_resp_work()                  dcp_hfi_stop()
  (past shutdown_in_progress check)    atomic_set(&shutdown_in_progress, 1)
                                       cancel_work_sync(&resource_vote_work)
  dcp_hfi_dispatch_event()
    schedule_work(&resource_vote_work)
                                       cancel_work_sync(&resp_work)
                                     devres frees hfi
dcp_hfi_resource_vote_work()
  spin_lock(&hfi->resource_vote_lock)  <-- use-after-free

The error unwind path in dcp_hfi_init() has the same inverted order.
cancel_work_sync(&hfi->resp_work) must run before
cancel_work_sync(&hfi->resource_vote_work) in both places.

[Severity: High]
Does dcp_hfi_quiesce_queues() also need to cancel hfi->resource_vote_work
after cancel_work_sync(&hfi->resp_work)?

dcp_hfi_quiesce_queues() drains resp_work after virtio_synchronize_cbs()
during suspend, restore failure, and cleanup, but never cancels
resource_vote_work.  An in-flight resp_work can schedule resource_vote_work
right before cancel_work_sync(&hfi->resp_work) returns, allowing
dcp_hfi_resource_vote_work() to execute against a suspended device or freed
struct dcp_hfi.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-jshekhar-d=
cp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com?part=3D9
