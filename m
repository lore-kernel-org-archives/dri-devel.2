Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96126606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 17:42:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=qMTKXePs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 03BE0113297;
	Thu, 17 Dec 2026 17:42:20 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010067.outbound.protection.outlook.com [52.101.201.67])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2A6F1113297
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 17:42:14 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Eace/irhBPnL/Vj1YM6+fGqDb+nwOcPhjKX4WGzHhC64tPKzAFBlza3ytceuht9WOsCs/TffRXue+wtiU9+lwOgTImtrJe4afrLOU/TVuDlyFlsz5CZO5JQdIaOe86xr2jIpiDWKYs+ih8s0YvqLxLi7FWGhSMxO5y7XsD8O5fintbqIsCN5TIwtygH0b6L8HR7VPQshv7SmyoA+Vw730jgWBBsYjDtaiXwDNMV+BijtOA2EgrsZPQJVNPKhxAPAPT8R/rhhzBxPDwOK6D8cP3bduZ/Ee+lxlegCuJvawz0wduMYKGMrzNTYITEznaTgaOMLR++Nkuq48nZ6h6mBFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=j2HlC5Uj1o0PGKmKRR/YIBR8AooRXIaCObF3K+AG5jA=;
 b=hMSpdRitTYhv44+UaLUSAGJa9XJ4/4/u6U16WObbtO3V3xkYqR/HrDz4dQPRN3ze2UWmxf87Tquk48KvHWVfRE5LTciyCa2hzsOoB2VqRPbHA98h3IIsVimRx1BWkEnEq6XoDI5mAhGWzibUUvrvNOJRwpw132bx1pH5JCnjbHDOoYXLphIBXdeT8jimdgRdMv6V8wkCslAFolJ31S3I7n8NJWFuaX589WfmLrIcWz/KXWb5xJSo4wnpGOIggwXynYwPuwdMZeKm7zQniDQHyEuJOyDvlJBvy/x0YGY39WvdUMlBawQtijC8YH5kvy9PfctqObFEffQd4q6dQCwTjA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=j2HlC5Uj1o0PGKmKRR/YIBR8AooRXIaCObF3K+AG5jA=;
 b=qMTKXePsrXZ3dcXPLE6PmlxckFbSH6+thbSVE4Yu6rrCX63sCmEEHli4147t5oSYWQDkx2aQQf5yyUQLRh78uqhfEgATdm2Ws4TUMH6yf810CjfhFCZFockDeavaLBer9cbrqBU46jrxetU+SqV90OKcSgjyX7bM5tJXQoOhKrE=
