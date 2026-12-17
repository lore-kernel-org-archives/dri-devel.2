Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9A93606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 15:46:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D68P1CIj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3D0811131D2;
	Thu, 17 Dec 2026 15:46:08 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E92C31131D2
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 15:46:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CE46C4581B;
 Thu, 17 Dec 2026 15:46:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D4861F000D9;
 Thu, 17 Dec 2026 15:45:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797522361;
 bh=heunJ5Xv6UVzC5guhstnr4glj8rpCgDTKmDU/ZrW6hY=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=D68P1CIjikHHoRqMD55VBriixpjr9W+eMXKaWt1IoSIxBienPYrtWOHGjKN8EaWxd
 Q8v0Nr4o9TnQS/Siie8gDX+D+o4a0JPf3pPp8JiyvmjYDhpI2nEU9fGjlE1k6wOAko
 9tVG3ukhN2LPK8knPdUoCzPgflhXTNFQd6ZWy2xDOjuBufUGCTYUN8/tI25ZXohIvU
 D1FLZqfjBYRuOa9bAJtn+I5vkpAqXHTMJt7/SHBuEXSzjYYnzloBQXUp4wBs0oWNk3
 3+Ch5ubSEtNqplLpbc7QNfLnPvVuATv8TO0E4sVUKowz9p7LSunuajhkitwxwnomsH
 zUOBe+W4X/ZAA==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>,
	linux-coco@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Catalin Marinas <catalin.marinas@arm.com>,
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
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>,
 Dexuan Cui <decui@microsoft.com>, Andy Lutomirski <luto@kernel.org>,
 Peter Zijlstra <peterz@infradead.org>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
 dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
 linaro-mm-sig@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
 linux-media@vger.kernel.org, linux-mm@kvack.org,
 kvmarm@lists.linux.dev, patches@lists.linux.dev
Subject: Re: [PATCH v12 00/37] coco: guest: Add a shared-granule allocator
 for host-shared memory
In-Reply-To: <00e6c54c-3529-426d-9b1e-e122a8a6de20@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <00e6c54c-3529-426d-9b1e-e122a8a6de20@kernel.org>
Date: Thu, 17 Dec 2026 21:15:45 +0530
Message-ID: <yq5av74rj4gm.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

"David Hildenbrand (Arm)" <david@kernel.org> writes:

> On 12/16/26 06:37, Aneesh Kumar K.V (Arm) wrote:
>> 

 [ ... 300 lines skipped ... ] 

>>  mm/Makefile                                   |   1 +
>>  mm/cc_shared.c                                | 245 ++++++++++++++++++
>
> Looking at the diff ... this feels misplaced in core-mm.
>
> As discussed off-list, it's just a coco-specific wrapper around the basic page
> allocator interface.
>
> Is there maybe some place in drivers/virt/coco ? Or if that's for some reason
> not doable, something new in virt/coco ?
>
> Long story short: I don't think core-mm should be involved in this :)
>

How about moving the allocator code to drivers/virt/coco/page_alloc.c?

-aneesh
