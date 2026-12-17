Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AABCA606A6A9
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 13:42:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=P3atGsPh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0FCE2113077;
	Thu, 17 Dec 2026 13:42:32 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010002.outbound.protection.outlook.com [52.101.201.2])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1597F10E3A0;
 Thu, 17 Dec 2026 13:42:25 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=u886ZyxpJJXV9mOkVpHJvnDftIvoZ+rL7YGQhDs1vJxGBe0LRO0QVEDhExOEdvMPY2kRIV6boe9nN5srY76lKlERfhbTIDxQ5nduKA430DI/QugU7f8WOz5Dmmxt0GC2OjU679Y7AoexUSY2vkKYYJLAg4TYY5zSqmaOnNhhD2PYlFBnFfQYuPrnDYYJ/+9bCKIAEen4KbOLKoJMaslm2TqNkffdqrlj2e81Vvp0ue7F1pSbYzzZ0/6+yVH1Ed2FEvU5HBUU5OZbdCPqPt/O/VNL313bAVtw7vIygjWuIiPXXlMUrJVpT56BukQnU3HWK//VuXIwqM1mmrjrSsNJPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NKCIqdb9wP3AKaPM5Byxkbzi/JRjWngPXWVbWz49tiY=;
 b=P6w7s0lPtwe1YtuNYU/xruUIz9TgfcmEoEd5qR7+UgaSet33+CnjQorQ+eIbfEVXSYKgJlIdZLYpYQSOWh2Ceihitf2O9ZZcEQIfH0xDq9stbW2/faUywni2kj6hytfu2TqsayqMxhdjyEQ8WI6MomHwV/PhV41NONLY8ptyxWhXWopRjL0K1lRMG+HkqGbMnhQEu1ffhh7FciazqGKP7l/7wpfX9UoXQOp6KFrmyeKBb0Oi9tpJL5WOyAv2+qKDmxd+pUA4TYgUaWkzTOeYbREyrtuJqBlhH9Y+F6ZypGSFl0F3dHmG8BEfT/4vLoYWp2wilQbeoyJND12FHCgliw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NKCIqdb9wP3AKaPM5Byxkbzi/JRjWngPXWVbWz49tiY=;
 b=P3atGsPhp/O2GbbmeW2wBWIFewOaYg8eaifdlwWRPxCuY7no5xHH7/0CKbc5FKYMCMXOd64I4SYugYLa17qHlCdJ4xQers9RKHA0n9e1qgx7p2RQj+9c3h5COptZJ1sKgK5d5hzCxaAN9HBIGBpfhwlyeWwBdsilcL7jwoB94XE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by CY8PR12MB7489.namprd12.prod.outlook.com (2603:10b6:930:90::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 13:42:17 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0688.015; Thu, 17 Dec 2026
 13:42:17 +0000
Message-ID: <e84412da-0051-4de2-91ad-c06789fbe0de@amd.com>
Date: Thu, 17 Dec 2026 14:42:11 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/prime: Respect the max segment size in
 drm_prime_pages_to_sg()
To: Bagus Hanindhito <hanindhito@bagus.my.id>
Cc: Robin Murphy <robin.murphy@arm.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 intel-xe@lists.freedesktop.org, Matthew Brost <matthew.brost@intel.com>
References: <20261216-drm-prime-max-seg-v1-1-7d2d3894730b@bagus.my.id>
 <0ff0f498-d5c9-40a0-8b67-bc84483186b6@amd.com>
 <6ea77e23-d2b7-441b-aee0-3fdeb87a6d2a@arm.com>
 <CAPAXV5=tTzKEHz3xPi-c-HKxZv3EXet1qi7_CfOdtmzp5rsMow@mail.gmail.com>
 <e972f065-e896-4080-8d9e-ce92f4e5b2aa@amd.com>
 <f94d9af4-bb61-4867-a6a3-07fff3fa129f@arm.com>
 <760fee64-d35a-4447-a7a5-25f4cef98b21@amd.com>
 <CAPAXV5m=uBJznY013BW6=7_H653qZJ6dh3Y7AgLEdnXDBMZj1A@mail.gmail.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <CAPAXV5m=uBJznY013BW6=7_H653qZJ6dh3Y7AgLEdnXDBMZj1A@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MN0PR04CA0003.namprd04.prod.outlook.com
 (2603:10b6:208:52d::15) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|CY8PR12MB7489:EE_
X-MS-Office365-Filtering-Correlation-Id: 78355df9-6a23-4f5a-74a9-08df5c4390b1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|7416014|376014|4143699003|56012099006|11063799006|5023799004|6133799003|3023799007|18002099003|22082099003|261009223027099003|261022075727099003|261022105027099003|261026121527099003|261021123027099003|261021121427099003|261021135927099003|261102130727099003|261026140227099003|261022113327099003|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: 9QzqtiuSLgPx4MEWzcCvgWUJycQ+UcYPRe/I8vHQQi9eWKhAfGK3ijPvoHTZhv2DHl6WbZ5TWkOiiVofn1Gi9gyGS2aJurO9ijwkTHBC3Ms1pB55yZpbqGT8BEeeQGHz0XSYe9Ksr+7Gqso5N5diGulTV9uNHKE2A9q27buZouAvKtmP3eI5NPmjT+KoCu1kCKkpP2+qOPVSjQe/WE3vIJF2mD+qCm1HWe7P9jGg9MeP8C3r2kQBkFKb3xTdU5I+ueCrXUOBANkh4nG6mYbakVbGzMNEsUF4fN4LT/UWzSCde9sXEXu7DfP/EASwxjrTczQn8ohRXUA2S/7/9EG55eeh34uS4XDusyfd6M4ErQk9PxnFzDoMUEMSpd/HqmrSfBIL1tc46nEsojaDaUoIWsSFh7XCFO/UISe4ju5h07I9x07DcyY5aZ+vBdw06OpUtx9zJHdLjxbCisdmKAX2DRCKtvJ2qcflMO1a55NhgZq1HRKnHU5Qw8ze2t83vWdCbdWUNJBjYNXdbxeZLdKQ2kvvaFOI7bESuOk/TNrJ5qA3GNuEJdm2lbXWZwh2XZUK1dLATZa3ew9/nrs3vt+kBEQZQq8L7ZjhqUyqmuSwDSUMo0kua3vccsLIvrifZPMORVp9rwfSS8jHzyrGXjl5DOh67nzon19tfB8hSSJ5hBQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(7416014)(376014)(4143699003)(56012099006)(11063799006)(5023799004)(6133799003)(3023799007)(18002099003)(22082099003)(261009223027099003)(261022075727099003)(261022105027099003)(261026121527099003)(261021123027099003)(261021121427099003)(261021135927099003)(261102130727099003)(261026140227099003)(261022113327099003)(261102123227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZzhDcW1tN2lpd1FXOHAxRUJGendaa3ZhcDZyQkdiZ0R0ZjRYbEJaUkJFMjZO?=
 =?utf-8?B?M3MvSXZXVnJOYnZFTEVXWEtpTDdwTnNaSjBPZ2tGQlU3b09jeWJYMlZmSm1I?=
 =?utf-8?B?Z0VRWW5pYXQ0eUhWOTY4T29aclBPSlh1TC9meGFkZjB1KzNncjJiQzBKT0Z3?=
 =?utf-8?B?c3Z2NHVHL0Fqbi9TNVhwRGE1Zkh5MWRqTWYrMW5PdFhjWUxXUVgrSjZXYkh2?=
 =?utf-8?B?WWhTRUZWWThmdmRYMC9BSFUyb1R0T2lnSjBCbDFlbEpkOU1vOTk2b3l4b1Fz?=
 =?utf-8?B?c3FGY0VJcTFJNWZRZFFXM3ZQdVo2d1Ztb2ZrNGpvSzAwL3NiY3loTDBLRFhv?=
 =?utf-8?B?WElWS2FzVU9zMks2cG9HVUg4VEdGb0NLUVZVVnBDR3ExNDdpRXJibC80eXlY?=
 =?utf-8?B?d2NWaTdJeGUvQlBkbE1IMFdRYXFHS1V2N25PaEFBbCsxeGNHRU44VzRKSndh?=
 =?utf-8?B?b0VCSEdyRnNFUkd6TXdDbXRMOUVQaDFQMjdUQjk4VE5Td0x3TVZ0L3RiQUhs?=
 =?utf-8?B?Y1Z1Q1gzK1UrOHhPQkYyNkZMSWtuazY3c0pyQ3VqeWUyQ0JWaEZSWTBYTzU2?=
 =?utf-8?B?TDRTVUlnQUN3Qkpsd1pBWDVjazRDNmsvT3V6SnlVYTA1SDhEbmtWb0x2eU02?=
 =?utf-8?B?RFNKdnZMOGRhbU1xNFVTT2I0eTlaV2FYQjlwdUVXbytTUVUrZ3pRUm55VVV5?=
 =?utf-8?B?Nll3REd5enJDWVJuZTdVUEZ0aGIwaFJPS3VwNFpRVmlJUEtLbkI0cUYxTmgr?=
 =?utf-8?B?czBtZUF1aGZvY0dWQ2lxMTZ4VUV2dGo5L1REWUFBZ0pxSzhiQmJ3NytlZ0tq?=
 =?utf-8?B?NE5BSW5MdTVMTEh0VGpZUk1hZU84UE1nZDNCakhNK3IvZTgxTE1XSjFCYnBp?=
 =?utf-8?B?eWIwREJ0dmRkbkhzUEo5Q1JPRTFiWUsyeWtYY0ZCbjV6cWorMFU5d3Z3L0Zy?=
 =?utf-8?B?cDYzdEhLcXRIbEVubE1EMEI4YUQwZzdpRWY3SGtCWlZET2tubE1RN2xrNkVi?=
 =?utf-8?B?WDhsb09mMXVCSmFHdEFGeEtkM0prNXA1VHNnbFh0TksvZHkyVFBzcDc0ckxm?=
 =?utf-8?B?YU1heDBtNE1MYjJ6aGJIRnNueGpGZXM2U2g3OTlQUVEzN3V1OThnNlhyd3FZ?=
 =?utf-8?B?MXVNUTNoZ0ViQ0xyTzRSVXo1eTNETlpCdVdvRXlQdWRVRHhJRWRHcFBIMWxF?=
 =?utf-8?B?Tng4MFQ1Q2FENlZMUGpzUld2WlJ4ZU1MOW5YMnlZMFNuOEF2amVxWEtHaXVH?=
 =?utf-8?B?TWlDcnhTUzYvQTQxUEx3eTQ1UXN1bmNlM2dUTDgrVG9NSkVrOW1SeGFrZm4z?=
 =?utf-8?B?eWMxdU9zK1N4Q1lkTEFQeERYVy9qWFdzY1M2dHlheHgvNHB1T1FhVER1T0lX?=
 =?utf-8?B?amxid0QzYzZmVzRTcTlUTVBjRTVQQTEvbWI4WDdmbWVpdExlWFhPRWlReVJu?=
 =?utf-8?B?SlVyY1JNdHYwZ2g5Tk9tdy9iRVJBaGtCT1pxQkhhaVhKTVMxWnUzUE84bFQx?=
 =?utf-8?B?WUVkbGJGYzVPcHh4Nm1rdndFYXEvUlpKQnF2ZGJpbDQxZXJQS3VFT3BoZWIv?=
 =?utf-8?B?dERuZElDOVU4R2d4SmUvM3RBd2swOUJyYWorRkxFNE1SemRZSThLQVlJOG9L?=
 =?utf-8?B?R3lMV3RuSlBUendCem5xeHNER3pMTm1VV3M3U1UraFNyNjZpY3lSQWpqSGc0?=
 =?utf-8?B?S1JBaHRZOVR5VDVXL0s0UmovNEhzc3NxUk1lUGFnS0dRWVgrNzVGeTFzcUZP?=
 =?utf-8?B?T25CV1Nmb2pyckhkY29xd2dOWUFTYXEzVXpHMlI5RTl1cEdRU3l4WGFjT2tM?=
 =?utf-8?B?amw4YXFtUHMrVzUyYnQ4ZHB6NXNpRExBV2MvSWt4bFlyZzVnRlJDaGdCc1Bj?=
 =?utf-8?B?NjB1WWVLZDhURWM5R0lsck44UFpzRUtRaytVUitZcnhVaWhhQ0ZuQTlHbXNp?=
 =?utf-8?B?RFg0VEdvUXp5M1ZzSktqd0FneGlzT3pCdGpUWUY1Z1kzVTJZdnFhN3FJaEVo?=
 =?utf-8?B?VkJHOHQxc1BqV0p0cG5CVmhVU3FMNmF1NUQyL0E5VVROcC9PN1h1T1p5TDBG?=
 =?utf-8?B?QmlaUzdreWxqVHhkSVhTOUFLdkE0bXJKREpEVS9ZNGRFZ2o3MmhhRG10dnRi?=
 =?utf-8?B?Z2N1eiswYTJOM0hTRzBLRXlUY2FGTHloZ2s3cVlGaEQwSzMva1RicVB3cGVp?=
 =?utf-8?B?NE5kaVJzbVJhM0FXVTkrallwVGV4WUQwempiRnZ4RytUOGt2dUtVVmdOa3ZZ?=
 =?utf-8?B?Nm4zNElDbzRoRmlTNnQ4Yis4Mzc5dFRwb1BUUnhhc2VvS2ZERWNQd2lWVXlI?=
 =?utf-8?Q?nl3MDGDxHNcSWX0Bmc?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 78355df9-6a23-4f5a-74a9-08df5c4390b1
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 13:42:17.2363 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DcnVBqJt9bKb6zcFIPc9r722y5x0z05lhCNqrxDHzR7HaIfQKWlFARWvOsmLVeh7
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7489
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 14:22, Bagus Hanindhito wrote:
> On 12/17/26 13:57, Christian König wrote:
>> So trying to make the sg_tables the DRM subsystem produces work for
>> anybody else is probably fruitless, that stuff is in the process of
>> being removed anyway.
> 
> Thanks both. One more thing I noticed while going through this: the
> table built by drm_prime_pages_to_sg() is limited with the exporter's
> device, drm_dev_dma_dev(obj->dev), but drm_gem_map_dma_buf() then maps
> it with dma_map_sgtable(attach->dev, ...), i.e. with the importer. So
> my v1 used the max_seg_size of the wrong device in general; it only
> helped in my case because exporter and importer were both xe.

Yeah one of the reasons why this doesn't work correctly :)

We also stumbled over the USB problem before as well.

> 
> That leaves a static limit in drm_prime_pages_to_sg(), as Christian
> suggested, but it has to be 2 GiB rather than UINT_MAX. The UINT_MAX
> limit is effectively there already: sg_alloc_table_from_pages_segment()
> takes max_segment as an unsigned int, so SIZE_MAX becomes UINT_MAX,
> aligned down to 4 GiB - 4 KiB. When the importer sits behind an IOMMU,
> iommu_dma_map_sg() adds the padding for the 4 GiB segment boundary to
> the previous segment, which can pass 4 GiB and now fails the mapping
> with -EOVERFLOW. With segments of at most 2 GiB it fits.
> 
> So v2 would be: cap the segments at min(dma_max_mapping_size(), SZ_2G),
> with a comment about the padding, and no use of max_seg_size. Does
> that work for both of you?

It does for me, just add a comment that this is just another hack for the sg_table abuse.

Regards,
Christian.

> 
> Thanks,
> Bagus
> 
> On Thu, Dec 17, 2026 at 6:57 AM Christian König
> <christian.koenig@amd.com> wrote:
>>
>> On 12/17/26 12:36, Robin Murphy wrote:
>>> On 2026-12-17 9:02 am, Christian König wrote:
>>>>
>>>>
>>>> On 12/16/26 21:27, Bagus Hanindhito wrote:
>>>>> On Wed, Dec 16, 2026 at 05:08:05PM +0000, Robin Murphy wrote:
>>>>>> On 16/12/2026 12:14 pm, Christian König wrote:
>>>>>>> On 12/16/26 04:49, Bagus Hanindhito via B4 Relay wrote:
>>>>> [...]
>>>>>>>> Drivers that do not call dma_set_max_seg_size() get the default limit
>>>>>>>> of 64 KiB, which is also the PCI default, so their exported sg tables
>>>>>>>> can have more and smaller segments than before.
>>>>>>>
>>>>>>> Yeah that is clearly a no-go.
>>>>>> TBH, for the regularity with which this seems to come up, if we don't
>>>>>> anticipate any real DRM device having the DMA limitations of a 1990s ATA
>>>>>> controller, I wonder whether we shouldn't just do something like the
>>>>>> below...
>>>>>
>>>>> Thanks, that would solve the 64 KiB problem. For PCI devices the
>>>>> default boundary of 0xffffffff gives 2 GiB, which also keeps a segment
>>>>> plus its boundary padding below 4 GiB, so drm_prime_pages_to_sg() could
>>>>> then use dma_get_max_seg_size() without hurting drivers that never set
>>>>> it.
>>>>
>>>> I think drm_prime_pages_to_sg() should *not* use dma_get_max_seg_size() in the first place.
>>>>
>>>> As far as I understand it that function is really only for >20 year old HW and affects how the sg table should be used and *not* how it should be constructed. See arch/x86/kernel/amd_gart_64.c for an example.
>>>
>>> How it is constructed is an inherent part of how it is used. If you're building a scatterlist for a DMA operation, you have to take the constraints of that DMA operation into account.
>>
>> Nope, that is a bug I have pointed out many times :) See DMA-buf is abusing the sg_table as container for DMA addresses and that is what drm_prime_pages_to_sg() is good for.
>>
>> How those addresses need to be spitted is irrelevant for this use of the container.
>>
>> You only need to take that into account when iterating over the addresses inside the container again, and that is an intentional and very important optimization.
>>
>>> Yes, the dma_map_sg() implementation may merge multiple physical segments into a single DMA segment within the given device's segment size/boundary limits, but it cannot do the opposite. If you pass a scatterlist of a single 128KB segment while also saying that no DMA segment may be more than 64KB long or cross a 64KB boundary, there is nothing that any dma_map_sg() implementation can do to correctly satisfy that impossible request, and this is why dma-debug warns about it.
>>>
>>> See how max_segment_size is used all through the block layer when constructing requests, e.g. bvec_split_segs() - yes it uses its own internal queue_limits representation of the value, but that is synced to dma_parms in scsi_init_limits().
>>
>> Yeah, I know. It's just that DRM/DMA-buf is using (abusing) sg_tables in a completely different way which is incompatible with the block layer for example.
>>
>>> Sure you can say "oh but that doesn't matter for DRM because no supported DRM device would have such limitations", but for as long as DRM continues to use dma_map_sg(), the way to communicate that to the DMA layer is by setting the limits to large-enough-to-not-really-matter values, either in every individual driver, and/or as some centralised policy.
>>>
>>> Note that in practice it's only IOMMU-based DMA API implementations which bother with segment merging, so yes, at a glance the 20-year-old "legacy" architectures might appear overrepresented in this respect, but only because all the modern ones have now converged on iommu-dma.
>>
>> Well it's actually documented that you *can't* use the sg_tables the DRM subsystem and DMA-buf produce with the iommu API, it's just that some drivers did it anyway before anybody had a chance to stop them.
>>
>> We now have debug code to bail out and prevent iommu_map_sg() from working and are in the process of deprecating all that abuse of sg_tables, but that will take more time.
>>
>> So trying to make the sg_tables the DRM subsystem produces work for anybody else is probably fruitless, that stuff is in the process of being removed anyway.
>>
>> Regards,
>> Christian.
>>
>>>> We should either have a static limit which prevents sg->length from overflowing in drm_prime_pages_to_sg(), similar to what i915, amdgpu and pretty much all other drivers do.
>>>>
>>>> See function i915_sg_segment_size() as example: size_t max = min_t(size_t, UINT_MAX, dma_max_mapping_size(dev));
>>>>
>>>> As an alternative we could change dma_max_mapping_size() to not return SIZE_MAX by default when iommu_dma_map_sg() can't handle it. That should most likely be UINT_MAX instead.
>>>
>>> It's not really about overflow in one particular DMA API implementation, this is a fundamental aspect of the scatterlist design. Sure it's a bit of a pain, and certainly one of the many reasons why nobody likes scatterlists much any more, but it is what it is.
>>>
>>> Thanks,
>>> Robin.
>>>
>>>>
>>>> Regards,
>>>> Christian.
>>>>
>>>>>
>>>>> One detail: drm_prime_pages_to_sg() uses drm_dev_dma_dev(dev), which is
>>>>> dev->dma_dev for drivers like udl and gud, so the check would need to
>>>>> look at that device rather than dev->dev.
>>>>>
>>>>> Christian, thanks for the swiotlb note. I will drop that comment.
>>>>>
>>>>> If you are both fine with this direction, I can send a v2 as a series
>>>>> with Robin's change first and the drm_prime change on top, and test it
>>>>> on the B70 setup again. Robin, would you rather send your patch
>>>>> yourself, or may I include it with your Signed-off-by?
>>>>>
>>>>> Thanks,
>>>>> Bagus
>>>>>
>>>>> On Wed, Dec 16, 2026 at 11:08 AM Robin Murphy <robin.murphy@arm.com> wrote:
>>>>>>
>>>>>> On 16/12/2026 12:14 pm, Christian König wrote:
>>>>>>> On 12/16/26 04:49, Bagus Hanindhito via B4 Relay wrote:
>>>>>>>> From: Bagus Hanindhito <hanindhito@bagus.my.id>
>>>>>>>>
>>>>>>>> drm_prime_pages_to_sg() limits the segments of the sg table it builds
>>>>>>>> with dma_max_mapping_size(). That is the largest mapping the DMA backend
>>>>>>>> can handle, and the direct and IOMMU backends return SIZE_MAX for it
>>>>>>>> unless swiotlb bounce buffering is used. The segment size limit that
>>>>>>>> drivers set with dma_set_max_seg_size() is not used, so physically
>>>>>>>> contiguous pages are merged into segments of up to 4 GiB - 4 KiB.
>>>>>>>>
>>>>>>>> xe sets that limit to 2 GiB - 4 KiB, because with larger segments the
>>>>>>>> padding that iommu_dma_map_sg() adds for the segment boundary can
>>>>>>>> overflow the 32-bit sg->length. Its dma-buf exports of system memory
>>>>>>>> BOs did not get the limit, and a second GPU behind an IOMMU failed to
>>>>>>>> import BOs larger than 4 GiB. A pending xe fix builds that sg table
>>>>>>>> itself [1].
>>>>>>>>
>>>>>>>> Use the smaller of the two limits, min_not_zero() of
>>>>>>>> dma_max_mapping_size() and dma_get_max_seg_size(), as suggested for
>>>>>>>> the same code in videobuf2 [2].
>>>>>>>>
>>>>>>>> Drivers that do not call dma_set_max_seg_size() get the default limit
>>>>>>>> of 64 KiB, which is also the PCI default, so their exported sg tables
>>>>>>>> can have more and smaller segments than before.
>>>>>>>
>>>>>>> Yeah that is clearly a no-go.
>>>>>> TBH, for the regularity with which this seems to come up, if we don't
>>>>>> anticipate any real DRM device having the DMA limitations of a 1990s ATA
>>>>>> controller, I wonder whether we shouldn't just do something like the
>>>>>> below...
>>>>>>
>>>>>> Cheers,
>>>>>> Robin.
>>>>>>
>>>>>>
>>>>>> diff --git a/drivers/gpu/drm/drm_drv.c b/drivers/gpu/drm/drm_drv.c
>>>>>> index 0cdc606af8d1..d52be252fc31 100644
>>>>>> --- a/drivers/gpu/drm/drm_drv.c
>>>>>> +++ b/drivers/gpu/drm/drm_drv.c
>>>>>> @@ -29,6 +29,7 @@
>>>>>>    #include <linux/bitops.h>
>>>>>>    #include <linux/cgroup_dmem.h>
>>>>>>    #include <linux/debugfs.h>
>>>>>> +#include <linux/dma-mapping.h>
>>>>>>    #include <linux/export.h>
>>>>>>    #include <linux/fs.h>
>>>>>>    #include <linux/module.h>
>>>>>> @@ -1055,6 +1056,22 @@ static void remove_compat_control_link(struct drm_device *dev)
>>>>>>          kfree(name);
>>>>>>    }
>>>>>>
>>>>>> +/* Drivers forgetting to set max_seg_size is a common issue */
>>>>>> +static void drm_dev_check_dma_parms(struct device *dev)
>>>>>> +{
>>>>>> +       size_t sz;
>>>>>> +
>>>>>> +       if (!dev->dma_parms || dma_get_max_seg_size(dev) != SZ_64K)
>>>>>> +               return;
>>>>>> +
>>>>>> +       sz = rounddown_pow_of_two(dma_get_seg_boundary(dev));
>>>>>> +       if (sz == SZ_64K)
>>>>>> +               return;
>>>>>> +
>>>>>> +       dma_set_max_seg_size(dev, sz);
>>>>>> +       dev_warn(dev, "max_seg_size apparently not set by driver; adjusted to %zu\n", sz);
>>>>>> +}
>>>>>> +
>>>>>>    /**
>>>>>>     * drm_dev_register - Register DRM device
>>>>>>     * @dev: Device to register
>>>>>> @@ -1126,6 +1143,8 @@ int drm_dev_register(struct drm_device *dev, unsigned long flags)
>>>>>>          drm_panic_register(dev);
>>>>>>          drm_client_sysrq_register(dev);
>>>>>>
>>>>>> +       drm_dev_check_dma_parms(dev->dev);
>>>>>> +
>>>>>>          DRM_INFO("Initialized %s %d.%d.%d for %s on minor %d\n",
>>>>>>                   driver->name, driver->major, driver->minor,
>>>>>>                   driver->patchlevel,
>>>>>>
>>>>>
>>>>> Bagus sent from smartphone; Apologize for brevity.
>>>>
>>>
>>
> 
> 

