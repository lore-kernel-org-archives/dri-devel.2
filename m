Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2036D606A32E
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:04:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JYHa09U4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7EB8110F1F2;
	Fri, 18 Dec 2026 14:04:07 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DF84610F1F2
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 14:04:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6237361EAE;
 Fri, 18 Dec 2026 14:04:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9D5B1F000DB;
 Fri, 18 Dec 2026 14:03:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797602640;
 bh=pIcZYE2yGtEqzwECihwplscL6jmHroLm4LgcRhI+NiI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=JYHa09U4DXLp2pPKepHlXeH4Ke2GmDClKKDEOIvIPeCZbeazprBkBzjN44gfUSiPe
 z4ZzPCWRGQMCz7at4Cyz6Q7JQ4k62D7jHaj2Uke4tUtwfiIwV85n8SdTnA62yR2G/j
 FzHbg7pwzb3jAmuZnyAZee7qZVBSUvC7+FgHCo9j9BQcKMPwfkIkIPFfTsCMEpaGKp
 0HNnY1w6lerOIkhGONqKl0v3EP6uWitoz6ndzuLSjzO3WK4EwP3RtqQVMzEWMvf+Ro
 ivoR/d+Q7hTkZE9HkTQvTVDMMTk1svBJhpSyUv5sOQBUdr11qZoHEV1wIj76YSfJ8V
 DQ56NlAAKGrsQ==
Message-ID: <sashiko-outbox-277853@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 04/20] drm/meson: Add RDMA channel hardware configuration
To: "Ao Xu" <ao.xu@amlogic.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 neil.armstrong@linaro.org
In-Reply-To: <20261218-meson-vpu-pipeline-v1-4-f693ed1dc1d9@amlogic.com>
References: <20261218-meson-vpu-pipeline-v1-0-f693ed1dc1d9@amlogic.com>
 <20261218-meson-vpu-pipeline-v1-4-f693ed1dc1d9@amlogic.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 14:03:59 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] drm/meson: raw trigger enum written as bitmask in
  meson_rdma_channel_config()
- [Medium] drm/meson: stale IRQ race across meson_rdma_irq() and channel
  stop/config
- [Medium] drm/meson: channel UAF in meson_rdma_irq() during channel
  unregister
- [Medium] drm/meson: meson_rdma_channel_stop() does not drain in-flight
  hardware DMA
- [Medium] drm/meson: unacknowledged IRQ status bits in meson_rdma_irq()
- [Medium] drm/meson: xa_destroy() on uninitialized reg_map in register
  error path
--

commit 171f871c318884292d541b529a86b3f63ceb2a59
Author: Ao Xu <ao.xu@amlogic.com>

drm/meson: Add RDMA channel hardware configuration

This commit adds channel group register descriptions and helpers to
configure trigger sources, transfer direction, address type, and DMA
buffer address registers for individual Meson RDMA channels, and
implements meson_rdma_channel_config() and meson_rdma_channel_stop().

> diff --git a/drivers/gpu/drm/meson/meson_rdma.c b/drivers/gpu/drm/meson/m=
eson_rdma.c
> index 1227ea4dc7ef4..915971659333b 100644
> --- a/drivers/gpu/drm/meson/meson_rdma.c
> +++ b/drivers/gpu/drm/meson/meson_rdma.c

[ ... ]

> @@ -347,6 +411,9 @@ int meson_rdma_manager_init(struct meson_drm *priv)
>  		return ret;
>  	rdma_dev->irq =3D ret;
> =20
> +	rdma_dev->groups =3D rdma_groups;
> +	rdma_dev->num_groups =3D ARRAY_SIZE(rdma_groups);

[Severity: Medium]
In commit "drm/meson: Add RDMA channel management", can
meson_rdma_channel_register() call xa_destroy() on an uninitialized
reg_map?

