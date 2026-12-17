Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E6C3606A32D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 19:45:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KEMImAGV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A1F4110E1D8;
	Thu, 17 Dec 2026 19:45:27 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5588710E1D8
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 19:45:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 224E04533D;
 Thu, 17 Dec 2026 19:45:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C03A71F000D9;
 Thu, 17 Dec 2026 19:45:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797536721;
 bh=LrrapcMB/Rh7ltHFJGJBcTxRdSfpHObDEiUhV7KHshc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=KEMImAGVfTr6nAuYyVU25Kag7S/2/L7qkfBFt0kU5dvcawdW5p8hFmlvZoxtsoWQW
 ooVnHCzLNd1vE2oYHfySqsKHI9vLucsujjkJHqUNRYw9EC7jXvW2xHZre3JEWX4jJb
 Xxla/3SJxfFHYduC7Er+a5RFkp5eI/+drTm73eROQaRQlIeRKgUVyu+RGD7LoCcKSz
 w7C4O/L0KxZnilY95S4fdOTr9b9XcA558hMutYB86XnVspHYIVuqqcPoVQCQser8OT
 E7ZC8ZjZSBzi24mZ7sFvpR8JH29zYexOViRXJF/a/o98Qr7uLgLH/2/pBZx4GTGAJw
 6IdX5DhOJvQqQ==
Message-ID: <sashiko-outbox-276070@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 23/36] media: qcom: av1e: Return the encoded frames
To: "Dipayaan Roy" <dipayaan.roy@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261217184700.2460913-24-dipayaan.roy@oss.qualcomm.com>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
 <20261217184700.2460913-24-dipayaan.roy@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 19:45:20 +0000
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
- [High] media: qcom: av1e: UAF in av1e_frame_done() on missing IRQ sync
  at stop
- [High] media: qcom: av1e: deadlock from DMABUF fence wait in shared
  IRQ thread
- [Medium] media: qcom: av1e: av1e_fixup_bitstream() emits keyframes
  without seq header
- [Medium] media: qcom: av1e: 32-bit overflow in av1e_fixup_bitstream()
  total check
- [Medium] media: qcom: av1e: DMA direction mismatch on CAPTURE DMABUF
  CPU sync
- [Medium] media: qcom: av1e: heavy bitstream fixup stalls shared core
  IRQ thread
- [Low] media: qcom: av1e: av1e_device_run() does not reserve
  AV1E_BITS_HEADROOM
- [Low] media: qcom: av1e: unconditional workqueue wakeup in
  av1e_frame_done()
--

commit 0e891e626c92a607991b093ff43abc35101676e4
Author: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>

media: qcom: av1e: Return the encoded frames

This commit wires up the encode frame completion callback to look up and
return OUTPUT and CAPTURE buffers, prepend temporal delimiter and sequence
header OBUs to CAPTURE bitstreams, and reschedule jobs via a work item.

> diff --git a/drivers/media/platform/qcom/av1e/av1e_vidc.c b/drivers/media=
/platform/qcom/av1e/av1e_vidc.c
> index 8e84066d013c6..c4041f2368f8f 100644
> --- a/drivers/media/platform/qcom/av1e/av1e_vidc.c
> +++ b/drivers/media/platform/qcom/av1e/av1e_vidc.c

[ ... ]

