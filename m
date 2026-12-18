Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ABC7606A682
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 17:14:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=mjYuMPyy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DD7D8113885;
	Fri, 18 Dec 2026 17:13:56 +0000 (UTC)
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by gabe.freedesktop.org (Postfix) with ESMTP id CD39610E787
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 17:13:50 +0000 (UTC)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
 by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 57B971476;
 Fri, 18 Dec 2026 09:13:47 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
 by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 47F3B3F628;
 Fri, 18 Dec 2026 09:13:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
 t=1797614030; bh=/g4xs1k4H2x6k9/Ad7Kdcl0w5C+N8fgQ9jUK8aPdjoY=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
 b=mjYuMPyy3RmnqDLY1gYJ+J0cUI7BHFmNp50UmfjydsWRIS+wt0yjOfk7Ry6b36w4t
 Bw4BSAYYNCJjtmjybSAZTrwc8WttFN+DXIS63C5pEpo27bs7G5a8j2TB4Nb+azAFLW
 wku00hGln9FaOwiZfVHhPXUrU65ogZoQOkxk5w1Q=
Date: Fri, 18 Dec 2026 17:13:42 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: sashiko-reviews@lists.linux.dev
Cc: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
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
Subject: Re: [PATCH v12 20/37] irqchip/gic-v3-its: Allocate shared tables
 using CoCo shared memory allocator
Message-ID: <ayVpxvxMt-yKoMfZ@arm.com>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-21-aneesh.kumar@kernel.org>
 <sashiko-outbox-274546@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-274546@kernel.org>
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
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 05:47:56AM +0000, sashiko-bot@kernel.org wrote:
> > +static void *its_alloc_node(int node, gfp_t gfp, unsigned int order)
> >  {
> > -	struct page *page;
> > -	int ret = 0;
> > -
> >  	if (node == NUMA_NO_NODE)
> >  		node = numa_mem_id();
> >  
> > -	page = alloc_pages_node(node, gfp | gfp_flags_quirk, order);
> > -
> > -	if (!page)
> > -		return NULL;
> > -
> > -	ret = set_memory_decrypted((unsigned long)page_address(page),
> > -				   1 << order);
> > -	/*
> > -	 * If set_memory_decrypted() fails then we don't know what state the
> > -	 * page is in, so we can't free it. Instead we leak it.
> > -	 * set_memory_decrypted() will already have WARNed.
> > -	 */
> > -	if (ret)
> > -		return NULL;
> > -
> > -	return page;
> > -}
> > -
> > -static struct page *its_alloc_pages(gfp_t gfp, unsigned int order)
> > -{
> > -	return its_alloc_pages_node(NUMA_NO_NODE, gfp, order);
> > +	return alloc_cc_shared_node(node, gfp | gfp_flags_quirk,
> > +				    PAGE_SIZE << order);
> >  }
> 
> [Severity: High]
> Can its_alloc_node() be called from atomic context here?
> 
> alloc_cc_shared_node() unconditionally calls might_sleep(), but
> allocate_vpe_l1_table() invokes its_alloc(GFP_ATOMIC | __GFP_ZERO, ...)
> from the CPUHP_AP_IRQ_GIC_STARTING callback with interrupts disabled:
> 
>   gic_starting_cpu() -> its_cpu_init() -> its_cpu_init_lpis() ->
>     allocate_vpe_l1_table()

Sashiko has a valid point here. In patch 2, adding might_sleep(), was
the intention to make the API sleepable even without memory encryption?
That means allocate_vpe_l1_table() can't use it. If not, you can move
the might_sleep() to cc_make_shared/private(). I don't think we can get
to set_memory_*() on the VPE L1 allocation path.

-- 
Catalin
