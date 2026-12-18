Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FB5C606A32E
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 08:22:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PWg/+786
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 75739112890;
	Fri, 18 Dec 2026 08:22:05 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1E61210EE53
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 08:21:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CB51443E89;
 Fri, 18 Dec 2026 08:21:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C07B1F000DA;
 Fri, 18 Dec 2026 08:21:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797582118;
 bh=h/LlgljpA6RlptyFt6pA4gqu+YYm/dRc2m24DpYo26w=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=PWg/+786mnWTcgsXuFDoc5/yMN7nZUHlHfoZ319+Ai09tx2pVFSIzfO1JnUeO6rpy
 scN/L2oO8TFU8FgDLUjgmj+LY/Dxi+LUCBht+3QJ9r2R1jtBdBvVLJ86HGJYkd2cOy
 FvBratkrvLuFKYiCK2cTyZPedOS/oT7tOoqcsOsqK7fO8gg4zGgGQkSKzIpuJjkzIW
 ZpACdcAjxtH/GL2PVATxUpLv0D9L9XEZxbYxfzr3xbmJvij0avcRbBTpZKmmAAjS1y
 fHPEwNIRtjmsdhdcXev7F6DFhTfu8xWf4Qh7WgaAf8r/ci5u6Enn4Y3mA5rH3yB05d
 sRd4wBnGdYT1w==
Message-ID: <sashiko-outbox-276983@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/5] drm/meson: Add RDMA channel management
To: "Ao Xu" <ao.xu@amlogic.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 neil.armstrong@linaro.org
In-Reply-To: <20261218-meson-rdma-v1-2-274311e2dcf7@amlogic.com>
References: <20261218-meson-rdma-v1-0-274311e2dcf7@amlogic.com>
 <20261218-meson-rdma-v1-2-274311e2dcf7@amlogic.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 08:21:58 +0000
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

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] drm/meson: build failure from undefined
  meson_rdma_channel_stop_locked()
- [High] drm/meson: meson_rdma_trigger_type uses indices instead of
  hardware bitmasks
- [Medium] drm/meson: RDMA channel 1 and RDMA_CTRL reset conflict with
  legacy AFBC
- [Medium] drm/meson: mandatory rdma IRQ breaks old DTBs and lacks
  rdma_dev NULL check
- [Medium] drm/meson: xa_destroy() on uninitialized xarray in channel
  register error path
- [Medium] drm/meson: UAF in meson_rdma_irq() from early
  synchronize_irq() on unregister
- [Medium] drm/meson: meson_rdma_irq() returns IRQ_HANDLED when no
  channel is serviced
- [Medium] drm/meson: missing release/acquire ordering publishing
  channels[id] to IRQ
- [Low] drm/meson: missing direct headers for xarray, slab, bitmap, and
  spinlock
- [Low] drm/meson: asymmetric devm_kzalloc() leaks rdma_dev in manager
  init/remove
--

commit 6dd0d00dde5e6c60c680d730681ca4b7fb503fe6
Author: Ao Xu <ao.xu@amlogic.com>

drm/meson: Add RDMA channel management

This commit adds an RDMA manager and channel allocation framework to
meson_rdma, including interrupt handling and completion callbacks.

> diff --git a/drivers/gpu/drm/meson/meson_rdma.c b/drivers/gpu/drm/meson/m=
eson_rdma.c
> index 130382178c631..853df0aea9f67 100644
> --- a/drivers/gpu/drm/meson/meson_rdma.c
> +++ b/drivers/gpu/drm/meson/meson_rdma.c
> @@ -6,6 +6,8 @@
> =20
>  #include <linux/bitfield.h>
>  #include <linux/dma-mapping.h>
> +#include <linux/interrupt.h>
> +#include <linux/platform_device.h>

[Severity: Low]
This file directly uses struct xarray, kzalloc_obj(), DECLARE_BITMAP(),
spinlock_t, and ERR_PTR() without including linux/xarray.h, linux/slab.h,
linux/bitmap.h, linux/spinlock.h, or linux/err.h.  Should those headers be
included directly instead of relying on transitive includes?

[ ... ]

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
Can meson_rdma_irq() observe rdma_dev->channels[id] before ch's fields are
visible on weakly-ordered ARM/ARM64 CPUs?

meson_rdma_manager_init() registers the shared IRQ before channels are
registered, and set_bit() marks the channel active before ch is populated:

CPU0                              CPU1
meson_rdma_channel_register()
  set_bit(id, channel_bitmap)
  spin_lock_init(&ch->lock)
  ch->rdma_dev =3D rdma_dev
  rdma_dev->channels[id] =3D ch
                                  meson_rdma_irq()
                                    ch =3D rdma->channels[id]
                                    spin_lock_irqsave(&ch->lock, ...)
                                      <-- sees uninitialized ch fields

Because channels[id] is written and read with plain accesses, the IRQ
handler can lock an uninitialized ch->lock or dereference a NULL
ch->rdma_dev.  Publishing with smp_store_release() and reading with
smp_load_acquire() in meson_rdma_irq() (plus WRITE_ONCE() on clear) would
order the initialization and avoid the data race.

> +err:
> +	for (i =3D 0; i < RDMA_BUFFER_NUM; i++) {
> +		if (ch->buf[i].entry)
> +			dma_free_coherent(rdma_dev->dev, RDMA_BUFFER_SIZE,
> +					  ch->buf[i].entry,
> +					  ch->buf[i].dma_addr);
> +		xa_destroy(&ch->buf[i].reg_map);
> +	}

