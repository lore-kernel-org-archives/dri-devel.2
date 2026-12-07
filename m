Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8A3C606A338
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 13:30:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=AEVc7sA0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 652ED10E58A;
	Mon,  7 Dec 2026 13:30:26 +0000 (UTC)
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com
 [209.85.219.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 79C9D10E59C
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 13:30:19 +0000 (UTC)
Received: by mail-qv1-f54.google.com with SMTP id
 6a1803df08f44-92110499585so31209916d6.0
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 05:30:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ziepe.ca; s=google; t=1796650217; x=1797255017; darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=M/hlJiJ91XSG1aWQOmtkSTYQ+bFHtcotCAWPnuD6mv8=;
 b=AEVc7sA0gcINmCdPb2b5ArL9G8qnqZWgg7gkoOUKXneklqctmWnntidd+goN8M7sJH
 f479VdffGMlZfO/phSBdWiAQJPrmrP6YZVv7cJRZJOU0ANneWDRtFUGEeN0TvrhWTA1f
 hxXmh1TdKYJRMhZLtn1lAUtgFBSDOdmrS+DPPIdTLlQbm718JoPOpYABCPrMJ5xzmtON
 yPM8/EYdg1yC0/OlulPHkDiXHi3OK3gXpJ7JQWiCpaSw6b903Gv0eNifhqzZ+OfKC26z
 Qb+fkXHi8v4875h5lmcoNBaXLHmJlLaAvp2j02SoavVYPjgdGx0+IyM/2J23Lufz8l7z
 EFYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796650217; x=1797255017;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=M/hlJiJ91XSG1aWQOmtkSTYQ+bFHtcotCAWPnuD6mv8=;
 b=tgg8O8YiZZMGTZXpEMJ1qErJeqMC7Tx6aCKfqq2t9fhn1cpWXG79xHL5tJ9XqF6A1q
 cuWPe+APi0PTVF2J3e+c6b+i+auMKu/b2oUEcZq+UoEAs1RL5xpsWZTGQwS5g9p7L3Ll
 UU/34U7q3EuhbVzFYOGFrAGuhjtZEUXktBPUmXjTmI2NyMgL19fVgvx8H9280DNnqxzN
 wO56wIXftVWK6A4/T72OB6XcULPz2k67PWRuz0tT2QBpyMwOX4pU/DnyGT+z0cbSa3zC
 go4ZtiWpkAjxEeTP5ekY0QID7c72nIojKiaYQdvnBL15VY52jcN9vE8MG7pW/k7G7iQa
 2Mow==
X-Forwarded-Encrypted: i=1;
 AL+hErF2Yzn8FjM++tKqHlriSBQ8/0jOulFWqAEwviAiU208v7OmRdnrXjIIh+8rl09uf9fu7a5WaFBwZ1Y=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE33JQKUKE5MFzWQ4DuQ3WXFuySPps6yr8+2dTSmNSb5+T+LjbM
 I8iDWEmHhw7PVcnABCyAm2RxOKV67OlONGOFKwS5FqCnbhtoJc10bF/H1T3ho/rUOnw=
X-Gm-Gg: AZFdTZdvBd+vvFlGNSc1qgHxb6wHyZ6uJHFYEkzsBLgbC8pIy5fjydmumxVtESiNT+z
 Kwa5j35KV0W9WCweIIvs5thinoKWZHLfG8r4w9p1hS43RHKhuw/uhlvjGklkJQ42iH5HBC9/zu+
 cwfdyPtvuniauCntgVefJY1rA5+mfmzB9JxNIYg2hZsWzjlZA3o111iX5Ub2bK9ExtFPxe1DXnJ
 MdfWKgoRKUCiCSL76FyTLOGBXdhujZHRr2WHYI3Gnc/cWdt4sTyd/ylputBAAfC+GQba+82tT/q
 lYFcDdfH0XxDxmip38snCwqUN8M464mQpfUP36CfztdV9hJemMlQYgEIvX2BWzBx8YKwqtu8TgY
 Y81YvG+iq6Q36mytvR/GmBGvPNBG1zcA1qKqUYRVcWHPYqz9wWO8vEnvhvINUrGCSwLECUIiyAK
 FmDuJWpKV6KFsexqbGSl85xVARqgeGNEEiHudoydkimOOHLvbW9QfUFvt/xJPVNr74sY34H3vX9
 vF2TZJ8q5tEvlj5wW7KtXgJZYZ24WDT9fAYpTTBDqV8vwxRnl6XO4EJJXH4J7NFqYioS8ps0H44
 9MBZ9H5lOshxuhYY49PrwHMUVeogfz1j7TK436ZHP50HrxiVvKKl7wxpQwnzj2VfXT+phV7zKRu
 C5/huGcET
X-Received: by 2002:a05:6214:2507:b0:921:2e36:b781 with SMTP id
 6a1803df08f44-921e244fc90mr159079856d6.16.1796650217258; 
 Mon, 07 Dec 2026 05:30:17 -0800 (PST)
Received: from ziepe.ca
 (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net.
 [142.68.97.81]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-921e05b8282sm90185036d6.45.2026.12.07.05.30.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 05:30:16 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
 (envelope-from <jgg@ziepe.ca>) id 1xaYnH-0000000HYyF-3VCd;
 Mon, 07 Dec 2026 09:30:15 -0400
Date: Mon, 7 Dec 2026 09:30:15 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, linux-coco@lists.linux.dev,
 Andrew Morton <akpm@linux-foundation.org>,
 Catalin Marinas <catalin.marinas@arm.com>,
 Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
 Joerg Roedel <joro@8bytes.org>, Marc Zyngier <maz@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>, Steven Price <steven.price@arm.com>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, Will Deacon <will@kernel.org>,
 "T.J. Mercier" <tjmercier@google.com>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Heiko Carstens <hca@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Dave Hansen <dave.hansen@linux.intel.com>,
 Kiryl Shutsemau <kas@kernel.org>,
 Rick Edgecombe <rick.p.edgecombe@intel.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Haiyang Zhang <haiyangz@microsoft.com>,
 Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>,
 Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
 dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
 linaro-mm-sig@lists.linaro.org,
 linux-arm-kernel@lists.infradead.org, linux-media@vger.kernel.org,
 linux-mm@kvack.org, kvmarm@lists.linux.dev, patches@lists.linux.dev
Subject: Re: [PATCH v11 15/23] dma-contiguous: Derive shared alignment from
 DMA attributes
Message-ID: <20261207133015.GL1074888@ziepe.ca>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <CGME20261202095833eucas1p2ce446fc9ff49bb38124133a1604e4e2d@eucas1p2.samsung.com>
 <20261202095446.2029567-16-aneesh.kumar@kernel.org>
 <c70f20e8-ae51-490f-b85a-03dc73acb930@samsung.com>
 <20261203153644.GA1074888@ziepe.ca> <yq5aa4mhterq.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <yq5aa4mhterq.fsf@kernel.org>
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 06:43:29PM +0530, Aneesh Kumar K.V wrote:
> > This helper is quite close to what __dma_direct_alloc_pages() does, so
> > perhaps there is some room for further sharing in this twisty maze of
> > allocator paths we have :\
> 
> I can make that switch for the atomic pools. Backing memory successfully
> added to a pool is never released, so we only need to remember whether
> it came from CMA or alloc_cc_shared() locally, for pool expansion failure
> cleanup.
> 
> For dma_direct_alloc(), the allocations are freed later. On release, CMA
> backing needs its size rounded to the sharing granule, restored to
> private state, and released to CMA. Buddy backing from alloc_cc_shared()
> needs free_cc_shared(), which restores and releases the entire
> allocation.
> 
> Even if we open-code free_cc_shared(), the backing sizes can differ. CMA
> rounds to the sharing granule, while alloc_cc_shared() rounds further to
> a power-of-two number of pages for the compound allocation.

Just like the normal allocator this should all be hidden inside CMA's
API and not leak out.

Since the CMA free takes a size it should also be able to compute the
matching rounding that the alloc did.

> To use the same size when making either allocation private, we would
> also need to round CMA allocations to that power-of-two size. Otherwise,
> we still need to distinguish CMA from buddy backing before freeing it.

? We already have dedicated free paths from CMA, you need just to
trigger a CC free in all these case.

Jason
