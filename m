Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5708606A320
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 13:39:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mgJHAkjN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5619D10EFC0;
	Mon, 30 Nov 2026 13:39:14 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2470F10E539;
 Mon, 30 Nov 2026 13:39:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796045948; x=1827581948;
 h=message-id:date:mime-version:subject:from:to:cc:
 references:in-reply-to:content-transfer-encoding;
 bh=SmkeyiS0ZCOnWNVLdzg3osiV4DC+LljLF7DKryOp7BI=;
 b=mgJHAkjNyFRsoJGt7bcFjsvVrruBMA5aW0Rhxkkor5R+aJP/x+e4rY5V
 +5mwFRhuepoZq2X7RIz4MDrOSnL0v2W5cB01d+93GfuvB+IaZuSuXlxCg
 JTFJNlOYUqqmdR7//DmZa9LpdyU9I/9fiX5PcO37rhLDIDDKezaZ846Vd
 iYGw4fa1bcbccyyOXJFlvDgd7CFKXIdBsu7ds/7MzSw2QQWG+Qlhxj1v+
 wnfAhx+mgYjvAXQErQGxXbLOhKN4gXYV644w9iFYw4BgcNMAYfDnps1W5
 7zllANBKLMeJvVM15VtRi588OiJlILsY+lAwCBEZiBfuztVQKmjh+8pSK w==;
X-CSE-ConnectionGUID: liCrc1/KRjq1bWs171rOnw==
X-CSE-MsgGUID: lhfH2fy2QhWbIcuZ7hmscA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4880633"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4880633"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 05:39:07 -0800
X-CSE-ConnectionGUID: udHY33TfTpCmejWSWlGs6A==
X-CSE-MsgGUID: h8UWNZi+SNyp2kGg5JWfeA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="13539583"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO [10.245.244.105])
 ([10.245.244.105])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 05:39:06 -0800
Message-ID: <8185d874-615c-40bc-8459-6fe3196ba1aa@intel.com>
Date: Mon, 30 Nov 2026 13:39:04 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 1/1] drm/ttm/tests: s/recrusive/recursive/
From: Matthew Auld <matthew.auld@intel.com>
To: =?UTF-8?Q?Micha=C5=82_Grzelak?= <michal.grzelak@linux.intel.com>
Cc: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 Natalie Vock <nat@pixelcluster.dev>,
 Arun Pravin <arunpravin.paneerselvam@amd.com>
References: <20261126164516.102435-1-michal.grzelak@linux.intel.com>
 <20261126164516.102435-2-michal.grzelak@linux.intel.com>
 <d22a6663-4b0a-49a2-aa54-4008c64f4ce0@intel.com>
 <7mgbopbnw2csjzsjaym4oiq7hxrbloyerb6x3apm4tp4pfaql6@xpttswymsija>
 <2b45c2f7-90dd-4e75-816f-0dd7fdb76cf8@intel.com>
Content-Language: en-GB
In-Reply-To: <2b45c2f7-90dd-4e75-816f-0dd7fdb76cf8@intel.com>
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

On 30/11/2026 13:20, Matthew Auld wrote:
> On 30/11/2026 12:53, Michał Grzelak wrote:
>> On Fri, Nov 27, 2026 at 08:14:34AM GMT, Matthew Auld wrote:
>>> On 26/11/2026 16:45, Michał Grzelak wrote:
>>>> Remove typo from KUnit test case.
>>>>
>>>> Signed-off-by: Michał Grzelak <michal.grzelak@linux.intel.com>
>>>
>>> Reviewed-by: Matthew Auld <matthew.auld@intel.com>
>>
>> Thanks Matthew for your review. Could you push this? I don't have commit
>> right for drm-misc-next.
> 
> Yes, will push it.

Done. Thanks.

> 
>>
>> BR,
>> Michał
>>
>>>
>>>> ---
>>>>    drivers/gpu/drm/ttm/tests/ttm_bo_validate_test.c | 4 ++--
>>>>    1 file changed, 2 insertions(+), 2 deletions(-)
>>>>
>>>> diff --git a/drivers/gpu/drm/ttm/tests/ttm_bo_validate_test.c b/ 
>>>> drivers/gpu/drm/ttm/tests/ttm_bo_validate_test.c
>>>> index e22a1335f1664..88902e15cb273 100644
>>>> --- a/drivers/gpu/drm/ttm/tests/ttm_bo_validate_test.c
>>>> +++ b/drivers/gpu/drm/ttm/tests/ttm_bo_validate_test.c
>>>> @@ -1117,7 +1117,7 @@ static void 
>>>> ttm_bo_validate_evict_gutting(struct kunit *test)
>>>>        ttm_mock_manager_fini(priv->ttm_dev, mem_type);
>>>>    }
>>>> -static void ttm_bo_validate_recrusive_evict(struct kunit *test)
>>>> +static void ttm_bo_validate_recursive_evict(struct kunit *test)
>>>>    {
>>>>        u32 mem_type = TTM_PL_TT, mem_type_evict = TTM_PL_MOCK2;
>>>>        struct ttm_operation_ctx ctx_init = { }, ctx_val  = { };
>>>> @@ -1200,7 +1200,7 @@ static struct kunit_case 
>>>> ttm_bo_validate_test_cases[] = {
>>>>        KUNIT_CASE(ttm_bo_validate_deleted_evict),
>>>>        KUNIT_CASE(ttm_bo_validate_busy_domain_evict),
>>>>        KUNIT_CASE(ttm_bo_validate_evict_gutting),
>>>> -    KUNIT_CASE(ttm_bo_validate_recrusive_evict),
>>>> +    KUNIT_CASE(ttm_bo_validate_recursive_evict),
>>>>        {}
>>>>    };
>>>
> 

