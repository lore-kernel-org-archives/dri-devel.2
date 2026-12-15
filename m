Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B9CF606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 11:12:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P/dHEC45
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6C8F710FDB7;
	Tue, 15 Dec 2026 11:12:13 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7942510FDB5
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 11:12:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4331843BC0;
 Tue, 15 Dec 2026 11:12:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11DA61F00936;
 Tue, 15 Dec 2026 11:12:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797333127;
 bh=NiW6fyRlx5Sv2p3ph1xcblJWptFbamVNUyzuVnFYlqA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=P/dHEC45I9SUZlxLeaC3vOeNULdkWZR4kAV5VpRNbVh7jODl+31tMPvTvzq4xzqqt
 gdhLu3W50KjkTxPJPrBrsk3DbM7Tz0vDZLJ7XbO0UW03cq2OAx8oYRQ/yiwvEjaL0f
 7scaDCBdEqlewuPZdKMGNJCHugWMl06MbWe6wbXtwomUn+AIOWcuEiZ8lJAGp3rMt7
 5XwEF8cYlV4Kfa+hVgCFEhHvHnHwtLqJLHdRp11TpxGAwuiiHHVEtA2dDwjxdOOBr+
 nqGN49Adz0ZSDmoQdATvGq7wawHhV8DjO5L56/bPwACyXBAL6HWa9hJwBBl1A86L+x
 W7eoA9+yT6o0w==
Message-ID: <sashiko-outbox-270463@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] fbdev: matrox: Balance PCI device enablement
 with pcim_enable_device()
To: "Shuo Qin" <23159100078@stu.xidian.edu.cn>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261215110125.86926-2-23159100078@stu.xidian.edu.cn>
References: <20261215110125.86926-1-23159100078@stu.xidian.edu.cn>
 <20261215110125.86926-2-23159100078@stu.xidian.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 11:12:06 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] fbdev: matrox: pcim_enable_device() tears down active IRQ on
  deferred remove
--

commit ffdaec1787e67b7b61718740abca39769f596148
Author: Shuo Qin <23159100078@stu.xidian.edu.cn>

fbdev: matrox: Balance PCI device enablement with pcim_enable_device()

This commit replaces pci_enable_device() with pcim_enable_device() in
matroxfb_probe() so PCI device enablement is automatically balanced on probe
failure and driver detach.

Link: https://lore.kernel.org/r/20261214070122.51492-5-23159100078@stu.xidi=
an.edu.cn

> diff --git a/drivers/video/fbdev/matrox/matroxfb_base.c b/drivers/video/f=
bdev/matrox/matroxfb_base.c
> index ac04a19b68492..8772f62fb2166 100644
> --- a/drivers/video/fbdev/matrox/matroxfb_base.c
> +++ b/drivers/video/fbdev/matrox/matroxfb_base.c
> @@ -2069,9 +2069,8 @@ static int matroxfb_probe(struct pci_dev* pdev, con=
st struct pci_device_id* dumm
>  		return -ENODEV;
>  	}
>  	pci_read_config_dword(pdev, PCI_COMMAND, &cmd);
> -	if (pci_enable_device(pdev)) {
> +	if (pcim_enable_device(pdev))
>  		return -1;
> -	}
> =20
>  	minfo =3D kzalloc_obj(*minfo);
>  	if (!minfo)

[Severity: High]
Can pcim_enable_device() tear down the PCI IRQ mapping while matrox_irq is
still active?

When userspace holds the framebuffer open and calls FBIO_WAITFORVSYNC,
matroxfb_enable_irq() registers matrox_irq and unmasks VSYNC interrupts in
M_IEN.  matroxfb_disable_irq() only runs from matroxfb_release() when
minfo->userusecount reaches 0.

On PCI driver detach while minfo->usecount is non-zero, matroxfb_remove()
sets minfo->dead =3D 1 and returns early without freeing the IRQ.
__device_release_driver() then immediately runs devres_release_all() ->
pcim_disable_device() -> pci_disable_device() -> pcibios_disable_device().

On x86 with ACPI IOAPIC, acpi_pci_irq_disable() -> mp_unmap_irq() frees
mp_chip_data, apic_chip_data, and the irq_desc while M_IEN is still enabled,
causing a use-after-free in hardirq context and leaking struct irqaction.
On final close, matroxfb_disable_irq() then calls free_irq() on a freed IRQ.

In addition, matroxfb_dh_ioctl() does not check minfo->dead for
FBIOGET_VBLANK or FBIO_WAITFORVSYNC, so an open CRTC2 user can still call
matroxfb_enable_irq() after pcim_disable_device() has run.

Should matroxfb_remove() disable and free the IRQ (and guard
matroxfb_enable_irq() against minfo->dead) before returning?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215110125.8692=
6-1-23159100078@stu.xidian.edu.cn?part=3D2
