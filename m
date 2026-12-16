Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8854606A326
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 07:52:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i7oNldxV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 37F16112499;
	Wed, 16 Dec 2026 07:52:32 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9705B112499
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 07:52:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797407546; x=1828943546;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=tHj/Nioj//+8M3sw1LITCNuNeevEFuvh0ccK+H5lkag=;
 b=i7oNldxVBoRFqGFaA9WLVVWVzavpHrVeD6wTHjFyFvwouVG8UJpcNYs8
 +BiVScqJgOn0EGrDYgEV8A5mFo22EPJaCiCARqKl9GgP8aExCU9K476F/
 88txMJ1uMWlhShwm89/sSAnMHQhtoHW0V5ge/W24mVunnhD8mmBlcG9Oa
 gsTglv2fiKpZ13FCqqMyi6NTQXukwQnhpHp2OueIcBXNjDqzsVueset9W
 FtX+tBSB4yh0zDQmq2qic70/+WtoVI7NEe/MhUe0/WmN0ShBBQXb6QZMo
 E5daYbhKUPl+b6ozBVpGHr4lLQQqjfwjDtRMkwsO5pU7OKUrIY31DF0yw w==;
X-CSE-ConnectionGUID: LYbdobX1QDid/sOhsJMRFA==
X-CSE-MsgGUID: 9GLxQStlQlOYHpyK42oSYw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6409101"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6409101"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 23:52:09 -0800
X-CSE-ConnectionGUID: E4UmzZNSSdCeUzvgcs8syQ==
X-CSE-MsgGUID: 6mRfBLRISfGGuppVvsoKhg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17330686"
Received: from nopopovi-mobl.ger.corp.intel.com (HELO [10.94.249.100])
 ([10.94.249.100])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 23:52:07 -0800
Message-ID: <4abf046b-cb6c-4fd9-ab2c-0bd8f539dc5d@linux.intel.com>
Date: Wed, 16 Dec 2026 08:52:04 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] accel/ivpu: Unmap partially mapped pages on error
To: Haoxiang Li <haoxiang_li2024@163.com>,
 andrzej.kacprowski@linux.intel.com, ogabbay@kernel.org,
 jeff.hugo@oss.qualcomm.com, simona.vetter@ffwll.ch
Cc: dri-devel@lists.freedesktop.org
References: <20261207041142.4000905-1-haoxiang_li2024@163.com>
 <4556a314-fa7b-43fe-acfd-16c68c523c79@linux.intel.com>
Content-Language: en-US
From: Karol Wachowski <karol.wachowski@linux.intel.com>
In-Reply-To: <4556a314-fa7b-43fe-acfd-16c68c523c79@linux.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 15-Dec-26 16:35, Karol Wachowski wrote:
> On 07-Dec-26 5:11, Haoxiang Li wrote:
>> If ivpu_mmu_context_map_pages() fails partway through a scatterlist
>> entry, ivpu_mmu_context_map_sgt() only unmaps previously completed
>> entries, leaving the partially mapped PTEs. Unmap the already mapped
>> pages within the failed segment before returning the error.
>>
>> Fixes: 263b2ba5fc93 ("accel/ivpu: Add Intel VPU MMU support")
>> Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
>> ---
>>   drivers/accel/ivpu/ivpu_mmu_context.c | 24 ++++++++++++++----------
>>   1 file changed, 14 insertions(+), 10 deletions(-)
>>
>> diff --git a/drivers/accel/ivpu/ivpu_mmu_context.c b/drivers/accel/ 
>> ivpu/ivpu_mmu_context.c
>> index bb3ca81838e3..ae0aacc0ac17 100644
>> --- a/drivers/accel/ivpu/ivpu_mmu_context.c
>> +++ b/drivers/accel/ivpu/ivpu_mmu_context.c
>> @@ -306,10 +306,20 @@ static void ivpu_mmu_context_unmap_page(struct 
>> ivpu_mmu_context *ctx, u64 vpu_ad
>>       ctx->pgtable.pte_ptrs[pgd_idx][pud_idx][pmd_idx][pte_idx] = 
>> IVPU_MMU_ENTRY_INVALID;
>>   }
>> +static void ivpu_mmu_context_unmap_pages(struct ivpu_mmu_context 
>> *ctx, u64 vpu_addr, size_t size)
>> +{
>> +    while (size) {
>> +        ivpu_mmu_context_unmap_page(ctx, vpu_addr);
>> +        vpu_addr += IVPU_MMU_PAGE_SIZE;
>> +        size -= IVPU_MMU_PAGE_SIZE;
>> +    }
>> +}
>> +
>>   static int
>>   ivpu_mmu_context_map_pages(struct ivpu_device *vdev, struct 
>> ivpu_mmu_context *ctx,
>>                  u64 vpu_addr, dma_addr_t dma_addr, size_t size, u64 
>> prot)
>>   {
>> +    u64 start_vpu_addr = vpu_addr;
>>       int map_size;
>>       int ret;
>> @@ -323,8 +333,11 @@ ivpu_mmu_context_map_pages(struct ivpu_device 
>> *vdev, struct ivpu_mmu_context *ct
>>               map_size = IVPU_MMU_PAGE_SIZE;
>>           }
>> -        if (ret)
>> +        if (ret) {
>> +            ivpu_mmu_context_unmap_pages(ctx, start_vpu_addr,
>> +                             vpu_addr - start_vpu_addr);
>>               return ret;
>> +        }
>>           vpu_addr += map_size;
>>           dma_addr += map_size;
>> @@ -419,15 +432,6 @@ ivpu_mmu_context_set_pages_ro(struct ivpu_device 
>> *vdev, struct ivpu_mmu_context
>>       return 0;
>>   }
>> -static void ivpu_mmu_context_unmap_pages(struct ivpu_mmu_context 
>> *ctx, u64 vpu_addr, size_t size)
>> -{
>> -    while (size) {
>> -        ivpu_mmu_context_unmap_page(ctx, vpu_addr);
>> -        vpu_addr += IVPU_MMU_PAGE_SIZE;
>> -        size -= IVPU_MMU_PAGE_SIZE;
>> -    }
>> -}
>> -
>>   int
>>   ivpu_mmu_context_map_sgt(struct ivpu_device *vdev, struct 
>> ivpu_mmu_context *ctx, u64 vpu_addr,
>>                struct sg_table *sgt, size_t bo_size, bool 
>> llc_coherent, bool read_only)
> 
> Reviewed-by: Karol Wachowski <karol.wachowski@linux.intel.com>

Applied to drm-misc-next, thanks.

Karol
