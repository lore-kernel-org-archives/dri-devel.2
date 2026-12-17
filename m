Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E283606A32D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 12:57:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=qQT8SSSP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 92FAC11300B;
	Thu, 17 Dec 2026 12:57:27 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012047.outbound.protection.outlook.com [52.101.43.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 82BC910E045;
 Thu, 17 Dec 2026 12:57:20 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VUU11TEabbG+4sQcmC02YeTNN8gz3hqGGq16eRouUYkvlHejI8faEqwFeLSEdlc5s7NTYYQtQpQcjP24njD2S/XDWmNnT6rbrUlc560gKOjcnXAjkdR7eDo3oRPlAc0/YEGXYQk+3nFdHOa3FJ/boCbkk3232fVNKV6+EuJH0Itci79+sCni9DkfSkhxgvDSBPRWBKAkom8CcPTTYTFIyTvm16mRm+2AW8I3hJd3k98CHAIlFx9YoM/i22l2TN3uq2LBK3Lvp5icQhHDInsDztZtxsXFlBr62ZFKlVmRbpInuR6WFDaLa8WB6HtvcFe9A2aag70Oz1uItVOtnkyryQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8VHin8/dGorE5jll4B+WB8RIbi2mSKLMli/UQeWwp9k=;
 b=oAoZlYALhy5c+UZAl9mt9k5TRUunuN5oEIBz7GBSnC3Xxc4QrKVAq72Ie/AdRpVEAakgu4CUwZjhvrA/5pyrQ6zMxHgaYeQg33YNOtET6L1S2gUKxkYx5v9adFj6ovtq/+9DfHCnjf8r7vtXSjtAbeafUeZSLhrk5bSL0QtKhCidjjQEReWWNcqT+XDuMBfJ8BiGvaT6W1jk+6lCT/JWfL20GExBFc0WKQbc5gJHpEaQtWnDOyg+tIjtNsRfTJqKTPOYMnzaCtxcMGHAYcpGW3d7ktVzeZdMuy2D7D+EzyEOUKTWgK9mFfQlKL5fvsy/fOhjATIx9SS6ZZHhs92Rhw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8VHin8/dGorE5jll4B+WB8RIbi2mSKLMli/UQeWwp9k=;
 b=qQT8SSSPCpHLlp0wW0GHnF5iaetzwxrVZiIcLj5Q2XxigjeHjQgNZu9S5KwyJKzaLza9XBpQ8geXAwNE3dB9bGIo70h61zqtAJ+Q2MZDIJJIrlkOClRWxtC6y7HFx0nSc8tptQDg7r+72XNB9zS1SWhOnzCFDBHqyxwa4ZzWRB8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by PH7PR12MB9176.namprd12.prod.outlook.com (2603:10b6:510:2e9::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 12:57:17 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0688.015; Thu, 17 Dec 2026
 12:57:16 +0000
Message-ID: <760fee64-d35a-4447-a7a5-25f4cef98b21@amd.com>
Date: Thu, 17 Dec 2026 13:57:11 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/prime: Respect the max segment size in
 drm_prime_pages_to_sg()
To: Robin Murphy <robin.murphy@arm.com>,
 Bagus Hanindhito <hanindhito@bagus.my.id>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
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
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <f94d9af4-bb61-4867-a6a3-07fff3fa129f@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR2P281CA0035.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:14::22) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|PH7PR12MB9176:EE_
X-MS-Office365-Filtering-Correlation-Id: 1a0c4fc5-d530-4320-7446-08df5c3d46c3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|7416014|376014|1800799024|366016|22082099003|18002099003|261026140227099003|261022075727099003|10067099003|261026121527099003|261021121427099003|261021135927099003|261009223027099003|261102123227099003|261102130727099003|261021123027099003|261022105027099003|261028144727099003|6133799003|4143699003|5023799004|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: LXrnJclJ8+6xW/mxRN0Q+2DvpMPxO6zxl99LqWYgKrcnxV7JMQzqA9SZduziCg50bVivDdOUoMlxVO51HjRTnrD4ztJuXRH+ZAwKQPP7Ofb+en1P1zWN5frJjBDHRpIxz/nTrQWH1SkAE7rsu9XSvSjVOeLmeI1DdKr+6lS0M+3PcDmXZgARVYfbJqrLVkkGklxUS0Hq7imyOWNpVtqx0o9BYlBF7WD5Kg4VGOQiNsmR9aBUvxrzIxOHeqSUEgqrMtROjvg7BzDpLymqurGXcKBGxQM+VrYsQGfPiqMZY/MClX7b/xQQcFt+UpzNiSVtdjGeThnnATK7/0a6vRtzhphGoz+HUteOJwr774xIwg5L4OT6nG/C4NKfnqMOKEJ5q5ahC9mg2Agy0YxXcSR7sFbGs7J3dZl662q7hJCSuFVUf6bL0Og4ese7RLaxUynslmbiC3sull4WtTxTNSj1v7Ax0v2kVi6bxjYllEPTohUldVriZATTfwJW/UXEYpyNOABaiY6UU6fg2Polj0+XDSk2gs2TCd3gj681QFt/8bzrEB6Ox5WQcTL8tPUJSQnGqTlg7Wx6TjVSq2+B6D2jja5/j98GmuXHq9MKepTGvT//h2Tqgz4EbYsteRuojr/IHqn7/uIxs87JFP4MEDEFplB1KdnOxG4xQUb8N1ShX6w=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(7416014)(376014)(1800799024)(366016)(22082099003)(18002099003)(261026140227099003)(261022075727099003)(10067099003)(261026121527099003)(261021121427099003)(261021135927099003)(261009223027099003)(261102123227099003)(261102130727099003)(261021123027099003)(261022105027099003)(261028144727099003)(6133799003)(4143699003)(5023799004)(11063799006)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QWVUcVBDaHFhNnp2bGt3djNkUUVqUHZHSEJFZFMweWdsTFBZREpsMklNUVZD?=
 =?utf-8?B?ak85MlRrYnI1cVhQWklFV0o5bmtHdzU0b1ErK2JYck85L2RnYlArdXpuUUNm?=
 =?utf-8?B?Sk1OcmdhVHpkK2lobXFyYnl6TGZUSE1ScUFQdjQ0TmQvRzhCSkE5aDlNcDk2?=
 =?utf-8?B?QVpaQzFWdjcycWdNeDZ4bHRkQ1ZhRW5zL1VkTnVPK0FkaTNPZ1JXcE5PTFcz?=
 =?utf-8?B?ME1vTWdVb3FwNEJnYUUzNUQxdXRKRUlTeWgyQ21tM0JMNW5rdDNvWDNNSnQ1?=
 =?utf-8?B?ZncvZURDdlVVUVhRQ0NwdHlwcXJTTCt4ZVczaWdndFRTdW9pQ1NicG05b0JG?=
 =?utf-8?B?R2lLeDJHbVNRVytkRHd1VmVUV29MLzJ4THZCenZPM3BFQ0tDSUpDYVdlNnc1?=
 =?utf-8?B?ZTJOd3FydldPOThOb3hMRXoxZ3Rqa3pjM0h6MWZaaC93TDdlNFRUZlgybWFL?=
 =?utf-8?B?VmZYUkFGMDZqVGxXL1ZYcThYTTM2YTJvUzczNnBNbWt6Z0loWWcvRUZydXdt?=
 =?utf-8?B?NFdOSERZRGJkTHptNnM2VEtPaWJBTDVoREtwZlNyVVZDbVc0T0crWS8wU2xG?=
 =?utf-8?B?THR2N2VKZitVQ0VBbUFOUkRERERUTmlkNmJKMlZnZFh3ajNMWExzQm9KcDRx?=
 =?utf-8?B?N0JMVlFIUzNFU0RpSTBEbXJoa3JuaVBJTDRmMjk3aG94OUFpVnAxRVR5K1Bw?=
 =?utf-8?B?Y1kyRXlvZE5GdjYrd2lLNnNYZXFRUmFDdjBPbFBoelpPTnpKc29UeUNtelJV?=
 =?utf-8?B?alNaWnVwcDEyY0RkL29Oc0o4a2Z2VDBtemkzMi80bVdkSUdVNFB1blplNGhy?=
 =?utf-8?B?eEY2SlNCYVkzclc4U1A1V3ZDMW1TclNkdEJyeUZadmZJZk8rNFVxTGRhM2po?=
 =?utf-8?B?UW50aVpiSU1WU3dTVkpzbHhqR0tGV2JmSEhIUjRPbTByN1VtdGRvREZ5Qks0?=
 =?utf-8?B?Um5tbktYTWREeFVibVNjREgrN2ZYSkZtcEV0dEtrTWZEZFArUi8wbTkyNGFa?=
 =?utf-8?B?NktkVHNuK25Nblg5SGE5WEF6S1FIOHA5eWpwMXpoRlJ1S282RHRqSSt4Z0E5?=
 =?utf-8?B?Wkp6eVJtS1BVa045VlNFdUZPaFowb2lNYVAzTWJhTkdTZHVTMENoeEk1am9I?=
 =?utf-8?B?aFpTWjBMblVYZi93cXByUXJPMTNaa1JzT0RVMWdpWlBqOWdNamlMYXFTa205?=
 =?utf-8?B?cGtFZ05xQ3V3NWRCaW1VWjBVWUVHYjNFYUR3bjlIWWpMSG9pNFFiOTZ5ay9Q?=
 =?utf-8?B?ZWhIWE1uOVU0NmlWRnRlU0xUTXIwSVk5ZnRMT2liNnhmc3E5bThMTGpURzhp?=
 =?utf-8?B?ZnkzRWRQSDlaY1hJVDU1RGdidnk3SVk4MTBGVEpJcm5tWUJ0RnpxMGJibzhi?=
 =?utf-8?B?WXZsUTV0WklyWEU1MFM3Ui9Oa3Y3U29YYUZyMFdoMnZjM3lSYVVSNERmbDVJ?=
 =?utf-8?B?NW5KOEFFYXdGRVFKeE1CVysxT3lBWTJwakhyRklPNjZFYVBpUDBQOEVNbVNu?=
 =?utf-8?B?MU9nZTBqQ3AzT2N2S1VNRTJDL1JWL0FmWmkyaEFHaUI4enp4Qmd6eTREVTlv?=
 =?utf-8?B?bjBvSVQ1Z24zTVZ6ODFTbVJCVGROelZ3QWN3M3A1MFpWck5jNkYxRnRFcnYy?=
 =?utf-8?B?NkNQbmpwbEx0bFhaYmVVVWloQlU0R1FsZ3FKL3IrQ3Bldzh6Y2dJYzNVY0hU?=
 =?utf-8?B?T21zejl1YnNpZHlWUitpcW5nV0h3K1FISkI2SmhhL1krdU12bnBwQU82ZmZH?=
 =?utf-8?B?MjZpUFBOQzhkOXJWckcyUk1UWVRhVXNEbEx5OXNndmpObENyc01seFhZUHR0?=
 =?utf-8?B?eXBabkgzSi9EZFFFaDIvK1NZemxNeDNNRERGS2lRbVpYUEFPS2F3YjRHZnpE?=
 =?utf-8?B?ZjFHMVNaMUY0eWMrZCtmRW4rZkowZ2k2L2JaVFM2Q0tJNEQvL0xqTm1oSW5J?=
 =?utf-8?B?RitURmlOSVVuYlZCdStmZ1NyR3hqbWQ4ZldXN2FKcVp4TDQxTzlnMUVIbm95?=
 =?utf-8?B?aytFbmk1TUhkamhubmI1TEN4clBsRXUwN1I4bnNXM1h0aTBMSkZDOVBvL0hJ?=
 =?utf-8?B?UFFFallFMVVFZXg3ejB6SXhmZW9EREtIQkgrUnluRFkzdlpBQlFYVllOQ1Jt?=
 =?utf-8?B?SFFBZHdGRS90RThxaHJZMFUwc25JWjg5SEhaWDRkZGlQeTNYdmtXbWV5UCtU?=
 =?utf-8?B?dlpIVXRFdUxRbU1nZ0VjcDhPMjk1RWdwWDQxcU5VTkFhb1VEOXR4SG11WG01?=
 =?utf-8?B?dnJFOVhUenpPcDNIY0NIVVFKNGJqcnRvWm83aEtiQ0cxcXdrLzlFZHd0bFVI?=
 =?utf-8?Q?vLgxb4SIc+WNbkrc61?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1a0c4fc5-d530-4320-7446-08df5c3d46c3
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 12:57:16.1819 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iYTVUyndrSXX7j0IVniZAfv813Jhz+xIHWyRakqy40Yz3RFtejHe5D32RjBeX05f
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB9176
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

On 12/17/26 12:36, Robin Murphy wrote:
> On 2026-12-17 9:02 am, Christian König wrote:
>>
>>
>> On 12/16/26 21:27, Bagus Hanindhito wrote:
>>> On Wed, Dec 16, 2026 at 05:08:05PM +0000, Robin Murphy wrote:
>>>> On 16/12/2026 12:14 pm, Christian König wrote:
>>>>> On 12/16/26 04:49, Bagus Hanindhito via B4 Relay wrote:
>>> [...]
>>>>>> Drivers that do not call dma_set_max_seg_size() get the default limit
>>>>>> of 64 KiB, which is also the PCI default, so their exported sg tables
>>>>>> can have more and smaller segments than before.
>>>>>
>>>>> Yeah that is clearly a no-go.
>>>> TBH, for the regularity with which this seems to come up, if we don't
>>>> anticipate any real DRM device having the DMA limitations of a 1990s ATA
>>>> controller, I wonder whether we shouldn't just do something like the
>>>> below...
>>>
>>> Thanks, that would solve the 64 KiB problem. For PCI devices the
>>> default boundary of 0xffffffff gives 2 GiB, which also keeps a segment
>>> plus its boundary padding below 4 GiB, so drm_prime_pages_to_sg() could
>>> then use dma_get_max_seg_size() without hurting drivers that never set
>>> it.
>>
>> I think drm_prime_pages_to_sg() should *not* use dma_get_max_seg_size() in the first place.
>>
>> As far as I understand it that function is really only for >20 year old HW and affects how the sg table should be used and *not* how it should be constructed. See arch/x86/kernel/amd_gart_64.c for an example.
> 
> How it is constructed is an inherent part of how it is used. If you're building a scatterlist for a DMA operation, you have to take the constraints of that DMA operation into account.

Nope, that is a bug I have pointed out many times :) See DMA-buf is abusing the sg_table as container for DMA addresses and that is what drm_prime_pages_to_sg() is good for.

