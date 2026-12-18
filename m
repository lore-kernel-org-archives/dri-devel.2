Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00092606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 08:23:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WFO6hzeK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 52E4510EDF1;
	Fri, 18 Dec 2026 08:23:16 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 090F61128A8
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 08:23:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E736A43BAB;
 Fri, 18 Dec 2026 08:23:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82F331F000DA;
 Fri, 18 Dec 2026 08:23:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797582184;
 bh=eudCgZ/6Lk3QJZvavIByUFaI4ge8hBNWakAHQwYRwrk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=WFO6hzeKvN5nMLGEabRJs4RpvrCXVY0gopDvJxUvHM3RvO3oQHKaFPhAfRxmHDs59
 ea6XX0hPWk7jKSqxKivy7VH1QNoGaGlfKPjEiN9VD8gfj91HBRWEzCbWmZDl3TMdoD
 vJUvFWaRSAiix98wtdxF937HtHJOseUB0ULPqMcj5aXJ/fNZ/AZFyIWPJXqJk2ROO3
 WfxJQoHG/zO1tI//KojOByb3ZKb6fHG4ocjFh1qJrwYfruNrc2a8zgRMDBiLVqIKh1
 jFjU8HN8rINvT1YU1mGphy0p1tO9MZY6ELW1VBGBCzjVMSQMnI4oIJRC3o7kGeNjHy
 fg6OlmiYz4+5Q==
Message-ID: <sashiko-outbox-276985@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/5] drm/meson: Add RDMA channel hardware configuration
To: "Ao Xu" <ao.xu@amlogic.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 neil.armstrong@linaro.org
In-Reply-To: <20261218-meson-rdma-v1-4-274311e2dcf7@amlogic.com>
References: <20261218-meson-rdma-v1-0-274311e2dcf7@amlogic.com>
 <20261218-meson-rdma-v1-4-274311e2dcf7@amlogic.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 08:23:04 +0000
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

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] drm/meson: meson_rdma_channel_config() writes trigger indices
  as bitmasks
- [Medium] drm/meson: meson_rdma_channel_config() leaves stale channel
  IRQ pending
- [Medium] drm/meson: TOCTOU race in meson_rdma_irq() aborts newly armed
  transfers
- [Medium] drm/meson: meson_rdma_channel_stop() fails to quiesce
  in-flight DMA
- [Medium] drm/meson: UAF of channel in meson_rdma_irq() during channel
  unregister
- [Medium] drm/meson: meson_rdma_channel_register() destroys
  uninitialized xarray
- [Medium] drm/meson: HARDIRQ-safe to unsafe lock inversion on
  buf->reg_map.xa_lock
- [Low] drm/meson: missing release/acquire ordering on channels[id]
  publication
--

commit f0ddb5b29225c33096c58c2e1619efce61ed71d8
Author: Ao Xu <ao.xu@amlogic.com>

drm/meson: Add RDMA channel hardware configuration

This commit adds channel group register descriptions and hardware
configuration helpers for individual Meson RDMA channels, along with
APIs to arm and stop channel transfers.

> diff --git a/drivers/gpu/drm/meson/meson_rdma.c b/drivers/gpu/drm/meson/m=
eson_rdma.c
> index 1227ea4dc7ef4..915971659333b 100644
> --- a/drivers/gpu/drm/meson/meson_rdma.c
> +++ b/drivers/gpu/drm/meson/meson_rdma.c
> @@ -72,8 +72,72 @@ struct meson_rdma_dev {
[ ... ]
> +static void meson_rdma_channel_stop_locked(struct meson_rdma_channel *ch=
);
> +
>  static void meson_rdma_buf_reset(struct meson_rdma_buf *buf)

[Severity: Medium]
In commit "drm/meson: Add RDMA register buffer management", does calling
meson_rdma_buf_reset() under ch->lock create a hardirq lock inversion on
buf->reg_map.xa_lock?

meson_rdma_irq() acquires ch->lock in hardirq context, while
meson_rdma_start() calls meson_rdma_buf_reset() -> xa_destroy() under
ch->lock, establishing ch->lock -> buf->reg_map.xa_lock.  Meanwhile
meson_rdma_append_register() calls xa_store(), which takes xa_lock with
IRQs enabled.

Once a channel cycles through a buffer swap, lockdep will report an
inconsistent {IN-HARDIRQ-W} -> {HARDIRQ-ON-W} usage, and any IRQ-context
caller of meson_rdma_start() (such as done_cb) can self-deadlock against
an interrupted xa_store().  Either move meson_rdma_buf_reset() outside
ch->lock, or initialize reg_map with XA_FLAGS_LOCK_IRQ and update it via
xa_lock_irqsave() and __xa_store().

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
xarray if the first dma_alloc_coherent() fails?

xa_init(&ch->buf[i].reg_map) runs inside the allocation loop, so a
failure on i =3D=3D 0 jumps to err: before ch->buf[1].reg_map is initialize=
d,
and the error loop calls xa_destroy() on all RDMA_BUFFER_NUM entries.
Because xa_destroy() locks xa->xa_lock, this triggers spinlock debug and
lockdep errors (and can corrupt state on PREEMPT_RT).  Initializing all
reg_map xarrays before the allocation loop, or only destroying entries
that were initialized, avoids this.

[Severity: Low]
In commit "drm/meson: Add RDMA channel management", does
meson_rdma_channel_register() need release/acquire ordering when
publishing rdma_dev->channels[id]?

meson_rdma_manager_init() registers meson_rdma_irq() before channels are
allocated, and meson_rdma_channel_register() writes
rdma_dev->channels[id] =3D ch with a plain store while meson_rdma_irq()
reads it without synchronization before taking ch->lock.  On weakly
ordered ARM64 SoCs, the IRQ handler could observe ch before ch->lock,
ch->id, and ch->rdma_dev are visible; pairing smp_store_release() with
smp_load_acquire() prevents that.

[ ... ]

> @@ -379,8 +446,180 @@ void meson_rdma_manager_remove(struct meson_drm *pr=
iv)
>  	priv->rdma_dev =3D NULL;
>  }

