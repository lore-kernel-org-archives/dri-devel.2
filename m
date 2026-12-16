Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00C09606A689
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 20:10:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PMdhS8rA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6C88A10EEA7;
	Wed, 16 Dec 2026 20:10:16 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BACF610EEAA;
 Wed, 16 Dec 2026 20:10:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 711EF44A1C;
 Wed, 16 Dec 2026 20:10:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34D651F00936;
 Wed, 16 Dec 2026 20:10:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797451810;
 bh=ktqY8KKtqXmmvekRcAfKeI7daT8dRqZbrjHbm3x72Aw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=PMdhS8rApr02MJ7H5pe6H0Ru6E7dHQGmYORAQ3gdH/GAA3iFtFOv3Yw+wPRa1AZZY
 YLVlfZTwtKM07dhOCGFPP5bxF4T95UJrqAnXZ8CqnTlP9YCS4vuEgLXBrWAIPyoOo4
 PbTZquMFa2LZN6+wfpgRYoLNZtYE5utZ/igLM+5+9csZqRjAWozoFF2ZUwP2N8vFxD
 gpwBZZXu8eXM4rffDisqGIBp3blmc0YMer7nz5HIq3od8MtsMK5H8PJruPjcK7UaTY
 Kk88q4Bora/8g8dBebDOSK+/Xy592qWIAJl9ku+qdtGII3WhX+Qu/7fi32ROcDmHD8
 FoFzZueB1E9sA==
Message-ID: <sashiko-outbox-273796@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 1/2] gpu/buddy: find range-biased blocks in the free
 trees
To: "William Palacek" <William.Palacek@amd.com>,
 dri-devel@lists.freedesktop.org
Cc: intel-xe@lists.freedesktop.org
In-Reply-To: <e9ce65ed1dd3b367419d7bd62d57d3b6c3fbda74.1797446027.git.William.Palacek@amd.com>
References: <cover.1797446027.git.William.Palacek@amd.com>
 <e9ce65ed1dd3b367419d7bd62d57d3b6c3fbda74.1797446027.git.William.Palacek@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 20:10:09 +0000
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
- [Low] gpu/buddy: block_last_state_offset() walks dirty tree for
  non-mixed blocks
- [Low] gpu/buddy: __alloc_range_clear_block() omits
  mm->dirty.total_dirty check
--

commit fca48e6c901f0ae3a9ecf39cad9b7ae61315c600
Author: William Palacek <William.Palacek@amd.com>

gpu/buddy: find range-biased blocks in the free trees

This commit replaces the block-tree walk in __alloc_range_bias() with
lookups in the per-order free trees, converts subtree_block_state into a
bitmask for clear and dirty pruning, and removes the now-unused
subtree_max_free_order tracking.

> diff --git a/drivers/gpu/buddy.c b/drivers/gpu/buddy.c
> index a1e9f5ebe05af..d3f67f180a04a 100644
> --- a/drivers/gpu/buddy.c
> +++ b/drivers/gpu/buddy.c

[ ... ]

> @@ -1262,106 +1311,237 @@ static void __gpu_buddy_undo_splits(struct gpu_=
buddy *mm,
>  	}
>  }
> =20
> -static bool block_incompatible(struct gpu_buddy_block *block, unsigned i=
nt flags)
> +static struct gpu_buddy_block *
> +__alloc_range_clear_block(struct gpu_buddy *mm,
> +			  u64 start, u64 end,
> +			  unsigned int order,
> +			  unsigned long flags)
> +{
> +	struct gpu_buddy_block *block;
> +	unsigned int tmp;
> +	int err;
> +
> +	/* Only clear, non-top-down requests benefit from class navigation. */
> +	if (!(flags & GPU_BUDDY_CLEAR_ALLOCATION) ||
> +	    (flags & GPU_BUDDY_TOPDOWN_ALLOCATION) ||
> +	    !gpu_buddy_clear_avail(mm))
> +		return NULL;

[Severity: Low]
As reported by Arunpravin Paneer Selvam on v5 [1], should
__alloc_range_clear_block() also return early when mm->dirty.total_dirty
is zero?

When all free memory is already clear, __alloc_range_freetree() still
runs __alloc_range_clear_block() before computing fallback.  Because it
only accepts blocks wholly inside [start, end), it can skip a lower-order
clear block straddling a boundary and split a larger contained block
instead, or scan every order up to end - start before falling back.

[ ... ]

> +static bool
> +block_last_state_offset(struct gpu_buddy *mm, struct gpu_buddy_block *bl=
ock,
> +			u64 req_size, unsigned long flags, u64 *out_offset)
>  {
> -	bool needs_clear =3D flags & GPU_BUDDY_CLEAR_ALLOCATION;
> +	struct gpu_dirty_extent *dirty_extent;
> +	u64 start, end, high;
> +
> +	start =3D gpu_buddy_block_offset(block);
> +	end =3D start + gpu_buddy_block_size(mm, block);
> =20
> -	if (!gpu_buddy_block_is_free(block))
> +	/* Last dirty extent starting below the end of the block. */
> +	dirty_extent =3D prev_extent(&mm->dirty, end);

[Severity: Low]
Can block_last_state_offset() skip prev_extent() when the block is not
GPU_BLOCK_MIXED or already matches req_size?

__alloc_range_block() calls this on every strict-pass candidate, so
homogeneous and exact-order blocks still pay an O(log E) lookup in
mm->dirty under the allocator lock.  For non-mixed blocks, every req_size
slot already matches the requested class and *out_offset is end - req_size.

[1] https://lore.kernel.org/r/30ee74fe-f1bf-42a2-912f-5f7d5260b64d@amd.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797446027.gi=
t.William.Palacek@amd.com?part=3D1
