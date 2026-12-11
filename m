Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D49A606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:07:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FPCys4SF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C7299112587;
	Fri, 11 Dec 2026 07:07:04 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BB7EF112587;
 Fri, 11 Dec 2026 07:06:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8290E40954;
 Fri, 11 Dec 2026 07:06:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4929E1F0092B;
 Fri, 11 Dec 2026 07:06:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796972818;
 bh=nGVxjRuUxwkHjY08XogRBpQDWisAfr6JUUYvGXqcLIY=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=FPCys4SFDz4P9pWg8dqo+qVO0+8Tj5x5Hz2T4X3vw3ta8nFxHbE8vqNgRfLmChap/
 WHjMtf1xVKSwwcalUzMF6UhecQJscpzxJ7CieSIT65hQEEw+4x6tPJL2OFwBAwBm1D
 CxfW2Zfyme31/zAQYZNG+2k2pus4irWg0SHIuZCXT3FucI2BV5ugtATpn9slCQpz+4
 /DKA9T0ioNoPIlLCcNfULUf5tmYJolybXkFXHvLayL3+qqrgik3mEfurduZI+nh+ca
 SCOLk52bONycP+wOPi2gU9xBbUBEkbQvLcdVeF4XuDV4uCfJHVfaK70e70iDuZiwom
 KS8unucLW3SOA==
Message-ID: <sashiko-outbox-262728@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 04/29] drm/ttm: Introduce ttm_pool_alloc_iter for
 __ttm_pool_alloc()
To: "Matthew Brost" <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261211065042.961733-5-matthew.brost@intel.com>
References: <20261211065042.961733-1-matthew.brost@intel.com>
 <20261211065042.961733-5-matthew.brost@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 07:06:57 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/ttm: unused write-only alloc field in struct
  ttm_pool_alloc_iter
--

commit b20b896b05c230482479c40eba8b7c5d55b16dc6
Author: Matthew Brost <matthew.brost@intel.com>

drm/ttm: Introduce ttm_pool_alloc_iter for __ttm_pool_alloc()

This commit refactors __ttm_pool_alloc() to bundle its loop state into
struct ttm_pool_alloc_iter and move per-order page acquisition and order
fallback into helper functions.

> diff --git a/drivers/gpu/drm/ttm/ttm_pool.c b/drivers/gpu/drm/ttm/ttm_poo=
l.c
> index 1753529b9a015..eceafb7c89a6c 100644
> --- a/drivers/gpu/drm/ttm/ttm_pool.c
> +++ b/drivers/gpu/drm/ttm/ttm_pool.c
> @@ -862,16 +862,90 @@ static unsigned int ttm_pool_alloc_find_order(unsig=
ned int highest,
>  	return min_t(unsigned int, highest, __fls(alloc->remaining_pages));
>  }
> =20
> +/*
> + * struct ttm_pool_alloc_iter - Working state for the __ttm_pool_alloc()=
 loop
> + *
> + * Bundles the immutable inputs and the mutable per-order state that the
> + * allocation phase helpers share, so the main loop reads as a short seq=
uence
> + * of named phases rather than one deeply nested block.
> + */
> +struct ttm_pool_alloc_iter {
> +	/* Immutable for the duration of the allocation. */
> +	struct ttm_pool *pool;
> +	struct ttm_tt *tt;
> +	const struct ttm_operation_ctx *ctx;
> +	struct ttm_pool_alloc_state *alloc;
> +	gfp_t gfp_flags;
> +
> +	/* Mutated as the loop walks the orders. */
> +	unsigned int order;
> +	enum ttm_caching page_caching;
> +	bool allow_pools;
> +};

[Severity: Low]
Can the alloc field be dropped from struct ttm_pool_alloc_iter?

__ttm_pool_alloc() initializes it.alloc, but neither the iterator helpers
nor __ttm_pool_alloc() ever read it; __ttm_pool_alloc() continues to pass
the local alloc parameter directly, and no subsequent patch in this series
reads it->alloc either.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211065042.9617=
33-1-matthew.brost@intel.com?part=3D4