How those addresses need to be spitted is irrelevant for this use of the container.

You only need to take that into account when iterating over the addresses inside the container again, and that is an intentional and very important optimization.

> Yes, the dma_map_sg() implementation may merge multiple physical segments into a single DMA segment within the given device's segment size/boundary limits, but it cannot do the opposite. If you pass a scatterlist of a single 128KB segment while also saying that no DMA segment may be more than 64KB long or cross a 64KB boundary, there is nothing that any dma_map_sg() implementation can do to correctly satisfy that impossible request, and this is why dma-debug warns about it.
> 
> See how max_segment_size is used all through the block layer when constructing requests, e.g. bvec_split_segs() - yes it uses its own internal queue_limits representation of the value, but that is synced to dma_parms in scsi_init_limits().

Yeah, I know. It's just that DRM/DMA-buf is using (abusing) sg_tables in a completely different way which is incompatible with the block layer for example.

> Sure you can say "oh but that doesn't matter for DRM because no supported DRM device would have such limitations", but for as long as DRM continues to use dma_map_sg(), the way to communicate that to the DMA layer is by setting the limits to large-enough-to-not-really-matter values, either in every individual driver, and/or as some centralised policy.
>
> Note that in practice it's only IOMMU-based DMA API implementations which bother with segment merging, so yes, at a glance the 20-year-old "legacy" architectures might appear overrepresented in this respect, but only because all the modern ones have now converged on iommu-dma.

