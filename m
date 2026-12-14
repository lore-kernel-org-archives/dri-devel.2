Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BE9D606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 07:13:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fANiSB8r
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6656110E178;
	Mon, 14 Dec 2026 07:13:20 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B521910E178
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 07:13:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7D4404024B;
 Mon, 14 Dec 2026 07:13:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D78E1F00936;
 Mon, 14 Dec 2026 07:13:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797232394;
 bh=xEbsgzmeUMm+tF+Ah9D89ZwryXNuJyuDAUV/iI8kkME=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=fANiSB8rlZdiADGrS5apcQzDH1Su/D4L3+olbDmhThMG7qrn4IrxBHn1LsnB/SmMK
 XmYfAxvqBwx3b5GfB0ELqd1e6T4BohGmn5Jo192ucTqMDkQCa98QLiWsZWW2H49el/
 Zu3T5FyPThseHu1aYlbpcr6CF0sKv/Bb9mXKCjsugOD4ocacC3FTvLXhpJgTVikHP0
 1RE/Kj4zWKO9sSl2W4+p+pwGsRkzlcSZMFNyleGtmsQkV4ZWjpEF80CvS0GsW84pD9
 7QglHZ6oTHvsS4InlXmSm7yzzhA/5WwNmicK0hA4xzBld+jrr1hWJDj7Q07lZgcC3w
 S8Ml1x6MZIYjA==
Message-ID: <sashiko-outbox-267962@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] fbdev: cirrusfb: Release resources on the last
 framebuffer reference
To: "Shuo Qin" <23159100078@stu.xidian.edu.cn>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261214070122.51492-3-23159100078@stu.xidian.edu.cn>
References: <20261214070122.51492-3-23159100078@stu.xidian.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 07:13:13 +0000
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] fbdev: cirrusfb: deferring bus teardown to cirrusfb_destroy()
  breaks remove()
- [Medium] fbdev: cirrusfb: module unload UAF in cirrusfb_destroy()
  after module_put()
- [Low] fbdev: cirrusfb: missing Fixes trailer for laguna_mmio unmap fix
--

commit 644b171c3d0b067c7b07a112e8d9d89e26c45ef9
Author: Shuo Qin <23159100078@stu.xidian.edu.cn>

> fbdev: cirrusfb: Release resources on the last framebuffer reference
>
> An open file can keep fb_info alive past unregister_framebuffer().
> Releasing it in cirrusfb_cleanup() triggers the reference count warning
> and drops resources that the remaining users can still access.
>
> Move the colormap, mappings and framebuffer cleanup to fb_destroy and
> keep the parent device alive until then. Track the VGA port reservation
> per device so a delayed cleanup only releases its own ports. Unmap the
> Laguna register window when present and balance PCI enablement on both
> failure and final cleanup.
>
> Co-developed-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Bin Yu <byu@xidian.edu.cn>
> Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
> Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
> Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>

[Severity: Low]
This fixes the inverted NULL check for laguna_mmio in cirrusfb_pci_unmap().
Should this include:

  Fixes: 6e30fc086d00 ("cirrusfb: add mmio registers for Laguna chipsets")

> diff --git a/drivers/video/fbdev/cirrusfb.c b/drivers/video/fbdev/cirrusf=
b.c
> index 8e6fca3b2fed7..f89961a61da27 100644
> --- a/drivers/video/fbdev/cirrusfb.c
> +++ b/drivers/video/fbdev/cirrusfb.c

[ ... ]

> @@ -1963,11 +1963,23 @@ static void cirrusfb_zorro_unmap(struct fb_info *=
info)
>  }
>  #endif /* CONFIG_ZORRO */
> =20
> +static void cirrusfb_destroy(struct fb_info *info)
> +{
> +	struct cirrusfb_info *cinfo =3D info->par;
> +	struct device *dev =3D info->device;
> +
> +	fb_dealloc_cmap(&info->cmap);
> +	cinfo->unmap(info);
> +	framebuffer_release(info);
> +	put_device(dev);
> +}

[Severity: High]
Can deferring cinfo->unmap() to cirrusfb_destroy() leave bus resources
claimed and the PCI device enabled after .remove() returns?

When /dev/fbX stays open across unbind or hot-unplug,
unregister_framebuffer() returns without invoking cirrusfb_destroy().
PCI BARs, legacy VGA ports, PCI enablement, and Zorro reservations remain
held after .remove(), so rebinding or handing over to another driver
(such as cirrus-qemu via aperture_remove_conflicting_pci_devices()) fails
with -EBUSY.

On PCI hot-unplug, pci_destroy_dev() calls pci_free_resources() right
after .remove(), unlinking the BARs together with cirrusfb's still-busy
child resources.  When the fd later closes, pci_release_regions() either
leaks those detached nodes or releases a newly hot-plugged device's live
region at the same address, and pci_disable_device() runs on a removed
device.

Because cirrusfb_destroy() also runs from fb_release() without
device_lock(&pdev->dev), pci_disable_device() can race with a newly
probing driver:

CPU0 (fb_release)                 CPU1 (new driver probe)
cirrusfb_pci_unmap()
  pci_release_regions(pdev)
  pci_disable_device(pdev)
    atomic_dec_return(enable_cnt)
    /* drops 1 -> 0 */
                                  pci_enable_device_flags()
                                    /* enable_cnt 0 -> 1 */
                                  pci_request_regions()
                                  pci_set_master()
    do_pci_disable_device(pdev)  <-- disables active device

On Zorro boards, closing a stale fd after .remove() also calls
cirrusfb_release() -> switch_monitor(cinfo, 0) -> WSFR(), writing to
hardware registers after the driver has unbound.

> +
>  /* function table of the above functions */
>  static const struct fb_ops cirrusfb_ops =3D {
>  	.owner		=3D THIS_MODULE,
>  	.fb_open	=3D cirrusfb_open,
>  	.fb_release	=3D cirrusfb_release,
> +	.fb_destroy	=3D cirrusfb_destroy,

[Severity: Medium]
Can wiring cirrusfb_destroy() into .fb_destroy cause a module unload
use-after-free when cirrusfb is built as a module?

In drivers/video/fbdev/core/fb_chrdev.c:fb_release(),
module_put(info->fbops->owner) runs before put_fb_info(info).  If the
device was unbound while /dev/fbX was open and the last fd closes, a
concurrent rmmod can free cirrusfb.ko before or during cirrusfb_destroy():

CPU0 (fb_release)                 CPU1 (rmmod cirrusfb)
module_put(info->fbops->owner)
  /* refcount drops to 0 */
unlock_fb_info(info)
                                  delete_module()
                                    /* frees cirrusfb.ko */
put_fb_info(info)
  fb_info->fbops->fb_destroy()  <-- use-after-free

The same race exists in fb_open() if rmmod runs between get_fb_info() and
try_module_get(), causing put_fb_info() to call cirrusfb_destroy() in
freed module text.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214070122.5149=
2-3-23159100078@stu.xidian.edu.cn?part=3D1
