Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BD23606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:02:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f9b1x4Us
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8A51F11370C;
	Fri, 18 Dec 2026 14:02:29 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8691411370C
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 14:02:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4D0C344888;
 Fri, 18 Dec 2026 14:02:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2D7F1F000DB;
 Fri, 18 Dec 2026 14:02:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797602543;
 bh=jNqNC9KdJ4nOZZa/7o9WLSkM3ZqQ9p+DHu7VbTyQe1c=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=f9b1x4UswXLzrSDDPGUuRiGipQP7eBtLAknc4l5qnxhevkIo/tRTy49isLDUxFKjx
 7LXf0LWoyBfRYcH93GvwAU6WFGIXpqeDhwBcvpXS7YgQGSlrX09BJR8e6PCLWGHryD
 D3GKWR7Em9whSXlu70/xnHl3Uzsj+U0hzq4CgKzSMyy3j0tK2pPGYMsCQoTgESTP3U
 Y4o6dOabH3e5/KITuxZPoUVh49cyn8dsCM3ykOFuSV+2Jph78h6i4b9i6NTe3LV7hh
 TIaezlFSP8B6E5I03l2zGpmzjlyrwXgLVEYb9yZf+67gy/zjOA9DjlD91wepYJ8JXU
 avYaeXhvH93WQ==
Message-ID: <sashiko-outbox-277849@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 02/20] drm/meson: Add RDMA channel management
To: "Ao Xu" <ao.xu@amlogic.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 neil.armstrong@linaro.org
In-Reply-To: <20261218-meson-vpu-pipeline-v1-2-f693ed1dc1d9@amlogic.com>
References: <20261218-meson-vpu-pipeline-v1-0-f693ed1dc1d9@amlogic.com>
 <20261218-meson-vpu-pipeline-v1-2-f693ed1dc1d9@amlogic.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 14:02:22 +0000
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

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] drm/meson: undefined meson_rdma_channel_stop_locked() breaks
  compilation
- [High] drm/meson: meson_rdma_manager_init() breaks legacy DTBs
- [High] drm/meson: enum meson_rdma_trigger_type uses bit indices
  instead of masks
- [Medium] drm/meson: UAF in meson_rdma_irq() from channel unregister
  ordering
- [Medium] drm/meson: xa_destroy() on uninitialized reg_map in error
  path
- [Medium] drm/meson: meson_rdma_irq() returns IRQ_HANDLED on unhandled
  bits
- [Medium] drm/meson: rdma_dev leaked across init errors and unbind
  cycles
- [Medium] drm/meson: unordered publication of rdma_dev->channels[id]
  races with IRQ
- [Medium] drm/meson: meson_rdma_manager_init() enables IRQ before
  quiescing RDMA
--

commit 62f94f5b3119a260af97921847bc57913e5922e3
Author: Ao Xu <ao.xu@amlogic.com>

drm/meson: Add RDMA channel management

This commit introduces an RDMA device and channel management framework for
the Meson VPU, including channel allocation, IRQ handling, and completion
callbacks.

> diff --git a/drivers/gpu/drm/meson/meson_rdma.c b/drivers/gpu/drm/meson/m=
eson_rdma.c
> index 130382178c631..853df0aea9f67 100644
> --- a/drivers/gpu/drm/meson/meson_rdma.c
> +++ b/drivers/gpu/drm/meson/meson_rdma.c

[ ... ]

