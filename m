Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CCBB606A31D
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 09:42:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N7nFR0bV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6E90010E1A1;
	Sun, 13 Dec 2026 09:42:25 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 60BE910E103
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 09:42:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4A33E6018A;
 Sun, 13 Dec 2026 09:42:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF42A1F00936;
 Sun, 13 Dec 2026 09:42:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797154938;
 bh=upAuOi1ThHtZN7EzToMHRlp09ODBFGUdWaOJweSiiak=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=N7nFR0bVhuzTgcC9TBQOEHYawj73uSW4gFyK/CHCWt143bS80z5XCFbk0jJBQQNK2
 XE0Mzzrc5vjqHUQSOCxN8S51Whc+7mq3G3ZQG0OYC8wqMRhf9ad7VfyLaSdhF8Udhd
 a6KyQDpbsyy1NuRUilbqIF2yRRw2NK9W1kLpn1JUdmMxkHgADmIi/2PYeo8XiQJhm9
 z7g8FOh53pOQGUjlH1plHodCLy2Qjj0Y7iDpK/asS2AWgmAEaVU82NJ9+Z7/H2pVJh
 eTv0BsCBUwqAGeEL7YcNHM+d8mimdTfRgsjFgUEOVT7oDqZ6W3ermSAdOefJ6vQ/yD
 opM3DrL+JWEIA==
Message-ID: <sashiko-outbox-266579@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/7] soc: mediatek: Add the MT6983 VCP driver
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261213-aries-vcp-v1-5-29d691be3039@yahoo.com>
References: <20261213-aries-vcp-v1-0-29d691be3039@yahoo.com>
 <20261213-aries-vcp-v1-5-29d691be3039@yahoo.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 09:42:17 +0000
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

Thank you for your contribution! Sashiko AI review found 24 potential
issues to consider:
- [High] soc: mediatek: mtk-vcp: missing VENC engine device links causes
  unbind UAF
- [High] soc: mediatek: mtk-vcp: VDEC engine IRQ permanently disabled
  after first interrupt
- [High] soc: mediatek: mtk-vcp: stack UAF passing local mailbox
  messages to mbox_send_message()
- [High] soc: mediatek: mtk-vcp: missing mailbox IRQ sync causes UAF and
  NULL deref on close
- [Medium] soc: mediatek: mtk-vcp: Kconfig gating leaves core_larb
  unlinked
- [Medium] soc: mediatek: mtk-vcp: mtk_vcp_venc_open() requires two
  encoder engines
- [Medium] soc: mediatek: mtk-vcp: stale engine->done completion in
  VCP_VENC_WAIT_IRQ
- [Medium] soc: mediatek: mtk-vcp: mtk_vcp_venc_receive() checks command
  instead of header.command
- [Medium] soc: mediatek: mtk_vcp_venc_close() overwrites single
  quarantined_venc pointer
- [Medium] soc: mediatek: mtk_vcp_vdec_pin_buffer() leaks stale pins on
  buffer reuse
- [Medium] soc: mediatek: lockless TOCTOU race between
  mtk_vcp_ready_rx() and boot/reset
- [Medium] soc: mediatek: 256 KiB devm_kmalloc() in mtk_vcp_start()
  rounds up to 512 KiB
- [Medium] soc: mediatek: mtk_vcp_unmap_boot_memory() unmaps IOVAs when
  dma_unsafe
- [Medium] soc: mediatek: raw iommu_map() on default domain in
  mtk_vcp_map_boot_memory()
- [Medium] soc: mediatek: VENC ACKs PUT_BUFFER before reading vsi->free
  ring
- [Medium] soc: mediatek: engines and LARB powered off after failed VCP
  halt/reset
- [Medium] soc: mediatek: mtk_vcp_vdec_engine_on() enables IRQ without
  clearing latch
- [Medium] soc: mediatek: mtk_vcp_vdec_close() frees DMA buffers after
  failed reset
- [Low] soc: mediatek: mtk-vcp: undocumented DT fallbacks in
  mtk_vcp_map_boot_memory()
- [Low] soc: mediatek: mtk-vcp: missing dma_set_max_seg_size() in VDEC
  engine probe
