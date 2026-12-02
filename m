Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B58F606A32A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 12:16:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=goymWB8X
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AEBD910E657;
	Wed,  2 Dec 2026 12:16:37 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011019.outbound.protection.outlook.com [52.101.57.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5FC1810E657
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 12:16:31 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vJr9+jkfV565WTb43UknlemRXwvLAxZ9H7FTbI10w2NFs88LiAEsQ2Mj0LyyPvSj0jjWKHgFIItZD+laKGb67IZT0d2Zx32APqP68ZRpkCJQMstP9s6i5QM7Q2OhJmIqWsY8FVkA7BUoTmt49fubvWnuorgQRtFCcS0jGTSM7EHJhOz3MTmnizFEZu/AWfBHR3Txb/2O8myWnCYiqD/RWb/Rj0uzbVRm4p2V7G45bUUvdg84U2/6gZRCT4ARKQQxglki0nVBYgFi50LM1KwUythw0qk3ze1VQ2pTefmXW1SrjIfLFpDXBXagtHMapRb4KDK6a5UHlzFcrqsle2RBdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HISceGojOQqxM4uZcbrWfPdw6agmRtOkrIJq1Y7+rW0=;
 b=Q4siBly9E6/4E642pfDNETGHtc0o/v0ILbwtABAHfOmWJ1ok2KkpIyZrTQ8B+plT5WLz1w/f8Llk7O5GnkIIHLzxm842Q9qyclHzABP+0RPZ1Un6znYhdcRQ2Pow4LSqBCapawD7xzoJfeatStPTES7xKi3BmwdbHR69QEuJsEifZWihFho2+LpPGmRzpmUbuG7uVmPJM8EkM9H3J5R2DSv8L12m2zhMIWa4do5iJYYLjE7mnO6W0+AuFMxJA5Fm34nLLLJFMTJTWHsN5Doogr2FGqEkp3N68dLGPuWSLfHVy2RopC79G8bXOV9gNntuH2Z2Q64j0nLkIisV8H/rtg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HISceGojOQqxM4uZcbrWfPdw6agmRtOkrIJq1Y7+rW0=;
 b=goymWB8XGb0j+WqW+2zHSFM58vLAItHSlfhnG3XVrWykr5UywrF5BRZEpEj1tvxNPmaAsvaUAQqFbSFqR4x3MEjXEAnFM1BWwuJwydKB/ytal07z24uuK8TY6Ij5bgDUAWAMZH51C3R9CJDylLZZ0U0MPgZtg6okCE511wJjBWI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by CY5PR12MB6204.namprd12.prod.outlook.com (2603:10b6:930:23::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 12:16:23 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%3]) with mapi id 15.21.0662.007; Wed, 2 Dec 2026
 12:16:22 +0000
Message-ID: <5a9a6d8f-291d-406f-9f9a-350f375ea47a@amd.com>
Date: Wed, 2 Dec 2026 13:16:17 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/2] drm/sched: Eliminate NOP dependencies at insertion
 time
To: Boris Brezillon <boris.brezillon@collabora.com>,
 Tvrtko Ursulin <tursulin@ursulin.net>
Cc: Steven Price <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>,
 Akash Goel <akash.goel@arm.com>, Karunika Choo <karunika.choo@arm.com>,
 Lukas Zapolskas <lukas.zapolskas@arm.com>,
 Chris Diamand <chris.diamand@arm.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Sumit Semwal <sumit.semwal@linaro.org>, Philipp Stanner <phasta@kernel.org>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
 Xianzhong Li <xianzhong.li@nxp.com>
References: <20261202-panhtor-dep-skip-v3-0-81c141ee0461@collabora.com>
 <20261202-panhtor-dep-skip-v3-2-81c141ee0461@collabora.com>
 <0efbca00-a2d6-4602-9e97-ee3d1573cb73@ursulin.net>
 <20261202124002.6b38bd91@fedora1.home>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261202124002.6b38bd91@fedora1.home>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0125.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:b9::13) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|CY5PR12MB6204:EE_
