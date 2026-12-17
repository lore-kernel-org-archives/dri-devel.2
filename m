Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9238A606A337
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 08:34:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cpcoJ9jt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F342010E0A0;
	Thu, 17 Dec 2026 08:34:03 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3ECDD10E9A4
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 08:33:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797496438; x=1829032438;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=gd7gy71YGDDjqDZFjCj024OJhgEk2ltvxjn4/0T/x1M=;
 b=cpcoJ9jtcluz5SuqiUos2TPcrfJAVa2srYr4gm9SorFTgQ7AiS8IJRNm
 urzphyWJ4DOzeNJDs66PvZueceAa422JNZWMZ+1/stq5nSkHyDn+Ifxhf
 9IvvlCUKIRmrN0tcqsG0Mkf56CO/zLMgt3xtVZEdXwPN8NWMFk9mHySGW
 UFXvUqKWBxz/zD61E8w1c7FBlnADbCn+JBhqH4LTG+El7+dXDjVamcEFG
 CyUpqLVJtoMVGRNkPQKWeYqUKNXiUAKbmyhCcotJabY1+ECbGWNAQrktO
 Rie85hnRbP1f7R2rPf/LZd9zRbjvexo8u/G33yUEPmR6gTZs8X3toEfuE g==;
X-CSE-ConnectionGUID: T8Gj7R8hQ5qmVbnueiP6Vg==
X-CSE-MsgGUID: pSyCrJGLSiCNRbvh3IOU2w==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="1369296"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="1369296"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 00:33:56 -0800
X-CSE-ConnectionGUID: QMQrn4LqSUG6l3BvIuy2FQ==
X-CSE-MsgGUID: qIBGMKnCSAWaNnVREE53Bg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17852497"
Received: from soc-pf6038af.clients.intel.com (HELO [10.217.180.59])
 ([10.217.180.59])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 00:33:55 -0800
Message-ID: <9944d80f-f00f-4164-9c9b-fac167340293@linux.intel.com>
Date: Thu, 17 Dec 2026 09:33:52 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] accel/ivpu: Drop redundant XArray lookup in
 ivpu_job_signal()
To: Liu Zhenlong <dragonliu2018@gmail.com>,
 andrzej.kacprowski@linux.intel.com, ogabbay@kernel.org
Cc: dri-devel@lists.freedesktop.org
References: <20261216082047.55680-1-dragonliu2018@gmail.com>
Content-Language: en-US
From: Karol Wachowski <karol.wachowski@linux.intel.com>
In-Reply-To: <20261216082047.55680-1-dragonliu2018@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 16-Dec-26 9:20, Liu Zhenlong wrote:
> ivpu_job_signal() looks up the completed job with xa_load() and then
> calls ivpu_job_remove_from_submitted_jobs(), which erases the same
> entry with xa_erase(). This walks the XArray twice, and since both
> steps run under submitted_jobs_lock, the first lookup adds neither
> synchronization nor validation.
> 
> xa_erase() returns the entry it removed, or NULL if the index was
> not present, so use the job returned by the helper for the NULL check
> and drop the xa_load(). The helper now also runs for a missing job,
> where the non-NULL check on the returned job keeps the busy_time
> accounting unchanged.
> 
> Compile-tested: gcc 14.2.0 (Ubuntu 25.04), x86_64 defconfig with
>                  CONFIG_DRM_ACCEL_IVPU=m.
> No Intel NPU hardware was available for runtime testing.
> 
> Reviewed-by: Karol Wachowski <karol.wachowski@linux.intel.com>
> Signed-off-by: Liu Zhenlong <dragonliu2018@gmail.com>
> ---
>   drivers/accel/ivpu/ivpu_job.c | 4 +---
>   1 file changed, 1 insertion(+), 3 deletions(-)
> 
> The original submission did not reach the list archive because I was
> not subscribed to dri-devel at the time. It was reviewed in this
> thread:
> https://lore.kernel.org/f717a793-3f63-498a-915b-33e5c0ad9619@linux.intel.com
> Resending now that I am subscribed; the only change is the Reviewed-by
> tag.

Thank you, applied to drm-misc-next.

Karol

> 
> diff --git a/drivers/accel/ivpu/ivpu_job.c b/drivers/accel/ivpu/ivpu_job.c
> index 3d1ba1aa7eea..39df521dcfac 100644
> --- a/drivers/accel/ivpu/ivpu_job.c
> +++ b/drivers/accel/ivpu/ivpu_job.c
> @@ -641,12 +641,10 @@ static struct ivpu_job *ivpu_job_signal(struct ivpu_device *vdev, u32 job_id, u3
>   
>   	lockdep_assert_held(&vdev->submitted_jobs_lock);
>   
> -	job = xa_load(&vdev->submitted_jobs_xa, job_id);
> +	job = ivpu_job_remove_from_submitted_jobs(vdev, job_id);
>   	if (!job)
>   		return NULL;
>   
> -	ivpu_job_remove_from_submitted_jobs(vdev, job_id);
> -
>   	if (job->job_status == VPU_JSM_STATUS_SUCCESS) {
>   		if (job->file_priv->has_mmu_faults)
>   			job->job_status = DRM_IVPU_JOB_STATUS_ABORTED;

