Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 109EC606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 06:20:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LFdrunTS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 75ED310F2EC;
	Thu, 24 Dec 2026 06:20:31 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DB83310F2EC
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 06:20:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B9FEF407E8;
 Thu, 24 Dec 2026 06:20:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 291621F000D9;
 Thu, 24 Dec 2026 06:20:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798093224;
 bh=1h3pFgKK2yZMoMqbC8KJiJ8T+gQD3J/jllgYi483Zhs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=LFdrunTSrxgVCWCwAWLYixVNTNTWkgYcehJrJc8TgfnwbS68zJ5i5SyHjwX1zWFlZ
 3GjOGsx3Ci2nDHjmmf/WAH1B2eldt774rmuI3FvdK8iaL4tkptetvsY2FNMCNdqems
 Mln9Q9Jm0oRQEI0S/3Z187tBJkghQM38P0WfA8hOqU3hLW97XfAbbS3mnIludthVL2
 5slwj/+IV2O6Ba4/lQ5i5qSYTOhZJrnZltcBsVhslk3RocsTtDMjh13SGZnZewfaE2
 h0miE9nmBdTWUK2s//Jf69353qRX/Jy4yk1iNhHYlGdh+erDVy4kIVHfXp9lK1rHex
 A0hAhF1dCNMkA==
Message-ID: <sashiko-outbox-286928@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 08/25] drm/msm/dcp: Add HFI VirtIO transport
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-8-cc623f1deaa0@oss.qualcomm.com>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
 <20261224-jshekhar-dcp-v4-v4-8-cc623f1deaa0@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 06:20:23 +0000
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

Thank you for your contribution! Sashiko AI review found 14 potential
issues to consider:
- [High] drm/msm/dcp: stack use-after-free on HFI sync timeout or submit
  failure
- [Medium] drm/msm/dcp: double-fetch TOCTOU on coherent DMA response
  buffers
- [Medium] drm/msm/dcp: dcp_hfi_prepost_resp_bufs() fails init on rings
  under 64 entries
- [Medium] drm/msm/dcp: unbounded 20ms repost retry loop on broken
  resp_vq
- [Medium] drm/msm/dcp: dcp_hfi_resp_work() ignores shutdown_in_progress
  in drain loop
- [Medium] drm/msm/dcp: broken virtqueue interrupt suppression in HFI
  drain loops
- [Medium] drm/msm/dcp: unordered vq and shutdown updates in
  dcp_hfi_restore_queues()
- [Medium] drm/msm/dcp: O(N^2) packet unpacking over DMA memory in
  dcp_hfi_resp_work()
- [Medium] drm/msm/dcp: open-coded 30-40ms polling loop in
  _dcp_hfi_buf_alloc()
- [Medium] drm/msm/dcp: TX descriptors only reclaimed in
  dcp_hfi_cmd_callback()
- [Low] drm/msm/dcp: transport shutdown misreported as -ENOMEM in HFI
  send paths
- [Low] drm/msm/dcp: triplicated packet packing and unused vq arg in HFI
  send
- [Low] drm/msm/dcp: redundant xa_init() re-initializes live
  pending_xa.xa_lock
- [Low] drm/msm/dcp: unratelimited hex dump and errors in
  dcp_hfi_resp_work()
--

commit f8af7e43bcc6856fe6ebaec84adc5ddbf4f154ff
Author: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

drm/msm/dcp: Add HFI VirtIO transport

This commit adds the core DCP HFI transport over VirtIO, managing coherent
DMA command and response buffer pools, virtqueue callbacks, synchronous and
asynchronous packet submission, and queue teardown and restoration.

> diff --git a/drivers/gpu/drm/msm/dcp/dcp_hfi_core.c b/drivers/gpu/drm/msm=
/dcp/dcp_hfi_core.c
> new file mode 100644
> index 0000000000000..22a9e9e613d23
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/dcp/dcp_hfi_core.c
> @@ -0,0 +1,886 @@
[ ... ]
> +	if (atomic_read(&hfi->shutdown_in_progress)) {
> +		dev_dbg(hfi->dev,
> +			"HFI shutdown in progress =E2=80=94 refusing %s buffer allocation\n",
> +			pool_name);
> +		return NULL;
> +	}

[Severity: Low]
Does returning NULL here cause callers to misreport transport shutdown as
-ENOMEM?  dcp_hfi_send_sync_on_vq(), dcp_hfi_send_no_wait_flags(), and
dcp_hfi_send_no_wait_atomic_flags() all treat a NULL buffer as TX pool
exhaustion, returning -ENOMEM and logging spurious pool-exhausted errors
instead of -ENODEV.  Returning ERR_PTR(-ENODEV) vs ERR_PTR(-ENOMEM) (or
checking shutdown_in_progress directly in the send paths) would distinguish
teardown from pool exhaustion.

