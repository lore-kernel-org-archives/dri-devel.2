Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A15E4606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 13:20:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kH/Orhrf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0964E10E2B7;
	Mon, 30 Nov 2026 13:20:45 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6C65D10E2B7;
 Mon, 30 Nov 2026 13:20:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796044838; x=1827580838;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=LGWT6WbW66SXsyOPbPlIuf0Scf15r0VFlXsNVblAaNk=;
 b=kH/Orhrfb0CzaXNBqNCq4K1yUwF/nhUoexNzaiW/xKkcGWmnMdx1Dzn6
 /urWTh2TEjmSNc2haEMzwbvD5NSQ7dA2Mv8Tdulrn6/HXOE/doCvGtxqE
 jwsxArQa0i65MP1254ai4OYX9LsyrWVFQ3jXCiHmu8gqkN2Jm+zOKwggf
 7vgLvbfwHEOyEOxkTpxfagu3Gc8Q9tf6LdZJMez+eulg3rpGBlY4iI564
 pK/zDMvLqNTJ1vxJ5SLTaJ4HnOOlVE2T5VCHURCClobBcwwqT8U0XMgFu
 HvnnwnHxIKM7QNQoWW3LGiyG/bLVxjm5iG+x+NALEHZhYOoYZyenO1gID A==;
X-CSE-ConnectionGUID: s+9wUw94QoaX/VdSK4AgmA==
X-CSE-MsgGUID: HhoWRxwcSESa1nAcZRvzJA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4781115"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4781115"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 05:20:37 -0800
X-CSE-ConnectionGUID: twTmJ/IQT/i8fB5VtrgheQ==
X-CSE-MsgGUID: Y5E1pR7NTUC07zHxz47C7Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="12714271"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO [10.245.244.105])
 ([10.245.244.105])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 05:20:37 -0800
Message-ID: <2b45c2f7-90dd-4e75-816f-0dd7fdb76cf8@intel.com>
Date: Mon, 30 Nov 2026 13:20:34 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 1/1] drm/ttm/tests: s/recrusive/recursive/
To: =?UTF-8?Q?Micha=C5=82_Grzelak?= <michal.grzelak@linux.intel.com>
Cc: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 Natalie Vock <nat@pixelcluster.dev>,
 Arun Pravin <arunpravin.paneerselvam@amd.com>
References: <20261126164516.102435-1-michal.grzelak@linux.intel.com>
 <20261126164516.102435-2-michal.grzelak@linux.intel.com>
 <d22a6663-4b0a-49a2-aa54-4008c64f4ce0@intel.com>
 <7mgbopbnw2csjzsjaym4oiq7hxrbloyerb6x3apm4tp4pfaql6@xpttswymsija>
Content-Language: en-GB
From: Matthew Auld <matthew.auld@intel.com>
In-Reply-To: <7mgbopbnw2csjzsjaym4oiq7hxrbloyerb6x3apm4tp4pfaql6@xpttswymsija>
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 30/11/2026 12:53, Michał Grzelak wrote:
> On Fri, Nov 27, 2026 at 08:14:34AM GMT, Matthew Auld wrote:
>> On 26/11/2026 16:45, Michał Grzelak wrote:
>>> Remove typo from KUnit test case.
>>>
>>> Signed-off-by: Michał Grzelak <michal.grzelak@linux.intel.com>
>>
>> Reviewed-by: Matthew Auld <matthew.auld@intel.com>
> 
> Thanks Matthew for your review. Could you push this? I don't have commit
> right for drm-misc-next.

Yes, will push it.

> 
> BR,
> Michał
> 
>>
>>> ---
>>>    drivers/gpu/drm/ttm/tests/ttm_bo_validate_test.c | 4 ++--
>>>    1 file changed, 2 insertions(+), 2 deletions(-)
>>>
>>> diff --git a/drivers/gpu/drm/ttm/tests/ttm_bo_validate_test.c b/drivers/gpu/drm/ttm/tests/ttm_bo_validate_test.c
>>> index e22a1335f1664..88902e15cb273 100644
>>> --- a/drivers/gpu/drm/ttm/tests/ttm_bo_validate_test.c
>>> +++ b/drivers/gpu/drm/ttm/tests/ttm_bo_validate_test.c
>>> @@ -1117,7 +1117,7 @@ static void ttm_bo_validate_evict_gutting(struct kunit *test)
>>>    	ttm_mock_manager_fini(priv->ttm_dev, mem_type);
>>>    }
>>> -static void ttm_bo_validate_recrusive_evict(struct kunit *test)
>>> +static void ttm_bo_validate_recursive_evict(struct kunit *test)
>>>    {
>>>    	u32 mem_type = TTM_PL_TT, mem_type_evict = TTM_PL_MOCK2;
>>>    	struct ttm_operation_ctx ctx_init = { }, ctx_val  = { };
>>> @@ -1200,7 +1200,7 @@ static struct kunit_case ttm_bo_validate_test_cases[] = {
>>>    	KUNIT_CASE(ttm_bo_validate_deleted_evict),
>>>    	KUNIT_CASE(ttm_bo_validate_busy_domain_evict),
>>>    	KUNIT_CASE(ttm_bo_validate_evict_gutting),
>>> -	KUNIT_CASE(ttm_bo_validate_recrusive_evict),
>>> +	KUNIT_CASE(ttm_bo_validate_recursive_evict),
>>>    	{}
>>>    };
>>

