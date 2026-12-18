Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F421606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:04:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hI8/TnYm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BA7FC10F217;
	Fri, 18 Dec 2026 14:04:01 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7F74210F217
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 14:03:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9B92361942;
 Fri, 18 Dec 2026 14:03:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A2C71F000DB;
 Fri, 18 Dec 2026 14:03:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797602634;
 bh=JiUEkq8yRasa2gD1VPXuNWpElYw9FEK/3Hu1Tof4hhc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=hI8/TnYmsMmmqxCo/CYMb9XPJrs/inQr6WKRwzpoPtARcpNUQp9VVvqbnrC8GApNe
 zdt3HhpZayjU4zSvOhF1DAIEixwO6Qd56sXCaMtxmS4Uhv9e/T7yFyhvfE6NYF6sPo
 Qnv2Qsh6NRCHTFSpOTNTt0puFoKXCxs3o4W3a1kBGpBhUBj3EKrR8fTnyrjV1fPFZF
 zB84UfPs/6HjIBrsKNollPgMAIc5D7dzhGxcNzZRJHRldowSgby+okatze+XU74XVM
 WdBPCOCv5p7HhCfUseIGKaTK9WwIpZBY9PBKIdIpo+AX+bsPbLs/QlV5jv30g15u5/
 IRxmwNKHkIGoQ==
Message-ID: <sashiko-outbox-277851@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 03/20] drm/meson: Add RDMA register buffer management
To: "Ao Xu" <ao.xu@amlogic.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 neil.armstrong@linaro.org
In-Reply-To: <20261218-meson-vpu-pipeline-v1-3-f693ed1dc1d9@amlogic.com>
References: <20261218-meson-vpu-pipeline-v1-0-f693ed1dc1d9@amlogic.com>
 <20261218-meson-vpu-pipeline-v1-3-f693ed1dc1d9@amlogic.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 14:03:53 +0000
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

Thank you for your contribution! Sashiko AI review found 13 potential
issues to consider:
- [High] drm/meson: meson_rdma_start() and 3-state enum block double
  buffering
- [High] drm/meson: IRQ lock inversion between ch->lock and reg_map
  xa_lock
- [High] drm/meson: in-place overwrite in meson_rdma_write_register()
  reorders writes
- [High] drm/meson: meson_rdma_irq() calls undefined
  meson_rdma_channel_stop_locked()
- [Medium] drm/meson: RDMA buffer accessors omit ch->state =3D=3D
  RDMA_PENDING check
- [Medium] drm/meson: cached read fallback and RMW write elision drop
  RDMA updates
- [Medium] drm/meson: per-frame xa_destroy() under irqsave spinlock adds
  RCU/slab churn
- [Medium] drm/meson: xa_destroy() on uninit reg_map in
  meson_rdma_channel_register()
- [Medium] drm/meson: UAF in meson_rdma_channel_unregister() vs
  meson_rdma_irq()
- [Low] drm/meson: meson_rdma_buf_reset() re-initializes live xarray
  with xa_init()
- [Low] drm/meson: undocumented locking contract on new RDMA buffer
  accessors
- [Low] drm/meson: missing little-endian conversions for RDMA DMA
  descriptors
- [Low] drm/meson: inconsistent arg order and missing docs in new RDMA
  buffer APIs
--

commit 55df2e22b33e6a286209c2d3756919d184efebb2
Author: Ao Xu <ao.xu@amlogic.com>

drm/meson: Add RDMA register buffer management

This commit adds double-buffered DMA register buffer management for RDMA
channels, using an xarray to map registers to buffer entries and exposing
APIs to start a channel and append, update, or read cached register values.

