Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88ED5606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 18:42:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cNbMzeQH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EBB5210EA56;
	Wed,  9 Dec 2026 18:42:30 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C5E8410EA56
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 18:42:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796841745; x=1828377745;
 h=message-id:subject:from:to:cc:date:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=pO7bHcdRDEYfXLwd5zQbSX4O54bLo62gZG6ivMPu1ss=;
 b=cNbMzeQH5mRFjgFsh9cyJFw7t6jl5yrAXQXJVncgdhSUHAo7V5c8hx/L
 gDwU6YmrGBrF8xP/QSuLfTcJlTGgWfzsgwug24bVfESZaNSTHegmMS79q
 t0zTIMhjPdlDVEshu5e22uRBnRoeKsduGuRzgeeVyAzjYOjA41VUHooYc
 k64SaH/Y6txvXy3G1KwKOLD1ZsLy1lXJyNBPbIqOvEC4aa4E8QTspoHb9
 uleOdrgjwNnuaIAbXcHbYztPMA4LnSmWPim5BwG8msBrxUW/qh1QmN3gb
 2+6qnsCvbq5KfbVaRCcVpHs/23iuYOcaIy/oX4C+mkhrtVQvWYVCu3e0s Q==;
X-CSE-ConnectionGUID: vkKc+sQTSc20xsMs27lUPQ==
X-CSE-MsgGUID: 6CqJdKujQWuK4IO+KzWmEA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5830902"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5830902"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 10:34:23 -0800
X-CSE-ConnectionGUID: ts876tb2RQOujVxzmTNf0A==
X-CSE-MsgGUID: KxbD6PU3Q2G6pA8SMNOOFQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15358424"
Received: from mkosciow-mobl1.ger.corp.intel.com (HELO [10.245.245.60])
 ([10.245.245.60])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 10:34:21 -0800
Message-ID: <1ff2b0186ceb1e9bc53fa409666e80d148c90d4b.camel@linux.intel.com>
Subject: Re: [PATCH] drm/ttm: Cut down overly verbose comments
From: Thomas =?ISO-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>
To: Natalie Vock <nat@pixelcluster.dev>, Arunpravin Paneer Selvam
 <arunpravin.paneerselvam@amd.com>, Matthew Auld <matthew.auld@intel.com>, 
 Matthew Brost <matthew.brost@intel.com>
Cc: dri-devel@lists.freedesktop.org
Date: Wed, 09 Dec 2026 19:34:19 +0100
In-Reply-To: <20261002195952.18218-1-nat@pixelcluster.dev>
References: <20261002195952.18218-1-nat@pixelcluster.dev>
Organization: Intel Sweden AB, Registration Number: 556189-6027
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 (3.58.3-2.fc43) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 2026-10-02 at 21:59 +0200, Natalie Vock wrote:
> There's no need to explain every background detail behind the
> implementation, and the excessive verbosity makes it almost a bit
> annoying to read through.
>=20
> Signed-off-by: Natalie Vock <nat@pixelcluster.dev>

Reviewed-by: Thomas Hellstr=C3=B6m <thomas.hellstrom@linux.intel.com>


