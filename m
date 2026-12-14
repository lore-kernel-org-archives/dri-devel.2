Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE5DB606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 07:14:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FxTw/w71
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3282A10E54D;
	Mon, 14 Dec 2026 07:14:37 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B224D10E54D
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 07:14:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 83306443B0;
 Mon, 14 Dec 2026 07:14:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 540641F00936;
 Mon, 14 Dec 2026 07:14:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797232470;
 bh=rfBEICp1v7biwJ3KOQ7meNdzbUIYYwsu8WhYPt6pmIc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=FxTw/w71ZWxu3h9eJngVRDi8TwpGP239PrHfPeTdRMsmefa9xwNdK7og3N8kw2oqD
 bw13Itfi0oyUXrTYyVvmFNPwztWagDHGVlljQCDVk12Abf/REQYfHDY0Uv7vvmOlnD
 scZ9sRtxVldp4xDuS2gCVtdjtw31CWSLXE+2d0nIrYWXbZ7xJBLW9zeAx8kjPYCgGS
 x0qU6cqx0cMl1osCG+/4Jbhht60sHKK8JrqTrYKeBUM30F3nKJEiYTozCQ2sxhcJ19
 hq+9+VJjUpJ4unfqF07E2/biW0pF+26nyFJdI2b4cEwpUUT55zZpRO2ycPk2D4OwDq
 ARInQA/h/UedQ==
Message-ID: <sashiko-outbox-267963@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] fbdev: matrox: Keep mappings alive until deferred
 removal completes
To: "Shuo Qin" <23159100078@stu.xidian.edu.cn>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261214070122.51492-5-23159100078@stu.xidian.edu.cn>
References: <20261214070122.51492-5-23159100078@stu.xidian.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 07:14:29 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] fbdev: matrox: deferred iounmap() exposes reassigned PCI BARs
  via /dev/fbN
- [Medium] fbdev: matrox: deferred release_mem_region() runs after PCI
  BAR detachment
- [Medium] fbdev: matrox: deferred pci_disable_device() races with PCI
  driver rebind
- [Medium] fbdev: matrox: deferred pci_disable_device() touches stale
  removed pci_dev
--

commit eb38e70b5cd09d8a3077ab783976353686ee4563
Author: Shuo Qin <23159100078@stu.xidian.edu.cn>

fbdev: matrox: Keep mappings alive until deferred removal completes

This commit replaces devm_request_mem_region(), devm_ioremap(),
devm_ioremap_wc(), and pcim_enable_device() with manual resource
management in matroxfb so that mappings and the PCI device stay active
until deferred removal completes on last close.

Link: https://lore.kernel.org/r/20260813130207.C1F8E1F000E9@smtp.kernel.org

> diff --git a/drivers/video/fbdev/matrox/matroxfb_base.c b/drivers/video/f=
bdev/matrox/matroxfb_base.c
> index 24d312c29fb64..c1890aca5054d 100644
> --- a/drivers/video/fbdev/matrox/matroxfb_base.c
> +++ b/drivers/video/fbdev/matrox/matroxfb_base.c
> @@ -374,6 +374,12 @@ static void matroxfb_remove(struct matrox_fb_info *m=
info, int dummy)
>  	unregister_framebuffer(&minfo->fbcon);
>  	matroxfb_g450_shutdown(minfo);
>  	arch_phys_wc_del(minfo->wc_cookie);
> +	iounmap(minfo->video.vbase.vaddr);
> +	iounmap(minfo->mmio.vbase.vaddr);

[Severity: High]
Can deferring iounmap() until final close expose reassigned PCI BARs to
userspace through an open /dev/fbN file descriptor?

When the PCI device is hot-removed while /dev/fbN is open,
matroxfb_remove() returns early without unmapping video or MMIO memory,
and pci_destroy_dev() -> pci_free_resources() releases the BARs from
iomem_resource so those physical ranges can be assigned to another device.

Because fb_io_read(), fb_io_write(), fb_io_mmap(), and
matroxfb_setcolreg() do not check minfo->dead, a local user holding
/dev/fbN open can keep reading and writing an unrelated PCI device's
memory and MMIO registers without CAP_SYS_RAWIO.

> +	release_mem_region(minfo->video.base, minfo->video.len_maximum);
> +	release_mem_region(minfo->mmio.base, minfo->mmio.len);

[Severity: Medium]
Will these deferred release_mem_region() calls run after PCI core has
already detached the parent BAR resources from iomem_resource?

On PCI hot-removal while minfo->usecount is non-zero, matroxfb_remove()
returns early, and pci_destroy_dev() -> pci_free_resources() calls
release_resource() on each BAR.  Holding pci_dev_get() does not prevent
that, so both matroxfb child regions are unlinked without being freed.

When the last close later calls release_mem_region(), __release_region()
cannot find the detached regions, logs "Trying to free nonexistent
resource" warnings, and leaks both struct resource objects; if a newly
probed device reused the same range, it frees that active device's region.

> +	pci_disable_device(minfo->pcidev);

[Severity: Medium]
What prevents deferred pci_disable_device() from racing with a newly
binding driver after sysfs unbind?

When pci_remove_matrox() returns early during unbind while /dev/fbN is
open, device_release_driver_internal() drops device_lock(&pdev->dev) with
pdev->enable_cnt still at 1.  A rebinding driver can then probe pdev while
the last close runs pci_disable_device() without device_lock:

CPU0 (deferred close)             CPU1 (rebind under device_lock)
matroxfb_release()
  matroxfb_remove()
    pci_disable_device(pdev)
      enable_cnt 1 -> 0
                                  pci_enable_device(pdev)
                                  pci_set_master(pdev)
      do_pci_disable_device()       <-- clears PCI_COMMAND_MASTER
      pdev->is_busmaster =3D 0        <-- bitfield data race

This unlocked read-modify-write on PCI_COMMAND can disable bus mastering
for the rebound driver, and the non-atomic bitfield write to is_busmaster
races with msi_enabled, msix_enabled, and is_managed in the same 32-bit
word of struct pci_dev.

> +	pci_dev_put(minfo->pcidev);

[Severity: Medium]
Does holding pci_dev_get() prevent deferred pci_disable_device() from
touching a removed PCI device or bus?

pci_dev_get() only defers kfree(pdev); pci_destroy_dev() still detaches
the device without marking pci_dev_is_disconnected(), and pci_remove_bus()
still tears down the parent bus on hot-remove.

When the last close later runs pci_disable_device(),
do_pci_disable_device() still reads and writes PCI_COMMAND at
(pdev->bus, pdev->devfn) and invokes pcibios_disable_device().  If a new
device was rescanned at that BDF, this clears its PCI_COMMAND_MASTER bit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214070122.5149=
2-5-23159100078@stu.xidian.edu.cn?part=3D1
