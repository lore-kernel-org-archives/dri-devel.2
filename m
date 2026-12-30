Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1F58606A684
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:33:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g6v8ikKm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1542010E58E;
	Wed, 30 Dec 2026 06:33:54 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D03A010E58E
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:33:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 23D8D612AD;
 Wed, 30 Dec 2026 06:33:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C3E51F000DA;
 Wed, 30 Dec 2026 06:33:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798612425;
 bh=/K2malcq4Zp+vhY83ktJb5e9JyrLB/Qx08y9akbRhtQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=g6v8ikKm8w252HAdk5nXbtng9De+Ld/79QN1k001yrCLW2BB21lGRTe6aURQZkl+N
 3RAqYOPXKaDIl5OVPxAAmc5Ps5ucJkgRWUbX0sPRZndXh3wbnVwOANgd1TDNCoYqjQ
 rfQMTIv/qv5Ay1S4XHIslFG+HitTeBkNjOf9RY0VpdEpD8zKBThcbnOXkWogKV3rVn
 JxtL8ZEYTgKLdVC8gE6E1FUVJgdtN/PLg+oDLvzULvJEeX/nthbatKdpgPL9K31fDo
 5s5z7WGDdF7SuScbceRjyQICS7szvIfaW4SIYPVLi5TgmuDJYW14dKBDzC9Sxqf6GF
 5Ku1dfYV5z0EQ==
Message-ID: <sashiko-outbox-292365@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 08/25] drm/msm/dcp: Add HFI VirtIO transport
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261230-jshekhar-dcp-v4-v5-8-a036104d5bbf@oss.qualcomm.com>
References: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
 <20261230-jshekhar-dcp-v4-v5-8-a036104d5bbf@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 06:33:45 +0000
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

Thank you for your contribution! Sashiko AI review found 17 potential
issues to consider:
- [Medium] drm/msm/dcp: dcp_hfi_prepost_resp_bufs() fails init on rings
  under 64 entries
- [Medium] drm/msm/dcp: UAF race between cmd buffer alloc and
  dcp_hfi_stop()/deinit()
- [Medium] drm/msm/dcp: dcp_hfi_resp_work() ignores shutdown_in_progress
  in drain loop
- [Medium] drm/msm/dcp: unordered vq and shutdown updates in
  dcp_hfi_restore_queues()
- [Medium] drm/msm/dcp: per-response kmemdup() churn and OOM drop in
  dcp_hfi_resp_work()
- [Medium] drm/msm/dcp: open-coded 30-40ms polling loop in
  _dcp_hfi_buf_alloc()
- [Medium] drm/msm/dcp: broken virtqueue interrupt suppression in HFI
  callbacks/drain
- [Medium] drm/msm/dcp: unbounded repost retry on broken resp_vq and
  spurious notify
- [Medium] drm/msm/dcp: completed TX descriptors only reclaimed in
  dcp_hfi_cmd_callback()
- [Low] drm/msm/dcp: dcp_hfi_send_sync_on_vq() ignores completion on
  timeout race
- [Low] drm/msm/dcp: triplicated packet packing, dead vq arg, and unused
  buf->comp
- [Low] drm/msm/dcp: TOCTOU shutdown_in_progress check in
  dcp_hfi_cmd_callback()
- [Low] drm/msm/dcp: dcp_hfi_pending_add() masks errno and
  pending_find() erases
- [Low] drm/msm/dcp: unratelimited hex dump and error logs in
  dcp_hfi_resp_work()
- [Low] drm/msm/dcp: O(N^2) packet unpacking in dcp_hfi_resp_work()
- [Low] drm/msm/dcp: transport shutdown misreported as -ENOMEM in HFI
  send paths
- [Low] drm/msm/dcp: redundant xa_init() after xa_destroy() in
  dcp_hfi_cancel_pending()
--

commit 4ab404c4ef9d8422d40c12aa984e8d6d045d0f23
Author: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

drm/msm/dcp: Add HFI VirtIO transport

This commit adds the HFI VirtIO transport layer for DCP, managing DMA
command and response buffer pools, virtqueue callbacks, and synchronous
and asynchronous command submission and teardown.

