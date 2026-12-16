Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8880E606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 13:12:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OasqE2Wq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EEA7511287F;
	Wed, 16 Dec 2026 13:12:11 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8076611287F
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 13:12:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C929B609F6;
 Wed, 16 Dec 2026 13:12:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CDA41F00936;
 Wed, 16 Dec 2026 13:12:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797426725;
 bh=PSze510dBFYQpZAj/O4ixm+LOVoDw5OzLsje2a8WpS4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=OasqE2Wq46xahht9GPvs563SObPtmr26BWm1HQugMS9UBj3UzvosdyJlJB9gI7Lys
 GpO+gL2ifOuPKZFCLBZmX62zKB6zoTd2+U6smY6HHMWCb7Kjc8sz/LKWG7XTtBpUOX
 1zVFlnu7FjPno5ZFd/loBkIRwTTACp94HweG+o/2dKoiGNOMGETodN/87C5bNtEZ49
 mxeK7yqsikeHzMvfCSa/PzedGqLRGWO7Cpl9joOuN7hCfQWeTPuXdtSRqywzqy6YHb
 C2NHH8HjVinkC4Ug4lHKCujwwBce3ouZCCHiOZLhEqYBQQJTs52ACjxwyuMHVM2bt4
 +/Rl+3tmy7yfQ==
Message-ID: <sashiko-outbox-273049@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 3/4] drm/imagination: Improve some logging in error
 paths
To: "Alexandru Dadu" <alexandru.dadu@imgtec.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261216-b4-simplify-mips-pte-defs-v7-3-b609c462ed84@imgtec.com>
References: <20261216-b4-simplify-mips-pte-defs-v7-0-b609c462ed84@imgtec.com>
 <20261216-b4-simplify-mips-pte-defs-v7-3-b609c462ed84@imgtec.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 13:12:05 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/imagination: wrong count and %d format in
  pvr_vm_get_pt_phys_addrs()
--

commit 46f6fa80db88db8ca2efe0550c3d497676268f68
Author: Matt Coster <opensource@mtcoster.net>

drm/imagination: Improve some logging in error paths

This commit adds drm_err() messages when mapping an already mapped
firmware object, unmapping an already unmapped firmware object, or
passing too few DMA address slots to pvr_vm_get_pt_phys_addrs().

> diff --git a/drivers/gpu/drm/imagination/pvr_vm_mips.c b/drivers/gpu/drm/=
imagination/pvr_vm_mips.c
> index a2759c85302d7..9bc24693ba18a 100644
> --- a/drivers/gpu/drm/imagination/pvr_vm_mips.c
> +++ b/drivers/gpu/drm/imagination/pvr_vm_mips.c

[ ... ]

> @@ -279,8 +280,12 @@ pvr_vm_get_pt_phys_addrs(struct pvr_device *pvr_dev,=
 u64 *phys_addrs, u32 max_nu
>  	static_assert(PVR_MIPS_PT_PAGE_COUNT * PAGE_SIZE >=3D
>  		      PVR_MIPSFW_MAX_NUM_PAGETABLE_PAGES * PVR_MIPSFW_PAGE_SIZE_4K);
> =20
> -	if (max_num_addrs < PVR_MIPSFW_MAX_NUM_PAGETABLE_PAGES)
> +	if (max_num_addrs < PVR_MIPSFW_MAX_NUM_PAGETABLE_PAGES) {
> +		drm_err(from_pvr_device(pvr_dev),
> +			"Minimum %zu pages required for FW PT, but only %d DMA address slots =
were provided\n",
> +			ARRAY_SIZE(vm_data->pt_pages), max_num_addrs);
>  		return -EINVAL;
> +	}

[Severity: Low]
Should this log PVR_MIPSFW_MAX_NUM_PAGETABLE_PAGES instead of
ARRAY_SIZE(vm_data->pt_pages)?

vm_data->pt_pages is sized in host PAGE_SIZE units, so on 16 KiB or 64 KiB
page-size kernels ARRAY_SIZE(vm_data->pt_pages) is 1 while
PVR_MIPSFW_MAX_NUM_PAGETABLE_PAGES is 4.  If max_num_addrs is 2, this logs
that at least 1 page is required when 2 slots were provided.

Also, max_num_addrs is u32, so %u would match its type better than %d.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-b4-simplif=
y-mips-pte-defs-v7-0-b609c462ed84@imgtec.com?part=3D3
