Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CF5F606A32E
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 08:53:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GHjJ0m75
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E1BD310E2B1;
	Fri, 18 Dec 2026 08:53:50 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B885010E543
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 08:53:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797584025; x=1829120025;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=GyeACJ15KvGiqE4jTe2sVytIn6sfr1QJGbxSlpHBtDA=;
 b=GHjJ0m75aiUffiWbLY5v/d/moRKW+xSDNqch8Tpe/6Fga/6HczC/btjJ
 iW1t+3m5EnSIG9Kk1Ax1M2tsKZdTL+ca4H34STSVTj3bJs200sJ3CvLdf
 e5l/vzLlYx+H08uFs2HVplNrzQhNNdD+K9dDNL9MJX0iRrPeDRZ6WSxrg
 MfruRf7/sBrsgzAepFXur3Cq3Yjr11QV5EjoY90yvn3dLY+Kt0HcXN+bf
 m/QhjsmUG5u7qLCbMKdDUs5sYWTQU9t20xeIih5rGgz3WjPy57deYvsZ5
 zNz7cUtfOYlWNq8eAF0/YAqK/Vz7McwLtJifGZrHGwyEhOSNGt8Vr/i/Y w==;
X-CSE-ConnectionGUID: 5lW7qkHhSEqwqBlPQ/4EDQ==
X-CSE-MsgGUID: DzeYgeRpTfm7RyiBd0Kziw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6744906"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6744906"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 00:53:45 -0800
X-CSE-ConnectionGUID: QE0Db0TfSMqnnUcR1QNm8Q==
X-CSE-MsgGUID: bR5fP4NWT2evpWiGVug6eA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19907076"
Received: from soc-pf6038af.clients.intel.com (HELO [10.217.180.59])
 ([10.217.180.59])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 00:53:42 -0800
Message-ID: <7eb01aa6-38f1-4828-993f-3b41edfed8ec@linux.intel.com>
Date: Fri, 18 Dec 2026 09:53:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/4] accel/ivpu: Add Quality of Service (QoS) support
To: Dawid Osuchowski <dawid.osuchowski@linux.intel.com>,
 dri-devel@lists.freedesktop.org
Cc: oded.gabbay@gmail.com, jeff.hugo@oss.qualcomm.com, lizhi.hou@amd.com,
 andrzej.kacprowski@linux.intel.com
References: <20261217122204.3062905-1-dawid.osuchowski@linux.intel.com>
 <20261217122204.3062905-4-dawid.osuchowski@linux.intel.com>
Content-Language: en-US
From: Karol Wachowski <karol.wachowski@linux.intel.com>
In-Reply-To: <20261217122204.3062905-4-dawid.osuchowski@linux.intel.com>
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
X-Spam-Status: No, score=-16.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 17-Dec-26 13:22, Dawid Osuchowski wrote:
> Allow to set Quality of Service level per command queue. This
> functionality is supported starting from NPU 60XX.
> 
> The level is passed to the firmware, whose QoS-based DVFS governor uses
> it to choose the NPU frequency scaling policy for the queue's jobs, from
> performance-oriented (HIGH) to power-efficient (ECO, UTILITY).
> 
> Signed-off-by: Dawid Osuchowski <dawid.osuchowski@linux.intel.com>
> ---
>   drivers/accel/ivpu/ivpu_drv.c     |   8 ++
>   drivers/accel/ivpu/ivpu_job.c     | 141 ++++++++++++++++++++++++++++--
>   drivers/accel/ivpu/ivpu_job.h     |   5 ++
>   drivers/accel/ivpu/ivpu_jsm_msg.c |   3 +-
>   drivers/accel/ivpu/ivpu_jsm_msg.h |   2 +-
>   drivers/accel/ivpu/vpu_jsm_api.h  |  34 +++++--
>   include/uapi/drm/ivpu_accel.h     |  38 ++++++++
>   7 files changed, 215 insertions(+), 16 deletions(-)
> 

...

> +static_assert(DRM_IVPU_JOB_QOS_DEFAULT == VPU_JOB_QOS_DEFAULT);
> +static_assert(DRM_IVPU_JOB_QOS_HIGH == VPU_JOB_QOS_HIGH);
> +static_assert(DRM_IVPU_JOB_QOS_MEDIUM == VPU_JOB_QOS_MEDIUM);
> +static_assert(DRM_IVPU_JOB_QOS_LOW == VPU_JOB_QOS_LOW);
> +static_assert(DRM_IVPU_JOB_QOS_ECO == VPU_JOB_QOS_ECO);
> +static_assert(DRM_IVPU_JOB_QOS_UTILITY == VPU_JOB_QOS_UTILITY);
> +
> +static inline u8 ivpu_job_to_jsm_qos(u8 qos)
> +{
> +	return qos;
> +}
> +
> +static inline u8 ivpu_jsm_to_job_qos(u8 qos)
> +{
> +	return qos;
> +}
> +

Both helpers just return their argument unchanged. I'd suggest
dropping them unless there's a reason to keep the conversion explicit.

Karol

>   static void ivpu_cmdq_destroy(struct ivpu_file_priv *file_priv, struct ivpu_cmdq *cmdq)
>   {
>   	lockdep_assert_held(&file_priv->lock);
> @@ -349,7 +369,7 @@ static struct ivpu_cmdq *ivpu_cmdq_acquire_legacy(struct ivpu_file_priv *file_pr
>   			break;
>   
>   	if (!cmdq) {
> -		cmdq = ivpu_cmdq_create(file_priv, priority, 0);
> +		cmdq = ivpu_cmdq_create(file_priv, priority, VPU_JOB_QOS_DEFAULT, 0);
>   		if (!cmdq)
>   			return NULL;
>   		cmdq->is_legacy = true;
> @@ -967,6 +987,27 @@ static int ivpu_submit(struct drm_file *file, struct ivpu_file_priv *file_priv,
>   	return ret;
>   }
>
