Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE85A606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 05:59:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CykAq8g6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5451B10E38D;
	Wed, 16 Dec 2026 05:59:30 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CA7DB10E135;
 Wed, 16 Dec 2026 05:59:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B342B42E34;
 Wed, 16 Dec 2026 05:59:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76EBB1F00936;
 Wed, 16 Dec 2026 05:59:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797400763;
 bh=B57yacilFY/8BFw3YH9B9iZPpQOgV1/6GFeOk3tiUq8=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=CykAq8g6J80vbS0RN2/pTEmnNHjgfCA3fptmNXqM0KD+ugeMGybRjn3VBFkFep0Cb
 yURrlf+F3eJ/hMOhYx5posLY2MxIo18Y6b9TkSD8st61kORNLI4LniTNBRCJ8fZRSI
 63oBvz1ZCJnfU7xpaq2fWVkrQjXDaKPHXwL5FmSwyEhxeqFJDD6tVdNVqJZGPjP/gL
 0nui9IkCX+8DpevCFgclS36F/SzxDRBjaec63rhwsAOszvPosCF/c2/PUU8EXcDhak
 H173dgkJ8MYez4AMj+HMWZ5uKTWZ6pbVTfUkd5OfNE91FKovZsYDt1mp8C5vyMh/Fz
 gU57nZayteOOQ==
Message-ID: <sashiko-outbox-272230@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 03/29] drm/ttm: Record sub-optimal page order
 allocations in ttm_tt
To: "Matthew Brost" <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261216054429.1443990-4-matthew.brost@intel.com>
References: <20261216054429.1443990-1-matthew.brost@intel.com>
 <20261216054429.1443990-4-matthew.brost@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 05:59:23 +0000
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
- [Low] drm/ttm: pgoff_t nr_suboptimal_pages grows struct ttm_tt past
  64B cacheline
--

commit f3f37093a7057da9a449bc60fc641efac036b19e
Author: Matthew Brost <matthew.brost@intel.com>

drm/ttm: Record sub-optimal page order allocations in ttm_tt

This commit adds nr_suboptimal_pages to struct ttm_tt to record pages
allocated below the pool's beneficial order, along with helpers for
drivers to query it.

> diff --git a/include/drm/ttm/ttm_tt.h b/include/drm/ttm/ttm_tt.h
> index 406437ad674bf..920f983153249 100644
> --- a/include/drm/ttm/ttm_tt.h
> +++ b/include/drm/ttm/ttm_tt.h
> @@ -126,6 +126,13 @@ struct ttm_tt {
>  	enum ttm_caching caching;
>  	/** @restore: Partial restoration from backup state. TTM private */
>  	struct ttm_pool_tt_restore *restore;
> +	/**
> +	 * @nr_suboptimal_pages: Number of pages backed below the pool's
> +	 * beneficial order that could be upgraded to it. Recorded by the pool
> +	 * allocator on populate and reset when the pages are released. Use
> +	 * ttm_tt_suboptimal_pages() to access.
> +	 */
> +	pgoff_t nr_suboptimal_pages;
>  };

[Severity: Low]
Can nr_suboptimal_pages be a uint32_t placed right after caching instead of=
 a
pgoff_t at the end of struct ttm_tt?

On 64-bit kernels, struct ttm_tt is 64 bytes with a 4-byte padding hole
between caching and restore.  Appending an 8-byte pgoff_t grows it to 72
bytes, spilling past one cacheline and bumping buffer object allocations li=
ke
struct xe_ttm_tt and struct i915_ttm_tt into larger kmalloc slab classes.

Since struct ttm_tt.num_pages is uint32_t, nr_suboptimal_pages cannot exceed
it, so a uint32_t in that hole keeps struct ttm_tt at 64 bytes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216054429.1443=
990-1-matthew.brost@intel.com?part=3D3