[ ... ]

> +		if (retry < DCP_HFI_BUF_ALLOC_RETRIES)
> +			usleep_range(DCP_HFI_BUF_ALLOC_SLEEP_US_MIN,
> +				     DCP_HFI_BUF_ALLOC_SLEEP_US_MAX);
> +	}

[Severity: Medium]
Does this open-coded polling loop stall display threads for 30-40 ms per
retry even when TX buffers are freed right away?  Neither
dcp_hfi_cmd_callback(), dcp_hfi_buf_free(), nor dcp_hfi_stop() wakes a
waiter, and _dcp_hfi_buf_alloc() does not reclaim completed descriptors from
hfi->cmd_vq before sleeping.  A brief burst that empties the 64-entry TX
pool can drop several display frames and delay shutdown detection by up to
40 ms; reclaiming completed TX buffers and using wait_event_timeout() woken
on buffer return and shutdown would avoid the stall.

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
Can TX submission fail with -ENOMEM or -ENOSPC even when completed TX
descriptors are already waiting in hfi->cmd_vq?  At runtime,
virtqueue_get_buf() on cmd_vq is only called in dcp_hfi_cmd_callback(), not
in dcp_hfi_buf_alloc_atomic() or dcp_hfi_send_cmd_async().  In IRQ-disabled
callers such as DRM vblank enable/disable (which cannot run the TX callback
on the local CPU), or when cmd_vq has fewer than 64 entries, commands are
dropped even after firmware has consumed prior descriptors.  Reclaiming
completed buffers from hfi->cmd_vq under hfi->cmd_lock when cmd_free_list is
empty or before submission would prevent these spurious failures.

[ ... ]

> +	xa_destroy(&hfi->pending_xa);
> +	xa_init(&hfi->pending_xa);
> +	spin_unlock_irqrestore(&hfi->pending_lock, flags);
> +}

[Severity: Low]
Is xa_init(&hfi->pending_xa) redundant here?  xa_destroy() already resets
xa_head to NULL, clears marks, and frees internal nodes, leaving the XArray
empty and reusable.  Calling xa_init() again re-initializes the live
pending_xa.xa_lock spinlock in place via spin_lock_init() on every
dcp_hfi_stop(), assigning a second lockdep class key across suspend/resume.

[ ... ]

> +	spin_lock_irqsave(&hfi->cmd_lock, flags);
> +	virtqueue_disable_cb(vq);
> +	do {
> +		while ((buf =3D virtqueue_get_buf(vq, &len)) !=3D NULL)
> +			_dcp_hfi_buf_free_locked(buf, &hfi->cmd_free_list);
> +	} while (!virtqueue_enable_cb(vq));
> +	spin_unlock_irqrestore(&hfi->cmd_lock, flags);
> +}

[Severity: Medium]
Does calling virtqueue_disable_cb(vq) outside the loop leave virtqueue
interrupts enabled on retry passes?  virtqueue_enable_cb() re-enables
interrupts via virtqueue_enable_cb_prepare() before polling, so when it
returns false the next iteration drains with interrupts enabled.

The same pattern appears in dcp_hfi_resp_work(), where retry passes span the
unlocked packet-processing section with local IRQs enabled, and
dcp_hfi_resp_callback() also schedules resp_work without disabling RX
callbacks first, allowing bursty responses to fire redundant IRQs and
schedule_work() calls while resp_work is queued.  Moving
virtqueue_disable_cb(vq) inside the loops (and suppressing callbacks in
dcp_hfi_resp_callback()) would restore VirtIO interrupt suppression.

[ ... ]

> +			hdl.cmd_buffer =3D buf->data;
> +			hdl.size =3D (u32)len;
> +			rc =3D hfi_unpacker_get_header_info(&hdl, &hdr_info);

[Severity: Medium]
Can unpacking directly from coherent DMA memory buf->data suffer from a
double-fetch TOCTOU?  hfi->resp_pool[i].data is allocated via
dma_alloc_coherent(), and hfi_unpacker_get_packet_info() re-reads
hdr->cmd_buff_info and packet->payload_info across hfi_sanitize_cmd_buff(),
hfi_packet_at(), and the payload_size calculation:

drivers/gpu/drm/msm/dcp/hfi/hfi_unpacker.c:hfi_unpacker_get_packet_info() {
    ...
	if (GET_HEADER_SIZE(hdr->cmd_buff_info) > cmd_buf_hdl->size ||
	    packet_num > hdr->num_packets || hfi_sanitize_cmd_buff(hdr))
		return -EINVAL;

	packet =3D hfi_packet_at(hdr, packet_num);
	packet_size =3D GET_PACKET_SIZE(packet->payload_info);
    ...
	packet_info->payload_size =3D packet_size - sizeof(*packet);
    ...
}