> diff --git a/drivers/gpu/drm/msm/dcp/dcp_hfi_core.c b/drivers/gpu/drm/msm=
/dcp/dcp_hfi_core.c
> new file mode 100644
> index 0000000000000..5f5e7ef4ece36
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/dcp/dcp_hfi_core.c
> @@ -0,0 +1,899 @@

[ ... ]

> +	if (atomic_read(&hfi->shutdown_in_progress)) {
> +		dev_dbg(hfi->dev,
> +			"HFI shutdown in progress =E2=80=94 refusing %s buffer allocation\n",
> +			pool_name);
> +		return NULL;
> +	}

[Severity: Low]
Should _dcp_hfi_buf_alloc() and dcp_hfi_buf_alloc_atomic() distinguish
transport shutdown from pool exhaustion?

Because both return NULL in either case, dcp_hfi_send_sync_on_vq(),
dcp_hfi_send_no_wait_flags(), and dcp_hfi_send_no_wait_atomic_flags()
report -ENOMEM and log misleading TX pool exhaustion errors during
teardown, whereas dcp_hfi_send_cmd_async() and dcp_hfi_stop() return
-ENODEV.  Returning ERR_PTR(-ENODEV) vs ERR_PTR(-ENOMEM) would keep
error reporting consistent.

> +
> +	for (retry =3D 0; retry <=3D DCP_HFI_BUF_ALLOC_RETRIES; retry++) {
> +		if (atomic_read(&hfi->shutdown_in_progress))
> +			return NULL;
> +
> +		spin_lock_irqsave(lock, flags);
> +		if (!list_empty(free_list)) {
> +			buf =3D list_first_entry(free_list,
> +					       struct dcp_hfi_buf, node);
> +			list_del(&buf->node);
> +		}
> +		spin_unlock_irqrestore(lock, flags);

[Severity: Medium]
Can a sender holding a checked-out command buffer hit a use-after-free
when dcp_hfi_stop() and dcp_hfi_deinit() tear down the pools?

Both _dcp_hfi_buf_alloc() and dcp_hfi_buf_alloc_atomic() check
shutdown_in_progress before taking cmd_lock, and neither records an
active borrower count.  dcp_hfi_stop() sets shutdown_in_progress under
cmd_lock and returns without waiting for checked-out buffers to come
back before dcp_hfi_deinit() frees the DMA pools:

CPU0                              CPU1
dcp_hfi_send_sync()
  _dcp_hfi_buf_alloc()
    shutdown_in_progress =3D=3D 0
                                  dcp_hfi_stop()
                                    lock(&hfi->cmd_lock)
                                    shutdown_in_progress =3D 1
                                    unlock(&hfi->cmd_lock)
    lock(&hfi->cmd_lock)
    pop buf from cmd_free_list
    unlock(&hfi->cmd_lock)
                                  dcp_hfi_deinit()
                                    dma_free_coherent(buf->data)
  hfi_create_header(buf->data)    <-- use-after-free

Even without the TOCTOU, a sender that pops a buffer just before
dcp_hfi_stop() can still write into freed DMA memory during device
unbind, or submit a stale pre-suspend packet after
dcp_hfi_restore_queues() clears shutdown_in_progress.  Checking
shutdown_in_progress under cmd_lock and draining checked-out command
buffers in dcp_hfi_stop() would close this window.

> +
> +		if (buf)
> +			return buf;
> +
> +		if (retry < DCP_HFI_BUF_ALLOC_RETRIES)
> +			usleep_range(DCP_HFI_BUF_ALLOC_SLEEP_US_MIN,
> +				     DCP_HFI_BUF_ALLOC_SLEEP_US_MAX);
> +	}

[Severity: Medium]
Can this open-coded polling loop stall display threads for 30-40 ms per
retry even when TX buffers are freed microseconds later?

Neither dcp_hfi_cmd_callback(), dcp_hfi_buf_free(), nor dcp_hfi_stop()
wakes threads sleeping in usleep_range(30000, 40000).  Transient
exhaustion of the 64-entry TX pool therefore drops multiple frames on
60-120 Hz displays and delays shutdown detection.  Replacing the polling
loop with a wait_queue_head_t and wait_event_timeout() woken on buffer
return and shutdown would avoid these stalls.

[ ... ]

