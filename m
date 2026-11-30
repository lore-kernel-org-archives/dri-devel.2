Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ABCF606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 14:27:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=UcAXwCTd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B00AD10F0E0;
	Mon, 30 Nov 2026 14:27:13 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012051.outbound.protection.outlook.com [52.101.48.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A138B10E878;
 Mon, 30 Nov 2026 14:27:06 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nU5nuCAey9iv/K36PKXh4IpqWqF0Bmw3yfuj8CWQssOs0bGv4Zapt+A5//XOJoN0//zr42zgYtoXh2xr31QxihngrFut3XsbvSZ6WwUgAvoX4WExL2Mx7cinM6/3jHriA+fZbwGUy3QbS1G3IKxaZoZC7xHZi9Y4unskwX5hwh9HMbfiA67R9NRVRrSSTvEgr/aVCFGhaOU2exb39P+lXs5Ls1/hqbHyZ0uTNotJm8JRkpMu2CTX6RWVx7aG3jnmex2SQx7wyLCSwAudTGNHNgubPIMj8LIIEQaH3/yn6jcckra6A8Q21EXtfmxECdAs1sHZ506OvlecbhuEkiEi3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OmzcFgBik0kFl09CctWagN6540/d8kOF/ZEYzI6Q2mg=;
 b=GLVXDZ11lp87jTbm+s/wM11GRI60lviktBEfP3dM66eLNnNNIHhfx0sExHodxNPffcUg3wTd4BP2dTqVTwkLg6x4cI9R2I4NCrEPuRYlKdjYkRfpJLJZ/hGd9vYjAy0yinps54QmCGb4NpWejQgEYEIes1wA9sS0jaWg1m7qNJ9axpCKk6/RwX1lAqiE8nVMG6xf0R4PPtk+MIEJX++Eqv7K0xwLdebaAY1W7kJdkdv4RrKD72oFeEV6jOZ4KQGkaClTwYUeBHw/yDkbo1bJT2UFzFpTxgJCPcEEZd4F5UuglfYFX32jeFX7RL+UuiltXliwnFgp/SjGA3eF/WXqow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OmzcFgBik0kFl09CctWagN6540/d8kOF/ZEYzI6Q2mg=;
 b=UcAXwCTd/dUHA3HIBEUCmB8IVo0aGe335oHR3uGaglxJnoI/2SPdOsidN7p9ZWqZDoknx/8N6KFgmnOkoOXA83etzF2Nf2S1MYBF9fe9KxuYdKnvPZi8xtDjMSAegBi3xlk5/6n5GRd21FGv6wnGPObbadOrYeeiRwwVaUakvUs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by SN7PR12MB7370.namprd12.prod.outlook.com (2603:10b6:806:299::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 14:27:02 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%3]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 14:27:02 +0000
Message-ID: <f97d7fe7-99a0-4a9b-bc43-5900f730c1c8@amd.com>
Date: Mon, 30 Nov 2026 15:26:53 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 14/20] drm/xe/eudebug: Add userptr vm pread/pwrite
To: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 David Airlie <airlied@gmail.com>,
 Mika Kuoppala <mika.kuoppala@linux.intel.com>,
 intel-xe@lists.freedesktop.org, David Hildenbrand <david@kernel.org>
