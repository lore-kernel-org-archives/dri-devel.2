Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2B8A606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 00:17:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=Q13FgeyY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5594910E33F;
	Wed, 16 Dec 2026 00:17:11 +0000 (UTC)
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com
 [165.173.182.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D5DBF10E33F
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 00:17:05 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; t=1797380221; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=ah4AQJBNCwXb3lEFYNkTU22eRgM/4Y5mbOZiE7ZsiqG1dvKYFBDo0V/DBeRNOCqVMwjp/NNnQAywpzAackWUBxpeI230uC8c5IU2p8DpgM/wRovUQiAcV9dZbyDggHAAcmg/yyqz/Y9aW8m9rKk+V4tJADLRxpWj6xeKBo2YSTU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1797380221;
 h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=ANFcKEZlx25dXNH9KkhpqMfqUZqNad18Nb6sQAUAZfM=; 
 b=D2sIGH09BhqP+X8GdT0it898/tIKyll+tEpv1lQjdgTgWgiPZpmDJMq6MFhb4vdhW0+YYXuSHEkI5/LUxkA2gBqn4elv+VjbsuBbb/foGE6THl4R38eVxQC4h7Hd+CWB3JecbPQ8z/HDszZNvXPyY703zfrT1KchU8NfTp6iafo=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=collabora.com;
 spf=pass  smtp.mailfrom=adrian.larumbe@collabora.com;
 dmarc=pass header.from=<adrian.larumbe@collabora.com>
DKIM-Signature: a=rsa-sha256;
 b=Q13FgeyY99lyairGlKmR4bkRCtO7bwXTi54cHHhd1lbRIW1bTLh/iEJSWBbqmombnDkleRtd8y3lPVLIEX4fUpFwYB7Tk3jLJvDEMoURCOEOOd5RrxsT3YtagguJ558y/jU3EhL+5fGRGeVDqsaJQke81fZvo1EuREO0hL2T8/8=;
 c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1;
 bh=ANFcKEZlx25dXNH9KkhpqMfqUZqNad18Nb6sQAUAZfM=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797380220331251.7145584969851;
 Tue, 15 Dec 2026 16:17:00 -0800 (PST)
Date: Wed, 16 Dec 2026 00:16:54 +0000
From: =?utf-8?Q?Adri=C3=A1n?= Larumbe <adrian.larumbe@collabora.com>
To: =?utf-8?B?TWHDrXJh?= Canal <mcanal@igalia.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Faith Ekstrand <faith.ekstrand@collabora.com>,
 Boris Brezillon <boris.brezillon@collabora.com>, 
 Rob Herring <robh@kernel.org>, Steven Price <steven.price@arm.com>, 
 Liviu Dudau <liviu.dudau@arm.com>, Akash Goel <akash.goel@arm.com>, 
 Karunika Choo <karunika.choo@arm.com>,
 Lukas Zapolskas <lukas.zapolskas@arm.com>, 
 Chris Diamand <chris.diamand@arm.com>,
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Alice Ryhl <aliceryhl@google.com>, kernel-dev@igalia.com,
 dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org
Subject: Re: [PATCH v2 2/4] drm/panfrost: Use drm_gem_shmem_sync()
Message-ID: <ayHYbMdE4IhpwnNZ@sobremesa>
References: <20261122-pan-drop-dma-buf-hooks-v2-0-2ed42dce9db6@igalia.com>
 <20261122-pan-drop-dma-buf-hooks-v2-2-2ed42dce9db6@igalia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261122-pan-drop-dma-buf-hooks-v2-2-2ed42dce9db6@igalia.com>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/297.355.45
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed-by: Adrián Larumbe <adrian.larumbe@collabora.com>

On 22.11.2026 19:14, Maíra Canal wrote:
> panfrost_gem_sync() walks the shmem sgt without holding the resv lock,
> so the shrinker can purge a BO and free the sgt during the walk. It also
> repopulates purged BOs, allocating memory the shrinker can no longer
> reclaim.
> 
> The common helper drm_gem_shmem_sync() has the same functionality as
> panfrost_gem_sync(), but it also handles the mentioned cases. Translate
> the Panfrost UAPI sync type to the common shmem type and use the helper
> instead.
> 
> Fixes: 7be45f548976 ("drm/panfrost: Add a PANFROST_SYNC_BO ioctl")
> Signed-off-by: Maíra Canal <mcanal@igalia.com>
> ---
>  drivers/gpu/drm/panfrost/panfrost_gem.c | 74 +++------------------------------
>  1 file changed, 5 insertions(+), 69 deletions(-)
> 
> diff --git a/drivers/gpu/drm/panfrost/panfrost_gem.c b/drivers/gpu/drm/panfrost/panfrost_gem.c
> index 518f24549b9d..8c0facd498d7 100644
> --- a/drivers/gpu/drm/panfrost/panfrost_gem.c
> +++ b/drivers/gpu/drm/panfrost/panfrost_gem.c
> @@ -555,84 +555,20 @@ int
>  panfrost_gem_sync(struct drm_gem_object *obj, u32 type, u32 offset, u32 size)
>  {
>  	struct panfrost_gem_object *bo = to_panfrost_bo(obj);
> -	struct drm_gem_shmem_object *shmem = &bo->base;
> -	const struct drm_device *dev = shmem->base.dev;
> -	struct sg_table *sgt;
> -	struct scatterlist *sgl;
> -	unsigned int count;
> -
> -	/* Make sure the range is in bounds. */
> -	if (offset + size < offset || offset + size > shmem->base.size)
> -		return -EINVAL;
> -
> -	/* Disallow CPU-cache maintenance on imported buffers. */
> -	if (drm_gem_is_imported(&shmem->base))
> -		return -EINVAL;
> +	enum drm_gem_shmem_sync_type shmem_type;
>  
>  	switch (type) {
>  	case PANFROST_BO_SYNC_CPU_CACHE_FLUSH:
> +		shmem_type = DRM_GEM_SHMEM_SYNC_CPU_CACHE_FLUSH;
> +		break;
>  	case PANFROST_BO_SYNC_CPU_CACHE_FLUSH_AND_INVALIDATE:
> +		shmem_type = DRM_GEM_SHMEM_SYNC_CPU_CACHE_FLUSH_AND_INVALIDATE;
>  		break;
> -
>  	default:
>  		return -EINVAL;
>  	}
>  
> -	/* Don't bother if it's WC-mapped */
> -	if (shmem->map_wc)
> -		return 0;
> -
> -	/* Nothing to do if the size is zero. */
> -	if (size == 0)
> -		return 0;
> -
> -	sgt = drm_gem_shmem_get_pages_sgt(shmem);
> -	if (IS_ERR(sgt))
> -		return PTR_ERR(sgt);
> -
> -	for_each_sgtable_dma_sg(sgt, sgl, count) {
> -		if (size == 0)
> -			break;
> -
> -		dma_addr_t paddr = sg_dma_address(sgl);
> -		size_t len = sg_dma_len(sgl);
> -
> -		if (len <= offset) {
> -			offset -= len;
> -			continue;
> -		}
> -
> -		paddr += offset;
> -		len -= offset;
> -		len = min_t(size_t, len, size);
> -		size -= len;
> -		offset = 0;
> -
> -		/* It's unclear whether dma_sync_xxx() is the right API to do CPU
> -		 * cache maintenance given an IOMMU can register their own
> -		 * implementation doing more than just CPU cache flushes/invalidation,
> -		 * and what we really care about here is CPU caches only, but that's
> -		 * the best we have that is both arch-agnostic and does at least the
> -		 * CPU cache maintenance on a <page,offset,size> tuple.
> -		 *
> -		 * Also, I wish we could do a single
> -		 *
> -		 *      dma_sync_single_for_device(BIDIR)
> -		 *
> -		 * and get a flush+invalidate, but that's not how it's implemented
> -		 * in practice (at least on arm64), so we have to make it
> -		 *
> -		 *      dma_sync_single_for_device(TO_DEVICE)
> -		 *      dma_sync_single_for_cpu(FROM_DEVICE)
> -		 *
> -		 * for the flush+invalidate case.
> -		 */
> -		dma_sync_single_for_device(dev->dev, paddr, len, DMA_TO_DEVICE);
> -		if (type == PANFROST_BO_SYNC_CPU_CACHE_FLUSH_AND_INVALIDATE)
> -			dma_sync_single_for_cpu(dev->dev, paddr, len, DMA_FROM_DEVICE);
> -	}
> -
> -	return 0;
> +	return drm_gem_shmem_sync(&bo->base, offset, size, shmem_type);
>  }
>  
>  void
> 
> -- 
> 2.56.0


Adrian Larumbe
