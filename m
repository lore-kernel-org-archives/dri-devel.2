Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3BC6606A321
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 05:48:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DTOrTvgv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1FDB710E4D2;
	Thu, 17 Dec 2026 05:48:15 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A5DF110E4D2
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 05:47:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 27F0261FA5;
 Thu, 17 Dec 2026 05:47:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16EA61F0156C;
 Thu, 17 Dec 2026 05:47:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797486476;
 bh=0DsoP6m2I9aqdAYqJXOXlHkHu8r6JmelSLHs2KYf8Nw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=DTOrTvgvDgdCvGIJ7Hx/3j+iEU58oMetjMJHdqSeZMSve1ev4wi0b15Ki5X+K6RGq
 C8jee5r9sXYREeBO4TPOCCcMsKcnw44lcFad2ZTdimr20PhrPrFuo0s3LTGQzs6MwI
 H2YzmiPakxfwhz5LRuX19SqmkU97qO45VnrTj3Ixusewo/nPPkpWLD6P8/84mbsy6p
 x8eRM2lRXXX8HXzC2s/4uyY3aM7VRLSQhrTjqNfLT30K3rvNLsy9uCQEcW2bBPUiwr
 H2Ok6qIDW6xukHlJl7nvqPQx+7d085jF8wjcITFSjb69yeGzUJ3ggrJoraFlIhWIyt
 QQNhN9MWiLe5g==
Message-ID: <sashiko-outbox-274541@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 15/37] virt: tdx-guest: Allocate quote buffer with
 alloc_cc_shared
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
In-Reply-To: <20261216053807.127524-16-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-16-aneesh.kumar@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 05:47:54 +0000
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
- [Low] virt: tdx-guest: power-of-two over-allocation in
  alloc_quote_buf()
--

commit 1f7f2500e937a19e08261db6a1442414f4f8f82a
Author: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>

virt: tdx-guest: Allocate quote buffer with alloc_cc_shared

This commit replaces alloc_pages_exact()/free_pages_exact() and manual
set_memory_decrypted()/set_memory_encrypted() calls for the TDX guest quote
buffer with alloc_cc_shared() and free_cc_shared().

> diff --git a/drivers/virt/coco/tdx-guest/tdx-guest.c b/drivers/virt/coco/=
tdx-guest/tdx-guest.c
> index 11d741da3b35f..a7c1cf71f7a6a 100644
> --- a/drivers/virt/coco/tdx-guest/tdx-guest.c
> +++ b/drivers/virt/coco/tdx-guest/tdx-guest.c

[ ... ]

>  static struct tdx_quote_buf *alloc_quote_buf(void)
>  {
> -	size_t alloc_size =3D PAGE_ALIGN(get_quote_buf_size());
> -	struct tdx_quote_buf *buf;
> -	unsigned int count;
> -
> -	count =3D alloc_size >> PAGE_SHIFT;
> -
> -	buf =3D alloc_pages_exact(alloc_size, GFP_KERNEL | __GFP_ZERO);
> -	if (!buf)
> -		return NULL;
> -
> -	if (set_memory_decrypted((unsigned long)buf, count))
> -		return NULL;
> -
> -	return buf;
> +	return alloc_cc_shared(GFP_KERNEL, get_quote_buf_size());
>  }

[Severity: Low]
Can switching from alloc_pages_exact() to alloc_cc_shared() permanently pin
nearly twice as much shared memory for the quote buffer?

When tdx_get_max_quote_size() reports a power-of-two size such as 128 KiB,
get_quote_buf_size() adds the 24-byte struct tdx_quote_buf header, pushing
the request just past a power-of-two boundary.

Unlike alloc_pages_exact(), alloc_cc_shared() rounds up to a compound order
and retains the unused tail pages until module unload.  That converts and
pins 256 KiB instead of 132 KiB, even though tdx_report_new_locked() only
passes PAGE_ALIGN(quote_buf_size) to tdx_hcall_get_quote().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216053807.1275=
24-1-aneesh.kumar@kernel.org?part=3D15
