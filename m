Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BE4A606A32F
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 08:23:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GytaNCOy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7B7B01128A8;
	Fri, 18 Dec 2026 08:23:10 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5C1ED10EDF1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 08:23:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2BEA942F4D;
 Fri, 18 Dec 2026 08:23:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7D991F000D9;
 Fri, 18 Dec 2026 08:23:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797582184;
 bh=xeQoEHDICpqcDU9s0Lg2ZYpLa0itqUDVqD7Ggen3Zxg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=GytaNCOyqZNIyikJtDb2LbwBK8mJ1NtY6uOltVDx++tKz2X66eDtSWCTuNvjNxIaI
 Ns/V7PVoR+XZBCh+RGvuVSSXcPOsjlIERxuC9cYfpvqit92mYm/JAGOnnNX/n7v0/T
 aFt/RA/CelpOoHUKEleHvy9iBbrgIRZJndEv1Ml2jERXykTRXwpvkGC4+SlGqn7t4s
 8lKWpj5+rk5Wo2j8TravSnXIfQLnLJfzXVh+gvq51xIae8tjJo9QGCoiJcj9dvsjNX
 LVjiJYA45Ac+nReZxAGuiKN1eS6qXmXXdsjVyguuaaFgP/Hl9X4dCKogBGWYzsn6VY
 djCvf303kc7mw==
Message-ID: <sashiko-outbox-276984@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/5] drm/meson: Add RDMA register buffer management
To: "Ao Xu" <ao.xu@amlogic.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 neil.armstrong@linaro.org
In-Reply-To: <20261218-meson-rdma-v1-3-274311e2dcf7@amlogic.com>
References: <20261218-meson-rdma-v1-0-274311e2dcf7@amlogic.com>
 <20261218-meson-rdma-v1-3-274311e2dcf7@amlogic.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 08:23:03 +0000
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

Thank you for your contribution! Sashiko AI review found 16 potential
issues to consider:
- [High] drm/meson: meson_rdma_irq() calls undefined
  meson_rdma_channel_stop_locked()
- [Medium] drm/meson: meson_rdma_start() blocks double-buffering while
  RDMA_RUNNING
- [Medium] drm/meson: meson_rdma_cached_read() ignores active buffer and
  drops RMW bits
- [Medium] drm/meson: meson_rdma_write_register() reorders writes and
  clobbers appends
- [Medium] drm/meson: unlocked RDMA register accessors allow OOB write
  and reset races
- [Medium] drm/meson: meson_rdma_buf_reset() reinitializes xa_lock via
  extra xa_init()
- [Medium] drm/meson: IRQ-unsafe xa_store() in
  meson_rdma_append_register() can deadlock
- [Medium] drm/meson: meson_rdma_channel_register() destroys
  uninitialized reg_map
- [Medium] drm/meson: meson_rdma_channel_unregister() syncs IRQ before
  clearing channel
- [Medium] drm/meson: per-frame xa_destroy() and GFP_ATOMIC churn in
  RDMA buffer
- [Low] drm/meson: RDMA register accessors miss RDMA_PENDING state
  validation
- [Low] drm/meson: meson_rdma_start() holds ch->lock across O(N)
  xa_destroy()
- [Low] drm/meson: meson_rdma_cached_read() reads uncached coherent DMA
  memory
- [Low] drm/meson: missing little-endian conversion in struct rdma_entry
  DMA
- [Low] drm/meson: inconsistent parameter order in
  meson_rdma_write_register_bits()
- [Low] drm/meson: missing locking and allocation docs for new RDMA
  buffer APIs
--

commit 4e89504594c62841d3f4305d63a2da4a094607c9
Author: Ao Xu <ao.xu@amlogic.com>

drm/meson: Add RDMA register buffer management

This commit adds register buffer management for Meson RDMA channels using
an xarray to map register offsets to DMA buffer entries, along with helpers
to start a batch and append, update, or read cached register values.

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

[Severity: Medium]
Why does meson_rdma_buf_reset() call xa_init() after xa_destroy()?

reg_map is already initialized in meson_rdma_channel_register(), and
xa_destroy() empties the xarray under xa_lock and leaves it ready for reuse.
Calling xa_init() again re-runs spin_lock_init(&xa->xa_lock) and resets
xa->xa_flags to 0 without locking, which can corrupt a concurrently held
xa_lock and silently drops any flags such as XA_FLAGS_LOCK_IRQ.  Dropping
the redundant xa_init() avoids both problems.

[Severity: Medium]
Does tearing down reg_map with xa_destroy() on every batch start cause
unnecessary per-frame allocation and RCU churn?