> +struct dcp_hfi_buf *dcp_hfi_buf_alloc_atomic(struct dcp_hfi *hfi)
> +{
> +	struct dcp_hfi_buf *buf =3D NULL;
> +	unsigned long flags;
> +
> +	if (atomic_read(&hfi->shutdown_in_progress))
> +		return NULL;
> +
> +	spin_lock_irqsave(&hfi->cmd_lock, flags);
> +	if (!list_empty(&hfi->cmd_free_list)) {
> +		buf =3D list_first_entry(&hfi->cmd_free_list,
> +				       struct dcp_hfi_buf, node);
> +		list_del(&buf->node);
> +	}
> +	spin_unlock_irqrestore(&hfi->cmd_lock, flags);
> +
> +	return buf;
> +}

[Severity: Medium]
Can atomic callers fail with -ENOMEM or -ENOSPC even when completed TX
buffers are already waiting in cmd_vq?

virtqueue_get_buf() on cmd_vq is only called from dcp_hfi_cmd_callback()
in IRQ context, never in dcp_hfi_buf_alloc_atomic(), _dcp_hfi_buf_alloc(),
or dcp_hfi_send_cmd_async().  When an IRQ-disabled caller such as
dcp_crtc_vblank() runs while cmd_free_list is empty, dcp_hfi_cmd_callback()
cannot run on that CPU to reclaim completed descriptors, dropping the
command.  Reclaiming used buffers from cmd_vq under cmd_lock when the
free list is empty or on -ENOSPC would prevent these spurious failures.

> +
> +/* Multi-packet headers register each response completion before submiss=
ion. */
> +int dcp_hfi_pending_add(struct dcp_hfi *hfi,
> +			struct dcp_hfi_completion *comp)
> +{
> +	unsigned long flags;
> +	int ret;
> +
> +	spin_lock_irqsave(&hfi->pending_lock, flags);
> +	ret =3D xa_insert(&hfi->pending_xa, comp->packet_id, comp, GFP_ATOMIC);
> +	spin_unlock_irqrestore(&hfi->pending_lock, flags);
> +
> +	if (ret < 0) {
> +		dev_err_ratelimited(hfi->dev,
> +				    "HFI pending XArray full or collision at pkt_id=3D%u: %d\n",
> +			comp->packet_id, ret);
> +		return -EBUSY;
> +	}
> +	return 0;
> +}
> +
> +struct dcp_hfi_completion *dcp_hfi_pending_find(struct dcp_hfi *hfi,
> +						u32 packet_id)
> +{
> +	unsigned long flags;
> +	struct dcp_hfi_completion *comp;
> +
> +	spin_lock_irqsave(&hfi->pending_lock, flags);
> +	comp =3D xa_erase(&hfi->pending_xa, packet_id);
> +	spin_unlock_irqrestore(&hfi->pending_lock, flags);
> +	return comp;
> +}

[Severity: Low]
Should dcp_hfi_pending_add() return ret instead of overwriting -ENOMEM
from xa_insert() with -EBUSY?

Also, dcp_hfi_pending_find() destructively removes the entry with
xa_erase(), and every caller uses it only for removal.  Naming it
dcp_hfi_pending_remove() or dcp_hfi_pending_erase() would match what it
actually does.

[ ... ]

> +	xa_destroy(&hfi->pending_xa);
> +	xa_init(&hfi->pending_xa);
> +	spin_unlock_irqrestore(&hfi->pending_lock, flags);

[Severity: Low]
Is the xa_init() call after xa_destroy() needed?

xa_destroy() already resets the XArray to empty and leaves it reusable,
while xa_init() re-initializes the embedded xa_lock spinlock in place
from a second call site, assigning a duplicate lockdep class key across
suspend/resume cycles.

[ ... ]