> diff --git a/drivers/gpu/drm/meson/meson_rdma.c b/drivers/gpu/drm/meson/m=
eson_rdma.c
> index 853df0aea9f67..1227ea4dc7ef4 100644
> --- a/drivers/gpu/drm/meson/meson_rdma.c
> +++ b/drivers/gpu/drm/meson/meson_rdma.c
> @@ -73,6 +73,116 @@ struct meson_rdma_dev {
>  	struct meson_rdma_channel *channels[MAX_RDMA_CHANNELS];
>  	DECLARE_BITMAP(channel_bitmap, MAX_RDMA_CHANNELS);
>  };
> +
> +static void meson_rdma_buf_reset(struct meson_rdma_buf *buf)
> +{
> +	buf->write_ptr =3D 0;
> +	xa_destroy(&buf->reg_map);
> +	xa_init(&buf->reg_map);
> +}

[Severity: Low]
Is the xa_init() call needed after xa_destroy()?

meson_rdma_channel_register() already initializes buf[i].reg_map once, and
xa_destroy() leaves the xarray empty and ready for reuse.  Calling xa_init()
again on every frame re-initializes buf->reg_map.xa_lock via
spin_lock_init(), resets xa_flags to 0, and clears xa_head without RCU.

> +
> +static struct meson_rdma_buf *meson_rdma_pending(struct meson_rdma_chann=
el *chan)
> +{
> +	return &chan->buf[chan->pending];
> +}
> +
> +int meson_rdma_start(struct meson_rdma_channel *ch)
> +{
> +	unsigned long flags;
> +
> +	spin_lock_irqsave(&ch->lock, flags);
> +	if (ch->state !=3D RDMA_IDLE) {
> +		spin_unlock_irqrestore(&ch->lock, flags);
> +		return -EBUSY;
> +	}
> +
> +	meson_rdma_buf_reset(&ch->buf[ch->pending]);
> +	ch->state =3D RDMA_PENDING;
> +	spin_unlock_irqrestore(&ch->lock, flags);
> +
> +	return 0;
> +}

[Severity: High]
Does rejecting non-RDMA_IDLE states here prevent double buffering?

The commit message describes preparing register commands in the pending
buffer while hardware consumes the active buffer, but meson_rdma_start()
returns -EBUSY whenever ch->state is RDMA_RUNNING.  Overlapping commits
while the channel is armed fail with -EBUSY and drop display register
updates.

The single 3-state enum ch->state also cannot represent both states at once,
because meson_rdma_irq() requires ch->state =3D=3D RDMA_RUNNING before movi=
ng
back to RDMA_IDLE and invoking done_cb:

drivers/gpu/drm/meson/meson_rdma.c:meson_rdma_irq() {
	...
		if (ch->state =3D=3D RDMA_RUNNING) {
			ch->state =3D RDMA_IDLE;
			done_cb =3D ch->done_cb;
			cb_data =3D ch->cb_data;
		}
	...
}

Active hardware execution and pending buffer preparation need to be tracked
separately to support the double-buffered workflow.

[Severity: Medium]
Can running meson_rdma_buf_reset() under spin_lock_irqsave(&ch->lock, flags)
cause avoidable IRQ latency and per-frame slab/RCU churn?

On every frame commit, xa_destroy() walks the radix tree under a nested
irqsave lock and queues call_rcu() for every xa_node, holding off interrupts
and contending with meson_rdma_irq().  meson_rdma_append_register() then
allocates fresh 576-byte xa_node objects via GFP_ATOMIC on the next frame.

Since moving ch->state to RDMA_PENDING already excludes concurrent starts
and meson_rdma_irq() does not touch buf[ch->pending], resetting outside
ch->lock and reusing a preallocated or generation-tagged lookup table would
avoid the per-frame RCU and GFP_ATOMIC churn.

