Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61FC3606A6AB
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:55:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=2bMa8BfC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C10C010E030;
	Tue, 15 Dec 2026 14:55:34 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012022.outbound.protection.outlook.com [52.101.48.22])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B017110E030
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 14:55:28 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=H0ZijAfLr7nRyu90s5s7ZpOEqA6kZ6Lnu2Nb/++/d6Y34oKABA5a5RS2h1mYh6t+7QBw0Q67gJrLMlOrP6q5ZY75s3bNbu5rOBdxH0RouHrENxf0dMERDuLpuGOlDuani0Fs1i3I4OlHLvKX6vBj4KCMTimnWzlGa2I+vDH3zH9V0hF5umFJqi7cJs/3/OWnO89i2Vbsxc5zEpNXpeDKtDC3Gg7Z9Tv9tKmLykPyPsSHD14bB96csnPGXneNRjqTofmNw2mMezDq/TGz4s0j9PIN2diVYKUVA3w6x6INJgoSAYXIHd7kvJe/sF+U/9Ad9EBxy3Slcsrucs7FnR9zUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aB/WZXG2S5yIva9u46+i9XwekMN5axFDGPI5t+Enyvw=;
 b=CfEIfEUxRilOxEavVIrA0gRPvwDEHU7KTmM+nt0wxyCbUCwuKL6/Hy3DTUFGDTmh/ICam1Kx878v6gYU+508xZ8wL5JLuU5iCgmKhKOVC/oi2UPALMZgvhGGP7FdfJt7fpTiYPopGF1Waqq9w9Aggct4DmWmWoqMR0CFsmfgUfeYIhl3px/+vchS6N8DlSXFb/kdJdgzMDzJc0xBCaLk2qv9wruZNn7MPBn8f1cvZOQ3bTpMvV+1byvTA0yeZwSEhPFO0mdgr8qCUJl6a+1CG21Ppiuju7hOe9gqBinzddJ8+JXYOQk+DEoLH/xejgL3WJTDQmkiQPJzaI5cB/VOFQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aB/WZXG2S5yIva9u46+i9XwekMN5axFDGPI5t+Enyvw=;
 b=2bMa8BfC3R7Qxu1rEqTamaDzqBWnkYAyHJxw0aTHAVy9eRApPhDkUmVQF76xHfkdobf4fH/zHtPr0fwTKYjQFRANGV7BQjY81RfSvDWZstQPd7c4drGeATqpr/OsNJC/sWUh/Lp+uM/mSc+/tvqCNwKS+kTMXydmAxsuM1RRw8o=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by PH0PR12MB999087.namprd12.prod.outlook.com (2603:10b6:510:38f::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 14:55:24 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0688.015; Tue, 15 Dec 2026
 14:55:24 +0000
Message-ID: <e5f06147-a710-4a11-8ed5-b743835151b4@amd.com>
Date: Tue, 15 Dec 2026 15:55:16 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] mm/gup: check write access in memfd_pin_folios()
To: Ding Feng <dingf3ng@gmail.com>, Andrew Morton
 <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>,
 Jason Gunthorpe <jgg@nvidia.com>
