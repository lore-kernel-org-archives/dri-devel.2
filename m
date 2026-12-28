Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 102A8606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 23:06:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HpJux3wx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 79CAD10EB5C;
	Mon, 28 Dec 2026 23:06:45 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 135D910EB5C
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 23:06:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2A4D860575;
 Mon, 28 Dec 2026 23:06:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF7541F000DA;
 Mon, 28 Dec 2026 23:06:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798499198;
 bh=DIWHmqsW/4cOr6yBO2ngIMqdBEPz9SGVY+yb8bILclk=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=HpJux3wxpQjLww+FGrkWxAJHjihu9+gmShCx8r7Ql0NsXjv4avmyPUvyJl4Uc2ySg
 9Al/YpPD4DTE9rDU/UGOFjSLuEXafUYcZ3cmqMmP/Z8Mlk0VaLlksXi40PkiUkezdu
 v4fGI8GNZ+stZ1ycGm4j37Lew75esuSiau1vBq45ymDJ0L3KwAM+L1xpuj0bsHa+WO
 VqSdOyxvzITHL6nwF9a50raIgYxQxennncEdLjVRfV3HPVgyYuk6M3weYja+wz5ccY
 T8+UXgJac5CYZAzn85w6syiEcike9ktqwXsuf3RLBMxF3cE07lHkbIe2N92uERCa0d
 USh3dSrkF8eTg==
Message-ID: <sashiko-outbox-290977@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] drm/vmwgfx: Stop the device before a kexec
To: "Zack Rusin" <zack.rusin@broadcom.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261228224747.1196706-4-zack.rusin@broadcom.com>
References: <20261228224747.1196706-1-zack.rusin@broadcom.com>
 <20261228224747.1196706-4-zack.rusin@broadcom.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 23:06:38 +0000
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/vmwgfx: hardirq deadlock from spin_lock() in fence abort
  and IRQ quiesce
- [Medium] drm/vmwgfx: 3s stall per legacy FIFO reserve after
  vmw_shutdown()
- [Medium] drm/vmwgfx: direct SVGA register and FIFO writes remain
  ungated at shutdown
- [Low] drm/vmwgfx: missing WRITE_ONCE() on irq_mask in
  vmw_irq_quiesce()
--

commit a539d71c5865e06b9c7825e940da40d2adda8ada
Author: Zack Rusin <zack.rusin@broadcom.com>

drm/vmwgfx: Stop the device before a kexec

This commit adds a PCI shutdown callback to stop the SVGA device during
kexec by clearing SVGA_REG_CONFIG_DONE, abandoning queued command buffers,
aborting pending fences, and quiescing device interrupts.

[ ... ]

> diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c b/drivers/gpu/drm/vmwgfx=
/vmwgfx_drv.c
> index 78fa6a59a24da..e48fce53eb945 100644
> --- a/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c
> +++ b/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c

[ ... ]

> +static void vmw_shutdown(struct pci_dev *pdev)
> +{
> +	struct drm_device *dev =3D pci_get_drvdata(pdev);
> +	struct vmw_private *vmw =3D vmw_priv(dev);
> +
> +	if (!kexec_is_in_progress())
> +		return;
> +
> +	vmw_fence_fifo_stop(vmw->fman);
> +	if (vmw->cman)
> +		vmw_cmdbuf_man_stop(vmw->cman);
> +
> +	/*
> +	 * Turning command processing off makes the device drop its object
> +	 * tables, guest-backed objects and queued command buffers before the
> +	 * write returns. The FIFO isn't processed until a driver sets it up
> +	 * again. Then restore the saved enable and trace settings, as unload
> +	 * does, so the next kernel can use the firmware framebuffer, and read a
> +	 * register back so that the writes are done before anything the device
> +	 * used is freed.
> +	 */
> +	vmw_write(vmw, SVGA_REG_CONFIG_DONE, 0);
> +	vmw_write(vmw, SVGA_REG_ENABLE, vmw->enable_state);
> +	vmw_write(vmw, SVGA_REG_TRACES, vmw->traces_state);
> +	(void)vmw_read(vmw, SVGA_REG_CONFIG_DONE);

[Severity: Medium]
Can userspace or fbdev still issue direct SVGA register and legacy FIFO
writes after vmw_shutdown() stops the device?

The DRM device stays registered until kexec, and only command buffer
submission and IRQ unmasking are gated.  Paths such as
vmw_cursor_update_mob() and vmw_kms_write_svga() still write directly to
SVGA_REG_CURSOR_MOBID and display geometry registers.

Legacy FIFO commits also keep writing fifo_mem and SVGA_REG_SYNC.  These
writes can program dropped MOB IDs or overwrite the display state restored
for the next kernel's firmware framebuffer.

> +
> +	if (vmw->cman)
> +		vmw_cmdbuf_man_abandon(vmw->cman);
> +	vmw_fence_fifo_abort(vmw->fman);
> +	vmw_irq_quiesce(vmw);
> +}

[Severity: Medium]
On legacy FIFO devices without a command buffer manager, will
vmw_local_fifo_reserve() stall for 3 seconds per reservation once the
undrained FIFO fills up?

