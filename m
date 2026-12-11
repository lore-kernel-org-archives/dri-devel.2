Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF242606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:20:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mdV82IwS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 26B5A10E2B0;
	Fri, 11 Dec 2026 07:20:48 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6369510E2B0;
 Fri, 11 Dec 2026 07:20:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1EBEA459A5;
 Fri, 11 Dec 2026 07:20:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAD211F00A11;
 Fri, 11 Dec 2026 07:20:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796973641;
 bh=eUneE9P5DxkHKmNSAK+NYuCT1Ol3XmAPB6NcZyhcof4=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=mdV82IwS9QZmf6uiXbQBbhmTObw6/Utg3dLWfvwiFPTiOV3FdHPRUTqwF9bTV1Yl1
 B6fdZq+6y/xaSx4CDXc15aAsA2xNU4emuF9KBoSuxDHHeI6MmH3FwRESzVGSUa1d3T
 6bhxVfo6KvBdYc5iHkSUtleFoBaekokB6qJyLLBQdVdPjsiKplSWvk/MO8jbwNT8Bk
 DeqodvgY+Q3iS92LNbxeECa0xUI7vt+/YYgRRt2OC1CnB0nVTQZYUkI34T0rK+125a
 +e1e146SvpF/+4AEZmmJsmEUHiV/aAhfDciY4ToXDdyXWRepfgaVxS5afYk/TE995q
 Pn8Bc3cXPEwcg==
Message-ID: <sashiko-outbox-262759@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 08/29] drm/ttm: Add ttm_bo_defrag()
To: "Matthew Brost" <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261211065042.961733-9-matthew.brost@intel.com>
References: <20261211065042.961733-1-matthew.brost@intel.com>
 <20261211065042.961733-9-matthew.brost@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 07:20:40 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/ttm: ttm_bo_defrag() double-counts borrowed pages via
  ttm_tt_populate()
- [Medium] drm/ttm: ttm_bo_defrag() leaks pages if ttm_tt_populate()
  fails post-alloc
--

commit e35c84982a4c5821b17c606520409304cc0540cf
Author: Matthew Brost <matthew.brost@intel.com>

drm/ttm: Add ttm_bo_defrag()

This commit adds ttm_bo_defrag() and an optional ttm_device_funcs.defrag
callback to re-back a buffer object with preallocated beneficial-order
pages while borrowing unchanged chunks from the old tt.

> diff --git a/drivers/gpu/drm/ttm/ttm_bo_util.c b/drivers/gpu/drm/ttm/ttm_=
bo_util.c
> index 8c5de3a0506f1..c16bdb8d2c996 100644
> --- a/drivers/gpu/drm/ttm/ttm_bo_util.c
> +++ b/drivers/gpu/drm/ttm/ttm_bo_util.c
[ ... ]
> @@ -663,6 +664,169 @@ static int ttm_bo_move_to_ghost(struct ttm_buffer_o=
bject *bo,
>  	return 0;
>  }
[ ... ]
> +	/*
> +	 * TODO: Chunks borrowed from @old_tt are charged again when populating
> +	 * @new_tt (to the global TTM page count, or by the driver for external
> +	 * tts) and only uncharged once @old_tt is unpopulated after the copy,
> +	 * so they are double-counted in the meantime. Make the accounting aware
> +	 * of borrowed chunks.
> +	 */
> +
> +	new_tt->defrag =3D &defrag;
> +	ret =3D ttm_tt_populate(bdev, new_tt, &populate_ctx);
> +	new_tt->defrag =3D NULL;
> +	if (ret)
> +		goto err_destroy;

[Severity: Medium]
Can this double-counting of borrowed pages trigger synchronous swapout
under bo->base.resv and over-evict working-set BOs?

ttm_tt_populate() adds the full new_tt->num_pages to ttm_pages_allocated
before ttm_pool_defrag_alloc() runs, while old_tt stays accounted on the
ghost BO until the defrag copy signals.  Near ttm_pages_limit, this can
push the counter over the limit and drive ttm_global_swapout() loops
under ttm_global_mutex and bo->base.resv.

For drivers using TTM_TT_FLAG_EXTERNAL (such as xe's xe_ttm_tt_populate()),
the full tt->num_pages is likewise added to shrinker and global page
counters while ghost BOs remain in flight, causing subsequent
ttm_pool_prealloc_fill() allocations under reclaim to evict more pages
than necessary.

[ ... ]

> diff --git a/include/drm/ttm/ttm_device.h b/include/drm/ttm/ttm_device.h
> index 5618aef462f21..80494feeb92b0 100644
> --- a/include/drm/ttm/ttm_device.h
> +++ b/include/drm/ttm/ttm_device.h
> @@ -208,6 +208,41 @@ struct ttm_device_funcs {
>  	 * adding fences that may force a delayed delete
>  	 */
>  	void (*release_notify)(struct ttm_buffer_object *bo);
[ ... ]
> +	 * - not call ttm_pool_free() to unwind a failure in their
> +	 *   &ttm_device_funcs.ttm_tt_populate hook after ttm_pool_alloc() has
> +	 *   succeeded, as that would free chunks still owned by @old_tt.

[Severity: Medium]
Does this contract leak the preallocated beneficial-order chunks if a
driver's ttm_tt_populate() hook fails after ttm_pool_alloc() succeeds?

Inside ttm_pool_defrag_alloc(), ttm_pool_defrag_install() advances
pp->used as each chunk is installed into new_tt->pages and optionally
DMA-mapped.  If a later step in bdev->funcs->ttm_tt_populate() fails and
returns without calling ttm_pool_free(), neither side frees those chunks.

ttm_bo_defrag() jumps to err_destroy and only calls ttm_tt_destroy(),
which drops the page-pointer array without unmapping or freeing the
installed pages, while ttm_pool_prealloc_fini() skips them because
pp->used has already moved past them.

Drivers cannot disown borrowed chunks themselves because
ttm_pool_defrag_disown() and ttm_tt.defrag are TTM-private.  Teaching
ttm_pool_free() to disown borrowed chunks when tt->defrag is set would
let drivers unwind safely without leaking or double-freeing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211065042.9617=
33-1-matthew.brost@intel.com?part=3D8
