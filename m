Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A08D606A323
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 13:44:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Xyg6JpmQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6E3B21121EE;
	Wed,  2 Dec 2026 13:44:47 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 759D11121EE
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 13:44:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796219082; x=1827755082;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=yv0lTXtNhwy9WrVahMcb/6j3A+EEgMK5Py9VQIRpU+M=;
 b=Xyg6JpmQ2na58MLTskF7BUFNyhcszN+iD4dIImLQRDv9dyO02Oihtrby
 wIe2yOVoy5FUUc99lQ7L2cjUWavj20ytnReB6gjRR42Kjm4Blh6IK576S
 TL0iN5j9sfxoUqicSK7lAENOSRr7o9C1Em5uTHg6FcWUsMX4grTWHWjlB
 XaJAIljz1iau73UDvCZHKgFuxW2c7pAnv+AypoDuP6prcicBjVt8Y8Iq1
 8ExFfNIbn6Ndwdqog7n5ieMDFR84D318EFbVeER0pZnTD9Mq3cFSWR5vf
 rx3q8/bauKPCm//bvNY46jAhGzthSAYE3HcuAnusxi0ve+gFHfHL7BtOo g==;
X-CSE-ConnectionGUID: +e7l84GXQcq9hvvaUd61xQ==
X-CSE-MsgGUID: u3RP/foLTvGtIkKMF+DGpg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5078597"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5078597"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 05:44:41 -0800
X-CSE-ConnectionGUID: Tqaqe8awSpSJvSeWnwPO0g==
X-CSE-MsgGUID: t5ck+UHfRyWSgxnfJC+pdg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="15181488"
Received: from soc-5cg43972ff.clients.intel.com (HELO [10.102.88.152])
 ([10.102.88.152])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 05:44:39 -0800
Message-ID: <aded38b8-5d90-405e-9019-768c6ac27e6b@linux.intel.com>
Date: Wed, 2 Dec 2026 14:44:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] accel/ivpu: Shorten bo_list_lock hold time in BO free
To: Dawid Osuchowski <dawid.osuchowski@linux.intel.com>,
 dri-devel@lists.freedesktop.org
Cc: oded.gabbay@gmail.com, jeff.hugo@oss.qualcomm.com,
 karol.wachowski@linux.intel.com, lizhi.hou@amd.com,
 Jozef Wludzik <jozef.wludzik@linux.intel.com>
References: <20261201150150.653061-1-dawid.osuchowski@linux.intel.com>
 <20261201150150.653061-4-dawid.osuchowski@linux.intel.com>
Content-Language: en-US
From: Andrzej Kacprowski <andrzej.kacprowski@linux.intel.com>
In-Reply-To: <20261201150150.653061-4-dawid.osuchowski@linux.intel.com>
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 01-Dec-26 4:01 PM, Dawid Osuchowski wrote:
> From: Jozef Wludzik <jozef.wludzik@linux.intel.com>
> 
> ivpu_gem_bo_free() held bo_list_lock across the whole BO unbind,
> including MMU unmapping, TLB invalidation and DMA unmapping.
> 
> Unbind the BO under its reservation lock first, and take bo_list_lock
> only around list_del() at the end. Context teardown can still find the
> BO on the list until it is unbound, and the reservation lock serializes
> the two unbind paths, so the context outlives any unbind in progress in
> the free path.
> 
> Signed-off-by: Jozef Wludzik <jozef.wludzik@linux.intel.com>
> Signed-off-by: Dawid Osuchowski <dawid.osuchowski@linux.intel.com>
> ---
>   drivers/accel/ivpu/ivpu_gem.c | 5 ++---
>   1 file changed, 2 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/accel/ivpu/ivpu_gem.c b/drivers/accel/ivpu/ivpu_gem.c
> index 276f2a04aeda..d4250d8d576a 100644
> --- a/drivers/accel/ivpu/ivpu_gem.c
> +++ b/drivers/accel/ivpu/ivpu_gem.c
> @@ -311,9 +311,6 @@ static void ivpu_gem_bo_free(struct drm_gem_object *obj)
>   
>   	drm_WARN_ON(&vdev->drm, list_empty(&bo->bo_list_node));
>   
> -	mutex_lock(&vdev->bo_list_lock);
> -	list_del(&bo->bo_list_node);
> -
>   	drm_WARN_ON(&vdev->drm, !drm_gem_is_imported(&bo->base.base) &&
>   		    !dma_resv_test_signaled(obj->resv, DMA_RESV_USAGE_READ));
>   	drm_WARN_ON(&vdev->drm, ivpu_bo_size(bo) == 0);
> @@ -323,6 +320,8 @@ static void ivpu_gem_bo_free(struct drm_gem_object *obj)
>   	ivpu_bo_unbind_locked(bo);
>   	ivpu_bo_unlock(bo);
>   
> +	mutex_lock(&vdev->bo_list_lock);
> +	list_del(&bo->bo_list_node);
>   	mutex_unlock(&vdev->bo_list_lock);
>   
>   	drm_WARN_ON(&vdev->drm, bo->mmu_mapped);

Reviewed-by: Andrzej Kacprowski <andrzej.kacprowski@linux.intel.com>
