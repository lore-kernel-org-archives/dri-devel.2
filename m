Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7863606A322
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:51:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=jPILJyTj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 053A710E8DA;
	Tue, 15 Dec 2026 14:51:26 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011053.outbound.protection.outlook.com [40.107.208.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 04A9E10E8DA
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 14:51:20 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tfjB4q3fUtPyJ/VOsaiLFHXsf0TyD31nT3WqPpIUOaRhdeHzIsffdHG4SybEAvchEhlRxt/aZA6nbOicugFjAw2Mw0yfcfOryR/ofGIkzqoCqfLS177FNzJUAWzcyi4Cz/VIuk513e0+vxTmdGj8NwOnwxmpJdqxv1I0E+YMGKxcjO9EmiHWCDiFnZZ2zGfuXoYZ053ah6XERny8xr4pmzilbHspu6dpFEjKW+1JIHhTFMvk9oTcOyPvLZez0mq5Le9+jxHY7Il2yhSAvKT1xLy5pnUPmVOVTKSW94s9pkv4PseepETAoTvc1spUnMK9Tbvh40eG9YPcSayol7Kqmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5r+kSG3OxX53wlIwAol3bzRBwrbUlrGTfxdYXW8p84s=;
 b=y1XGBd7F1eCLTVCJr+LUbQXH8ITmCc8Nm2n8ezKI8QQNJQ/TgL9KOdonhL4GpmqKuKjEofwEO8lyZVIO96qitsFsjcJbMrFpSIVKCBtTuNQ9DhUgygS2eGNMdHzapx14Hwp5k1EBrEacsmTWWJCVHIJx5Opst0Pl54OFnButVi8BJO6zuLqScUcNRiFOu5RSjmfpbrShrTCwF4Hkc9eZREG49IO+nNlY61hwnAhVAm9dvG0iQ+1nWC48wsyPVp7slIemPRMEPGp7y6cy52zpvGp7BeJfgbAZFACQKP9Uf3qEjnyeg+bvVY1Ca6g6HHrGfygqiqz0wttPM4w3W4ZN6g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5r+kSG3OxX53wlIwAol3bzRBwrbUlrGTfxdYXW8p84s=;
 b=jPILJyTj+jfPuZ+Bc1kg/2edRNuBcn3Ul8gRbZ6vknQPFVLcqoArSst8C7tc2xmYEOngnyF/AViWMoRqTRtXY5b7XZKM89ksbAjznvtEmhDnrV0Px1c4qvu5ktJFboMtKook1WUo6wvVEDiLOIARhbVqqZJdriHBuxrf7vMth3E=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by PH0PR12MB999087.namprd12.prod.outlook.com (2603:10b6:510:38f::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 14:51:16 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0688.015; Tue, 15 Dec 2026
 14:51:16 +0000
Message-ID: <76ded17f-12b5-40ee-8adf-2e75054a4930@amd.com>
Date: Tue, 15 Dec 2026 15:51:09 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/gup: check write access in memfd_pin_folios()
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
 linux-kernel@vger.kernel.org
References: <20261213005548.9685-1-dingf3ng@gmail.com>
 <5992ea98-c733-4b0f-86dc-9e5adaf60866@kernel.org>
 <20261215141926.23005-1-dingf3ng@gmail.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261215141926.23005-1-dingf3ng@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0264.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e8::18) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|PH0PR12MB999087:EE_
X-MS-Office365-Filtering-Correlation-Id: 10bdd267-f275-47bf-415a-08df5abadeb9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|7416014|366016|1800799024|11063799006|4143699003|5023799004|261009223027099003|18002099003|22082099003|261102130727099003|56012099006|261026140227099003|261028144727099003|261102123227099003|261026121527099003|261021121427099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: MPyUGzGSdiKqLpDbw3UTqYUvjHiPKlF1EeCTKHu/71RNMCn4zFqvvjIAqdA6JGB3UXLS+3fnlJ98a2pbmpuZtP/rpZoQt43qJeVAVKXAEeDXIEX7F9OK/mrE1yly1cLie6AsA7fni7lrpsszzVQfhA1kNt5adayM72lYsVOXnd9muMwkFmccCScJB2OetOvciuXdFNkLndXs974zDpwaXJrUuHTAqK8bxon848ouVp+uFvRoLjYTblndPYIQgAzZTqGB3pqdQvt14acfNGxwEr1fs39Swmf+AU1e6zQ+bhhsWKZTEal+ArL6xgf7mqY5v1RKtuVep34xVK0nbFpnTq285NApjE7CA/nKTVZj4DuTh0X55WNwl6kBwmUSbbfZQBl5zBagpoWw9Fjog8KzA5AR8ScU3Qe9l3sjIE8iuSvf3Dk80BbWFBJFTyPF6oigih+NWY58aILkb+Sk2hsuZHHpLbu5TNEgKQW67PuUWFHcPxZPioEo9pCjmnp/xVCuZD1gj/GpBTi+LSdqcvOcKwyyeJAbPZ0GKUP0pzhGKRUrtAAgYzTdS7NHR5mjcFJ9ix+glKNh1G7AkAL3GNxnroIa1NVr5xgaK+bDY9er6tXqSfG+8GdJSbBTDPANkQ9hK71D6LcNQiRzIlmBX7dn2e2iQffwwpQbV6DOJ526sII=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(7416014)(366016)(1800799024)(11063799006)(4143699003)(5023799004)(261009223027099003)(18002099003)(22082099003)(261102130727099003)(56012099006)(261026140227099003)(261028144727099003)(261102123227099003)(261026121527099003)(261021121427099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aVNRdlVMTWdaUXkwRW9pZHBFZ1dRQzFLd3puTWhReGVpWGlkajF5dGlNeFFs?=
 =?utf-8?B?Vk1OWGVEM3ZVWitaVDNldCtKdEpCWmRIa2JZMEVXdFJNNEVSUXNoM2N6QWFL?=
 =?utf-8?B?NmVsZU04MElRYUUvMld6V0t0NFZ4bWUrL2ZpL2pYbS9HRDZ6QkRDZ3l6WVpS?=
 =?utf-8?B?WW43R28vZ1d2SXp4NVVobS85WVd0NGovME56TURlNjRrUW1Ta1RsM1N2MEgw?=
 =?utf-8?B?MWhkdmJnVStwNnJEa3NTQTh2SkgwQ3U2N01EU20yZTZVTEgzK0s0Q1pCL0RT?=
 =?utf-8?B?Z2RmUDlTbG5jZ2Vkc1V0ZmhSWTgvdmpENGlKdTUvQ3ZyTXV4RGVxSS8xc1A2?=
 =?utf-8?B?V0tIZVEzSEttTGgvYkowRUlVUHpuRVdBbE1VSmhYcVZoc2wvMnhGSE95N0V0?=
 =?utf-8?B?WEdBcjhUNGd4NjRCdVVQK0JKcDVrYk80VFJraFFwTDdNclg0aUxEMU1xMTdW?=
 =?utf-8?B?TElNaDZNMDVsdlc4ZkhZdkRaVXhOcHdobGs0U1hKUkhjdDA4WGc2ZEdRSVZR?=
 =?utf-8?B?Nis5WlhWampqakN6RURJMk5ZbmF2bTlaSTc4YitYdEMvQ2RuL1E0Q2ZQc1Q1?=
 =?utf-8?B?em9hV2x1RzMwNVo0QXAxTVJ4MDRJampPUW5Td24yNlVOaDh3STh6RDlKZlhU?=
 =?utf-8?B?TkFZaEYzUlBOSDhLaWZhdUwwYmVocTBacVNEWGthTGticjNtdThoTWlDTGh5?=
 =?utf-8?B?dTFOemVmNHZTOEJVU0dHN2FDVDUvdDBDQ01TVUJRLzhBYWpoZVdtU1ZYdFBL?=
 =?utf-8?B?MzBHbkNsRkhGOTVKcDlrSFdXUjdsVFE4TUcxWlRjcjZ5a0I5dGJWS2ZRaVFL?=
 =?utf-8?B?MFBTRmNhQXhHZThNYjhERVBpR253VFFONG1yNFBTSW83aThDZXJzYWdZMGQ2?=
 =?utf-8?B?NlVuTkpXQ1FodUV1NWtVVTRPbnNMYnk5WENLYUVkVFQ1Y21mdWdabk1mb01p?=
 =?utf-8?B?a3pncFJKOStTbHpvbGI3SkYwQkpSS2FYYit5WFBOT21yRUZFSFdmenU2VU4z?=
 =?utf-8?B?dVNOSHB1aHJHK0NpMEgxNjZ5YmxJUXJrK3JoRGtkcjgybit3cXdtNjdXK0Jr?=
 =?utf-8?B?ZFVpUUNaWVZsSmVlc09kb2ZLWDBkMkZMWnRYOThGMVpIL1B3S00yc3hqY1Zz?=
 =?utf-8?B?OVRuTmZyVkZmT0srYndWZkVyZjJHVmZFUzFIU2pHMlZnSnk1NzZaekxIK2Jl?=
 =?utf-8?B?VUNUb01zL0Ezc21OVFBYWjhPYmNYRGM5Z3UvaThBQ1Z0UjdXTE9lMWxmZ0FV?=
 =?utf-8?B?RU8yWGlsVEkxRm9tZnc5Y2J4RmJwMll2bkpYVzNFNFF4cVMxakJ6dVhIdU83?=
 =?utf-8?B?c1d1NWhyYWlxRHFCQ3B4Z0NnRnhvLzMweVlCWUtCdURTNk9mRWxIUHFsRVZw?=
 =?utf-8?B?d3d0SnorSi9GcEJXb1QvdWkrY0ZZcnBKemJIbFFYaDFyQ3g0WjlUWDlFTkRk?=
 =?utf-8?B?ZTFjV1N0dDZJak1MS0RKRXBMeUNvMkJRLzdZdGxIYTNsQ0JPb25xa1hkdTJH?=
 =?utf-8?B?RnJLcGNsa29kRVVRZzJUcTNPY2hERGxoVWNXeXJwUjE3VkpMSU4zK1N5aFBp?=
 =?utf-8?B?eC9wUjBCMkpRdHVDWTdXbjhLSlFMd2lqb1daMTRqYncvdUdhNE5zTzk4OSsx?=
 =?utf-8?B?T0tKL0hrR2xSOWhNL1ZlZURIZFd3bHRNODlRa3dFVk4xdmw5eWk3OEJxY21O?=
 =?utf-8?B?c3QzTzJiL1NRVFBZTmV0YTVaM1RrK1RtWmRpVVF6RktWR3NpU3ptcW9BeUht?=
 =?utf-8?B?OHdpb0hHYWN5Rml1L1BQZGZ3OHgrSTQzNVFnRm5nVEJhL1YxaVdWQ3JFeUR6?=
 =?utf-8?B?WUlBWXdKS3VKRnE4VVhmOHJRbVV2c3JWWkpybkh4OTBjUXlQK0d2MDRrdCtX?=
 =?utf-8?B?WlB5UjV5Z0xiS3dJK01Kdm1BenZIc0tjWDdCTzM2RzZtUm1FNm1HR1BYN1g5?=
 =?utf-8?B?TTZtQWF2aDVlczVvU3lxaWxvQ2gyNlhFYVpYa2doLzFxVDFabVFlbE9sV2Zt?=
 =?utf-8?B?WmFVRWJKYXh1UkhmOG9OeFlJMHBxUjVCY1cwUGplUTEwcVBnakJKcXAzRkZH?=
 =?utf-8?B?UlBKaUxCWUJ6RVIvWmFEZElnaUVwNEdVMFcrVXNNWkkwQVgvVW1rRHNyUkpy?=
 =?utf-8?B?RjMxOE9wVk5LZDJjckx4allKM2dsUVV1SVlrYW5KSFdhNXlNbUJoSlFwUW1F?=
 =?utf-8?B?b1l1TW90NWVPaDR6WjJXSUN2NGk2alQzT3VDQ1lPYXhpcmVvM0VGVFY4Y0lC?=
 =?utf-8?B?SzIrLytQQ1JWUDF2OVNpMmNaU3dWTW4vbmRxcURrRUE1UlVHVjFBZ083bHlx?=
 =?utf-8?Q?Z/ZT3JRFPSfgcL6piL?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 10bdd267-f275-47bf-415a-08df5abadeb9
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:51:15.9654 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aCqi2ZcAbLrcs5NsHqV8cEuZnddaLvJ6O/JjHepHmvHpy9zIRI6BUO5Qy424tmOk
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 15:19, Ding Feng wrote:
> On 12/14/26 21:54, David Hildenbrand (Arm) wrote:
>> Do both of these interfaces allow for passing in a read-only file?
> 
> Yes. udmabuf checks the seals of the memfd but not its access mode, and
> exports the dma-buf O_RDWR.

Again, stuff like that is massively buggy! There is no such thing as a read-only DMA-Buf!

Even when the dma-buf is create with O_RDWR it doesn't mean that DMA writes to the backing store of the buffer are blocked.

If you want to control DMA directions each importing driver would need to implement this properly and that is simply not something we can guarantee.

What could be done by the exporter is to reject bidirectional DMA mapping, but then you are rejecting like 99% of all importers.

> With an fd opened O_RDONLY, for example
> through /proc/self/fd, UDMABUF_CREATE succeeds, and a shared writable
> mmap() of the dma-buf stores into the file.

That is a massive bug which needs to be fixed in udmabuf!

If I remember correctly I pointed that out numerous times before for other occasions as well.

I somehow need to improve the documentation because that is something people get wrong all the time.

Regards,
Christian.

> iommufd accepts an O_RDONLY
> fd for IOMMU_IOAS_MAP_FILE with IOMMU_IOAS_MAP_WRITEABLE, and the device
> can then write to the file.
> 
>> I don't quite like the WRITE indication, because it gives users the
>> opportunity to mess up :)
> 
>> Ideally we'd just not support read-only pinning ...
> 
> The one user is iommufd: IOMMU_IOAS_MAP_FILE with only
> IOMMU_IOAS_MAP_READABLE accepts a file that is open read-only today. If
> Jason is fine with requiring a writable file for every
> IOMMU_IOAS_MAP_FILE, the flag can go away.
> 
>> I assume memfd_luo_preserve_folios() doesn't need care (read-only)? Worth
>> spelling that out.
> 
> It does not call memfd_pin_folios(). It takes its own references to hand
> the contents to the next kernel, and nothing writes to the file through
> them. v2 says so in the commit message.
> 
>> s/will/may/ ?
> 
> Done.
> 
>> But also, why do we have to specify that only this flag is for
>> memfd_pin_folios?
> 
> The comment meant that the flag goes to memfd_pin_folios() and not into
> gup_flags. The type says that now, so in v2 the comment only says what
> the flag means.
> 
>> We should probably have a dedicated __bitwise type for that. See
>> fop_flags_t as an example.
> 
> Done: memfd_pin_flags_t.
> 
>> This function is getting ever longer and uglier :(
>>
>> Any chance we can move that into a helper?
> 
> v2 leaves the pinning code as it was, renamed to __memfd_pin_folios().
> memfd_pin_folios() is now a short wrapper: memfd_pin_writable() does the
> two checks and raises i_mmap_writable, and the wrapper lowers it after
> the pins are taken. The kernel-doc moves down to the wrapper.
> 
> Thanks for the review. v2 follows.
> 
> Ding Feng