If the device mutates the buffer while it is being unpacked, hfi_packet_at()
can walk past the 4096-byte buffer or payload_size can underflow, causing
out-of-bounds reads during unpacking or in dcp_hfi_complete_pending().
Copying the len response bytes into a private kernel buffer once before
unpacking would prevent concurrent DMA modification.

> +			if (rc) {
> +				dev_warn_ratelimited(hfi->dev,
> +						     "HFI resp: invalid header (rc=3D%d) len=3D%u\n",
> +					     rc, len);
> +				print_hex_dump(KERN_WARNING, "HFI resp raw: ",
> +					       DUMP_PREFIX_OFFSET, 16, 4,
> +					       buf->data, min_t(u32, len, 64), false);
> +				goto repost;
> +			}

[Severity: Low]
Can this unratelimited print_hex_dump() flood the kernel log when receiving
repeated malformed headers, defeating the dev_warn_ratelimited() just above
it?  Similarly, the HFI_RX_FLAGS_SYSTEM_ERROR and HFI_RX_FLAGS_DEVICE_ERROR
branches inside the packet loop below call unratelimited dev_err(), which
can emit up to 127 error lines per 4 KB response buffer.

> +			for (pkt_num =3D 1; pkt_num <=3D hdr_info.num_packets; pkt_num++) {
> +				memset(&pkt_info, 0, sizeof(pkt_info));
> +				rc =3D hfi_unpacker_get_packet_info(&hdl, pkt_num,
> +								  &pkt_info);

[Severity: Medium]
Does calling hfi_unpacker_get_packet_info() in this loop make multi-packet
response unpacking O(N^2) over uncached DMA memory?  Every call runs
hfi_sanitize_cmd_buff() across all N packets and then walks from packet 1 to
pkt_num in hfi_packet_at().  A 4096-byte response holds up to 127 packets,
causing up to 24,130 packet-header reads from dma_alloc_coherent() memory
for a single response; validating once and iterating sequentially would
reduce this to O(N).

[ ... ]

> +repost:
> +			spin_lock_irqsave(&hfi->resp_drain_lock, drain_flags);
> +			dcp_hfi_buf_init_sg(buf, DCP_HFI_BUF_SIZE);
> +			if (virtqueue_add_inbuf_premapped(vq, &buf->sg, 1, buf,
> +							  NULL, GFP_ATOMIC)) {
> +				list_add_tail(&buf->node, &hfi->resp_repost_list);
> +				schedule_delayed_work(&hfi->resp_repost_work,
> +						      msecs_to_jiffies(20));
> +			}
> +		}
> +
> +		if (virtqueue_kick_prepare(vq))
> +			virtqueue_notify(vq);
> +		if (virtqueue_enable_cb(vq))
> +			break;
> +	}

[Severity: Medium]
Can dcp_hfi_resp_work() keep reposting buffers, notifying firmware, and
re-enabling callbacks after dcp_hfi_stop() sets shutdown_in_progress?
shutdown_in_progress is only checked once at function entry, so while
dcp_hfi_stop() waits in cancel_work_sync(&hfi->resp_work) before the VirtIO
device is reset, ongoing async events can keep the drain loop running and
stall suspend or driver removal.

Also, dcp_hfi_cmd_callback() checks shutdown_in_progress before acquiring
hfi->cmd_lock rather than re-checking under the lock, and
dcp_hfi_quiesce_queues() holds resp_drain_lock instead of cmd_lock around
virtqueue_disable_cb(hfi->cmd_vq).  Rechecking shutdown_in_progress under
resp_drain_lock in the drain loop (and under cmd_lock in
dcp_hfi_cmd_callback()) would let teardown stop cleanly.

[ ... ]

> +static int dcp_hfi_send_sync_on_vq(struct dcp_hfi *hfi,
> +				   struct virtqueue *vq __maybe_unused,
> +				   u32 cmd,
> +				   enum hfi_cmd_buff_type cmd_type,
> +				   u32 object_id,
> +				   enum hfi_packet_payload_type payload_type,
> +				   void *payload,
> +				   u32 payload_size,
> +				   u32 tx_flags,
> +				   void *resp_data,
> +				   size_t resp_len,
> +				   unsigned int timeout_ms)

[Severity: Low]
Can dcp_hfi_send_sync_on_vq() be folded into dcp_hfi_send_sync() and the
packet-packing boilerplate extracted into a helper?  The vq parameter is
unused and always passed NULL by dcp_hfi_send_sync(), and the single-packet
HFI header and packet setup is duplicated three times across
dcp_hfi_send_sync_on_vq(), dcp_hfi_send_no_wait_flags(), and
dcp_hfi_send_no_wait_atomic_flags().