- [Low] soc: mediatek: double-fetch TOCTOU on shared VSI in
  mtk_vcp_vdec_picture()
- [Low] soc: mediatek: unverified engine phandle drvdata and clocks[0]
  dereference
- [Low] soc: mediatek: 4-byte alignment check for 8-byte aligned VENC
  VSI
- [Low] soc: mediatek: undocumented put_device() ownership on VCP device
  getters
--

commit 938ce00ee598287be2df9ee239fb03c2af82f5f3
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

soc: mediatek: Add the MT6983 VCP driver

This commit adds the MediaTek MT6983 Video Companion Processor driver,
exposing video decoder and encoder IPI services over the VCP mailboxes and
shared memory along with engine power and interrupt handling.

> diff --git a/drivers/soc/mediatek/mtk-vcp.c b/drivers/soc/mediatek/mtk-vc=
p.c
> new file mode 100644
> index 0000000000000..ab5a50e573a90
> --- /dev/null
> +++ b/drivers/soc/mediatek/mtk-vcp.c

[ ... ]

> +	ret =3D dma_set_mask_and_coherent(dev, DMA_BIT_MASK(32));
> +	if (ret)
> +		return ret;

[Severity: Low]
Should mtk_vcp_vdec_engine_probe() also call dma_set_max_seg_size(dev,
UINT_MAX) like mtk_vcp_venc_engine_probe() does?

Without it, max_seg_size stays at the 64 KiB default.  When userspace
requests non-coherent VDEC capture buffers via dma_alloc_noncontiguous()
with CONFIG_DMA_API_DEBUG enabled, segments larger than 64 KiB trigger
check_sg_segment() DMA-API error messages.

[ ... ]

> +	reinit_completion(&engine->finished);
> +	WRITE_ONCE(engine->irq_status, 0);
> +	atomic_set(&engine->irq_armed, 1);
> +	enable_irq(engine->irq);

[Severity: Medium]
Should mtk_vcp_vdec_engine_on() call mtk_vcp_vdec_clear_irq(engine) before
enabling the interrupt?

mtk_vcp_vdec_irq() leaves the level-triggered VCP_VDEC_IRQ_SUCCESS bit
latched until VCP_VDEC_WAIT_IRQ clears it.  If a previous session aborted
before clearing the latch and register state survived across off/on,
enable_irq() will immediately fire a stale interrupt and complete
engine->finished before any new decode job runs, causing the first
VCP_VDEC_WAIT_IRQ to succeed prematurely.

[ ... ]

> +	if (!platform_get_drvdata(pdev)) {
> +		platform_device_put(pdev);
> +		return ERR_PTR(-EPROBE_DEFER);
> +	}
> +	return pdev;
> +}

[ ... ]

> +	/* The first job starts with an empty latency-to-core queue. */
> +	for (i =3D 0; i < VCP_VDEC_RACING_WORDS; i++)
> +		writel(0, lat->racing + VCP_VDEC_RACING_INFO + i * sizeof(u32));
> +
> +	dev_dbg(vcp->dev, "VDEC core and latency engine share a DMA domain, clo=
cks %lu/%lu Hz\n",
> +		clk_get_rate(core->clocks[0].clk), clk_get_rate(lat->clocks[0].clk));

[Severity: Low]
Can a misconfigured Devicetree cause a NULL pointer dereference or drvdata
type confusion here?

mtk_vcp_vdec_find_engine() accepts any bound platform device with non-NULL
drvdata without checking pdev->dev.driver or verifying that index 0 is
vdec-core and index 1 is vdec-lat.  If the phandles are swapped, lat->racing
is NULL and the writel() dereferences a NULL MMIO base; referencing another
platform device causes drvdata type confusion here and in
mtk_vcp_venc_engine_dev().

In addition, mtk_vcp_vdec_engine_probe() allows devm_clk_bulk_get_all() to
return 0 (leaving engine->clocks NULL), which would dereference NULL at
clocks[0].clk when debug logging is enabled.

[ ... ]

