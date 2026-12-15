Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF226606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:14:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=yJ8pra3M
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3CFCA10FF66;
	Tue, 15 Dec 2026 14:14:08 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010006.outbound.protection.outlook.com [52.101.85.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 822A910FF5F;
 Tue, 15 Dec 2026 14:14:02 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Sb4zaQjDbC9NiKYr4qcG2/psy5jZZv8FEAF3PqwSfxK4PTcl3QOzCFtP9dbdyb7mgfADgb61cSuDxQmZKTuPkYWIJYuGH4NJmYpTjS+f+Y26+1Ee+wFX/tWNKOx0WTOFgrPfJ2quIAcHsQ3sl9L1ITThRFP8AokHRKbpWMcz2RT6BdYL+5SDjhwW9tlKUz7jUDDzQhnzTyQ7FvZz2p4zG5FuCoka0/B/uIcFJyYGM2gXP1kK7lP0brXnWJkeBgBSZkXMuEGKGWN4cjRxUmTkDxrd7DjorS1GO+zAfu5mFnFtKavrIEsBNIVhxesYjApQzC3I/pYHhvp8TGFMsBKZjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LQra4weJQlkNMnLDq5fEdZf01pRxnM3QNjuXCuuGijQ=;
 b=SGHyyc3DFRcvdsEStX7GXZ/EnXMZESbZcaGzOsJiO4ZSE6On6qo6sW9EAEE2ake/ncIO+ay/coyGG1kTL9FBwQDJetlFHYDeFLkVLqO6TvoJeJ7VJsTMip3yI5A3taHHLdOK/GSSbbkuIk8auu/AHencI7rCXQbIsm9qqw/YSjrp50egwJ4Hdmvc6jcC6QfYXPM5rxFqFRZdnYr1nKbNe633d6k9J34JToYqC6LYnXLIpjMTkUcp0TXgVn1AesQkICr8mORD6BgcFUnkqmFAP1LcraA2T3qwC0hYL3R4eGKH64rhuBFdkAvBpMEmr+sg5unlQrSjQclqRrxyCHLadQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LQra4weJQlkNMnLDq5fEdZf01pRxnM3QNjuXCuuGijQ=;
 b=yJ8pra3MwOlMRymVMk74ckh47lxbxxmCJe88Op+hIgSjS2I5LPxkGT/F61jf5LEFT929SlvRKsRX0e5XPD8Fnxz/fq5YlV5iNdfPB/3gS/vSxC/q06WJstV51ix70JlqAUZ/YAXSH0iiXX/0rcsksXDpXzKKUhYxaO9b1rKZfK8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by CHBPR12MB419055.namprd12.prod.outlook.com (2603:10b6:610:40c::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Tue, 15 Dec
 2026 14:13:57 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0688.015; Tue, 15 Dec 2026
 14:13:56 +0000
Message-ID: <d59a150d-05f7-4d6b-ba3b-b13cb791b125@amd.com>
Date: Tue, 15 Dec 2026 15:13:50 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 14/20] drm/xe/eudebug: Add userptr vm pread/pwrite
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Simona Vetter <simona.vetter@ffwll.ch>
Cc: David Airlie <airlied@gmail.com>,
 Mika Kuoppala <mika.kuoppala@linux.intel.com>,
 intel-xe@lists.freedesktop.org, matthew.brost@intel.com,
 thomas.hellstrom@linux.intel.com, gustavo.sousa@intel.com,
 jan.maslak@intel.com, dominik.karol.piatkowski@intel.com,
 rodrigo.vivi@intel.com, andrzej.hajda@intel.com, matthew.auld@intel.com,
 maciej.patelczyk@intel.com, gwan-gyeong.mun@intel.com,
 michal.wajdeczko@intel.com, dri-devel@lists.freedesktop.org,
 Simona Vetter <simona@ffwll.ch>,
 Dominik Grzegorzek <dominik.grzegorzek@intel.com>
References: <20261109135549.4128280-1-mika.kuoppala@linux.intel.com>
 <20261109135549.4128280-15-mika.kuoppala@linux.intel.com>
 <e97d0efc-a6de-4060-be48-c2ca128461b1@amd.com>
 <179490363459.14567.17741084775869143840@jlahtine-mobl>
 <f97d7fe7-99a0-4a9b-bc43-5900f730c1c8@amd.com>
 <axgqFgwcrnPY1wmI@phenom.ffwll.local>
 <4e9fc0cd-9896-4e21-b497-ef1e44fc1bf5@amd.com>
 <65b9366e-77d0-487a-b89e-b25257314cc7@kernel.org>
 <10c269d2-1f7d-478d-9242-057b519debc4@amd.com>
 <179681627134.87011.16250073802184723229@jlahtine-mobl>
 <61f321b6-e156-467b-a3a6-e51093bd3331@kernel.org>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <61f321b6-e156-467b-a3a6-e51093bd3331@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR4P281CA0317.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:eb::10) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|CHBPR12MB419055:EE_