> ---
>=20
> I remember that there was some confusion about what the exact cgroup
> semantics were and how they interacted with TTM, and I think I
> might've
> gone this overboard with documenting literally everything in comments
> as
> a misguided attempt to remove that confusion.
>=20
> These comments even ended up sounding almost exactly like LLM slop,
> down
> to details like phrasing and excessive use of dashes. That's
> somewhere
> between impressive and disheartening if you consider that I actually
> wrote every word in these comments by hand. Either way, even though
> it
> wasn't generated by an LLM this time, the slop should still go.
>=20
> ---
> =C2=A0drivers/gpu/drm/ttm/ttm_bo.c | 56 +++++----------------------------=
-
> --
> =C2=A01 file changed, 7 insertions(+), 49 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/ttm/ttm_bo.c
> b/drivers/gpu/drm/ttm/ttm_bo.c
> index 53c68e29ebc21..8f1b1981dd43f 100644
> --- a/drivers/gpu/drm/ttm/ttm_bo.c
> +++ b/drivers/gpu/drm/ttm/ttm_bo.c
> @@ -532,14 +532,6 @@ static int ttm_bo_alloc_at_place(struct
> ttm_buffer_object *bo,
> =C2=A0					=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 force_space ?
> &alloc_state->limit_pool
> =C2=A0							=C2=A0 : NULL);
> =C2=A0		if (ret) {
> -			/*
> -			 * -EAGAIN means the charge failed, which we
> treat
> -			 * like an allocation failure. Therefore,
> return an
> -			 * error code indicating the allocation
> failed -
> -			 * either -EBUSY if the allocation should be
> -			 * retried with eviction, or -ENOSPC if
> there should
> -			 * be no second attempt.
> -			 */
> =C2=A0			if (!alloc_state->in_evict)
> =C2=A0				alloc_state->may_try_low =3D
> may_evict;
> =C2=A0			if (ret =3D=3D -EAGAIN)
> @@ -549,33 +541,9 @@ static int ttm_bo_alloc_at_place(struct
> ttm_buffer_object *bo,
> =C2=A0	}
> =C2=A0
> =C2=A0	/*
> -	 * cgroup protection plays a special role in eviction.
> -	 * Conceptually, protection of memory via the dmem cgroup
> controller
> -	 * entitles the protected cgroup to use a certain amount of
> memory.
> -	 * There are two types of protection - the 'low' limit is a
> -	 * "best-effort" protection, whereas the 'min' limit
> provides a hard
> -	 * guarantee that memory within the cgroup's allowance will
> not be
> -	 * evicted under any circumstance.
> -	 *
> -	 * To faithfully model this concept in TTM, we also need to
> take cgroup
> -	 * protection into account when allocating. When allocation
> in one
> -	 * place fails, TTM will default to trying other places
> first before
> -	 * evicting.
> -	 * If the allocation is covered by dmem cgroup protection,
> however,
> -	 * this prevents the allocation from using the memory it is
> "entitled"
> -	 * to. To make sure unprotected allocations cannot push new
> protected
> -	 * allocations out of places they are "entitled" to use, we
> should
> -	 * evict buffers not covered by any cgroup protection, if
> this
> -	 * allocation is covered by cgroup protection.
> -	 *
> -	 * Buffers covered by 'min' protection are a special case -
> the 'min'
> -	 * limit is a stronger guarantee than 'low', and thus
> buffers protected
> -	 * by 'low' but not 'min' should also be considered for
> eviction.
> -	 * Buffers protected by 'min' will never be considered for
> eviction
> -	 * anyway, so the regular eviction path should be triggered
> here.
> -	 * Buffers protected by 'low' but not 'min' will take a
> special
> -	 * eviction path that only evicts buffers covered by neither
> 'low' or
> -	 * 'min' protections.
> +	 * If allocation fails and we back off to some other domain,
> that's technically a kind
> +	 * of eviction happening, so try harder to evict something
> if cgroup protections are
> +	 * supposed to prevent evictions.
> =C2=A0	 */
> =C2=A0	if (!alloc_state->in_evict) {
> =C2=A0		may_evict |=3D dmem_cgroup_below_min(NULL,
> alloc_state->charge_pool);
> @@ -634,28 +602,18 @@ static s64 ttm_bo_evict_cb(struct ttm_lru_walk
> *walk, struct ttm_buffer_object *
> =C2=A0
> =C2=A0	/*
> =C2=A0	 * If may_try_low is not set, then we're trying to evict
> unprotected
> -	 * buffers in favor of a protected allocation for
> charge_pool. Explicitly skip
> -	 * buffers belonging to the same cgroup here - that cgroup
> is definitely protected,
> -	 * even though dmem_cgroup_state_evict_valuable would allow
> the eviction because a
> -	 * cgroup is always allowed to evict from itself even if it
> is protected.
> +	 * buffers in favor of a protected allocation for
> charge_pool, so evicting
> +	 * from charge_pool itself makes no sense.
> =C2=A0	 */
> =C2=A0	if (!evict_walk->alloc_state->may_try_low &&
> =C2=A0			bo->resource->css =3D=3D evict_walk-
> >alloc_state->charge_pool)
> =C2=A0		return 0;
> =C2=A0
> =C2=A0	limit_pool =3D evict_walk->alloc_state->limit_pool;
> +
> =C2=A0	/*
> =C2=A0	 * If there is no explicit limit pool, find the root of the
> shared subtree between
> -	 * evictor and evictee. This is important so that recursive
> protection rules can
> -	 * apply properly: Recursive protection distributes cgroup
> protection afforded
> -	 * to a parent cgroup but not used explicitly by a child
> cgroup between all child
> -	 * cgroups (see docs of effective_protection in
> mm/page_counter.c). However, when
> -	 * direct siblings compete for memory, siblings that were
> explicitly protected
> -	 * should get prioritized over siblings that weren't. This
> only happens correctly
> -	 * when the root of the shared subtree is passed to
> -	 * dmem_cgroup_state_evict_valuable. Otherwise, the
> effective-protection
> -	 * calculation cannot distinguish direct siblings from
> unrelated subtrees and the
> -	 * calculated protection ends up wrong.
> +	 * evictor and evictee so cgroup recursive protection
> semantics apply properly.
> =C2=A0	 */
> =C2=A0	if (!limit_pool) {
> =C2=A0		ancestor =3D dmem_cgroup_get_common_ancestor(bo-
> >resource->css,
