Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9706606A327
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 10:01:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QTdgEA24
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4570C10E0FE;
	Sun, 13 Dec 2026 10:01:11 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 12FF610E0FE
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 10:01:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C498C43670;
 Sun, 13 Dec 2026 10:01:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5759A1F00936;
 Sun, 13 Dec 2026 10:01:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797156064;
 bh=9JMUGq1LedHuS3/jmiUIGXv6P9H9VZ/ujS2ZFOnL9Io=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=QTdgEA24qq7RDO6vYc4D76OKxjyu7YgIrOkpeja4dq01mgnn5d0FTOZxPxjYvN4T5
 TG6NeH3uNk4gE2kA4ZcrOlIzDJ4JJJA2UzV8we+bbzWuWmZusReTeESXCpyDL1hc8Z
 GaW+N8EVHFb5jqn9ZryRWUi7zDbe1TpgyqtbaN83gJnx8IwRFGr0GSbRy8frlfnstV
 xhrLLMCbyph5NshzT+OPeMUdlvV3plPvgbKmhQJYNmeiXOwUzyvoEZ1LoD89HqsjzJ
 uigEPDpl7hKFVhMwf7JjEDSZ8GLAORWS4hZtYSVrrGC07sGNWARSCGuiyd/WAt5f9K
 VRUOmc6wIPrfw==
Message-ID: <sashiko-outbox-266598@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/7] media: mediatek: Add the MT6983 VCP video decoder
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261213-aries-vcp-v1-6-29d691be3039@yahoo.com>
References: <20261213-aries-vcp-v1-0-29d691be3039@yahoo.com>
 <20261213-aries-vcp-v1-6-29d691be3039@yahoo.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 10:01:03 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 18 potential
issues to consider:
- [High] media: mediatek: last_buffer_dequeued not cleared in
  mtk_vcp_video_stop()
- [High] media: mediatek: UAF of ctx and m2m structs via unsynced decode
  work
- [High] media: mediatek: TOCTOU unbounded OOB read in
  mtk_vcp_h264_bits()
- [High] media: mediatek: TOCTOU 1-byte OOB read in
  mtk_vcp_video_keyframe()
- [High] soc: mediatek: VDEC engine IRQ never re-enabled after first
  interrupt
- [Medium] media: mediatek: CROP can exceed CROP_BOUNDS in
  mtk_vcp_video_selection()
- [Medium] media: mediatek: spurious drain on V4L2_DEC_CMD_STOP while
  OUTPUT stopped
- [Medium] media: mediatek: unclamped ctx->available can exceed
  ctx->offered
- [Medium] media: mediatek: stale firmware_eos/draining across
  resolution change
- [Medium] media: mediatek: H.264 EOS NAL mishandled in
  mtk_vcp_video_parse()
- [Medium] media: mediatek: stale OUTPUT dma_buf pins after
  REQBUFS(count > 0)
- [Medium] media: mediatek: unlocked vb2_dc_get_dmabuf() races with
  VIDIOC_EXPBUF
- [Medium] media: mediatek: data race on ctx state fields in
  mtk_vcp_video_job_ready()
- [Medium] media: mediatek: full-buffer uncached H.264 scan in
  mtk_vcp_video_header()
- [Medium] media: mediatek: ctx->lock held across firmware IPC stalls
  QBUF and DQBUF
- [Medium] media: mediatek: suspend during OUTPUT-stopped seek wedges
  decoder context
- [Medium] media: mediatek: vb2_queue_error() on idle CAPTURE queue
  causes QBUF -EIO
- [Low] media: mediatek: unlocked CAPTURE queue reads race with
  CREATE_BUFS
--

commit 3de312e36a08bba840d4a6d73e9e7fcf34300e3f
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

media: mediatek: Add the MT6983 VCP video decoder

Add a stateful V4L2 memory-to-memory H.264 and VP9 video decoder driver
for the MediaTek MT6983 on top of the VCP firmware interface, outputting
V4L2_PIX_FMT_MT21S frames.

