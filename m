Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7288E606A329
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 13:59:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cquU6E7k
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CC66610F00A;
	Thu, 17 Dec 2026 13:59:03 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 87EC710F00A;
 Thu, 17 Dec 2026 13:58:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6760C41363;
 Thu, 17 Dec 2026 13:58:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C43E1F00936;
 Thu, 17 Dec 2026 13:58:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797515937;
 bh=wNAK1R5oceY1hbHQ1jfTvaZc9r9MGqu2vSuZTaNA4HA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=cquU6E7ks9+TuMeUDvf5lym56IbT0x9z5zoQyAaDYPxK0y/xcDAtmDtb10EMb6/8a
 6+5AAHY2CFlNyVJSx3RSjICD8U8RLSXxY6/hdj9JexXZpy03x5/ln/PbXOgs9GZDbr
 k917pJ2oh52o1Clgtqb5u3tx0bnSP0nI3YKpJ2Y/9jiJBlpG5kW/PzUYwZKf2x5IiY
 UkVcPLTBbUmuV59Uj/eg/MdJEfmBfCT/HiyJaTls9yzleZUyns3hrylKjylYc5x6gI
 8RhqUlpMeHu5px6/KUYnmgv1YGF+C1dnAUt5O7UsugT64JQlRGJ1RcpvYL+FY0tTV0
 ss7Hl7Uca4yig==
Message-ID: <sashiko-outbox-275427@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/6] drm/ttm, drm/xe: Gate reserve-dipping backup on
 may_writeback
To: =?utf-8?b?VGhvbWFzIEhlbGxzdHLDtm0=?= <thomas.hellstrom@linux.intel.com>,
 intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261217133735.39501-5-thomas.hellstrom@linux.intel.com>
References: <20261217133735.39501-1-thomas.hellstrom@linux.intel.com>
 <20261217133735.39501-5-thomas.hellstrom@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 13:58:56 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/ttm: ttm_pool_backup() doubles slowpath allocs on order-0
  pages under OOM
- [Medium] drm/ttm: ttm_pool_backup() keeps __GFP_HIGH set, bypassing
  reserve gating
--

commit b001f765992e1b8ffeda991619ddaf5b72188aa6
Author: Thomas Hellstr=C3=B6m <thomas.hellstrom@linux.intel.com>

drm/ttm, drm/xe: Gate reserve-dipping backup on may_writeback

This commit splits the TTM and Xe backup writeback flag into may_writeback
and force_writeback, and updates ttm_pool_backup() to only clear
__GFP_NOMEMALLOC on an order-0 retry with writeback enabled.

> diff --git a/drivers/gpu/drm/ttm/ttm_pool.c b/drivers/gpu/drm/ttm/ttm_poo=
l.c
> index 7d228b78cc7a9..c55bd83abc69b 100644
> --- a/drivers/gpu/drm/ttm/ttm_pool.c
> +++ b/drivers/gpu/drm/ttm/ttm_pool.c

[ ... ]

> @@ -1291,7 +1292,9 @@ long ttm_pool_backup(struct ttm_pool *pool, struct =
ttm_tt *tt,
>  	else
>  		gfp =3D GFP_HIGHUSER;
> =20
> -	alloc_gfp =3D GFP_KERNEL | __GFP_HIGH | __GFP_NOWARN | __GFP_RETRY_MAYF=
AIL;
> +	/* Don't dip into kernel reserves unless @flags->may_writeback is set. =
*/
> +	alloc_gfp =3D GFP_KERNEL | __GFP_HIGH | __GFP_NOWARN |
> +		    __GFP_RETRY_MAYFAIL | __GFP_NOMEMALLOC;

[Severity: Medium]
Does leaving __GFP_HIGH set in alloc_gfp still allow backups to dip into
kernel reserves even with __GFP_NOMEMALLOC set?

alloc_flags_slowpath() grants ALLOC_MIN_RESERVE whenever __GFP_HIGH is
present without checking __GFP_NOMEMALLOC, letting __zone_watermark_ok()
halve WMARK_MIN.  shmem_alloc_and_add_folio() passes alloc_gfp to both the
folio and xarray metadata allocations.

When zones are below WMARK_MIN during an early non-writeback pass, an
order-0 allocation can succeed from reserves instead of returning -ENOMEM,
bypassing the writeback retry and turning TTM pages into dirty shmem pages.
High-order and !may_writeback backups can also dip into reserves.

Omitting __GFP_HIGH initially and only setting it alongside clearing
__GFP_NOMEMALLOC on the order-0 retry path (then clearing it again each
iteration) would keep reserve access gated on may_writeback.

[ ... ]

> @@ -1315,13 +1318,7 @@ long ttm_pool_backup(struct ttm_pool *pool, struct=
 ttm_tt *tt,
>  		order =3D ttm_pool_page_order(pool, page);
>  		npages =3D 1UL << order;
> =20
> -		/*
> -		 * We don't allow dipping kernel reserves for high order backup
> -		 */
> -		if (order)
> -			alloc_gfp |=3D __GFP_NOMEMALLOC;
> -		else
> -			alloc_gfp &=3D ~__GFP_NOMEMALLOC;
> +		alloc_gfp |=3D __GFP_NOMEMALLOC;
> =20
>  		/*
>  		 * Back up the compound atomically at its native order. If
> @@ -1331,10 +1328,23 @@ long ttm_pool_backup(struct ttm_pool *pool, struc=
t ttm_tt *tt,
>  		if (unlikely(i + npages > num_pages))
>  			break;
> =20
> -		handle =3D ttm_backup_backup_folio(backup, page_folio(page),
> -						 order, flags->writeback, i,
> -						 gfp, alloc_gfp,
> -						 &nr_backed);
> +retry:
> +		/*
> +		 * Dipping into the kernel reserves implies writeback, so the
> +		 * folio doesn't just add to the memory pressure.
> +		 */
> +		handle =3D ttm_backup_backup_folio(backup, page_folio(page), order,
> +						 flags->force_writeback ||
> +						 !(alloc_gfp & __GFP_NOMEMALLOC),
> +						 i, gfp, alloc_gfp, &nr_backed);
> +		/* Only order-0 pages are allowed to dip into reserves. */
> +		if (unlikely(handle =3D=3D -ENOMEM && !order &&
> +			     (alloc_gfp & __GFP_NOMEMALLOC) &&
> +			     flags->may_writeback)) {
> +			alloc_gfp &=3D ~__GFP_NOMEMALLOC;
> +			goto retry;
> +		}

[Severity: Medium]
Can setting __GFP_NOMEMALLOC unconditionally on every order-0 page double
the slowpath allocation work when force_writeback and may_writeback are
both set?

In pass 3 of xe_shrinker_walk(), writeback is already enabled on the first
call, and __alloc_pages_slowpath() already tries above-watermark allocation
via get_page_from_freelist() before falling back to PF_MEMALLOC reserves.

Under reserve pressure, forcing __GFP_NOMEMALLOC first causes a full failed
shmem_read_folio_gfp() round-trip (xarray lookup, shmem THP fallback loop,
and buddy slowpath) on every order-0 page before immediately repeating it
on retry.

Clearing __GFP_NOMEMALLOC upfront when !order && flags->force_writeback &&
flags->may_writeback avoids that redundant first pass.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217133735.3950=
1-1-thomas.hellstrom@linux.intel.com?part=3D4
