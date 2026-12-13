Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E2AC606A327
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 22:14:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=PxPg2FZr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B986110F2A3;
	Sun, 13 Dec 2026 22:14:05 +0000 (UTC)
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EECF110F2A3
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 22:13:58 +0000 (UTC)
Received: from localhost (localhost.localdomain [127.0.0.1])
 by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 8BDD840E00DC; 
 Sun, 13 Dec 2026 22:13:56 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
 by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
 with ESMTP id ZbE_w4MeUoOR; Sun, 13 Dec 2026 22:13:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
 t=1797200033; bh=N00vlW5nWrv2gINcT4MON8OhIXlbRa0UddfMZhV1z9I=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
 b=PxPg2FZrfyutpcXk0e6+X4+rw9Sy/FWAn99iwgLIhRRTtsUVFpS2YQhH4pIBOzruc
 qQcz5+Q5viB1weppKqlbxUj7j2go2lWW+7//arsLexIR9jSS4dNm/HOhwVGOUsCuYw
 IJQBTIx9gPUBVDLPI98eYQ4xqeangtIdym2R6EfOgrT2LYSk46BEq1mWSwFhgHI2jK
 DB4LO6sLizhSX89ooofYE7FRoICWF8JlWD5F7hm+wIRXouatBNf7oFiopn/pMv+/GB
 nZc2ozdiEpcwktMI1jh7vRCGeoDS+JlGrPsuEGzCCPve9meaRNLrWLlXU94jGDjAmX
 kVozzcA/v+ZoDmjl7G9evj8wLFnnYInxc1aKJRiXo2XZdWvnsn4fC0WpTh60ONA8tz
 23/0wJcGHiBjKdVr3HOkaNQDQ8XdStclPv8tBf7ynFwswkK1ny9dpak/f6CJs6iiQ5
 xXWD5jnWHhE3NLUp2FcqxX4oOqvecJgsvemdIRTPOc1dVCfq0M4/Y6KfHrnH114ETn
 eyQE3pAdZe1zI0/DYHPg+DLaPhkkQHL2jcTqVbQUuC10zltbgdxZn78kAR+qPdhM1g
 D2MvIKPwCNxH9Q54ZgN2dygtZF1peFLXGWFj5/3xnlqRjBFb7bxRvvOU+iP+1wW7Ky
 RM2JZGwlscYpMHBdF9/o3zf4=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::1b])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest
 SHA256) (No client certificate requested)
 by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 345F140E00B8;
 Sun, 13 Dec 2026 22:13:10 +0000 (UTC)
Date: Sun, 13 Dec 2026 14:13:07 -0800
From: Borislav Petkov <bp@alien8.de>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-coco@lists.linux.dev, Andrew Morton <akpm@linux-foundation.org>,
 Catalin Marinas <catalin.marinas@arm.com>,
 Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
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
 Haiyang Zhang <haiyangz@microsoft.com>,
 Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>,
 Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
 dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
 linaro-mm-sig@lists.linaro.org,
 linux-arm-kernel@lists.infradead.org, linux-media@vger.kernel.org,
 linux-mm@kvack.org, kvmarm@lists.linux.dev, patches@lists.linux.dev
Subject: Re: [PATCH v11 07/23] x86/mm: Clear memory after successful
 decryption transitions
Message-ID: <20261213221307.GKax8YczYovPlxZEIw@fat_crate.local>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <20261202095446.2029567-8-aneesh.kumar@kernel.org>
 <20261209064954.GHaxj6ErRX06c_GdtI@fat_crate.local>
 <yq5a1p7qud3z.fsf@kernel.org>
 <20261209160359.GAaxl774VMtTFOAMH-@fat_crate.local>
 <yq5acxr5ra33.fsf@kernel.org>
 <20261213064059.GDax49-y9e7DeVAymZ@fat_crate.local>
 <yq5azeu9e7jt.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <yq5azeu9e7jt.fsf@kernel.org>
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

On Sun, Dec 13, 2026 at 05:06:38PM +0530, Aneesh Kumar K.V wrote:
> The VGA mapping use case on x86 is handled by adding
> set_memory_decrypted_nonzero(). All other callers expect zero-filled
> memory, which can result in the memory being cleared multiple times.

Found one who doesn't: arch/x86/coco/sev/core.c: alloc_shared_pages().

Oh, another one:

kimage_alloc_pages
|-> arch_kexec_post_alloc_pages
    |-> set_memory_decrypted

now here it does:

                if (gfp_mask & __GFP_ZERO)
                        for (i = 0; i < count; i++)
                                clear_highpage(pages + i);

*only* *if* __GFP_ZERO is set.

So unconditional memory clearing is a non-starter.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