> +void dcp_hfi_cmd_callback(struct virtqueue *vq)
> +{
> +	struct dcp_drv *drv =3D vq->vdev->priv;
> +	struct dcp_hfi *hfi =3D drv ? drv->hfi : NULL;
> +
> +	struct dcp_hfi_buf *buf;
> +	unsigned int len;
> +	unsigned long flags;
> +
> +	if (!hfi)
> +		return;
> +
> +	if (atomic_read(&hfi->shutdown_in_progress))
> +		return;
> +
> +	spin_lock_irqsave(&hfi->cmd_lock, flags);

[Severity: Low]
Should dcp_hfi_cmd_callback() re-check shutdown_in_progress after
acquiring cmd_lock?

Because the check happens before locking, a callback that reads 0 can
block on cmd_lock while dcp_hfi_stop() sets shutdown_in_progress =3D 1
and returns, then touch cmd_vq and re-enable callbacks concurrently with
virtio_reset_device().

> +	virtqueue_disable_cb(vq);
> +	do {
> +		while ((buf =3D virtqueue_get_buf(vq, &len)) !=3D NULL)
> +			_dcp_hfi_buf_free_locked(buf, &hfi->cmd_free_list);
> +	} while (!virtqueue_enable_cb(vq));
> +	spin_unlock_irqrestore(&hfi->cmd_lock, flags);
> +}

[Severity: Medium]
Does calling virtqueue_disable_cb() outside the drain loop defeat
interrupt suppression on retry iterations?

virtqueue_enable_cb() re-enables callbacks before polling, so when it
returns false, interrupts remain enabled for every subsequent pass.  The
same pattern appears in dcp_hfi_resp_work() (where the retry pass also
drops resp_drain_lock with local IRQs enabled while unpacking packets),
and dcp_hfi_resp_callback() schedules resp_work without disabling RX
callbacks, allowing bursty responses to trigger spurious interrupts and
redundant schedule_work() wakeups.

[ ... ]

> +			resp_data =3D kmemdup(buf->data, len, GFP_KERNEL);
> +			if (!resp_data)
> +				goto repost;

[Severity: Medium]
Can this per-response kmemdup() stall or silently drop HFI responses
under memory pressure?

Every firmware response and high-frequency display event allocates up to
4 KiB with GFP_KERNEL and frees it before returning; under memory
pressure, direct reclaim stalls the single response worker, and an OOM
failure drops the response without logging or waking pending
dcp_hfi_send_sync() waiters, leading to multi-second timeouts.  Because
resp_work never runs concurrently with itself and resp_data does not
escape the function, a single pre-allocated DCP_HFI_BUF_SIZE scratch
buffer on struct dcp_hfi avoids both the allocator churn and OOM drops.

[ ... ]

> +			if (rc) {
> +				dev_warn_ratelimited(hfi->dev,
> +						     "HFI resp: invalid header (rc=3D%d) len=3D%u\n",
> +					     rc, len);
> +				print_hex_dump(KERN_WARNING, "HFI resp raw: ",
> +					       DUMP_PREFIX_OFFSET, 16, 4,
> +					       resp_data, min_t(u32, len, 64), false);
> +				goto free_response;
> +			}

[Severity: Low]
Can repeated malformed responses or error packets flood the kernel log?

print_hex_dump() runs unconditionally on every invalid header, bypassing
the preceding dev_warn_ratelimited().  Inside the per-packet loop below,
HFI_RX_FLAGS_SYSTEM_ERROR and HFI_RX_FLAGS_DEVICE_ERROR also use
unratelimited dev_err() (up to 127 messages per 4 KiB buffer), and the
length check above logs "short buffer" even when len exceeds
DCP_HFI_BUF_SIZE.

> +
> +			for (pkt_num =3D 1; pkt_num <=3D hdr_info.num_packets; pkt_num++) {
> +				memset(&pkt_info, 0, sizeof(pkt_info));
> +				rc =3D hfi_unpacker_get_packet_info(&hdl, pkt_num,
> +								  &pkt_info);

[Severity: Low]
Is this packet loop O(N^2) on multi-packet HFI responses?

Each call to hfi_unpacker_get_packet_info() re-runs
hfi_sanitize_cmd_buff() over all packets and then walks from packet 1 to
pkt_num via hfi_packet_at().  Sanitizing the buffer once before the loop
and advancing a packet pointer sequentially would make unpacking linear.

[ ... ]

> +repost:
> +			spin_lock_irqsave(&hfi->resp_drain_lock, drain_flags);
> +			dcp_hfi_buf_init_sg(buf, DCP_HFI_BUF_SIZE);
> +			if (virtqueue_add_inbuf_premapped(vq, &buf->sg, 1, buf,
> +							  NULL, GFP_ATOMIC)) {
> +				list_add_tail(&buf->node, &hfi->resp_repost_list);
> +				if (!atomic_read(&hfi->shutdown_in_progress))
> +					schedule_delayed_work(&hfi->resp_repost_work,
> +							      msecs_to_jiffies(20));
> +			}
> +		}
> +
> +		if (virtqueue_kick_prepare(vq))
> +			virtqueue_notify(vq);
> +		if (virtqueue_enable_cb(vq))
> +			break;
> +	}

