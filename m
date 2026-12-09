Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 662EF606A330
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 09:05:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=D8nCXF+4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BCBD0112075;
	Wed,  9 Dec 2026 09:05:38 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013035.outbound.protection.outlook.com
 [40.107.201.35])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5364A10E664;
 Wed,  9 Dec 2026 09:05:32 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yjBbeJ2caw3deu+OmBWMfIZdgV5g1EEZXVWG30luS1RRImy7ehNAQcU+8V9M5svHUTFq+QsaP3x7o2I7/o1X/dL1q3+EgsmFgZ9ZWo2yg6TafzBaQSX7Hk1xxWCrCrpMUez/NYUETTUy7pzHoT0kY9zjLqr+VaWY3VE/IKOwkZiKMkHAbh9fN3fSt3te/oCia5U0hhzSI61s0LKNYpSi2upKSLsGhJL7b7P5Ks4fm2uTm+BaeaypAU7SR4bx5PhKs/hakQ3DYoNX2GUPFkeuezOLNKXin6RITgmk2Zoei7fFhdLWH4lJ6OXvrrzBamV5obDIf5XMHY+RtI5jPAG53Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0ab6naadn3/aYWulBCc5SjTRzmGKeVR7DgTYrNz+uy4=;
 b=dL09XWjyCsc60PJTPNmg3H/t5v9gjU+zOk0AVxO9bVTh7OD5bC9lIgJi3MQtQFJUVcUHdNE9r1qhBUPQCgUphw0sTWs6I9k8qQNntANxbnqzHZGoKPoC+sU8D/ll65TBed//44CLAf/lrt1UGXA4cwRKBeUz07v1fe3cnof3UY6dtUktK1iH6AElyk5tTp05ter4QFNHQ9OzlGjN2ZfL6LpFZxkjD31AiiGDOScsjefwLkSpvtwx9YrzEXnmBm32OtYtdairwljHu6YcZ9nlLJOdNUtblwLIRBBck2JMTJpOiL0X1kcr7mtGinomQ/Nep3OWENf0q/zZQAxjg6wWTQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0ab6naadn3/aYWulBCc5SjTRzmGKeVR7DgTYrNz+uy4=;
 b=D8nCXF+4s5JxnJGbfmJbowltTM9MAe11p54cyDDfg0oxq6jvVnaWp3ESTIMwfE2PdgxWIxkQnNeFypiNvPfjse5aw2Q6Y5N030Y8fOZhjPoqt4eSOLal7EBX96CLcHm55TmOD3bwP8LuhmR1yZiW42PRsmafJYFBS/Umj7Yog+M=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by SN7PR12MB8435.namprd12.prod.outlook.com (2603:10b6:806:2e2::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 09:05:24 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%3]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 09:05:23 +0000
