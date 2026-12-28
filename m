Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1729D606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 02:32:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KhU74Sh+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 79CB610E4EE;
	Mon, 28 Dec 2026 02:32:06 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CFB9B10E4EE;
 Mon, 28 Dec 2026 02:32:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 49FE043253;
 Mon, 28 Dec 2026 02:32:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 111B31F000D9;
 Mon, 28 Dec 2026 02:32:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798425120;
 bh=+0UExjwezHFsxCeXqbiFIgdJIYXxzbY3N2sOlVp3dGM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=KhU74Sh+DkawT4a3QGzmvCUft503hKt5/esyjDV2KU+1aEaqX+Tff9n1FfmgacrLf
 9ShuNZZ2jZm9fbGPQsvnE7zTcWoY6SCKUM2MNKWiOfXommY/VjUhciIGQqw2sRXTOP
 4veiVLTHa6jX65rhs0X8rUxtJX6mIPZjVBGJTdYt/1rUjRqBZ1oMwH25lq4K7jL2Or
 wA4zaFa2HY84RGNXBU59F4DhfIelIREwzQnHoeoiOlexKJfs8UbZ7D4rasWnUX3IDr
 TE2aqqpZJB2HEtRi9USVvWm+6Y6Bmot9Ug9gF10ZYASOHdVnQrXxZZlhlGvUAY/8PF
 +KbXjByM/6jbw==
Message-ID: <sashiko-outbox-289933@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 1/2] gpu/buddy: find range-biased blocks in the free
 trees
To: "William Palacek" <William.Palacek@amd.com>,
 dri-devel@lists.freedesktop.org
Cc: intel-xe@lists.freedesktop.org
In-Reply-To: <8691153f996c5b7acab35f807e6c0b33271e751e.1798424024.git.William.Palacek@amd.com>
References: <cover.1798424024.git.William.Palacek@amd.com>
 <8691153f996c5b7acab35f807e6c0b33271e751e.1798424024.git.William.Palacek@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 02:31:59 +0000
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] gpu/buddy: __alloc_range_clear_block() omits
  mm->dirty.total_dirty check
--

commit d7ec9306173c08ab33d996ece38acae7597d33dd
Author: William Palacek <William.Palacek@amd.com>

gpu/buddy: find range-biased blocks in the free trees

This patch replaces the block-tree walk in __alloc_range_bias() with lookups
in the per-order free trees, using a bitmask in subtree_block_states to pru=
ne
subtrees without matching clear or dirty blocks, and removes the now-unused
subtree_max_free_order tracking.

> diff --git a/drivers/gpu/buddy.c b/drivers/gpu/buddy.c
> index a1e9f5ebe05af..77d1ec3a3f1a9 100644
> --- a/drivers/gpu/buddy.c
> +++ b/drivers/gpu/buddy.c

[ ... ]

> @@ -1262,106 +1314,246 @@ static void __gpu_buddy_undo_splits(struct gpu_=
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
>  {
> -	bool needs_clear =3D flags & GPU_BUDDY_CLEAR_ALLOCATION;
> +	struct gpu_buddy_block *block;
> +	unsigned int tmp;
> +	int err;
> +
> +	/* Only clear, non-top-down requests benefit from class navigation. */
> +	if (!(flags & GPU_BUDDY_CLEAR_ALLOCATION) ||
> +	    (flags & GPU_BUDDY_TOPDOWN_ALLOCATION) ||
> +	    !gpu_buddy_clear_avail(mm))
> +		return NULL;

[ ... ]

> +static struct gpu_buddy_block *
> +__alloc_range_freetree(struct gpu_buddy *mm,
> +		       u64 start, u64 end,
> +		       unsigned int order,
> +		       unsigned long flags)
> +{
> +	u64 req_size =3D mm->chunk_size << order;
> +	struct gpu_buddy_block *preferred_block;
> +	u64 max_offset =3D 0;
> +	bool fallback;
> +	int err;
> +
> +	if (start >=3D end)
> +		return ERR_PTR(-ENOSPC);
> +
> +	/*
> +	 * A clear request avoids splitting if an exact-size block can serve
> +	 * it; when it must split, it splits the cleanest block.
> +	 */
> +	preferred_block =3D __alloc_range_clear_block(mm, start, end,
> +						    order, flags);
> +	if (preferred_block)
> +		return preferred_block;
> +
> +	/*
> +	 * First take only blocks that fit inside the range and match the
> +	 * requested class, then (fallback) any block that fits. Top-down takes
> +	 * the highest offset over all orders.
> +	 */
> +	fallback =3D (flags & GPU_BUDDY_TOPDOWN_ALLOCATION) ||
> +		   !(gpu_buddy_clear_avail(mm) && mm->dirty.total_dirty);

[Severity: Low]
As reported by Arunpravin Paneer Selvam on v5 [1], should
__alloc_range_clear_block() also return early when mm->dirty.total_dirty
is zero?

When all free memory is clear, __alloc_range_freetree() still runs
__alloc_range_clear_block() before computing fallback.  Because that pass
only checks blocks wholly inside [start, end), it can skip a lower-order
block straddling the boundary and split a larger contained block instead.

Computing fallback before calling __alloc_range_clear_block(), or adding
!mm->dirty.total_dirty to its early return, would let all-clear pools go
straight to the fallback pass as described in the commit message.

[1] https://lore.kernel.org/r/30ee74fe-f1bf-42a2-912f-5f7d5260b64d@amd.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798424024.gi=
t.William.Palacek@amd.com?part=3D1