Cc: simona.vetter@ffwll.ch, matthew.brost@intel.com,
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
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <179490363459.14567.17741084775869143840@jlahtine-mobl>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR0P281CA0212.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:ac::11) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|SN7PR12MB7370:EE_
X-MS-Office365-Filtering-Correlation-Id: c218b2f1-d4ea-43e9-c85f-08df4eee0002
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|7416014|376014|4143699003|6133799003|18002099003|22082099003|3023799007|10067099003|5023799004|11063799006|56012099006|261102123227099003|261028144727099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: 60C3AZIqGRGnDFOduu72/+GRCPPsWvWkb0tLwMiaMa59CqfND5S339iBoRlhBg0h5kb+tBqpfetCC5cWD03mWexnl7Z5hH2sSIkHzYvpmFT3zp7yqJ/SCU2JGducylZnLrsdPIOogz/uPPfnaZlNN7tzt47ORlZjPv/MdnRxGC0d+1sLF5pKFR/8dXqsq1OSzKXugL6+rBK6gEx7PFVCZG1l2emGB8j8BY5wREZaeDx7mlSzGUe9q9INWQJuq39W69NX+7YCconQgLOHGdQvP+Xi7HWbfptlSbewofKfTAZYy1Aqduok7zFnEYpQSXMsOVkrfagSBUDVI83rlDpNuvI1J2MBvKTmdB/cN4fdlcHeJL0qho2ftxAnUkZuM5tmPSYkzmpDL9eaE61i1E+MLIeVpOw3Uxi6zTV6wbyANDb9kVW2m3f43Z1yb8W+WULoSQuyA6CvGwPCppzu3GH8bGh8sfIAb26Ly/tMnc9wRvT0XvNUyB6KME23zkKjDAV7jFG+u/lGt6+pG4MDq6/48/eEJ7GR/k/VkhWQBYQ1BUeGcZxX5Tpj5K3TCr7mvkWstVuCmi2VF71Zl74+mHPGvHMaatzMeVW3ZswIUYRc4f/nBzh8iq260PMLbUorpLqP
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(7416014)(376014)(4143699003)(6133799003)(18002099003)(22082099003)(3023799007)(10067099003)(5023799004)(11063799006)(56012099006)(261102123227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?U2xiT2F0N2RWYm15b0RsWWwyQ2RQeXF4Y0p3T3ZDTmNFY3ZYWTYzSFFpbTkx?=
 =?utf-8?B?cWJ4cHFPQWhkWnlUQTVYZlRhaWRPWlBFcXV1elU3c05ibXVSTmFDMzJRT2lk?=
 =?utf-8?B?UzFKOHV5UFpDTW13UXNzangwaUxyVG1VdGg4MjJ3clhxZlVnN1JuQVNZMC9a?=
 =?utf-8?B?Y1FGWmgxYnl0V0dwWVJMV1p3VVQzTGF6RnMwLzdWbWdHT0dLMitlSElpb1h5?=
 =?utf-8?B?VkZsMWR6aGxXRmttd2lQZ3daSE9waHFKMUVsQi9OZmlnaTRwN05ldFJ0L0c4?=
 =?utf-8?B?SkhsUkZIU0RrNnJyM1FVVzdaQVJhdGQ2TU1MQmp3Tm11Z2diQm1MY1IvR0h2?=
 =?utf-8?B?RjRuM0pTQ0tLYm94Z3BJaDZDUVFBdnJxNnQ4RGpQbXpGcUZNcHBwZTJBcU5I?=
 =?utf-8?B?YzB1aHNvbHpEK1N5NTlPY3pJU2NBK3VmR0hLWWJuSmNidkdrSEppTjdwNlUz?=
 =?utf-8?B?Y0tHUW1rUGxTYURvSWZaakZEQmJFSFpra1F3Q3pUdGlpUEJwVk1MYnhlZzZE?=
 =?utf-8?B?TXFDV0Q0S29FSFRpZHkwbFNaMWNhcXBFQk1LaXV0V3dWYkZTYkNsWlA4ODZN?=
 =?utf-8?B?K2xxK1BhdlBxYVh3L3NrU2lZUW1OMTU3TEwyMS9RM2VlYXphTlNLN0VMZGRD?=
 =?utf-8?B?aFJTRmR3eGw4d0Y0WkJsMm8xZUhBRUZmQ0N3SkwzZFNiTEZkWUlHYVpUcmVw?=
 =?utf-8?B?TllacDRmbHVETG9Ub0ZmcVphTlI4Q245eW1WWmRyT1l0R0kyUTVEYlRMTHg0?=
 =?utf-8?B?NjVNZlNBT0tNcCtxSTlINnpKdDdtVVJiOGt4V0p1RzQ2RzgyVi9KY2tHV1Mz?=
 =?utf-8?B?Z0tySW1MamEycXZMMkVkZU9LNHd3ek1WNmxua2k4NWNFLzk1dlhJUjg0YU9N?=
 =?utf-8?B?bU91Vy9mZ0p3akZhaHJwenR1RUNML1M1U3RDN041bGpxUDJKTHdReXc4NXEx?=
 =?utf-8?B?TTlQaXhOYmdGR25HalpZWVlJZ0tsMnNOb2k5WTl2KzdhTUd0QnpKWTMwSnNC?=
 =?utf-8?B?MHVvSkFQTTdQUlJ4OERCUUdYUlh0N2tZWjV2a21JcEZ6Q0QyQUJhZ0drQngz?=
 =?utf-8?B?RHNYYWhJVXpiK2k0RmgwRzZFVHJtek9aZjVMWGt5WEdPUWpMVlJibnZYQ3dW?=
 =?utf-8?B?YS9vdkVrcGoxZEJYbWhlNHFmOTNGUzZaZUFPVjlCVzVWZVFNZzZkWVluYnkw?=
 =?utf-8?B?cXg3ZjFsaFA3dEtxUHIyc04xbms0YUFtdTRhalg3NmVLZmt3eEJUUmtlVGVl?=
 =?utf-8?B?Um9aR0hia3hkUEhkU2V1MHZ2ZGxURWttdEtpWUpCNE9uT2wyc0R6V25LK2pI?=
 =?utf-8?B?bEU0M3Q4dkpSODFQT0lEMUxyNnROL203TytTRC93MnBuY2h1Q1V3dEY2OUJw?=
 =?utf-8?B?Skx1M3o4a2l4a2MraG5NYVAyQ0dTbkxkbHRwbzV1dzZOZGhiQS9mMXlmMUcw?=
 =?utf-8?B?SUc1N0VaOEhoY1ozUWZScStibmxvQlVKd201OEZuWXVYSWZlTDBCNUZ1UzVQ?=
 =?utf-8?B?TnczbldYaTBpV1d6T2wrMEI5YXdEVzJweFNmU2FodXdNNVFBMTFHL1FkS3hE?=
 =?utf-8?B?b0ZCQ3JEbWpVS05id3hQcTZUSnFyM3htckNpNlFhK09Za0t2cmZZSU5GV2FV?=
 =?utf-8?B?clZ2cy9vMm5vOFZCVGtORDZBLzFNQWFXRkJDWTZERjY5SG05bzVmTGNtaUE1?=
 =?utf-8?B?STZFbGFsMEp1TlpKK2FHL0dKS2ZQVnVpT3lWQ2VKUnZVbER5aWFucVFyNU1I?=
 =?utf-8?B?SXBpN3ZDTkpzRUpxK2IwZWVyZWhHYlMvdVlwUGdDR29XQ09GM2VqUkV5NkhS?=
 =?utf-8?B?bmdSK3kxTUZzRUdTQkZsYmZPU1NoV0NlS0JnMEJHT0RGcDNvVVhSZFZ5bjdZ?=
 =?utf-8?B?NEgrZzZ2OFBXZlZVNzJlYlpaTlBqd3NSdmNkMmZFL2RvOFdPcVYyVitFK3Nj?=
 =?utf-8?B?eDRyNE0wQjhnRTE4cE5nM1k3YktLS2VnVVV2SStmc3lOckh2bU4zYUwxRXFE?=
 =?utf-8?B?dkdoT2V6ZXR1QmcrMWdZN09GT09PUXlpV05BMUZhYWh2TEtxUVBrS2E4M2l2?=
 =?utf-8?B?U0ljd2kvdEVhMmhCNURsM0RyWVN3bG9BWFI1NkFvckUrQnlGSlNzT2dxZWlq?=
 =?utf-8?B?VHhYVkNQa29USUJvVE82cElUVnVmSTF4ZkltdkVna3oyVmFhalFYV1FyaVgy?=
 =?utf-8?B?djZYSlk1dlU5Q1ViVWRvTTkwdFVHa0drM2RSLzFxbGV1YjdYTk9xNXhxUjhQ?=
 =?utf-8?B?aEtUbGRLaVE3dHFlQTczSHBzV0RWVDhOMHJFYWtLamZOb1gvNVFzS1FxNWhZ?=
 =?utf-8?Q?YQpo3a4vQVI9s3ilLW?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c218b2f1-d4ea-43e9-c85f-08df4eee0002
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 14:27:02.2884 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VMkEpD8vAo0mdN9aDkUrcUKXxNpwtBE/hcdZXU3thYEXvpzdlWDBtI/y7CCZ+QAa
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7370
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Joonas,

On 11/17/26 09:20, Joonas Lahtinen wrote:
> Quoting Christian König (2026-11-16 15:17:02)
>> On 11/9/26 14:55, Mika Kuoppala wrote:
>>> Implement debugger vm access for userptrs.
>>>
>>> When bind is done, take a ref to the current task so that
>>> we know from which vm the address was bound. Then during
>>> debugger pread/pwrite we use this target task as
>>> parameter to access the debuggee vm with access_process_vm().
>>>
>>> This is based on suggestions from Simona, Thomas and Joonas.
>>
>> At AMD we had a legthly discussion if such an interface would be necessary for AMDs debugger interface and came to the conclusion that it is *NOT* a good idea to have this.
> 
> I'd like to refer to our 2024 December discussion on review of v3 of
> this series[1].
> 
> Quoting myself from the end:
> 
> 	"It seems like the peek/poke access to userptr is the big remaining open
> 	where opinions differ, so maybe we should first focus on aligning on it.
> 	It impacts both core dumping and interactive debugging."
> 
> Then from same series review, we took Sima's suggestions[2] to be
> implemented. About one year later in 2025 December we got your
> review comments[3] for series v6:
> 
> 	"But from a ten mile high view it looks sane to me now."
> 
> And quoting myself:
> 
> 	"Understandable and thanks for the high level check, we'll continue with the
> 	current direction then."
> 
> So given v4 (which you gave above "looks sane to me" included pretty much
> exactly this patch [4], I'm bit surprised to be starting to reiterate what
> feels like our discussion from [1].
> 
> I'm hoping we can agree to a disagree here. ROCm maybe doesn't need
> interface like this due to requirement of ptrace_attach(), GPU address
> == CPU address and no kernel initiated core dumps. We want to avoid
> those limitations in our architecture as discussed in [1].
> 
> After you very much seemed to agree in the direction on [3], we've
> spent 2 years incrementally addressing all the other comments in 7 new
> series versions. Thus I'm not really a big fan of reiterating the original
> discussion, so excuse me for being bit irritated here.

I'm mostly just explaining our AMD internal discussion results with our debugger people where we found after a lot of arguing that ptrace_attach() can be avoided even without adding complicated new interfaces.

>> process_vm_readv() and process_vm_writev() interfaces already allow a debugger to access userptr resources completely without the need of PTRACE_ATTACH.
> 
> That is correct. However as discussed earlier the access implemented
> here is for reading memory from ppGTT, not the CPU address space. For
> readv/writev userspace driver would have to maintain all ppGTT layouts
> in CPU address space and that'll simply not fit as discussed in [1]
> amongst the other reasons.

Yes, that argument came up before as well. I kind of agree with that, but I think that this is not the point. See below for more explanation.

> This exact same access will be needed when doing core dumps and capturing
> the ppGTT contents during crash by kernel, when there is no GDB involved.
> I don't see any value in diverging the memory access path for interactive
> debug and core dumps.
> 
> I don't know if ROCm has plans for supporting core dumps without GDB
> involved, but we definitely want to have that ability. And in [1] we
> seemed to agree on the usefulness.
> 
>> Especially since this interface here allows to bypass all the extra security checks otherwise applied to such an action it should probably not be something allowed upstream.
> 
> To recap. No security is bypassed, access happens as if GPU did the
> access. If the address is not in ppGTT, there's no access to it. So
> access given here is equal to access gained submitting a blitter copy
> command to copy the data using a context with the same ppGTT. Code
> comments were added to explain to eliminate Sashiko false positives.
> 
> Unfortunately, we can't actually rely on the RCS/CCS/BCS engines
> making forward progress on current gen hardware as hardware may be
> stalled due to numerous pending page-faults. Especially when doing
> core dumps.

Yes, I agree as well.

The core point is that David Hildebrand just recently restricted the vm_ops->access() rules which also results in more ttm_bo_access() restrictions.

The problem is now when you access the buffers from the GPU point of view and using the HW/driver specific security rules instead then you are bypassing all those SW checks again.

I clearly see the use case as well why you want to do that, I'm just not sure if core memory management people will also agree.

Adding David Hildebrand to comment.

Regards,
Christian.

> 
> Regards, Joonas
> 
> [1] https://lore.kernel.org/intel-xe/173392197322.40386.12252741494998606453@jlahtine-mobl.ger.corp.intel.com/
> [2] https://lore.kernel.org/intel-xe/Z1q3F81k2TkUzKW7@phenom.ffwll.local/
> [3] https://lore.kernel.org/intel-xe/176520185138.24350.8954844301177099832@jlahtine-mobl/
> [4] https://lore.kernel.org/intel-xe/20250808104356.3294210-11-mika.kuoppala@linux.intel.com/