drivers/gpu/drm/meson/meson_rdma.c:meson_rdma_channel_register() {
    ...
	for (i =3D 0; i < RDMA_BUFFER_NUM; i++) {
		xa_init(&ch->buf[i].reg_map);
		ch->buf[i].entry =3D dma_alloc_coherent(rdma_dev->dev,
						      RDMA_BUFFER_SIZE,
						      &ch->buf[i].dma_addr,
						      GFP_KERNEL);
		if (!ch->buf[i].entry)
			goto err;
    ...
err:
	for (i =3D 0; i < RDMA_BUFFER_NUM; i++) {
		if (ch->buf[i].entry)
			dma_free_coherent(rdma_dev->dev, RDMA_BUFFER_SIZE,
					  ch->buf[i].entry,
					  ch->buf[i].dma_addr);
		xa_destroy(&ch->buf[i].reg_map);
	}
    ...
}

When dma_alloc_coherent() fails on i =3D=3D 0, the error path calls
xa_destroy(&ch->buf[1].reg_map) before xa_init() has initialized its
xa_lock, which triggers spinlock bad-magic or lockdep failures during
probe unwind.  Destroying only the buffers initialized up to the failing
index would avoid this.

[ ... ]

> +static void meson_rdma_set_trigger(struct meson_rdma_dev *rdma,
> +			     struct meson_rdma_channel *ch, u32 trig)
> +{
> +	const struct meson_rdma_channel_group *g;
> +	u32 idx, shift, mask, val;
> +
> +	g =3D meson_rdma_find_group(rdma, ch, true, false, false);
> +	if (!g)
> +		return;
> +
> +	idx =3D ch->id - g->first_chan;
> +
> +	shift =3D g->trig_shift + idx * g->trig_stride;
> +	mask =3D GENMASK(shift + g->trig_width - 1, shift);
> +
> +	val =3D readl(rdma->base + _REG(g->reg));
> +	val &=3D ~mask;
> +	val |=3D (trig << shift) & mask;
> +
> +	writel(val, rdma->base + _REG(g->reg));
> +}

[ ... ]

> +int meson_rdma_channel_config(struct meson_rdma_channel *ch,
> +			      enum meson_rdma_trigger_type trig,
> +			      bool write, bool addr_type)
> +{
> +	struct meson_rdma_dev *rdma_dev =3D ch->rdma_dev;
> +	struct meson_rdma_buf *buf;
> +	unsigned long flags, reg_flags;
> +	int ret =3D 0;
> +
> +	spin_lock_irqsave(&ch->lock, flags);
> +	if (ch->state !=3D RDMA_PENDING) {
> +		ret =3D -EBUSY;
> +		goto unlock;
> +	}
> +
> +	buf =3D &ch->buf[ch->pending];
> +	if (!buf->write_ptr) {
> +		ret =3D -EINVAL;
> +		goto unlock;
> +	}
> +
> +	/* Make coherent DMA descriptor stores visible before arming RDMA. */
> +	dma_wmb();
> +
> +	spin_lock_irqsave(&rdma_dev->reg_lock, reg_flags);
> +	meson_rdma_set_trigger(rdma_dev, ch, RDMA_ACCESS_TRIGGER_STOP);
> +	meson_rdma_set_rw(rdma_dev, ch, write);
> +	meson_rdma_set_addr_type(rdma_dev, ch, addr_type);
> +	meson_rdma_set_addr_reg(rdma_dev, ch, buf);
> +
> +	/* Publish buffer ownership and state before hardware can complete. */
> +	swap(ch->active, ch->pending);
> +	ch->state =3D RDMA_RUNNING;
> +	meson_rdma_set_trigger(rdma_dev, ch, trig);
> +	spin_unlock_irqrestore(&rdma_dev->reg_lock, reg_flags);
> +
> +unlock:
> +	spin_unlock_irqrestore(&ch->lock, flags);
> +	return ret;
> +}

[Severity: High]
Does meson_rdma_channel_config() write the raw enum meson_rdma_trigger_type
index into a hardware bitmask field?

enum meson_rdma_trigger_type defines 0-based indices 0..7
(MESON_RDMA_TRIGGER_VIU1_VSYNC is 0, MESON_RDMA_TRIGGER_VIU1_LINE_N_IRQ is
5), whereas RDMA_ACCESS_AUTO and RDMA_ACCESS_AUTO3 take a one-hot bitmask
(RDMA_ACCESS_TRIGGER_STOP is 0, RDMA_ACCESS_TRIGGER_VSYNC is 1,
RDMA_ACCESS_TRIGGER_LINE is 32).

Passing MESON_RDMA_TRIGGER_VIU1_VSYNC writes RDMA_ACCESS_TRIGGER_STOP while
leaving ch->state set to RDMA_RUNNING, so hardware never runs the transfer
or raises a completion IRQ, and every later meson_rdma_start() fails with
-EBUSY.  Other enum values program wrong or multiple trigger bits, and trig
is not range-checked.  Validating trig and passing BIT(trig) (or encoding
the enum values as bitmasks) would match the hardware register layout.

[Severity: Medium]
Can a stale RDMA_STATUS bit or an in-flight meson_rdma_irq() abort a newly
armed transfer?

meson_rdma_irq() snapshots RDMA_STATUS outside ch->lock and rdma->reg_lock,
then acquires ch->lock and unconditionally stops and completes the channel
without re-checking RDMA_STATUS or a transfer generation:

CPU0                                CPU1
meson_rdma_irq()
  readl(RDMA_STATUS) -> ch_mask
                                    meson_rdma_channel_stop(ch)
                                      ch->state =3D RDMA_IDLE
                                    meson_rdma_start(ch)
                                    meson_rdma_channel_config(ch, ...)
                                      ch->state =3D RDMA_RUNNING
                                      arm transfer 2
  spin_lock_irqsave(&ch->lock)
  meson_rdma_channel_stop_locked(ch)  <-- aborts transfer 2
  ch->state =3D RDMA_IDLE
  done_cb(cb_data)

Independently, meson_rdma_channel_config() disables the trigger with
RDMA_ACCESS_TRIGGER_STOP but never clears BIT(24 + ch->id) in RDMA_CTRL
before arming, so a late completion bit latched after
meson_rdma_channel_stop() will immediately trigger meson_rdma_irq() against
the new transfer.  Either case drops the queued VPU register writes and
invokes done_cb() prematurely.

> +static void meson_rdma_channel_stop_locked(struct meson_rdma_channel *ch)
> +{
> +	struct meson_rdma_dev *rdma_dev =3D ch->rdma_dev;
> +	unsigned long flags;
> +
> +	spin_lock_irqsave(&rdma_dev->reg_lock, flags);
> +	meson_rdma_set_trigger(rdma_dev, ch, RDMA_ACCESS_TRIGGER_STOP);
> +	writel_bits_relaxed(BIT(24 + ch->id), BIT(24 + ch->id),
> +			    rdma_dev->base + _REG(RDMA_CTRL));
> +	spin_unlock_irqrestore(&rdma_dev->reg_lock, flags);
> +}
> +
>  void meson_rdma_channel_stop(struct meson_rdma_channel *ch)
>  {
> +	unsigned long flags;
> +
> +	spin_lock_irqsave(&ch->lock, flags);
> +	meson_rdma_channel_stop_locked(ch);
> +	ch->state =3D RDMA_IDLE;
> +	spin_unlock_irqrestore(&ch->lock, flags);
>  }

[Severity: Medium]
Can meson_rdma_channel_stop() return while an already-triggered hardware
DMA burst is still running?

meson_rdma_channel_stop_locked() blocks future triggers and clears any
currently latched IRQ status bit, but it does not wait for an active AHB
DMA burst on channel ch to finish.  When meson_rdma_channel_unregister()
calls meson_rdma_channel_stop() followed by synchronize_irq() and
dma_free_coherent(), the coherent descriptor buffers can be freed while the
RDMA engine is still reading from them.

[Severity: Medium]
In commit "drm/meson: Add RDMA channel management", can
meson_rdma_channel_unregister() free ch while meson_rdma_irq() is still
using it?

meson_rdma_channel_unregister() calls synchronize_irq() before clearing
rdma_dev->channels[ch->id] and channel_bitmap, with no further IRQ
synchronization before kfree(ch).  Because meson_rdma_irq() is registered
with IRQF_SHARED and reads rdma->channels[id] locklessly, an interrupt
arriving in that window can still dereference ch:

CPU0                                CPU1
meson_rdma_channel_unregister(ch)
  meson_rdma_channel_stop(ch)
  synchronize_irq(rdma_dev->irq)
                                    meson_rdma_irq()
                                      test_bit(id, channel_bitmap)
                                      ch =3D rdma->channels[id]
  rdma_dev->channels[ch->id] =3D NULL
  clear_bit(ch->id, channel_bitmap)
  kfree(ch)
                                      spin_lock_irqsave(&ch->lock)
                                        <-- use-after-free

Clearing rdma_dev->channels[ch->id] with WRITE_ONCE() before
synchronize_irq(), paired with READ_ONCE() in meson_rdma_irq(), would close
this window.

[Severity: Medium]
In commit "drm/meson: Add RDMA channel management", does meson_rdma_irq()
leave RDMA_STATUS bits latched for channel 0 or unregistered channels while
returning IRQ_HANDLED?

When !test_bit(id, rdma->channel_bitmap) or !rdma->channels[id] (which
covers reserved channel 0 as well as a channel unregistered while a burst
was in flight), meson_rdma_irq() skips the iteration without clearing
BIT(24 + id) in RDMA_CTRL and still returns IRQ_HANDLED at the end.  On an
edge-triggered combined RDMA interrupt, a permanently latched status bit
can prevent further rising edges and stall completion interrupts for other
channels, while returning IRQ_HANDLED suppresses spurious-IRQ detection on
the IRQF_SHARED line.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-meson-vpu-=
pipeline-v1-0-f693ed1dc1d9@amlogic.com?part=3D4