Received: from CYXPR02CA0068.namprd02.prod.outlook.com (2603:10b6:930:cd::28)
 by MW4PR12MB6849.namprd12.prod.outlook.com (2603:10b6:303:20d::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 17:42:05 +0000
Received: from MWH0EPF000DD30F.namprd05.prod.outlook.com
 (2603:10b6:930:cd:cafe::18) by CYXPR02CA0068.outlook.office365.com
 (2603:10b6:930:cd::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 17:42:05 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 MWH0EPF000DD30F.mail.protection.outlook.com (10.167.249.7) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 17:42:05 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 11:42:04 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Thu, 17 Dec
 2026 09:42:03 -0800
Received: from [172.19.68.128] (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 17 Dec 2026 11:42:03 -0600
Message-ID: <7e02a1be-6561-425a-8c73-6fe55b44f2ac@amd.com>
Date: Thu, 17 Dec 2026 09:42:03 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH V2] accel/amdxdna: Flush buffer caches after faulting user
 mappings for a job
To: Lizhi Hou <lizhi.hou@amd.com>, <ogabbay@kernel.org>,
 <quic_jhugo@quicinc.com>, <dri-devel@lists.freedesktop.org>,
 <mario.limonciello@amd.com>, <karol.wachowski@linux.intel.com>
CC: <linux-kernel@vger.kernel.org>, <sonal.santan@amd.com>,
 <stable+noautosel@kernel.org>
References: <20261217044220.1666721-1-lizhi.hou@amd.com>
Content-Language: en-US
From: Max Zhen <max.zhen@amd.com>
In-Reply-To: <20261217044220.1666721-1-lizhi.hou@amd.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000DD30F:EE_|MW4PR12MB6849:EE_
X-MS-Office365-Filtering-Correlation-Id: 938f08be-bb43-40e5-de4e-08df5c6510bb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|376014|82310400026|1800799024|22082099003|18002099003|261026140227099003|10067099003|261022075727099003|261102123227099003|261026121527099003|261022105027099003|261021123027099003|261028144727099003|261021121427099003|261009223027099003|56012099006|6133799003|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info: iI3+uf802MEjfxERMNsG6F8Yt/IAEuOi+YU/WkX5yxkIw91u/WCSssWLglwtDnvMli+ZdRzqKf6nzny2qyr4B17TiJOrPmrdTuyrJ9b9dttu8b06UYEF75JnmkAp539MGBk6+WIuvFXi7vlzdfZQI21kO5j7wYxu0LwA/2aROGuJwYLZseOJX6D1FjBBiQ1CLpKgnTRURbkNV9qlMImEgnjffizXn4q6/umiX7JVMRfj8wz92pK9e9lRjy3UQiGe37EsNBNTOLj9u2Lp3RhpLQ58RMQVoQa8PgwJ8wpiABF1HVVzUvP2RewaRz1t74Ix+zNWz6I3BqEFG385YbxMadZ26PJyBPf6yiYFgKSlNvMswYCFlYV5QlV8Z8XvParBtia5OSayfcIvOUyaKIc2exJ2GirMXsawdsYEslE9dAf16SLsUVZ9clz2yt0rcqL6H3TboSrgvYLwNJ6v20TtheKHIoxvgeWC3SNGs2olC4cKBkeCaVr2SrOhSiJ2BqMVdIDgdlVT85ZV4V6Sf+xe9SnhDPUgENotmnlC74m4IUzW86BRi788qkIQfRcYMm80c9JqbJipwunYnGVEb2vKDQXTnLTpWikmivTSlHC8VNfY26ntFLUEYSRs35d0YCf7A0BlpWr56+vXPGM+irQ6Ga0mEh4mVBj+xCnqWRZhFWvSOM4dh0ILJMURHPVnN8ekTrWaepXfFCJykDK/D4UwPQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(376014)(82310400026)(1800799024)(22082099003)(18002099003)(261026140227099003)(10067099003)(261022075727099003)(261102123227099003)(261026121527099003)(261022105027099003)(261021123027099003)(261028144727099003)(261021121427099003)(261009223027099003)(56012099006)(6133799003)(5023799004)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: HBYWVIqz7RdKZrgAAon7HBGUlA8vzK8d8Wh8mFlX29y2rRV/TZuCuw7c3RLHudJofsgQNNoHLKcCLcKs36uwthdcPq1e/p3akmOPX4d9/0/rLspM5bJ4R6WVNbUCH/1DeYOVJQUttMBZ0l2EslSQ/kEdvEx7JbcvMQSjnRKpFYoR/HihFp20Ik4s9/8s1Gms+tbWsep+NRSijkTU11JaC0OHR7Vb9yIg/3jUdtMZ7gB0tIgbf6+KCuH2H3oqLdPYTThsddimb7+epYGOctXgOB8yVNNp2DaHT42CbiMMb2ZnN7/Xepy/xhqn9x1fZ/8ULVkIull6WUWRqME88qOZiD1HRxlaeqsTmukZ7cjsnzOzBudWBdlJ13W996YtkYJSQTYyoR1hUcNEWaTghvHa9RhWY9sLguCEv31TKeixnLOPY4cXdextE3wt7lFIovCy
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 17:42:05.0752 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 938f08be-bb43-40e5-de4e-08df5c6510bb
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MWH0EPF000DD30F.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB6849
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/16/2026 Wed 20:42, Lizhi Hou wrote:
> The AIE2 device requires the driver to flush buffer caches before
> accessing buffers.
> 
> Flush the pages of a user mapping after faulting them in.
> 
> Fixes: ac49797c1815 ("accel/amdxdna: Add GEM buffer object management")
> Cc: <stable+noautosel@kernel.org> # unlikely to happen in most cases
> Signed-off-by: Lizhi Hou <lizhi.hou@amd.com>
Reviewed-by: Max Zhen <max.zhen@amd.com>
> ---
> V2
>    Fixed sashiko comments
>    Removed faultable flag
> 
>   drivers/accel/amdxdna/amdxdna_gem.c     | 184 ++++++++++++++++++++----
>   drivers/accel/amdxdna/amdxdna_gem.h     |  12 +-
>   drivers/accel/amdxdna/amdxdna_pci_drv.h |   5 +
>   drivers/accel/amdxdna/npu1_regs.c       |   1 +
>   drivers/accel/amdxdna/npu4_regs.c       |   1 +
>   drivers/accel/amdxdna/npu5_regs.c       |   1 +
>   drivers/accel/amdxdna/npu6_regs.c       |   1 +
>   7 files changed, 172 insertions(+), 33 deletions(-)
> 
> diff --git a/drivers/accel/amdxdna/amdxdna_gem.c b/drivers/accel/amdxdna/amdxdna_gem.c
> index 3de8e1b55aea4..80f8a179b4a49 100644
> --- a/drivers/accel/amdxdna/amdxdna_gem.c
> +++ b/drivers/accel/amdxdna/amdxdna_gem.c
> @@ -14,7 +14,10 @@
>   #include <linux/dma-direct.h>
>   #include <linux/dma-resv.h>
>   #include <linux/iosys-map.h>
> +#include <linux/mm.h>
>   #include <linux/pagemap.h>
> +#include <linux/sched/mm.h>
> +#include <linux/sched/signal.h>
>   #include <linux/swap.h>
>   #include <linux/vmalloc.h>
>   
> @@ -165,9 +168,19 @@ void amdxdna_gem_heap_free(struct amdxdna_client *client, struct amdxdna_gem_obj
>   	mutex_unlock(&client->mm_lock);
>   }
>   
> -void amdxdna_gem_destroy_obj(struct amdxdna_gem_obj *abo)
> +/*
> + * Undo amdxdna_gem_create_obj(), for the callers which do not own the memory
> + * of the BO and cannot call amdxdna_gem_destroy_obj().
> + */
> +static void amdxdna_gem_fini_obj(struct amdxdna_gem_obj *abo)
>   {
> +	mutex_destroy(&abo->fault_lock);
>   	mutex_destroy(&abo->lock);
> +}
> +
> +void amdxdna_gem_destroy_obj(struct amdxdna_gem_obj *abo)
> +{
> +	amdxdna_gem_fini_obj(abo);
>   	kfree(abo);
>   }
>   
> @@ -244,6 +257,22 @@ static bool amdxdna_hmm_invalidate(struct mmu_interval_notifier *mni,
>   
>   	down_write(&xdna->gpusvm.notifier_lock);
>   	mmu_interval_set_seq(mni, cur_seq);
> +	/*
> +	 * Every invalidation marks the BO, including one which only changed the
> +	 * permissions of a mapping. A mapping which mmap() populated upfront is
> +	 * a VM_PFNMAP one, which hmm_range_fault() rejects, so
> +	 * amdxdna_gem_umap_populate() never clears the mark again and every
> +	 * later submission against the BO fails. That is intended: the PTEs the
> +	 * device reaches through the PASID changed under it, so the mapping can
> +	 * no longer be trusted, and failing the submission beats letting the
> +	 * device run into an IOMMU fault.
> +	 *
> +	 * MMU_NOTIFY_SOFT_DIRTY is the one event which leaves such a mapping
> +	 * alone: clear_refs_test_walk() skips a VM_PFNMAP VMA, while the
> +	 * notifier range it runs under spans the whole address space. A BO
> +	 * marked by it is failed for no gain.
> +	 */
> +	WRITE_ONCE(abo->mem.map_invalid, true);
>   	/*
>   	 * Flag the mapping as gone before the wait below, so that a submission
>   	 * racing with the unmap does not try to fault it in again.
> @@ -293,15 +322,74 @@ static bool amdxdna_umap_stale(struct drm_gpusvm *gpusvm,
>   			       struct amdxdna_umap *mapp)
>   {
>   	/*
> -	 * The pages of a BO whose mappings mmap() populated upfront are never
> -	 * faulted in. Neither are the ones of a mapping which is gone: device
> +	 * The pages of a mapping which is gone are never faulted in: device
>   	 * accesses through it are rejected by the IOMMU, so there is nothing
>   	 * to fault in for it.
>   	 */
> -	return mapp->abo->mem.map_invalid && !mapp->pages.flags.unmapped &&
> +	return !mapp->pages.flags.unmapped &&
>   		drm_gpusvm_pages_read_retry(gpusvm, &mapp->pages, &mapp->notifier);
>   }
>   
> +#define AMDXDNA_FLUSH_NPAGES	512
> +
> +/*
> + * amdxdna_umap_flush() - Flush the CPU caches over the pages of a mapping
> + *
> + * What this covers is the content the fault itself produced, which the kernel
> + * wrote on behalf of the application: a zero page, the copy of a COW break, a
> + * page read back from the page cache. The application cannot flush those, they
> + * do not exist until the fault. What it writes into the buffer afterwards is
> + * its own to flush, and it needs nothing from the driver to do so: the memory
> + * is its own and CLFLUSH is available to it. A BO is therefore not flushed
> + * again on every submission, only when a fault made new pages present.
> + *
> + * Return: 0 on success, negative error code on failure.
> + */
> +static int amdxdna_umap_flush(struct amdxdna_umap *mapp)
> +{
> +	struct mm_struct *mm = mapp->notifier.mm;
> +	unsigned long addr = mapp->start;
> +	struct page **pages;
> +	int ret = 0;
> +
> +	pages = kvmalloc_objs(*pages, AMDXDNA_FLUSH_NPAGES);
> +	if (!pages)
> +		return -ENOMEM;
> +
> +	if (!mmget_not_zero(mm)) {
> +		ret = -EFAULT;
> +		goto free_pages;
> +	}
> +
> +	while (addr < mapp->end) {
> +		unsigned long npages = min((mapp->end - addr) >> PAGE_SHIFT,
> +					   (unsigned long)AMDXDNA_FLUSH_NPAGES);
> +		int locked = 1;
> +		long got;
> +
> +		mmap_read_lock(mm);
> +		got = get_user_pages_remote(mm, addr, npages, 0, pages, &locked);
> +		if (locked)
> +			mmap_read_unlock(mm);
> +		if (got <= 0) {
> +			ret = got ? got : -EFAULT;
> +			break;
> +		}
> +
> +		drm_clflush_pages(pages, got);
> +		release_pages(pages, got);
> +
> +		addr += (unsigned long)got << PAGE_SHIFT;
> +		cond_resched();
> +	}
> +
> +	mmput(mm);
> +free_pages:
> +	kvfree(pages);
> +
> +	return ret;
> +}
> +
>   static void amdxdna_hmm_unregister(struct amdxdna_gem_obj *abo,
>   				   struct vm_area_struct *vma)
>   {
> @@ -362,8 +450,8 @@ static void amdxdna_hmm_unreg_work(struct work_struct *work)
>   	amdxdna_hmm_unreg_umaps(abo, false);
>   }
>   
> -/**
> - * amdxdna_gem_umap_populate() - Fault in the invalidated user mappings of a BO
> +/*
> + * amdxdna_umap_fault_locked() - Fault in the invalidated user mappings of a BO
>    * @abo: The BO.
>    * @deadline: Jiffies after which to give up.
>    *
> @@ -373,17 +461,19 @@ static void amdxdna_hmm_unreg_work(struct work_struct *work)
>    * must check amdxdna_gem_umap_stale() under the notifier lock before using
>    * the mappings and retry if it fails.
>    *
> - * Two hardware contexts may fault the same mapping at the same time. That is
> - * left unserialized: with &drm_gpusvm_ctx.no_dma_map the only state recorded
> - * for a mapping is its notifier sequence, and the loser of such a race can
> - * only store an older sequence, which makes amdxdna_gem_umap_stale() report
> - * stale and the caller fault again.
> + * Two hardware contexts may fault the same mapping at the same time, so this
> + * runs with &amdxdna_gem_obj.fault_lock held, taken across both the fault and
> + * the flush of a mapping. The fault publishes the notifier sequence of a
> + * mapping before its pages are flushed, so a second context would otherwise
> + * find the mapping no longer stale and submit against pages which have not
> + * reached memory yet. The lock also keeps it from repeating work the first
> + * context is already doing.
>    *
>    * Return: 0 on success, -ETIME if @deadline passed, negative error code on
>    * other failures.
>    */
> -int amdxdna_gem_umap_populate(struct amdxdna_gem_obj *abo,
> -			      unsigned long deadline)
> +static int amdxdna_umap_fault_locked(struct amdxdna_gem_obj *abo,
> +				     unsigned long deadline)
>   {
>   	struct amdxdna_dev *xdna = to_xdna_dev(to_gobj(abo)->dev);
>   	struct drm_gpusvm *gpusvm = &xdna->gpusvm;
> @@ -396,12 +486,16 @@ int amdxdna_gem_umap_populate(struct amdxdna_gem_obj *abo,
>   
>   		found = false;
>   		drm_gpusvm_notifier_lock(gpusvm);
> -		list_for_each_entry(mapp, &abo->mem.umap_list, node) {
> -			if (amdxdna_umap_stale(gpusvm, mapp) &&
> -			    kref_get_unless_zero(&mapp->refcnt)) {
> -				found = true;
> -				break;
> +		if (READ_ONCE(abo->mem.map_invalid)) {
> +			list_for_each_entry(mapp, &abo->mem.umap_list, node) {
> +				if (amdxdna_umap_stale(gpusvm, mapp) &&
> +				    kref_get_unless_zero(&mapp->refcnt)) {
> +					found = true;
> +					break;
> +				}
>   			}
> +			if (!found)
> +				WRITE_ONCE(abo->mem.map_invalid, false);
>   		}
>   		drm_gpusvm_notifier_unlock(gpusvm);
>   		if (!found)
> @@ -422,6 +516,16 @@ int amdxdna_gem_umap_populate(struct amdxdna_gem_obj *abo,
>   			drm_gpusvm_notifier_unlock(gpusvm);
>   			if (unmapped)
>   				ret = 0;
> +		} else if (!ret && xdna->dev_info->need_flush) {
> +			ret = amdxdna_umap_flush(mapp);
> +			if (ret) {
> +				drm_gpusvm_notifier_lock(gpusvm);
> +				mapp->pages.notifier_seq = LONG_MAX;
> +				drm_gpusvm_notifier_unlock(gpusvm);
> +
> +				if (!fatal_signal_pending(current))
> +					ret = 0;
> +			}
>   		}
>   		amdxdna_umap_put(mapp);
>   		if (ret)
> @@ -429,6 +533,24 @@ int amdxdna_gem_umap_populate(struct amdxdna_gem_obj *abo,
>   	}
>   }
>   
> +int amdxdna_gem_umap_populate(struct amdxdna_gem_obj *abo,
> +			      unsigned long deadline)
> +{
> +	int ret;
> +
> +	if (!READ_ONCE(abo->mem.map_invalid))
> +		return 0;
> +
> +	ret = mutex_lock_interruptible(&abo->fault_lock);
> +	if (ret)
> +		return ret;
> +
> +	ret = amdxdna_umap_fault_locked(abo, deadline);
> +	mutex_unlock(&abo->fault_lock);
> +
> +	return ret;
> +}
> +
>   /**
>    * amdxdna_gem_umap_stale() - Check whether a BO needs its user mappings faulted
>    * @abo: The BO.
> @@ -436,21 +558,28 @@ int amdxdna_gem_umap_populate(struct amdxdna_gem_obj *abo,
>    * Must be called with the notifier lock held, which must be kept held until
>    * the fences of the jobs using @abo are published in its reservation object.
>    *
> + * What is reported is &amdxdna_mem.map_invalid, not the notifier sequences of
> + * the individual mappings. A fault publishes the sequence of a mapping before
> + * the flush of its pages runs, so a submission which found @abo valid before
> + * an invalidation, and therefore never entered amdxdna_gem_umap_populate() for
> + * the fault another context is running, would find the mapping no longer stale
> + * and arm its job against pages which have not reached memory yet. map_invalid
> + * covers the fault and the flush both, see amdxdna_gem_umap_populate().
> + *
>    * Return: True if amdxdna_gem_umap_populate() must be called for @abo.
>    */
>   bool amdxdna_gem_umap_stale(struct amdxdna_gem_obj *abo)
>   {
>   	struct amdxdna_dev *xdna = to_xdna_dev(to_gobj(abo)->dev);
> -	struct amdxdna_umap *mapp;
>   
>   	lockdep_assert_held(&xdna->gpusvm.notifier_lock);
>   
> -	list_for_each_entry(mapp, &abo->mem.umap_list, node) {
> -		if (amdxdna_umap_stale(&xdna->gpusvm, mapp))
> -			return true;
> -	}
> -
> -	return false;
> +	/*
> +	 * Everything which makes a mapping stale sets map_invalid under the
> +	 * notifier lock: the notifier bumping the sequence of a mapping, and
> +	 * amdxdna_mark_map_invalid() for a mapping which was never faulted.
> +	 */
> +	return READ_ONCE(abo->mem.map_invalid);
>   }
>   
>   int amdxdna_hmm_register(struct amdxdna_gem_obj *abo, struct vm_area_struct *vma,
> @@ -536,6 +665,7 @@ amdxdna_gem_create_obj(struct drm_device *dev, size_t size)
>   	abo->pinned = false;
>   	abo->assigned_hwctx = AMDXDNA_INVALID_CTX_HANDLE;
>   	mutex_init(&abo->lock);
> +	mutex_init(&abo->fault_lock);
>   
>   	abo->mem.dma_addr = AMDXDNA_INVALID_ADDR;
>   	abo->mem.uva = AMDXDNA_INVALID_ADDR;
> @@ -574,7 +704,7 @@ void amdxdna_mark_map_invalid(struct amdxdna_gem_obj *abo)
>   	struct amdxdna_dev *xdna = to_xdna_dev(to_gobj(abo)->dev);
>   
>   	down_write(&xdna->gpusvm.notifier_lock);
> -	abo->mem.map_invalid = true;
> +	WRITE_ONCE(abo->mem.map_invalid, true);
>   	up_write(&xdna->gpusvm.notifier_lock);
>   }
>   
> @@ -824,7 +954,7 @@ static void amdxdna_gem_obj_free(struct drm_gem_object *gobj)
>   
>   	amdxdna_dma_unmap_bo(xdna, abo);
>   	amdxdna_gem_vunmap(abo);
> -	mutex_destroy(&abo->lock);
> +	amdxdna_gem_fini_obj(abo);
>   
>   	if (is_import_bo(abo))
>   		amdxdna_imported_obj_free(abo);
> diff --git a/drivers/accel/amdxdna/amdxdna_gem.h b/drivers/accel/amdxdna/amdxdna_gem.h
> index b55c5f11cbb18..3e8364bf08101 100644
> --- a/drivers/accel/amdxdna/amdxdna_gem.h
> +++ b/drivers/accel/amdxdna/amdxdna_gem.h
> @@ -27,12 +27,6 @@ struct amdxdna_mem {
>   	u64				dma_addr;
>   	size_t				size;
>   	struct list_head		umap_list;
> -	/*
> -	 * True, if the pages of the user mappings have to be faulted in before
> -	 * the device accesses them. A mapping which mmap() populated upfront,
> -	 * which is a VM_PFNMAP one, must not be faulted in: hmm_range_fault()
> -	 * rejects such a VMA.
> -	 */
>   	bool				map_invalid;
>   	/*
>   	 * Cache the first mmap uva as PASID addr, which can be accessed by driver
> @@ -47,6 +41,12 @@ struct amdxdna_gem_obj {
>   	u8				type;
>   	bool				pinned;
>   	struct mutex			lock; /* Protects: pinned, mem.kva, open_ref */
> +	/*
> +	 * Serializes amdxdna_gem_umap_populate(), so that the pages of a
> +	 * mapping are flushed before anything can observe the fault which
> +	 * made them present.
> +	 */
> +	struct mutex			fault_lock;
>   	struct amdxdna_mem		mem;
>   	int				open_ref;
>   	struct work_struct		hmm_unreg_work;
> diff --git a/drivers/accel/amdxdna/amdxdna_pci_drv.h b/drivers/accel/amdxdna/amdxdna_pci_drv.h
> index 8a19ac7812fa9..5a7d03c5114f3 100644
> --- a/drivers/accel/amdxdna/amdxdna_pci_drv.h
> +++ b/drivers/accel/amdxdna/amdxdna_pci_drv.h
> @@ -95,6 +95,11 @@ struct amdxdna_dev_info {
>   	int				doorbell_bar;
>   	int				device_type;
>   	int				first_col;
> +	/*
> +	 * True, if the device requires the driver to flush the CPU caches of
> +	 * a buffer before the device accesses it.
> +	 */
> +	bool				need_flush;
>   	u32				dev_mem_buf_shift;
>   	u64				dev_mem_base;
>   	size_t				dev_mem_size;
> diff --git a/drivers/accel/amdxdna/npu1_regs.c b/drivers/accel/amdxdna/npu1_regs.c
> index 0b45375ea1108..ba1f9e808492a 100644
> --- a/drivers/accel/amdxdna/npu1_regs.c
> +++ b/drivers/accel/amdxdna/npu1_regs.c
> @@ -143,6 +143,7 @@ const struct amdxdna_dev_info dev_npu1_info = {
>   	.default_vbnv      = "RyzenAI-npu1",
>   	.dev_heap_max_size = AIE2_DEVM_SIZE,
>   	.device_type       = AMDXDNA_DEV_TYPE_KMQ,
> +	.need_flush        = true,
>   	.dev_priv          = &npu1_dev_priv,
>   	.fw_feature_tbl    = npu1_fw_feature_table,
>   	.ops               = &aie2_ops,
> diff --git a/drivers/accel/amdxdna/npu4_regs.c b/drivers/accel/amdxdna/npu4_regs.c
> index 624c1babdff86..39f048b9d7e37 100644
> --- a/drivers/accel/amdxdna/npu4_regs.c
> +++ b/drivers/accel/amdxdna/npu4_regs.c
> @@ -206,6 +206,7 @@ const struct amdxdna_dev_info dev_npu4_info = {
>   	.default_vbnv      = "RyzenAI-npu4",
>   	.dev_heap_max_size = AIE2_DEVM_MAX_SIZE,
>   	.device_type       = AMDXDNA_DEV_TYPE_KMQ,
> +	.need_flush        = true,
>   	.rev_vbnv_tbl      = npu4_rev_vbnv_tbl,
>   	.dev_priv          = &npu4_dev_priv,
>   	.fw_feature_tbl    = npu4_fw_feature_table,
> diff --git a/drivers/accel/amdxdna/npu5_regs.c b/drivers/accel/amdxdna/npu5_regs.c
> index 306b359d0cd39..67ab2b0a20872 100644
> --- a/drivers/accel/amdxdna/npu5_regs.c
> +++ b/drivers/accel/amdxdna/npu5_regs.c
> @@ -109,6 +109,7 @@ const struct amdxdna_dev_info dev_npu5_info = {
>   	.default_vbnv      = "RyzenAI-npu5",
>   	.dev_heap_max_size = AIE2_DEVM_MAX_SIZE,
>   	.device_type       = AMDXDNA_DEV_TYPE_KMQ,
> +	.need_flush        = true,
>   	.rev_vbnv_tbl      = npu4_rev_vbnv_tbl,
>   	.dev_priv          = &npu5_dev_priv,
>   	.fw_feature_tbl    = npu4_fw_feature_table,
> diff --git a/drivers/accel/amdxdna/npu6_regs.c b/drivers/accel/amdxdna/npu6_regs.c
> index e68637d2a228e..54458767bdb6f 100644
> --- a/drivers/accel/amdxdna/npu6_regs.c
> +++ b/drivers/accel/amdxdna/npu6_regs.c
> @@ -110,6 +110,7 @@ const struct amdxdna_dev_info dev_npu6_info = {
>   	.default_vbnv      = "RyzenAI-npu6",
>   	.dev_heap_max_size = AIE2_DEVM_MAX_SIZE,
>   	.device_type       = AMDXDNA_DEV_TYPE_KMQ,
> +	.need_flush        = true,
>   	.rev_vbnv_tbl      = npu4_rev_vbnv_tbl,
>   	.dev_priv          = &npu6_dev_priv,
>   	.fw_feature_tbl    = npu4_fw_feature_table,

