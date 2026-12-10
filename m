Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7DDE606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 15:09:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CmX771sZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3C23310EC6F;
	Thu, 10 Dec 2026 15:09:41 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 46C9F10E901;
 Thu, 10 Dec 2026 15:09:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8AD3562D96;
 Thu, 10 Dec 2026 15:09:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 246F01F00A04;
 Thu, 10 Dec 2026 15:09:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796915373;
 bh=BfCLdlF8FSFy+EUAMm7aerFzTEMgaJ0N4rl2QXmgV9o=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=CmX771sZlmCvjNwHxtI5fNyh/E9DPj/PbfL+g4nObd2tpzI7uzXibMX7reYL9V2io
 x61PbITYbzZdSHNupjNzuZ/Gt6BIhrr3L0bhqcAfrmAniUbnGO9CqcWS4134glt9ne
 VUWIIox00MC7WXytxJ0ZqnhllcA+FMv4At+DcX3unrhKj5dgzvGaWh/bk8JQGNQ8Fa
 gJ9lxHSdKiFtnHuCECwyWoVcL/xgxffjTK3AJmG/1i++GuyPrL0U8aNrSCxGpfV4lJ
 9a++ka7OW3+Fdre18+t//v/HZKeE+1TeXpSc8LFVt+D/eIGwelLrbUW6Hqlq3zHRS0
 392txJXojgt3A==
Message-ID: <sashiko-outbox-261403@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/2] gpu/buddy: find range-biased blocks in the free
 trees
To: "William Palacek" <William.Palacek@amd.com>,
 dri-devel@lists.freedesktop.org
Cc: intel-xe@lists.freedesktop.org
In-Reply-To: <dcf40f7a683026f3be01bf2a207bbafed2fa2de2.1796913888.git.William.Palacek@amd.com>
References: <cover.1796913888.git.William.Palacek@amd.com>
 <dcf40f7a683026f3be01bf2a207bbafed2fa2de2.1796913888.git.William.Palacek@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 15:09:32 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] gpu/buddy: non-top-down clear range allocs fall back to O(N)
  dirty scan
- [Low] gpu/buddy: find_class_slot() queries dirty tracker for
  homogeneous blocks
- [Low] gpu/buddy: __alloc_range_clear_block() omits
  mm->dirty.total_dirty check
--

commit b73156637049996472e9d3548fcd9c74e5c36d8b
Author: William Palacek <William.Palacek@amd.com>

gpu/buddy: find range-biased blocks in the free trees

This commit replaces the buddy-tree DFS walk in __alloc_range_bias() with
lookups in the per-order offset-sorted free RB-trees and removes
subtree_max_free_order tracking.

> diff --git a/drivers/gpu/buddy.c b/drivers/gpu/buddy.c
> index a1e9f5ebe05af..9958fe87379f1 100644
> --- a/drivers/gpu/buddy.c
> +++ b/drivers/gpu/buddy.c

[ ... ]

