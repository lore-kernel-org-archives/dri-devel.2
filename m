Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84118606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 06:06:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fjJOgn+I
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DF21210F807;
	Wed, 16 Dec 2026 06:06:09 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4B22F10F7E7;
 Wed, 16 Dec 2026 06:06:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 14F1740461;
 Wed, 16 Dec 2026 06:06:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE6541F00936;
 Wed, 16 Dec 2026 06:06:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797401163;
 bh=mv1r6Oe41TeQ0FojVRbIF9Kyk6rR3dseRrTQC9YZGLg=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=fjJOgn+I9ZxZudSW0P4JuqA472aSqr8qQa3ZOXvWRI419KlZ04j2y5qr18P4wt3Xo
 97ISbYYM5CbaeOkHZInzjMFJSZHAsH0yro9147EO62/1IbhgpgLoRyrI7doK4Fg4OH
 p+x2RZpcMXy4OQp1qedveFjTOfhYLAH3kpRSoCrxDvukA2ChGwWfaFlLrHRku1HCOx
 o/xOIxmrB9oi+BQ1HvNHxWDeBAZhqiT0LvkWdIpcdkFpxjnp4mWVmkP7VG4ZZr32Dp
 Lpw76QLi701SKROT2YoWXHhHm7BT9TmBxYzY3csnxmdIjGnnWzDn3MLhnKjp0mH+/X
 vHXo3Yqlh6qLw==
Message-ID: <sashiko-outbox-272244@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 11/29] drm/xe: Track BOs backed at a sub-optimal page
 order
To: "Matthew Brost" <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261216054429.1443990-12-matthew.brost@intel.com>
References: <20261216054429.1443990-1-matthew.brost@intel.com>
 <20261216054429.1443990-12-matthew.brost@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 06:06:02 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] drm/xe: device unplug gutting leaves BOs on defrag list
- [Low] drm/xe: unconditional defrag.lock spinlock in
  xe_ttm_bo_destroy()
--

commit f4adc75e40dbc48335d0fac5f860150adabbd309
Author: Matthew Brost <matthew.brost@intel.com>

drm/xe: Track BOs backed at a sub-optimal page order

This commit adds per-device list tracking for device BOs whose TT pages were
allocated below the pool's beneficial order, updating list membership on
moves, pin/unpin, purgeable state changes, shrinker purges, and destruction.

> diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> index d55cddaa529a1..3d8d251992a13 100644
> --- a/drivers/gpu/drm/xe/xe_bo.c
> +++ b/drivers/gpu/drm/xe/xe_bo.c

[ ... ]

> +static void __xe_bo_defrag_remove(struct xe_bo *bo)
> +{
> +	struct xe_device *xe =3D xe_bo_device(bo);
> +
> +	/*
> +	 * dma-resv optional version, should only be directly when BO being
> +	 * destroyed
> +	 */
> +
> +	guard(spinlock)(&xe->mem.defrag.lock);
> +	if (!list_empty(&bo->defrag_link))
> +		list_del_init(&bo->defrag_link);
> +}

[Severity: Low]
Does __xe_bo_defrag_remove() need to acquire the device-global
xe->mem.defrag.lock on every BO destruction?

xe_ttm_bo_destroy() calls __xe_bo_defrag_remove() unconditionally, so kernel
BOs, imported dma-buf sg BOs, non-system BOs, and BOs on unsupported VFs all
take xe->mem.defrag.lock during teardown even though xe_bo_needs_defrag() c=
an
never track them.

Checking the immutable eligibility criteria (xe_bo_defrag_supported(),
ttm_bo_type_device, and XE_BO_FLAG_SYSTEM) before taking the spinlock would
avoid unnecessary lock contention against moves and the defrag worker.

[ ... ]

> @@ -1530,6 +1664,15 @@ static long xe_bo_shrink_purge(struct ttm_operatio=
n_ctx *ctx,
>  	if (lret > 0) {
>  		xe_ttm_tt_account_subtract(xe, bo->ttm);
>  		update_global_total_pages(bo->bdev, -(long)tt->num_pages);
> +
> +		/*
> +		 * The pages are gone, so a tracked BO no longer needs defrag.
> +		 * This shrinker purge path frees pages without going through
> +		 * xe_bo_move(), so drop any stale defrag list entry here. Ghost
> +		 * bos are never tracked, so guard for real xe bos.
> +		 */
> +		if (xe_bo_is_xe_bo(bo))
> +			xe_bo_defrag_remove(ttm_to_xe_bo(bo));
>  	}

[Severity: Low]
Can PCI unplug gutting also free a tracked BO's pages without removing it f=
rom
xe->mem.defrag.list?

On device removal, xe_bo_pci_dev_remove_all() evicts XE_PL_TT via
ttm_resource_manager_evict_all().  For non-exported BOs, xe_evict_flags()
returns purge_placement (num_placement =3D=3D 0), so ttm_bo_evict() calls
ttm_bo_pipeline_gutting() directly and bypasses xe_bo_move().

That unpopulates bo->ttm and frees bo->resource while leaving the BO on
xe->mem.defrag.list until userspace closes the handle and xe_ttm_bo_destroy=
()
unlinks it.  Calling xe_bo_defrag_remove() when returning purge_placement in
xe_evict_flags() would keep the list invariant intact.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216054429.1443=
990-1-matthew.brost@intel.com?part=3D11
