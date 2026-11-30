Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92B33606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 16:09:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hcQoISu0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E836710E028;
	Mon, 30 Nov 2026 16:09:26 +0000 (UTC)
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com
 [209.85.216.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 01E2410E2E1
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 16:09:19 +0000 (UTC)
Received: by mail-pj1-f45.google.com with SMTP id
 98e67ed59e1d1-3ac78f4c10bso4689114a91.1
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 08:09:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796054959; x=1796659759; darn=lists.freedesktop.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=hzKFR+JIjxs8Hh9yNRhNTy8n4K84rCbj3cUQEUmSq4c=;
 b=hcQoISu0kBNue1qDgaeLiwJHZ092EdGX9xEaeHM6uNbgyg18SMaU9xRDmJS0hMSHxJ
 8O3FtH901frvU3lWSyxFA/60kBLnEt4oxB9QjLuHvlZwX1uDWPG+BHJmqICnl0Tx5dFg
 038uGig3cyQ17lDphuDSTwCh7UfRRCiJBO6OSlxwTyEtKYHI6p62YRqWaF7TvWv5d0wb
 pRVrLmT/gulk4rTsyNp/Vncu7pTzca72C6T7A4d5t5k1fJ7HEz4Pba8V3SSBzn0lj7xK
 mmAhfwg90NjZ2c9chnJfJOUdiYI9kve0/pE687bcGuJ0qJcRs4GmUcaO0JsMVKO2RgaW
 MvTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796054959; x=1796659759;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=hzKFR+JIjxs8Hh9yNRhNTy8n4K84rCbj3cUQEUmSq4c=;
 b=qCL2R7X6if2vXnQw2sMdIvQru/KSWOeHmN/9HikLj/Hl2a5gtl47zdA4TMK2Hvrx6f
 fra8CsFSCUPfYWCswKEoexEl5YhiRHlmft4/gKmzjyp3POpG9h9iexwv0SYV6Asgb/GW
 iXzIOxS7+6G3Ey0zSjMkTIA4DKghGE3nL5rAY+/BXGTP3oWKJTtJVtLpJJesGIbNdgFh
 Hac7ZljhuJeU3mOLkhfKvjyrFRT5jgZJl2NwE93KoVuFZXBRmX8dbSGGnrCCMVyoACFl
 bfnuBXJKMdIiOTuZkk2WuNVUS1IzoIi4aX3Uwv/j0UlHZbGvFjQjZNgYNhJzc5AgmmjL
 qYQA==
X-Forwarded-Encrypted: i=1;
 AL+hErHBaYR58l/FS0yGeA3Qncl2AHKOV4NIPQuT9iNBchwko6Xydxi3K2aGr3k5FFM8EP5j8268sUfcv5s=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/pCCqBVsGfUtH5sIfK2X23sr+KcTm9qMuVVX6IwmceWGpwtyuE
 rrja0LTMHfYmBPOttiDi3n4ssv8FvIhdtI5HRqCFs/P6lm40yUgYYCXt
X-Gm-Gg: AZFdTZdYT0TvIuIPvFvQf49ks3Aim5zfmmybGCMguHTaJUrHxYUStn1MwwHhd2AVXSM
 d0kafhDL33jn0Mwar657h5e4W6Mn/pYyXx3YKOIIBWhN7C1OCldDGXStHGQcfaeXBz50B0e4+15
 SofU2ay8Fa5U+bmppgi3oZUog3aeuSFNP+AkxLhhOpQuY1n7U5y4KeuGUOABTzvZxVQLF+f/SF0
 lwjbCiw6amMZciurfgHwgOZrAZLyNucdB2NMVBWHHuXmOKIk4Ijc/ukPgc/USV0j7bf69auJrGw
 yWHb786YJtcoJ5PeAYbQIB88CvxBJoATv+k9FTzXWVjiGwFCnp5e93jRGlV6WycnMif4yeE9Xde
 2SR7smHR7ns8f5ENd7jYH3usNUd8Qnf9PDFUX4w1EX66A0a/YoYjCTyqMlXiZwIrY8IOIvZDrgu
 EEnPImDNbVwP2oGmfKcY/vaROnpNl9ReNcppupf4wADUuofn9H0burKU7bVReGOZGuFYbyZSPKe
 apD7TAIFdeLoEavetAnQLDvveVAIaJ31S8clIQNRB1dZraaOncyENkEbo3JJJW5JrbM2L1wY+xA
 ga7j4ItfhkMk2yoyAjQHvDQuqgXo6LYN
X-Received: by 2002:a17:90b:1802:b0:3b0:c11a:9026 with SMTP id
 98e67ed59e1d1-3b41c95fa0cmr33612945a91.55.1796054959228; 
 Mon, 30 Nov 2026 08:09:19 -0800 (PST)
Received: from skinsburskii ([76.135.114.51]) by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde6cea770asm18686531a12.3.2026.11.30.08.09.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 08:09:18 -0800 (PST)
Date: Mon, 30 Nov 2026 08:09:16 -0800
From: Stanislav Kinsburskii <skinsburskii@gmail.com>
To: Nitin Gote <nitin.r.gote@intel.com>
Cc: intel-xe@lists.freedesktop.org, Jason Gunthorpe <jgg@ziepe.ca>,
 Leon Romanovsky <leon@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Matthew Brost <matthew.brost@intel.com>,
 Thomas Hellstrom <thomas.hellstrom@linux.intel.com>,
 linux-mm@kvack.org, dri-devel@lists.freedesktop.org
Subject: Re: [PATCH] mm/hmm: fix premature -EBUSY in
 hmm_range_fault_unlocked_timeout()
Message-ID: <aw2frJnb8cQe4h3p@skinsburskii>
References: <20261130143148.2164561-2-nitin.r.gote@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130143148.2164561-2-nitin.r.gote@intel.com>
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 08:01:49PM +0530, Nitin Gote wrote:
> hmm_range_fault_unlocked_timeout() starts its retry deadline before
> mmu_interval_read_begin() and mmap_read_lock_killable(), and checks it
> before calling hmm_range_fault_locked(). Both calls can sleep for a
> long time if another thread is invalidating or holds mmap_lock for
> write. Today, if that sleep is longer than the timeout, we return
> -EBUSY without even trying the fault, although nothing invalidated
> our range.
> 
> The open-coded loops that the helper replaced only checked the
> deadline after hmm_range_fault() had actually returned -EBUSY,
> so lock waits never consumed the retry budget.
> 
> This is seen with igt@xe_exec_threads@threads-hang-*userptr-invalidate*:
> one thread's mmap(MAP_FIXED) holds mmap_lock for write while the xe
> notifier waits for a hung job to time out. Another thread repinning
> its own userptr waits behind it for more than
> HMM_RANGE_DEFAULT_TIMEOUT, and DRM_IOCTL_XE_EXEC fails with -EBUSY:
> 
>   xe/xe_ioctl-CRITICAL: Failed assertion: __xe_exec(fd, exec) == 0
>   xe/xe_ioctl-CRITICAL: error: -16 != 0
> 
> Keep the retry timeout, but check it only when hmm_range_fault_locked()
> returns -EBUSY with mmap_lock still held, i.e. on a real invalidation
> collision. This restores the behaviour callers had before the
> conversion, and keeps the deadline reset when a fault drops mmap_lock.
> 

Could you clarify in the commit message that time spent waiting for the
notifier or mmap_lock still counts toward the deadline, and that HMM now
checks for expiry only after detecting an invalidation collision?

I'd also scope the claim about restoring the old behavior to
drm_gpusvm_get_pages(), since the old drm_gpusvm_range_evict() loop
could time out before faulting.

LGTM and thank you.

Reviewed-by: Stanislav Kinsburskii <skinsburskii@gmail.com>

> Assisted-by: LLM
> Closes: https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9096
> Fixes: 121170831228 ("mm/hmm: add hmm_range_fault_unlocked_timeout() for mmap lock-drop support")
> Cc: Stanislav Kinsburskii <skinsburskii@gmail.com>
> Cc: Jason Gunthorpe <jgg@ziepe.ca>
> Cc: Leon Romanovsky <leon@kernel.org>
> Cc: Andrew Morton <akpm@linux-foundation.org>
> Cc: Matthew Brost <matthew.brost@intel.com>
> Cc: Thomas Hellstrom <thomas.hellstrom@linux.intel.com>
> Cc: linux-mm@kvack.org
> Cc: dri-devel@lists.freedesktop.org
> Signed-off-by: Nitin Gote <nitin.r.gote@intel.com>
> ---
>  mm/hmm.c | 12 ++++++------
>  1 file changed, 6 insertions(+), 6 deletions(-)
> 
> diff --git a/mm/hmm.c b/mm/hmm.c
> index 9871d3c3cd07..e520424394af 100644
> --- a/mm/hmm.c
> +++ b/mm/hmm.c
> @@ -815,15 +815,15 @@ int hmm_range_fault_unlocked_timeout(struct hmm_range *range,
>  			return -EFAULT;
>  		}
>  
> -		if (timeout && time_after(jiffies, deadline)) {
> -			mmap_read_unlock(mm);
> -			return -EBUSY;
> -		}
> -
>  		locked = true;
>  		ret = hmm_range_fault_locked(range, &locked);
> -		if (locked)
> +		if (locked) {
>  			mmap_read_unlock(mm);
> +			/* Only invalidation collisions count against the timeout */
> +			if (ret == -EBUSY && timeout &&
> +			    time_after(jiffies, deadline))
> +				return -EBUSY;
> +		}
>  	} while (ret == -EBUSY);
>  
>  	return ret;
> -- 
> 2.50.1
> 