[Severity: Medium]
In commit "drm/meson: Add RDMA channel management", can meson_rdma_irq()
hit a use-after-free on ch during meson_rdma_channel_unregister()?

meson_rdma_manager_remove() unregisters all channels before
devm_free_irq(), so the shared IRQ handler remains active while
meson_rdma_channel_unregister() runs synchronize_irq() before clearing
rdma_dev->channels[ch->id]:

CPU0                              CPU1
meson_rdma_channel_unregister()
  meson_rdma_channel_stop(ch)
  synchronize_irq(rdma_dev->irq)
                                  meson_rdma_irq()
                                    ch =3D rdma->channels[id]
  rdma_dev->channels[ch->id] =3D NULL
  kfree(ch)
                                    spin_lock_irqsave(&ch->lock, ...)
                                      <-- use-after-free

Unpublishing rdma_dev->channels[ch->id] before synchronize_irq() ensures
no IRQ handler still holds ch when it is freed.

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

[Severity: Medium]
Should meson_rdma_channel_config() also clear any stale pending IRQ bit
for ch in RDMA_CTRL before arming the new transfer?

If a previously stopped transfer finished in hardware and latched its
status bit in RDMA_STATUS before meson_rdma_irq() ran, leaving
BIT(24 + ch->id) pending lets meson_rdma_irq() immediately abort the
newly armed transfer, reset ch->state to RDMA_IDLE, and spuriously call
done_cb().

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
Does this pass an enum index where meson_rdma_set_trigger() expects a
hardware trigger bitmask?

In meson_registers.h, the 8-bit trigger field uses a one-hot mask
(RDMA_ACCESS_TRIGGER_STOP is 0, RDMA_ACCESS_TRIGGER_VSYNC is 1,
RDMA_ACCESS_TRIGGER_LINE is 32), whereas enum meson_rdma_trigger_type
defines sequential indices 0..7 starting with
MESON_RDMA_TRIGGER_VIU1_VSYNC =3D 0.  Passing MESON_RDMA_TRIGGER_VIU1_VSYNC
writes 0 (STOP) after setting ch->state =3D RDMA_RUNNING, permanently
wedging the channel so it never completes and later meson_rdma_start()
calls fail with -EBUSY.

Either encode the hardware bitmasks directly in
enum meson_rdma_trigger_type, or validate that trig is in 0..7 and pass
BIT(trig) to meson_rdma_set_trigger().

> +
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

[Severity: Medium]
Does meson_rdma_channel_stop_locked() fail to wait for an already-started
RDMA DMA burst to finish?

Writing RDMA_ACCESS_TRIGGER_STOP only prevents future triggers from
starting a transfer, and meson_rdma_channel_stop() returns immediately
with ch->state =3D RDMA_IDLE.  When meson_rdma_channel_unregister() then
calls synchronize_irq() and dma_free_coherent(), an in-flight AHB DMA
burst can still access ch->buf[ch->active].dma_addr, causing a DMA
use-after-free; when that burst later finishes, meson_rdma_irq() also
skips clearing BIT(24 + id) because rdma_dev->channels[ch->id] is already
NULL.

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
Can a delayed meson_rdma_irq() abort a newly armed transfer because
RDMA_STATUS is read outside ch->lock?

CPU0                              CPU1
                                  meson_rdma_irq()
                                    status =3D readl(RDMA_STATUS)
                                    /* bit for ch->id set from xfer 1 */
meson_rdma_channel_stop(ch)
meson_rdma_start(ch)
...
meson_rdma_channel_config(ch, ...)
  ch->state =3D RDMA_RUNNING
  meson_rdma_set_trigger(...)
                                    spin_lock_irqsave(&ch->lock, ...)
                                    meson_rdma_channel_stop_locked(ch)
                                      <-- aborts xfer 2
                                    ch->state =3D RDMA_IDLE
                                    done_cb(cb_data)

Because meson_rdma_irq() never re-checks RDMA_STATUS under ch->lock and
rdma_dev->reg_lock, it acts on the stale snapshot, drops transfer 2, and
spuriously invokes done_cb().  Re-checking the channel's status bit under
lock (or tracking a transfer generation counter) would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-meson-rdma=
-v1-0-274311e2dcf7@amlogic.com?part=3D4
