Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10BDD606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 17:15:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=g6IaEsKL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6DD4F1138C3;
	Fri, 18 Dec 2026 17:15:37 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D6D6610E787
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 17:15:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797614127; x=1829150127;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=omKhS9k2ioZZdlj2tFY4x3kRHzIm+4qszGfVFc0EY1s=;
 b=g6IaEsKLaNGLzStTn5SY8t1I0/AOI5W2z3juUAWWrl7EUCPKjjM4o4ez
 k55QUgLUnZI1PfKo67p2IKid2aEjKRUjGYJM9TTGx5QMInMS09OaO15vX
 xqTFnDyTJuZj+1IX+ETzi8ns5WLn4clrZKeq4QPJrx3aD6Gc4aWpZQuTE
 Fh+IvVbWrDOf2fLvRlksA/rUHubIraXAScZs4G/OjP89Kv8URea2Wl2yA
 P+PdWMRE/B1AZiSVcUQ4LPyXlOCerREW3e/LswDzQxlUCtVzoJxYGn/Bh
 LKmG0WR9zU24d22kUR1pL3Yw4/v2FscnErD6VcqbdzjaagX5jKRfKC9qC g==;
X-CSE-ConnectionGUID: 5XzFNYo9TtCLTDB3aUQkxw==
X-CSE-MsgGUID: PZ68GE6JS72NQ7nmG9785A==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6660753"
X-IronPort-AV: E=Sophos;i="6.29,113,1794902400"; 
   d="scan'208";a="6660753"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 09:15:25 -0800
X-CSE-ConnectionGUID: Dl/I/fTsRJumyDYfikT8dg==
X-CSE-MsgGUID: BRixkaHtSj6rccLw1NTVMw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,113,1794902400"; d="scan'208";a="19717175"
Received: from soc-5cg4396xfb.clients.intel.com (HELO [10.102.88.217])
 ([10.102.88.217])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 09:15:24 -0800
Message-ID: <38a1b9c4-6671-4525-90cb-e40524448819@linux.intel.com>
Date: Fri, 18 Dec 2026 18:15:21 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/4] accel/ivpu: Add Quality of Service (QoS) support
To: Karol Wachowski <karol.wachowski@linux.intel.com>,
 dri-devel@lists.freedesktop.org
Cc: oded.gabbay@gmail.com, jeff.hugo@oss.qualcomm.com, lizhi.hou@amd.com,
 andrzej.kacprowski@linux.intel.com
References: <20261217122204.3062905-1-dawid.osuchowski@linux.intel.com>
 <20261217122204.3062905-4-dawid.osuchowski@linux.intel.com>
 <7eb01aa6-38f1-4828-993f-3b41edfed8ec@linux.intel.com>
Content-Language: en-US
From: Dawid Osuchowski <dawid.osuchowski@linux.intel.com>
Organization: Intel Technology Poland sp. z o.o. - ul. Slowackiego 173, 80-298
 Gdansk - KRS 101882 - NIP 957-07-52-316
In-Reply-To: <7eb01aa6-38f1-4828-993f-3b41edfed8ec@linux.intel.com>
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
X-Spam-Status: No, score=-11.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-18 9:53 AM, Karol Wachowski wrote:
> On 17-Dec-26 13:22, Dawid Osuchowski wrote:
>> +
>> +static inline u8 ivpu_job_to_jsm_qos(u8 qos)
>> +{
>> +    return qos;
>> +}
>> +
>> +static inline u8 ivpu_jsm_to_job_qos(u8 qos)
>> +{
>> +    return qos;
>> +}
>> +
> 
> Both helpers just return their argument unchanged. I'd suggest
> dropping them unless there's a reason to keep the conversion explicit.

Thanks for the review Karol. My motivation was to keep parity with how 
priority is set, but I agree with you and will drop these. In case there 
are any changes in the future about how the jsm to job conversion 
happens for QoS we can just add that.

I'll send a v2 in the new year :)

All the best,
Dawid

> 
> Karol
> 
>>   static void ivpu_cmdq_destroy(struct ivpu_file_priv *file_priv, 
>> struct ivpu_cmdq *cmdq)
>>   {
>>       lockdep_assert_held(&file_priv->lock);
>> @@ -349,7 +369,7 @@ static struct ivpu_cmdq 
>> *ivpu_cmdq_acquire_legacy(struct ivpu_file_priv *file_pr
>>               break;
>>       if (!cmdq) {
>> -        cmdq = ivpu_cmdq_create(file_priv, priority, 0);
>> +        cmdq = ivpu_cmdq_create(file_priv, priority, 
>> VPU_JOB_QOS_DEFAULT, 0);
>>           if (!cmdq)
>>               return NULL;
>>           cmdq->is_legacy = true;
>> @@ -967,6 +987,27 @@ static int ivpu_submit(struct drm_file *file, 
>> struct ivpu_file_priv *file_priv,
>>       return ret;
>>   }
>>