> +static int mtk_vcp_vdec_send(struct mtk_vcp_vdec_session *probe, u32 cha=
nnel,
> +			     const void *data, size_t length)
> +{
> +	struct mtk_vcp_vdec_packet packet =3D { .channel =3D channel, .length =
=3D length };
> +	struct mtk_ipi_info info =3D {
> +		.msg =3D &packet,
> +		.len =3D DIV_ROUND_UP(offsetof(struct mtk_vcp_vdec_packet, payload) +
> +				   length, sizeof(u32)),
> +	};
> +	int ret;
> +
> +	if (length > sizeof(packet.payload))
> +		return -EMSGSIZE;
> +
> +	memcpy(packet.payload, data, length);
> +	ret =3D mbox_send_message(probe->channel, &info);
> +	return min(ret, 0);
> +}

[Severity: High]
Can passing stack-local info and packet to mbox_send_message() cause a
kernel stack use-after-free?

When mtk_vcp_mbox_send_data() returns -EBUSY (for example after an earlier
timeout left the doorbell bit set), msg_submit() leaves &info queued in
chan->msg_data[].  After the 300 ms tx_tout expires, mbox_send_message()
calls tx_tick(chan, -ETIME) -> msg_submit() right before returning and
unwinding the stack frame, leaving chan->active_req (or chan->msg_data[])
pointing at freed stack memory when txdone_hrtimer() calls
mtk_vcp_mbox_last_tx_done() or on the next send.

Even without -EBUSY, txdone_hrtimer() invokes mtk_vcp_mbox_last_tx_done()
without chan->lock and can read ipi_info->index while the timeout path
returns and unwinds the stack on another CPU.  mtk_vcp_venc_send() has the
same problem; storing the transmit info and packet in the session struct
would keep them valid across timeouts.

[ ... ]

> +static int mtk_vcp_vdec_pin_buffer(struct mtk_vcp_vdec_session *session,=
 bool capture, u32 index)