> diff --git a/drivers/media/platform/mediatek/mtk-vcp-vdec-h264.h b/driver=
s/media/platform/mediatek/mtk-vcp-vdec-h264.h
> new file mode 100644
> index 0000000000000..329e40c01b5c9
> --- /dev/null
> +++ b/drivers/media/platform/mediatek/mtk-vcp-vdec-h264.h

[ ... ]

> +static u32 mtk_vcp_h264_bits(struct mtk_vcp_h264_rbsp *rbsp, unsigned in=
t count)
> +{
> +	u32 value =3D 0;
> +
> +	while (count-- && !rbsp->invalid) {
> +		if (!rbsp->remaining) {
> +			if (rbsp->next !=3D rbsp->end && rbsp->zeros =3D=3D 2 && *rbsp->next =
=3D=3D 3) {
> +				rbsp->next++;
> +				rbsp->zeros =3D 0;
> +			}
> +			if (rbsp->next =3D=3D rbsp->end) {
> +				rbsp->invalid =3D true;
> +				break;
> +			}
> +			rbsp->byte =3D *rbsp->next++;

[Severity: High]
Can mtk_vcp_h264_bits() read unboundedly past the end of an output buffer
if rbsp->next starts past rbsp->end?

In mtk_vcp_video_header(), matching a start code sets nal =3D data + i + pr=
efix
and executes i +=3D prefix - 1, so the next loop iteration inspects data + =
i =3D=3D
nal rather than nal + 1.  Because output buffers are VB2_MMAP and remain
writable by userspace while parsed, a concurrent userspace write can turn
data[nal..nal+2] into a new start code:

kworker                           userspace
mtk_vcp_video_header()
  matches {0, 0, 1} at i
  nal =3D slice =3D data + i + 3
  reads *nal (slice NAL type 1)
                                  writes {0, 0, 1} at nal
  i +=3D 2; loop increments i
  matches {0, 0, 1} at i =3D=3D nal
  mtk_vcp_h264_slice_sps(
      h264, slice + 1, data + i)
    rbsp->next =3D slice + 1
    rbsp->end  =3D slice
    mtk_vcp_h264_bits()
      rbsp->next =3D=3D rbsp->end is false
      *rbsp->next++               <-- unbounded out-of-bounds read

Because the end-of-buffer checks use !=3D and =3D=3D instead of < and >=3D,=
 the loop
walks past the end of the DMA allocation into adjacent memory or an unmapped
guard page.  Advancing i past the NAL header byte in mtk_vcp_video_header()
and checking rbsp->next >=3D rbsp->end here would prevent this.

> diff --git a/drivers/media/platform/mediatek/mtk-vcp-vdec.c b/drivers/med=
ia/platform/mediatek/mtk-vcp-vdec.c
> new file mode 100644
> index 0000000000000..5bd5b33cac9da
> --- /dev/null
> +++ b/drivers/media/platform/mediatek/mtk-vcp-vdec.c

[ ... ]

> +static void mtk_vcp_video_fail(struct mtk_vcp_video_ctx *ctx, int ret)
> +{
> +	if (ctx->failed)
> +		return;
> +	ctx->failed =3D true;
> +	dev_err(ctx->dev->vcp, "VDEC stream failed: %d\n", ret);
> +	vb2_queue_error(v4l2_m2m_get_src_vq(ctx->m2m));
> +	vb2_queue_error(v4l2_m2m_get_dst_vq(ctx->m2m));
> +}

[Severity: Medium]
Does calling vb2_queue_error() unconditionally on the capture queue break
recovery when a failure happens before capture buffers are allocated?

If mtk_vcp_video_parse() fails (for example on an unsupported VP9 profile),
the capture queue still has zero buffers and VB2_MEMORY_UNKNOWN.  When
userspace recovers by restarting output and then calling
VIDIOC_REQBUFS(CAPTURE, count > 0), vb2_core_reqbufs() skips
__vb2_queue_cancel() because no buffers were allocated yet, leaving
dst_vq->error set so every subsequent VIDIOC_QBUF(CAPTURE) fails with -EIO.

[ ... ]

> +static struct dma_buf *mtk_vcp_video_pin_buffer(void *data, bool capture=
, u32 index)
> +{
> +	struct mtk_vcp_video_ctx *ctx =3D data;
> +	struct vb2_queue *queue =3D capture ? v4l2_m2m_get_dst_vq(ctx->m2m) :
> +					    v4l2_m2m_get_src_vq(ctx->m2m);
> +	struct vb2_buffer *buf =3D vb2_get_buffer(queue, index);
> +
> +	if (!buf)
> +		return ERR_PTR(-EINVAL);
> +
> +	return queue->mem_ops->get_dmabuf(buf, buf->planes[0].mem_priv, O_RDWR);
> +}

[Severity: Medium]
Can this call to vb2_dc_get_dmabuf() race with VIDIOC_EXPBUF and leak a
struct sg_table?

The driver exposes .vidioc_expbuf =3D v4l2_m2m_ioctl_expbuf, which runs und=
er
dev->lock while streaming, whereas mtk_vcp_video_decode() invokes
mtk_vcp_video_pin_buffer() holding only ctx->lock:

CPU0 (VIDIOC_EXPBUF)              CPU1 (mtk_vcp_video_decode)
mutex_lock(&dev->lock)            mutex_lock(&ctx->lock)
vb2_dc_get_dmabuf()               mtk_vcp_video_pin_buffer()
  if (!buf->sgt_base)               vb2_dc_get_dmabuf()
    sgt1 =3D vb2_dc_get_base_sgt()      if (!buf->sgt_base)
    buf->sgt_base =3D sgt1                sgt2 =3D vb2_dc_get_base_sgt()
                                        buf->sgt_base =3D sgt2  <-- leaks s=
gt1

vb2_dc_get_dmabuf() relies on q->lock to serialize lazy initialization of
buf->sgt_base, so concurrent calls overwrite and permanently leak the first
sg_table allocation.

[ ... ]

> +static size_t mtk_vcp_video_header(struct mtk_vcp_h264 *h264, const u8 *=
data,
> +				   size_t size, u32 *flags, const struct mtk_vcp_h264_sps **sps)
> +{
> +	const u8 *nal =3D NULL, *slice =3D NULL;
> +	size_t header =3D size;
> +	size_t i;
> +
> +	/* Give the firmware the Annex B headers without submitting a slice. */
> +	*flags =3D 0;
> +	*sps =3D NULL;
> +	for (i =3D 0; i + 3 < size; i++) {
> +		unsigned int prefix, type;
> +
> +		if (data[i] || data[i + 1])
> +			continue;

[Severity: Medium]
Is scanning the entire output buffer byte-by-byte in mtk_vcp_video_header()
avoidable on the H.264 hot path?

mtk_vcp_video_queue_init() does not set out->allow_cache_hints, so on ARM64
with a non-coherent IOMMU VCP device, output buffers are mapped non-cacheab=
le.
Every H.264 frame (up to 4 MiB) is scanned to the end through uncached memo=
ry
while holding ctx->lock even after finding the first slice header, and
packets are re-scanned on parse-to-submit handoff and on ctx->retry.

[ ... ]

> +static bool mtk_vcp_video_keyframe(u32 fourcc, const u8 *data)
> +{
> +	if (fourcc =3D=3D V4L2_PIX_FMT_VP9)
> +		return !(data[0] & (VP9_SHOW_EXISTING | VP9_INTER_FRAME));
> +
> +	return (data[data[2] =3D=3D 1 ? 3 : 4] & 0x1f) =3D=3D 5;
> +}

[Severity: High]
Can mtk_vcp_video_keyframe() read 1 byte past the end of the output buffer
on H.264 streams?

When ctx->wait_keyframe is set after an output seek, mtk_vcp_video_submit()
calls this with data + header where only 4 bytes may remain (a 3-byte start
code {0, 0, 1} plus the NAL byte at the end of a page-aligned buffer).  If a
concurrent userspace thread overwrites data[2] from 1 to 0 in the mmap'd
buffer between mtk_vcp_video_header() and mtk_vcp_video_keyframe(), the
ternary indexes data[4] past the end of the DMA allocation and can fault on
an unmapped guard page.

[ ... ]

> +static bool mtk_vcp_video_capture_fits(struct mtk_vcp_video_ctx *ctx,
> +				       const struct mtk_vcp_vdec_picture *picture)
> +{
> +	struct vb2_queue *queue =3D v4l2_m2m_get_dst_vq(ctx->m2m);
> +	unsigned int i;
> +
> +	if (vb2_get_num_buffers(queue) < picture->min_buffers)
> +		return false;
> +
> +	for (i =3D 0; i < queue->max_num_buffers; i++) {
> +		struct vb2_buffer *buf =3D vb2_get_buffer(queue, i);
> +
> +		if (buf && vb2_plane_size(buf, 0) < picture->size)
> +			return false;
> +	}
> +	return true;
> +}

[Severity: Low]
Can mtk_vcp_video_capture_fits() and mtk_vcp_video_offer_frames() race with
VIDIOC_CREATE_BUFS on the capture queue?

Both run from mtk_vcp_video_decode() holding only ctx->lock, whereas
vb2_core_create_bufs() publishes new buffers via vb2_queue_publish_buffers()
under dev->lock and q->mmap_lock using unordered set_bit() on q->bufs_bitma=
p.
On ARM64 this causes a data race on q->bufs_bitmap and can expose a partial=
ly
updated buffer count to mtk_vcp_vdec_frame_count() or cause a spurious
format-fit failure.

[ ... ]

> +	if (ctx->coded.pixelformat =3D=3D V4L2_PIX_FMT_H264) {
> +		header =3D mtk_vcp_video_header(&ctx->h264, data, packet.length, &h264=
_flags, &sps);
> +		if (!(h264_flags & VDEC_H264_PARAMETER_SET)) {
> +			if (h264_flags & VDEC_H264_END_STREAM) {
> +				ctx->draining =3D true;
> +				ctx->drain_after =3D NULL;
> +			}
> +			mtk_vcp_video_parse_done(ctx, buf, false);
> +			return 0;
> +		}
> +		header_only =3D header =3D=3D packet.length;

[Severity: Medium]
Is H.264 NAL type 11 (VDEC_H264_END_STREAM) handled properly in
mtk_vcp_video_parse()?

If NAL type 11 arrives before initial SPS/PPS while capture is not yet
streaming, ctx->draining is latched with ctx->drain_after =3D NULL; once
headers arrive and userspace calls STREAMON on capture,
mtk_vcp_video_decode() immediately runs mtk_vcp_video_drain() and emits EOS
without decoding the stream.

Conversely, if a slice-less buffer carries both SPS/PPS and NAL type 11,
VDEC_H264_END_STREAM is never checked and the end-of-stream marker is dropp=
ed
when mtk_vcp_video_parse_done() consumes the buffer.

[ ... ]

> +	if (changes & (MTK_VCP_VDEC_NEED_BUFFER | MTK_VCP_VDEC_RES_CHANGE)) {
> +		ctx->pending_pictures -=3D min_t(unsigned int, ctx->pending_pictures, =
pictures);
> +		ctx->available +=3D !!pictures;
> +		ctx->source[index] =3D NULL;
> +		ctx->inflight--;
> +		ctx->retry =3D buf;
> +		if (changes & MTK_VCP_VDEC_RES_CHANGE)
> +			return mtk_vcp_video_picture(ctx, sps, true);
> +		ctx->need_capture =3D true;
> +		return 0;
> +	}
> +	if (ctx->drain_after =3D=3D buf)
> +		ctx->drain_after =3D NULL;
> +	if (eos) {
> +		ctx->draining =3D true;
> +		ctx->drain_after =3D NULL;
> +	}
> +	if (result.error_map)
> +		ctx->source_errors |=3D BIT(index);
> +	if (pictures && ((changes & MTK_VCP_VDEC_NEED_HEADER) ||
> +			 ((changes & MTK_VCP_VDEC_NO_OUTPUT) && !result.latency_started))) {
> +		ctx->pending_pictures -=3D min_t(unsigned int, ctx->pending_pictures, =
pictures);
> +		ctx->available++;
> +	}

[Severity: Medium]
Can restoring ctx->available here leave ctx->available greater than
ctx->offered?

mtk_vcp_vdec_push_stream() synchronously dispatches MTK_VCP_VDEC_FRAME_FREE
callbacks to mtk_vcp_video_buffers(), which decrements ctx->offered while
ctx->available was already decremented before the call.  Incrementing
ctx->available afterwards without clamping to ctx->offered breaks the
ctx->available <=3D ctx->offered invariant, allowing the next submission wi=
th
zero offered capture frames or bypassing the available > 1 pipelining check.

[ ... ]

> +	if (ctx->change =3D=3D VDEC_CHANGE_DRAIN) {
> +		ctx->change =3D VDEC_CHANGE_WAIT;
> +	} else {
> +		ctx->firmware_eos =3D false;
> +		ctx->draining =3D false;
> +		ctx->end_of_stream =3D true;
> +	}

[Severity: Medium]
Can ctx->firmware_eos and ctx->draining stay set across a dynamic resolution
change and trigger a spurious EOS?

If firmware delivers a flagged MTK_VCP_VDEC_FRAME_FREE during
mtk_vcp_vdec_push_stream() while ctx->change is still VDEC_CHANGE_NONE,
mtk_vcp_video_buffers() sets ctx->firmware_eos =3D true, ctx->draining =3D =
true,
and ctx->drain_after =3D NULL.  When START_ACK then reports
MTK_VCP_VDEC_RES_CHANGE, mtk_vcp_video_drain() takes the VDEC_CHANGE_DRAIN
branch and leaves both flags set.  Neither V4L2_DEC_CMD_START in
mtk_vcp_video_decoder_cmd() nor STREAMOFF on capture in mtk_vcp_video_stop()
(where format_change is true) clears ctx->draining, so the next decode job
immediately drains and emits an empty LAST buffer and V4L2_EVENT_EOS before
decoding the new resolution.

[ ... ]

> +static int mtk_vcp_video_job_ready(void *priv)
> +{
> +	struct mtk_vcp_video_ctx *ctx =3D priv;
> +
> +	if (!READ_ONCE(ctx->session) || READ_ONCE(ctx->failed) ||
> +	    READ_ONCE(ctx->closing) || READ_ONCE(ctx->end_of_stream) ||
> +	    READ_ONCE(ctx->change) =3D=3D VDEC_CHANGE_WAIT)
> +		return 0;
> +	if (READ_ONCE(ctx->capture_streaming) && mtk_vcp_video_can_drain(ctx))
> +		return 1;
> +	if (!READ_ONCE(ctx->picture.size))
> +		return v4l2_m2m_num_src_bufs_ready(ctx->m2m);

[Severity: Medium]
Are the plain writes to the ctx state fields read here (and in
mtk_vcp_video_can_submit() and mtk_vcp_video_can_drain()) a data race?

__v4l2_m2m_try_queue() calls mtk_vcp_video_job_ready() under
m2m_dev->job_spinlock without ctx->lock, concurrently with
mtk_vcp_video_messages() updating those fields under ctx->lock.  Of the 16
fields read with READ_ONCE(), only ctx->display_blocked is written with
WRITE_ONCE(); the other 15 use plain assignments or struct copies, causing
KCSAN data races and potentially torn or reordered loads.

[ ... ]

> +static int mtk_vcp_video_buf_prepare(struct vb2_buffer *vb)
> +{
> +	struct mtk_vcp_video_ctx *ctx =3D vb2_get_drv_priv(vb->vb2_queue);
> +	bool output =3D V4L2_TYPE_IS_OUTPUT(vb->type);
> +	unsigned int size;
> +
> +	mutex_lock(&ctx->lock);
> +	size =3D mtk_vcp_video_size(ctx, output, ctx->capture_streaming ?
> +				  &ctx->picture : mtk_vcp_video_reported_picture(ctx));
> +	mutex_unlock(&ctx->lock);
> +	if (vb2_plane_size(vb, 0) < size)
> +		return -EINVAL;
> +	if (output && vb2_get_plane_payload(vb, 0) <=3D vb->planes[0].data_offs=
et)
> +		return -EINVAL;
> +	return 0;
> +}
> +
> +static void mtk_vcp_video_buf_queue(struct vb2_buffer *vb)
> +{
> +	struct mtk_vcp_video_ctx *ctx =3D vb2_get_drv_priv(vb->vb2_queue);
> +	struct vb2_v4l2_buffer *buf =3D to_vb2_v4l2_buffer(vb);
> +	struct mtk_vcp_capture *slot =3D &ctx->capture[vb->index];
> +
> +	mutex_lock(&ctx->lock);
> +	if (V4L2_TYPE_IS_OUTPUT(vb->type)) {
> +		v4l2_m2m_buf_queue(ctx->m2m, buf);
> +	} else {

[Severity: Medium]
Does taking ctx->lock here stall concurrent VIDIOC_QBUF and VIDIOC_DQBUF
threads behind VCP firmware IPC?

video_ioctl2() holds dev->lock across VIDIOC_QBUF while
mtk_vcp_video_buf_prepare() and mtk_vcp_video_buf_queue() acquire ctx->lock
(even for output buffers that only push onto the spinlock-protected m2m
queue).  Because mtk_vcp_video_decode() holds ctx->lock across blocking
firmware exchanges and 500 ms hardware decode IRQ waits, a woken
VIDIOC_DQBUF thread trying to reacquire dev->lock in __vb2_wait_for_done_vb=
()
stalls behind any QBUF thread waiting on ctx->lock.

[ ... ]

> +		ctx->session =3D mtk_vcp_vdec_open(ctx->dev->vcp, ctx->coded.pixelform=
at,
> +						 &mtk_vcp_video_fw_ops, ctx);

[Severity: High]
Does opening a VCP VDEC session here expose a missing enable_irq() in
drivers/soc/mediatek/mtk-vcp.c (from commit "soc: mediatek: Add the MT6983
VCP driver") that breaks decoding after the first frame?

mtk_vcp_vdec_engine_on() enables engine->irq once when the session opens,
and mtk_vcp_vdec_irq() clears engine->irq_armed and calls
disable_irq_nosync(irq) on the first interrupt.  When firmware later waits
for the interrupt, VCP_VDEC_WAIT_IRQ clears the hardware latch without
re-arming or re-enabling the IRQ:

drivers/soc/mediatek/mtk-vcp.c:mtk_vcp_vdec_callback() {
	...
	case VCP_VDEC_WAIT_IRQ:
		...
		if (engine && wait_for_completion_timeout(&engine->finished,
							  msecs_to_jiffies(500)) &&
		    (READ_ONCE(engine->irq_status) & VCP_VDEC_IRQ_SUCCESS)) {
			mtk_vcp_vdec_clear_irq(engine);
			ack.status =3D 0;
		}
		...
}

Because nothing re-enables engine->irq for the rest of the session, every
subsequent VCP_VDEC_WAIT_IRQ times out after 500 ms and returns -1.

[ ... ]

> +	ctx->end_of_stream =3D false;
> +	ctx->end_needs_buffer =3D false;
> +	ctx->firmware_eos =3D false;
> +	if (!format_change) {
> +		ctx->draining =3D false;
> +		ctx->drain_after =3D NULL;
> +	}
> +	ctx->discard =3D false;
> +	v4l2_m2m_clear_state(ctx->m2m);

[Severity: High]
Does mtk_vcp_video_stop() leave last_buffer_dequeued set on the capture
queue after an output-only seek?

After a drain or EOS, dequeuing the LAST buffer sets
capture->last_buffer_dequeued.  When userspace resumes via
VIDIOC_STREAMOFF(OUTPUT) and VIDIOC_STREAMON(OUTPUT) while keeping capture
streaming, neither v4l2_m2m_clear_state() nor vb2_core_streamoff() on the
output queue clears capture->last_buffer_dequeued.  As a result, every
subsequent VIDIOC_DQBUF(CAPTURE) immediately returns -EPIPE in
__vb2_wait_for_done_vb() while poll continues reporting EPOLLIN.  Calling
vb2_clear_last_buffer_dequeued() on the capture queue here would avoid
wedging dequeue.

[ ... ]

> +static int mtk_vcp_video_reqbufs(struct file *file, void *priv,
> +				 struct v4l2_requestbuffers *req)
> +{
> +	struct mtk_vcp_video_ctx *ctx =3D mtk_vcp_video_ctx(file);
> +	int ret;
> +
> +	ret =3D v4l2_m2m_ioctl_reqbufs(file, priv, req);
> +	if (ret || req->count || !V4L2_TYPE_IS_OUTPUT(req->type))
> +		return ret;
> +	mutex_lock(&ctx->lock);
> +	mtk_vcp_video_close_session(ctx);
> +	ctx->picture =3D (struct mtk_vcp_vdec_picture) {};
> +	mutex_unlock(&ctx->lock);
> +	return 0;
> +}

[Severity: Medium]
Can VIDIOC_REQBUFS(OUTPUT, count > 0) leave stale dma_buf pins in
session->streams[] and submit newly allocated output buffers unpinned?

If userspace stops output after header parsing while capture is not yet
configured, mtk_vcp_video_stop_capture() returns early without flushing or
unpinning session->streams[], and mtk_vcp_video_stop() keeps ctx->session
open.  A subsequent VIDIOC_REQBUFS(OUTPUT, count > 0) frees and reallocates
the output buffers, but mtk_vcp_video_reqbufs() returns early when
req->count is non-zero.  The old DMA allocations stay pinned in
session->streams[] until close/flush, and mtk_vcp_vdec_pin_buffer() skips
pinning the new buffers at the same indices because buffers[index] is
already non-NULL.

[ ... ]

> +	bounds =3D (struct v4l2_rect) {
> +		.width =3D picture->width ?: ctx->coded.width,
> +		.height =3D picture->height ?: ctx->coded.height,
> +	};
> +	switch (sel->target) {
> +	case V4L2_SEL_TGT_CROP_BOUNDS:
> +		sel->r =3D bounds;
> +		break;
> +	case V4L2_SEL_TGT_CROP:
> +	case V4L2_SEL_TGT_CROP_DEFAULT:
> +	case V4L2_SEL_TGT_COMPOSE:
> +	case V4L2_SEL_TGT_COMPOSE_DEFAULT:
> +	case V4L2_SEL_TGT_COMPOSE_BOUNDS:
> +		sel->r =3D picture->size ? picture->crop : bounds;

[Severity: Medium]
Can V4L2_SEL_TGT_CROP and V4L2_SEL_TGT_CROP_DEFAULT extend outside
V4L2_SEL_TGT_CROP_BOUNDS here?

mtk_vcp_video_apply_h264() matches macroblock-aligned sps->width/height
against ALIGN(picture->width/height, 16) and copies sps->crop into
picture->crop, which mtk_vcp_video_notify_picture() validates only against
picture->stride and picture->buffer_height.  On a 1920x1088 H.264 stream
with top crop 8 and visible picture->height 1080, CROP_BOUNDS reports
1920x1080 while CROP reports {0, 8, 1920, 1080}, violating the V4L2 stateful
decoder selection contract.

[ ... ]

> +	} else if (ctx->session && ctx->capture_streaming && !ctx->end_of_strea=
m &&
> +		   ctx->change =3D=3D VDEC_CHANGE_NONE) {
> +		ctx->drain_after =3D v4l2_m2m_last_src_buf(ctx->m2m) ?: ctx->retry;
> +		ctx->draining =3D true;
> +	}

[Severity: Medium]
Can V4L2_DEC_CMD_STOP arm a spurious drain while the output queue is
stopped?

During a seek via STREAMOFF on output, mtk_vcp_video_stop() keeps
ctx->session open while output is no longer streaming.  Because this check
tests ctx->session instead of vb2_is_streaming() on the output queue,
issuing V4L2_DEC_CMD_STOP while output is stopped sets ctx->draining =3D tr=
ue
with ctx->drain_after =3D NULL; once userspace queues new buffers and calls
STREAMON on output, the first decode job immediately drains and emits EOS
without decoding them.

[ ... ]

> +static void mtk_vcp_video_shutdown(struct mtk_vcp_video_ctx *ctx)
> +{
> +	mutex_lock(&ctx->lock);
> +	ctx->closing =3D true;
> +	ctx->discard =3D true;
> +	mtk_vcp_video_close_session(ctx);
> +	mutex_unlock(&ctx->lock);
> +	cancel_work_sync(&ctx->messages);
> +}
> +
> +static int mtk_vcp_video_release(struct file *file)
> +{
> +	struct mtk_vcp_video_ctx *ctx =3D mtk_vcp_video_ctx(file);
> +	struct mtk_vcp_video *dev =3D ctx->dev;
> +
> +	mutex_lock(&dev->lock);
> +	mtk_vcp_video_shutdown(ctx);
> +	v4l2_m2m_ctx_release(ctx->m2m);
> +	v4l2_fh_del(&ctx->fh, file);
> +	v4l2_fh_exit(&ctx->fh);
> +	v4l2_ctrl_handler_free(&ctx->ctrls);
> +	list_del(&ctx->node);
> +	kfree(ctx);
> +	mutex_unlock(&dev->lock);
> +	return 0;
> +}

[ ... ]

> +static void mtk_vcp_video_device_release(struct video_device *video)
> +{
> +	struct mtk_vcp_video *dev =3D video_get_drvdata(video);
> +
> +	v4l2_m2m_release(dev->m2m);
> +	destroy_workqueue(dev->workqueue);

[Severity: High]
Can closing an active decoder file descriptor cause a use-after-free of
ctx, ctx->m2m, and dev->m2m because ctx->decode is never synchronized?

mtk_vcp_video_shutdown() cancels ctx->messages but not ctx->decode, and
v4l2_m2m_ctx_release() only waits for TRANS_RUNNING to clear in
_v4l2_m2m_job_finish(), before v4l2_m2m_job_finish() finishes running
v4l2_m2m_schedule_next_job():

CPU0 (mtk_vcp_video_release)      CPU1 (mtk_vcp_video_decode)
                                  v4l2_m2m_job_finish()
                                    _v4l2_m2m_job_finish()
                                      clears TRANS_RUNNING
                                      wake_up(&m2m_ctx->finished)
v4l2_m2m_ctx_release(ctx->m2m)
  v4l2_m2m_cancel_job() wakes
  kfree(ctx->m2m)
kfree(ctx)
                                    v4l2_m2m_schedule_next_job(
                                        dev->m2m, m2m_ctx) <-- UAF

On device unbind when this is the last open fd,
mtk_vcp_video_device_release() also calls v4l2_m2m_release(dev->m2m) before
destroy_workqueue(dev->workqueue), freeing dev->m2m while ctx->decode may
still be inside v4l2_m2m_job_finish().  Canceling ctx->decode after
v4l2_m2m_ctx_release() and destroying dev->workqueue before
v4l2_m2m_release() would close both windows.

[ ... ]

> +	ctx =3D dev->active;
> +	if (ctx) {
> +		mutex_lock(&ctx->lock);
> +		ctx->discard =3D true;
> +		mtk_vcp_video_close_session(ctx);
> +		mtk_vcp_video_fail(ctx, -EHOSTDOWN);
> +		mutex_unlock(&ctx->lock);
> +	}

[Severity: Medium]
Can system suspend during an output-stopped seek permanently wedge the
decoder context?

When output is stopped for a seek, mtk_vcp_video_stop() keeps dev->active
set while videobuf2 clears out_vq->start_streaming_called.  If
mtk_vcp_video_suspend() runs in that state, it sets ctx->failed =3D true and
ctx->discard =3D true without clearing them; after resume,
VIDIOC_STREAMOFF(OUTPUT) skips mtk_vcp_video_stop() (the only place
ctx->failed is cleared) because start_streaming_called is already 0, so
mtk_vcp_video_job_ready() keeps returning 0 even after STREAMON(OUTPUT).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-vcp-=
v1-0-29d691be3039@yahoo.com?part=3D6