VPU register offsets in meson_registers.h span sparse 16-bit ranges above
4095, so each batch builds a multi-level radix tree of xa_node objects.
Calling xa_destroy() queues call_rcu() for every node on every frame, and
the next frame immediately reallocates them with GFP_ATOMIC in
meson_rdma_append_register(), risking mid-frame -ENOMEM under memory
pressure even though the DMA buffer itself is pre-allocated.  Packing a
generation counter with the entry index in the xarray value would let
meson_rdma_buf_reset() run in O(1) without steady-state allocations or RCU
callbacks.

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

[Severity: Medium]
Doesn't rejecting RDMA_RUNNING with -EBUSY defeat the double-buffering
described in the commit message?

Because ch->state stays RDMA_RUNNING until meson_rdma_irq() fires on
completion, a caller cannot reset or populate buf[ch->pending] while
hardware is consuming buf[ch->active], leaving the second 64 KiB DMA buffer
unused.  Even if meson_rdma_start() allowed RDMA_RUNNING,
meson_rdma_cached_read() only checks buf[ch->pending] and would miss
uncommitted writes in buf[ch->active].

[Severity: Low]
Does meson_rdma_start() need to hold ch->lock across meson_rdma_buf_reset()?

Once ch->state transitions from RDMA_IDLE to RDMA_PENDING under ch->lock,
meson_rdma_irq() ignores the channel and concurrent meson_rdma_start() calls
return -EBUSY.  Releasing ch->lock before resetting the pending buffer
avoids holding an IRQ-shared spinlock across an O(N) xa_destroy() walk and
per-node call_rcu() queuing.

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
Can concurrent calls to the register accessors write out of bounds past
buf->entry or race with meson_rdma_start()?

Every other channel helper takes ch->lock, but the four new register
accessors take no lock and document no external locking contract.  When
write_ptr is max_entries - 1, two concurrent callers can both pass the
bounds check:

CPU0                              CPU1
meson_rdma_append_register()      meson_rdma_append_register()
  write_ptr < max_entries (ok)
                                    write_ptr < max_entries (ok)
  index =3D write_ptr++ (8191)
                                    index =3D write_ptr++ (8192)
                                    entry =3D &buf->entry[8192]
                                    entry->reg =3D reg  <-- OOB write

The out-of-bounds index is also stored in reg_map, so later reads and
updates keep accessing past the DMA allocation.  Without locking, an
xa_store() failure can also roll back write_ptr over a concurrent caller's
entry, meson_rdma_write_register() can append duplicate entries,
meson_rdma_write_register_bits() can lose bit updates, and all four helpers
can race with meson_rdma_buf_reset() or a buffer swap.

[Severity: Low]
Should the four register accessors verify that ch->state is RDMA_PENDING?

buf[ch->pending] is only reset inside meson_rdma_start(), so after a batch
completes it still holds the previous batch's entries.  Calling
meson_rdma_cached_read() while RDMA_IDLE or RDMA_RUNNING silently returns
stale values from the old batch, and write/append calls outside RDMA_PENDING
silently succeed while mutating a buffer that the next meson_rdma_start()
will discard.

[Severity: Low]
Does struct rdma_entry need __le32 fields with cpu_to_le32() and
le32_to_cpu() conversions?

Unlike readl(), direct stores to entry->reg and entry->val write host-endian
values into coherent DMA memory.  On a CONFIG_CPU_BIG_ENDIAN kernel, the
little-endian VPU RDMA engine would fetch byte-swapped register addresses
and values.

[Severity: Medium]
Can xa_store() in meson_rdma_append_register() deadlock against hardirq
context on the same CPU?

meson_rdma_irq() invokes ch->done_cb() in hardirq context and
meson_rdma_start() locks ch->lock with spin_lock_irqsave(), yet reg_map is
initialized with plain xa_init() and xa_store() acquires xa_lock with IRQs
enabled:

meson_rdma_append_register()
  xa_store(&buf->reg_map, ...)
    xa_lock(&buf->reg_map)
    <hardirq>
      meson_rdma_irq()
        done_cb()
          meson_rdma_start()
            xa_destroy(&buf->reg_map)
              xas_lock_irqsave()  <-- spins forever

Initializing reg_map with XA_FLAGS_LOCK_IRQ and using xa_lock_irqsave()
around __xa_store() (or serializing under spin_lock_irqsave(&ch->lock,
flags)) prevents this self-deadlock.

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

[Severity: Medium]
Can updating entry->val in place reorder register programming sequences and
overwrite explicit appends?