[Severity: Medium]
Does the err path call xa_destroy() on an uninitialized xarray if
dma_alloc_coherent() fails for the first buffer?

When i =3D=3D 0 fails, xa_init() has not run for ch->buf[1].reg_map, so its
xa_lock is still zeroed.  xa_destroy() immediately acquires xa_lock,
triggering spinlock bad magic under CONFIG_DEBUG_SPINLOCK or corrupting
rt_mutex state on PREEMPT_RT.  Only destroying initialized entries (or
initializing all xarrays before the DMA allocation loop) would avoid this.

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
Can meson_rdma_irq() use ch after kfree(ch) because synchronize_irq() runs
before rdma_dev->channels[ch->id] is cleared?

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

Clearing rdma_dev->channels[ch->id] with WRITE_ONCE() before
synchronize_irq() ensures any handler that already loaded ch finishes
before ch is freed.  Similarly, meson_rdma_manager_remove() unregisters and
frees all channels before calling devm_free_irq().

[ ... ]

> +		ch =3D rdma->channels[id];
> +		if (!ch)
> +			continue;
> +
> +		spin_lock_irqsave(&ch->lock, flags);
> +		/* Stop and acknowledge before publishing IDLE. */
> +		meson_rdma_channel_stop_locked(ch);

[Severity: High]
Does this commit fail to compile because meson_rdma_channel_stop_locked()
is neither declared nor defined yet?

meson_rdma.o is built unconditionally when CONFIG_DRM_MESON is enabled, and
meson_rdma_channel_stop_locked() is not added until commit "drm/meson: Add
RDMA channel hardware configuration", breaking standalone builds and git
bisect.  Providing a stub here alongside meson_rdma_channel_stop() would
keep the tree buildable.

> +		if (ch->state =3D=3D RDMA_RUNNING) {
> +			ch->state =3D RDMA_IDLE;
> +			done_cb =3D ch->done_cb;
> +			cb_data =3D ch->cb_data;
> +		} else {
> +			done_cb =3D NULL;
> +			cb_data =3D NULL;
> +		}
> +		spin_unlock_irqrestore(&ch->lock, flags);
> +
> +		if (done_cb)
> +			done_cb(cb_data);
> +	}
> +
> +	return IRQ_HANDLED;
> +}

[Severity: Medium]
Does meson_rdma_irq() return IRQ_HANDLED even when no managed channel was
serviced?

Reserved channel 0 has channels[0] =3D=3D NULL, and unregistered channels (=
such
as legacy channel 1) are skipped via continue without clearing their
RDMA_STATUS bits.  Returning IRQ_HANDLED unconditionally on an IRQF_SHARED
line when nothing was handled interferes with shared-IRQ dispatch and
spurious-IRQ detection; tracking whether at least one channel was serviced
and returning IRQ_NONE otherwise would fix this.

[ ... ]

> +	/*
> +	 * Hardware channel 0 is reserved by VPU RDMA controller.
> +	 */
> +	set_bit(0, rdma_dev->channel_bitmap);
> +	rdma_dev->base =3D priv->io_base;
> +	rdma_dev->dev =3D dev;

[Severity: Medium]
Does reserving only channel 0 collide with the legacy RDMA API used by
meson_g12a_afbcd_init()?

The first meson_rdma_channel_register() call allocates channel 1, which
meson_rdma_flush() still hardcodes and updates without rdma_dev->reg_lock.
In addition, meson_g12a_afbcd_init() -> meson_rdma_init() writes
RDMA_CTRL_SW_RESET during bind and system resume (meson_drv_pm_resume()),
resetting the whole RDMA block underneath any managed channels.

> +	ret =3D platform_get_irq_byname(pdev, "rdma");
> +	if (ret < 0)
> +		return ret;

[Severity: Medium]
Does requiring the "rdma" IRQ break existing DTBs where that interrupt is
optional?

Commit "dt-bindings: display: meson-vpu: allow RDMA interrupt" keeps the
RDMA interrupt optional (minItems: 1), so platform_get_irq_byname() logs an
error and fails with -ENXIO on older DTBs, leaving priv->rdma_dev NULL.
Also, meson_rdma_channel_register() dereferences priv->rdma_dev without a
NULL check, which would oops if a caller proceeds when manager init was
skipped.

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

[Severity: Low]
Does meson_rdma_manager_init() leak rdma_dev across error paths and
component unbind/rebind cycles?

rdma_dev is allocated with devm_kzalloc() on priv->dev, which stays bound
across meson_drv_unbind() / meson_drv_bind() cycles, and neither the init
error paths nor meson_rdma_manager_remove() free it.  Since init and remove
are already paired explicitly, using kzalloc_obj()/kfree() and
request_irq()/free_irq() (or calling devm_kfree()) would keep the lifecycle
balanced.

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
Do the implicit 0..7 values in enum meson_rdma_trigger_type mismatch the
hardware trigger bitmask encoding?

In meson_registers.h, RDMA_ACCESS_AUTO trigger fields are 8-bit bitmasks
(RDMA_ACCESS_TRIGGER_STOP is 0, RDMA_ACCESS_TRIGGER_VSYNC is 1, and
RDMA_ACCESS_TRIGGER_LINE is 32).  Commit "drm/meson: Add RDMA channel
hardware configuration" passes enum meson_rdma_trigger_type directly to
meson_rdma_set_trigger() without BIT(), so MESON_RDMA_TRIGGER_VIU1_VSYNC
writes 0 (STOP) and leaves the channel stuck in RDMA_RUNNING while every
other trigger selects the wrong source.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-meson-rdma=
-v1-0-274311e2dcf7@amlogic.com?part=3D2