Clearing SVGA_REG_CONFIG_DONE halts host FIFO consumption and
vmw_irq_quiesce() masks interrupts, so SVGA_FIFO_STOP never advances.
Because dev_priv->fifo is not marked stopped and dev_priv->fifo_queue is
never woken, vmw_fifo_wait() only checks !vmw_fifo_is_full().

Any caller hitting a full FIFO then sleeps uninterruptibly for the full
3 * HZ timeout while holding fifo_mutex, serializing subsequent fbdev or
userspace reservations and delaying kexec.

[ ... ]

> diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_fence.c b/drivers/gpu/drm/vmwg=
fx/vmwgfx_fence.c
> index 15f355dc68810..7f32d29700d1f 100644
> --- a/drivers/gpu/drm/vmwgfx/vmwgfx_fence.c
> +++ b/drivers/gpu/drm/vmwgfx/vmwgfx_fence.c

[ ... ]

> +void vmw_fence_fifo_stop(struct vmw_fence_manager *fman)
> +{
> +	spin_lock(&fman->lock);
> +	fman->hw_stopped =3D true;
> +	spin_unlock(&fman->lock);
> +}
> +
> +/*
> + * vmw_fence_fifo_abort - signal all unsignaled fence objects with an er=
ror
> + * after the device has been stopped, since it won't signal them. Fences
> + * created after this are signaled with an error right away, and waits f=
or
> + * sequence numbers end.
> + */
> +void vmw_fence_fifo_abort(struct vmw_fence_manager *fman)
> +{
> +	struct vmw_private *dev_priv =3D fman->dev_priv;
> +	struct vmw_fence_obj *fence, *next_fence;
> +	bool cookie =3D dma_fence_begin_signalling();
> +
> +	spin_lock(&fman->lock);
> +	WRITE_ONCE(fman->aborted, true);
> +	list_for_each_entry_safe(fence, next_fence, &fman->fence_list, head) {
> +		/* Leave a fence without references to its destructor. */
> +		if (!dma_fence_get_rcu(&fence->base))
> +			continue;
> +		list_del_init(&fence->head);
> +		if (fence->waiter_added) {
> +			vmw_seqno_waiter_remove(dev_priv);
> +			fence->waiter_added =3D false;
> +		}
> +		/* vmw_fence_enable_signaling() may have signaled it. */
> +		if (!dma_fence_test_signaled_flag(&fence->base)) {
> +			dma_fence_set_error(&fence->base, -ENODEV);
> +			dma_fence_signal_locked(&fence->base);
> +		}
> +		dma_fence_put(&fence->base);
> +	}
> +	spin_unlock(&fman->lock);
> +	dma_fence_end_signalling(cookie);
> +	wake_up_all(&dev_priv->fence_queue);
> +}

[Severity: High]
Can spin_lock(&fman->lock) in vmw_fence_fifo_abort() deadlock with hardirq
dma_fence callbacks?

vmw_fence_obj uses &fman->lock as its dma_fence lock, and exported fences
from sync_file_create() can be composed into a dma_fence_chain or
dma_fence_array.  Signaling such a fence with IRQs enabled can trigger an
immediate same-CPU irq_work hardirq that re-acquires fman->lock:

vmw_fence_fifo_abort()
  spin_lock(&fman->lock)              (IRQs enabled)
  dma_fence_signal_locked(&fence->base)
    dma_fence_chain_cb()
      irq_work_queue(&chain->work)
  <hardirq>
    dma_fence_chain_irq_work()
      dma_fence_add_callback()
        dma_fence_lock_irqsave(&fman->lock)  <-- spins forever

vmw_fence_fifo_stop() (fman->lock) and vmw_irq_quiesce() (waiter_lock, and
hw_lock via vmw_write() on SVGA2) have the same IRQ-unsafe spin_lock()
issue, since vmw_fence_enable_signaling() takes them from hardirq irq_work
context.

Using spin_lock_irqsave() and spin_unlock_irqrestore() avoids the hardirq
deadlock and lockdep violation.

[ ... ]

> diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_irq.c b/drivers/gpu/drm/vmwgfx=
/vmwgfx_irq.c
> index 05773eb394d3a..231d3830ab4b2 100644
> --- a/drivers/gpu/drm/vmwgfx/vmwgfx_irq.c
> +++ b/drivers/gpu/drm/vmwgfx/vmwgfx_irq.c

[ ... ]

> +void vmw_irq_quiesce(struct vmw_private *dev_priv)
> +{
> +	u32 i;
> +
> +	if (!(dev_priv->capabilities & SVGA_CAP_IRQMASK))
> +		return;
> +
> +	spin_lock(&dev_priv->waiter_lock);
> +	dev_priv->irq_quiesced =3D true;
> +	dev_priv->irq_mask =3D 0;
> +	vmw_write(dev_priv, SVGA_REG_IRQMASK, 0);
> +	spin_unlock(&dev_priv->waiter_lock);

[Severity: Low]
Should this use WRITE_ONCE(dev_priv->irq_mask, 0)?

vmw_irq_handler() reads dev_priv->irq_mask locklessly via READ_ONCE() in
hardirq context before synchronize_irq() runs, so a plain store here is a
KCSAN data race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228224747.1196=
706-1-zack.rusin@broadcom.com?part=3D3
