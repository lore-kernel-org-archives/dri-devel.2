Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 545E7606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 05:48:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KnbenrRD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8041610FEBB;
	Thu, 17 Dec 2026 05:48:40 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BE99210FD72
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 05:48:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A339440360;
 Thu, 17 Dec 2026 05:48:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D5651F01565;
 Thu, 17 Dec 2026 05:48:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797486493;
 bh=kXSmm7y1FRV9kxWIamVNM15qjEkDYYqLx/ctresl+1M=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=KnbenrRDWuuC4dy2FclrJTBT/5+q/tfQIACFXKCBgcVlQ2KmPCoCxmOY7CncDa4uD
 kB7pUqu2hnBQ8PS+kevSxDsSDLFe6qa4uVW1kMxxlOFY5NC/Fa7KcNYGtKQWQ6Lj2E
 trro5l/sgAmk4egMe1qqKBN1lQEuFzDP4K8fAsyNduLix7jIKd+uLQDo36Aa0EiyNA
 3DQi98Y6N5EcDixfJ8dktetqjfTyvYig0J1ggHQ3V2me3mzqGJc9cMIwTfHpr3TtUU
 jaTzwEfOjIlmLV6kpIlw+jgGNQUDL+9oaJ6yY8QMvA5EP54O2oyR0jjT/xmdWgjFyK
 hytCBC9tWoe8g==
Message-ID: <sashiko-outbox-274559@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 33/37] swiotlb: Avoid redundant clearing of shared
 pools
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
In-Reply-To: <20261216053807.127524-34-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-34-aneesh.kumar@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 05:48:10 +0000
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
- [Medium] swiotlb: swiotlb_memblock_alloc() still eagerly zeroes early
  shared pools
--

commit 7b61c31e61e595a33d9e0a1d696237e7f0f61e71
Author: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>

swiotlb: Avoid redundant clearing of shared pools

This commit passes the pool's shared state to swiotlb_init_io_tlb_pool()
so that shared pools skip the redundant memset() during initialization.

> diff --git a/kernel/dma/swiotlb.c b/kernel/dma/swiotlb.c
> index 87902ae26a40e..18ed9652aeb12 100644
> --- a/kernel/dma/swiotlb.c
> +++ b/kernel/dma/swiotlb.c
[ ... ]
> @@ -526,7 +529,8 @@ void __init swiotlb_init_remap(bool addressing_limit,=
 unsigned int flags,
>  		return;
>  	}
> =20
> -	swiotlb_init_io_tlb_pool(mem, __pa(tlb), tlb, nslabs, false, nareas);
> +	swiotlb_init_io_tlb_pool(mem, __pa(tlb), tlb, nslabs, false, nareas,
> +				 cc_platform_has(CC_ATTR_MEM_ENCRYPT));

[Severity: Medium]
Does swiotlb_memblock_alloc() still eagerly zero early shared pools before
this call?

Earlier in swiotlb_init_remap(), swiotlb_memblock_alloc() allocates the
bounce buffer with memblock_alloc() or memblock_alloc_low().  Both call
memblock_alloc_try_nid(), which unconditionally zeroes the entire buffer.

When swiotlb_update_mem_attributes() later calls cc_make_shared(), the
full buffer (up to 1 GiB on confidential computing guests) is zeroed a
second time during boot.

Using memblock_alloc_raw() or memblock_alloc_try_nid_raw() in
swiotlb_memblock_alloc() would defer clearing of early shared pools until
cc_make_shared(), while private pools remain cleared by
swiotlb_init_io_tlb_pool().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216053807.1275=
24-1-aneesh.kumar@kernel.org?part=3D33
