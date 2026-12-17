Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 487F5606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 06:50:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SM5Ukexv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9509D10E1A6;
	Thu, 17 Dec 2026 06:50:43 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F0FCA10E8EC
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 06:50:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D7056402F5;
 Thu, 17 Dec 2026 06:50:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A7941F00936;
 Thu, 17 Dec 2026 06:50:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797490236;
 bh=xHWIDBigPTOlHkNcGh+loDRTfdEpQqgTogyTQ0I1F8Y=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=SM5UkexvV52ABcKDkpZLyH531b53Zgokw/Zx1eUZcTSaUxUctwIDLvrsSmwj7dXzV
 GtwGHj8rB1RqhupX3vgDq7lvlS05SpM34cYI2PPEWDwF6NcoWCOJvPRooqFtfo09tN
 e2kgj5TMfNZQKYSNFFvqc1N6jqiaTROImqL/3x0p6qKXDYpTvbosDCUDGct78DrusR
 EQavonyrmsHI2MkVHcFnbw+YcitmQqus10jhjkzM4BXCCM3SSk/SgjFAsyhGptcslq
 GLpUswy7cYLteEu4on9ynr0+lUz5zGOmblzvgN7qLX/vLXVBTxKgW+UT3Vd7L8leA7
 muy81IfN4N6gQ==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Borislav Petkov <bp@alien8.de>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
 Jason Gunthorpe <jgg@nvidia.com>, linux-coco@lists.linux.dev,
 Andrew Morton <akpm@linux-foundation.org>,
 Christian =?utf-8?Q?K=C3=B6nig?= <christian.koenig@amd.com>,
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
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Haiyang Zhang <haiyangz@microsoft.com>,
 Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>,
 Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
 dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
 linaro-mm-sig@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
 linux-media@vger.kernel.org, linux-mm@kvack.org,
 kvmarm@lists.linux.dev, patches@lists.linux.dev
Subject: Re: [PATCH v12 09/37] x86/mm: Clear memory after successful
 decryption transitions
In-Reply-To: <20261217024238.GDayNMHjH8Um-igPVF@fat_crate.local>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-10-aneesh.kumar@kernel.org>
 <20261216071955.GBayI7m4XXa4-E-SsL@fat_crate.local>
 <yq5aecbhk4hk.fsf@kernel.org>
 <20261217024238.GDayNMHjH8Um-igPVF@fat_crate.local>
Date: Thu, 17 Dec 2026 12:20:20 +0530
Message-ID: <yq5a4iccjt8z.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Borislav Petkov <bp@alien8.de> writes:

> On Wed, Dec 16, 2026 at 02:05:19PM +0530, Aneesh Kumar K.V wrote:
>> I meant the CoCo firmware stack. As you can see from the existing x86
>> callers that need zeroed memory, they do memset() after a
>> private-to-shared conversion because the conversion can modify the
>> contents.
>
> What CoCo firmware stack and what does that have to do with zeroed memory?
>

By =E2=80=9CCoCo firmware stack=E2=80=9D, I meant the entity that assists w=
ith the
private-to-shared conversion. The connection to zeroing is that the
contents seen through the shared mapping need not match what the guest
wrote through the private mapping. I guess for both SEV-SNP and TDX, if
the allocator needs to return zero-filled memory, we need an explicit
memset() after conversion to shared, right? Clearing the private page
before conversion doesn't guarantee that the resulting shared mapping
contains zeros.

BTW, I am reworking the series to leave set_memory_decrypted() unchanged
and split the series into two parts:

1. Add the shared-memory allocator and convert its direct users,
   including ITS and dma-buf. Zeroing follows __GFP_ZERO.

2. Convert DMA and SWIOTLB allocations, including shared CMA handling,
   pool allocation sizes, and sharing-granule alignment.

Optimizing away multiple clears can be handled in a future series.

-aneesh