X-MS-Office365-Filtering-Correlation-Id: 58e23447-cddd-48f3-0526-08df5ab5a7ec
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|7416014|18002099003|22082099003|10067099003|261026121527099003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: DWOAMiwDmTYZX0k56u5FwdmoViWfoH40sSSbWvT+yQBQvw8TFb8dgdfhR0t1jvaeDmwOMFQw8hna9zZYs8NeoVuWO3Qx9jV7eg49Gq61CT6YBsvFtbaMxDnA0kyFYyD8TOwBP+O2p6ocO9BL4PetngGQmCJZ50TX0grx2puQkzdCGTKb0VFCQfLga7lgEPMRxigYQXsf9dliDrwSLpIhJeeXOj8F77tBTBqeT235PwkXjW2qbfnhNSZ1GeT0re0arAEekeGDJ6EZx116cupQajzABVSeaVOU9zy+xpVp47n78UzHfz4CydHzXWsUCIJaCwia39WjSAm9ejgw1Z+WhYY6DqQxoCM9+C8Bp5BRpI+Bz7UqDSsReegqlj58PRujCoG9RSpFCfVWBtvONTYp424ZQcjZtIA38SbEJqx1piEkPZKu/4y3Y6qM/4FbRa6cfRsoNVUtv+BVFlSTbTrMY7gXHJbAn/plMpVYC3EF6H3MCGE3Cn7FKRnvWBsixSa1nqi6uy997nAqLouwrXMceBlT5zX71Osn7xqBgAWPOkgokaT2f803FJ7Uu7WjnS1jCJoYsXLpQZk1ppjBl3C3HMvtKImBk8BH4DA0iEaRk2XSOwxlU1vsOPNzzykiq/ebeZNNsWTaPUgHGEpApTXaLX528g+AIHOxmxwtBbHfnsQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(7416014)(18002099003)(22082099003)(10067099003)(261026121527099003)(11063799006)(56012099006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?R0FqQ0p1dUNnYmpOd2cwWjN4RHJ1dXRyUXp0T2VPbkJMelI0UkljTUNmS0VH?=
 =?utf-8?B?dk9ndXB3THg2MEZlcnRnM29Fc1UyWndhUjhMNG5XbE9mNExUbG44Q3gvYlRB?=
 =?utf-8?B?UHNESHhWVGg0bE5IZDdjcGhJK21DODBFVGtURTJONFcrQjZ5UTZFQTNneUEy?=
 =?utf-8?B?aWIvZ3U1R0dtVzBtb3h2cTc3S2FsbmJTaDhtd25FVkxPQ2NTdjhydE8vMHNQ?=
 =?utf-8?B?Mi9aWExsb1lMd2p5dWFMd2IrczBFa1dwc2o1SEhoZnBjV2FuazVrTVF4MUQy?=
 =?utf-8?B?OUV2OTYxbHRsSVNKNzZYU090aWtsYWFlbldZWHQ5emhsRnFHbGVLRHVxVSts?=
 =?utf-8?B?ckVhbEpJdkJOVFRmVXlVRUJjQVZMVzcwRkVhSHpqM0J4dmE3RERMdEpWTzhJ?=
 =?utf-8?B?VTNWTHN4UmFLK2VHRFFUekUvMWVkbndsL0VJY1hVWFZNM2NoekFSUFpJYVMy?=
 =?utf-8?B?UzNXck1WdGM4L2JpRFJwbVI5aE0yazhDbzYwU29aamZ1RTA2eUt0ZVJ3azNK?=
 =?utf-8?B?bGtodEV3c2l3MGZwOWZQQkd6MytPUUFUVXZ5WnlzKzFxeDdPUGJrTmN4TG1L?=
 =?utf-8?B?MFAwanJsNGxrbklCNkgybXZGR1pNZHBLaVIzd09mcTVGRXF1c3c5KzNkQ203?=
 =?utf-8?B?OU5saDBEMUJoN1RKOGtBTmhtQ0dqd3hoWnM1aDRvQzhqUjQvSGdyQUo5VnQv?=
 =?utf-8?B?YlBuVWJiMkFTNUNnUWEwTDJSTFVGaDJuL3ZSUndtWTdzbHJNOUg1Ym5hbXFW?=
 =?utf-8?B?UjlxaXhkcSs4NUxVSS8xaGxJbFk5YW93NHFxU29hSG9CeUlDV1pvY3JEUldy?=
 =?utf-8?B?WVdUay9WUWhTM1lmVGF5b0dQSUd3NU4yd3pBU2svL1BCc2taUjM3dVZ0dzlE?=
 =?utf-8?B?SXRidlEwY3N1WFVuUGdrcm8rNXM3MWlCVG13R0dLUlpyVm9PVjU5elpBMzlh?=
 =?utf-8?B?YzdHQ0hLQk5Jd29lVm01ZnJNdVd6NjJLTml4dGVFL3krZXFmQmZsNmFCOEh6?=
 =?utf-8?B?aWJNZHdLZHJHNENpS1pwd3hjY1RjTGRiRENDRzJKdHROb3ZiUHIybktyT2NV?=
 =?utf-8?B?Y3NRY1J5bUFHd3g4T05CRDdPYXplanlha2hvOFZzQ1I1NENxdXhBWHQ3RDkr?=
 =?utf-8?B?MFhZRjY3d2luWnZzSElCZ1dDaURoUUZQUHlkZlJ2WUV4eDI5SExwZWM4N3Zu?=
 =?utf-8?B?R3dON25jZm5JMWM0aVJKRXY3Ry9zc3FYZy9XV2xoSjVsdk5kT1hwNlFmRFo2?=
 =?utf-8?B?QmtwVkR3T0JReVIyMi9YZmRzRUNqZlhEajh3eUxENkZMTit0eE9mTlZ6ZWNP?=
 =?utf-8?B?VUM3SHRBOXR3L2s0S1dXV2k5aTFXNUhhYTVobUlQc0trQjBwNS8xMEp6TTBQ?=
 =?utf-8?B?VnBIcEt0SkQ3amZYYlZSa0M2NGM3WW55cG11Q1FWUFlDeTRmWFZhYmJHWU5N?=
 =?utf-8?B?V081UktsTUpIbHNNeFZsMlV1Y2IzYkliVmtrdUVZTy9OeDYrM2Q2dE43ZG51?=
 =?utf-8?B?WmNIMHgyZG13a2QzRXliZW1BbFBLRUIzSlF2UE51bkpnc1B0M2N1djl4RXp1?=
 =?utf-8?B?ZTFuaVdSQW53QVZrUVlWYmRqY050eS9CTXEvakpCb1dTWGNMVEZZN0N4Zmxz?=
 =?utf-8?B?WUUrWkRZcWNIU3BrbGVUejhvZTFYK3BtV1dyQ2IyUEw0SFhWZDR6MU13ajFm?=
 =?utf-8?B?R0IyaUc5Tm9lSXJmMjJ1UXZMZVl0NzNSTmlUK3U5NlZsU29HQU1IZEtRU3FP?=
 =?utf-8?B?TVQ3dFNmL3R6aTBHRFRCcnV4cWpwV2hoSHB0TXluQ3hCczlyV3dQZWJXc1Y1?=
 =?utf-8?B?a1FNZjJSbmRuYWdQZ3F5MDFZU1V3d1lHdkhRUVJRY2dIaE4vRlBIV3VVaXQr?=
 =?utf-8?B?YkhYME9aQXgydDMxdlRCeCtKSTlEVVhTenhnTHhUc3o5MVdaNTBqK3hMRW1U?=
 =?utf-8?B?Nzl1UDc4YWNxSzMrc0F5Y2t2OG5CYlY4R1hBQWl1NngxSWxhTFpCMkg2amJy?=
 =?utf-8?B?QWVYczl1T3o0bVZvS2tySGZrYm5ieEZtYXZBQkFQWUljb0cxaW5tWUxIdysv?=
 =?utf-8?B?VkJwbjJvbXZPdzQzQVBTVmJ4RmdWb1JXR1QvdU1USmc4bldTY3NrbmFleXRV?=
 =?utf-8?B?VEZReHJBWjVqdGV2aXB4dXoxejdIQU9KUUlLYXZCSnNEdExqVFhLMGNKenVn?=
 =?utf-8?B?NEZOV0oyTVUrT05ha1ZKeDhIWHcreXY4cU9odFR5dzV0ZEt0bmM2aUZ1clVk?=
 =?utf-8?B?Vm15WUZ1ZGJ1V0REeUJhOS9qb3NVOVE0TzZiMXRTUjQyZ2FtTEVpRVZuZ3V0?=
 =?utf-8?Q?Rgnf2pImddPpMiYqby?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 58e23447-cddd-48f3-0526-08df5ab5a7ec
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:13:56.6633 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: X8nK0hY+ZjfdyzCo3MJ29QgRx5rUzfQVAdmCWtuMwJ28wq+pFcmpWlEficCLwv+2
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHBPR12MB419055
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 11:34, David Hildenbrand (Arm) wrote:
> On 12/9/26 12:37, Joonas Lahtinen wrote:
>> Quoting Christian König (2026-12-09 11:05:17)
>>> On 12/8/26 17:37, David Hildenbrand (Arm) wrote:
>>>>
>>>> Yeah, but that's usually a setup error.
>>>
>>> Unfortunately not, for an acceleration/GPU debugger some of those are actually a perfectly valid use case.
>>>
>>> For example shaders and IBs are often made read-only by the application after compiling is done to catch accidentally modifying them. But debuggers still want to poke break points into them.
> 
> Really, if the user (through the mmao'ed file) doesn't have write permission
> then no write should be performed on behalf of the user.
> 
> What you are describing is what MAP_PRIVATE is for: just like debuggers not
> modifying your read-only bash executable when you intend to debug bash.
> 
> There is simply no scenario where writing to a read-only file is valid. It just
> doesn't make any sense, and that's not how it works anywhere else in MM.

Which I completely agree with.

> "catch accidentally modifying them" and "debuggers still want to poke break
> points into them" just isn't possible unless you support some form of
> MAP_PRIVATE where we do exactly that: not modify the actual file but some
> private temporary copy.
MAP_PRIVATE just doesn't make any sense at all with MMIO mappings provided by drivers and neither do ignoring that an user process doesn't have write permission to a VMA.

If I'm not completely mistaken debugger/profiler people just need to give up the idea to not interact with the debugged application. That concept simply doesn't work for all use cases.

Regards,
Christian.