[Severity: Medium]
Can dcp_hfi_resp_work() keep reposting buffers, ringing the doorbell,
and looping after dcp_hfi_stop() sets shutdown_in_progress?

shutdown_in_progress is only checked once at function entry, and the
for (;;) loop has no per-invocation budget.  Because dcp_hfi_stop()
blocks in cancel_work_sync(&hfi->resp_work) before virtio_reset_device()
stops the firmware, continuous firmware events can keep
virtqueue_enable_cb() returning false and stall teardown.  Re-checking
shutdown_in_progress under resp_drain_lock before reposting or
re-enabling callbacks, and bounding the number of buffers processed per
invocation, would prevent this.

[ ... ]

> +static int dcp_hfi_send_sync_on_vq(struct dcp_hfi *hfi,
> +				   struct virtqueue *vq __maybe_unused,
> +				   u32 cmd,

[Severity: Low]
Can the dead vq parameter and the duplicated single-packet packing code
be cleaned up?

dcp_hfi_send_sync_on_vq() is always passed NULL for vq, and the same
~30-line header and packet setup is repeated verbatim in
dcp_hfi_send_sync_on_vq(), dcp_hfi_send_no_wait_flags(), and
dcp_hfi_send_no_wait_atomic_flags().  Also, struct dcp_hfi_buf.comp in
dcp_hfi.h is never read and holds a dangling pointer to a stack-local
completion until TX reclamation.

[ ... ]

> +	if (!wait_for_completion_timeout(&comp.done, msecs_to_jiffies(timeout_m=
s))) {
> +		dev_err(hfi->dev,
> +			"HFI cmd=3D0x%x buf_type=3D%s object_id=3D%u timed out after %ums (pk=
t_id=3D%u)\n",
> +			cmd, dcp_hfi_cmd_buff_type_name(cmd_type), object_id,
> +			timeout_ms, packet_id);
> +		dcp_hfi_pending_find(hfi, packet_id);
> +		return -ETIMEDOUT;
> +	}
> +
> +	return comp.status;

[Severity: Low]
Can dcp_hfi_send_sync_on_vq() return a false -ETIMEDOUT when the
response arrives right as the timeout expires?

Both dcp_hfi_complete_pending() and dcp_hfi_cancel_pending() erase
packet_id and store comp.status under pending_lock.  If that runs
between wait_for_completion_timeout() returning 0 and
dcp_hfi_pending_find() locking pending_lock, dcp_hfi_pending_find()
returns NULL, meaning comp.status is already valid; checking its return
value before logging an error and returning -ETIMEDOUT avoids masking
the real status.

[ ... ]

> +static int dcp_hfi_prepost_resp_bufs(struct dcp_hfi *hfi)
> +{
> +	int i, ret;
> +
> +	for (i =3D 0; i < DCP_HFI_RESP_POOL_SIZE; i++) {
> +		struct dcp_hfi_buf *buf =3D &hfi->resp_pool[i];
> +
> +		dcp_hfi_buf_init_sg(buf, DCP_HFI_BUF_SIZE);
> +
> +		ret =3D virtqueue_add_inbuf_premapped(hfi->resp_vq, &buf->sg, 1,
> +						    buf, NULL, GFP_KERNEL);
> +		if (ret) {
> +			dev_warn(hfi->dev,
> +				 "resp_vq full at buf %d/%d: %d\n",
> +				 i, DCP_HFI_RESP_POOL_SIZE, ret);
> +			break;
> +		}
> +	}
> +	return ret;
> +}

[Severity: Medium]
Does dcp_hfi_prepost_resp_bufs() fail probe and resume whenever resp_vq
has fewer than 64 descriptors?