> +struct meson_rdma_channel *meson_rdma_channel_register(struct meson_drm =
*priv)
> +{
> +	struct meson_rdma_channel *ch;
> +	int i, id;
> +	struct meson_rdma_dev *rdma_dev =3D priv->rdma_dev;
> +
> +	id =3D find_next_zero_bit(rdma_dev->channel_bitmap, MAX_RDMA_CHANNELS, =
0);
> +	if (id >=3D MAX_RDMA_CHANNELS)
> +		return ERR_PTR(-ENOSPC);
> +
> +	ch =3D kzalloc_obj(*ch, GFP_KERNEL);
> +	if (!ch)
> +		return ERR_PTR(-ENOMEM);
> +
> +	set_bit(id, rdma_dev->channel_bitmap);
> +	spin_lock_init(&ch->lock);
> +
> +	for (i =3D 0; i < RDMA_BUFFER_NUM; i++) {
> +		xa_init(&ch->buf[i].reg_map);
> +		ch->buf[i].entry =3D dma_alloc_coherent(rdma_dev->dev,
> +						      RDMA_BUFFER_SIZE,
> +						      &ch->buf[i].dma_addr,
> +						      GFP_KERNEL);
> +		if (!ch->buf[i].entry)
> +			goto err;
> +		ch->buf[i].max_entries =3D RDMA_BUFFER_SIZE / sizeof(struct rdma_entry=
);
> +	}
> +
> +	ch->id =3D id;
> +	ch->pending =3D 1;
> +	ch->active =3D 0;
> +	ch->rdma_dev =3D rdma_dev;
> +
> +	rdma_dev->channels[id] =3D ch;
> +
> +	return ch;

[Severity: Medium]
Can meson_rdma_irq() observe rdma_dev->channels[id] before ch is fully
initialized?

meson_rdma_manager_init() requests the shared IRQ before any channel is
registered, and set_bit() exposes id in channel_bitmap before ch->lock,
ch->id, and ch->rdma_dev are set up.  On weakly-ordered ARM64, the plain
store to rdma_dev->channels[id] can become visible to a concurrent IRQ
handler before those field stores, causing spinlock corruption or a NULL
ch->rdma_dev dereference in hardirq context.

Setting channel_bitmap after initialization and pairing
smp_store_release() here with smp_load_acquire() in meson_rdma_irq() (or
protecting channels[] with a spinlock) would order publication safely.

> +
> +err:
> +	for (i =3D 0; i < RDMA_BUFFER_NUM; i++) {
> +		if (ch->buf[i].entry)
> +			dma_free_coherent(rdma_dev->dev, RDMA_BUFFER_SIZE,
> +					  ch->buf[i].entry,
> +					  ch->buf[i].dma_addr);
> +		xa_destroy(&ch->buf[i].reg_map);
> +	}

[Severity: Medium]
Does the error path call xa_destroy() on an uninitialized reg_map when
the first dma_alloc_coherent() fails?

If the allocation fails on i =3D=3D 0, xa_init() has not run on
ch->buf[1].reg_map, so xa_destroy() locks a zeroed xa_lock.  Initializing
all reg_map xarrays before the allocation loop or only destroying the
ones that were initialized would avoid this.

[ ... ]

> +void meson_rdma_channel_unregister(struct meson_rdma_channel *ch)
> +{
> +	int i;
> +	struct meson_rdma_dev *rdma_dev;
> +
> +	if (!ch)
> +		return;
> +
> +	rdma_dev =3D ch->rdma_dev;
> +
> +	meson_rdma_channel_stop(ch);
> +	synchronize_irq(rdma_dev->irq);
> +	rdma_dev->channels[ch->id] =3D NULL;
> +
> +	for (i =3D 0; i < RDMA_BUFFER_NUM; i++) {
> +		xa_destroy(&ch->buf[i].reg_map);
> +		dma_free_coherent(rdma_dev->dev, RDMA_BUFFER_SIZE,
> +				  ch->buf[i].entry, ch->buf[i].dma_addr);
> +	}
> +
> +	clear_bit(ch->id, rdma_dev->channel_bitmap);
> +	kfree(ch);
> +}

[Severity: Medium]
Can meson_rdma_irq() use-after-free ch because synchronize_irq() runs
before rdma_dev->channels[ch->id] is cleared?

CPU0                                  CPU1
meson_rdma_channel_unregister()
  meson_rdma_channel_stop(ch)
  synchronize_irq(rdma_dev->irq)
                                      meson_rdma_irq()
                                        ch =3D rdma->channels[id]
  rdma_dev->channels[ch->id] =3D NULL
  kfree(ch)
                                        spin_lock_irqsave(&ch->lock, ...)
                                          <-- use-after-free

Because the IRQ is shared and stays registered until after the channel
teardown loop in meson_rdma_manager_remove(), an interrupt arriving
after synchronize_irq() returns can still load ch before it is nulled
and freed.  Clearing rdma_dev->channels[ch->id] before calling
synchronize_irq() (and freeing the IRQ before unregistering channels in
meson_rdma_manager_remove()) prevents this race.

[ ... ]

> +static irqreturn_t meson_rdma_irq(int irq, void *data)
> +{
> +	struct meson_rdma_dev *rdma =3D data;
> +	struct meson_rdma_channel *ch;
> +	void (*done_cb)(void *data);
> +	void *cb_data;
> +	unsigned long flags;
> +	u32 status, ch_mask;
> +	int id;
> +
> +	status =3D readl(rdma->base + _REG(RDMA_STATUS));
> +	ch_mask =3D (status >> 24) & 0xff;
> +	if (!ch_mask)
> +		return IRQ_NONE;
> +
> +	while (ch_mask) {
> +		id =3D __ffs(ch_mask);
> +		ch_mask &=3D ch_mask - 1;
> +
> +		if (id >=3D MAX_RDMA_CHANNELS ||
> +		    !test_bit(id, rdma->channel_bitmap))
> +			continue;
> +
> +		ch =3D rdma->channels[id];
> +		if (!ch)
> +			continue;
> +
> +		spin_lock_irqsave(&ch->lock, flags);
> +		/* Stop and acknowledge before publishing IDLE. */
> +		meson_rdma_channel_stop_locked(ch);

[Severity: High]
Does this break compilation and bisectability because
meson_rdma_channel_stop_locked() is not yet declared or defined?

meson_rdma.o is built unconditionally under CONFIG_DRM_MESON, and only
meson_rdma_channel_stop() exists as a stub in this commit.
meson_rdma_channel_stop_locked() is not introduced until commit
"drm/meson: Add RDMA channel hardware configuration".

[ ... ]

> +		if (done_cb)
> +			done_cb(cb_data);
> +	}
> +
> +	return IRQ_HANDLED;
> +}

[Severity: Medium]
Should meson_rdma_irq() return IRQ_NONE when no managed channel was
serviced?

The handler is registered with IRQF_SHARED, yet if ch_mask only has bits
set for reserved channel 0 or an unregistered channel, the loop skips
them without clearing their RDMA_STATUS bits and still returns
IRQ_HANDLED.  Tracking whether at least one channel was handled (and
acknowledging any unexpected status bits if appropriate) avoids breaking
shared IRQ handling.

> +
> +int meson_rdma_manager_init(struct meson_drm *priv)
> +{
> +	int ret;
> +	struct meson_rdma_dev *rdma_dev;
> +	struct device *dev =3D priv->dev;
> +	struct platform_device *pdev =3D to_platform_device(dev);
> +
> +	rdma_dev =3D devm_kzalloc(dev, sizeof(*rdma_dev), GFP_KERNEL);
> +	if (!rdma_dev)
> +		return -ENOMEM;

[ ... ]

> +	ret =3D platform_get_irq_byname(pdev, "rdma");
> +	if (ret < 0)
> +		return ret;
> +	rdma_dev->irq =3D ret;

[Severity: High]
Does requiring the named "rdma" IRQ here break existing DTBs?

The DT binding in commit "dt-bindings: display: meson-vpu: allow RDMA
interrupt" keeps the second interrupt and interrupt-names optional so
existing DTBs with only the single unnamed VSYNC interrupt remain valid.
Calling platform_get_irq_byname() fails with -ENXIO on those DTBs, which
aborts display initialization instead of falling back cleanly via
platform_get_irq_byname_optional().

> +
> +	writel_relaxed(RDMA_CTRL_SW_RESET,
> +		       priv->io_base + _REG(RDMA_CTRL));
> +	writel_relaxed(RDMA_DEFAULT_CONFIG |
> +		       FIELD_PREP(RDMA_CTRL_AHB_WR_BURST, 3) |
> +		       FIELD_PREP(RDMA_CTRL_AHB_RD_BURST, 0),
> +		       priv->io_base + _REG(RDMA_CTRL));
> +
> +	ret =3D devm_request_irq(dev, rdma_dev->irq, meson_rdma_irq,
> +					IRQF_SHARED, "meson-rdma", rdma_dev);

[Severity: Medium]
Can premature or stale RDMA interrupts fire right after
devm_request_irq() here?

On ARM64, writel_relaxed() does not order the RDMA_CTRL writes ahead of
unmasking the interrupt at the GIC, and neither the RDMA_ACCESS_AUTO /
RDMA_ACCESS_AUTO3 triggers nor the RDMA_IRQ_CLEAR_CHAN* bits are cleared
before requesting the IRQ.  Using writel() (or reading back RDMA_CTRL)
and quiescing any pre-existing triggers and status bits before enabling
the IRQ would prevent spurious interrupts before channels are
registered.

[ ... ]

> +void meson_rdma_manager_remove(struct meson_drm *priv)
> +{
> +	int i;
> +	struct meson_rdma_dev *rdma_dev =3D priv->rdma_dev;
> +
> +	if (!rdma_dev)
> +		return;
> +
> +	for (i =3D 0; i < MAX_RDMA_CHANNELS; i++)
> +		meson_rdma_channel_unregister(rdma_dev->channels[i]);
> +
> +	devm_free_irq(rdma_dev->dev, rdma_dev->irq, rdma_dev);
> +	priv->rdma_dev =3D NULL;
> +}

[Severity: Medium]
Does meson_rdma_manager_init() leak rdma_dev on init errors and across
component unbind/rebind cycles?

meson_drv uses component bind/unbind, which can run repeatedly while the
parent platform device stays bound, so attaching rdma_dev with
devm_kzalloc() without freeing it in meson_rdma_manager_remove() or on
error paths accumulates allocations until platform device removal.
Using kzalloc()/kfree() and request_irq()/free_irq() would match the
component lifecycle and vsync_irq in meson_drv.c.

> diff --git a/drivers/gpu/drm/meson/meson_rdma.h b/drivers/gpu/drm/meson/m=
eson_rdma.h
> index 3870bff7b47fa..ffcf720ac7188 100644
> --- a/drivers/gpu/drm/meson/meson_rdma.h
> +++ b/drivers/gpu/drm/meson/meson_rdma.h
> @@ -7,7 +7,21 @@
>  #ifndef __MESON_RDMA_H
>  #define __MESON_RDMA_H
> =20
> -#include "meson_drv.h"
> +#include <linux/types.h>
> +
> +struct meson_drm;
> +struct meson_rdma_channel;
> +
> +enum meson_rdma_trigger_type {
> +	MESON_RDMA_TRIGGER_VIU1_VSYNC,
> +	MESON_RDMA_TRIGGER_VDIN0_VSYNC,
> +	MESON_RDMA_TRIGGER_VDIN1_VSYNC,
> +	MESON_RDMA_TRIGGER_VD1_WR_IRQ,
> +	MESON_RDMA_TRIGGER_DI_PRE_IRQ,
> +	MESON_RDMA_TRIGGER_VIU1_LINE_N_IRQ,
> +	MESON_RDMA_TRIGGER_DI_POST_IRQ,
> +	MESON_RDMA_TRIGGER_VD0_WR_IRQ,
> +};

[Severity: High]
Should enum meson_rdma_trigger_type use bitmasks instead of sequential
bit indices?

The hardware trigger fields in RDMA_ACCESS_AUTO and RDMA_ACCESS_AUTO3
are 8-bit masks (RDMA_ACCESS_TRIGGER_STOP is 0, VSYNC is 1, LINE is 32),
not 0-based indices.  Because later commits ("drm/meson: Add RDMA
channel hardware configuration" and "drm/meson: integrate VPU pipeline
with CRTC") pass MESON_RDMA_TRIGGER_VIU1_VSYNC (0) directly into the
hardware field without BIT(), every atomic commit writes STOP instead of
arming VSYNC, so the RDMA channel never fires and subsequent commits
fail with -EBUSY.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-meson-vpu-=
pipeline-v1-0-f693ed1dc1d9@amlogic.com?part=3D2
