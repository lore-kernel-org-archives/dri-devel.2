Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA60E606A682
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 14:48:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=LHN0R3m1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1BCFB112B94;
	Thu, 10 Dec 2026 14:48:06 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011055.outbound.protection.outlook.com [52.101.52.55])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C8E83112B96;
 Thu, 10 Dec 2026 14:47:59 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UxnGNsWL6V7Mbg0NErnQD7PUk8hbdtrpP632OyY17tyqa2riFoClSTujBke5j7HuL/IALd/04EGQeUILq01eLIj7dm8kSX6imw5lasf/IMafA6KBZrLCHodMUCPtGSEcjNwNCmV4kbiY/td6XN4EhbAugXCmYGAGDsA1NADaeuWeTkyY+6VTnKCo1xLTlvClXEh2uky7jesow6WrgiUw8yABreejC2U87syf599UROSJw9eKEk2f9Nia8hX0UKA4BifXLKD7R4c9XTuq87SZqcZLQImnz/RtsLPFDkdW5QUBgTOskPUFDruVfVcmj8PP7HTVmFsyk98Jbz4yj5JS8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/Aru0mHd8+8hfZ/7FwHTUQUX3yvt6r5nRXHQr2z5KWg=;
 b=JyLSxuuXanui6kY8FJX84k3XlkLYYpsFSe2o3YzmFkWUyOtlvauvzTOfBGtDaJqg3J4p43txKztbepPQAeC1eFu6HBMoFFf3QjXLSb8deiFjlaGzdZxTLviLsdx63tbVNKHUIp+GHfItjyoxK4ChxawkoUPjLqr4suVu3YiFxp7T3O2hSmdcb2Lpb1AwqFPUmM8R1kfprIM33NAgQ0wtIy0cLn31sGkjyxq/vrj+wdyZ9w/Sjqmalrv5KfvRxmcoWyoIGYZi66v9HhQ2zUMKSeoH+qNMi2LsSpG/qCfl00/8O5CT6obDJhrHkjLqOSgbvTVJqyALRHw7pUK+EcLK+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/Aru0mHd8+8hfZ/7FwHTUQUX3yvt6r5nRXHQr2z5KWg=;
 b=LHN0R3m1S+gQbQYi6+XwTPHyhP2qPPJvnxhUDr+qjNeiTfq4t3htlPKsC5Kn7xNQZFxESC/PU5H9LV3kQHm+t01AM7vK50PUD/nXJu3/W5GiY33k9cN32ZpuLZt4fLTFlX+FL7PQZfgli+dbLPzQ2GqFUxXgwcJLmsKp3bqqNjc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SJ0PR12MB5673.namprd12.prod.outlook.com (2603:10b6:a03:42b::13)
 by MW4PR12MB7263.namprd12.prod.outlook.com (2603:10b6:303:226::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 14:47:49 +0000
Received: from SJ0PR12MB5673.namprd12.prod.outlook.com
 ([fe80::c3e5:48f8:beb6:ea68]) by SJ0PR12MB5673.namprd12.prod.outlook.com
 ([fe80::c3e5:48f8:beb6:ea68%4]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 14:47:49 +0000
Message-ID: <87089573-c633-42cd-80ad-bd6251d23cf7@amd.com>
Date: Thu, 10 Dec 2026 15:47:43 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/gem: Add some cleanup
To: rob.clark@oss.qualcomm.com
Cc: dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-arm-msm@vger.kernel.org, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, open list <linux-kernel@vger.kernel.org>
References: <20261209222850.1572823-1-robin.clark@oss.qualcomm.com>
 <a859d3dd-ec00-498c-846f-0b4fc885e6b4@amd.com>
 <CACSVV012tWQYXbzUfv=j3Ad+mDi7o7GuDka0p-595q7OMyiDJA@mail.gmail.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <CACSVV012tWQYXbzUfv=j3Ad+mDi7o7GuDka0p-595q7OMyiDJA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR3P281CA0117.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:a3::8) To SJ0PR12MB5673.namprd12.prod.outlook.com
 (2603:10b6:a03:42b::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ0PR12MB5673:EE_|MW4PR12MB7263:EE_
X-MS-Office365-Filtering-Correlation-Id: 2ae6908c-2a4b-4c2b-5372-08df56cc8f6d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|7416014|4143699003|11063799006|18002099003|22082099003|10067099003|56012099006|261021121427099003|261026121527099003|261021135927099003|261102123227099003|261022115727099003;
X-Microsoft-Antispam-Message-Info: jpbnQMsEOf0ZS9QkClUzVVRfxDDjcdmXCv+8AHC+hZ6M/N2mLudZeusSwJkDiP+7WSLgmDnm6lce2I7xZYRVbimbz9xRYDGdxNxEZXl95oFjnsRb6yeTaHObLDdck/kg7xQ1/zbOOp1ut1cli0GAzwuq0X6pcRhNbJXGq3VCKJrYw5lgp2aVS/Ay4vyj0+AX3krvfMrcRBWMRw6i7mVXYHYrvFjEkj80crs3Ma/VmNfkmHR1FUovfVjKEHAk4vP+hUdwkoAS6jq7jy+64xHxkZI0xTTgsqjGGkD5qHXCWRCqbQZmSu0PPgTm+EK/e+L/jlXz9O92OcWSVJ61UUP+j6aSTXdYn/GkSBnB1Z/lrHpzA8QmAKnp0ERCCjoiV0Z3j5wYScpbpNEuZhjgJxgraV8XSKmEYPMOAzsdHlosgPDTvHQMHtdtAp26RoZCM0xo7Z98GfJSDOYu9ry35SnAc/9LYN9TQAhlY+enXxJ0MDkqAdwyu/9T/dlXCYWUiAMU7aTtujj+WeDPpEWpFunlRSpGNmQz8KgcBzknMuyryHvCyjLoJ7mJsCngXTccxNxg4YkmuBqbAAFHkY2DGVACfiBQ3EPEI7CdPSajy7Of4+CjWx+cp5VCN0ri8T3J+Kzwp1MjtH38t9DprRVh2u4E1twkLxtTuS13/dtep5Q8bD4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR12MB5673.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(7416014)(4143699003)(11063799006)(18002099003)(22082099003)(10067099003)(56012099006)(261021121427099003)(261026121527099003)(261021135927099003)(261102123227099003)(261022115727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MFZiSm5NUmNiOXNzTXVReFE3bW80bTQyclVyVzIxc1FvTFVVdHJwdi9URVRz?=
 =?utf-8?B?SktBVTg1VXMzc2tZMXNzaHFaZk5Eb1B3T3BuWis2QUpOTGRmVzVQV01razBT?=
 =?utf-8?B?R0tyalE3RDhrNm5MN3U2dTZSS293MVE5S2V0a0c1aUVKQyt6NHJubWQzM3lB?=
 =?utf-8?B?b2VvVVlzaFR6WHBLVEdRajFJU2tuMi9kRzYzSmtUSTByWkFJWGxadkZ1WHJ6?=
 =?utf-8?B?bWtiL3BLN3dSVW52WVhzbXd1SEhzT09IbEh3eXBlakZOQzJVYm9JdzR0ZFVp?=
 =?utf-8?B?SzJ2RHlONzZFU2NXMFpVWHppZG5jUlJnM04xKzQ1UjNlaTlVd2hITlkrTHlh?=
 =?utf-8?B?TzR3QnJ0UGRwMEpSNGp1R3N6bzZ4eFNDdnBPeW1pQ1Uwb21VZ1ZKb0VKQzd5?=
 =?utf-8?B?a3ROa2NVUThpMnBJMENodjE1UVBLZm0zb3hlalRMTG5ZeHZiNUlPZUFiVlZw?=
 =?utf-8?B?Q3hZOXg2cFJrVm15YzVhMUd3QjdLSmxnYlpOR2N3QWdJTHJKaDVROUREOW53?=
 =?utf-8?B?eWRLL3d0RitObkYyM2kxT1JjNXUwRUl3Q2t5OXJ2eUVCM1U2K3BBdnBwRGNW?=
 =?utf-8?B?V0JXcTNmRVkxYWo4Nzk2Z0JSdFFoY1JYQjIvQkpmelN2NGlESVNXRVJacWJI?=
 =?utf-8?B?dllOR3ExR0F0a2JDL2JYdzg3T2dqaWhXSCttelp5ZS8xTkdLK2hwL2JTT3or?=
 =?utf-8?B?a3l1QXAxd1ovWDBUVTk4WkdMK3daazVXZVRXdUJtbldFem1rL3hnWXo1dTZS?=
 =?utf-8?B?V3RzYXhFc241ZWxKUEJ3eHRlMDNhamFGN1B3NS8wNWdFS09zNEtsTzF4bHVz?=
 =?utf-8?B?NjBhTXZUeXZzditVYXc3bnhtQlczWVc5ejVvcE9GSE1ONjRnajA3RE5rVTdn?=
 =?utf-8?B?Y1hpN3pScWxqRCtWdHRPWUJLVk5JS1M1TzRYTWM0a0tHUXVGK05iZ1lpNEJ6?=
 =?utf-8?B?c01HeHRUdlRxSW9UcFFTc3lkZWRxdjRFTVF1YmZYVit6Ynd6dnlmOFU2V2ho?=
 =?utf-8?B?YzJib2VGWnhSbWw5QTVjanVldm1ENCtYOUhHN1lVeDlCaGluSmNrdUNBVnNu?=
 =?utf-8?B?V3RsdWk5RlF6aXZObWVhU3hKK1dRd2czT1NoekhGMEh3VmV5Z2dCc2tKS2d2?=
 =?utf-8?B?Y2RkMHdzZTdnVERjd1hhWmtGU3VXN1VROW5WUlVld211c3V4eTJhUDV0cGlO?=
 =?utf-8?B?U1VZejJSbWZQRFg0UFVSZXdMNWc5ZWNHdWZBRVJMa0NzQzZIc1I5dkh3Qjlu?=
 =?utf-8?B?YXJ0NDJha1J1ZGxsWFdQOHFnbUxqZmMxdWZmbW5ibXlvNHVlakVKVjU4Sk9i?=
 =?utf-8?B?Qm5nc3hMK0lqRTM4b0JsR0NQaVpjUFEwNU1ia0g1R1JTTlg2MFMzYUxpZkJo?=
 =?utf-8?B?UllDdCtURkkxZTJqRjkzTDJ3Y0lnWU12YWxCVExhemgraEhPa2IzV2FjbVE0?=
 =?utf-8?B?RmV5THpma0d4Qkp2RjZsNUZxTXRFRmpzOWV1eTAwdUM2RldmTit1d0FxWkhy?=
 =?utf-8?B?TWhOTFVjc05TUmJQMFlrNEx0MHNRb2M4UFpjNWpQYWpLNElOZGVOWW5NSzhN?=
 =?utf-8?B?TlVMeEFuVWZ1QUVIOG1tVitqVWliajRiVWoxWmVGSE0vU0doRlZVRit0UHcr?=
 =?utf-8?B?cVI0ZCtGaXRLcmpPdmN3WDFaYitGR2JFc3N6M2ZCSUNaZERpa0dKN1RrZitk?=
 =?utf-8?B?L1J0SnBsQjYwamowaDVNUlVuUWhWVVFkYmlqd3BvaVdaN256b0FQSGtjZ0tv?=
 =?utf-8?B?VTA2N0RNRWQ2cFlONDRuZWFFN2t3d0lHRVE1OWU1YjBSUHQxRXEvbVI0ZnVM?=
 =?utf-8?B?Skw0enpCb2NqVFZ4VUNCOGFvV2ZQQVowc0JneW5OU0M5cCtxaGNtWllmY0t1?=
 =?utf-8?B?OFQ1b3ZLWlhocE9JYk12Z0VjRkN3S0JjdHNOcExBNDJMK0lXelF1Ny96NEc5?=
 =?utf-8?B?ODdIMVdCaFArOENTSjBpL29DdXBXeWZCUk01anBxODJ1OU0rY1FVSmZOSVI5?=
 =?utf-8?B?QTA0VHVySWhGVkNJWUl1NUI0UlNsQTlyNnNwRkxSK0NPdXQ3eE5OQVRQOVRE?=
 =?utf-8?B?dVlWbGVZYklTckNrQjBQV2VydVFCZ2poRXEreStITWhyVFNzYW1ueWwvVmFS?=
 =?utf-8?B?Rk9CZmJTNU5LdlBqOHpCYXFOcFdxQjZuTHVQVjFETjVReGtKRkRxRFJUV21I?=
 =?utf-8?B?V0F6LzlYVFcyRWR6VG1udVNlQktUZzhXelVZdTJPZno4RVhxcmdpa3VNZzRz?=
 =?utf-8?B?R2V5QWRSczRGSWVhY1pSWmx0bGNXRU8xVGRMUm9mQWNLZGZvTXAwOU9wMTJH?=
 =?utf-8?Q?MILvMXmugsoLlfO33C?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2ae6908c-2a4b-4c2b-5372-08df56cc8f6d
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR12MB5673.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 14:47:49.2753 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0oIb+xee6jQVCxUw5RFFs4Ox0PZUUXMqrFV+tjb++IVnmEdX/kq1Df1BvXhs+470
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB7263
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 15:43, Rob Clark wrote:
> On Thu, Dec 10, 2026 at 2:50 AM Christian König
> <christian.koenig@amd.com> wrote:
>>
>> On 12/9/26 23:28, Rob Clark wrote:
>>> This lets you do things like:
>>>
>>>       struct drm_gem_object *obj __free(gem_put) =
>>>               drm_gem_object_lookup(file, handle);
>>>
>>> or:
>>>
>>>       guard(gem_ref)(obj);
>>>
>>> And get automagic drm_gem_object_put()s, to simplify error unwinding,
>>> and such.
>>>
>>> Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
>>> ---
>>>  include/drm/drm_gem.h | 4 ++++
>>>  1 file changed, 4 insertions(+)
>>>
>>> diff --git a/include/drm/drm_gem.h b/include/drm/drm_gem.h
>>> index ed329408acbe..93da7144d158 100644
>>> --- a/include/drm/drm_gem.h
>>> +++ b/include/drm/drm_gem.h
>>> @@ -34,6 +34,7 @@
>>>   * OTHER DEALINGS IN THE SOFTWARE.
>>>   */
>>>
>>> +#include <linux/cleanup.h>
>>>  #include <linux/kref.h>
>>>  #include <linux/dma-buf.h>
>>>  #include <linux/dma-resv.h>
>>> @@ -586,6 +587,9 @@ drm_gem_object_put(struct drm_gem_object *obj)
>>>               __drm_gem_object_put(obj);
>>>  }
>>>
>>> +DEFINE_FREE(gem_put, struct drm_gem_object *, if (_T) drm_gem_object_put(_T))
>>
>> The if (_T) is unnecessary I think, drm_gem_object_put() is NULL save.
>>
>> Apart from that a few uses in the DRM subsystem code base together with the next macros would be nice to have I think.
> 
> Yeah, I should convert core over to use these.. before I do that, does
> anyone have strong opinions about namespacing (ie.
> guard(gem_ref)(..)/__free(gem_put) vs adding drm_ prefixes?  These
> expand to static-inline fxns so symbols should not leak outside of
> drm.

I think I would prefer drm_gem_* just for consistency, but not a hard opinion if there is a good argument for a different naming.

Christian.

> 
> BR,
> -R
> 
>> Regards,
>> Christian.
>>
>>> +DEFINE_LOCK_GUARD_1(gem_ref, struct drm_gem_object, drm_gem_object_get(_T->lock), drm_gem_object_put(_T->lock))
>>> +
>>>  int drm_gem_handle_create(struct drm_file *file_priv,
>>>                         struct drm_gem_object *obj,
>>>                         u32 *handlep);
>>

