Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9335606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 16:28:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=iQvoqBlv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5E4B810FCEA;
	Tue,  8 Dec 2026 16:28:38 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010058.outbound.protection.outlook.com [52.101.85.58])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CDF1110FD04;
 Tue,  8 Dec 2026 16:28:32 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j9EGNU3KP8bvfa6yLFZqtTzxBVmwsKiztTk1/E0oppoK+vCu722YNRQ+o4AK7ZLFhH27PF1o0y28Q0TuXu5no6mD+G5RMdullrEFKMZzNbwqXExM+qZ0mkey3qx0E8xSPDchg9VXfncIlZphooqR1Ah8cIOcrD8xXoQc78Qdm2veZ+FDBuDJIV34EohuhV7LdAFaOiLU5o+kPth5bgDuS+qsAZKSNy9eyMDa2RJw/m15Ak6TmQrZtnaO9TimvHdxGHkjvTW3HTT2V5lvOS3ZIwNKMpeCMXjWPPCkRw7NTGN/OAC+lwZ7U5m0A0LDAnAjpbXbjsKcdsX4TEijEz2+7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4abKkrndVzvcI1stMB62hgLyBsU419sDsPBQSuu28SU=;
 b=W4pcgYSdjv7DQSxTExXspJo2p1ZW8csynICCOEURxGSD4eb6m5E+9r34gSaHIVVx4JgK7AuobCz1sgjcqC2r5Bk5uNofbImCm79XHUHLUEqkEujb8nKqdQjaF1kqseuDwUWo59f1hBhGHGIsu5+OTPNbUkotPWQG46vILs1/CXalhbOS7uWzrK6BoPXDzjMwqSiKUEBqUv+A8GGeG9hrXqZ+pneO57Wa4emDqbrdrrcGwO+YtTc4d7CNMaJqu6B+cMS0AmFwttvpE6q2OZhyoG5KkYySq3O7Dmo12eDiUEulDV1eOt4mtCjttNiBiXQKsmXe1FB3BNr4Dd70cdUm8w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4abKkrndVzvcI1stMB62hgLyBsU419sDsPBQSuu28SU=;
 b=iQvoqBlvn02y4YSWJ2rppSp5j8e9jjwcRrL5guRH4vFz0GLY6bz8mdKLy/oI1N/OQeebIXHY45bo4H/Dg+WGM+6v6x9uLxYFWnvODcdRpVd96hh6uIZzwtHbWdGBjsdDCuRgphH+agn6GWSyKXAnHXkcZysl1ZSvMfY4pNEcI0Q=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by DS7PR12MB6096.namprd12.prod.outlook.com (2603:10b6:8:9b::9) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Tue, 8 Dec 2026 16:28:25 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%3]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 16:28:25 +0000
Message-ID: <4e9fc0cd-9896-4e21-b497-ef1e44fc1bf5@amd.com>
Date: Tue, 8 Dec 2026 17:28:19 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 14/20] drm/xe/eudebug: Add userptr vm pread/pwrite
To: Simona Vetter <simona.vetter@ffwll.ch>
Cc: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 David Airlie <airlied@gmail.com>,
 Mika Kuoppala <mika.kuoppala@linux.intel.com>,
 intel-xe@lists.freedesktop.org, David Hildenbrand <david@kernel.org>,
 matthew.brost@intel.com, thomas.hellstrom@linux.intel.com,
 gustavo.sousa@intel.com, jan.maslak@intel.com,
 dominik.karol.piatkowski@intel.com, rodrigo.vivi@intel.com,
 andrzej.hajda@intel.com, matthew.auld@intel.com, maciej.patelczyk@intel.com,
 gwan-gyeong.mun@intel.com, michal.wajdeczko@intel.com,
 dri-devel@lists.freedesktop.org, Simona Vetter <simona@ffwll.ch>,
 Dominik Grzegorzek <dominik.grzegorzek@intel.com>
