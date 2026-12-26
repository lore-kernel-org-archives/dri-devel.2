Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7BE3606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 26 Dec 2026 19:18:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aw/E98u3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 400D710E73E;
	Sat, 26 Dec 2026 19:18:02 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 435E810E73E
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 19:17:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E212B43AC9;
 Sat, 26 Dec 2026 19:17:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5BEF1F000DA;
 Sat, 26 Dec 2026 19:17:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798312675;
 bh=Xege0Mr+B9EGA8v1yV40P1zYlzOVTonhZdz4J/N8YNg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Aw/E98u3pfW1hMrEOvwCEUG2yRAKimNRq+Hpbejb30KUJxM7XL8LqsKv2KQ6Tzd2Z
 NTu2Jwjz4O1JzAfQ+iQ2ZaM8A/lpWBLa8hg75YNY1BpWa0g5UJJxot/KMkJQU34/SG
 dncuRsvUOIB3MYxEuGL0dyHT4L1i/xlJPZ0lkRgyOaQpVp1x0PXW2bL76mfu69FrE/
 iRFLcQMi5/CKLjrIrfhcPkfghA4qJ5G41guBCmn3lDMZGhSNw/AbFRf22pDc5DS3PO
 aFgIW0el0Ybys2ISeAzFxVNA7ZMXZn5Cp/78Fe9H5bM/8TLmQpgJKOddWyjVg0uAZU
 kz1Js6DNsXS+A==
Message-ID: <sashiko-outbox-289197@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/7] drm/imagination: Fix UAF of GEMs freed before
 the MMU flush
To: "Gyeyoung Baek" <gye976@gmail.com>
Cc: dri-devel@lists.freedesktop.org, media-ci@linuxtv.org
In-Reply-To: <20261227-pvr-vm-bind-v3-prep-v2-4-fb534da51a76@gmail.com>
References: <20261227-pvr-vm-bind-v3-prep-v2-0-fb534da51a76@gmail.com>
 <20261227-pvr-vm-bind-v3-prep-v2-4-fb534da51a76@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 26 Dec 2026 19:17:55 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/imagination: pvr_vm_gpuva grows from kmalloc-128 to
  kmalloc-192
--

commit b3a239b42277ef9418554b083e8ebfe31bb4a2d6
Author: Gyeyoung Baek <gye976@gmail.com>

drm/imagination: Fix UAF of GEMs freed before the MMU flush

This commit defers unlinking removed VAs until after the MMU flush by
collecting them on a per-op list, and flushes immediately whenever any VA
was removed rather than only for unmap operations.

Link: https://lore.kernel.org/r/sashiko-outbox-203591@kernel.org/
Link: https://lore.kernel.org/r/20261114062448.1513-1-arpe1618@gmail.com/

> diff --git a/drivers/gpu/drm/imagination/pvr_vm.c b/drivers/gpu/drm/imagi=
nation/pvr_vm.c
> index 9cac9a99a895e..9fe8d0f96ce45 100644
> --- a/drivers/gpu/drm/imagination/pvr_vm.c
> +++ b/drivers/gpu/drm/imagination/pvr_vm.c
> @@ -113,6 +113,9 @@ struct dma_resv *pvr_vm_get_dma_resv(struct pvr_vm_co=
ntext *vm_ctx)
>  struct pvr_vm_gpuva {
>  	/** @base: The wrapped drm_gpuva object. */
>  	struct drm_gpuva base;
> +
> +	/** @unlink_entry: Entry in &pvr_vm_bind_op.unlink_vas. */
> +	struct list_head unlink_entry;
>  };

[Severity: Low]
Does adding struct list_head unlink_entry here push struct pvr_vm_gpuva
from kmalloc-128 into kmalloc-192 on 64-bit systems?

struct drm_gpuva is 120 bytes on 64-bit, leaving 8 bytes of headroom in
kmalloc-128.  Adding a 16-byte struct list_head grows struct pvr_vm_gpuva
to 136 bytes, adding 64 bytes of slab overhead and an extra cacheline
zeroed for every live mapping and every map or unmap preallocation.

Since bind_op.unlink_vas only needs push, an emptiness check, and a single
drain pass in pvr_vm_bind_op_unlink_vas(), an 8-byte singly-linked next
pointer (or struct llist_node) would keep struct pvr_vm_gpuva at 128 bytes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-pvr-vm-bin=
d-v3-prep-v2-0-fb534da51a76@gmail.com?part=3D4
