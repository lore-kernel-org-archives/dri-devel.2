Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A8B4606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 20:43:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oHqoRbxX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E007810EF3A;
	Thu, 31 Dec 2026 20:43:38 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3ECB310EF3A
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 20:43:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B7B26601EB;
 Thu, 31 Dec 2026 20:43:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 595041F000C4;
 Thu, 31 Dec 2026 20:43:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798749811;
 bh=wkdqvNp0yg6G/Ij3N18RbBBAN4qcD/ByDqzDqEGiXqE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=oHqoRbxX8ggDsWG88tA4MbMDTveBkKTBOO8LzQYT7InJ5FjNzu+ffu/ZqWIRxUqP+
 4j40wZTA+l9fQNCzN+3KG569C5n1UGjFZy2LML3nADTZVjpgAfJXtpKzvzp9yK4pF3
 DfjegZKege8RG22s7DSVtNn02tIHgUgsIsAPFIIgrqTEqfrS6rU3BxWwKK1fJffSe4
 7u8yn/pFT6kgZg1R0ln0GvdeAwFxOJE0UpJslUHMipEW8BfC91mXj+hT+gN5I67msX
 IQkiBjYvW1BSNu7/uUotrejwKnWqDLsxQyvHl6WtDrSUMc8bPaB9j9Fr9A03yNvI7O
 gPfFvwzHxnr3w==
Message-ID: <sashiko-outbox-294258@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/exynos: fix G2D teardown after component master
 removal
To: "Yuansheng Yang" <0xbeac@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261231202931.3226161-1-0xbeac@gmail.com>
References: <20261231202931.3226161-1-0xbeac@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 20:43:30 +0000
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] drm/exynos: g2d_unbind() unregisters DMA before
  g2d_fini_cmdlist()
- [High] drm/exynos: g2d_remove_runqueue_nodes() runs after g2d_unbind()
  clears drm_dev
- [High] drm/exynos: g2d_fini_cmdlist() in g2d_unbind() causes UAF on
  component rebind
- [Medium] drm/exynos: g2d_unbind() tears down state without
  synchronizing g2d_irq_handler
- [Medium] drm/exynos: g2d_unbind() frees cmdlist and clears drm_dev
  during active ioctls
- [Low] drm/exynos: Fixes trailer cites d7f1642c90ab which did not
  introduce the bugs
--

commit ae2047c04a24fb77886ea4448b02b7a2666f54ad
Author: Yuansheng Yang <0xbeac@gmail.com>

> drm/exynos: fix G2D teardown after component master removal
>
> g2d_remove() frees the G2D cmdlist DMA allocation through
> g2d->drm_dev, but the component master may already have been unbound and
> freed the drm_device.  Free the cmdlist in g2d_unbind() while the DRM
> device is still alive, and clear g2d->drm_dev afterwards.
>
> The G2D IRQ is devm-managed and therefore stays active until after
> g2d_remove() returns, while g2d_remove() destroys the workqueue that the
> IRQ handler uses.  Free the IRQ before destroying the workqueue.
>
> Also register the DMA device before allocating the cmdlist so the
> allocation and free use the same device.
>
> Fixes: d7f1642c90ab ("drm/exynos: add G2D driver")
> Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>

[Severity: Low]
None of the three bugs addressed here were introduced by d7f1642c90ab
("drm/exynos: add G2D driver"), where g2d_init_cmdlist() and
g2d_fini_cmdlist() both used g2d->dev in probe/remove, g2d_remove()
called free_irq() before destroy_workqueue(), and there was no IOMMU
registration.

Should the Fixes tag cite the commits that actually introduced these
issues (or split the three fixes accordingly)?

  Fixes: b767593349c9 ("drm/exynos: Use devm_* functions in exynos_drm_g2d.=
c file")
  Fixes: d87342c10de6 ("drm/exynos: add iommu support for g2d")
  Fixes: eb4d9796fa34 ("drm/exynos: g2d: Convert to driver component API")
  Fixes: 29cbf24a4df5 ("drm/exynos: simplify DMA mapping")

> diff --git a/drivers/gpu/drm/exynos/exynos_drm_g2d.c b/drivers/gpu/drm/ex=
ynos/exynos_drm_g2d.c
> index 280c1a41342ac..5dab63a7e2c01 100644
> --- a/drivers/gpu/drm/exynos/exynos_drm_g2d.c
> +++ b/drivers/gpu/drm/exynos/exynos_drm_g2d.c

[ ... ]

> @@ -1440,6 +1440,8 @@ static void g2d_unbind(struct device *dev, struct d=
evice *master, void *data)
> =20
>  	cancel_work_sync(&g2d->runqueue_work);
>  	exynos_drm_unregister_dma(g2d->drm_dev, dev, &g2d->dma_priv);
> +	g2d_fini_cmdlist(g2d);

[Severity: High]
Does calling exynos_drm_unregister_dma() before g2d_fini_cmdlist() break
DMA unmapping when CONFIG_EXYNOS_IOMMU is enabled?

When G2D is the first DMA-capable component, exynos_drm_unregister_dma()
detaches dev from priv->mapping (clearing or swapping its IOMMU mapping
and dma_ops) before g2d_fini_cmdlist() calls
dma_free_attrs(drm_dev_dma_dev(g2d->drm_dev), ...).  Unmapping the
cmdlist IOVA through a detached or mismatched domain can corrupt IOMMU
state, leak pages, or crash.

g2d_fini_cmdlist() should run before exynos_drm_unregister_dma() to
mirror g2d_bind().

[Severity: High]
Does freeing the cmdlist pool in g2d_unbind() cause a use-after-free on
component rebind?

g2d_init_cmdlist() allocates the node array into a local pointer without
assigning g2d->cmdlist_node, so g2d_fini_cmdlist() leaks that array and
leaves the old nodes on g2d->free_cmdlist pointing at the freed DMA pool.
On rebind, g2d_init_cmdlist() appends 64 new nodes behind those stale
entries, so later DRM_IOCTL_EXYNOS_G2D_SET_CMDLIST calls pop stale nodes
and copy_from_user() into freed DMA pages, and g2d_dma_start() programs
the stale dma_addr into G2D_DMA_SFR_BASE_ADDR.

g2d_init_cmdlist() should store g2d->cmdlist_node =3D node, and
g2d_fini_cmdlist() should reinitialize g2d->free_cmdlist and clear
cmdlist_node, cmdlist_pool_virt, and cmdlist_pool.

> +	g2d->drm_dev =3D NULL;
>  }

