Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2616A606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 05:48:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UrivkK6W
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1095310FE88;
	Thu, 17 Dec 2026 05:48:46 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2EBA510E8F3
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 05:48:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0D57440991;
 Thu, 17 Dec 2026 05:48:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F5921F01564;
 Thu, 17 Dec 2026 05:48:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797486497;
 bh=fqlXIrnR3JuPcGMPYLbQpGhZe1yEAWepcc+SIbSA4C4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=UrivkK6WXiBmRMUf77BAaDOLDFrVuAH+YGnf/VTUezcIkDq2LD2Yo3CI16KCx8dWN
 VP/SVNrAkJWVTcI98eFL8RufeUgRetShxwkS1UIl7rGctzc9L0Da9q+banu72A1Ny4
 JAKzJnqKwOAqEqh0HZ/xixs5nbQ+HeeMwV3lt3NRQcE91jBp3/GEsRpRSijQIguuDc
 LwYjnwUfZEDsqP9Uc8gk89k6Iyxqgs0CA7FAlCAmzI44Yecxbn7IqmKAm764skNcCk
 MAxuhz96SyZlPue2W1A0i2jderEG0Yezx1wUO898tdG1LxUvknmda6TTsALtPPjrqO
 9F4EM+z60CqcQ==
Message-ID: <sashiko-outbox-274563@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 37/37] swiotlb: Make rounded early pool capacity
 allocatable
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
In-Reply-To: <20261216053807.127524-38-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-38-aneesh.kumar@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 05:48:15 +0000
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
- [Medium] swiotlb: unchecked overflow in swiotlb_align_nslabs() causes
  div-by-zero
--

commit f524b62bf8a78a4441e1ba25d1d644f0a7bfe4db
Author: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>

swiotlb: Make rounded early pool capacity allocatable

This commit returns the granule-aligned slab count from
swiotlb_memblock_alloc() and uses it for the remap callback, pool
metadata, area count, and subsequent pool transitions and teardown.

> diff --git a/kernel/dma/swiotlb.c b/kernel/dma/swiotlb.c
> index 9df16ac47c44c..32908a559bcfc 100644
> --- a/kernel/dma/swiotlb.c
> +++ b/kernel/dma/swiotlb.c
> @@ -329,6 +329,15 @@ static inline unsigned long nr_slots(u64 val)
>  	return DIV_ROUND_UP(val, IO_TLB_SIZE);
>  }
> =20
> +static unsigned long swiotlb_align_nslabs(unsigned long nslabs)
> +{
> +	unsigned long bytes =3D nslabs << IO_TLB_SHIFT;
> +
> +	bytes =3D ALIGN(bytes, cc_shared_granule_size());
> +
> +	return bytes >> IO_TLB_SHIFT;
> +}

[Severity: Medium]
Can swiotlb_align_nslabs() overflow and wrap to 0, leading to a
divide-by-zero panic during early boot?

Neither the left shift nor ALIGN() checks for overflow.  On 32-bit
kernels, passing swiotlb=3D2097024 on the command line causes
swiotlb_adjust_nareas() to round default_nslabs up to 0x200000
(1UL << 21), which wraps bytes and the returned slab count to 0.

swiotlb_memblock_alloc() then passes 0 to memblock_alloc() or
memblock_alloc_low(), which returns a non-NULL pointer because
memblock_add_range() succeeds immediately when size is 0.

swiotlb_init_remap() propagates alloc_nslabs =3D 0 into nslabs and gets
nareas =3D 0 from limit_nareas().  swiotlb_init_io_tlb_pool() then
triggers a divide-by-zero in nslabs / mem->nareas.

Checking for overflow (or rejecting aligned_nslabs =3D=3D 0 in
swiotlb_memblock_alloc()) would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216053807.1275=
24-1-aneesh.kumar@kernel.org?part=3D37
