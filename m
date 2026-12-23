Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C391606A697
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 10:38:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GjyCBlSr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7237010EEFD;
	Wed, 23 Dec 2026 10:38:41 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7EB6E10F171
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 10:38:35 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 398804140F;
 Wed, 23 Dec 2026 10:38:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 417C01F000D9;
 Wed, 23 Dec 2026 10:38:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798022315;
 bh=ZhC3LTt61vIdt1YLO/Q1h/hdJzJ6U5fpZ+qtMAhqzfA=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=GjyCBlSrN4vBjVFU5bkn9TyS9rTjPjpG2b6uILU+qLTw5e4X9x/w0BoCK4NoZs9nZ
 RkIASv2+JTtar68yvA76bCqSNRjnugCwloQLyY1zJKYZc/DefzRoY4zA08KRwwhhss
 57a7+UA2Py7ptOVHczyD4KoR4ZFvkUJyn3pqa+3AgefQBeFELGCYghW2ifeenoCUYA
 fnyYtfNh1YW4YYLY+iZEGUdhwKKttBmudSY/hNw44Wh1pMLWEOJjfhukCLFgYDw8FU
 mysRKf3Z6CWD4N38Jqcd1m7gMmO8zvgpQf++rgKjnqb80zhON7Z6GYgJHlFgGJcXM/
 UofAklboqY27Q==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: sashiko-reviews@lists.linux.dev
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
 dri-devel@lists.freedesktop.org, linux-mm@kvack.org,
 kvmarm@lists.linux.dev, Oliver Upton <oupton@kernel.org>,
 media-ci@linuxtv.org
Subject: Re: [PATCH v12 37/37] swiotlb: Make rounded early pool capacity
 allocatable
In-Reply-To: <sashiko-outbox-274563@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-38-aneesh.kumar@kernel.org>
 <sashiko-outbox-274563@kernel.org>
Date: Wed, 23 Dec 2026 16:08:21 +0530
Message-ID: <yq5aqzf8jn8i.fsf@kernel.org>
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sashiko-bot@kernel.org writes:

 [ ... 15 lines skipped ... ] 

>
>> diff --git a/kernel/dma/swiotlb.c b/kernel/dma/swiotlb.c
>> index 9df16ac47c44c..32908a559bcfc 100644
>> --- a/kernel/dma/swiotlb.c
>> +++ b/kernel/dma/swiotlb.c
>> @@ -329,6 +329,15 @@ static inline unsigned long nr_slots(u64 val)
>>  	return DIV_ROUND_UP(val, IO_TLB_SIZE);
>>  }
>>  
>> +static unsigned long swiotlb_align_nslabs(unsigned long nslabs)
>> +{
>> +	unsigned long bytes = nslabs << IO_TLB_SHIFT;
>> +
>> +	bytes = ALIGN(bytes, cc_shared_granule_size());
>> +
>> +	return bytes >> IO_TLB_SHIFT;
>> +}
>
> [Severity: Medium]
> Can swiotlb_align_nslabs() overflow and wrap to 0, leading to a
> divide-by-zero panic during early boot?
>
> Neither the left shift nor ALIGN() checks for overflow.  On 32-bit
> kernels, passing swiotlb=2097024 on the command line causes
> swiotlb_adjust_nareas() to round default_nslabs up to 0x200000
> (1UL << 21), which wraps bytes and the returned slab count to 0.
>
> swiotlb_memblock_alloc() then passes 0 to memblock_alloc() or
> memblock_alloc_low(), which returns a non-NULL pointer because
> memblock_add_range() succeeds immediately when size is 0.
>
> swiotlb_init_remap() propagates alloc_nslabs = 0 into nslabs and gets
> nareas = 0 from limit_nareas().  swiotlb_init_io_tlb_pool() then
> triggers a divide-by-zero in nslabs / mem->nareas.
>
> Checking for overflow (or rejecting aligned_nslabs == 0 in
> swiotlb_memblock_alloc()) would prevent this.
>

Updated as

modified    kernel/dma/swiotlb.c
@@ -37,6 +37,7 @@
 #include <linux/memblock.h>
 #include <linux/mm.h>
 #include <linux/mutex.h>
+#include <linux/overflow.h>
 #include <linux/pfn.h>
 #include <linux/rculist.h>
 #include <linux/scatterlist.h>
@@ -332,9 +333,13 @@ static inline unsigned long nr_slots(u64 val)
 
 static unsigned long swiotlb_align_nslabs(unsigned long nslabs)
 {
-	unsigned long bytes = nslabs << IO_TLB_SHIFT;
-
-	bytes = ALIGN(bytes, cc_shared_granule_size());
+	size_t bytes;
+
+	if (check_shl_overflow(nslabs, IO_TLB_SHIFT, &bytes))
+		return 0;
+
+	if (cc_shared_round_size(bytes, &bytes))
+		return 0;
 
 	return bytes >> IO_TLB_SHIFT;
 }
@@ -450,6 +455,9 @@ static void __init *swiotlb_memblock_alloc(unsigned long nslabs,
 	size_t bytes = aligned_nslabs << IO_TLB_SHIFT;
 	void *tlb;
 
+	if (!aligned_nslabs)
+		return NULL;
+
 	/*
 	 * By default allocate the bounce buffer memory from low memory, but
 	 * allow to pick a location everywhere for hypervisors with guest


