Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86364606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 22:38:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X2/LL8L5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E978510F0B9;
	Tue, 22 Dec 2026 22:38:07 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B862610F0B9
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 22:38:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 86E9D412DD;
 Tue, 22 Dec 2026 22:38:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5794A1F000D9;
 Tue, 22 Dec 2026 22:38:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797979081;
 bh=PaHlm8fkvAk5tHNJgim0uFZxdsdA2ZvZkO9FH49Ws7w=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=X2/LL8L5Wlggbj/1Q0fOun3pgwCMVvHXk/O86x2/LneQ8CRobUCxWycdxU/AgmEHd
 KBJKFfa7wcQVZFo515ItDT6+OkGG10tguJMoRYN5ikIIec5WSPtDX5UKKtKGrG9sXn
 I9Z98CY0im1T65xa8/ZzCwanPAVvfAu54YZaLAFJGS3GcXQHpPaISJzxZ1tCLDgHBH
 XbAEKQ38mrpGxVe6Cxxs3B8UhusiK9ZtlBUZMLyMDsmqMJQlHKlX24IxNfRl0MipBo
 px2RG/2s5z1bf0VRUFMjadqRx7ebn7h6ySueKw37oV//LvHsgoVABoNhT8JjfaLfOm
 oLewqspOVuIKA==
Message-ID: <sashiko-outbox-285110@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH] drm/vmwgfx: Add a shutdown hook to stop memory
 corruption after kexec
To: "Martin Minkus" <martin.minkus@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261222222511.3490860-1-martin.minkus@gmail.com>
References: <20261222222511.3490860-1-martin.minkus@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 22:38:00 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] drm/vmwgfx: vmw_shutdown() ignores vmw_pm_freeze() -EBUSY
  rollback
- [High] drm/vmwgfx: vmw_shutdown() calls vmw_pm_freeze() with active
  clients
- [Medium] drm/vmwgfx: vmw_shutdown() frees cman without uninstalling
  SVGA IRQs
- [Medium] drm/vmwgfx: vmw_shutdown() omits mksGuestStats PPN and
  overlay teardown
- [Medium] drm/vmwgfx: vmw_shutdown() leaves overlay and GMR2 mappings
  bound
- [Medium] drm/vmwgfx: vmw_shutdown() omits mksGuestStats PPN reset
  across kexec
- [Medium] drm/vmwgfx: vmw_shutdown() runs hibernation readbacks and
  shmem swapout
--

commit 8e35a402bbec98544b5abda27e0a59458236e975
Author: Martin Minkus <martin.minkus@sonic.com>

drm/vmwgfx: Add a shutdown hook to stop memory corruption after kexec

This commit adds a PCI .shutdown callback, vmw_shutdown(), that calls
vmw_pm_freeze() to withdraw guest-backed object tables and evict resources
before kexec or reboot.

> diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c b/drivers/gpu/drm/vmwgfx=
/vmwgfx_drv.c
> index 0f101aedb49a0..c419668bffb67 100644
> --- a/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c
> +++ b/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c
> @@ -1607,11 +1607,23 @@ static const struct drm_driver driver =3D {
>  	.patchlevel =3D VMWGFX_DRIVER_PATCHLEVEL
>  };
> =20
> +static void vmw_shutdown(struct pci_dev *pdev)
> +{
> +	/*
> +	 * kexec does not reset the device, and the device addresses its
> +	 * guest-backed objects (object tables, MOBs) by guest page number.
> +	 * Withdraw them as hibernation does, or the device writes to those
> +	 * pages after the next kernel has reused them.
> +	 */
> +	vmw_pm_freeze(&pdev->dev);
> +}

[Severity: High]
Can vmw_pm_freeze() roll back teardown and return -EBUSY while vmw_shutdown=
()
ignores the error and lets kexec proceed?

When dev_priv->num_fifo_resources is non-zero, vmw_pm_freeze() calls
vmw_request_device_late() -> vmw_otables_setup() and vmw_kms_resume(),
re-registering the guest-PPN object tables and screen targets.

Even after userspace exits, guests with SVGA_CAP2_CURSOR_MOB hit this becau=
se
vmw_cursor_mob_put() caches pinned cursor MOBs in vcp->cursor_mobs[] during
vmw_kms_suspend() without unpinning them.

As a result, the SVGA device still holds live object tables across kexec and
can overwrite reused pages in the next kernel.  Because
vmw_release_device_early() also cleared dev_priv->dummy_query_bo and
vmw_request_device_late() does not recreate it, a later query execbuf from
unfrozen userspace hits a NULL pointer dereference.

[Severity: High]
Is it safe to call vmw_pm_freeze() from device_shutdown() while userspace,
fbcon, and VKMS workers are still active?