References: <20261109135549.4128280-1-mika.kuoppala@linux.intel.com>
 <20261109135549.4128280-15-mika.kuoppala@linux.intel.com>
 <e97d0efc-a6de-4060-be48-c2ca128461b1@amd.com>
 <179490363459.14567.17741084775869143840@jlahtine-mobl>
 <f97d7fe7-99a0-4a9b-bc43-5900f730c1c8@amd.com>
 <axgqFgwcrnPY1wmI@phenom.ffwll.local>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <axgqFgwcrnPY1wmI@phenom.ffwll.local>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR3P281CA0085.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:1f::22) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|DS7PR12MB6096:EE_
X-MS-Office365-Filtering-Correlation-Id: 25d6a41c-3f2a-45c1-02a3-08df55484881
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|7416014|376014|22082099003|18002099003|10067099003|56012099006|261022105027099003|261021135927099003|261022075727099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261102123227099003|261009223027099003|11063799006|5023799004|4143699003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: lKWDDCcI1ouTbuiBYFYDwIO3oEw9Qfox1N2GydjDUI44fS8ajzkl2OkqjMIa1kNinBnoPghA/Fuj7ihKfeg+fadtwyWPL11sdqx9fmeBKkjEkzrkgWVP8yrfGBUDvKoEhjgKIVC5xqwiUKIgRLlU+Cu+b0TsQmAH8UyIedzD5crHqgjGs68tojnrOA9Hc3+aNks98L76UYp8hb2pQOBES41GyaUMeD7YCvtd2ULnnvQfdlvM5OFxPP46HIS+qZ+/95IFA9RUuDygXG9T0eyyZg2b102NjyJJBS75VkwkAhjLWAKsZqJhMYRbFG9oRGI2VyzfkCLMreQ+pRDcwLeTf0hMjtCU6+R2Bl+7ysY9M8DkyFIEBvMY+UMmHAKXW3gBpTxwDIsOeObm2yp3wSmMCC1npS2gzmpq7+i4lKPpnBNZnr8XX2jS+jd5IF5IcyXWx1UhkUvJjn3nRBlkrNOi6584TAWTghPFsmLeoJOPiB5OM3iAG8cCwBqq6gIwsTjXVnCFCtHAKtZxocUjafKIkuA2uhYWLEKpDO22X6J8bcI6RZBA9b5cjMlS7K9ZlRlohaCe10d0m6XUZsNj+uLzOAMvh2w9seE7XKK17bWvu+4vHCqmgsE+d+iNwMnJxFih
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(7416014)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261022105027099003)(261021135927099003)(261022075727099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006)(5023799004)(4143699003)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Q0JOYUUvTis1TGdYTUlhbU1hbjhadTZveXczdkh4MWhjL3R4SFJkTDc1clFy?=
 =?utf-8?B?ZCszLy9aNEhFMTBtVVd2MnprWGFxOEV5RzFjb2JZdUpmanNDcW5aZkFsMTda?=
 =?utf-8?B?Q1VzeFBGREFxNnk3bzFjMHVMTGV6RkVKcjdGUWpVanZNWVNselkwME1jazA4?=
 =?utf-8?B?c092VDBRK1hINm1oakRzcjRoa1l1RHdWV3pGamoxamY0SWdmMVhiMWRIRzY3?=
 =?utf-8?B?dW5vY2NVV1ZpbjB4UVF1ajBiOE1PSDAvSkhVd2VLZWxlT29ZbGdxZVdIVEZN?=
 =?utf-8?B?Q3I1VU1NOHpIT29wOVFyaFJURVFpOCszWXE4VW9PdS9ZVStubW9SQnRaTzR5?=
 =?utf-8?B?ZXFsTmpiMUw0Q0dwcVYwT3lWcjQ3TDlDbkR4OVFVVU5qWDlERXBkdkEyQytu?=
 =?utf-8?B?M0o3bk45Q2tIK2JXSms0YTdvNUhJYnU5dWdIbFNYZnBidk96NXI0Yjl2V1gw?=
 =?utf-8?B?NlJETlFiNklxYkVxaWltYzRGT1JjQ1E0TWNWTld2OG90cVhvNzdzNzBPdURM?=
 =?utf-8?B?Z1pZeFZZa2hrbFhJbUJLaUc2MmlXdzdaMXVJOFAwbnQ3ZGZzTERoaW5hc05Y?=
 =?utf-8?B?SjJoZGZOTHFnY2wrOWZhVGo2bDdkeTViNDJuVkdoMGs3bTlnOEhQeTFJMHN0?=
 =?utf-8?B?SUVDbTZKOWZXOHY4U0VIOUpmNy9lQU5qSVVkYmRMcXRqcXFoWlpHQTNpeHJC?=
 =?utf-8?B?VzRRWmRYU2pFekZQa0FwaEdaZnk1cWZ4TWhhZXVhWDlCQXFLcFNqenFtUjNt?=
 =?utf-8?B?blBTWW1JUkxLTXpRNW1HdHptMHNVNnBKTnZ3NFQ3MzhQaGN2MmhZQUJVNmFz?=
 =?utf-8?B?d3hPV3pjQi9VcU5wSDVUUFZ3Szc4amx6RUJ3WUdlNEtwNHh3ZkJWZTk1L2dP?=
 =?utf-8?B?QUpmZ2hjMmc2cUp4Rk5SU3NxQ3dzNmQ2b0hqZ0JBeDRDQ1BBY0hLOTF2enZV?=
 =?utf-8?B?Mkw1U1lFOG1xRUE2ZUZFUUN4K3V0cXk3RzFmRXJTQ09VMGFGZDFCUlAyVDAx?=
 =?utf-8?B?MTFUVGp1c2doYmxLaWlSVmhCN0VLRUsvK2lkWnM5N3JFWUVWUTdMbUNVbVJI?=
 =?utf-8?B?RDZ2VWxMZXFicEhiYk9EeDBNSjNERXBuRUlSVktnaUx0UmJTWFJDdWZBODc5?=
 =?utf-8?B?SHZUV3pZWi9waEQ4cVFmd0hvei9odmlaWHVlelArVlFwU2dldlZKcDh5UzNP?=
 =?utf-8?B?QndjMVFBeUYxRmZ6VjFUdHpTNWNvRE9qQXpFRncvSzJOQkZxRnUyWGRmdktQ?=
 =?utf-8?B?VlE4ZXhkSHN6QkpoOEtXckVtQWJ2QmpiclY0NUdwelJ0aDFrZ29SM04rVVNq?=
 =?utf-8?B?ajk3dDFUdHVOSXBucEZxQk1iV3g3ZnlFcGtQdEpRRUFqUzh4SHpJU3Rwb0pP?=
 =?utf-8?B?QmR1NkNxVGlpOG9RTmZZTnVuOHFmb2I2RXJlanN4Z2U1bVRiNDk0Yko1UFNv?=
 =?utf-8?B?czBXRHYreGZRNmVRU0Zud0dxb0pncC8yRktwN2dwMzhvRDU0VTZPSzdBWm5W?=
 =?utf-8?B?dGsyUFJyV1FkUXowK2I0d3Q1QmRINWFuRHdtY0tXaThQa3I0b1I1aTUwT1gw?=
 =?utf-8?B?elNCOXRteWxKZjZrWVJpS3RNMVNNR3ErdFRCRUZiTEVpVnZXcjV0SDlqQnJr?=
 =?utf-8?B?Y1h5RkREaWUyUXcrYnRNTnFvSEMxcVBtd1NUTXA2Z3B0WEVtaWpjUWRkZHR5?=
 =?utf-8?B?RHhFd2FrMWp3aUJFS2pvTitINERreGJnUnhYWjFtdmMzbDhacmdJL0ZqTk9O?=
 =?utf-8?B?NGhRMWw0dlBnTElFU1lvVUt5eCtoZStycCtvL0xqcUxYVWp3NVVXUG1xVmRy?=
 =?utf-8?B?cmRCR0ZMVi92VmR1UDRveFJYYUVHazh6cFZuU1lMazRURW5IcllNVUFGZnMy?=
 =?utf-8?B?QzZXRGJpL0tVenlQSHVHVVFXNHcrMG9Qelg2WnVOWG0rK1l0dzV3VVcza3lt?=
 =?utf-8?B?M0NQWjU5UnRJMVFMVllUQUJPNDZBb0pnMWQ0RnFBUEttQ01rcE82Q2drak5V?=
 =?utf-8?B?Q1JLTFV0b1NNOWhUUGJMTndmejA3NGJsWWUxVTZWSzlNdDVjS1NwVmM5NjFJ?=
 =?utf-8?B?MmZkVWZrQnA0dW4rMGZXNVFaRE96UDF5QkFJNE8vWk5kZXlQd3lZM0hMWGZV?=
 =?utf-8?B?R1VhM05hQS9qZFNzc1RjdUNkSkRMcnhWT1I5WWpOZlRxYXg3OEhyZjFwcWFH?=
 =?utf-8?B?Y1ZUMXQ2ZTBTVHZ2bHZXdDdvdzlJU0lQTnkzaVFqNWU1cVRpaEpXMG9Ha2Vv?=
 =?utf-8?B?NlY3TldFc1VNMDBtd21NRlRGT1JEYkdTOE44SWVOeEI3bElGcklsZGdwQUFV?=
 =?utf-8?B?aGxxekFpWi9nTHVqQmVnTzJqWDFCc295bVplT2R6eCtVOVBzVGJNUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 25d6a41c-3f2a-45c1-02a3-08df55484881
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 16:28:25.4964 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JeUliE2Wc2xs6zNSKkPLfAI1qiwKwpF5WHOdZ0wUBgia6ags3xTOP0CIRTPMypGJ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6096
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
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 17:02, Simona Vetter wrote:
> On Mon, Nov 30, 2026 at 03:26:53PM +0100, Christian König wrote:
...
>>>> Especially since this interface here allows to bypass all the extra security checks otherwise applied to such an action it should probably not be something allowed upstream.
>>>
>>> To recap. No security is bypassed, access happens as if GPU did the
>>> access. If the address is not in ppGTT, there's no access to it. So
>>> access given here is equal to access gained submitting a blitter copy
>>> command to copy the data using a context with the same ppGTT. Code
>>> comments were added to explain to eliminate Sashiko false positives.
>>>
>>> Unfortunately, we can't actually rely on the RCS/CCS/BCS engines
>>> making forward progress on current gen hardware as hardware may be
>>> stalled due to numerous pending page-faults. Especially when doing
>>> core dumps.
>>
>> Yes, I agree as well.
>>
>> The core point is that David Hildebrand just recently restricted the
>> vm_ops->access() rules which also results in more ttm_bo_access()
>> restrictions.
>>
>> The problem is now when you access the buffers from the GPU point of
>> view and using the HW/driver specific security rules instead then you
>> are bypassing all those SW checks again.
>>
>> I clearly see the use case as well why you want to do that, I'm just not
>> sure if core memory management people will also agree.
>>
>> Adding David Hildebrand to comment.
> 
> Since it took me a while to dig out what exact discussion this is
> referencing, here's the link:
> 
> https://lore.kernel.org/all/20261112-access_shite-v1-5-988a5c470db2@kernel.org/
> 
> I haven't dug into the entire thing entirely, but I think as long as
> drivers use the core remote-access helpers we should be fine, no matter
> how/what core-mm changes with the exact access rules. But alternatively
> just resolving the userptr range to the userspace address and letting the
> debugger do the access directly (with a syscall or proc files or whatever)
> should be equivalent.

The problem I see is what David has fixed is that the core helpers now uses the restrictions from the VMA and not the ones the device sees.

So for example it can happen that the debugger interface sees something read-only but the device can write to it.

As long as that is acceptable I have no problems with that in any way possible, but we at least AMD internally had the request to use HMM/GUP instead to bypass such checks and that is not ok I think.

I should probably work on communicating stuff like that better.

> Meaning, I don't think I have a horse in this race, just figured dropping
> the link would be good.

Thanks for that,
Christian.

> 
> Cheers, Sima