X-MS-Office365-Filtering-Correlation-Id: 9c6ce3e8-8efa-4c03-94ce-08df506e142f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|7416014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261021123027099003|261102123227099003|261021121427099003|261022075727099003|261022105027099003|261026121527099003|261026140227099003|261009221227099003|261009223027099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: RPFdM1mDeIQa0JlrC5L0141uBcqS6DIY30BLGNaaIZutQCVshnsog2zRS1ObuQzketqvH9hWIVN/KrDrDWsQeN5RJAqFkEcmCPblGA8/kmmFg00cT4GrM8rW1kjX1vmnrSuJvXLh4PMZUXC15LNz2HxeoVZtw4P/GB5yKHpul6d1PMHwFP3F7HkTnIrbUhcv1eB5jOEnMYfK4Sd0RL4+wz466FprVrix1liqzUiPuQRxgTTMODqnN/zXUAsBMZ24IxwI0X3JYF20sfAAntT/Xk0S3k2IR0prC39ncwG0IPrpJOgnlAzpX1ZMNOVAwXde3R698flpZn/QuK+CymLcSqKXPv8/Zg3qEpgOgjrOulQX/mJy55xXYcEYgygAoKxc2wcXotVQqQYC31ENEyzbS3UtmcveVjfmWhgYi7t8MkgQY7+RV8o2MYCv1b2tzPre5W4zb+HOLOpNGKJk4OzJT9GUmYxiEVCYzCYKPqu3c9ar2ToFPyDMSc9jVfKW0beIMdb0UPHHbm33G/VASazkcU2JBSF5pfxWuPvT3b1C7Tevh9ZKJWsZR2tnBmSenK0SgyELE1iCNuq3UWSWkeXjetvULKZai6f7pKY92+ccchavogpyrljZiEPvcvzz4fvsujbI9IvSbxsLgLmk4qBT2eHGVIb6bl9hHbOkI+tt9QM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261021123027099003)(261102123227099003)(261021121427099003)(261022075727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261009221227099003)(261009223027099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZDlhRGdxQlVPa1FYM1BVSDhiaDlLbFFnUFZ6d2N0cHlqanBGMDZ5WG5ZNGZV?=
 =?utf-8?B?V2JRSmFPMTRXbW5mdmJTcDc5RTBVWkJmWWNRWGxycVk5dUNuVXB0R0F4eGhp?=
 =?utf-8?B?ejZ5NVNjU0V6QVczOGlleWtMbGRMUkV1MDlKWEdQb3BOTkxNQ3BrUGNUbzZq?=
 =?utf-8?B?RW82ZjFGSjdMN3YyKzVZSFBFalo2dUdHTXBwb1JIbTNzT3A5YUZsNDRCNlJD?=
 =?utf-8?B?WHh0RmlVSytFYXF1UldteXhGT1BRNGZKREdKSForTXpwZk83Z3ZsOEJLWERw?=
 =?utf-8?B?Zm5PMW82WDllc1ZZVGxRZk1EZGdrdTY1ZkJKdm52aG5CUWVYNHBiakMyS1py?=
 =?utf-8?B?eGlmUk9xVDZlVkVYK2U3NUVUU0I0cWJGenNzcUQvbXZVOUtyUlRFVWZJN0F1?=
 =?utf-8?B?dEw5SWRvTWVIVUhxNHZMSlp3TXY1eTg5SzVydnowdkN1cExKbkU1NFhnUmlU?=
 =?utf-8?B?dWV5bysrKy9RcVo4aG1LL084ckFyOXlTaXV5Ni8vQWlrd2VRMXBuOEZyS2pi?=
 =?utf-8?B?bGdKR0k3U1BPR3NaemtxWUUwU2ZiOUkrSFM5cVdBQWw0Q2JvWVlybTVVSElh?=
 =?utf-8?B?NG1uR2llSEdQR3QvODl4cjhiaXZLZFF5ZHgxRWFQemJDRnQ3TVNiWDkyejV0?=
 =?utf-8?B?Qk4vV2RHVUxkVmRQaWYxaTBqaURtNFFnWTIwdHFnTlI3VndKQ1lCWlNPN0xN?=
 =?utf-8?B?MTk3U0o2cXBNUURKeklaM1VBSW9jNmlLMlRvOHdVZER6ZWFycHJNZTJqdTRx?=
 =?utf-8?B?S25HdzRkREZMUmc3SWN4M0NvaGFEMXQ1WDJWdENJTDQ3ZUo0VjltelQxa0pX?=
 =?utf-8?B?R0VwZVRSS3oySjQ5a2tkaGpDaGxVWHV1N3pWNVM0RldqYldkRmtxbUY5SC8x?=
 =?utf-8?B?TjdPY2dFcjl0a0tKd3RZeUp5VGg3VHVTNU8vcnBNUTVjOUtWSDVtNkxNWEhD?=
 =?utf-8?B?bGVpUmdPWDM2ZjE1Z2xwMzFlMWhRQUtHbWlHZi94d1QyNjJqRXQ3d2JnOCtk?=
 =?utf-8?B?Ynl5ZFdXQWJ6aERCTmF4VlRyNkVHeFd6Nm1WTmM4S01DczllS1F6cUV1a1RK?=
 =?utf-8?B?dXRLZldRT0Mrd0R3aGVrOXNaKzVJRGIxTFhrNWlXRm8waVZzWFU1bWE1aFRv?=
 =?utf-8?B?dDJtaC95Ui8rWGF3dXZ5cktwbml2QVJOeWdzN0xtdFA1TU9CZDR1TkxDaGpp?=
 =?utf-8?B?UExkamZ5WW9CZjZoMEdyNm9nb2k0YXdJcWoyMkVQVFFCVm9RbkdVbnAwR3JD?=
 =?utf-8?B?cnhKeVNBVm1qbktZc01lMlltamE5K2c2YWFMS1hxd0VEVGhnK1UrYWE1QkFX?=
 =?utf-8?B?V1owb0JCeUxQc3pvSEtxd0F3eEtYMU8vRGhJL0QwcnpIbDZUWnhscHNYY1pO?=
 =?utf-8?B?eVpib05EU0pxb1Fvd3VIaE5zV3hyN0pOU1FSZjUvQ3p1bVNIUHdnS1JBbU15?=
 =?utf-8?B?UzRXaXdiSTZRM1c5VWprSGlxMjRQczVXbXY3OGdqVFZvLzdXbXBsdjFDa0VU?=
 =?utf-8?B?SlBkQTlvRGVZWTd6dVdqZllQR2Qxdnd4Y2NsTUJ2U2d4R0JiS0paQ0JvZHA2?=
 =?utf-8?B?aEhFL0R1T0NUaUQ0cUM2aFFxU3djanV2SmFVZkdkcUdNdDB5UlpLYkwzQU5q?=
 =?utf-8?B?b1h3NHFvS2E1UEhuWjg1T0h2Z3hESFZhRENaNmpucTNBdnFLWUw4aXFhZGlX?=
 =?utf-8?B?WDJyWWhkWGtTMGorTnEwNWJ4TXVRdmlYUEhLM3JEVVQwcktoMXcrOVRuY3Rq?=
 =?utf-8?B?T043MmU5SGF3TkRzd0N5T25qdE01ZXlWM1lvVFBER0ZjWk44blg1YmEweWtV?=
 =?utf-8?B?ZEdzZGJRdHZ4NENRbitoTlYvRlpOb3JTUnZZdkVyZEx1bEZsM3IzYnRod2tM?=
 =?utf-8?B?NmN6c3R4UnMvVXgzR2tmb2p4ODRoalI5SFZrekhtYnl1OTJZM210eC83ZDJP?=
 =?utf-8?B?QjQ5TGZSM0xEMDVtTG9kckl0SnFZcWFpakRrMXpwWFRia0l3SmVieTRTTDBq?=
 =?utf-8?B?ZTZuRTVpRTRzWjY5bHlQNTVTdE5NSUNNNXpCcVhtSnZGaWRnQ1lLeURFT1J5?=
 =?utf-8?B?ZUxEenVDSGdhOE0yN2REZVdIckZ2TnlWdFVlNXhkSDVmOGhPU3dmd09SUCtO?=
 =?utf-8?B?Ty9jWTdXSW4zM21LUmtUZkVCYVRiREo3b29IcHA5eWRnNUNWZDg2QnhwSkFG?=
 =?utf-8?B?UDRtZXB6N2w0VEpraG1CT1VXMGRUZlJ4T3FoMzhDNXROejVjeVRyRlVqTDFk?=
 =?utf-8?B?QjhLOENLNDZqRStzYWw5dDhlRzFxVjhjY2FBbXhJMzNxTXQ2TkpJaDI4cUIw?=
 =?utf-8?Q?nkfhlLcNVOI9fH2XiQ?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9c6ce3e8-8efa-4c03-94ce-08df506e142f
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 12:16:22.7571 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: usPZYlBqB37xyO40SLL6VEMguBRYX42BXr/R1kF1yC3xRn2iDVRWHY1vHRqRmCps
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6204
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

On 12/2/26 12:40, Boris Brezillon wrote:
> On Wed, 2 Dec 2026 09:11:02 +0000
> Tvrtko Ursulin <tursulin@ursulin.net> wrote:
> 
>> On 02/12/2026 09:00, Boris Brezillon wrote:
>>> All dependencies get added through drm_sched_job_add_dependency() or
>>> variants that call drm_sched_job_add_dependency() internally. At this
>>> point, the job is already attached an entity, and we can do the
>>> same-entity check there, so we don't insert the fence in the XArray in
>>> the first place.
>>>
>>> Note that we keep the elimination logic in
>>> drm_sched_entity_add_dependency_cb() too, because dependencies returned
>>> by ::prepare_job() could also potentially be coming from the same
>>> entity.
>>>
>>> Signed-off-by: Boris Brezillon <boris.brezillon@collabora.com>
>>> ---
>>>   drivers/gpu/drm/scheduler/sched_entity.c |  8 +-------
>>>   drivers/gpu/drm/scheduler/sched_main.c   |  5 +++++
>>>   include/drm/gpu_scheduler.h              | 20 ++++++++++++++++++++
>>>   3 files changed, 26 insertions(+), 7 deletions(-)
>>>
>>> diff --git a/drivers/gpu/drm/scheduler/sched_entity.c b/drivers/gpu/drm/scheduler/sched_entity.c
>>> index 03e68b4102d5..39419b3ac552 100644
>>> --- a/drivers/gpu/drm/scheduler/sched_entity.c
>>> +++ b/drivers/gpu/drm/scheduler/sched_entity.c
>>> @@ -473,13 +473,7 @@ static bool drm_sched_entity_add_dependency_cb(struct drm_sched_entity *entity,
>>>   	struct dma_fence *fence = entity->dependency;
>>>   	struct drm_sched_fence *s_fence;
>>>   
>>> -	if (fence->context == entity->fence_context ||
>>> -	    fence->context == entity->fence_context + 1) {
>>> -		/*
>>> -		 * Fence is a scheduled/finished fence from a job
>>> -		 * which belongs to the same entity, we can ignore
>>> -		 * fences from ourself
>>> -		 */
>>> +	if (drm_sched_entity_can_skip_dependency(entity, fence)) {
>>>   		dma_fence_put(entity->dependency);
>>>   		return false;
>>>   	}
>>> diff --git a/drivers/gpu/drm/scheduler/sched_main.c b/drivers/gpu/drm/scheduler/sched_main.c
>>> index 85a49e219837..5f123a5e39ff 100644
>>> --- a/drivers/gpu/drm/scheduler/sched_main.c
>>> +++ b/drivers/gpu/drm/scheduler/sched_main.c
>>> @@ -678,6 +678,11 @@ int drm_sched_job_add_dependency(struct drm_sched_job *job,
>>>   	if (!fence)
>>>   		return 0;
>>>   
>>> +	if (drm_sched_entity_can_skip_dependency(job->entity, fence)) {
>>> +		dma_fence_put(fence);
>>> +		return 0;  
>>
>> I thought we could be braver and unwrap, snipping at the root much more 
>> than just the plain fences. As written it is not super exciting, but I 
>> am also not saying the two have to come together. It can be considered 
>> as a follow up.

IIRC I tried that once and it caused problems.

The background was that you have cases where you need to have a CPU round trip between submissions to the same engine because the run_job() callback needed the information from the previous submission to correctly stitch together the current one.

I then later cleaned that up by introducing the DRM_SCHED_FENCE_DONT_PIPELINE flag, so it should work now but please keep in mind that this might cause regressions.

Regards,
Christian.

> 
> Just sent a new version introducing a
> drm_sched_job_add_dependency_unwrapped() helper so drivers don't have
> to do that manually. Sorry for the fast iteration rate BTW, but I
> oscillate between mesa and kernel a lot these days, and every time I
> leave something unfinished on the kernel side it tends to rot and
> eventually fall through cracks, so I thought this time I'd try to push
> this through as fast as possible, especially since there seems to be no
> controversy on the proposed changes. Please let me know if you want me
> to slow things down a bit.

