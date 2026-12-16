Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99290606A32F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 12:10:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=evn3R1gI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D97E810E928;
	Wed, 16 Dec 2026 12:10:51 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012069.outbound.protection.outlook.com [40.107.209.69])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2801D10E928;
 Wed, 16 Dec 2026 12:10:46 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=StgLD7cDADaucV4YN5NNFZlGiaaQjdsHjnp/Y1cz/jpfacTtU7BGpX3NYEh7EECrIdJmSYhVxbgBjzQ/uq663vYb1eWt5uIjsFwIDfPGmgpk6BlB7+MHNiY7KUCWIZQutLkbG/HWUKc2EJw/36cJnXpXrddL4KMgleJUVMp3vWgBVWGm8ew8NDRT2kMeVr5U1SkjLxXAyu6KdcTBrNlBVtw14yPUedxKyVHbDPO/wGv6VhEGoIKQilGv/YgcH3eOLKMGxB0mhr7/P5FMFrkP0itfR2iFH8almLD6ggXthUUQgl7wpM4YgeXdCIdArte0uursJZV6k7JWN3wAnBkzhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LHRHFEixDqQO8xO6FrFk+BNJWRBqC/8kPUTEavYU4sY=;
 b=OT+hG7SlNUdU23PA6iI5LErmZq0ADNO0M0OC8IYj6V7gkYbDbQ+4B7Lj/3DxY/3kKrdrAvy2fnynAc5uu0o9lFzlMebnnoWQ2GluwGVgKSpHMfTx0TN4b0wNnNY2jEZVD6acOo57Qc7xp8+e6cU6Sp3+vnjggMR9p9cr9yeSuPC2VxqrtJYFs9vPDzhiW1fXTvPqtu0zFflFIynMpuNPC75fR4/1xuDlCseGaitsxjcX7FhUe05NurjC9Z4HqwX0MaMyh8eyvRvmFpZ3TzY6dy5ToryYjzaSXKXR3qmI0oDapoRD4u1lvozHC/B1fpdy9ds/jdz0m1wTVG+jlHm+Ew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LHRHFEixDqQO8xO6FrFk+BNJWRBqC/8kPUTEavYU4sY=;
 b=evn3R1gIXtwSE2hA/cVGhUh6N2vMLxoEibtwIigtCI0NYW3nYGFiJ5UH7ilNO1wx19r8a19owoI2dwTqcm2kslGGu1/5ayXCvoXOU5vMZqOqJj399420Ar0PwQHSzRsRZkIo4+9pQEtkVXM+SilvsuL2I2dF85uVK9jzQEcidoI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by MW3PR12MB4473.namprd12.prod.outlook.com (2603:10b6:303:56::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 12:10:43 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0688.015; Wed, 16 Dec 2026
 12:10:43 +0000
Message-ID: <dacaa7fd-5818-4546-b068-0ba24a7c31d2@amd.com>
Date: Wed, 16 Dec 2026 13:10:37 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 7/7] drm/msm/gem: Add VMA map_fence
To: rob.clark@oss.qualcomm.com, Jiwoo Kim <arpe1618@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 freedreno@lists.freedesktop.org, Connor Abbott <cwabbott0@gmail.com>,
 Dmitry Baryshkov <lumag@kernel.org>, Abhinav Kumar
 <abhinav.kumar@linux.dev>, Jessica Zhang <jesszhan0024@gmail.com>,
 Sean Paul <sean@poorly.run>, Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Sumit Semwal <sumit.semwal@linaro.org>, Philipp Stanner <phasta@kernel.org>,
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org,
 linaro-mm-sig@lists.linaro.org
References: <20261215223743.233144-8-robin.clark@oss.qualcomm.com>
 <20261216014705.759-1-arpe1618@gmail.com>
 <CACSVV00Gev-Mp6+2VYYPAaTE5VofL-PA4-gH3EvLRpD8Gd0ZHg@mail.gmail.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <CACSVV00Gev-Mp6+2VYYPAaTE5VofL-PA4-gH3EvLRpD8Gd0ZHg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MN2PR01CA0045.prod.exchangelabs.com (2603:10b6:208:23f::14)
 To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|MW3PR12MB4473:EE_
