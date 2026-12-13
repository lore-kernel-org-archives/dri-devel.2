Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17A95606A31D
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 11:37:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hzpy/CBv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7D11310E0C3;
	Sun, 13 Dec 2026 11:37:01 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 804F310E402
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 11:36:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 38B734246F;
 Sun, 13 Dec 2026 11:36:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B5131F00936;
 Sun, 13 Dec 2026 11:36:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797161815;
 bh=+4JYLvKUakMhAH6DbbRJt1SajQf15whAs+uHho3cpI8=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=Hzpy/CBvo7j31HZrHn926L9/XcaFfT0JHURRV7EFVYuXbNjDUEi7195hB5ouIc25F
 mSc5l7MBZSK2sTAfvPVtgktoEnAVVm0YjTBdckEPoLo7O0auEzeLThcoBO7Ln1PlBQ
 ZQRh2pQ9NLm37McvBs9wNUBAYetFbZ9pzdT5UrJIw6QbVS39bxAk6KqF4XRfJuSO4T
 Z1HFYU5Ng4E3KESihxf1OWq+tMgvM6mpIIrHND94wBmfKyCb1WUfT4fyITnPDMoud0
 493EuTgYIQmNyLLcOJROy4zAEpAojGArBubx7ryvaBnbcq0JpiEHSXmtWYMlVcbHcd
 aaTc3ltlDb+Vg==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Borislav Petkov <bp@alien8.de>
Cc: linux-coco@lists.linux.dev, Andrew Morton <akpm@linux-foundation.org>,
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
Subject: Re: [PATCH v11 07/23] x86/mm: Clear memory after successful
 decryption transitions
In-Reply-To: <20261213064059.GDax49-y9e7DeVAymZ@fat_crate.local>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <20261202095446.2029567-8-aneesh.kumar@kernel.org>
 <20261209064954.GHaxj6ErRX06c_GdtI@fat_crate.local>
 <yq5a1p7qud3z.fsf@kernel.org>
 <20261209160359.GAaxl774VMtTFOAMH-@fat_crate.local>
 <yq5acxr5ra33.fsf@kernel.org>
 <20261213064059.GDax49-y9e7DeVAymZ@fat_crate.local>
Date: Sun, 13 Dec 2026 17:06:38 +0530
Message-ID: <yq5azeu9e7jt.fsf@kernel.org>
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Borislav Petkov <bp@alien8.de> writes:

> On Sun, Dec 13, 2026 at 11:33:28AM +0530, Aneesh Kumar K.V wrote:
>> The followup discussion suggsted always zeroing in the backend as the
>> simpler approach, with a separate API for content-preserving sharing if
>> needed.
>
> What about those who do not have to or do not need to or want to pay the perf
> cost of zeroing memory?
>

The VGA mapping use case on x86 is handled by adding
set_memory_decrypted_nonzero(). All other callers expect zero-filled
memory, which can result in the memory being cleared multiple times.

>
> We don't shove mandatory and unnecessary perf overhead down the throat of
> callers no matter how much you talk procedurals here.
>
> Yes, it should be a very simple explanation why you absolutely must clear
> decrypted memory unconditionally. However, all I have received are some
> handwavy pointers to some threads...
>
> So NAK.
>

The overall goal of this series is to move allocation callers away from
the set_memory_*() interfaces to alloc_cc_shared(), with clearly defined
expectations for alignment, contents and failure handling.

The existing set_memory_decrypted() API interface is unclear about memory
contents after a successful call. On some architectures, private contents
must be scrubbed before sharing to avoid exposing them to the host. On
others, the transition can change the contents, so clearing before the
call does not guarantee zero-filled shared memory afterwards.

Consequently, callers needing zero-filled shared memory have ended up
doing:

    alloc_pages(... | __GFP_ZERO, ...);
    set_memory_decrypted(...);
    memset(..., 0, ...);

The architecture's set_memory_decrypted() may also have to scrub memory
during the transition. That can mean clearing at allocation time, during
the transition, and again afterwards.

Defining the resulting shared memory as zero-filled lets each backend
clear at the appropriate point and lets callers remove redundant clears.

No caller has been identified where the completed series adds an uneeded
extra memset.

Failure handling is similarly inconsistent across existing call sites.
With this series memory is leaked on a failed transition

-aneesh
