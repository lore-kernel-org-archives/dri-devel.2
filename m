Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EBB2606A31D
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 11:48:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pixelcluster.dev header.i=@pixelcluster.dev header.a=rsa-sha256 header.s=ovhmo-selector-1 header.b=gyEEPsy8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DDB5410E50D;
	Sun, 13 Dec 2026 11:48:02 +0000 (UTC)
Received: from smtpout7.mo539.mail-out.ovh.net
 (smtpout7.mo539.mail-out.ovh.net [51.210.91.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 648CD10E50D
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 11:47:56 +0000 (UTC)
Received: from director4.derp.mail-out.ovh.net
 (director4.derp.mail-out.ovh.net [79.137.60.37])
 by mo539.mail-out.ovh.net (Postfix) with ESMTPS id 4jnM4n1JXvz41xb;
 Sun, 13 Dec 2026 11:47:53 +0000 (UTC)
Received: from director4.derp.mail-out.ovh.net
 (director4.derp.mail-out.ovh.net. [127.0.0.1])
 by director4.derp.mail-out.ovh.net (inspect_sender_mail_agent) with SMTP
 for <arunpravin.paneerselvam@amd.com>; Sun, 13 Dec 2026 11:47:52 +0000 (UTC)
Received: from mta2.priv.ovhmail-u1.ea.mail.ovh.net (unknown [10.110.113.245])
 by director4.derp.mail-out.ovh.net (Postfix) with ESMTPS id
 4jnM4m5XGDz1xt7; Sun, 13 Dec 2026 11:47:52 +0000 (UTC)
Received: from pixelcluster.dev (unknown [10.1.6.9])
 (Authenticated sender: nat@pixelcluster.dev)
 by mta2.priv.ovhmail-u1.ea.mail.ovh.net (Postfix) with ESMTPSA id B340B3E1796; 
 Sun, 13 Dec 2026 11:47:51 +0000 (UTC)
Authentication-Results: garm.ovh; auth=pass
 (GARM-101G0046cd94cf4-7729-465c-9c92-2f4485714a89,
 D73E5D991961B8A3E3A6CED405B70ACE6676C64F) smtp.auth=nat@pixelcluster.dev
X-OVh-ClientIp: 141.95.41.139
From: Natalie Vock <nat@pixelcluster.dev>
To: Arun Pravin <arunpravin.paneerselvam@amd.com>,
 dri-devel@lists.freedesktop.org, Jiahou Chu <jiahouchu@gmail.com>
Cc: Thomas =?UTF-8?B?SGVsbHN0csO2bQ==?= <thomas.hellstrom@linux.intel.com>,
 Matthew Auld <matthew.auld@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-kernel@vger.kernel.org, Jiahou Chu <jiahouchu@gmail.com>
Subject: Re: [RFC PATCH] drm/ttm: defer evicting BOs with active bookkeeping
 fences
Date: Sun, 13 Dec 2026 12:47:50 +0100
Message-ID: <Ru2cRzUXRbWFZ6_7wWgMnQ@pixelcluster.dev>
In-Reply-To: <20261212162151.68233-1-jiahouchu@gmail.com>
References: <20261212162151.68233-1-jiahouchu@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"
x-ovh-tracer-id: 9648962204495929660
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTF1dXW3Jms6Vf1T+DAl5fr0h6CtlnMVnAWvol8SjS0zGClBw+BretcR5bLizhPhGy8VCW2zzCyF/NjVXAgAAPWX7v0Efxz89X6Rwdyg9WHiW6sNIF+e6cUTB6XRkd9tebPEr5yXRiuudmRgGQLb/yVvJ1VqL7ZZj2lRevYUZat7yJy+wHxAu68Nt9dBaW4l/D6iS2BrlRvVMBq1eO0yRXIjymD7oz2XH4z/NaIY3Vvcj9e8Ovagf5n08lW+yp17AicGQt9Mu+IxaRntJFQoknzqTkD9tmxt3mZpYVAzwKkSgSlL69m5Dv4YglbLFvnbkHiQIEtpyvS4gydMi23Iqwwbbd/gxxDrVXTPOjicdaVFYv+EpMJxTvaccse4ZXYzbz/8DpIVytMXDDt1c7qXdSk2Tk+CwcctBQkFrqXFRnZEXIT69chgK5/5HruK7E8Ei/KSIm5Z3ZKvoSsjoBbGMnYavhQ7Tz3xMmFK1ysFDWAp4tZ3FSnMmJI2C3onq2QPBzLRrWm1HXE5sbgrWHIpjHeEJYJxaSWlR/AXBUQofWph9HFKTSQrDtUXEx9Ir8a3dNWkEBrDrgwVTh704njLX4dxY1giR4ed6rCggX4Ia4fuoVPbYm2d7XRByFLx3qYhA/6k+vcH0VPp7IFE5jV4uJsZDoB+ZSTGLgmWi3BCch903g
DKIM-Signature: a=rsa-sha256; bh=wm6AD222V88ppKJuC9TkM5GRTM8bnxz4x3CqW7IrGxo=; 
 c=relaxed/relaxed; d=pixelcluster.dev; h=From;
 s=ovhmo-selector-1; t=1797162474; v=1;
 b=gyEEPsy8+1cFgSbWVjiGUnOQnXbQD5RQN1zPw/vHYmJUreaPmurYelxctWIe56/GTQG4uHb7
 FYEodxZVsabZT6Q6x3xOIWwroyUpC2qcvaZEymYmVZ3UNHQmh1jM5fb/hwePJike8oSnexQXdxJ
 6eiYshFn94xjs9LOb7zYsg8KHKrjMUSK41JoQY6IxaJFE7ZgrVLpYrkgfLGlK4xdMGNC58tltbH
 C3CQY4hfSZ1/nFle6vIpyPX9QBiBrNyNZiMaoA0pjse9tus6Qwsoz2cp0v2K4S+E6E5YfNv3tYW
 J3pcwgMc0+h/4wLnGcWtXHUGyzyISuHcZBEDpW5Ni3hbw==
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Saturday, 12 December 2026 17:21 Jiahou Chu wrote:
> During blocking VRAM allocations, TTM walks the LRU list and evicts the
> first non-pinned candidate whose reservation lock can be acquired, even if
> that buffer object carries an unsignaled DMA_RESV_USAGE_BOOKKEEP fence.
> 
> For compute and user-mode queue workloads (such as AMDKFD processes on
> non-XNACK hardware), every mapped BO carries an active eviction fence
> while compute queues are running. Evicting even a single such BO triggers
> process-wide queue preemption and 100ms+ stalls, even when idle BOs with
> signaled fences remain further down the LRU list at the same cgroup
> protection tier.

Sounds like amdkfd doesn't properly pipeline evictions? That should be
fixed instead.

Natalie

> 
> Track active bookkeeping fences with orthogonal try_busy/hit_busy flags in
> struct ttm_bo_evict_walk so both ttm_bo_evict_alloc() and
> ttm_bo_evict_cgroup() prefer evicting idle BOs before falling back to busy
> BOs, while strictly preserving dmem.low protection boundaries:
> 
>   1. Unprotected idle BOs       (try_low=false, try_busy=false)
>   2. Unprotected busy BOs       (try_low=false, try_busy=true)
>   3. dmem.low-protected idle    (try_low=true,  try_busy=false)
>   4. dmem.low-protected busy    (try_low=true,  try_busy=true)
> 
> Signed-off-by: Jiahou Chu <jiahouchu@gmail.com>
> ---
>  drivers/gpu/drm/ttm/ttm_bo.c | 82 ++++++++++++++++++++++++++++++++++--
>  1 file changed, 78 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/gpu/drm/ttm/ttm_bo.c b/drivers/gpu/drm/ttm/ttm_bo.c
> index 53c68e29e..e5387b2d5 100644
> --- a/drivers/gpu/drm/ttm/ttm_bo.c
> +++ b/drivers/gpu/drm/ttm/ttm_bo.c
> @@ -618,6 +618,10 @@ struct ttm_bo_evict_walk {
>  	bool try_low;
>  	/** @hit_low: If we cannot evict a bo when @try_low is false (first pass) */
>  	bool hit_low;
> +	/** @try_busy: Whether we should attempt to evict BOs with active bookkeeping fences */
> +	bool try_busy;
> +	/** @hit_busy: If we skipped a busy BO when @try_busy is false */
> +	bool hit_busy;
>  
>  	/** @alloc_state: State associated with the allocation attempt. */
>  	struct ttm_bo_alloc_state *alloc_state;
> @@ -681,6 +685,17 @@ static s64 ttm_bo_evict_cb(struct ttm_lru_walk *walk, struct ttm_buffer_object *
>  	if (bo->pin_count || !bo->bdev->funcs->eviction_valuable(bo, evict_walk->place))
>  		return 0;
>  
> +	/*
> +	 * Defer evicting BOs carrying active GPU/compute bookkeeping fences
> +	 * (e.g. AMDKFD eviction fences or active user queues) until idle BOs
> +	 * within the same cgroup protection tier have been exhausted.
> +	 */
> +	if (!bo->deleted && !evict_walk->try_busy &&
> +	    !dma_resv_test_signaled(bo->base.resv, DMA_RESV_USAGE_BOOKKEEP)) {
> +		evict_walk->hit_busy = true;
> +		return 0;
> +	}
> +
>  	if (bo->deleted) {
>  		lret = ttm_bo_wait_ctx(bo, walk->arg.ctx);
>  		if (!lret)
> @@ -745,6 +760,15 @@ static int ttm_bo_evict_alloc(struct ttm_device *bdev,
>  	evict_walk.walk.arg.trylock_only = true;
>  	lret = ttm_lru_walk_for_evict(&evict_walk.walk, bdev, man, 1);
>  
> +	/*
> +	 * If unprotected idle BOs were insufficient, fall back to unprotected
> +	 * BOs with active bookkeeping fences before crossing dmem.low.
> +	 */
> +	if (!lret && evict_walk.hit_busy) {
> +		evict_walk.try_busy = true;
> +		lret = ttm_lru_walk_for_evict(&evict_walk.walk, bdev, man, 1);
> +	}
> +
>  	/* If we failed to find enough BOs to evict, but we skipped over
>  	 * some BOs because they were covered by dmem low protection, retry
>  	 * evicting these protected BOs too, except if we're told not to
> @@ -752,13 +776,22 @@ static int ttm_bo_evict_alloc(struct ttm_device *bdev,
>  	 */
>  	if (!lret && evict_walk.hit_low && state->may_try_low) {
>  		evict_walk.try_low = true;
> +		evict_walk.try_busy = false;
> +		evict_walk.hit_busy = false;
>  		lret = ttm_lru_walk_for_evict(&evict_walk.walk, bdev, man, 1);
> +		if (!lret && evict_walk.hit_busy) {
> +			evict_walk.try_busy = true;
> +			lret = ttm_lru_walk_for_evict(&evict_walk.walk, bdev, man, 1);
> +		}
>  	}
>  	if (lret || !ticket)
>  		goto out;
>  
> -	/* Reset low limit */
> -	evict_walk.try_low = evict_walk.hit_low = false;
> +	/* Reset low and busy-fence pass state */
> +	evict_walk.try_low = false;
> +	evict_walk.hit_low = false;
> +	evict_walk.try_busy = false;
> +	evict_walk.hit_busy = false;
>  	/* If ticket-locking, repeat while making progress. */
>  	evict_walk.walk.arg.trylock_only = false;
>  
> @@ -770,10 +803,17 @@ static int ttm_bo_evict_alloc(struct ttm_device *bdev,
>  		lret = ttm_lru_walk_for_evict(&evict_walk.walk, bdev, man, 1);
>  	} while (!lret && evict_walk.evicted);
>  
> +	if (!lret && evict_walk.hit_busy && !evict_walk.try_busy) {
> +		evict_walk.try_busy = true;
> +		goto retry;
> +	}
> +
>  	/* We hit the low limit? Try once more */
>  	if (!lret && evict_walk.hit_low && !evict_walk.try_low &&
> -			state->may_try_low) {
> +	    state->may_try_low) {
>  		evict_walk.try_low = true;
> +		evict_walk.try_busy = false;
> +		evict_walk.hit_busy = false;
>  		goto retry;
>  	}
>  out:
> @@ -825,9 +865,22 @@ s64 ttm_bo_evict_cgroup(struct ttm_device *bdev,
>  	if (lret < 0 || lret >= target_bytes)
>  		return lret;
>  
> +	if (evict_walk.hit_busy) {
> +		evict_walk.try_busy = true;
> +		pass = ttm_lru_walk_for_evict(&evict_walk.walk, bdev, man,
> +					      target_bytes - lret);
> +		if (pass < 0)
> +			return pass;
> +		lret += pass;
> +		if (lret >= target_bytes)
> +			return lret;
> +	}
> +
>  	/* Second pass: also evict BOs at the low watermark. */
>  	if (evict_walk.hit_low) {
>  		evict_walk.try_low = true;
> +		evict_walk.try_busy = false;
> +		evict_walk.hit_busy = false;
>  		pass = ttm_lru_walk_for_evict(&evict_walk.walk, bdev, man,
>  					      target_bytes - lret);
>  		if (pass < 0)
> @@ -835,10 +888,24 @@ s64 ttm_bo_evict_cgroup(struct ttm_device *bdev,
>  		lret += pass;
>  		if (lret >= target_bytes)
>  			return lret;
> +
> +		if (evict_walk.hit_busy) {
> +			evict_walk.try_busy = true;
> +			pass = ttm_lru_walk_for_evict(&evict_walk.walk, bdev, man,
> +						      target_bytes - lret);
> +			if (pass < 0)
> +				return pass;
> +			lret += pass;
> +			if (lret >= target_bytes)
> +				return lret;
> +		}
>  	}
>  
>  	/* Full sleeping-lock pass for remaining target. */
> -	evict_walk.try_low = evict_walk.hit_low = false;
> +	evict_walk.try_low = false;
> +	evict_walk.hit_low = false;
> +	evict_walk.try_busy = false;
> +	evict_walk.hit_busy = false;
>  	evict_walk.walk.arg.trylock_only = false;
>  
>  retry:
> @@ -854,9 +921,16 @@ s64 ttm_bo_evict_cgroup(struct ttm_device *bdev,
>  		lret += pass;
>  	} while (lret < target_bytes && evict_walk.evicted);
>  
> +	if (lret < target_bytes && evict_walk.hit_busy && !evict_walk.try_busy) {
> +		evict_walk.try_busy = true;
> +		goto retry;
> +	}
> +
>  	/* One more attempt if we hit the low limit during sleeping-lock pass. */
>  	if (lret < target_bytes && evict_walk.hit_low && !evict_walk.try_low) {
>  		evict_walk.try_low = true;
> +		evict_walk.try_busy = false;
> +		evict_walk.hit_busy = false;
>  		goto retry;
>  	}
>  
> 
> base-commit: a2ed11ba63f14b369c5d52b524e83a796338218f
> 




