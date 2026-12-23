Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45E0E606A333
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 11:05:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=OcOFXme3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9D27B10E562;
	Wed, 23 Dec 2026 11:05:50 +0000 (UTC)
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by gabe.freedesktop.org (Postfix) with ESMTP id 878D110E562
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 11:05:44 +0000 (UTC)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
 by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 3BFAA152B;
 Wed, 23 Dec 2026 03:05:41 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
 by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 76CA63F85F;
 Wed, 23 Dec 2026 03:05:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
 t=1798023943; bh=8kSJaAgdoYEVBOzZ1bhGrczOCz48ZsSNcXDHLbEFqg0=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
 b=OcOFXme3bf4UJK5I9dEsDoZERD2FjfZ7jvsKUHmJY23hzXzeYrfIpM9v4zprwZ8mu
 KCvMwrOf7MOxj4Lx7pHLDscIOO6OcTaBlro5nwTrlMpHiybAdh+5TBPKRGw0yNW8RZ
 L9pwhKKfBLMSMRoeaC4s1ThQ+TUWhIF0uVlsgqfc=
Date: Wed, 23 Dec 2026 11:05:37 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, Andrew Morton <akpm@linux-foundation.org>,
 Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>,
 Marc Zyngier <maz@kernel.org>, Marek Szyprowski <m.szyprowski@samsung.com>,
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
 dri-devel@lists.freedesktop.org, linux-mm@kvack.org,
 kvmarm@lists.linux.dev, Oliver Upton <oupton@kernel.org>,
 media-ci@linuxtv.org
Subject: Re: [PATCH v12 02/37] mm: Add an allocator for CoCo shared memory
Message-ID: <ayurAeiHP6nowCcH@arm.com>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-3-aneesh.kumar@kernel.org>
 <sashiko-outbox-274528@kernel.org> <yq5a5wwkl6z0.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <yq5a5wwkl6z0.fsf@kernel.org>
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 02:16:43PM +0530, Aneesh Kumar K.V wrote:
> sashiko-bot@kernel.org writes:
> 
>  [ ... 41 lines skipped ... ] 
> 
> >> +int cc_make_shared(void *addr, size_t size)
> >> +{
> >> +	int ret = cc_validate_transition(addr, size);
> >> +
> >> +	if (ret)
> >> +		return ret;
> >> +
> >> +	return set_memory_decrypted((unsigned long)addr, size >> PAGE_SHIFT);
> >> +}
> >
> > [Severity: Medium]
> > Does passing a KASAN-tagged addr to set_memory_decrypted() and
> > set_memory_encrypted() fail and leak memory on arm64 CCA Realm guests?
> >
> > Under CONFIG_KASAN_SW_TAGS or CONFIG_KASAN_HW_TAGS, page_address(page)
> > returns a linear-map pointer with a non-0xff top-byte tag.  On arm64,
> > cc_validate_transition() succeeds because virt_addr_valid() and
> > virt_to_page() strip the tag, but __set_memory_enc_dec() checks
> > __is_lm_address(addr) without stripping it and returns -EINVAL.
> > alloc_cc_shared_node() and free_cc_shared() then permanently leak the
> > compound allocation.
> >
> > Under CONFIG_KASAN_HW_TAGS, hardware MTE tags written during alloc_pages()
> > are also not preserved across a destructive private-to-shared transition,
> > risking tag check faults on subsequent accesses.  Passing
> > (unsigned long)kasan_reset_tag(addr) in cc_make_shared() and
> > cc_make_private(), and accounting for MTE tags under CONFIG_KASAN_HW_TAGS,
> > would avoid both issues.
> >
> 
> TF-RMM currently hides MTE from Realm guests, so hardware-tag KASAN is
> not enabled in that configuration. However, I have not found a statement
> in the RMM specification that rules out MTE support for Realm guests.
> 
> For an implementation that supports MTE, would we need to restore
> allocation tags after a private/shared transition?
> 
> @@ -284,6 +285,9 @@ int __set_memory_enc_dec(unsigned long addr, int numpages, bool encrypt)
>  	if (!is_realm_world())
>  		return 0;
>  
> +	/* Callers may supply a KASAN-tagged linear-map address. */
> +	addr = (unsigned long)kasan_reset_tag((void *)addr);
> +
>  	if (!__is_lm_address(addr))
>  		return -EINVAL;

Just use __tag_reset(), we do this in other places where we invoke
__is_lm_address(). Note that this is needed even without MTE if the
guest enabled KASAN_SW_TAGS.

> @@ -314,9 +318,22 @@ int __set_memory_enc_dec(unsigned long addr, int numpages, bool encrypt)
>  	if (ret)
>  		return ret;
>  
> -	return __change_memory_common(addr, PAGE_SIZE * numpages,
> -				      __pgprot(PTE_PRESENT_VALID_KERNEL),
> -				      __pgprot(PTE_PRESENT_INVALID));
> +	ret = __change_memory_common(addr, PAGE_SIZE * numpages,
> +				     __pgprot(PTE_PRESENT_VALID_KERNEL),
> +				     __pgprot(PTE_PRESENT_INVALID));
> +	if (ret)
> +		return ret;
> +
> +	/* The transition may have destroyed the allocation tags. */
> +	if (kasan_hw_tags_enabled()) {
> +		struct page *page = virt_to_page((void *)addr);
> +		int i;
> +
> +		for (i = 0; i < numpages; i++)
> +			kasan_unpoison_range(page_address(page + i), PAGE_SIZE);
> +	}

The RMM spec doesn't explicitly exclude MTE from guests. That's just our
TF-RMM implementation. So, yeah, we need to handle it one way or
another.

The problem with shared pages is that the host can still change tags and
inject unexpected faults into the realm. So for shared pages we need to
change the memory type as well:

	if (encrypt) {
		clear_prot = PROT_NS_SHARED | PTE_ATTRINDX_MASK;
		set_prot = PTE_ATTRINDX(MT_NORMAL_TAGGED);
	} else {
		clear_prot = PTE_ATTRINDX_MASK;
		set_prot = PROT_NS_SHARED | PTE_ATTRINDX(MT_NORMAL);
	}

With this, the unpoison loop you proposed is only needed if
encrypt==true, otherwise the mapping is untagged already. I think
pgprot_decrypted() uses are fine for now but worth checking.

Alternatively, make MTE incompatible with is_realm_world() as a safety
mechanism. If we deem them incompatible, we might as well update the RMM
spec to make it explicit (I think pKVM doesn't expose MTE in guests
either; not sure what the plan is longer term).

I think I prefer the latter - effectively force arm64.nomte if running
in a realm. You still need the __tag_reset() above though.

-- 
Catalin