Well it's actually documented that you *can't* use the sg_tables the DRM subsystem and DMA-buf produce with the iommu API, it's just that some drivers did it anyway before anybody had a chance to stop them.

We now have debug code to bail out and prevent iommu_map_sg() from working and are in the process of deprecating all that abuse of sg_tables, but that will take more time.

So trying to make the sg_tables the DRM subsystem produces work for anybody else is probably fruitless, that stuff is in the process of being removed anyway.

Regards,
Christian.

>> We should either have a static limit which prevents sg->length from overflowing in drm_prime_pages_to_sg(), similar to what i915, amdgpu and pretty much all other drivers do.
>>
>> See function i915_sg_segment_size() as example: size_t max = min_t(size_t, UINT_MAX, dma_max_mapping_size(dev));
>>
>> As an alternative we could change dma_max_mapping_size() to not return SIZE_MAX by default when iommu_dma_map_sg() can't handle it. That should most likely be UINT_MAX instead.
> 
> It's not really about overflow in one particular DMA API implementation, this is a fundamental aspect of the scatterlist design. Sure it's a bit of a pain, and certainly one of the many reasons why nobody likes scatterlists much any more, but it is what it is.
> 
> Thanks,
> Robin.
> 
>>
>> Regards,
>> Christian.
>>
>>>
>>> One detail: drm_prime_pages_to_sg() uses drm_dev_dma_dev(dev), which is
>>> dev->dma_dev for drivers like udl and gud, so the check would need to
>>> look at that device rather than dev->dev.
>>>
>>> Christian, thanks for the swiotlb note. I will drop that comment.
>>>
>>> If you are both fine with this direction, I can send a v2 as a series
>>> with Robin's change first and the drm_prime change on top, and test it
>>> on the B70 setup again. Robin, would you rather send your patch
>>> yourself, or may I include it with your Signed-off-by?
>>>
>>> Thanks,
>>> Bagus
>>>
>>> On Wed, Dec 16, 2026 at 11:08 AM Robin Murphy <robin.murphy@arm.com> wrote:
>>>>
>>>> On 16/12/2026 12:14 pm, Christian König wrote:
>>>>> On 12/16/26 04:49, Bagus Hanindhito via B4 Relay wrote:
>>>>>> From: Bagus Hanindhito <hanindhito@bagus.my.id>
>>>>>>
>>>>>> drm_prime_pages_to_sg() limits the segments of the sg table it builds
>>>>>> with dma_max_mapping_size(). That is the largest mapping the DMA backend
>>>>>> can handle, and the direct and IOMMU backends return SIZE_MAX for it
>>>>>> unless swiotlb bounce buffering is used. The segment size limit that
>>>>>> drivers set with dma_set_max_seg_size() is not used, so physically
>>>>>> contiguous pages are merged into segments of up to 4 GiB - 4 KiB.
>>>>>>
>>>>>> xe sets that limit to 2 GiB - 4 KiB, because with larger segments the
>>>>>> padding that iommu_dma_map_sg() adds for the segment boundary can
>>>>>> overflow the 32-bit sg->length. Its dma-buf exports of system memory
>>>>>> BOs did not get the limit, and a second GPU behind an IOMMU failed to
>>>>>> import BOs larger than 4 GiB. A pending xe fix builds that sg table
>>>>>> itself [1].
>>>>>>
>>>>>> Use the smaller of the two limits, min_not_zero() of
>>>>>> dma_max_mapping_size() and dma_get_max_seg_size(), as suggested for
>>>>>> the same code in videobuf2 [2].
>>>>>>
>>>>>> Drivers that do not call dma_set_max_seg_size() get the default limit
>>>>>> of 64 KiB, which is also the PCI default, so their exported sg tables
>>>>>> can have more and smaller segments than before.
>>>>>
>>>>> Yeah that is clearly a no-go.
>>>> TBH, for the regularity with which this seems to come up, if we don't
>>>> anticipate any real DRM device having the DMA limitations of a 1990s ATA
>>>> controller, I wonder whether we shouldn't just do something like the
>>>> below...
>>>>
>>>> Cheers,
>>>> Robin.
>>>>
>>>>
>>>> diff --git a/drivers/gpu/drm/drm_drv.c b/drivers/gpu/drm/drm_drv.c
>>>> index 0cdc606af8d1..d52be252fc31 100644
>>>> --- a/drivers/gpu/drm/drm_drv.c
>>>> +++ b/drivers/gpu/drm/drm_drv.c
>>>> @@ -29,6 +29,7 @@
>>>>    #include <linux/bitops.h>
>>>>    #include <linux/cgroup_dmem.h>
>>>>    #include <linux/debugfs.h>
>>>> +#include <linux/dma-mapping.h>
>>>>    #include <linux/export.h>
>>>>    #include <linux/fs.h>
>>>>    #include <linux/module.h>
>>>> @@ -1055,6 +1056,22 @@ static void remove_compat_control_link(struct drm_device *dev)
>>>>          kfree(name);
>>>>    }
>>>>
>>>> +/* Drivers forgetting to set max_seg_size is a common issue */
>>>> +static void drm_dev_check_dma_parms(struct device *dev)
>>>> +{
>>>> +       size_t sz;
>>>> +
>>>> +       if (!dev->dma_parms || dma_get_max_seg_size(dev) != SZ_64K)
>>>> +               return;
>>>> +
>>>> +       sz = rounddown_pow_of_two(dma_get_seg_boundary(dev));
>>>> +       if (sz == SZ_64K)
>>>> +               return;
>>>> +
>>>> +       dma_set_max_seg_size(dev, sz);
>>>> +       dev_warn(dev, "max_seg_size apparently not set by driver; adjusted to %zu\n", sz);
>>>> +}
>>>> +
>>>>    /**
>>>>     * drm_dev_register - Register DRM device
>>>>     * @dev: Device to register
>>>> @@ -1126,6 +1143,8 @@ int drm_dev_register(struct drm_device *dev, unsigned long flags)
>>>>          drm_panic_register(dev);
>>>>          drm_client_sysrq_register(dev);
>>>>
>>>> +       drm_dev_check_dma_parms(dev->dev);
>>>> +
>>>>          DRM_INFO("Initialized %s %d.%d.%d for %s on minor %d\n",
>>>>                   driver->name, driver->major, driver->minor,
>>>>                   driver->patchlevel,
>>>>
>>>
>>> Bagus sent from smartphone; Apologize for brevity.
>>
> 