> @@ -1274,94 +1317,213 @@ static bool block_incompatible(struct gpu_buddy_=
block *block, unsigned int flags

[ ... ]

> +	/* Only clear, non-top-down requests benefit from class navigation. */
> +	if (!(flags & GPU_BUDDY_CLEAR_ALLOCATION) ||
> +	    (flags & GPU_BUDDY_TOPDOWN_ALLOCATION) ||
> +	    !gpu_buddy_clear_avail(mm))
> +		return NULL;

[Severity: Low]
As reported by Arunpravin Paneer Selvam on v5 [1], should
__alloc_range_clear_block() also be skipped when mm->dirty.total_dirty is
zero?

When all free memory is clear, __alloc_range_freetree() still runs this
contained-only search before computing fallback.  That can skip a
lower-order clear block that straddles the range edge and split a larger
contained block instead, or scan every order before falling back.

Computing fallback before calling __alloc_range_clear_block() and skipping
the clear-first search when fallback is true would match the commit message
for both single-class states.

[ ... ]

> +static bool
> +find_class_slot(struct gpu_buddy *mm, struct gpu_buddy_block *block,
> +		u64 req_size, unsigned long flags, u64 *out_offset)
> +{
> +	enum gpu_block_state required, state;
> +	u64 offset, size;
> +
> +	offset =3D gpu_buddy_block_offset(block);
> +	size =3D gpu_buddy_block_size(mm, block);
> +	required =3D (flags & GPU_BUDDY_CLEAR_ALLOCATION) ? GPU_BLOCK_CLEAR :
> +							  GPU_BLOCK_DIRTY;
> +
> +	/* Skip the block if it doesn't match the requested class. */
> +	state =3D gpu_dirty_range_state(&mm->dirty, offset, size);
> +	if (state !=3D required && state !=3D GPU_BLOCK_MIXED)
> +		return false;
> +
> +	/* Halve the block and use the upper half if the class matches. */
> +	while (size > req_size) {
> +		size >>=3D 1;
> +		state =3D gpu_dirty_range_state(&mm->dirty, offset + size, size);
> +		if (state =3D=3D required || state =3D=3D GPU_BLOCK_MIXED)
> +			offset +=3D size;
> +	}
> +
> +	*out_offset =3D offset;
> +	return true;
> +}

[Severity: Low]
Can find_class_slot() skip querying mm->dirty when
gpu_block_cached_state(block) already matches required?

Free blocks in mm->free_tree[] already maintain their exact cached state,
as split_block() relies on.  For a homogeneous dirty block in the strict
pass, this runs 1 + (block_order - order) RB-tree lookups in mm->dirty only
to arrive at offset + size - req_size.

Fast-pathing gpu_block_cached_state(block) =3D=3D required to return
offset + size - req_size directly avoids those lookups under the allocator
lock.

[ ... ]

> +	/* A clear request first looks for clear memory. */
> +	preferred_block =3D __alloc_range_clear_block(mm, start, end,
> +						    order, flags);
> +	if (preferred_block)
> +		return preferred_block;
> =20
>  	/*
> -	 * We really don't want to leave around a bunch of split blocks, since
> -	 * bigger is better, so make sure we merge everything back before we
> -	 * free the allocated blocks.
> +	 * First take only blocks that fit inside the range and match the
> +	 * requested class, then (fallback) any block that fits. Top-down takes
> +	 * the highest offset over all orders.
>  	 */
> -	__gpu_buddy_undo_splits(mm, block);
> +	fallback =3D (flags & GPU_BUDDY_TOPDOWN_ALLOCATION) ||
> +		   !(gpu_buddy_clear_avail(mm) && mm->dirty.total_dirty);
> +	for (;;) {
> +		unsigned int tmp;
> +
> +		for (tmp =3D order; tmp <=3D mm->max_order; ++tmp) {
> +			struct gpu_buddy_block *block;
> +			u64 offset;
> +
> +			block =3D __alloc_range_block(mm, &mm->free_tree[tmp],
> +						    start, end,
> +						    req_size, fallback,
> +						    flags, &offset);

[Severity: Medium]
Can a non-top-down clear range allocation regress to an O(N) scan over
dirty blocks here when __alloc_range_clear_block() returns NULL?

Because gpu_buddy_clear_avail(mm) is manager-wide, fallback stays false
whenever cleared memory exists anywhere outside [start, end) (for example,
in another NPS partition or invisible VRAM).  The strict pass then calls
__alloc_range_block(), which walks every dirty free block in the range via
rb_prev() without consulting subtree_block_state, stalling concurrent
allocations under mgr->lock in amdgpu_vram_mgr_new().

At tmp =3D=3D order, __alloc_range_clear_block() already proved in O(log N)
that no clear or mixed block fits inside [start, end).  At tmp > order,
only GPU_BLOCK_MIXED blocks can match, so querying
rbtree_last_clear_free_block_in() with GPU_BLOCK_MIXED (or skipping the
strict pass for clear requests once __alloc_range_clear_block() has ruled
them out) would keep the search O(log N).

[1] https://lore.kernel.org/r/30ee74fe-f1bf-42a2-912f-5f7d5260b64d@amd.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796913888.gi=
t.William.Palacek@amd.com?part=3D1
