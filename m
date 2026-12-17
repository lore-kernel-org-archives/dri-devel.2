Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAF2A606A680
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 09:02:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=piisjs60
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4C26710E8A5;
	Thu, 17 Dec 2026 09:02:33 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012045.outbound.protection.outlook.com [52.101.43.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8C04110E8A5;
 Thu, 17 Dec 2026 09:02:26 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LwtgYyCIv0KoL9ziPEGgn7fal7coXEmNdmPWTMgINGYrN/Z+QmopfT0ZmoMLFdYAUvAYZZEMB/qDlhnQBmyrUyhEq8u1uv/N/qWbeyTb3UTrZ7QDfsJwH6vhWICQWri2kugN2nG91HrwyJimx1HIHZiX7sjeFmC5X8fFZsXMGbVoHhH7UlvkVkEHlK13z483eAPplJXMl9TZ1cxerCCghk8Kgtrw7Pw4LxcnH2oWwNkqBLc2YWcXwNuA4oqjcmLpZyffbN61DHs56J7J62AAKcfGTfVXgy9kLIHngZH3EejofFBKRc9Q4kspHF63r3UC+TIoftFloVX9d9R8ZPXQYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ezBJ1sa/tw1xQqCzizYcnj7y+Dy3B/bMDFuZtJ4ybgA=;
 b=RIvHuBmTLAq+B2rtt7k3vIWrMzEMMN/MlxX8Ly+JyQQk6ITlqK3E5WYsV9nOdZ+Zncc47KpFagzvBXnUL/mYiLsILmlY45DmB1XFxF2FPesJQoYgwb1UC7h5Axj+ot6HH99kYIwODVMvU1nnqvZoxpgAysEBzCoqWsipROfIdaws4+EpUWEC/J3QyzoJwEEQwzr+1pWi5oouo/JL2VYSnhHy+KZ/esz5bGWmb3MEK64w4kKK7RoBXb34e+U+W2st7ZATAnD2y/ZK+MoSMf3okcw+snLGIAvTlrfhmLr1fb7Hk1+2aP4cSdmBehFkmtT+KrGaoY1L5598sjnvD4uNzQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ezBJ1sa/tw1xQqCzizYcnj7y+Dy3B/bMDFuZtJ4ybgA=;
 b=piisjs60kFn5Wd7ZwOcKHMoGtjvZTN5cKS2dEam3S2CfGmuuXd5b+ij7FB3kQWKCC7AIFwdehLOMvbFoFn3Q6mvfsZBWzdK8fMaaVnHyNi4YJy2tqsaAUfpKCiiVKwlCY9QIotWqU8P1480aJWb8aUaRGXiD802sFlVvtgT9KE8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by DS7PR12MB8370.namprd12.prod.outlook.com (2603:10b6:8:eb::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 09:02:22 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0688.015; Thu, 17 Dec 2026
 09:02:21 +0000
Message-ID: <e972f065-e896-4080-8d9e-ce92f4e5b2aa@amd.com>
Date: Thu, 17 Dec 2026 10:02:16 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/prime: Respect the max segment size in
 drm_prime_pages_to_sg()
To: Bagus Hanindhito <hanindhito@bagus.my.id>,
 Robin Murphy <robin.murphy@arm.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 intel-xe@lists.freedesktop.org, Matthew Brost <matthew.brost@intel.com>
References: <20261216-drm-prime-max-seg-v1-1-7d2d3894730b@bagus.my.id>
 <0ff0f498-d5c9-40a0-8b67-bc84483186b6@amd.com>
 <6ea77e23-d2b7-441b-aee0-3fdeb87a6d2a@arm.com>
 <CAPAXV5=tTzKEHz3xPi-c-HKxZv3EXet1qi7_CfOdtmzp5rsMow@mail.gmail.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <CAPAXV5=tTzKEHz3xPi-c-HKxZv3EXet1qi7_CfOdtmzp5rsMow@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR4P281CA0157.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:ba::12) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|DS7PR12MB8370:EE_
X-MS-Office365-Filtering-Correlation-Id: a65e8d16-7d23-4c03-2c13-08df5c1c75b8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|1800799024|366016|23010399003|56012099006|4143699003|11063799006|261009223027099003|6133799003|22082099003|18002099003|261026140227099003|261102130727099003|261022075727099003|261022105027099003|261026121527099003|261028144727099003|261021121427099003|261021135927099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: OuewufwsdcOzEHcxIZcWOgA7ap/cUlecY6y2YneTWDhPgk0D7jZOOu4Df2cPBpgK/ecp7BW9Usy/kN0Imy8W9HbwS2wPto/Fd3t+Qyod3Dqjezir6YllQf62AE2UYwRjTIbPK0fn6cpyvsWuMllZSohP1G8992Benw//AuE2sy82Gk4KW+DyW/BuM5td/Xa488YhPi88Bn/5NvozbbenAf5d4ylGGvugKSR3CrVBdwkJJX+55uXanRDov8LbX+4/D1cXdGhI/2CcMofXHKsLKBP1uXqW9hrbWEEZfB2C/hY0lUq290pHGjcplywfB90DKiku4LDN2DmnOX409qDXUCuTnbPQxTyisyuHFiQDwGCNhbs4JKYd9NTAdAJerjXxCQ9/98VXxJrwwTeKNQSvEW086FSRpVLC9Lw9gUIvP7uy3idkxdatOJEgZ/oK55LFAig3A+qRaz5lF/GRk3Zk46sxH5Jv7NwxdnvqaEVAtHBEdk3v4ewlVKKKcUGp8veQclWCroBArcAAwRHCN2v7lbiy+4HsNU4+t0xUS994YgG/uVhdD9rqps8QDxAxpR4hRyxUNpivqmg1bnRa9Mu6W0SLrmhCEC/gyUFdeSSO+2DWrBoMuVXZO0jsXmZ/zS960caJ2IGwq9lTsa56NE6qi1oXYKfgvoBdiNtiRYeQUUY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(56012099006)(4143699003)(11063799006)(261009223027099003)(6133799003)(22082099003)(18002099003)(261026140227099003)(261102130727099003)(261022075727099003)(261022105027099003)(261026121527099003)(261028144727099003)(261021121427099003)(261021135927099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RGFOM1phRi9Uemd2c3BacEkvZjBMNjlDZ29SQnhia1JXaWU0L1RsSTZXNVZ2?=
 =?utf-8?B?TWRyZlYzQUROdVZMa21mWUZsblM1dkplQ2g0c1Fjc3cydnllWFhMaTN5Ymxn?=
 =?utf-8?B?U3gwdEFsdTZsaUN0Wjc4aWdpcitRZlpFYkdxVVROVENXTlEvd1pzbkZkWFcv?=
 =?utf-8?B?WVQvcnNncWVTOUduOG9vS1A2SzA5akY1VUxwVVM3TklTQW1RdThjaGxKUmxP?=
 =?utf-8?B?KzE3WW5JOWRVdUdjVmNBRHFodjlGRkltUmorNFBSV1YwcUo5QkZDKzd3eThi?=
 =?utf-8?B?cVhxRk1FU0RaWmdiS012SE5heTZzNmtUM3oxQkpmNEw1MmpueUV4anJtTkxM?=
 =?utf-8?B?WWhJb3pKd2o5S05qaTM4ckoxRng0TG9OQ2dvZ2ZlTHR2R2dBRFA0T2hDSm9X?=
 =?utf-8?B?RHRIdG10OW96MzlMZm9URUdVN3BuaXdzcHRCY0xqOElTNVo4OFdEMUpyb0ww?=
 =?utf-8?B?Y0h2dGV1eS9HMmNmbnpjRmpJM2MydTRkS1o0M1NEdUNDdTRIMktLY2xpUzJi?=
 =?utf-8?B?MVo2RERGYjdqSDdCS3AybFRPdnllVkRXalZHUFJ2bDBtVE9zdUlqbXJoWUdY?=
 =?utf-8?B?K3Mwd29iMVY4c1FVN3A5cnZSTk8zV3haZkZaVnhtM1VWUEk0WlhVdVM0NnM5?=
 =?utf-8?B?dEJMdVRraUhiczQyUVlNaW9yNjRsMFVMWko0UlJTNi9CaU5YTG94b2pqQ0pM?=
 =?utf-8?B?RGlZT0FoNmZnN1hCUVliRmZNcnVDaWNLY2M0UVBwZ0VPcXU5aUtoRjZQb3RW?=
 =?utf-8?B?UHpkZEZjN2FYbVVwNDhxU1owNDhzdU1DYzgwOXdvTUdqR05KNC8wTDJPdm9v?=
 =?utf-8?B?ZTlFcCtXTG0xKzFtbzMzK25IVU9QNnlyMC9FU1NvZ2ZPYisvTUF5emtXQVNF?=
 =?utf-8?B?RVhEY0Q4S0ZKQlFsSmh5THBhYkVLd3FrdWRtd1ZBOHdWNzlWWWFQdXVtc0Fz?=
 =?utf-8?B?QWNyMjFhOGc3T21OclN3d1htdGN2NTB3NEhuc2ZZcHEyNVJ0SUxITjhXMGtS?=
 =?utf-8?B?RU5BMHRYeFIrUFBOTjkrTy8xSldDZVFXNzdGa091YURxNGlDdFVSM3ZoYStw?=
 =?utf-8?B?VDd5QzYvbjFGUXpnVldSREZuYjRyWWgycXpxNk5WVy9pZHNjd08xVTZKZmYx?=
 =?utf-8?B?MjVmV3ZKVHVQOHgwNVFmTHI1OXlJS042N1ZvK3Z3QW9TRkFYU2oyWm1CZ1Fs?=
 =?utf-8?B?MWdOTktacUpCYXU4akh4U3htWnhDaUdNa09Qd3daVGRvdFBNWWhHbGt3YVBU?=
 =?utf-8?B?Z2czY0dLSmxjS09Tc2UzU2hXTWRzZjZxSGtWNUxtWEowekROVXp4V3pCMXlQ?=
 =?utf-8?B?RjFCWDg2aE00azQ0UGNTVGRiK1lydFYvS0p1UUlUL2NwM1dmeXU3ZDgwSWtZ?=
 =?utf-8?B?WkhPVUJLWlpKZThyK3RCeHlGcDhqcHZWbEkxdmV5eUxubk83UDRuTnUzQkVV?=
 =?utf-8?B?Q0Yzc2MvcmI4UWJ0d0dlLy9NNmNOQ1Y0VXlTeENJNE5IdGpTc25GVXE5VnR0?=
 =?utf-8?B?QnUyM3JKTXN4SzFaYmNlQ0w4N0orUnd5YUVFanZJQzltZ2xZekNzL3B5VXBY?=
 =?utf-8?B?L2orQTJjUHphM3Frd2hFcEVKQTh3NE9WczJGVEFRUktEbTBqRzlaQ0RFZlZ3?=
 =?utf-8?B?Sm9WZkRPdlp4VHp6Nm8yekdVZnQwUkNJNHBmSWlIS3VHUjJJbndBVVBpeHVO?=
 =?utf-8?B?YjZ1RWp1MDl5R0RneU4zaThuWG82RVZacWRkTEtHekloSXZKMXBGbitBaXMy?=
 =?utf-8?B?Wjl4a2ppVjF2OGtlY0hLbmo3OXB3NFY5MUlKNllFWjZXSVpYU3R6KzhWR0Mv?=
 =?utf-8?B?UTV3Y0hKOGlHcGtMWk40RUN1WHF2dmEyTXNGU1I0OHNuZzc2bXJpRitIektW?=
 =?utf-8?B?R0FxK25vK2hVTVdZYWFRZDA1L0ZrT0lZdXNBTDJrR2l5SFR6OWpFbklEMXdK?=
 =?utf-8?B?VHZhdnpOL3MzQk5VNnVLbWExOVI0eVhiTVJTMFpqVzY2N0lLaEp1R0pzQk5L?=
 =?utf-8?B?UkEvTmFuU3QxTHk5WU00UnY2alNYR3UvYzVRRDZUOFZMUWtnelcvdzV5bHVV?=
 =?utf-8?B?OXdESWlqZE9mYWRnNVE4QnJXVUFMOWxHbDlhSERKUkl0WXhIT1BwSGppMHM1?=
 =?utf-8?B?YzdJN0REOW5NZWM4YlF6cGR0dFFlaFRGdkhYR2hnaC9ja1ZCMy9sMGdhNThS?=
 =?utf-8?B?RnpQN2svR1YvSCtOLyttK0dpY0dVQ1lNR3lzcFF4UXE1eEpiMkF3SHpxaHhl?=
 =?utf-8?B?U3pFZmNvK2hENG5JKzBlV3h4Qkx2bXkxUStLTTZvb201Q1duT0FSM3Z1eGV0?=
 =?utf-8?Q?SD55UvtyABg499c4zD?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a65e8d16-7d23-4c03-2c13-08df5c1c75b8
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 09:02:21.6940 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ETKAx6W9AN5jga56v+RbAY+ZhCuF0fgAVSAbFtAk23BikgYFTGBYxiHz/80t0EVn
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB8370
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



On 12/16/26 21:27, Bagus Hanindhito wrote:
> On Wed, Dec 16, 2026 at 05:08:05PM +0000, Robin Murphy wrote:
>> On 16/12/2026 12:14 pm, Christian König wrote:
>>> On 12/16/26 04:49, Bagus Hanindhito via B4 Relay wrote:
> [...]
>>>> Drivers that do not call dma_set_max_seg_size() get the default limit
>>>> of 64 KiB, which is also the PCI default, so their exported sg tables
>>>> can have more and smaller segments than before.
>>>
>>> Yeah that is clearly a no-go.
>> TBH, for the regularity with which this seems to come up, if we don't
>> anticipate any real DRM device having the DMA limitations of a 1990s ATA
>> controller, I wonder whether we shouldn't just do something like the
>> below...
> 
> Thanks, that would solve the 64 KiB problem. For PCI devices the
> default boundary of 0xffffffff gives 2 GiB, which also keeps a segment
> plus its boundary padding below 4 GiB, so drm_prime_pages_to_sg() could
> then use dma_get_max_seg_size() without hurting drivers that never set
> it.

I think drm_prime_pages_to_sg() should *not* use dma_get_max_seg_size() in the first place.

As far as I understand it that function is really only for >20 year old HW and affects how the sg table should be used and *not* how it should be constructed. See arch/x86/kernel/amd_gart_64.c for an example.

We should either have a static limit which prevents sg->length from overflowing in drm_prime_pages_to_sg(), similar to what i915, amdgpu and pretty much all other drivers do.

See function i915_sg_segment_size() as example: size_t max = min_t(size_t, UINT_MAX, dma_max_mapping_size(dev));

As an alternative we could change dma_max_mapping_size() to not return SIZE_MAX by default when iommu_dma_map_sg() can't handle it. That should most likely be UINT_MAX instead.

Regards,
Christian.

> 
> One detail: drm_prime_pages_to_sg() uses drm_dev_dma_dev(dev), which is
> dev->dma_dev for drivers like udl and gud, so the check would need to
> look at that device rather than dev->dev.
> 
> Christian, thanks for the swiotlb note. I will drop that comment.
> 
> If you are both fine with this direction, I can send a v2 as a series
> with Robin's change first and the drm_prime change on top, and test it
> on the B70 setup again. Robin, would you rather send your patch
> yourself, or may I include it with your Signed-off-by?
> 
> Thanks,
> Bagus
> 
> On Wed, Dec 16, 2026 at 11:08 AM Robin Murphy <robin.murphy@arm.com> wrote:
>>
>> On 16/12/2026 12:14 pm, Christian König wrote:
>>> On 12/16/26 04:49, Bagus Hanindhito via B4 Relay wrote:
>>>> From: Bagus Hanindhito <hanindhito@bagus.my.id>
>>>>
>>>> drm_prime_pages_to_sg() limits the segments of the sg table it builds
>>>> with dma_max_mapping_size(). That is the largest mapping the DMA backend
>>>> can handle, and the direct and IOMMU backends return SIZE_MAX for it
>>>> unless swiotlb bounce buffering is used. The segment size limit that
>>>> drivers set with dma_set_max_seg_size() is not used, so physically
>>>> contiguous pages are merged into segments of up to 4 GiB - 4 KiB.
>>>>
>>>> xe sets that limit to 2 GiB - 4 KiB, because with larger segments the
>>>> padding that iommu_dma_map_sg() adds for the segment boundary can
>>>> overflow the 32-bit sg->length. Its dma-buf exports of system memory
>>>> BOs did not get the limit, and a second GPU behind an IOMMU failed to
>>>> import BOs larger than 4 GiB. A pending xe fix builds that sg table
>>>> itself [1].
>>>>
>>>> Use the smaller of the two limits, min_not_zero() of
>>>> dma_max_mapping_size() and dma_get_max_seg_size(), as suggested for
>>>> the same code in videobuf2 [2].
>>>>
>>>> Drivers that do not call dma_set_max_seg_size() get the default limit
>>>> of 64 KiB, which is also the PCI default, so their exported sg tables
>>>> can have more and smaller segments than before.
>>>
>>> Yeah that is clearly a no-go.
>> TBH, for the regularity with which this seems to come up, if we don't
>> anticipate any real DRM device having the DMA limitations of a 1990s ATA
>> controller, I wonder whether we shouldn't just do something like the
>> below...
>>
>> Cheers,
>> Robin.
>>
>>
>> diff --git a/drivers/gpu/drm/drm_drv.c b/drivers/gpu/drm/drm_drv.c
>> index 0cdc606af8d1..d52be252fc31 100644
>> --- a/drivers/gpu/drm/drm_drv.c
>> +++ b/drivers/gpu/drm/drm_drv.c
>> @@ -29,6 +29,7 @@
>>   #include <linux/bitops.h>
>>   #include <linux/cgroup_dmem.h>
>>   #include <linux/debugfs.h>
>> +#include <linux/dma-mapping.h>
>>   #include <linux/export.h>
>>   #include <linux/fs.h>
>>   #include <linux/module.h>
>> @@ -1055,6 +1056,22 @@ static void remove_compat_control_link(struct drm_device *dev)
>>         kfree(name);
>>   }
>>
>> +/* Drivers forgetting to set max_seg_size is a common issue */
>> +static void drm_dev_check_dma_parms(struct device *dev)
>> +{
>> +       size_t sz;
>> +
>> +       if (!dev->dma_parms || dma_get_max_seg_size(dev) != SZ_64K)
>> +               return;
>> +
>> +       sz = rounddown_pow_of_two(dma_get_seg_boundary(dev));
>> +       if (sz == SZ_64K)
>> +               return;
>> +
>> +       dma_set_max_seg_size(dev, sz);
>> +       dev_warn(dev, "max_seg_size apparently not set by driver; adjusted to %zu\n", sz);
>> +}
>> +
>>   /**
>>    * drm_dev_register - Register DRM device
>>    * @dev: Device to register
>> @@ -1126,6 +1143,8 @@ int drm_dev_register(struct drm_device *dev, unsigned long flags)
>>         drm_panic_register(dev);
>>         drm_client_sysrq_register(dev);
>>
>> +       drm_dev_check_dma_parms(dev->dev);
>> +
>>         DRM_INFO("Initialized %s %d.%d.%d for %s on minor %d\n",
>>                  driver->name, driver->major, driver->minor,
>>                  driver->patchlevel,
>>
> 
> Bagus sent from smartphone; Apologize for brevity.

