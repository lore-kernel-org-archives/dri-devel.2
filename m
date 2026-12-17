Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B624606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 05:48:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VUG3nLjJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6C21210FDDF;
	Thu, 17 Dec 2026 05:48:15 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6483510E4D2
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 05:48:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id DBA3F61F8B;
 Thu, 17 Dec 2026 05:48:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A29A1F01576;
 Thu, 17 Dec 2026 05:47:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797486482;
 bh=kSEqEhIckyputpLvERFb6+VABd3YcwjxGUrOKnQVcg0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=VUG3nLjJMSsMwB8BoAAhHdY+QuZMsCIaJaQu0kmlH67I5kygeQc7Lni5iFeYRiIJL
 RU+X9/Aub1XekNBHGKmomCe5fz2ZPrYr33cM1Ckb3ugKKAFQ4LVaiYUGQsCegbTOaw
 Gc5yIWbPyOt/hZYIa9d7y6/r5oJqAwW+viH0KXFVRR2fL0AjjX/WhAkjuvIxOabc6D
 ghosjVKQ5M2DehTgOn6Q/R2nrAJq30OGVAT7AKgvo9NTdiPc52+F0SF2074ugffn1B
 RQWy/ed0dQk7AcgDiwu11gE7nGg3f8FlJXOxkHLHMzHzWgr0NMvCj1UhiKyvul+6KE
 X+gpI9fcI4gvA==
Message-ID: <sashiko-outbox-274547@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 21/37] dma-contiguous: Prepare allocation and free
 interfaces for shared memory
To: =?utf-8?b?QW5lZXNoIEt1bWFyIEsuViAoQXJtKQ==?= <aneesh.kumar@kernel.org>
Cc: "Andrew Morton" <akpm@linux-foundation.org>,
 "Catalin Marinas" <catalin.marinas@arm.com>, 
 =?utf-8?b?Q2hyaXN0aWFuIEvDtm5pZw==?= <christian.koenig@amd.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Joerg Roedel" <joro@8bytes.org>,
 "Marc Zyngier" <maz@kernel.org>, "Marek
 Szyprowski" <m.szyprowski@samsung.com>, "Robin Murphy" <robin.murphy@arm.com>,
 "Steven
 Price" <steven.price@arm.com>, "Sumit Semwal" <sumit.semwal@linaro.org>,
 "Suzuki
 K Poulose" <suzuki.poulose@arm.com>, "Will Deacon" <will@kernel.org>, "T.J.
 Mercier" <tjmercier@google.com>, "Madhavan Srinivasan" <maddy@linux.ibm.com>,
 "Heiko Carstens" <hca@linux.ibm.com>,
 "Christian Borntraeger" <borntraeger@linux.ibm.com>, "Sven
 Schnelle" <svens@linux.ibm.com>, "Dave Hansen" <dave.hansen@linux.intel.com>,
 "Kiryl
 Shutsemau" <kas@kernel.org>, "Rick Edgecombe" <rick.p.edgecombe@intel.com>,
 "Paolo
 Bonzini" <pbonzini@redhat.com>, "Thomas Gleixner" <tglx@kernel.org>, "Ingo
 Molnar" <mingo@redhat.com>, "Borislav Petkov" <bp@alien8.de>, "Haiyang
 Zhang" <haiyangz@microsoft.com>, "Wei Liu" <wei.liu@kernel.org>, "Dexuan
 Cui" <decui@microsoft.com>, "Andy Lutomirski" <luto@kernel.org>, "Peter
 Zijlstra" <peterz@infradead.org>, "Alexander Gordeev" <agordeev@linux.ibm.com>,
 "Gerald
 Schaefer" <gerald.schaefer@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>,
 x86@kernel.org, dri-devel@lists.freedesktop.org, linux-mm@kvack.org,
 kvmarm@lists.linux.dev, "Oliver
 Upton" <oupton@kernel.org>, media-ci@linuxtv.org
In-Reply-To: <20261216053807.127524-22-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-22-aneesh.kumar@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 05:47:59 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dma-contiguous: unused attrs added to
  dma_alloc_from_contiguous()
--

commit 9ca6b7105306b7b8e55865f42fc44c564e0c514d
Author: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>

dma-contiguous: Prepare allocation and free interfaces for shared memory

This commit adds a DMA attributes argument to dma_alloc_from_contiguous(),
dma_alloc_contiguous(), and dma_free_contiguous(), and adds an optional
alloc_size output parameter to dma_alloc_contiguous().

> diff --git a/kernel/dma/contiguous.c b/kernel/dma/contiguous.c
> index 90937dc7c627d..70fb55392e65b 100644
> --- a/kernel/dma/contiguous.c
> +++ b/kernel/dma/contiguous.c
> @@ -366,7 +367,7 @@ int __init dma_contiguous_reserve_area(phys_addr_t si=
ze, phys_addr_t base,
>   * function.
>   */
>  struct page *dma_alloc_from_contiguous(struct device *dev, size_t count,
> -				       unsigned int align, bool no_warn)
> +		unsigned int align, unsigned long attrs, bool no_warn)
>  {
>  	if (align > CONFIG_CMA_ALIGNMENT)
>  		align =3D CONFIG_CMA_ALIGNMENT;

[Severity: Low]
As reported by Jason Gunthorpe on v11 [1], does dma_alloc_from_contiguous()
need the new attrs parameter at all?

Later in this series, atomic pools in kernel/dma/pool.c move to
dma_alloc_contiguous(), leaving no callers that pass a non-zero attrs to
dma_alloc_from_contiguous().  The remaining call sites in
arch/arm/mm/dma-mapping.c and kernel/kexec_file.c just pass 0.

The follow-up patch also only enforces alignment and count for
__DMA_ATTR_ALLOC_CC_SHARED here without converting pages to shared memory,
and dma_release_from_contiguous() does not take attrs or convert them back.
This contradicts the commit message and diverges from dma_alloc_contiguous(=
).

Dropping attrs from dma_alloc_from_contiguous() avoids the unused parameter,
the API inconsistency, and the churn in unrelated callers.

[1] https://lore.kernel.org/r/20261203153644.GA1074888@ziepe.ca

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216053807.1275=
24-1-aneesh.kumar@kernel.org?part=3D21