[ ... ]

> +	if (!wait_for_completion_timeout(&comp.done, msecs_to_jiffies(timeout_m=
s))) {
> +		dev_err(hfi->dev,
> +			"HFI cmd=3D0x%x buf_type=3D%s object_id=3D%u timed out after %ums (pk=
t_id=3D%u)\n",
> +			cmd, dcp_hfi_cmd_buff_type_name(cmd_type), object_id,
> +			timeout_ms, packet_id);
> +		spin_lock_irqsave(&hfi->resp_drain_lock, flags);
> +		dcp_hfi_pending_find(hfi, packet_id);
> +		spin_unlock_irqrestore(&hfi->resp_drain_lock, flags);
> +		return -ETIMEDOUT;
> +	}

[Severity: High]
Can this timeout path trigger a stack use-after-free on comp?

dcp_hfi_resp_work() drops resp_drain_lock before unpacking packets, and
dcp_hfi_complete_pending() erases comp from pending_xa and drops
pending_lock before copying payload bytes and calling complete(&comp->done).
Because the timeout path ignores a NULL return from dcp_hfi_pending_find(),
it can unwind the stack frame owning comp while the worker is still writing
to it:

CPU0 (sender)                     CPU1 (dcp_hfi_resp_work)
wait_for_completion_timeout()
  -> times out (0)
                                  dcp_hfi_complete_pending()
                                    dcp_hfi_pending_find() -> comp
                                    /* pending_lock dropped */
spin_lock(&hfi->resp_drain_lock)
dcp_hfi_pending_find() -> NULL
spin_unlock(&hfi->resp_drain_lock)
return -ETIMEDOUT
/* comp stack frame unwound */
                                  memcpy(comp->resp_data, ...)
                                  comp->status =3D status;  <-- use-after-f=
ree
                                  complete(&comp->done);  <-- use-after-free

The same race exists in dcp_hfi_send_cmd_async() when
virtqueue_add_outbuf_premapped() fails after publishing comp in pending_xa
and ignores a NULL return from dcp_hfi_pending_find().  Checking the return
value of dcp_hfi_pending_find() and waiting with
wait_for_completion(&comp.done) when it returns NULL (or holding
pending_lock across the payload copy, status write, and complete() call)
would prevent the stack corruption.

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
Does this fail dcp_hfi_init() and dcp_hfi_restore_queues() with -ENOSPC
whenever the VirtIO device advertises a resp_vq ring smaller than 64
entries?  The loop always posts DCP_HFI_RESP_POOL_SIZE (64) buffers without
clamping to virtqueue_get_vring_size(hfi->resp_vq), and returns the -ENOSPC
from virtqueue_add_inbuf_premapped() directly even though it logs a warning
as if partial fill were acceptable.  Clamping the count to
min_t(unsigned int, DCP_HFI_RESP_POOL_SIZE,
virtqueue_get_vring_size(hfi->resp_vq)) would allow probe and resume on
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
> +}

[Severity: Medium]
Can this reschedule resp_repost_work every 20 ms indefinitely if resp_vq
becomes broken?  Both dcp_hfi_resp_work() and dcp_hfi_resp_repost_work()
treat a permanent -EIO from a broken virtqueue the same as a transient
ring-full failure, causing a continuous 50 Hz wakeup loop until suspend or
removal.  Checking for -EIO or virtqueue_is_broken(hfi->resp_vq) would stop
retrying on a broken queue.

[ ... ]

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
Can concurrent TX or RX paths see shutdown_in_progress =3D=3D 0 alongside a
stale NULL or old virtqueue pointer on ARM64?

dcp_hfi_restore_queues() writes hfi->cmd_vq, hfi->resp_vq, and
hfi->resp_repost_list without holding cmd_lock or resp_drain_lock, and then
clears shutdown_in_progress with a relaxed atomic_set():

CPU0 (dcp_hfi_restore_queues)     CPU1 (dcp_hfi_send_cmd_async)
hfi->cmd_vq =3D cmd_vq;             spin_lock(&hfi->cmd_lock)
atomic_set(&shutdown_in_progress, 0)
                                  atomic_read(&shutdown_in_progress) -> 0
                                  virtqueue_add_outbuf(hfi->cmd_vq, ...)
                                    <-- may see stale NULL cmd_vq

In addition, dcp_hfi_resp_work() loads vq =3D hfi->resp_vq before checking
shutdown_in_progress and before acquiring resp_drain_lock, so it can also
observe a stale resp_vq after restore.  Updating the queue pointers and
clearing shutdown_in_progress under cmd_lock and resp_drain_lock (and
loading hfi->resp_vq under resp_drain_lock after the shutdown check in
dcp_hfi_resp_work()) would close both races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-jshekhar-d=
cp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com?part=3D8