> +{
> +	struct dma_buf **buffers =3D capture ? session->frames : session->strea=
ms;
> +	struct dma_buf *buffer;
> +
> +	if (index >=3D MTK_VCP_VDEC_MAX_BUFFERS)
> +		return -EINVAL;
> +	if (buffers[index])
> +		return 0;
> +
> +	buffer =3D session->ops->pin_buffer(session->ops_data, capture, index);

[Severity: Medium]
Can mtk_vcp_vdec_pin_buffer() leak a stale dma_buf pin and fail to pin a
replacement buffer when OUTPUT buffers are reallocated?

buffers[index] is only unpinned on a non-drain mtk_vcp_vdec_flush() or on
session close.  If userspace stops OUTPUT streaming before capture is
configured, reallocates OUTPUT buffers with VIDIOC_REQBUFS(count > 0), and
queues index 0 again, buffers[0] still holds the old dma_buf, so this early
return keeps the old buffer pinned and skips pinning the new one.

[ ... ]

> +	case VCP_VDEC_WAIT_IRQ:
> +		engine =3D (unsigned int)ack.status < VCP_VDEC_HW_COUNT ?
> +			 probe->engines[ack.status] : NULL;
> +		ack.command +=3D 0x1000;
> +		ack.status =3D -1;
> +		if (engine && wait_for_completion_timeout(&engine->finished,
> +							  msecs_to_jiffies(500)) &&
> +		    (READ_ONCE(engine->irq_status) & VCP_VDEC_IRQ_SUCCESS)) {
> +			mtk_vcp_vdec_clear_irq(engine);
> +			ack.status =3D 0;
> +		}

[Severity: High]
Does the VDEC engine interrupt stay permanently disabled after the first
interrupt of a session?

mtk_vcp_vdec_engine_on() arms engine->irq_armed and calls enable_irq() only
once when the session opens.  On the first interrupt, mtk_vcp_vdec_irq()
clears irq_armed and calls disable_irq_nosync(irq), and VCP_VDEC_WAIT_IRQ
clears the hardware latch without re-arming irq_armed or calling
enable_irq(), so every subsequent VCP_VDEC_WAIT_IRQ times out after 500 ms.

[ ... ]

> +	case VCP_VENC_WAIT_IRQ:
> +		if (engine->powered) {
> +			/* VCP owns the IRQ unless it asks Linux to wait for it. */
> +			enable_irq(engine->irq);
> +			wait_for_completion_timeout(&engine->done, msecs_to_jiffies(500));
> +			disable_irq(engine->irq);
> +		}
> +		packet->payload[4] =3D atomic_xchg(&engine->status, 0);
> +		packet->payload[5] =3D !packet->payload[4];

[Severity: Medium]
Can a stale completion count in engine->done cause the next
VCP_VENC_WAIT_IRQ to return a false timeout?

mtk_vcp_venc_irq() calls complete(&engine->done) on every interrupt without
masking the line, and reinit_completion(&engine->done) is only called in
mtk_vcp_venc_engine_on().  If a second or late interrupt arrives before
disable_irq() finishes, engine->done remains non-zero while engine->status
is cleared to 0, so the next VCP_VENC_WAIT_IRQ returns immediately with
status 0 and aborts the encode session.

[ ... ]

> +		if (header.context =3D=3D 1 && (header.command =3D=3D VCP_VENC_POWER_O=
N ||
> +					    header.command =3D=3D VCP_VENC_POWER_OFF ||
> +					    header.command =3D=3D VCP_VENC_WAIT_IRQ ||
> +					    header.command =3D=3D VCP_VENC_PUT_BUFFER)) {
> +			ret =3D mtk_vcp_venc_hw_reply(probe, packet);
> +			if (ret)
> +				return ret;
> +			if (command =3D=3D VCP_VENC_PUT_BUFFER && probe->vsi &&
> +			    READ_ONCE(probe->vsi->free.count))
> +				return 0;
> +			continue;
> +		}

[Severity: Medium]
Should the return check test header.command =3D=3D VCP_VENC_PUT_BUFFER inst=
ead
of the expected parameter command?

In asynchronous mode, if firmware updates vsi->free.count before sending
VCP_VENC_POWER_OFF or VCP_VENC_WAIT_IRQ ahead of VCP_VENC_PUT_BUFFER, this
returns 0 on the earlier message and leaves VCP_VENC_PUT_BUFFER
unacknowledged.

[ ... ]

> +static void *mtk_vcp_venc_map(struct mtk_vcp *vcp, u32 address, size_t s=
ize)
> +{
> +	u32 base =3D (vcp->dma + VCP_VENC_SHM_OFFSET) & GENMASK(27, 0);
> +	u32 offset =3D (address & GENMASK(27, 0)) - base;
> +
> +	if (!IS_ALIGNED(offset, sizeof(u32)) || size > VCP_VENC_SHM_SIZE ||
> +	    offset > VCP_VENC_SHM_SIZE - size)
> +		return NULL;

[Severity: Low]
Should mtk_vcp_venc_map() validate 8-byte alignment
(__alignof__(struct mtk_vcp_venc_vsi)) like mtk_vcp_vdec_map_shared() does?

struct mtk_vcp_venc_vsi contains u64 fields accessed with 64-bit READ_ONCE(=
),
so a 4-byte-aligned firmware offset would produce a misaligned pointer and
lose single-copy atomicity on arm64.

[ ... ]

> +	count =3D READ_ONCE(ring->count);
> +	read =3D READ_ONCE(ring->read);
> +	dev_dbg(vcp->dev, "VENC result %u bytes, ring %u/%u (%u), sync %u\n",
> +		reply.payload[6], read, READ_ONCE(ring->write), count,
> +		READ_ONCE(vsi->sync_mode));
> +	if (count) {
> +		if (count > VCP_VENC_RING_ENTRIES || read >=3D VCP_VENC_RING_ENTRIES ||
> +		    READ_ONCE(ring->bitstream[read]) !=3D 2 ||
> +		    READ_ONCE(ring->frame[read]) !=3D (planes ? 3 : 0))
> +			return -EPROTO;
> +		*bytes =3D READ_ONCE(ring->size[read]);
> +		*keyframe =3D READ_ONCE(ring->keyframe[read]);
> +		WRITE_ONCE(ring->read, (read + 1) % VCP_VENC_RING_ENTRIES);
> +		WRITE_ONCE(ring->count, count - 1);

[Severity: Medium]
Can sending VCP_VENC_PUT_BUFFER_ACK before consuming vsi->free race with
firmware reusing the completion ring?

mtk_vcp_venc_receive() acknowledges VCP_VENC_PUT_BUFFER immediately via
mtk_vcp_venc_hw_reply() before returning here, whereas VDEC drains its rings
before replying.  In addition, there is no dma_rmb() between loading
ring->count and reading the ring entry arrays, and no dma_wmb() after
updating ring->read and ring->count, which can lead to reordered reads or
corrupted frame metadata on arm64.

[ ... ]

> +	for (i =3D 0; i < ARRAY_SIZE(session->engines); i++) {
> +		struct device *engine_dev =3D mtk_vcp_venc_engine_dev(dev, i);
> +
> +		if (IS_ERR(engine_dev)) {
> +			ret =3D PTR_ERR(engine_dev);
> +			goto err_close;
> +		}
> +		session->engines[i] =3D dev_get_drvdata(engine_dev);
> +	}
> +	session->hw_dev =3D session->engines[0]->dev;
> +	if (iommu_get_domain_for_dev(session->hw_dev) !=3D
> +	    iommu_get_domain_for_dev(session->engines[1]->dev)) {

[Severity: Medium]
Does mtk_vcp_venc_open() fail unconditionally on a Devicetree that provides
only one mediatek,venc-hw engine?

The binding allows minItems: 1 for mediatek,venc-hw and
mtk_vcp_register_venc() registers the child device when only index 0 is
available, yet this loop requires both engines and dereferences
session->engines[1]->dev, causing every open to fail with -ENODEV.

[ ... ]

> +	if (session->larb_powered && vcp->dma_unsafe)
> +		ret =3D mtk_vcp_halt_and_reset(vcp);
> +	if (session->channel)
> +		mbox_free_channel(session->channel);
> +	for (i =3D 0; i < ARRAY_SIZE(session->engines); i++)
> +		mtk_vcp_venc_engine_off(session->engines[i]);
> +	if (session->larb_powered)
> +		mtk_vcp_larb_put(vcp);
> +	if (ret)
> +		vcp->quarantined_venc =3D session;
> +	else
> +		mtk_vcp_venc_free_session(session);
> +	atomic_set_release(&vcp->codec_active, 0);

[Severity: Medium]
Can mtk_vcp_venc_close() leak a previously quarantined session by
overwriting vcp->quarantined_venc?

If a prior close failed mtk_vcp_halt_and_reset() and stored session1 in
vcp->quarantined_venc, a subsequent mtk_vcp_venc_open() sets
session2->larb_powered =3D true before failing in mtk_vcp_restart().  The
err_close path then calls mtk_vcp_venc_close(session2), fails
mtk_vcp_halt_and_reset() again, and overwrites vcp->quarantined_venc with
session2, permanently leaking session1, its DMA buffers, and its engine
device references.  Keeping quarantined sessions on a list (and not
quarantining sessions that never initialized firmware) would avoid this.

[ ... ]

> +	ret =3D mtk_vcp_venc_run(vcp, session, input, sizes, planes, output, ca=
pacity,
> +			       bytes, keyframe);
> +	if (!ret)
> +		return 0;
> +
> +	mtk_vcp_halt_and_reset(vcp);
> +	for (i =3D 0; i < ARRAY_SIZE(session->engines); i++)
> +		mtk_vcp_venc_engine_off(session->engines[i]);

[Severity: Medium]
Should engine power-off be skipped when mtk_vcp_halt_and_reset() fails?

Here, and in mtk_vcp_venc_close() and mtk_vcp_vdec_close(), the codec
engines (and core_larb on close) are powered off even if VCP reset fails and
vcp->dma_unsafe remains true, which gates clocks and SMI routes out from
under an unhalted VCP master and risks bus hangs.  In addition,
mtk_vcp_venc_submit() resets VCP on early host-side validation errors
(-EINVAL/-ERANGE) from mtk_vcp_venc_run() before hardware is touched.

[ ... ]

> +	if (session->instance_active && session->address &&
> +	    !mtk_vcp_vdec_exchange(vcp, session, session->dma, VCP_VDEC_CHANNEL,
> +				   &deinit, sizeof(deinit), VCP_VDEC_DEINIT_ACK, &ack)) {
> +		session->instance_active =3D false;
> +		dev_dbg(vcp->dev, "VDEC closed firmware context %llu\n", session->cont=
ext_token);
> +	}
> +	/* The core SMI route must stay powered from firmware boot to halt. */
> +	if (session->instance_active || (session->larb_powered && vcp->dma_unsa=
fe)) {
> +		if (!mtk_vcp_halt_and_reset(vcp))
> +			session->instance_active =3D false;
> +		else
> +			dev_err(vcp->dev, "VDEC DMA buffers retained after VCP reset failed\n=
");
> +	}
> +	mbox_free_channel(session->channel);

[Severity: High]
Can mbox_free_channel() race with mtk_vcp_mbox_irq_thread() and cause a
use-after-free or NULL pointer dereference?

mtk_vcp_mbox_chan_ops defines neither .startup nor .shutdown, so
mbox_free_channel() clears chan->cl =3D NULL without disabling or
synchronizing the mailbox threaded IRQ, and mbox_chan_received_data()
dereferences chan->cl->rx_callback without locking or a NULL check:

CPU0                              CPU1
mtk_vcp_vdec_close()
  mbox_free_channel(chan)
    chan->cl =3D NULL
                                  mtk_vcp_mbox_irq_thread()
                                    mbox_chan_received_data()
                                      chan->cl->rx_callback(...)  <-- NULL =
deref
  mtk_vcp_vdec_free_session()
    kfree(session)

If CPU1 reads chan->cl just before CPU0 clears it, mtk_vcp_vdec_rx() runs
concurrently with kfree(session) (heap use-after-free) and can invoke
session->ops->wake() on freed ops_data.  mtk_vcp_venc_close() and
mtk_vcp_release_ready() have the same race.

> +	mtk_vcp_vdec_engines_off(session);
> +	if (session->instance_active) {
> +		/* Failed reset leaves the addresses owned by firmware. */
> +		session->ops =3D NULL;
> +		session->ops_data =3D NULL;
> +		vcp->quarantined =3D session;
> +	} else {
> +		mtk_vcp_vdec_free_session(session);
> +	}

[Severity: Medium]
Does mtk_vcp_vdec_close() free DMA buffers despite a failed VCP reset when
VCP_VDEC_DEINIT succeeded?

When VCP_VDEC_DEINIT succeeds, session->instance_active is cleared to false
before mtk_vcp_halt_and_reset(vcp) runs.  If that reset fails, the driver
logs that VDEC DMA buffers were retained, but if (session->instance_active)
is already false so it calls mtk_vcp_vdec_free_session() and frees work
buffers and unpins dma_bufs while vcp->dma_unsafe is still true.

[ ... ]

> +	if (!vsi->pic.width || !vsi->pic.height)
> +		return -EAGAIN;
> +	if (vsi->input_driven !=3D VCP_VDEC_INPUT_PUT_FRAME ||
> +	    vsi->pic.fourcc !=3D V4L2_PIX_FMT_MT21S || vsi->pic.bitdepth !=3D 8=
 ||
> +	    !vsi->pic.plane_size[0] || vsi->pic.plane_size[1]) {
> +		dev_err(session->vcp->dev, "unsupported VDEC capture format %p4cc, dep=
th %u, input mode %u, planes %#x/%#x\n",
> +			&vsi->pic.fourcc, vsi->pic.bitdepth, vsi->input_driven,
> +			vsi->pic.plane_size[0], vsi->pic.plane_size[1]);
> +		return -EOPNOTSUPP;
> +	}
> +	*picture =3D (struct mtk_vcp_vdec_picture) {
> +		.width =3D vsi->pic.width,
> +		.height =3D vsi->pic.height,
> +		.stride =3D vsi->pic.stride,
> +		.buffer_height =3D vsi->pic.buffer_height,
> +		.size =3D vsi->pic.plane_size[0],
> +		.min_buffers =3D vsi->dec.dpb_size,
> +		.crop =3D vsi->crop,
> +	};

[Severity: Low]
Should mtk_vcp_vdec_picture() snapshot the DMA-coherent vsi->pic fields into
locals with READ_ONCE() before validating them?

Currently the fields are tested via plain loads and then re-fetched into
*picture (and &vsi->pic.fourcc is passed directly to dev_err()), allowing a
concurrent firmware write to bypass the !width || !height check.

[ ... ]

> +static void mtk_vcp_ready_rx(struct mbox_client *client, void *msg)
> +{
> +	struct mtk_vcp *vcp =3D container_of(client, struct mtk_vcp, ready_clie=
nt);
> +	const struct mtk_ipi_info *info =3D msg;
> +
> +	if ((info->irq_status & VCP_READY_BIT) && READ_ONCE(vcp->awaiting_ready=
)) {
> +		WRITE_ONCE(vcp->tcm_size, get_unaligned_le32(info->msg + VCP_READY_OFF=
SET));
> +		complete(&vcp->ready);
> +	}
> +}

[Severity: Medium]
Can a late READY interrupt race with a boot timeout and corrupt vcp->tcm_si=
ze
while VCP is held in reset?

mtk_vcp_ready_rx() runs in a preemptible threaded IRQ with no lock
synchronizing it against mtk_vcp_boot() and mtk_vcp_halt_and_reset():

CPU0                              CPU1
mtk_vcp_ready_rx()
  READ_ONCE(vcp->awaiting_ready)
  /* preempted */
                                  mtk_vcp_restart()
                                    mtk_vcp_boot()
                                      wait_for_completion_timeout() -> 0
                                      WRITE_ONCE(vcp->awaiting_ready, false)
                                    mtk_vcp_halt_and_reset()
                                      /* asserts VCP reset */
                                      WRITE_ONCE(vcp->tcm_size, 0)
  WRITE_ONCE(vcp->tcm_size, SZ_256K)  <-- stale READY overwrites reset state
  complete(&vcp->ready)

After this, the next mtk_vcp_vdec_open() or mtk_vcp_venc_open() sees
vcp->tcm_size =3D=3D SZ_256K and skips mtk_vcp_restart(), sending IPIs to a
halted VCP.

[ ... ]

> +static void mtk_vcp_unmap_boot_memory(void *data)
> +{
> +	struct mtk_vcp *vcp =3D data;
> +
> +	iommu_unmap(vcp->boot_domain, vcp->boot_iova, vcp->boot_size);
> +}

[Severity: Medium]
Should mtk_vcp_unmap_boot_memory() guard iommu_unmap() with
if (!vcp->dma_unsafe), matching mtk_vcp_free_dma()?

If mtk_vcp_stop() fails to halt and reset VCP during probe unwind or driver
unbind, unmapping the firmware loader, code, and DRAM IOVAs while the remote
core is still running causes live IOMMU translation faults or bus hangs.

[ ... ]

> +	node =3D of_parse_phandle(dev->of_node, "memory-region", 0);
> +	if (!node)
> +		node =3D of_find_compatible_node(NULL, NULL, "mediatek,me_vcp_reserved=
");
> +	if (!node)
> +		node =3D of_find_node_by_path("/reserved-memory/mblock-33-me_vcp_reser=
ved");

[Severity: Low]
Should these undocumented Devicetree fallbacks be removed in favor of
requiring memory-region?

Neither "mediatek,me_vcp_reserved" nor
"/reserved-memory/mblock-33-me_vcp_reserved" is documented in the bindings,
and drivers should not treat undocumented node names or paths as ABI.

[ ... ]

> +	ret =3D iommu_map(domain, loader, memory->base, memory->size,
> +			IOMMU_READ | IOMMU_WRITE, GFP_KERNEL);

[Severity: Medium]
Is it safe to call raw iommu_map() directly on the DMA-API-owned default
IOMMU domain?

mtk_vcp_driver does not set driver_managed_dma, so vcp->dev uses the default
domain.  Inserting unmanaged PTEs bypasses the DMA IOVA allocator, allowing
DMA allocations on vcp->dev (or other devices sharing the mtk_iommu
io_pgtable) to collide with or unmap live VCP boot memory.  In addition, if
the default domain is IOMMU_DOMAIN_IDENTITY (such as with
iommu.passthrough=3D1), iommu_map_nosync() hits WARN_ON_ONCE and fails probe
with -EINVAL.

[ ... ]

> +	vcp->boot_tcm =3D devm_kmalloc(dev, SZ_256K, GFP_KERNEL);
> +	if (!vcp->boot_tcm)
> +		return -ENOMEM;
> +	memcpy_fromio(vcp->boot_tcm, vcp->tcm, SZ_256K);

[Severity: Medium]
Can boot_tcm be allocated with kvmalloc() and freed via a devm action
instead of devm_kmalloc()?

devm_kmalloc() adds sizeof(struct devres) to SZ_256K, which pushes the
request past 256 KiB and rounds up to a 512 KiB physically contiguous
allocation (order 7 on 4 KiB pages), permanently wasting nearly 256 KiB of
RAM and risking allocation failures on fragmented systems even though
boot_tcm is only accessed by the CPU.

[ ... ]

> +static int mtk_vcp_link_vdec_engines(struct mtk_vcp *vcp)
> +{
> +	struct device *dev =3D vcp->dev;
> +	unsigned int i;
> +
> +	if (!IS_ENABLED(CONFIG_VIDEO_MEDIATEK_VCP) || !mtk_vcp_has_vdec(dev))
> +		return 0;

[Severity: Medium]
Does gating mtk_vcp_link_vdec_engines() on CONFIG_VIDEO_MEDIATEK_VCP break
core_larb power management in encoder-only or standalone VCP builds?

vcp->core_larb is only populated via mtk_vcp_link_larb() inside this
function.  When CONFIG_VIDEO_MEDIATEK_VCP is disabled (for example with
CONFIG_MTK_VCP and CONFIG_VIDEO_MEDIATEK_VCODEC enabled), vcp->core_larb
stays NULL, so mtk_vcp_probe() boots VCP without powering the SMI route and
skips the post-boot halt/reset, and mtk_vcp_venc_open() restarts VCP without
powering the core SMI route.

[ ... ]

> +	ret =3D mtk_vcp_link_vdec_engines(vcp);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "linking VDEC engines\n");

[Severity: High]
Should mtk_vcp_probe() also create device links to the mediatek,venc-hw
engines before registering the VENC child device?

mtk_vcp_venc_open() resolves each VENC engine via mtk_vcp_venc_engine_dev()
(which does an unlocked device_is_bound() check) and caches
dev_get_drvdata(engine_dev) without a NULL check.  Without device links,
unbinding mtk-vcp-venc-engine during an active session frees struct
mtk_vcp_venc_engine via devres while session->engines[i] remains dangling,
causing use-after-free on subsequent engine operations and close.  If unbind
races between device_is_bound() and dev_get_drvdata(), session->engines[i]
becomes NULL, causing a NULL pointer dereference and leaking the engine_dev
reference.

> diff --git a/include/linux/soc/mediatek/mtk-vcp.h b/include/linux/soc/med=
iatek/mtk-vcp.h
> new file mode 100644
> index 0000000000000..5ec58be968f53
> --- /dev/null
> +++ b/include/linux/soc/mediatek/mtk-vcp.h

[ ... ]

> +struct device *mtk_vcp_vdec_get_core(struct device *dev);

[ ... ]

> +struct device *mtk_vcp_venc_get_dma_dev(struct device *dev);

[Severity: Low]
Neither this header nor mtk-vcp.c documents that mtk_vcp_vdec_get_core() and
mtk_vcp_venc_get_dma_dev() return a reference-counted struct device pointer
that callers must release with put_device(), or an ERR_PTR() on error.
Adding kernel-doc comments would make the ownership contract explicit for
future callers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-vcp-=
v1-0-29d691be3039@yahoo.com?part=3D5
