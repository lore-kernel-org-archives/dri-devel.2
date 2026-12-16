Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1BDE606A320
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 07:32:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UVdSVaYn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2221811224E;
	Wed, 16 Dec 2026 07:32:46 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 085D010E8BA
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 07:32:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797406360; x=1828942360;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=+EXwX6bYTSmhaJkIsuQKyyXOj9Zt6Z1GzjPkg6GQGQc=;
 b=UVdSVaYnoc+rm05ZnnFco+UpHRCo3huLDzu2MK5xTwmJwA06U1YYHEGg
 zw8F8hAFuTYJshJK4wBLVenlZF8/prSvb5NBe9qhzzXRgmdYaEhbHqHFY
 4/5Cjs4dHW2hu+fETQ9KdcHk2aXqp5Xgr4IjwRuloiUxuOp5VK7/dV4KF
 ajlNEPiGqonKDAUeYqyQLugySbrPipctjVE6gVOMpae9abVuLqQJYBlnl
 HWiA3pPQSXup+g2RBm/wxarYblH9R3P7+1cJHRXirK2ZTP+snN7JwyjeG
 mGOufEgK9IbSDmLSCxnRRUx+XO9AlPo1t2leNHOnNW8+VQgVSbE4tVh+0 A==;
X-CSE-ConnectionGUID: dnmDnW95S7OQQ+w/d3mP+w==
X-CSE-MsgGUID: KQgfipPuRLScTTkMs4TMXA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6406070"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6406070"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 23:32:38 -0800
X-CSE-ConnectionGUID: 9CyrDeRUS1W+oA6GxgjQeQ==
X-CSE-MsgGUID: ZzL38q0KRtKzvqLY1ChvGg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="18994929"
Received: from nopopovi-mobl.ger.corp.intel.com (HELO [10.94.249.100])
 ([10.94.249.100])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 23:32:37 -0800
Message-ID: <f717a793-3f63-498a-915b-33e5c0ad9619@linux.intel.com>
Date: Wed, 16 Dec 2026 08:32:35 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] accel/ivpu: Drop redundant XArray lookup in
 ivpu_job_signal()
To: Liu Zhenlong <dragonliu2018@gmail.com>,
 Andrzej Kacprowski <andrzej.kacprowski@linux.intel.com>,
 Oded Gabbay <ogabbay@kernel.org>
Cc: dri-devel@lists.freedesktop.org
References: <20261216032801.42188-1-dragonliu2018@gmail.com>
Content-Language: en-US
From: Karol Wachowski <karol.wachowski@linux.intel.com>
In-Reply-To: <20261216032801.42188-1-dragonliu2018@gmail.com>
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 16-Dec-26 4:28, Liu Zhenlong wrote:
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
> Signed-off-by: Liu Zhenlong <dragonliu2018@gmail.com>
> ---
>   drivers/accel/ivpu/ivpu_job.c | 4 +---
>   1 file changed, 1 insertion(+), 3 deletions(-)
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

Reviewed-by: Karol Wachowski karol.wachowski@linux.intel.com

BTW, I couldn't find your original submission on lore.kernel.org.
Could you please check whether it was held for moderation or rejected by 
the mailing list?