Message-ID: <10c269d2-1f7d-478d-9242-057b519debc4@amd.com>
Date: Wed, 9 Dec 2026 10:05:17 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 14/20] drm/xe/eudebug: Add userptr vm pread/pwrite
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Simona Vetter <simona.vetter@ffwll.ch>
Cc: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 David Airlie <airlied@gmail.com>,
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
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <65b9366e-77d0-487a-b89e-b25257314cc7@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR4P281CA0092.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:cb::13) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|SN7PR12MB8435:EE_
X-MS-Office365-Filtering-Correlation-Id: 606d285b-f05f-4cb3-c451-08df55d38ebd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|23010399003|366016|376014|1800799024|4143699003|11063799006|261021121427099003|261009223027099003|3023799007|22082099003|18002099003|261102123227099003|56012099006|261022105027099003|261022075727099003|261026121527099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: tj6j/enUOhLr2yHMkil1WPD2O/kAv3qQhUDghyRTxBbbi1ARnhnbB0wjT1JQVTF3MAFmipQlAqlie0jXJmzbI4xTebIHkxxnfRe44XDhPFcCt5X9etNw2cVTDZCm+7HquU8HOB85yUC4X++2mmfs9qPABEOdPxus6t9lytjxGuBgFDcWmteRzR5k65AzV1VVv+FzLvUYbGXlBairwn4gJp2a/xH19d4GP4jKiWtQSLvrjuAaWRdJ10pp2SVbeQuMyEouFu3HA5dhC3cmqPcVAD0MBjBkkvOGmyf/QZmmaJ6NzPmZW6o0BJ8U0rOGmHdimLqUmcTtzUf5QNgbea2WPngbtiwM1Q6FwORUaqWVua46ZtdTqKH4J6ZfT3o2KhlrvIkkhY1mw8OIywctB7M7CyYAxtti8HkqpZ3hrf6WZsgGeEHbbEm6IAKaH9LMsx0DWcZPfAZ8ppnH7ROVoyjA7aNcEf0xS6KtDGzOTdO1TPiAbRYfMRKxBEzH9IP1IMvSAyDq4HAz/TkT+G0RMSDJNWSTgrYmfSil9fD2gr8U38TPQAjL1GTu8ojuL0/CP1By08/bSam3aJ8rR8QQMa/wZcWXCx1FC2my1Z9Ow6EEmgfTsRo0Amji6Uk/gN2KF4YN
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(23010399003)(366016)(376014)(1800799024)(4143699003)(11063799006)(261021121427099003)(261009223027099003)(3023799007)(22082099003)(18002099003)(261102123227099003)(56012099006)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?d0xGeDJVRmdCU0VrWUtOTXlQcDBrN3I3QXBRcHNUKzE0eUNTY1pva0l5QXdR?=
 =?utf-8?B?Tld3MW1pK09ONWJ1RnBqQlAraURJOFlDT0xnaDVhZ055NXNnVTAyenFBYnVv?=
 =?utf-8?B?MTRiUmsrc0dMTEdBY1daNllXNlBKWkJoY1NiL1ExV09WRHFZOUVIczhWVit0?=
 =?utf-8?B?eXhMOUZXWUlPaHh6QzdqN2x4eUl4V3FtR0UvZFpTTCthbEJ5cWFPa3RyOUlw?=
 =?utf-8?B?QUdQSUVGMTJUbEEvUnRvelNvNzFUNDJvZkZ6M0ZQN2VpTStuYnJnVmcwbE0x?=
 =?utf-8?B?Vm9YNnpCQ09vM1JMMVZMVjExaldBdHp6ZnhkaVZDMFdhKzlQZi9KWTNrN0l6?=
 =?utf-8?B?Q1hObW1hWUNkRHZWZ1A5ZFZyMXJHcnQvdVVpd3YrYWNha0dtUnNoK29nMWdj?=
 =?utf-8?B?VjluQUs2R0Nma2dXVVRCWWpwcHBvQld2MDNSK3pscDlaYXZHUjAxV0NFUTcv?=
 =?utf-8?B?ekZFR09KRkZ2Q2dKd1NoTGtSNG9uYUhlUGtxUkZ1a3hYaUJnWVF2RUJTMXkv?=
 =?utf-8?B?RU9FOG14OW9Ha1orWFRZdXFnUzhUOUovYlUzV2xtQ3ljSzJZYTYzVEEvSTdE?=
 =?utf-8?B?UVB3U1YwSXFEak1LMVVzdmZqT1ZRZk1CaS9heWgvNjNwb0FhNm9PQXJjMk5J?=
 =?utf-8?B?OGNDVklObWhIeHVVTFhONkZtMG5JWEVzQ3FUNER5amFZQjlWVVRVa29ZRk5G?=
 =?utf-8?B?QTVpemxaRVRjancvWGlCVmVMWXl4RWpSLzZuaVFpckJBVW1LMjdUOU0yRjZn?=
 =?utf-8?B?VzlubmFLODNrclo4M0M0ZVQ0cGhTdnh6Z2haa0p6Sm05MlJGU1hRTWJIV2pR?=
 =?utf-8?B?OFFxL1NmR1RYOENjcDZTWDQ0bnBMeVFjcXBQZStXakxneE9KcVRRSmxSQUpU?=
 =?utf-8?B?eFhCQ2xYZk5TajF1YTFNUTRoM09kYlNrUFpxa2NRK0FyUnhzT0xvMFdZM2FP?=
 =?utf-8?B?K2h3V2tFWGFJMmY3dEw5eTJWcWgxMllLNDJKbm8vcllVM3J6VnZxcVVPSHFl?=
 =?utf-8?B?UmF0dmFia21zYzlDaEZlNklwZFRzOUNDWGVxS1FTWndOcnFuUEhIY3hQd09T?=
 =?utf-8?B?ZnhrNVB4MzIweVdVcFBpdHdsdXJjODZUK0Nwb1FDSm5JLzdUZDVaVDJWd3Aw?=
 =?utf-8?B?OG8wUmxxSnU1YUdSd2dpeHBXQmVsTkRoczBNTngrd1hRSmltaFRnWXFLZUpK?=
 =?utf-8?B?MHRNeHpiNlFIVnhYU09vZUowUjF2WGFhNDdSSE8yeVB4UkgwZml0alRURWJC?=
 =?utf-8?B?OGdUNUkvb2c3WCtyZGhKL0Q5dGxySEc4am9hS0pkZUJuSE4wc0d2UmgyelNI?=
 =?utf-8?B?UTg2Y0xGb0ptRlI2ZTVxNlorRGFhWlZZVXJVdnVWMllLckFzSXpPUC93elRU?=
 =?utf-8?B?eXE2UUFxZmp0NDF4elpYRG5HbkdpblRZLzJlVE0vUkh0RkVieTF2K3pKdjl6?=
 =?utf-8?B?a2R1TXR5c1NpeDJWUldzRkNiUVEwSEVFMDRZd2t3VnhnaEoySTZWWm9COWpL?=
 =?utf-8?B?dnhRK0doeCt0dDNEUXBiYzlSdVR5Yy92R2NZQ094bER2SmVTWHBiMFZUcm1n?=
 =?utf-8?B?Vk44TU1TRkh5TXAvMWZ4eTJFRXZqSVh0enNKOUUzRU5NbGFuajFaRHI3VGFj?=
 =?utf-8?B?ODhXZUxhTTdrdjhOVDNGVlVOUjFPdFRCSFJTZ2lVYml3dXBtN0l1bk9PRGhL?=
 =?utf-8?B?WGF4QjdIbE9yQWJBOUxid0hyQnBGekE0Tk1kWDFiT0Y2L1ZDU2lBdGJ0aFpt?=
 =?utf-8?B?dTQyWTIrK0hxTmZod3RQZkxjUWdYTGE5RG1BSkZPenBlZkVXMXZHSEtkMitq?=
 =?utf-8?B?aHlGVVhPOUcwdWk4enYreCt6dXc2S1ltUUpnMzBoQjlhOEdyRkJYUVU3ODFZ?=
 =?utf-8?B?RmRtWWFKZUpXa0E3d2JNbEpNZjVJQVdZY3dKekZvMy9hczBKMGozZDRkSDcy?=
 =?utf-8?B?RS96RVVrWlN6OG16ZDEyOXdRcFBYQ29DUGNYUlg2QXFJN2hVMFdoMXZFVE9z?=
 =?utf-8?B?Wi9rdmJCTjZKV3hKMXg2aE5vcG1qTHNacU5WQzg3dm82VDZvQmZ2RjVyamdj?=
 =?utf-8?B?bEZoOU4zZ1ovbUpSR2FtUlZ0U0thdUwxWGJXWUFoVEhTSVJWNUFSK1Flengr?=
 =?utf-8?B?Qnc3Q05NeU1HajRZWWJrUjRZdDJaS2E2ZU5LVVBReFdIaFJQekJSSHBmMzl2?=
 =?utf-8?B?SHBZTUo3eTdZeHJSOEFjUkxXbzI5QklJdzZySU4xVTZvbUMzVFZNVGUzc3BD?=
 =?utf-8?B?QzVPdU9YNUg2MmdTOFp6MjQ4aTJaQlEzTDVwRFZvdDFnWXgvVC95OTVmQkY1?=
 =?utf-8?Q?JAu1Bz3JlM5mfa4Xcc?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 606d285b-f05f-4cb3-c451-08df55d38ebd
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 09:05:23.4894 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UMZL+/LLbiiTM8xS9MsZcPuRKMbWizV+tCgNpQgwUKvwq2lvgRP8Va3k5rQ68Ndf
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB8435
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
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 17:37, David Hildenbrand (Arm) wrote:
> On 12/8/26 17:28, Christian König wrote:
>> On 12/8/26 17:02, Simona Vetter wrote:
>>> On Mon, Nov 30, 2026 at 03:26:53PM +0100, Christian König wrote:
>> ...
>>>>
>>>> Yes, I agree as well.
>>>>
>>>> The core point is that David Hildebrand just recently restricted the
>>>> vm_ops->access() rules which also results in more ttm_bo_access()
>>>> restrictions.
>>>>
>>>> The problem is now when you access the buffers from the GPU point of
>>>> view and using the HW/driver specific security rules instead then you
>>>> are bypassing all those SW checks again.
>>>>
>>>> I clearly see the use case as well why you want to do that, I'm just not
>>>> sure if core memory management people will also agree.
>>>>
>>>> Adding David Hildebrand to comment.
>>>
>>> Since it took me a while to dig out what exact discussion this is
>>> referencing, here's the link:
>>>
>>> https://lore.kernel.org/all/20261112-access_shite-v1-5-988a5c470db2@kernel.org/
>>>
>>> I haven't dug into the entire thing entirely, but I think as long as
>>> drivers use the core remote-access helpers we should be fine, no matter
>>> how/what core-mm changes with the exact access rules. But alternatively
>>> just resolving the userptr range to the userspace address and letting the
>>> debugger do the access directly (with a syscall or proc files or whatever)
>>> should be equivalent.
>>
>> The problem I see is what David has fixed is that the core helpers now uses the restrictions from the VMA and not the ones the device sees.
>>
>> So for example it can happen that the debugger interface sees something read-only but the device can write to it.
> 
> Yeah, but that's usually a setup error.

Unfortunately not, for an acceleration/GPU debugger some of those are actually a perfectly valid use case.

For example shaders and IBs are often made read-only by the application after compiling is done to catch accidentally modifying them. But debuggers still want to poke break points into them.

The same is true for fence, end of pipe events etc... those are read only by the application and written by the HW, but a debugger want to circumvent that to make it look like the HW has finished some processing for example.

> If your process does not have permissions to write, then the debugger through
> your process does not have permission to write.
> 
> I'm hoping we won't have to hack around that.

Agree completely.

We already have uAPI like pidfd_getfd()/mmap() which can be used by a debugger to avoid read-only restrictions applications made to a VMA in a clean and secure way.

It's just that I've now heard the argument from multiple directions that debugger people don't want to have a pthread dependency and when the HW can write to some resource the debugger should be allowed to do so as well without checking additional limitations. At least for AMD I will systematically push back on that because it just adds hacks.

Regards,
Christian.
