Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00DDE606A69C
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 16:13:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=pEQh7iGE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4C5D610F478;
	Mon,  7 Dec 2026 16:13:40 +0000 (UTC)
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com
 [209.85.160.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7ED2810F478
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 16:13:34 +0000 (UTC)
Received: by mail-qt1-f179.google.com with SMTP id
 d75a77b69052e-53639b8903bso39277811cf.0
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 08:13:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ziepe.ca; s=google; t=1796660013; x=1797264813; darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Jnk5MC2Qr08yCliQ1KqhEKiVdANkcEBPh8h6v/kQSV8=;
 b=pEQh7iGE7Sebr3mtM6X8XD6e7JXAqlgMz8lFnxFSDVVT1qk7d9SYKkeKMY1Ixmy8X7
 S/JkotOQTIbAqOvkUXNO4tiOh8SwA0BYkD6gsQoaze8y2TbUWKn5CBeAuF+1IwIdZYTg
 aAIlAI3bQVo94eJQzw83VYFHygQU+xOLBwaWbrDF7VP1+ThlUzSFxwSzuwGMf41DHqwe
 W8aXdi0zhH+KmdfTgNmdn4rCODCp6icdKRdPDGS1HJeMomhx8nw8PpZzl+WI9XtMFxqf
 UGeIIcAizpS/chZ8uHNkTNxRHqMQLwgKrraNx2AKVF65aKzKhuMd/AtK+JeWBOXNTQSq
 lvRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796660013; x=1797264813;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Jnk5MC2Qr08yCliQ1KqhEKiVdANkcEBPh8h6v/kQSV8=;
 b=Xir89Ply39aPDeE5aytkwbE6YTRiQWrxvJkpQ4fPFRt4xoJ29THbp6FpCTJ5zePqu5
 KWnaxrvh9DDjbBmoe+0SLVTpUYzF+f8FCTwO03/zeN5Z3+Wm95BQ1cVGGz3MBizXpNvS
 wAyqYMQY0gePBgt/gQk14KASI4WVWpsl8szzK92KJlV1XesQd7CROXRT1X8EBVLeM8x5
 QE1ZbbSrmO9Bg5ykNmynOdFp982YAkZQ0YdkKdxmr5iHLOt9P6bfM9xFrRBbYcb8qqVt
 /mitq2fn+pMh7UsdOcUEwstJCdSvLjZsApFyF9+Ab9smIL9dkCVCuiOASL4hsA7F823y
 0YTw==
X-Forwarded-Encrypted: i=1;
 AL+hErGPfJ4Y+M5SLgi9szLMgfhFKHEQPDMbZsUQ9LJN1qHmpVARshSTbXg1VTesibiertgEb8G2214TtJo=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9wQ5JWM0L01pp9tP2Jr2n1tXPigF2F/AhY+5823A4JXTStlZQG
 DTKUlHOEOinqIWbCLABP5x8fjJeReqXhRvHkz2iqMEoC0bzepFIduySoWVdp7OOOBCc=
X-Gm-Gg: AZFdTZemv98jnLzrEt1aO0LNqkof0GUVkX+nwMw1tztBRs8I7FNp/4/GkpfxIYbZxNF
 +uf0hoKMGyI9oI8QvzPHXsjCPvPcE15AQCGd739csxE5FQEUhaFP5y31REsZEfBPbmQoWJd8zuJ
 fl6y/KfHh21elNIkSOeju/bHXavCZ8A1SeeyaU3FuwxAzTYo19tQ4urgcXJCJO6RV0F/ltySMf1
 tHeJNs6341+XjqqoXVFXcKgT0fGXNQFo592p0LuKMvYpPizO++vKHVmq5O1pn46QMbKhwqGA5xs
 LOJQJjEtVzNgfCNVZ/quQSPEFDp8neNMDqMuQ7pCwZHcTSca2PlMlgW0MDOdzbR+V9Qo6w1IUV+
 Y4G/qr4dHakofUwT3k4HVnRavQ50wtWlnxOOvDvzw3ytIcDpyK3kVOEmgWxpqZLen3eFaWJznjS
 B1fKWtTsjnh6+Id/4J8ssBJD+mQZqlvX8ttyuSypRBbd8LdhVYk9BKmkXFDhtegE+Q98YScRXXn
 GfNDx+8n4BgPlcGzq799KFvahcaOLOzlKuv8fVyr00TBtzTTX2DgTq8reSmjmY2/1mp6n7BfY9F
 iwVe1YXXvySPcOb1wSHCDxE=
X-Received: by 2002:ac8:5cc8:0:b0:535:22e8:2fd3 with SMTP id
 d75a77b69052e-55e282568a1mr199551851cf.10.1796660013195; 
 Mon, 07 Dec 2026 08:13:33 -0800 (PST)
Received: from ziepe.ca ([130.41.10.206]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-921e057e490sm95177576d6.20.2026.12.07.08.13.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 08:13:32 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
 (envelope-from <jgg@ziepe.ca>) id 1xabLH-00000000Lt8-3iuL;
 Mon, 07 Dec 2026 12:13:31 -0400
Date: Mon, 7 Dec 2026 12:13:31 -0400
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
Message-ID: <20261207161331.GO1074888@ziepe.ca>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <CGME20261202095833eucas1p2ce446fc9ff49bb38124133a1604e4e2d@eucas1p2.samsung.com>
 <20261202095446.2029567-16-aneesh.kumar@kernel.org>
 <c70f20e8-ae51-490f-b85a-03dc73acb930@samsung.com>
 <20261203153644.GA1074888@ziepe.ca> <yq5aa4mhterq.fsf@kernel.org>
 <20261207133015.GL1074888@ziepe.ca> <yq5a7bhlt750.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <yq5a7bhlt750.fsf@kernel.org>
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

On Mon, Dec 07, 2026 at 09:28:19PM +0530, Aneesh Kumar K.V wrote:

> If we replace the buddy fallback with alloc_cc_shared(), the shared
> free path would conceptually become:
> 
> 	cma = find_cma_area_for_page(dev, page);
> 	if (cma) {
> 		if (cc_shared_round_size(size, &size))
> 			return;
> 
> 		if (cc_make_private(page_address(page), size))
> 			return;
> 
> 		cma_release(cma, page, size >> PAGE_SHIFT);
> 	} else {
> 		free_cc_shared(page_address(page));
> 	}
> 
> Here, find_cma_area_for_page() determines whether the memory was
> allocated from a CMA area, allowing us to compute the correct size for
> cc_make_private() before calling cma_release().

It should be cma_release_shared() and it should have the same API and
do the find_cma_area_for_page() internally so you keep the same flow.

Again the overall point was to move the manipulation of the
shared/private into the allocator functions.

Hacking shared/privates into the DMA API is only because we didn't
make proper entry points for CMA.

Jason
