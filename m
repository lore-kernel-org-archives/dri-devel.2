Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E94D2606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 23:06:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kcUvmUjJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 33D4B10EB63;
	Mon, 28 Dec 2026 23:06:53 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D559210EB63
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 23:06:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8A78843B25;
 Mon, 28 Dec 2026 23:06:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59C511F000D9;
 Mon, 28 Dec 2026 23:06:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798499204;
 bh=+aJQNxgCKK/Caki1VUsHymJqz4L4uSrWQKUsOUi+CkU=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=kcUvmUjJFg4B9Yod3Bm3rs7SaR0SO7HRSqWl/bB9g1nyXZApUUk2W2rXYr4yzm8U2
 3ZEUtBPiW2OmCiRVE9YcdjfpfLeY3Ps+mu/S5H9iDuutdCN1xOLioV805aHhTFC93+
 7AOoQeA1cOo9VhkYmaqVjuh4ocHQVP0sE8XhFBtsV4UMo9az/8Z9ir3kVsSzVy6LvW
 lZeRU3IolXsClacbxpiPbVQzDFcLBZa5Es1j2XM27Q1VJyNprKtzhJxd5VjRKNrMAO
 3m+TEe1mbddIy1KwQIZ2707dyrsvvlNGcZ3o6YamviNJF3gclivl9zKO8FtRnTOKFV
 QQJ1K08W1Jgpg==
Message-ID: <sashiko-outbox-290978@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] drm/vmwgfx: Reset the device on probe if it is
 still configured
To: "Zack Rusin" <zack.rusin@broadcom.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261228224747.1196706-2-zack.rusin@broadcom.com>
References: <20261228224747.1196706-1-zack.rusin@broadcom.com>
 <20261228224747.1196706-2-zack.rusin@broadcom.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 23:06:43 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/vmwgfx: pci_set_master() called before
  SVGA_REG_CONFIG_DONE reset
--

commit e0f8d1da1105c223b966f70a09560dded4928aa5
Author: Zack Rusin <zack.rusin@broadcom.com>

drm/vmwgfx: Reset the device on probe if it is still configured

This commit clears SVGA_REG_CONFIG_DONE during vmw_driver_load() when the
device is already configured, so stale object tables and guest-backed objec=
ts
from a previous kernel are dropped after kexec.

> diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c b/drivers/gpu/drm/vmwgfx=
/vmwgfx_drv.c
> index 0f101aedb49a0..78fa6a59a24da 100644
> --- a/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c
> +++ b/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c
> @@ -995,6 +995,15 @@ static int vmw_driver_load(struct vmw_private *dev_p=
riv, u32 pci_id)
>  		goto out_err0;
>  	}
> =20
> +	/*
> +	 * After a kexec the device can still use the previous kernel's object
> +	 * tables, which are in memory that now belongs to this kernel. Clear
> +	 * CONFIG_DONE before changing display visibility so the device drops
> +	 * them.
> +	 */
> +	if (vmw_read(dev_priv, SVGA_REG_CONFIG_DONE))
> +		vmw_write(dev_priv, SVGA_REG_CONFIG_DONE, 0);

[Severity: Medium]
Does calling pci_set_master() earlier in vmw_setup_pci_resources() reopen a
DMA window before SVGA_REG_CONFIG_DONE is cleared here?

On kexec from an older kernel, pci_device_shutdown() clears
PCI_COMMAND_MASTER while SVGA_REG_CONFIG_DONE remains set and the device
still holds the previous kernel's object tables and queued command buffers.

If the device or vIOMMU gates pending DMA on PCI_COMMAND_MASTER, re-enabling
bus mastering in vmw_driver_load() -> vmw_setup_pci_resources() lets that
stale state DMA into memory now owned by the new kernel before this reset
runs.

Moving pci_set_master() to right after clearing SVGA_REG_CONFIG_DONE (before
vmw_irq_install()) would keep bus mastering disabled until the old state is
dropped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228224747.1196=
706-1-zack.rusin@broadcom.com?part=3D1
