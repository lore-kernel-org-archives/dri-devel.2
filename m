Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DCCA606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 02:17:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=apo4RHM4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 90AE610EDFE;
	Fri, 11 Dec 2026 02:17:01 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 95F9B10EDFE;
 Fri, 11 Dec 2026 02:16:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 944D56133C;
 Fri, 11 Dec 2026 02:16:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E7FD1F0092B;
 Fri, 11 Dec 2026 02:16:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796955414;
 bh=LZ4T0zNFtX7L71l0x3nuQLmdO742VMx4dXEQh7xUItg=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=apo4RHM4P26jJIg163IpM4jL3yNk27G8rZwV3dZw1r5Wde4aIkXptRB02DE5K0dYo
 z0mHHi8BN9TMdNcJUTckCrHHZpBiyP4pb1QSrthy3gEBYz/wcIC5GuPbDibj9h4z1i
 uHGI4DfJQTpkgGJYL+9eWgZQ+Oy0gDN/hvBZhoxklHFgPSbSNi5InbDZDwpQ+3v10W
 q9uQglM9W/kZQrGo/B24Jm8FzxOvqD89V356Z9CuihbWC8lhKOvGAcQ3zltPdieEsP
 SrLEitQ+zeXn/SITF0t9cAiP+kcdznDr3w+0vUbYCRjiF25W/nH+DUfPkG412el4TE
 5yqGQVy3laZhQ==
Message-ID: <sashiko-outbox-262355@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 11/30] drm/xe: Track BOs backed at a sub-optimal page
 order
To: "Matthew Brost" <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261211015728.724000-12-matthew.brost@intel.com>
References: <20261211015728.724000-1-matthew.brost@intel.com>
 <20261211015728.724000-12-matthew.brost@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 02:16:53 +0000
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
- [Low] drm/xe: xe_bo_needs_defrag() does not exclude purged BOs
--

commit e5fdd13ee48a663c5d87b3bc98137014b2720820
Author: Matthew Brost <matthew.brost@intel.com>

drm/xe: Track BOs backed at a sub-optimal page order

This commit adds per-device tracking of ttm_bo_type_device BOs whose TT
pages were allocated below the pool's beneficial order, updating membership
on moves, pin/unpin, purgeable state transitions, shrinker purges, and
destroy.

> diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> index ff5610ba4b740..382f4664287c9 100644
> --- a/drivers/gpu/drm/xe/xe_bo.c
> +++ b/drivers/gpu/drm/xe/xe_bo.c

[ ... ]

> +static bool xe_bo_needs_defrag(struct xe_bo *bo)
> +{
> +	struct ttm_buffer_object *ttm_bo =3D &bo->ttm;
> +	struct ttm_tt *tt =3D ttm_bo->ttm;
> +
> +	xe_bo_assert_held(bo);
> +
> +	/*
> +	 * Only BOs that may live in system memory: a BO without system
> +	 * placement in TT is merely evicted and will return to VRAM, so
> +	 * defragging its backing is wasted work. On pre-Xe2 DGFX this also
> +	 * excludes the BOs whose tt carries trailing FlatCCS backup pages,
> +	 * which the defrag copy does not preserve.
> +	 */
> +	return xe_bo_defrag_supported(xe_bo_device(bo)) &&
> +		ttm_bo->type =3D=3D ttm_bo_type_device && tt &&
> +		(bo->flags & XE_BO_FLAG_SYSTEM) &&
> +		!xe_bo_madv_is_dontneed(bo) &&
> +		ttm_tt_is_populated(tt) &&
> +		ttm_tt_is_beneficial_order_failed(tt) &&
> +		ttm_bo->resource && ttm_bo->resource->mem_type =3D=3D XE_PL_TT &&
> +		!xe_bo_is_pinned(bo);
> +}

[Severity: Low]
Should xe_bo_needs_defrag() also exclude purged BOs?

xe_bo_madv_is_dontneed() only checks for XE_MADV_PURGEABLE_DONTNEED, so a
BO in XE_MADV_PURGEABLE_PURGED passes.  On an integrated GPU, a purged BO
can be attached as a framebuffer and repopulated via __xe_pin_fb_vma() ->
xe_bo_validate(), as neither path rejects purged BOs.

If repopulation falls back below the beneficial order, __xe_unpin_fb_vma()
-> xe_bo_unpin_account() adds the purged BO to xe->mem.defrag.list.  The
worker in commit "drm/xe: Add a page defragmentation worker" then
wastefully allocates 2 MiB pages and copies discarded contents.

Checking !xe_bo_is_purged(bo) here, or requiring
bo->purgeable.state =3D=3D XE_MADV_PURGEABLE_WILLNEED, would keep purged BOs
off the defrag list.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211015728.7240=
00-1-matthew.brost@intel.com?part=3D11
