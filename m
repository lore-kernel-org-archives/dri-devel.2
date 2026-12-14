Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEE7A606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:03:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Kp04uN3S
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4F17810EBF3;
	Mon, 14 Dec 2026 17:03:35 +0000 (UTC)
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by gabe.freedesktop.org (Postfix) with ESMTP id 38C4710F827
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 17:03:29 +0000 (UTC)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
 by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1B7F71476;
 Mon, 14 Dec 2026 09:03:26 -0800 (PST)
Received: from [10.57.34.193] (unknown [10.57.34.193])
 by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D27163F632;
 Mon, 14 Dec 2026 09:03:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
 t=1797267808; bh=jTvqozXdy1lPoNffEXyg0QSPcGHtD811vGbDDNK6s8Q=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=Kp04uN3SaOLK6KczysjI1TgNcLaVtGnnGnpXNczhDdK/BlRpUEElgO6IxAS0d40/j
 gL8q36xhpQWcs95uwgdBzU+WUsaEAF9rOXLV3T+l/lY3zfhPEbkiZhwLWa08InAzFR
 N9DKQPXtCTQbuAF7yL5oyYi5iTx4fytCgOoA/5HQ=
Message-ID: <3f9408f7-2c5b-413b-b5a3-25bf88005f7b@arm.com>
Date: Mon, 14 Dec 2026 17:03:24 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/4] drm/panfrost: Use drm_gem_shmem_sync()
To: =?UTF-8?Q?Ma=C3=ADra_Canal?= <mcanal@igalia.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Faith Ekstrand <faith.ekstrand@collabora.com>,
 Boris Brezillon <boris.brezillon@collabora.com>,
 Rob Herring <robh@kernel.org>, =?UTF-8?Q?Adri=C3=A1n_Larumbe?=
 <adrian.larumbe@collabora.com>, Liviu Dudau <liviu.dudau@arm.com>,
 Akash Goel <akash.goel@arm.com>, Karunika Choo <karunika.choo@arm.com>,
 Lukas Zapolskas <lukas.zapolskas@arm.com>,
 Chris Diamand <chris.diamand@arm.com>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Alice Ryhl <aliceryhl@google.com>
Cc: kernel-dev@igalia.com, dri-devel@lists.freedesktop.org,
 rust-for-linux@vger.kernel.org
References: <20261122-pan-drop-dma-buf-hooks-v2-0-2ed42dce9db6@igalia.com>
 <20261122-pan-drop-dma-buf-hooks-v2-2-2ed42dce9db6@igalia.com>
From: Steven Price <steven.price@arm.com>
Content-Language: en-GB
In-Reply-To: <20261122-pan-drop-dma-buf-hooks-v2-2-2ed42dce9db6@igalia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 22/11/2026 22:14, Maíra Canal wrote:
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

Reviewed-by: Steven Price <steven.price@arm.com>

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

