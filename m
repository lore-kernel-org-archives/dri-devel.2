Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03A56606A322
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 12:43:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=eDzfrRnt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 63ED810E698;
	Wed,  2 Dec 2026 12:43:30 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012042.outbound.protection.outlook.com [52.101.43.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 75DFE10E698;
 Wed,  2 Dec 2026 12:43:24 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dIpDg3V60Ncl04voDbFVVPydfG+VInIGwKrCVYlzZZMetRoai9cQfAv2VM0MbRJOMqYO4AB33zYUUKG4jC9ZVfD9swFz4RZe/J52mDJmc21ovXEr+NW9+cMWDb5ZJy0/BeSTEfOUsW/a9pFjTRUiGHQ2qgQqnSgygaVUXeNLVOYXBFB2PdJp1Ez/ILXFvSY7kKORH0mG7Nn8BZOS8JJD/KHP1BVAHnmyhJgEFDr0cqCAjR4m/EN9bT+cNvR9RcgBSW3+DvOsaX2itWHVwSsXKHaaHjUQK7+wUSdYd/ejmkxet8OQaXuHqUaDJjNc9iHeBkuwDVLCgQunmnrlgrt2wQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jow94Hb1yBqew1NKa43LbJEgxJg0WQ3XRijQXUci1LM=;
 b=Pne2Qj6LXZYLKbGDEGVb53GUyTm/hNW4kITtcUujOF1GKsyQcnqK7pxowKBsKadn+O4GnmTrQ9PeS9D7pMWUL2pSze9sNSByaNKL9IS3n5s4mUIOp/A/ZWql4RmneBuB3oM5/M7Ja0DNIUw1f5ciyQ00ZoW9ft4ACo3Tn+gYD4WbwLgATqpRmFJeAv3m1jSC5J2FZ1DAoPJlGFwGwplAkmdE8mxUuX2h+uUT5LWZLFWJiPX1EKNyJn9ok5C7IE9TJU1xvquMPWEJbtKg1I++ab6kNmlhVUJpxfLvfI9fPpUKy6wBfypDgFqCPoC6/SQuZ91XWC0s3NSe2YdDqcYQeg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jow94Hb1yBqew1NKa43LbJEgxJg0WQ3XRijQXUci1LM=;
 b=eDzfrRntQu2eJbB+8W8d/g8Avs07pigPWYYeGAFHL1T8kGVG/BzMoLlhdMJmvh6vZ1R5DdwZ6oDivCVXDdb5lbp6NmnDd4nWvEKjpxV5SERPw5JGZM5xm3WSQSVOsJ7AefCbq+hnT0ZkNf0Fa+t7JbPxzZ+ZUzfFeqU3PU1llKk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by SA1PR12MB999108.namprd12.prod.outlook.com (2603:10b6:806:4a2::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 12:43:21 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%3]) with mapi id 15.21.0662.007; Wed, 2 Dec 2026
 12:43:21 +0000
Message-ID: <92c98226-d4d4-427b-9380-46256305ac5e@amd.com>
Date: Wed, 2 Dec 2026 13:43:15 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] dma-buf: improve robustness of dma_fence_unwrap_for_each
To: Tvrtko Ursulin <tursulin@ursulin.net>, boris.brezillon@collabora.com,
 phasta@mailbox.org, dakr@kernel.org, erhan.bilgili@gmail.com,
 sumit.semwal@linaro.org, alessio.belle@imgtec.com,
 luigi.santivetti@imgtec.com, thierry.reding@kernel.org,
 mperttunen@nvidia.com, kraxel@redhat.com, gurchetansingh@chromium.org
Cc: dri-devel@lists.freedesktop.org, imagination@lists.freedesktop.org,
 linux-tegra@vger.kernel.org, virtualization@lists.linux.dev
References: <20261201165600.9415-1-christian.koenig@amd.com>
 <2c88704a-6b72-466e-8d82-a25c43219aed@ursulin.net>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <2c88704a-6b72-466e-8d82-a25c43219aed@ursulin.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR2P281CA0034.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:14::21) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|SA1PR12MB999108:EE_