vmw_pm_freeze() assumes userspace is frozen, and vmw_shutdown() does not ca=
ll
drm_dev_unplug(), drm_client_dev_suspend(), or vmw_vkms_cleanup().
vmw_release_device_late() frees dev_priv->cman without clearing the pointer
and frees dev_priv->fifo, racing with active callers:

CPU0                              CPU1
vmw_shutdown()
  vmw_pm_freeze()
    vmw_release_device_late()
      vmw_cmdbuf_man_destroy()
        kfree(man)
                                  drm_fb_helper_damage_work()
                                    ...
                                      vmw_cmd_ctx_reserve()
                                        vmw_cmdbuf_reserve(dev_priv->cman)
                                          <-- use-after-free

Without cman, vmw_cmd_ctx_reserve() instead hits a NULL pointer dereference
on dev_priv->fifo.  A concurrent VMW_EXECBUF query can also repopulate
dev_priv->pinned_bo after vmw_execbuf_release_pinned_bo() drops cmdbuf_mute=
x,
tripping BUG_ON(dev_priv->pinned_bo !=3D NULL) in vmw_release_device_early(=
).

Finally, the ttm_device_swapout() loop can livelock if unfrozen userspace or
fbdev damage work keeps repopulating BOs.

[Severity: Medium]
Can vmw_thread_fn() use dev_priv->cman after vmw_cmdbuf_man_destroy() frees
it?

Unlike vmw_driver_unload(), vmw_shutdown() -> vmw_pm_freeze() never calls
vmw_irq_uninstall() or synchronize_irq() before freeing dev_priv->cman:

CPU0                              CPU1
vmw_shutdown()
  vmw_pm_freeze()
    vmw_release_device_late()
      vmw_cmdbuf_man_destroy()
        cancel_work_sync(...)
        kfree(man)
                                  vmw_thread_fn()
                                    vmw_cmdbuf_irqthread(dev_priv->cman)
                                      spin_lock(&man->lock)
                                        <-- use-after-free

This can also re-arm man->work after cancel_work_sync().  In addition,
skipping vmw_irq_uninstall() leaves SVGA_REG_IRQMASK unmasked, pending IRQ
status unacknowledged, and PCI MSI/MSI-X vectors enabled across kexec.

[Severity: Medium]
Does vmw_shutdown() leave mksGuestStats PPN registrations and video overlays
active across kexec?

Unlike vmw_driver_unload(), vmw_pm_freeze() never calls
vmw_mksstat_remove_all() to issue hypervisor_ppn_reset_all(), so guest PPNs
registered via hypervisor_ppn_add() remain registered with the hypervisor
after the next kernel reuses those pages.

It also skips vmw_overlay_close() and vmw_overlay_pause_all(), leaving any
active video overlay BO pinned in VRAM or GMR where ttm_device_swapout()
cannot evict it.

[Severity: Medium]
Will VMW_PL_GMR mappings stay bound in the SVGA device across kexec?

vmw_release_device_early() only calls ttm_resource_manager_evict_all() on
VMW_PL_MOB and relies on ttm_device_swapout() to unbind VMW_PL_GMR BOs.
ttm_bo_swapout_cb() skips pinned BOs (such as active video overlays) and
imported DMA-BUF BOs with TTM_TT_FLAG_EXTERNAL.

Because ttm_bo_swapout() also uses trylock_only =3D true, any GMR BO whose
reservation lock is held by unfrozen userspace is skipped as well, leaving
stale GMR2 guest page mappings pointing into memory reused by the next
kernel.

[Severity: Medium]
Should vmw_shutdown() call vmw_mksstat_remove_all() to reset hypervisor
mksGuestStats PPN mappings before kexec?

Both mksstat_init_kern_id() (under CONFIG_DRM_VMWGFX_MKSSTATS) and
vmw_mksstat_add_ioctl() register guest PFNs with the hypervisor via
hypervisor_ppn_add().  Without vmw_mksstat_remove_all() calling
hypervisor_ppn_reset_all(), those mappings outlive kexec into reused pages.

[Severity: Medium]
Does calling vmw_pm_freeze() on every shutdown and reboot trigger unnecessa=
ry
GPU readbacks and shmem swapout for state that is immediately discarded?

vmw_resource_evict_all() runs synchronous GPU readbacks for dirty resources,
and the ttm_device_swapout() loop allocates GFP_KERNEL shmem pages to copy
every unpinned BO page by page.  This adds shutdown latency and reclaim or
OOM pressure, especially after swapoff.

Because ttm_device_swapout() restarts from TTM_PL_SYSTEM on each iteration,
swapping BOs from VMW_PL_GMR or VMW_PL_SYSTEM rescans already-swapped BOs in
O(N^2) time.  A dedicated shutdown path that unbinds without readback, evic=
ts
MOB and GMR managers, and takes down object tables would avoid this overhea=
d.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222222511.3490=
860-1-martin.minkus@gmail.com?part=3D1