> +
> +int meson_rdma_append_register(struct meson_rdma_channel *ch, u32 reg, u=
32 val)
> +{
> +	struct meson_rdma_buf *buf;
> +	struct rdma_entry *entry;
> +	unsigned long index;
> +	void *xa_entry;
> +
> +	buf =3D meson_rdma_pending(ch);
> +	if (buf->write_ptr >=3D buf->max_entries)
> +		return -ENOMEM;
> +	index =3D buf->write_ptr++;
> +
> +	entry =3D &buf->entry[index];
> +	entry->reg =3D reg;
> +	entry->val =3D val;
> +
> +	xa_entry =3D xa_store(&buf->reg_map, reg, xa_mk_value(index), GFP_ATOMI=
C);
> +	if (xa_is_err(xa_entry)) {
> +		memset(entry, 0, sizeof(*entry));
> +		buf->write_ptr--;
> +		return xa_err(xa_entry);
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
Should the buffer accessors verify that ch->state =3D=3D RDMA_PENDING?

None of meson_rdma_append_register(), meson_rdma_write_register(),
meson_rdma_cached_read(), or meson_rdma_write_register_bits() check
ch->state.  Because buf[ch->pending] is only reset in meson_rdma_start(),
writes performed while RDMA_IDLE or after meson_rdma_start() returns -EBUSY
silently accumulate on stale entries and are wiped on the next start, while
meson_rdma_cached_read() returns stale values from a prior cycle instead of
reading hardware.

[Severity: Low]
What serializes concurrent calls to the four new register buffer APIs?

struct meson_rdma_channel is opaque to callers, and sibling functions such
as meson_rdma_start() acquire ch->lock, yet meson_rdma_append_register(),
meson_rdma_write_register(), meson_rdma_cached_read(), and
meson_rdma_write_register_bits() neither take ch->lock nor document a
caller-side serialization requirement.  Concurrent callers on the same
channel would race on write_ptr >=3D max_entries into an out-of-bounds write
and corrupt xa_store() error rollback.

[Severity: Low]
Should struct rdma_entry use __le32 with cpu_to_le32() and le32_to_cpu()?

buf->entry is DMA-coherent memory read directly by the little-endian RDMA
engine, and DRM_MESON allows big-endian ARM/ARM64 builds.  Writing host
endian u32 values directly into entry->reg and entry->val here (and in
meson_rdma_write_register() / meson_rdma_cached_read()) would send
byte-swapped addresses and values to the hardware on big-endian kernels.

[Severity: High]
Does calling plain xa_store() here create an IRQ lock inversion with
ch->lock?

meson_rdma_irq() acquires ch->lock in hardirq context, meson_rdma_start()
nests buf->reg_map.xa_lock inside ch->lock via xa_destroy(), and
meson_rdma_append_register() acquires xa_lock with IRQs enabled through
xa_store():

CPU0                              CPU1
----                              ----
meson_rdma_append_register()
  xa_store(&buf->reg_map, ...)
    lock(&xa->xa_lock)
                                  meson_rdma_start()
                                    lock(&ch->lock)
                                    xa_destroy(&buf->reg_map)
                                      lock(&xa->xa_lock)
  <hardirq>
    meson_rdma_irq()
      lock(&ch->lock)

 *** DEADLOCK ***

This triggers a lockdep IN-HARDIRQ-W -> HARDIRQ-ON-W splat on the first
RDMA completion IRQ and deadlocks if meson_rdma_irq() or done_cb runs while
xa_store() holds xa_lock.  Moving meson_rdma_buf_reset() outside ch->lock
or using XA_FLAGS_LOCK_IRQ with xa_lock_irqsave() / __xa_store() avoids the
inversion.

> +
> +int meson_rdma_write_register(struct meson_rdma_channel *ch, u32 reg, u3=
2 val)
> +{
> +	struct meson_rdma_buf *buf;
> +	struct rdma_entry *entry;
> +	unsigned long index;
> +	void *xa_entry;
> +
> +	buf =3D meson_rdma_pending(ch);
> +	xa_entry =3D xa_load(&buf->reg_map, reg);
> +	if (xa_entry) {
> +		index =3D xa_to_value(xa_entry);
> +		entry =3D &buf->entry[index];
> +		entry->val =3D val;
> +		return 0;
> +	}
> +
> +	return meson_rdma_append_register(ch, reg, val);
> +}

[Severity: High]
Can overwriting buf->entry[index].val in place reorder hardware register
writes and drop earlier values?

Because the RDMA engine replays buf->entry sequentially, updating an
existing slot moves the later write ahead of every intervening register
write and erases the earlier value.  That breaks sequences that write the
same register more than once, such as toggling VIU_SW_RESET for a reset
pulse or updating a scaler coefficient index register after appending
coefficients.

Recording explicitly appended entries from meson_rdma_append_register() in
buf->reg_map also allows later meson_rdma_write_register() or
meson_rdma_write_register_bits() calls to clobber them in place.

> +
> +u32 meson_rdma_cached_read(struct meson_rdma_channel *ch, u32 reg)
> +{
> +	struct meson_rdma_buf *buf;
> +	struct rdma_entry *entry;
> +	unsigned long index;
> +	void *xa_entry;
> +	struct meson_rdma_dev *rdma_dev;
> +
> +	buf =3D meson_rdma_pending(ch);
> +	rdma_dev =3D ch->rdma_dev;
> +
> +	xa_entry =3D xa_load(&buf->reg_map, reg);
> +	if (xa_entry) {
> +		index =3D xa_to_value(xa_entry);
> +		entry =3D &buf->entry[index];
> +		return entry->val;
> +	}
> +
> +	return readl(rdma_dev->base + _REG(reg));
> +}
> +
> +int meson_rdma_write_register_bits(struct meson_rdma_channel *ch, u32 ma=
sk, u32 val, u32 reg)
> +{
> +	u32 old;
> +	u32 new;
> +
> +	old =3D meson_rdma_cached_read(ch, reg);
> +	new =3D (old & ~mask) | (val & mask);
> +
> +	if (new =3D=3D old)
> +		return 0;
> +
> +	return meson_rdma_write_register(ch, reg, new);
> +}
> +
>  /*
>   * Channel allocation only happens during driver
>   * initialization and is not expected to be called

[Severity: Medium]
Can falling back to live MMIO readl() and eliding new =3D=3D old drop RDMA
updates?

meson_rdma_cached_read() only checks buf[ch->pending] and ignores queued
writes in buf[ch->active] (or other channels) that have not yet executed on
the hardware trigger.  If buf[ch->active] sets a bit that is still 0 in
hardware and buf[ch->pending] clears it back to 0, meson_rdma_cached_read()
reads 0 from MMIO, sees new =3D=3D old, and skips queuing the write, leaving
the bit stuck at 1 after VSYNC.

Even on an idle channel, skipping writes when new =3D=3D old breaks W1C,
strobe, and write-only registers whose readback matches the target bits,
unlike writel_bits_relaxed() which always writes.

[Severity: Medium]
In meson_rdma_channel_register() (introduced in commit "drm/meson: Add RDMA
channel management"), can the error unwind call xa_destroy() on an
uninitialized reg_map?

drivers/gpu/drm/meson/meson_rdma.c:meson_rdma_channel_register() {
	for (i =3D 0; i < RDMA_BUFFER_NUM; i++) {
		xa_init(&ch->buf[i].reg_map);
		ch->buf[i].entry =3D dma_alloc_coherent(...);
		if (!ch->buf[i].entry)
			goto err;
		...
	}
	...
err:
	for (i =3D 0; i < RDMA_BUFFER_NUM; i++) {
		if (ch->buf[i].entry)
			dma_free_coherent(...);
		xa_destroy(&ch->buf[i].reg_map);
	}
}

If dma_alloc_coherent() fails for i =3D=3D 0, ch->buf[1].reg_map has never =
been
passed to xa_init(), so xa_destroy() locks a zero-filled spinlock and
triggers DEBUG_SPINLOCK/lockdep warnings or a crash on PREEMPT_RT.

[Severity: Medium]
In meson_rdma_channel_unregister() (introduced in commit "drm/meson: Add
RDMA channel management"), can meson_rdma_irq() dereference ch after
kfree(ch)?

synchronize_irq() runs before rdma_dev->channels[ch->id] and channel_bitmap
are cleared, so a shared or in-flight interrupt on another CPU can still
load ch after synchronize_irq() returns:

CPU0                              CPU1
meson_rdma_channel_unregister()
  meson_rdma_channel_stop(ch)
  synchronize_irq(rdma_dev->irq)
                                  meson_rdma_irq()
                                    test_bit(id, channel_bitmap)
                                    ch =3D rdma->channels[id]
  rdma_dev->channels[ch->id] =3D NULL
  clear_bit(ch->id, channel_bitmap)
  kfree(ch)
                                    spin_lock_irqsave(&ch->lock, ...)
                                      <-- use-after-free

Clearing rdma_dev->channels[ch->id] and channel_bitmap before calling
synchronize_irq() would prevent meson_rdma_irq() from observing a channel
that is about to be freed.

[Severity: High]
Does drivers/gpu/drm/meson/meson_rdma.c still fail to compile at this
commit?

meson_rdma_irq() calls meson_rdma_channel_stop_locked(ch), which was
introduced without a declaration or definition in commit "drm/meson: Add
RDMA channel management" and is not added until commit "drm/meson: Add RDMA
channel hardware configuration", breaking git bisect across this commit.

> diff --git a/drivers/gpu/drm/meson/meson_rdma.h b/drivers/gpu/drm/meson/m=
eson_rdma.h
> index ffcf720ac7188..29ae089bde5c1 100644
> --- a/drivers/gpu/drm/meson/meson_rdma.h
> +++ b/drivers/gpu/drm/meson/meson_rdma.h
> @@ -32,6 +32,7 @@ void meson_rdma_stop(struct meson_drm *priv);
>  void meson_rdma_writel_sync(struct meson_drm *priv, uint32_t val, uint32=
_t reg);
>  void meson_rdma_flush(struct meson_drm *priv);
> =20
> +int meson_rdma_start(struct meson_rdma_channel *ch);
>  void meson_rdma_channel_stop(struct meson_rdma_channel *ch);
> =20
>  void meson_rdma_channel_set_callback(struct meson_rdma_channel *ch,
> @@ -41,4 +42,9 @@ void meson_rdma_channel_unregister(struct meson_rdma_ch=
annel *ch);
>  int meson_rdma_manager_init(struct meson_drm *priv);
>  void meson_rdma_manager_remove(struct meson_drm *priv);
> =20
> +int meson_rdma_append_register(struct meson_rdma_channel *ch, u32 reg, u=
32 val);
> +int meson_rdma_write_register(struct meson_rdma_channel *ch, u32 reg, u3=
2 val);
> +u32 meson_rdma_cached_read(struct meson_rdma_channel *ch, u32 reg);
> +int meson_rdma_write_register_bits(struct meson_rdma_channel *ch, u32 ma=
sk, u32 val, u32 reg);
> +
>  #endif /* __MESON_RDMA_H */

[Severity: Low]
Should meson_rdma_write_register_bits() take reg as its second argument to
match the sibling functions?

meson_rdma_append_register(), meson_rdma_write_register(), and
meson_rdma_cached_read() all take (ch, reg, ...), while
meson_rdma_write_register_bits() takes (ch, mask, val, reg).  Because mask,
val, and reg are all u32, transposing them compiles without warning and
silently accesses the wrong register.

In addition, meson_rdma_start() omits the channel_ prefix used by
meson_rdma_channel_stop(), and none of the five new public functions
document their locking, state-machine, or GFP_ATOMIC allocation contracts.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-meson-vpu-=
pipeline-v1-0-f693ed1dc1d9@amlogic.com?part=3D3