X-MS-Office365-Filtering-Correlation-Id: ef67656f-4b3c-4de9-604b-08df5b6d9b9f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|7416014|18002099003|22082099003|261022105027099003|10067099003|261102123227099003|261026140227099003|261026121527099003|261021135927099003|261022075727099003|261028144727099003|261021121427099003|56012099006|11063799006|4143699003|261009223027099003;
X-Microsoft-Antispam-Message-Info: 0qOjAp3tXjGGkqYr8EmaNiAhdzCIM0CysVhmyP+a8n76ctYTmTmfPzsmRG49TpOTuncZJmgpv2LaN7LujByahi8bJoQtFL6NfE9ZvMIlboDtp5PmwfwrRlnN1a1ztVv6LlXvsI8uv7KOyh1X2KmyB9MHxnlr7+/J8txO2hwY+Y91e+A+f0u2iqifmzgSLXwGgBqiJSHxw9L1ofQ2p9yVLP1shKdkLS+rSM1U5VnP5wgqPC019wgGG9kTfM35hNJVNhDsrMy2P0bOQ2ZVlNZaArrrPyysKTDu57pJw2yAa2t3ajjRXga4YgbMWysgBfZ+yIE+3FA0Lys8C/2VMiiNEgA4+LGrtRm5PlyKg3M3jlpEVTT8+D7NENpO8DJJ+HF6FEszpvPxwws/o/RvStK3LgXPRN0H7ekXa2LV+nb6C6+jzHXOMyy+ChqYheV0q1v26NJMgpZlIEGHM5GrDjkfwSdjl5QfIKTnpsx+CEKKuy//PavEtZCKBJNpGtKMlmiKL+5Wgd5Q21i51rmi9imOj6oEJdLL17M3MObN5eUYVUIAYAMkNioYIrkRHOVDxljoRIZw/+hjALCKKNcNrczZ9hdDRHnYURj41JFyKmUxs8GgemPg2ccSRpzPapNEI1bl
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(7416014)(18002099003)(22082099003)(261022105027099003)(10067099003)(261102123227099003)(261026140227099003)(261026121527099003)(261021135927099003)(261022075727099003)(261028144727099003)(261021121427099003)(56012099006)(11063799006)(4143699003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RE5RRExDc21jdllNWmZnUGhyZDEwS3lPYk9zWHNxckZKOWhjTGwxWjgydzln?=
 =?utf-8?B?NDZFM1h0alpJcDVOQ3V6d0NqNjRRclJNWjJRN1V6YWpSLzZKcWpEdWpLZ0F3?=
 =?utf-8?B?T1FqU3k2MkNqR2szZjdZb05mN1RtNFo1akNzYlNvaDJ3WjFlcGZQK2V0UElG?=
 =?utf-8?B?OWo1VFJyQURMc0x2b3lWRnJqR0VCWE9GUVFBRTA5RDFMdmlPd3JTMG5kcEdZ?=
 =?utf-8?B?ODVDZVF0ay9TT0lBcm9lQU83R0toOU05RHErUnMyMHBmUjVEQm9nbVY4Yld6?=
 =?utf-8?B?d3NnTjVlVlV2MnNJRVRKY3VPNDdWQ0dNbHRGRlhsWkRiMC9QM0k3c2szWFJD?=
 =?utf-8?B?K1JrSWFNbUlaR1A4bU1GNk1mbGdTN3pqYnp5K0xBN3hnODAzampxaFR6ZkUy?=
 =?utf-8?B?clBXb29UOC84d1VveHp5K2lyaXlOd0Z3M3hGVDd2VXBGd29BU2N0TEpoQnJh?=
 =?utf-8?B?R2FuNFRYQzA5N1hCRUVEK2VlV04wMDFkc1VwSmJoaWdTMjBSanYvZWZmdFVH?=
 =?utf-8?B?NjR2dUhLSkRPckZ3NFF4ZW1BL3AvWDVhSzhZNGp3Y3IycDF2OG5UeW1ENGNT?=
 =?utf-8?B?QXNHWVM3YlNqQWR5SEpCd3RjOEdyK29zWUovNzVqSVNtNzVnT1ZoanFWUjFn?=
 =?utf-8?B?eEVjRHpGMDZzZUtBUzJqSnpIN1hnMTNoNGxhWE9VQWt0aUQraXVrTVM4a0NK?=
 =?utf-8?B?dnpNZHRHWDBnSkplZ3E4RUp0c013NXJSRW9NeHh2MkZNcFdjeUFRSFlacnJ2?=
 =?utf-8?B?eWdnTUlRczNSZFNNdURkaUlKSWZVWFFrbmIxVjc4eVRORXBhZ2NZQ0NYc2Yx?=
 =?utf-8?B?MzRJL3JOYUxMa2VKWkRjQWtrVUFQR0MzaHkydHovNXNHdVphRDBaeVIxYWhj?=
 =?utf-8?B?ZzdzV05Yd1JleTExdkhZcGQwTVZOS0hELzIzMnplTGhyR2lYK1d5VTlFdlV5?=
 =?utf-8?B?S01KVE9FbTZlVjdVMDBaK0NaNnZueDFkeW03TnZ1V3ZkVkVIam1QdjQxVnZ5?=
 =?utf-8?B?MkVHNUN2UDF1cHZScit5SDd2V0F1Vm9UWDRGRFowYlFMSzg1VENtVmkxZzg3?=
 =?utf-8?B?NjRpY09NS1E2dnQ4YUhoWU81blJJazRoUkJRZGswTURoMnkyZlU2N0FkNldR?=
 =?utf-8?B?TTFOMGxPd1Uram5zbC90M0Z3bFdZOW9uRnJFaEdFY0VmRUxXeWxtZWw0OGla?=
 =?utf-8?B?aXBhbFRTNmxrWlRXamlVZ2JCVm92eE9STmpTamJncWI4eEpPOE1HSHRBNE55?=
 =?utf-8?B?VmgrVXJtbnB5TGVTb05WWW1FUnpvNW11UnVhQlNscmF2aHd1SUsya1VFN3lB?=
 =?utf-8?B?ODloRGxtS2JnV3A4dmR3SHBMTWxXYXlUVHZyRmVjSVA4TWR1QlhtREg0K1Bi?=
 =?utf-8?B?cWw0SXA0NXB2UTg0cmp1RjM5OWpQcFRMWGVmN1ZhZy9jWEVLcGxmSmgrTk9E?=
 =?utf-8?B?eENQZUR1MnRlcFFtT2RSNlRZdzFvNk10OTU5a1p5U1YrYUF2SzBXb1AzUGRx?=
 =?utf-8?B?UVFldFlCUGpnOGVMQTVieHFpZUUxN1p3QjRkY1VBTTF6SlplRDExTmJ0WnU2?=
 =?utf-8?B?SGlUc1MzNFMvTDFxeDM5T21ldVQ5NTB4VUF2U1B3M1VsaHYxc0ZQYThlWktD?=
 =?utf-8?B?ZXBRbUdDQ3pNdTYwazh3VmhJcDdqSVgyY0tQdnhDQk9mZWRwRjJlSnMzTUhK?=
 =?utf-8?B?Z2ZyQlFHL1VySkFUZjVhb3Azc2pNNHE3Y2t4dkZ5YjMydUMzME9tbUx0VTE3?=
 =?utf-8?B?cWN5NEx6WFRVa29zV0tEbUtRN2lrcFg0TjM1QWpQYXdCKzk4UHFmMnl0VUNj?=
 =?utf-8?B?Z050WnFOSFhlNG5wRmpWWDNEVHl5dVhXdXBETlVKNGNBZEU5Ly92RWsvVVVi?=
 =?utf-8?B?bWd0RjRYSGg2RE1qTmtCOGxXRTZxUTJuNkhyakdKWmNCYS9udGIxNTUrZzlq?=
 =?utf-8?B?Q1ovTWN6cHdxVWkybm5BcERIdGFUT21MRk83OTF0V2VJUWpHRWVoVWNCbklC?=
 =?utf-8?B?cjJqdXlUbWtJL0ZVYmZ5N3BZMFNTcEZ0U0pTVVg3dkpBVHJvemJteEJ1UlFP?=
 =?utf-8?B?aGwwR2kwb3VOdXNxU2RBWm9taGdMWkZNeW9HTG5oOHNVZTRCQmsyaU1uS1c0?=
 =?utf-8?B?SHFqbExRUUtrUU5JcUxoQmw5Unh6cS94NkRiKytNeXpPNTR2cVNCRGRjSjlT?=
 =?utf-8?B?TDhvS0pPSVZUY3VjVlFtRDF5bVRpcTJ3R0ZBcEtXNmVhRWlwV3RyZjV4YWNh?=
 =?utf-8?B?bjhFWnM3MkU5NGQvSE4xSjhxc29TTldIZmg0cUlja1hod0F2dDZxR3ZLRkd3?=
 =?utf-8?Q?nf+CMWWJNCcmj7URvv?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ef67656f-4b3c-4de9-604b-08df5b6d9b9f
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 12:10:43.1605 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 06GnzGmP+GR0PhW0xPht89hIxxoqzsd0384jKxEgHdMPfCBeezR5p1263LDGt2BZ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR12MB4473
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 04:10, Rob Clark wrote:
> On Tue, Dec 15, 2026 at 5:47 PM Jiwoo Kim <arpe1618@gmail.com> wrote:
>>
>> On Tue, Dec 15, 2026 at 2:37 PM Rob Clark <robin.clark@oss.qualcomm.com> wrote:
>>> Use the existing job fence to detect if an unmap on a different queue
>>> races ahead of a map job.  This way, any failed unmap is legitimately
>>> a kernel bug.
>>
>> [...]
>>
>>> @@ -1471,6 +1517,16 @@ vm_bind_job_attach_fences(struct msm_vm_bind_job *job)
>>>               dma_resv_add_fence(obj->resv, job->fence,
>>>                                  DMA_RESV_USAGE_KERNEL);
>>>       }
>>> +
>>> +     list_for_each_entry (vma, &job->vma_list, vm_bind_link) {
>>> +             /*
>>> +              * A VMA created by a remap step splitting an existing VMA
>>> +              * will already hold a fence from the original VMA
>>> +              */
>>> +             if (vma->map_fence)
>>> +                     continue;
>>> +             vma->map_fence = dma_fence_get(job->fence);
>>> +     }
>>>  }
>>
>> The original VMA only holds a fence until the job that created it is
>> freed, as msm_vma_job_free() clears map_fence then. After that, the
>> prev/next VMAs of a remap start with a NULL map_fence and get the
>> remap job's fence here, although that job does not map them: their
>> pages were mapped by the earlier job.
>>
>> For example, with V mapped by a job that has since been freed: J1 on
>> queue 1 unmaps the middle of V and waits for an in-fence, then J2 on
>> queue 2 unmaps the prev VMA that J1 left. The two do not overlap, but
>> J2's unmap op takes J1's fence as its map_fence, so if J2 runs first,
>> it fails with "out of order unmap!" and the VM is marked unusable. The
>> same happens when a map on one queue replaces part of V, and the rest
>> of V is unmapped on another queue.
>>
>> Maybe prev/next could take over the original VMA's map_fence as it is,
>> NULL or not, and only get the job's fence when the original VMA was
>> created by the same job?
> 
> It would be kinda nice to have a singleton "already signaled fence"
> that we could plug in here instead of using NULL as an "already
> signaled" value..

Well we have the sub fence for that, see https://elixir.bootlin.com/linux/v7.2.8/source/drivers/dma-buf/dma-fence.c#L133

Does that help?

Regards,
Christian.

> 
> We could keep the remap prev/next VMAs out of vma_list, but that also
> means their fences wouldn't get cleared.. which is maybe not the end
> of the world.  I guess we could just keep a pointer to the job that
> "originally" created the VMA.. or just a flag that it is a clone of
> (part of) an earlier VMA.  Hmm..
> 
>> This is from reading the code; I haven't reproduced it.
> 
> thanks, I appreciate the analysis
> 
> BR,
> -R

