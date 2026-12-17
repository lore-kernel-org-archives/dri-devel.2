Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3DDA606A329
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 13:51:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AN/cvyOu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 472E610EFF2;
	Thu, 17 Dec 2026 13:51:07 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 33F9E1130A3;
 Thu, 17 Dec 2026 13:51:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5EEFE61DC1;
 Thu, 17 Dec 2026 13:51:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECF7F1F00936;
 Thu, 17 Dec 2026 13:50:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797515460;
 bh=DjNMVc5bSViDUmMn6/eegpy2eZH9xlFg4QjK/MaR7hk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=AN/cvyOukxFDB2+jA9c99tUzYGKSwL1Q1LKoqiWzMSgk58kIATxUiEbmv+w/gky1X
 wEDT3SLhP5GFC6YL/97Wx4gqaaQ2j9z6wJ7hFgRhsKhB5/3s47oRV9/dWSL/9OvfYf
 tl2RiWTEmHW4nh0MBag6s8sYacMsMGWYvrRTyVud6r7efCa0NT4fz0AFWU6aoiSVJ6
 5mfT3tOjDvzOTK9ViWQsQ+R3cKFnIutkENkVyMRIOXLpzcRR+EQXWBH1HzUtYzmOSm
 IgryJ+yXNC1b2RL2319Xged8C3uMezZ7eG9d3Jjc18cXD1yae5igQNvsXgoM2bgr6G
 HPNRrHvEhs02w==
Message-ID: <sashiko-outbox-275417@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/6] drm/ttm: Stop shrinking when out of backup memory
To: =?utf-8?b?VGhvbWFzIEhlbGxzdHLDtm0=?= <thomas.hellstrom@linux.intel.com>,
 intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261217133735.39501-6-thomas.hellstrom@linux.intel.com>
References: <20261217133735.39501-1-thomas.hellstrom@linux.intel.com>
 <20261217133735.39501-6-thomas.hellstrom@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 13:50:59 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/ttm: high-order -ENOMEM in ttm_bo_shrink() prematurely
  aborts shrinker
--

commit 843c32ed921228990ffc771f8615371907a9241f
Author: Thomas Hellstr=C3=B6m <thomas.hellstrom@linux.intel.com>

drm/ttm: Stop shrinking when out of backup memory

This commit lets ttm_bo_shrink() propagate -ENOMEM from ttm_tt_backup()
instead of converting it to -EBUSY, so callers such as the xe shrinker
stop walking the LRU when backup memory allocation fails.

> diff --git a/drivers/gpu/drm/ttm/ttm_bo_util.c b/drivers/gpu/drm/ttm/ttm_=
bo_util.c
> index 544ced7cbb149..c970e486966f8 100644
> --- a/drivers/gpu/drm/ttm/ttm_bo_util.c
> +++ b/drivers/gpu/drm/ttm/ttm_bo_util.c
> @@ -1123,7 +1123,10 @@ EXPORT_SYMBOL(ttm_bo_lru_cursor_first);
>   * moved there.
>   *
>   * Return: The number of pages shrunken or purged, or
> - * negative error code on failure.
> + * negative error code on failure. In particular, -ENOMEM if allocating
> + * backup memory failed before any page could be backed up, indicating
> + * that shrinking further objects is pointless, and -EBUSY for other
> + * failures that shouldn't stop the shrinking.
>   */
>  long ttm_bo_shrink(struct ttm_operation_ctx *ctx, struct ttm_buffer_obje=
ct *bo,
>  		   const struct ttm_bo_shrink_flags flags)
> @@ -1171,7 +1174,7 @@ long ttm_bo_shrink(struct ttm_operation_ctx *ctx, s=
truct ttm_buffer_object *bo,
>  		spin_unlock(&bdev->lru_lock);
>  	}
> =20
> -	if (lret < 0 && lret !=3D -EINTR)
> +	if (lret < 0 && lret !=3D -EINTR && lret !=3D -ENOMEM)
>  		return -EBUSY;
> =20
>  	return lret;

[Severity: Medium]
Can propagating -ENOMEM from ttm_bo_shrink() prematurely abort the xe
shrinker when a high-order BO fails under __GFP_NOMEMALLOC while kernel
reserves are still available?

In ttm_pool_backup(), only order-0 pages clear __GFP_NOMEMALLOC and retry
with kernel reserves when flags->may_writeback is set:

drivers/gpu/drm/ttm/ttm_pool.c:ttm_pool_backup() {
    ...
		/* Only order-0 pages are allowed to dip into reserves. */
		if (unlikely(handle =3D=3D -ENOMEM && !order &&
			     (alloc_gfp & __GFP_NOMEMALLOC) &&
			     flags->may_writeback)) {
			alloc_gfp &=3D ~__GFP_NOMEMALLOC;
			goto retry;
		}
    ...
}

When free memory is below normal watermarks during reclaim with
writeback, a multi-page BO starting with an order > 0 page fails on its
first subpage and returns -ENOMEM without dipping into reserves or
splitting.

Because ttm_bo_shrink() passes -ENOMEM through without moving the BO to
the LRU tail, __xe_shrinker_walk() aborts and leaves it at the head of
the LRU. This starves order-0 BOs that can use reserves and ghost or
zombie BOs that can be purged without backup memory, risking OOM kills.

When flags->may_writeback is set and an order > 0 page fails under
__GFP_NOMEMALLOC, should ttm_pool_backup() return -EBUSY (or split to
order-0 and retry with reserves) instead of returning a fatal -ENOMEM?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217133735.3950=
1-1-thomas.hellstrom@linux.intel.com?part=3D5