Under virtio-mmio, the device can advertise a ring smaller than
DCP_HFI_RESP_POOL_SIZE (64), or vring_create_virtqueue() can reduce it.
When the ring fills, this loop breaks with ret =3D=3D -ENOSPC and propagates
it, causing both dcp_hfi_init() and dcp_hfi_restore_queues() to abort.
Bounding the loop with min_t(unsigned int, DCP_HFI_RESP_POOL_SIZE,
virtqueue_get_vring_size(hfi->resp_vq)) would avoid failing on valid
smaller rings.

[ ... ]

> +	list_for_each_entry_safe(buf, tmp, &hfi->resp_repost_list, node) {
> +		dcp_hfi_buf_init_sg(buf, DCP_HFI_BUF_SIZE);
> +		if (virtqueue_add_inbuf_premapped(hfi->resp_vq, &buf->sg, 1,
> +						  buf, NULL, GFP_ATOMIC)) {
> +			retry =3D true;
> +			break;
> +		}
> +		list_del_init(&buf->node);
> +	}
> +	if (virtqueue_kick_prepare(hfi->resp_vq))
> +		virtqueue_notify(hfi->resp_vq);
> +	spin_unlock_irqrestore(&hfi->resp_drain_lock, flags);
> +	if (retry && !atomic_read(&hfi->shutdown_in_progress))
> +		schedule_delayed_work(&hfi->resp_repost_work, msecs_to_jiffies(20));

[Severity: Medium]
Will dcp_hfi_resp_repost_work() reschedule forever at 50 Hz if resp_vq
becomes broken?

virtqueue_add_inbuf_premapped() returns -EIO permanently once
vq->broken is set, yet both dcp_hfi_resp_work() and
dcp_hfi_resp_repost_work() treat -EIO like transient -ENOSPC and keep
rescheduling every 20 ms until shutdown.  In addition, when the first
repost fails and zero buffers are added, calling virtqueue_kick_prepare()
and virtqueue_notify() unconditionally still rings the MMIO doorbell
when VIRTIO_RING_F_EVENT_IDX is not negotiated.

[ ... ]

> +int dcp_hfi_restore_queues(struct dcp_hfi *hfi, struct virtqueue *cmd_vq,
> +			   struct virtqueue *resp_vq)
> +{
> +	struct dcp_hfi_buf *buf;
> +	int i, ret;
> +
> +	hfi->cmd_vq =3D cmd_vq;
> +	hfi->resp_vq =3D resp_vq;
> +
> +	INIT_LIST_HEAD(&hfi->resp_repost_list);
> +	for (i =3D 0; i < DCP_HFI_RESP_POOL_SIZE; i++) {
> +		buf =3D &hfi->resp_pool[i];
> +		INIT_LIST_HEAD(&buf->node);
> +	}
> +
> +	ret =3D dcp_hfi_prepost_resp_bufs(hfi);
> +	if (ret)
> +		return ret;
> +
> +	atomic_set(&hfi->shutdown_in_progress, 0);
> +
> +	return 0;
> +}

[Severity: Medium]
Can concurrent TX or RX paths observe shutdown_in_progress =3D=3D 0 with a
stale or NULL virtqueue pointer during resume?

dcp_hfi_restore_queues() updates cmd_vq, resp_vq, and resp_repost_list
without cmd_lock or resp_drain_lock, then clears shutdown_in_progress
with a relaxed atomic_set().  On weakly-ordered ARM64, a concurrent
dcp_hfi_send_cmd_async() or dcp_hfi_resp_work() (which also loads
hfi->resp_vq before checking shutdown_in_progress or taking
resp_drain_lock) can race with restore:

CPU0                              CPU1
dcp_hfi_restore_queues()          dcp_hfi_send_cmd_async()
  hfi->cmd_vq =3D cmd_vq              lock(&hfi->cmd_lock)
  ...                               shutdown_in_progress =3D=3D 0
  atomic_set(..., 0)                virtqueue_add_outbuf(hfi->cmd_vq)
                                      <-- sees stale NULL cmd_vq

Updating cmd_vq under cmd_lock, updating resp_vq and resp_repost_list
under resp_drain_lock, clearing shutdown_in_progress under those locks,
and loading hfi->resp_vq inside resp_drain_lock in dcp_hfi_resp_work()
would order these updates safely.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-jshekhar-d=
cp-v4-v5-0-a036104d5bbf@oss.qualcomm.com?part=3D8