Cc: Yiming Qian <yimingqian591@gmail.com>,
 Keenan Dong <keenanat2000@gmail.com>, John Hubbard <jhubbard@nvidia.com>,
 Peter Xu <peterx@redhat.com>, "Liam R . Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Gerd Hoffmann <kraxel@redhat.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>,
 Sumit Semwal <sumit.semwal@linaro.org>, Philipp Stanner <phasta@kernel.org>,
 Kevin Tian <kevin.tian@intel.com>, Joerg Roedel <joro@8bytes.org>,
 Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
 linux-mm@kvack.org, iommu@lists.linux.dev, dri-devel@lists.freedesktop.org,
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261215142008.23424-1-dingf3ng@gmail.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261215142008.23424-1-dingf3ng@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0263.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e8::10) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|PH0PR12MB999087:EE_
X-MS-Office365-Filtering-Correlation-Id: 01a1c9be-3876-4bda-8538-08df5abb7282
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|7416014|366016|1800799024|11063799006|5023799004|6133799003|261009223027099003|13003099007|18002099003|22082099003|261102130727099003|56012099006|261022075727099003|261026140227099003|261028144727099003|261102123227099003|261026121527099003|261022115727099003|261021121427099003|261021130227099003|261021123027099003|261021135927099003|261022113327099003|261026130827099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: 3FSAQiKugBgbF4gup/tfRw14oGXLRPeQIm4LyS1vmGHKZTf+AtS3iPY010NmO+TnQlZe7xEFEypZ3q3aQj7V9wSIRQmjcBJoGlIXhXo0MBdeKoF68kxBNeNpx2uwf/tYPQcIwGtt/JDPdBMJ8O/1p3PRdngBq3OLfE0MV6twubYD/7VluNPKfqrXs+EinKAvhi4YW/j1wwl34Bl0JZCENF/mCZ6Tje/947bhtb8dBaIpOdkfXUz3whkzujFw92AmDLcNn11gcUDcIyaquAuA7ZdCsPpSd5Xyo3q7uwcFjOVQN8sGGjlSc04/4d/7ICN5eenfclv4UJjAT/TgdM0V7OSbBU2tRw3Lj/o2dv4pZ4dDukoVtRUk+CgHhuv6oUvLjosH2AlLbmRwYeaomU5OrBHWFqjqkNTx+F2eBTj4/bIiFHtWO6U5N5bLQigMVhrArqwSkmz1sKYhEefoKdkV9SWbigXGiNpQjH4vd8XcqQFZQYc1F7nbL9vQXFtW4ChWDeGFzStrdKW6ia4kUYxJ05OfqjfzMqyFmDCHGQvnBGzqsSk2/HbLFRgB9BIOY0Dnakl767k33JUNp6mY25b3sggvksrC8ARFeKwSf5flGSM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(7416014)(366016)(1800799024)(11063799006)(5023799004)(6133799003)(261009223027099003)(13003099007)(18002099003)(22082099003)(261102130727099003)(56012099006)(261022075727099003)(261026140227099003)(261028144727099003)(261102123227099003)(261026121527099003)(261022115727099003)(261021121427099003)(261021130227099003)(261021123027099003)(261021135927099003)(261022113327099003)(261026130827099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TCtnUEdpZldFM0ZHS2g1bFpzcHgrUDFEakRJaWkrQ0hYZEhuVFBOUXdNVnBI?=
 =?utf-8?B?c0tGRU8xTFM1MzkwN2d3V0NFanZqNVNYK0s2ay83S1JveGtSTkgvc0o3QTdJ?=
 =?utf-8?B?RFpCc2piUG9hWFNtUFQxQnBzaWNuLzhtdVFLM3dlaTlTUlQyc1RVUE5pTlNk?=
 =?utf-8?B?d1JVZEpodlBOa29oWEtXL1FCUHZlU2QzWkh5L0hGSWJ6Z3R6NG0xTHFwQ1hV?=
 =?utf-8?B?RG8wMThtYitxM1JLQXZ2UG1wOHg4bGVGOEZvd0FFM2Z1VkZuTi8xTk9BdzRn?=
 =?utf-8?B?eENVeUs0MzlMeXc4ZVQ2MzRUWEJ0TjlVSlZ1TUNEZEV0WTJJdjAyQkRxL0NT?=
 =?utf-8?B?ZEFKUENMc0hrTzJmd2xTOW5hMGg1M1J5Y1p4dUxmVkVpNFBVTXpRYk5ITkVq?=
 =?utf-8?B?dWFrSUFQZzNBbW1Ma2IzRHVHSjZVZFJqblFQZXNwb0syZzdibnlzcUc3Y1cy?=
 =?utf-8?B?Tms5ZituUlNUTWpZeGNVSld1eTlHZXFoczhueS9md2FMUG1BclNjU0JWN0Jm?=
 =?utf-8?B?M0c0czlqeTFGY0dNUUpVclRacDFKczhjSjhweHJCZERpeEVtcjV0TmIwZTRo?=
 =?utf-8?B?ZjYraVNWcDhZRXgzbTQxNGJIb1FtVmNnamtURnNOZm5mTERHbzZxUTB2TWRn?=
 =?utf-8?B?b0w4SHdnbHlucS9QT3lSZFBnRE5wVzNEV1paOURqc0pHbFZvRHRCUzJyRHpP?=
 =?utf-8?B?YUJSTFhwRFhIendpc08rTXNxdnpXSk1vTmdMWllpN2xPVjlFdFJjbkw5YnE4?=
 =?utf-8?B?U2hDcEo1eGUzVVowRWpSc2FPSXJLOTlKM2ZYSUs3enpWeVBBVmlJN2NOZ3By?=
 =?utf-8?B?ajNmN3pWUlZNVmd5SjdTM0VMTi9jb3ZUY3Z2UmczK25Vb1Z6MVJ4bW9UelFh?=
 =?utf-8?B?Mk9UUm1PbjM1WDB1TzM0cndScDNZcndDb3dwQ2hpRXhDcmt0UWEzdjhOeGRw?=
 =?utf-8?B?ZElaUEtLYVBETEZHOFZOY1lWd2JmbkV3ektkRVc5cm80WlArMWdsSS9BNDRW?=
 =?utf-8?B?bnh4amRkSUJWb09FVC82dVVEb29aVjJXSkNCb0RQelUwS2NXcG5ZS1JrWnc4?=
 =?utf-8?B?Mi9EbUp2eGpUdE9uNHJyUlRNeU9lalVHeURCdDN2bGZhWVczQjhEUW5qZGF6?=
 =?utf-8?B?UUc4R2ViSmZrOFdmMWJjMlErRTVyMXZpRC9Od2w1Z0h6OHNaUEExOXZQR2Ny?=
 =?utf-8?B?TDlDSE5vMzB3SEFSUXF2STlaOG9LNXhxYWFGNHFtUE9zR2ljL1J4eWNzaVR3?=
 =?utf-8?B?SUxPQS9ibjFFQXllRDZQdG0wRU9YOVdZZ1BteEozcTFpMlVYSVVwQzMvU2VG?=
 =?utf-8?B?TUVUSmhFZWJlTUNpSnFEU0IyK1BjYklrQkhrR0dWenRWQWtQSURzb0tNNk5v?=
 =?utf-8?B?ejFmWURKZ2lwbkNrL203OVprcnVYcndvODRDTVRRMnlzNUp5YytQNkZ0Uis4?=
 =?utf-8?B?ZTVQOE83clRRSU1QMXBHVEVZMUgvQWpvb1JSbkxMWUN1eS83aGUzd0RjUHRr?=
 =?utf-8?B?NEU5WUlCZDBlQnJrTFcxdXNtVFB5NjlCc1NIN2dpWGZzeU01dmlleEo5NGI4?=
 =?utf-8?B?b2t5QnU1OTZIUXF2eXBZWitCcnlPOFdwa0lHUEt5SFc4UnRraUt6SWF6WUly?=
 =?utf-8?B?S0FUSnIwdEdzL082YkdxVkxZNFVKZWp6V3FDMFJZcHlYd0Vhbko5cFJqMjVv?=
 =?utf-8?B?azJFQ0RCcnJUbjBMVmhsVW5MMlpYd3JaRXUzbTFjZjlTc1ZSQ0ttUFpFdnlM?=
 =?utf-8?B?RDBWK3B2cDYwYlNZN1QrQjJXSGVLUjJac1FBVGJyazAyT29KUzF2VWw2UTZv?=
 =?utf-8?B?TzU3Vkdhb2pMU0tGb0x4UmdENWhrQUxuV05qU2RXWk04YlV6ZCtxNnh4U2Nw?=
 =?utf-8?B?U3lVSzhVU3NKTGczV1IwWHU0OGJ3UEN6THhrNHUvU1c3RVhBV1hoSU1hNm1u?=
 =?utf-8?B?SVRVS3p5N0NmeWg2U3BseEJEUWQ5RW02b2J3NXZYQWRMUTQyTmdWUkp3VlNq?=
 =?utf-8?B?S0RmZThPeWl6NHN5RDVkL0ZPUXBvM1FMdWUxeGJHZktFQlViZFdpSFF1VkV2?=
 =?utf-8?B?Z2RZcVBybWJFUHAyWkdLMExTYzEwNm5UaFpPQThjTTBUUjJ1Vml1K3oxb09O?=
 =?utf-8?B?ek5OVDhtN0RXSkU3V3FLRmRCOHdjM1BnQVQ4blVWd1NpMTVrM2htRHpBODha?=
 =?utf-8?B?NXVlcXhpSWJvOUE2bWloU0RGeXE3Z1djVzFIZmZ5OTFpQVBoUzQ4UHpwYnlH?=
 =?utf-8?B?MzBvK3NTcjBQbk5rRUd4M1ZEUG9ZMzErcHA0OEFwejM2Q3NGVlROaGhMMUhr?=
 =?utf-8?Q?3dI9GIADJcVjhxF1aE?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 01a1c9be-3876-4bda-8538-08df5abb7282
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:55:24.1724 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3LoGw7yiCLSwdZXXXxKPgRoNM+JHyyS/FpFh4rvAiayCZkZguFdfUwnd2P3JCUpZ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB999087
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 15:20, Ding Feng wrote:
> memfd_pin_folios() pins the folios of a shmem or hugetlbfs file, but does not
> know whether its caller is going to write to them. udmabuf does, and so does
> iommufd for a writable IOMMU_IOAS_MAP_FILE. Neither of them checks that the
> file is open for writing, and iommufd does not check the write seals.
> 
> Add a flag, MEMFD_PIN_WRITE, for callers that write. With it, the rules of a
> new shared writable mapping apply: the call fails with EACCES if the file is
> not open for writing, and with EPERM if it is sealed against writing.

I think we should just always assume that the pinned memory will be written.

At least currently I can't see any use case for read-only pinning.

Regards,
Christian.

> Raising i_mmap_writable during the call keeps F_SEAL_WRITE from being added
> before the folios are pinned. After that, memfd_add_seals() sees the pins.
> 
> Both users now refuse a file that is open read-only. iommufd still accepts
> one for a mapping that is only readable.
> 
> memfd_luo_preserve_folios() does not call memfd_pin_folios(). It takes its
> own references to hand the contents to the next kernel, and nothing writes
> to the file through them.
> 
> Yiming Qian and Keenan Dong reported this for iommufd and sent a fix there.
> In that thread Jason Gunthorpe asked for the check to be in
> memfd_pin_folios(), and David Hildenbrand suggested a flag for it.
> 
> The udmabuf part was found with the AI coding assistant Claude. Claude was
> also used to write the patch and this text.
> 
> Fixes: fbb0de795078 ("Add udmabuf misc device")
> Fixes: f4986a72d6e4 ("iommufd: Add IOMMU_IOAS_MAP_FILE")
> Reported-by: Yiming Qian <yimingqian591@gmail.com>
> Closes: https://ratatoskr.run/linux-iommu/2026/06/17098367/t
> Reported-by: Keenan Dong <keenanat2000@gmail.com>
> Closes: https://ratatoskr.run/linux-iommu/2026/06/17098367/t
> Suggested-by: Jason Gunthorpe <jgg@nvidia.com>
> Suggested-by: David Hildenbrand <david@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: Ding Feng <dingf3ng@gmail.com>
> ---
> v2:
> - memfd_pin_flags_t, a __bitwise type for the flag (David)
> - the comment on MEMFD_PIN_WRITE says "may be written to" (David)
> - the checks are in memfd_pin_writable(); the pinning code is unchanged,
>   renamed to __memfd_pin_folios(), and memfd_pin_folios() wraps it. The
>   kernel-doc moves down to the wrapper (David)
> - the commit message says why memfd_luo needs no change (David)
> - v1: https://lore.kernel.org/all/20261213005548.9685-1-dingf3ng@gmail.com/
> 
> Based on next-20261211. Tested in QEMU with the udmabuf and iommufd
> selftests. With the selftests as they are, the results are the same with and
> without the patch: udmabuf passes tests 1 to 5 and then stops in the hugetlb
> test, and iommufd passes 236 tests, including all that map a file, and fails
> 5 (area_auto_iova in four variants and reserved_overflow).
> 
> I also have tests, which I can send to the maintainers privately. A read-only
> file is refused with EACCES by udmabuf and, for a writable mapping, by
> iommufd; iommufd still maps it readable. iommufd refuses a file with
> F_SEAL_FUTURE_WRITE or F_SEAL_WRITE with EPERM for a writable mapping and maps
> it readable, and F_SEAL_WRITE fails with EBUSY while a writable mapping pins
> the file. All pass with the patch; without it, the read-only cases fail.
> 
> The check runs when the folios are pinned. From reading the code, an
> IOMMU_IOAS_MAP_FILE on an IOAS without a domain still succeeds for a
> read-only file, and the error comes when a domain is attached. If you prefer
> the error in the ioctl, iommufd needs a check of its own as well.
> 
> Kernels before v6.11 have no memfd_pin_folios(), so udmabuf needs a
> different patch there.
> 
>  drivers/dma-buf/udmabuf.c     |  3 +-
>  drivers/iommu/iommufd/pages.c |  6 ++-
>  include/linux/mm.h            |  8 ++-
>  mm/gup.c                      | 98 ++++++++++++++++++++++++-----------
>  4 files changed, 83 insertions(+), 32 deletions(-)
> 
> diff --git a/drivers/dma-buf/udmabuf.c b/drivers/dma-buf/udmabuf.c
> index 0189374..b77ad3c 100644
> --- a/drivers/dma-buf/udmabuf.c
> +++ b/drivers/dma-buf/udmabuf.c
> @@ -320,7 +320,8 @@ static long udmabuf_pin_folios(struct udmabuf *ubuf, struct file *memfd,
> 
>         pgcnt = size >> PAGE_SHIFT;
>         end = start + (pgcnt << PAGE_SHIFT) - 1;
> -       nr_folios = memfd_pin_folios(memfd, start, end, folios, pgcnt, &pgoff);
> +       nr_folios = memfd_pin_folios(memfd, start, end, folios, pgcnt, &pgoff,
> +                                    MEMFD_PIN_WRITE);
>         if (nr_folios <= 0)
>                 return nr_folios ? nr_folios : -EINVAL;
> 
> diff --git a/drivers/iommu/iommufd/pages.c b/drivers/iommu/iommufd/pages.c
> index 7187a3f..dff0f04 100644
> --- a/drivers/iommu/iommufd/pages.c
> +++ b/drivers/iommu/iommufd/pages.c
> @@ -836,6 +836,10 @@ static long pin_memfd_pages(struct pfn_reader_user *user, unsigned long start,
>         struct page **upages = user->upages;
>         unsigned long end = start + (npages << PAGE_SHIFT) - 1;
>         long nfolios = user->ufolios_len / sizeof(*user->ufolios);
> +       memfd_pin_flags_t flags = 0;
> +
> +       if (user->gup_flags & FOLL_WRITE)
> +               flags |= MEMFD_PIN_WRITE;
> 
>         /*
>          * todo: memfd_pin_folios should return the last pinned offset so
> @@ -843,7 +847,7 @@ static long pin_memfd_pages(struct pfn_reader_user *user, unsigned long start,
>          * if upages == NULL.
>          */
>         nfolios = memfd_pin_folios(user->file, start, end, user->ufolios,
> -                                  nfolios, &offset);
> +                                  nfolios, &offset, flags);
>         if (nfolios <= 0)
>                 return nfolios;
> 
> diff --git a/include/linux/mm.h b/include/linux/mm.h
> index f5c9519..c719aa3 100644
> --- a/include/linux/mm.h
> +++ b/include/linux/mm.h
> @@ -3637,9 +3637,15 @@ long get_user_pages_unlocked(unsigned long start, unsigned long nr_pages,
>                     struct page **pages, unsigned int gup_flags);
>  long pin_user_pages_unlocked(unsigned long start, unsigned long nr_pages,
>                     struct page **pages, unsigned int gup_flags);
> +
> +typedef unsigned int __bitwise memfd_pin_flags_t;
> +
> +/* The pinned folios may be written to. */
> +#define MEMFD_PIN_WRITE                ((__force memfd_pin_flags_t)(1 << 0))
> +
>  long memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
>                       struct folio **folios, unsigned int max_folios,
> -                     pgoff_t *offset);
> +                     pgoff_t *offset, memfd_pin_flags_t flags);
>  bool file_is_memfd_compatible(struct file *file);
>  int folio_add_pins(struct folio *folio, unsigned int pins);
> 
> diff --git a/mm/gup.c b/mm/gup.c
> index ace9e68..1b98aa9 100644
> --- a/mm/gup.c
> +++ b/mm/gup.c
> @@ -3598,35 +3598,9 @@ bool file_is_memfd_compatible(struct file *file)
>  }
>  EXPORT_SYMBOL_GPL(file_is_memfd_compatible);
> 
> -/**
> - * memfd_pin_folios() - pin folios associated with a memfd
> - * @memfd:      the memfd whose folios are to be pinned
> - * @start:      the first memfd offset
> - * @end:        the last memfd offset (inclusive)
> - * @folios:     array that receives pointers to the folios pinned
> - * @max_folios: maximum number of entries in @folios
> - * @offset:     the offset into the first folio
> - *
> - * Attempt to pin folios associated with a memfd in the contiguous range
> - * [start, end]. Given that a memfd is either backed by shmem or hugetlb,
> - * the folios can either be found in the page cache or need to be allocated
> - * if necessary. Once the folios are located, they are all pinned via
> - * FOLL_PIN and @offset is populatedwith the offset into the first folio.
> - * And, eventually, these pinned folios must be released either using
> - * unpin_folios() or unpin_folio().
> - *
> - * It must be noted that the folios may be pinned for an indefinite amount
> - * of time. And, in most cases, the duration of time they may stay pinned
> - * would be controlled by the userspace. This behavior is effectively the
> - * same as using FOLL_LONGTERM with other GUP APIs.
> - *
> - * Returns number of folios pinned, which could be less than @max_folios
> - * as it depends on the folio sizes that cover the range [start, end].
> - * If no folios were pinned, it returns -errno.
> - */
> -long memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
> -                     struct folio **folios, unsigned int max_folios,
> -                     pgoff_t *offset)
> +static long __memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
> +                              struct folio **folios, unsigned int max_folios,
> +                              pgoff_t *offset)
>  {
>         unsigned int flags, nr_folios, nr_found;
>         unsigned int i, pgshift = PAGE_SHIFT;
> @@ -3753,6 +3727,72 @@ err:
> 
>         return ret;
>  }
> +
> +/*
> + * Checks what a new shared writable mapping of @memfd would check. On success,
> + * i_mmap_writable is raised, so F_SEAL_WRITE cannot be added until the caller
> + * lowers it with mapping_unmap_writable(). Once the folios are pinned,
> + * memfd_add_seals() waits for the pins instead.
> + */
> +static int memfd_pin_writable(struct file *memfd)
> +{
> +       int seals = memfd_get_seals(memfd);
> +
> +       if (!(memfd->f_mode & FMODE_WRITE))
> +               return -EACCES;
> +       if (seals > 0 && (seals & F_SEAL_FUTURE_WRITE))
> +               return -EPERM;
> +       return mapping_map_writable(memfd->f_mapping);
> +}
> +
> +/**
> + * memfd_pin_folios() - pin folios associated with a memfd
> + * @memfd:      the memfd whose folios are to be pinned
> + * @start:      the first memfd offset
> + * @end:        the last memfd offset (inclusive)
> + * @folios:     array that receives pointers to the folios pinned
> + * @max_folios: maximum number of entries in @folios
> + * @offset:     the offset into the first folio
> + * @flags:      MEMFD_PIN_WRITE if the folios may be written to, or 0
> + *
> + * Attempt to pin folios associated with a memfd in the contiguous range
> + * [start, end]. Given that a memfd is either backed by shmem or hugetlb,
> + * the folios can either be found in the page cache or need to be allocated
> + * if necessary. Once the folios are located, they are all pinned via
> + * FOLL_PIN and @offset is populatedwith the offset into the first folio.
> + * And, eventually, these pinned folios must be released either using
> + * unpin_folios() or unpin_folio().
> + *
> + * It must be noted that the folios may be pinned for an indefinite amount
> + * of time. And, in most cases, the duration of time they may stay pinned
> + * would be controlled by the userspace. This behavior is effectively the
> + * same as using FOLL_LONGTERM with other GUP APIs.
> + *
> + * With MEMFD_PIN_WRITE, the rules of a new shared writable mapping apply:
> + * @memfd must be open for writing (-EACCES) and must not be sealed against
> + * writing (-EPERM).
> + *
> + * Returns number of folios pinned, which could be less than @max_folios
> + * as it depends on the folio sizes that cover the range [start, end].
> + * If no folios were pinned, it returns -errno.
> + */
> +long memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
> +                     struct folio **folios, unsigned int max_folios,
> +                     pgoff_t *offset, memfd_pin_flags_t flags)
> +{
> +       long ret;
> +
> +       if (!(flags & MEMFD_PIN_WRITE))
> +               return __memfd_pin_folios(memfd, start, end, folios, max_folios,
> +                                         offset);
> +
> +       ret = memfd_pin_writable(memfd);
> +       if (ret)
> +               return ret;
> +       ret = __memfd_pin_folios(memfd, start, end, folios, max_folios, offset);
> +       mapping_unmap_writable(memfd->f_mapping);
> +       return ret;
> +}
>  EXPORT_SYMBOL_GPL(memfd_pin_folios);
> 
>  /**
> --
> 2.56.1
> 