X-MS-Office365-Filtering-Correlation-Id: f1ab6b64-74ad-4556-6f90-08df5071d89e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|376014|7416014|366016|18002099003|22082099003|921020|10067099003|56012099006|261028144727099003|261022075727099003|261021135927099003|261021121427099003|261026121527099003|261022105027099003|261026140227099003|261102123227099003|261009223027099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: ikDlLFaEkg9hbcchfqunE2SqitEfgi8JyWABda1+j77v1j2PxKvvHqbg6GbQF4PrQECFi0g6AfjKTZal2DX33MmuriFRh4UfQPgIXbXs0ZmB4UQFakrV9ow4qL2mfGJxBk4psQm/mtF9UyYFYnD521RxoWhNE68z/552svGbiPN1IcLqpn1cGr9SNEIWbi+eToGORXiy59etMRr2YPeHP7GZUA+NOvC/XxUx3nUN3Pql9fjHg+uOULQqKj6WRJiO518xHiMQA/aV/y7UBo1Gh9ttM9Z4z/+ocGtoth+3uaW2cSWrObw3vumsFoQfpEFYwLhbaQ7ZaHFY0y9ZbVqbgLxFJZwybeVJfxMdelCt+1OvVbGrHoVDlpHlxVov8hOk6Z+VaQ9kNlvdBBWqW63QeGfsvXmw0jYctbf1rWy6XcsJTvcVujykLDFJqE192WYYrwGNhOuHYP3tGFvY0x761rUnI+JvHz97WvAH9Mvr+mZMB3i7638RznY5N1T97f+K8UV0OSpwBaoT6UNSKNi96UwjuDl4sl6U/XR2yWKsdc2Dbh7tqWYOzjPmhagR3O5JhQYORh0TevPzv/WeHEiIfE7LLvtHfwiJheTxtOpizXKgFGAEtfJHrzWof7a9QWH4jQPznKr30T0eytQ+Vv/tMdZjJWZ2i13tLwphKO+0bPX83RT525HeqNLC4uZ0laod+uvMjmNCNwXlsn/oxFHfHg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(376014)(7416014)(366016)(18002099003)(22082099003)(921020)(10067099003)(56012099006)(261028144727099003)(261022075727099003)(261021135927099003)(261021121427099003)(261026121527099003)(261022105027099003)(261026140227099003)(261102123227099003)(261009223027099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?R0ppdGJGTDVBeVFNS2hRcTNseE0zc0Zzd2c1K0NMS1U1RkJETG0zSXRjVFVk?=
 =?utf-8?B?SEdLQ0NOU0VHdmVFenBpUWVncCtLYkoxb0lCNmN4aU9Jd0dOOGRudGk1Tjd2?=
 =?utf-8?B?Vk81Tm9Nd2ZLd1lpc0xhU3dZS3FmSHhpeWV4dFlQMG5OQWlxMmZmekFpSmhm?=
 =?utf-8?B?c0tJempJSDR5eHkxVVFXNjl2MGtQWEFrdDRRT1AxMG9MVmRVbE9mTjdodTl1?=
 =?utf-8?B?M0hDU09LellvSnlzUG43SFVMUjBKSk9YUWI4UDZmR2ZEcTc5MldjTmtaQ0x3?=
 =?utf-8?B?SnB1Q2tFdXJZZEI2M0svam43WmY5aFRLUldLTjRJNUVCNlJ4LzJjb3g4THJ3?=
 =?utf-8?B?V3Z5T2VYSU5QVTV4NEJuT2pCTmdkMi92THdqNFcwTVBXTTdTV2U2Q0hWSld6?=
 =?utf-8?B?YW9ZWnl5eEZUUll4TzNGMDVTTTQxeG1rdWtsVEJsQThOMHBPY0RJNEFrTjRK?=
 =?utf-8?B?Z2JwWWZsdWJlRTl6bVVVeFgwU1BRelhQalNlV25XbkhvMGl2UFd4R2huUWtm?=
 =?utf-8?B?czRmNVR0L05VTU1GUTcyWGtwL3psVVRjRmtqelg1aVhQSEIxd3RuR3kveGor?=
 =?utf-8?B?VzdYNjRyL0lzVWJPQWN5NmVJSnpYRm03ZzMyYUFKTjl4SWpqOFZWVHBuK28v?=
 =?utf-8?B?UnJyQmUvV0hZZUVvWU9nNDE5WDJWcXV2RldMbEJlelppTnAwM1RiV25jUHQy?=
 =?utf-8?B?by84WTZJUyt0alAwUUVXWjQ1aE1SY0s0YlBNZSthNWJKNXNWUGc3R2V6dnFa?=
 =?utf-8?B?dURDUDRDOGs4NmpYN3k3M0lGZzBrNGcrL2JTSDNNV0RlbklqUFZVeklMaUNS?=
 =?utf-8?B?dFdHVlNkb1U5K2hScVNCWTBTNUlJNHhiMTJTRWFLQ1pNR0lLSTBJZlR5UU5D?=
 =?utf-8?B?Y2EwZEo2ck9MWUFkMmZsYlVoQ3hpdXB2YkFvY1R3ekxRTzZ1cVpzUnloQWVF?=
 =?utf-8?B?WkVGQzBRSFJ5S1pmSytVcHc1LytpeTFLZElWY0kxWk82V05wYmE4emI2ay83?=
 =?utf-8?B?RVFKZXUrMzRvcFdLQk1Lb1h5cjFWOHA3eUFHc0NrQTRDL2MrVDQ2Y1d1Rm90?=
 =?utf-8?B?S290UEtvTGJqbUVwOTRiODFOdXY2RDRvR0tJZlFHaVZUSkp2dFVGa0VWWmk4?=
 =?utf-8?B?Mk56ODZNWlY3Y28xWGFpSG1aMjRjZnNBZHhEdXpUSzVxM2kzUGZVQU9yQjRv?=
 =?utf-8?B?Y3c2eGNaUHVXUURtdkZKL2hRa1RnY0V4S2d0M3dYUFJJaXVSWWYvMW9TR0lT?=
 =?utf-8?B?NU5XdlhNak44RjhxY0ZLSzNLdmJXV1VBRVltNzd5eExUTEV5M3lrVkZLZHVW?=
 =?utf-8?B?MVNacFVwUmkzcXZJTVo4Si9NdURmTkJPcy9NYmYvOENsRTRUbHNlQ3RwVHdk?=
 =?utf-8?B?bHhiTFpjdSt4VUxtR2VVUTBQdWgySXp1NnJmYXhUOEllNEZ1b1ROOWNuU2tM?=
 =?utf-8?B?VTZvb3dPeXFzL1VkZmNvNmNaaVRKOVc2eVc0bE5QR0lIcWdLOU9tL0NJTkhM?=
 =?utf-8?B?ZWp3bGRqdzEvbVlmSWZkWmhLeTFsZnhVV010YUJOY2d6Zk5CRnBtUnFydGtu?=
 =?utf-8?B?Y29qbm1PRnQxaldCcHcvWFZwWFBSeE5IaVhWVlVnQ1dreUNxdjVjUXppV2I0?=
 =?utf-8?B?RXdJY0E4UlUyWUtINXdLQnZwR1h5cnhQMG1CSGVCM3N0akJPY0ZIaytvcjJO?=
 =?utf-8?B?T3VnWUJyRkJjU1RqWjFDamdhY2Q1bUNXbjdCRXlDMUoyWEpyaXhVM1huWGhv?=
 =?utf-8?B?amJVWkdlTnRNS1Q3aGdiclhrYW9XSkg2VXliY2k2SDNsdmVjVThtZ3lNWEZ0?=
 =?utf-8?B?NTh1SCt5aW1Lb1d3THBGUTNURmZpLzU0UWtYV3YxMUVlMllFdDRKVko5K2lt?=
 =?utf-8?B?WUx6UEh4b2VpZjZPdENyczlibDVKU0EzVE9FR0syWTRqeVduVmd3eGlpMEVu?=
 =?utf-8?B?TW96SDlKd3BvUHZWV2oxZmVCVDkybDZEWTZML281TGRHNlkzWllsQUl1Q2gr?=
 =?utf-8?B?bU5nSUU5eGNISUR6RzcrTUJneXpxWm5QSUxoekFPQ016SndSMkVVbEVIT3Mz?=
 =?utf-8?B?RkM2ejVIVkhOUGtmTnBhZ1ZxSTUwNVlaZisrS0JGbnp0bTNGMzdMMUhZc01Y?=
 =?utf-8?B?MS8zQWNoR2d2NFJESVp2eEo0SmptOFh2MUhQRU9leDFNZEw4c1JCTHZ0NDFo?=
 =?utf-8?B?WkV0VVFUZzc2S2FrU2x1K2hMQWZnajlBZmpCUHJYZjN5S2VLaUVKZ3FhWVRZ?=
 =?utf-8?B?ak84djVkOXp6OHMvdkVRdmkwWkljaWV1N3lxZ0tPMnpZR3ZMbk9pNU1kcndH?=
 =?utf-8?Q?KEMMdTDuxdnX/rVWE8?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f1ab6b64-74ad-4556-6f90-08df5071d89e
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 12:43:20.9186 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Fgu2uCXpI5WpSR2ZHNLfyopSOHVl40IpJG58rpT4UmmiknTNg+N5u6HQBtF59Hl7
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB999108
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 10:01, Tvrtko Ursulin wrote:
> On 01/12/2026 16:55, Christian König wrote:
...
>> -struct dma_fence *dma_fence_unwrap_next(struct dma_fence_unwrap *cursor)
>> +void dma_fence_unwrap_next(struct dma_fence_unwrap *cursor,
>> +               struct dma_fence **fence)
>>   {
>> -    struct dma_fence *tmp;
>> -
>>       ++cursor->index;
>> -    tmp = dma_fence_array_next(cursor->array, cursor->index);
>> -    if (tmp)
>> -        return tmp;
>> +    *fence = dma_fence_array_next(cursor->array, cursor->index);
>> +    if (*fence)
>> +        return;
>>         cursor->chain = dma_fence_chain_walk(cursor->chain);
>> -    return __dma_fence_unwrap_array(cursor);
>> +    __dma_fence_unwrap_array(cursor, fence);
> 
> Did something require changing the prototype to return via argument pointer? I can't spot it straight away and if really did not, isn't it nicer to keep returning as return value?

In dma_fence_unwrap_next() function it is not a must have, but it is to get the dma_fence_unwrap_first() function right. So I changed all uses for consistency.

>> diff --git a/drivers/gpu/drm/tegra/submit.c b/drivers/gpu/drm/tegra/submit.c
>> index 5db37856db123..3d4db12a8c13f 100644
>> --- a/drivers/gpu/drm/tegra/submit.c
>> +++ b/drivers/gpu/drm/tegra/submit.c
>> @@ -353,14 +353,13 @@ static int submit_get_syncpt(struct tegra_drm_context *context, struct host1x_jo
>>   static int submit_handle_in_fence(struct tegra_drm_context *context, struct host1x *host1x,
>>                     struct dma_fence *fence, u32 *num_waits)
>>   {
>> -    struct dma_fence_unwrap iter;
>>       struct host1x *fence_host1x;
>>       struct dma_fence *f;
>>       int err = 0;
>>         *num_waits = 0;
>>   -    dma_fence_unwrap_for_each(f, &iter, fence) {
>> +    dma_fence_unwrap_for_each(f, fence) {
>>           long wait_err;
>>             if (err)
> 
> This one is if (err) continue which could be the same "keep iterating to avoid reference leaks" workaround as in pvr_sync_add_dep_to_job.

Good point, that can trivially be cleaned up as well.

>> diff --git a/include/linux/dma-fence-unwrap.h b/include/linux/dma-fence-unwrap.h
>> index 7bfacdf79de21..1829e2a655b95 100644
>> --- a/include/linux/dma-fence-unwrap.h
>> +++ b/include/linux/dma-fence-unwrap.h
>> @@ -32,27 +32,33 @@ struct dma_fence_unwrap {
>>       unsigned int index;
>>   };
>>   -struct dma_fence *dma_fence_unwrap_first(struct dma_fence *head,
>> -                     struct dma_fence_unwrap *cursor);
>> -struct dma_fence *dma_fence_unwrap_next(struct dma_fence_unwrap *cursor);
>> +struct dma_fence_unwrap dma_fence_unwrap_first(struct dma_fence *head,
>> +                           struct dma_fence **fence);
>> +void dma_fence_unwrap_next(struct dma_fence_unwrap *cursor,
>> +               struct dma_fence **fence);
>> +void dma_fence_unwrap_cleanup(struct dma_fence_unwrap *cursor);
>> +
>> +/* Helper for dma_fence_unwrap_for_each(). Internal use only. */
>> +#define __dma_fence_unwrap_for_each(fence, cursor, head)    \
>> +    for (struct dma_fence_unwrap cursor            \
>> +         __cleanup(dma_fence_unwrap_cleanup)        \
>> +         = dma_fence_unwrap_first(head, &(fence)); fence;    \
>> +         dma_fence_unwrap_next(&cursor, &(fence)))
>>     /**
>>    * dma_fence_unwrap_for_each - iterate over all fences in containers
>>    * @fence: current fence
>> - * @cursor: current position inside the containers
>>    * @head: starting point for the iterator
>>    *
>>    * Unwrap dma_fence_chain and dma_fence_array containers and deep dive into all
>>    * potential fences in them. If @head is just a normal fence only that one is
>>    * returned.
>>    */
> 
> So far kerneldoc had no mention of the problem with the reference. Assuming some people have learnt about it by now, and may skip that the problem is now gone, it should be worth documenting that the cleanup is automatic.

I will add a sentence about holding a reference which is cleaned up automatically.

>> -#define dma_fence_unwrap_for_each(fence, cursor, head)            \
>> -    for (fence = dma_fence_unwrap_first(head, cursor); fence;    \
>> -         fence = dma_fence_unwrap_next(cursor))
>> +#define dma_fence_unwrap_for_each(fence, head) \
>> +    __dma_fence_unwrap_for_each(fence, __UNIQUE_ID(cursor), head)
>>     struct dma_fence *__dma_fence_unwrap_merge(size_t num_fences,
>> -                       struct dma_fence **fences,
>> -                       struct dma_fence_unwrap *cursors);
>> +                       struct dma_fence **fences);
>>     size_t dma_fence_dedup_array(struct dma_fence **array, size_t num_fences);
>>   @@ -68,12 +74,11 @@ size_t dma_fence_dedup_array(struct dma_fence **array, size_t num_fences);
>>    * Returns NULL on memory allocation failure, a dma_fence object representing
>>    * all the given fences otherwise.
>>    */
>> -#define dma_fence_unwrap_merge(...)                    \
>> -    ({                                \
>> -        struct dma_fence *__f[] = { __VA_ARGS__ };        \
>> -        struct dma_fence_unwrap __c[ARRAY_SIZE(__f)];        \
>> -                                    \
>> -        __dma_fence_unwrap_merge(ARRAY_SIZE(__f), __f, __c);    \
>> +#define dma_fence_unwrap_merge(...)                \
>> +    ({                            \
>> +        struct dma_fence *__f[] = { __VA_ARGS__ };    \
>> +                                \
>> +        __dma_fence_unwrap_merge(ARRAY_SIZE(__f), __f);    \
>>       })
>>     #endif
> 
> Looks mostly okay to me. Just those few small questions to address.

Thanks, going to fix those up.

Regards,
Christian.

> 
> Regards,
> 
> Tvrtko
> 