The RDMA engine replays buf->entry[] in order, so a sequence that disables a
block in reg A, programs reg B, and re-enables reg A via
meson_rdma_write_register() or meson_rdma_write_register_bits() mutates the
first slot in place, dropping the disable and running the re-enable before
reg B.  Because meson_rdma_append_register() also records its slot in
reg_map, a later write or bit update to that register silently clobbers an
explicitly appended pulse such as a software reset.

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

[Severity: Medium]
Can meson_rdma_cached_read() return stale hardware values when
buf[ch->active] holds uncommitted writes awaiting VSYNC?

On a miss in buf[ch->pending], meson_rdma_cached_read() falls back directly
to live MMIO readl(), which still reflects pre-trigger register state while
buf[ch->active] (or another RDMA channel sharing the VPU register) is queue=
d.
meson_rdma_write_register_bits() then computes new from that stale value,
either clobbering unrelated bits staged in buf[ch->active] or returning 0
when new =3D=3D old and failing to restore the intended bits after the acti=
ve
buffer executes.

[Severity: Low]
Does meson_rdma_cached_read() read back from non-cacheable coherent DMA
memory on Meson ARM64 SoCs?

The Meson VPU DT nodes do not set dma-coherent, so dma_alloc_coherent() maps
buf->entry as MT_NORMAL_NC.  Reading entry->val directly on every cached
read and RMW bit update bypasses CPU caches and drains write-combining
buffers; a CPU-cached buffer synced with streaming DMA before arming the
channel would avoid those stalls.

> +
>  /*
>   * Channel allocation only happens during driver
>   * initialization and is not expected to be called

[Severity: Medium]
In meson_rdma_channel_register() (from commit "drm/meson: Add RDMA channel
management"), does the error path call xa_destroy() on uninitialized
reg_map entries?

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

If dma_alloc_coherent() fails for buffer 0, ch->buf[1].reg_map has never
been passed to xa_init(), so xa_destroy() locks a zeroed spinlock and
triggers a bad-magic spinlock bug under CONFIG_DEBUG_SPINLOCK.  Initializing
all reg_map xarrays before the allocation loop (or unwinding only up to the
failed index) avoids this.

[Severity: Medium]
In meson_rdma_channel_unregister() (from commit "drm/meson: Add RDMA channel
management"), can meson_rdma_irq() dereference ch after kfree(ch)?

synchronize_irq() runs before rdma_dev->channels[ch->id] and channel_bitmap
are cleared, and meson_rdma_manager_remove() unregisters all channels before
calling devm_free_irq():

CPU0                                CPU1
meson_rdma_channel_unregister()
  meson_rdma_channel_stop(ch)
  synchronize_irq(rdma_dev->irq)
                                    meson_rdma_irq()
                                      ch =3D rdma->channels[id]
  rdma_dev->channels[ch->id] =3D NULL
  ...
  kfree(ch)
                                      spin_lock_irqsave(&ch->lock, ...)
                                        <-- use-after-free

Clearing rdma_dev->channels[ch->id] and channel_bitmap before calling
synchronize_irq() closes this window.

[Severity: High]
Does drivers/gpu/drm/meson/meson_rdma.c fail to compile at this commit
because meson_rdma_irq() calls meson_rdma_channel_stop_locked()?

drivers/gpu/drm/meson/meson_rdma.c:meson_rdma_irq() {
    ...
		spin_lock_irqsave(&ch->lock, flags);
		/* Stop and acknowledge before publishing IDLE. */
		meson_rdma_channel_stop_locked(ch);
    ...
}

This call was introduced in commit "drm/meson: Add RDMA channel management",
while meson_rdma_channel_stop_locked() is only added later in commit
"drm/meson: Add RDMA channel hardware configuration", leaving both commits
unbuildable with CONFIG_DRM_MESON enabled and breaking git bisect.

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

[Severity: Low]
Should meson_rdma_write_register_bits() take (ch, reg, mask, val) instead of
(ch, mask, val, reg)?

All three sibling helpers take reg as their second argument, and existing
helpers like dw_hdmi_top_write_bits() follow the same convention.  Because
mask, val, and reg are all u32, passing them in the sibling order compiles
cleanly and silently accesses the wrong VPU register.

[Severity: Low]
Should these five new exported functions document their locking, state, and
allocation contracts?

meson_rdma_start() takes ch->lock and resets the pending xarray, while the
four read/write helpers take no lock, assume RDMA_PENDING, and can fail with
-ENOMEM from GFP_ATOMIC xarray allocations even when the DMA buffer still
has space.  Kernel-doc comments clarifying caller serialization, required
channel state, and in-place update vs. append semantics would help avoid
misuse.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-meson-rdma=
-v1-0-274311e2dcf7@amlogic.com?part=3D3
