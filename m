Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 469BF606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 17:11:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B8vhG7SY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9EDC7112B18;
	Wed, 16 Dec 2026 17:11:07 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EE11F10EE1C
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 17:11:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 40C1962E96;
 Wed, 16 Dec 2026 17:11:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 733F01F01562;
 Wed, 16 Dec 2026 17:10:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797441061;
 bh=KjMUK32sH8FLfSzVcmjH57glqO616usCVzEXVNVsDUc=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=B8vhG7SYgjZtM2kkhVuZ6r7glZWy3NhRkQqLfpNzEZKfPXOhCvUQyWUqu4ZvWgm6q
 4dO5PhW1k1xs6AEGYhy4HESRjCT/xPim6dYsr7IlTfMJSzapBbtFcsy3Zk9IkjtYkL
 yYBCiQAc2PpLLgvn6+SlAzjq2BQCzOUZrs65Zj3k9B7jPApK/MUm0b3OYnkSyX/l3Z
 sfJI+Yonl5OsmBzpmQmFcKOfye7c5bDmuYboaBy+ERaOGjJGE+y4VAuEAyi1Xom/17
 U90MXY2ISu4gDI4Hn0IT5WnQYSEygSiV0qiHw00frci+eLAcNZ+pqKYVpPlnHoRAQx
 pkmtEV+P1XCBg==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Dave Hansen <dave.hansen@intel.com>, Borislav Petkov <bp@alien8.de>,
 Catalin Marinas <catalin.marinas@arm.com>, Jason Gunthorpe <jgg@nvidia.com>
Cc: linux-coco@lists.linux.dev, Andrew Morton <akpm@linux-foundation.org>,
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
In-Reply-To: <c099624c-0337-49fe-8cff-efecb3d03f58@intel.com>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-10-aneesh.kumar@kernel.org>
 <20261216071955.GBayI7m4XXa4-E-SsL@fat_crate.local>
 <yq5aecbhk4hk.fsf@kernel.org>
 <c099624c-0337-49fe-8cff-efecb3d03f58@intel.com>
Date: Wed, 16 Dec 2026 22:40:43 +0530
Message-ID: <yq5a7bh9jgmk.fsf@kernel.org>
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dave Hansen <dave.hansen@intel.com> writes:

> On 12/16/26 00:35, Aneesh Kumar K.V wrote:
>> Catalin/Jason, any opinion on adding arch_cc_make_shared() with this
>> zeroing guarantee and using that for CoCo private-to-shared conversion?
>
> Aneesh, something is wrong here. I think it's because this series is too
> big and trying to do too many things at once. It's at v12 and on its way
> to v120.
>
> This zeroing stuff should be its own series.
>
> When you do that, it would be nice to have a single, coherent list of
> all the implementations you're trying to cover plus their required and
> desired zeroing rules.
>
> I do agree with Boris that the current implementation seems to conflate
> the memory allocation *user* need for memory zeroing with the platform need.
>
> Also, I suspect this is trying to prematurely optimize things that don't
> particularly need optimization. In the TDX world, for instance,
> converting a page is a really heavy-duty operation. It's
> slooooooooooooow. If the page was cleared twice, nobody would notice or
> care.
>
> A _simple_ implementation might be to do the pKVM-required behavior
> (clear before convert) universally. It wouldn't be optimized for things
> like TDX, but TDX also wouldn't even notice.


The API I am adding, alloc_cc_shared(), need to guarantees that the
returned memory is shared and zeroed.

That means we need a memset() after set_memory_decrypted(), because
memory zeroed before conversion may not remain zeroed afterwards. For
pKVM and s390, we also need to clear it before conversion to avoid
exposing private data to the host.

So one implementation could simply be:

    alloc_pages(gfp | __GFP_ZERO, order);
    set_memory_decrypted(...);
    memset(...);

with the usual error handling. Is that what you are suggesting?

Another option would be to add a __weak arch_cc_make_shared() that calls
set_memory_decrypted() and then memset(), as below. We could override it
on s390 and arm64.

int __weak arch_cc_make_shared(unsigned long addr, size_t size)
{
	int ret;

	ret = set_memory_decrypted(addr, size >> PAGE_SHIFT);
	if (ret)
		return ret;

	memset((void *)addr, 0, size);
	return 0;
}


-aneesh