> +static u8 *av1e_cap_begin_cpu(struct av1e_inst *inst, struct vb2_buffer =
*vb,
> +			      enum dma_data_direction dir)
> +{
> +	struct dma_buf *dbuf =3D NULL;
> +	u8 *vaddr;
> +	int ret;
> +
> +	if (vb->memory =3D=3D VB2_MEMORY_DMABUF)
> +		dbuf =3D vb->planes[0].dbuf;
> +
> +	if (dbuf) {
> +		ret =3D dma_buf_begin_cpu_access(dbuf, dir);

[Severity: High]
Can calling dma_buf_begin_cpu_access() synchronously inside the shared IRQ
thread deadlock the encoder core?

av1e_frame_done() runs inside av1e_hfi_isr_handler(), which services fence
completions and MsgQ replies for every session on the device.
dma_buf_begin_cpu_access() waits on dma_resv fences with
MAX_SCHEDULE_TIMEOUT, and an IRQ kthread cannot be interrupted by userspace
signals:

IRQ thread (av1e_hfi_isr_handler)     Task (av1e_close / unbind)
av1e_frame_done()
  av1e_cap_begin_cpu()
    dma_buf_begin_cpu_access()
      dma_resv_wait_timeout(...)
      [blocks on unsignaled fence]
                                      av1e_session_destroy()
                                        synchronize_irq(core->irq)  <-- han=
gs

If an imported CAPTURE DMABUF carries an unsignaled fence, all sessions on
the core stall, any cross-session fence dependency deadlocks permanently,
and av1e_close() or driver unbind hangs uninterruptibly waiting on the IRQ
thread.  Offloading bitstream fixup and DMABUF CPU access to a per-instance
work item avoids blocking the shared IRQ thread.

[ ... ]

> +static u32 av1e_fixup_bitstream(struct av1e_inst *inst, u8 *base, u32 ca=
p, u32 offset,
> +				u32 len, bool key)
> +{
> +	struct av1e_seq_hdr *seq =3D &inst->sess.seq_hdr;
> +	u32 td_len =3D 0, seq_len =3D 0, seq_skip =3D 0, hdr_len, payload, tota=
l;
> +	const u8 *seq_data =3D seq->buff.kva;
> +	u8 *data =3D base + offset;
> +	bool has_seq =3D false;

[ ... ]

> +	if (key && !has_seq && seq_data) {
> +		seq_len =3D READ_ONCE(seq->len);
> +		if (seq_len && av1e_obu_type(seq_data) =3D=3D AV1_OBU_TEMPORAL_DELIMIT=
ER)
> +			seq_skip =3D av1e_obu_len(seq_data, seq_len);
> +		seq_len =3D seq_len > seq_skip ? seq_len - seq_skip : 0;
> +	}

[Severity: Medium]
Can this emit a keyframe without a sequence header OBU if
HFI_CMD_SESSION_GET_SEQ_HEADER failed or has not populated seq->len yet?

av1e_session_start() only waits for HFI_CMD_OPEN, and
av1e_session_process_msg_pkt() logs and breaks on a short or failed
HFI_CMD_SESSION_GET_SEQ_HEADER reply without failing the session, leaving
sess->seq_hdr.len at 0.  When key && !has_seq evaluates with seq_len =3D=3D=
 0
or NULL seq_data, av1e_fixup_bitstream() still returns a non-zero total, so
av1e_frame_done() completes the buffer with V4L2_BUF_FLAG_KEYFRAME and
VB2_BUF_STATE_DONE, delivering an undecodable AV1 bitstream.

> +	payload =3D len - td_len;
> +	hdr_len =3D td_len ?: sizeof(av1e_td_obu);
> +	total =3D hdr_len + seq_len + payload;
> +	if (total > cap) {
> +		dev_warn_ratelimited(inst->core->dev,
> +				     "session %u: no room for OBU headers (%u > %u)\n",
> +				     inst->sess.id, total, cap);
> +		return 0;
> +	}

[Severity: Low]
Can the firmware consume the AV1E_BITS_HEADROOM reserved for these OBU
headers?

av1e_calc_fmt() adds AV1E_BITS_HEADROOM on top of bits_size, but
av1e_device_run() passes the full vb2_plane_size(&dst_vb->vb2_buf, 0) as
frame.output_len.  If the firmware writes within seq_len +
sizeof(av1e_td_obu) bytes of cap, total > cap triggers here and drops the
frame with VB2_BUF_STATE_ERROR.  Reserving AV1E_BITS_HEADROOM from
frame.output_len in av1e_device_run() would prevent that.

> +	/* The FW TD lands below its payload, so it moves first */
> +	if (td_len)
> +		memmove(base, data, td_len);
> +	memmove(base + total - payload, data + td_len, payload);

[Severity: Medium]
Can hdr_len + seq_len + payload overflow 32-bit total and cause an
out-of-bounds write in memmove()?

Neither av1e_queue_setup() nor av1e_buf_prepare() caps the CAPTURE plane
size, so cap can approach U32_MAX via VIDIOC_CREATE_BUFS or
VB2_MEMORY_DMABUF.  Unlike av1e_frame_done(), which checks
(u64)done->start_offset + len > cap in 64-bit arithmetic, total is u32: if
non-conforming firmware returns len near cap so total wraps below cap, the
capacity check passes and (base + total) - payload underflows below base.
Computing total as u64 and writing to base + hdr_len + seq_len avoids the
overflow.

[ ... ]

> +static u32 av1e_finish_bitstream(struct av1e_inst *inst, struct vb2_v4l2=
_buffer *vbuf, u32 cap,
> +				 u32 offset, u32 len, bool key)
> +{
> +	struct vb2_buffer *vb =3D &vbuf->vb2_buf;
> +	u8 *vaddr;
> +
> +	vaddr =3D av1e_cap_begin_cpu(inst, vb, DMA_BIDIRECTIONAL);
> +	if (!vaddr)
> +		return 0;
> +
> +	len =3D av1e_fixup_bitstream(inst, vaddr, cap, offset, len, key);
> +	av1e_cap_end_cpu(vb, DMA_BIDIRECTIONAL);

[Severity: Medium]
Does syncing CAPTURE DMABUFs with DMA_BIDIRECTIONAL mismatch the direction
they were mapped with?

av1e_queue_init() leaves dst_vq->bidirectional unset, so VB2 sets
dma_dir =3D DMA_FROM_DEVICE and vb2_dc_map_dmabuf() maps imported DMABUFs
with DMA_FROM_DEVICE.  Heap exporters such as system_heap forward
DMA_BIDIRECTIONAL directly to dma_sync_sgtable_for_cpu() and
dma_sync_sgtable_for_device(), tripping CONFIG_DMA_API_DEBUG check_sync()
on every non-empty DMABUF frame and risking bounce-buffer sync mishandling.
Setting dst_vq->bidirectional =3D 1 in av1e_queue_init() aligns the mapping
and sync directions.

[ ... ]

> +static void av1e_frame_done(struct av1e_session *sess,
> +			    const struct av1e_hfi_cmd_encode_frame_done *done, bool error)
> +{

[ ... ]

> +	spin_lock_irqsave(&inst->buf_lock, flags);
> +	if (done->output_buffer) {
> +		dst =3D av1e_find_buf(&inst->dst_inflight, done->output_buffer, 0, fal=
se);
> +		if (dst) {
> +			list_del_init(&dst->list);
> +			inst->num_dst_inflight--;
> +		}
> +	}
> +
> +	if (released !=3D AV1E_INPUT_NOT_RELEASED) {
> +		src =3D av1e_find_src(inst, released);
> +		if (!src) {
> +			miss =3D true;
> +			src =3D av1e_find_buf(&inst->src_inflight, 0, done->tag, true);
> +		}
> +		if (src) {
> +			list_del_init(&src->list);
> +			inst->num_src_inflight--;
> +		}
> +	}
> +	spin_unlock_irqrestore(&inst->buf_lock, flags);

[Severity: High]
Can av1e_frame_done() use-after-free dst, vb->planes[0].dbuf, and
sess->seq_hdr.buff.kva when streaming stops concurrently?

av1e_frame_done() unlinks src and dst from the inflight lists and drops
inst->buf_lock before running av1e_finish_bitstream() and
vb2_buffer_done().  Neither av1e_session_stop() nor av1e_stop_streaming()
synchronizes with core->irq, and av1e_close() also runs
v4l2_m2m_streamoff() before av1e_session_destroy() calls
synchronize_irq():

CPU0 (IRQ thread)                     CPU1 (STREAMOFF / REQBUFS(0))
av1e_frame_done()
  spin_lock_irqsave(&inst->buf_lock)
  list_del_init(&dst->list)
  spin_unlock_irqrestore(...)
  av1e_finish_bitstream()
    dma_buf_begin_cpu_access()
    [sleeps]
                                      av1e_stop_streaming()
                                        av1e_session_stop()
                                          av1e_session_free_buffers()
                                            dma_free_attrs(seq->buff.kva)
                                        av1e_return_buffers() [misses dst]
                                        __vb2_queue_cancel()
                                      VIDIOC_REQBUFS(0) [frees av1e_buf]
    av1e_fixup_bitstream()
      memcpy(..., seq_data, ...)  <-- use-after-free
    av1e_cap_end_cpu()
      dma_buf_end_cpu_access(dbuf)  <-- NULL deref / use-after-free
  vb2_buffer_done(&dst->...)  <-- use-after-free

Because av1e_return_buffers() misses the already-unlinked buffers,
__vb2_queue_cancel() hits WARN_ON(owned_by_drv_count) and releases the
queue, allowing REQBUFS(0) or close() to tear down the buffers and DMABUF
while av1e_frame_done() is still using them.  Synchronizing with the IRQ
handler before freeing session buffers and returning from
av1e_stop_streaming() would close this race.

[ ... ]

> +		vbuf->vb2_buf.planes[0].data_offset =3D 0;
> +		if (len) {
> +			len =3D av1e_finish_bitstream(inst, vbuf, cap, done->start_offset, le=
n, key);
> +			if (!len)
> +				state =3D VB2_BUF_STATE_ERROR;
> +		}

[Severity: Medium]
Does running av1e_finish_bitstream() inline in av1e_frame_done() stall the
shared IRQ thread across all sessions?

av1e_hfi_isr_handler() is a single core-wide IRQ thread serving all
sessions and the 8-slot CmdQ fence pool.  For VB2_MEMORY_MMAP on
non-coherent hardware, dst_vq allocates uncached memory, so
av1e_fixup_bitstream() copies the whole bitstream payload over uncached
memory on every keyframe or non-zero offset; for VB2_MEMORY_DMABUF,
av1e_cap_begin_cpu() and av1e_cap_end_cpu() perform two full-buffer cache
sweeps plus dma_buf_vmap_unlocked() inline.  While the IRQ thread is
occupied, fence wakeups and MsgQ draining for every other session block.

[ ... ]

> +	av1e_queue_work(inst);
> +}

[Severity: Low]
Does av1e_frame_done() need to schedule inst->work unconditionally on every
frame completion?

v4l2_m2m_qbuf() and v4l2_m2m_job_finish() already keep scheduling ready
buffer pairs until a queue is empty or av1e_job_ready() hits
AV1E_MAX_INFLIGHT.  Calling av1e_queue_work() unconditionally re-acquires
inst->buf_lock and wakes a kworker to run v4l2_m2m_try_schedule() (taking
the core-wide m2m_dev->job_spinlock twice) even when the pipeline was not
at AV1E_MAX_INFLIGHT, no buffers are ready, or the session is stopped or
errored.  Scheduling only when inst->started && !inst->error and a full
inflight slot was just freed would avoid these extra wakeups.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217184700.2460=
913-1-dipayaan.roy@oss.qualcomm.com?part=3D23
