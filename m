Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32E27606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:13:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dgYC4VeP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5CDB7112BA8;
	Fri, 11 Dec 2026 07:13:51 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8390210E8B9;
 Fri, 11 Dec 2026 07:13:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9F57760128;
 Fri, 11 Dec 2026 07:13:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34B7B1F0092B;
 Fri, 11 Dec 2026 07:13:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796973224;
 bh=6gz2OpB8Q8wF3Dn0KWoKqtHWZFex91ASF66netLPGa8=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=dgYC4VePsdXVCeIkwqGDBNIGxxtUblNghoN+lFL6IfICjcJhgNRrcCuFlfRwvkRwY
 tSZqrI9NN5eeu2zNFulOpbKZ8BhbdOsWIUNcMGn5ikf4vPioNhFH5FOb7mtfOrzhpR
 cIFT2mS42kuXqgCqyp4kDiZLfv2dahrHkerWzIAlC6uhMmPmZnqSwHCHKsvMeJCWTn
 d7x/l/Y7X0m5X+rTWxNLPn7PkAggPPpERTQl4tBLx2YQ+8SeR7jSF1Iq3Me8zhViS2
 TPROV9E12+PwSXwsDOIOvqiPg7fGGK/W4VgjxbqtQyoS9tMM6mbdvWhpx6+VeOABZs
 RXYYHNiux5+gg==
Message-ID: <sashiko-outbox-262746@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 14/29] drm/xe: Skip self-copies for borrowed pages on
 defrag copies
To: "Matthew Brost" <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261211065042.961733-15-matthew.brost@intel.com>
References: <20261211065042.961733-1-matthew.brost@intel.com>
 <20261211065042.961733-15-matthew.brost@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 07:13:43 +0000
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
- [High] drm/xe: __xe_migrate_copy() returns dma_fence_array added back
  to dma_resv
--

commit 39478f355d03b181e973ca547b7359f9b3c6c323
Author: Matthew Brost <matthew.brost@intel.com>

drm/xe: Skip self-copies for borrowed pages on defrag copies

Pass the old ttm_tt into __xe_migrate_copy() so the defrag data pass can
skip self-copies of borrowed pages.  When all data pages are borrowed and
no migration job is emitted, __xe_migrate_copy() returns a singleton of
the BO's existing reservation fences.

> diff --git a/drivers/gpu/drm/xe/xe_migrate.c b/drivers/gpu/drm/xe/xe_migr=
ate.c
> index e1ca896c0f310..1516985c93879 100644
> --- a/drivers/gpu/drm/xe/xe_migrate.c
> +++ b/drivers/gpu/drm/xe/xe_migrate.c

[ ... ]

> @@ -1530,6 +1625,29 @@ static struct dma_fence *__xe_migrate_copy(struct =
xe_migrate *m,
>  		return ERR_PTR(err);
>  	}
> =20
> +	/*
> +	 * A defrag move always (re)allocates at least one chunk (TTM fails a
> +	 * zero-progress defrag move), but that chunk may lie entirely in the
> +	 * trailing CCS backup pages (extra_pages) beyond the BO data, which
> +	 * hold stale contents while in TT and need no copy. Every data page
> +	 * was then borrowed and no job was emitted, so hand back the BO's
> +	 * existing fences instead: the job would have depended on exactly
> +	 * these, and a signaled stub would let the old tt be torn down under
> +	 * in-flight GPU work. Any other copy always emits a job.
> +	 */
> +	if (!fence) {
> +		if (XE_WARN_ON(!(defrag_copy || defrag_ccs) ||
> +			       !xe_bo_needs_ccs_pages(src_bo)))
> +			return ERR_PTR(-EINVAL);
> +
> +		err =3D dma_resv_get_singleton(src_bo->ttm.base.resv,
> +					     DMA_RESV_USAGE_BOOKKEEP, &fence);
> +		if (err)
> +			return ERR_PTR(err);
> +		if (!fence)
> +			fence =3D dma_fence_get_stub();
> +	}
> +
>  	return fence;
>  }

[Severity: High]
Can this return a dma_fence_array container that xe_bo_defrag() adds right
back into ttm_bo->base.resv?

When two or more unsignaled BOOKKEEP fences exist on the BO (for example
from concurrent work on two exec queues), dma_resv_get_singleton() wraps
them in a dma_fence_array.  xe_bo_defrag() then passes that fence to
dma_resv_add_fence(), hitting WARN_ON(dma_fence_is_container(fence)).

ttm_bo_defrag_release_old_tt() hits the same WARN_ON() when copying KERNEL
fences to the ghost BO.  A later dma_resv_get_singleton() on the BO then
nests containers in dma_fence_array_init(), risking lockdep recursive
locking and stack corruption on finalization as documented in dma-resv.c.

In this patch, defrag_ccs still emits a job, so a defrag_copy singleton
only causes an uninterruptible wait on user fences if defrag_ccs fails.
Once commit "drm/xe: Blit src-natural to dst-packed for defrag-IOVA
copies" skips them in defrag_ccs, the container reaches xe_bo_defrag().

Instead of re-inserting a singleton into the resv, the no-copy path could
return NULL and let the caller handle the existing BOOKKEEP fences without
adding a container fence.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211065042.9617=
33-1-matthew.brost@intel.com?part=3D14