[Severity: High]
Can clearing g2d->drm_dev here cause a NULL pointer dereference when
g2d_remove() later calls g2d_remove_runqueue_nodes()?

g2d_wait_finish() only waits for the single active g2d->runqueue_node,
so any other queued jobs remain on g2d->runqueue after g2d_unbind() sets
priv->g2d_dev =3D NULL and g2d->drm_dev =3D NULL.  When g2d_remove() then
calls g2d_remove_runqueue_nodes(g2d, NULL), g2d_userptr_put_dma_addr()
passes NULL g2d->drm_dev to drm_dev_dma_dev(), crashing the kernel; GEM
buffers are also released after DMA teardown and drm_dev_put().

In addition, if the master unbinds while G2D stays bound, a later
g2d_resume() clears G2D_BIT_SUSPEND_RUNQUEUE and queues runqueue_work,
allowing leftover jobs to start DMA on the freed cmdlist pool.

g2d_remove_runqueue_nodes(g2d, NULL) should run in g2d_unbind() under
runqueue_mutex after cancel_work_sync(), before tearing down the cmdlist,
DMA mapping, and g2d->drm_dev.

[Severity: Medium]
Can g2d_unbind() race with active G2D ioctls or g2d_close() and trigger a
use-after-free or NULL pointer dereference?

exynos_drm_unbind() calls drm_dev_unregister() rather than
drm_dev_unplug(), so already-open DRM fds can still enter the G2D ioctls
and g2d_close() while g2d_unbind() frees cmdlist_pool_virt without
cmdlist_mutex and clears g2d->drm_dev:

CPU0                                CPU1
exynos_g2d_set_cmdlist_ioctl()
  g2d_get_cmdlist(g2d)
                                    g2d_unbind()
                                      g2d_fini_cmdlist(g2d)
                                      g2d->drm_dev =3D NULL
  copy_from_user(cmdlist->data...)  <-- use-after-free
  g2d_userptr_get_dma_addr()
    drm_dev_dma_dev(g2d->drm_dev)   <-- NULL pointer dereference

g2d_close() can similarly pass its unlocked priv->g2d_dev check and
dereference NULL g2d->drm_dev in g2d_userptr_put_dma_addr().
exynos_g2d_exec_ioctl() can also re-queue runqueue_work after
cancel_work_sync() and block forever in wait_for_completion() once
G2D_BIT_SUSPEND_RUNQUEUE is set.

[ ... ]

> @@ -1543,7 +1545,7 @@ static void g2d_remove(struct platform_device *pdev)
>  	pm_runtime_dont_use_autosuspend(&pdev->dev);
>  	pm_runtime_disable(&pdev->dev);
> =20
> -	g2d_fini_cmdlist(g2d);
> +	devm_free_irq(&pdev->dev, g2d->irq, g2d);
>  	destroy_workqueue(g2d->g2d_workq);
>  	kmem_cache_destroy(g2d->runqueue_slab);
>  }

[Severity: Medium]
Does freeing the IRQ only in g2d_remove() leave g2d_irq_handler() racing
with g2d_unbind() and g2d_remove()?

Because the IRQ stays active across g2d_unbind() without a
synchronize_irq() or disable_irq(), an in-flight or late interrupt can
run after g2d_unbind() clears g2d->drm_dev:

CPU0                                CPU1 (<hardirq>)
g2d_unbind()
  cancel_work_sync(&g2d->runqueue_work)
  g2d_fini_cmdlist(g2d)
  g2d->drm_dev =3D NULL
                                    g2d_irq_handler()
                                      g2d_finish_event()
                                        drm_send_event(g2d->drm_dev, ...)
                                          <-- NULL pointer dereference

If G2D_INTP_ACMD_FIN fires, g2d_irq_handler() also re-queues
runqueue_work after g2d_unbind() finished cancel_work_sync(), and
g2d_remove() calls devm_free_irq() after unlocked
g2d_remove_runqueue_nodes() and pm_runtime_disable() with no
cancel_work_sync() afterwards before destroy_workqueue().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231202931.3226=
161-1-0xbeac@gmail.com?part=3D1
