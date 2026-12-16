Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08B4B606A336
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 06:11:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oyBfnnk7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6613110FE68;
	Wed, 16 Dec 2026 06:11:39 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 29E2E10FDDA;
 Wed, 16 Dec 2026 06:11:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E0F4D432AD;
 Wed, 16 Dec 2026 06:11:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A97071F01565;
 Wed, 16 Dec 2026 06:11:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797401492;
 bh=jY3OVNNlhZR+A8P41BA5XMv8dbQJWFB8JkDKxFlmCUc=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=oyBfnnk7OnA/QBR4mvy7ZXqKIHmvIDvbl2S5bHnz8tASXNcL9g8bU7mCF23wK99Wy
 iPjQhfTHDWJbNCJRqY65+n+KJ/d7RJ3NPqpljeKUMuFLIl0G2yfDB2fcDLP44amGh9
 9RYIzXRCJbekilq0IMSRW62lqvOFCtSmFar2P9HmF/QnLDQSFcKt3UK94AhLfEc96u
 Iy1xTANklpioGRJaX/xoDItrZEBE/6F1K7WtybFGoDt94K4nM4CrnKHfx/UuFlIwMB
 ksG7xOBeQ9AKci5cm6/W2aNaSZRqZG9X1wIjf7xN/BiBI8C7OtK2CDnUxYvaFykjEr
 y605T2iO43CKw==
Message-ID: <sashiko-outbox-272266@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 24/29] drm/xe: Add packed copy-step IOVA mapping for
 defrag
To: "Matthew Brost" <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261216054429.1443990-25-matthew.brost@intel.com>
References: <20261216054429.1443990-1-matthew.brost@intel.com>
 <20261216054429.1443990-25-matthew.brost@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 06:11:32 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/xe: redundant O(num_pages) folio walks in IOVA defrag
  helpers
--

commit b1c49e39508ac6ee95d894ba2504ff6f98fb938c
Author: Matthew Brost <matthew.brost@intel.com>

drm/xe: Add packed copy-step IOVA mapping for defrag

This commit adds helpers to diff a defragmented ttm_tt against its source,
map only the changed pages into a packed IOVA range for the GPU copy, and
transfer the old IOVA reservation to the new ttm_tt.

> diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> index f80526b6e968b..25a31852764c1 100644
> --- a/drivers/gpu/drm/xe/xe_bo.c
> +++ b/drivers/gpu/drm/xe/xe_bo.c

[ ... ]

> +__maybe_unused
> +static void xe_tt_account_iova_pages(struct xe_device *xe,
> +				     struct xe_ttm_tt *xe_tt)
> +{
> +	struct ttm_tt *tt =3D &xe_tt->ttm;
> +	unsigned long i =3D 0;
> +
> +	while (i < tt->num_pages) {
> +		unsigned int order =3D ttm_pool_page_order_nodma(tt->pages[i]);
> +
> +		xe_tt_account_iova_add(xe, xe_tt, order);
> +		i +=3D 1UL << order;
> +	}
> +}

[ ... ]

> +__maybe_unused
> +static pgoff_t xe_tt_iova_walk_changed(struct ttm_tt *new_tt,
> +				       struct ttm_tt *old_tt,
> +				       void (*fn)(pgoff_t start, pgoff_t count,
> +						  void *arg),
> +				       void *arg)
> +{
> +	pgoff_t i =3D 0, n =3D new_tt->num_pages;
> +	pgoff_t run_start =3D 0, nr_changed =3D 0;
> +	bool in_run =3D false;
> +
> +	while (i < n) {
> +		unsigned int order =3D ttm_pool_page_order_nodma(new_tt->pages[i]);
> +		pgoff_t nr =3D 1UL << order;
> +		bool changed =3D new_tt->pages[i] !=3D old_tt->pages[i];
> +
> +		if (changed) {
> +			if (!in_run) {
> +				run_start =3D i;
> +				in_run =3D true;
> +			}
> +			nr_changed +=3D nr;
> +		} else if (in_run) {
> +			if (fn)
> +				fn(run_start, i - run_start, arg);
> +			in_run =3D false;
> +		}
> +
> +		i +=3D nr;
> +	}
> +
> +	if (in_run && fn)
> +		fn(run_start, n - run_start, arg);
> +
> +	return nr_changed;
> +}

[ ... ]

> +__maybe_unused
> +static void xe_tt_iova_transfer(struct xe_device *xe,
> +				struct xe_ttm_tt *new_tt,
> +				struct xe_ttm_tt *old_tt)
> +{
> +	new_tt->iova =3D old_tt->iova;
> +	new_tt->use_iova =3D true;
> +	new_tt->iova_linked =3D true;
> +
> +	xe_tt_unaccount_iova(xe, old_tt);
> +	xe_tt_account_iova_pages(xe, new_tt);
> +
> +	old_tt->iova_linked =3D false;
> +	old_tt->use_iova =3D false;
> +}

[Severity: Medium]
Can xe_tt_iova_walk_changed() and xe_tt_iova_transfer() avoid full
O(num_pages) folio walks over borrowed pages on every defrag slice?

Both run under xe_bo_lock(bo) per slice.  On a large fragmented
system-memory BO this scales quadratically across slices and extends BO
lock hold times for concurrent GPU submissions and CPU faults.

In xe_tt_iova_walk_changed(), ttm_tt_owned_pages(new_tt) already equals
the exact changed page count set by ttm_tt_defrag().  Since defrag
upgrades from offset 0 up to the slice budget, stopping once nr_changed
reaches ttm_tt_owned_pages(new_tt) skips the trailing borrowed pages.

Under CONFIG_DEBUG_FS, xe_tt_iova_transfer() drops
old_tt->iova_dma_pages[] and calls xe_tt_account_iova_pages(), walking
every borrowed page again with per-folio this_cpu_add() updates.  Updating
from old_tt->iova_dma_pages[] with an O(changed) delta avoids this walk.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216054429.1443=
990-1-matthew.brost@intel.com?part=3D24
