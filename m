Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF14E606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 13:48:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=eG5nSkMJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2226F10E730;
	Thu,  3 Dec 2026 13:48:26 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011037.outbound.protection.outlook.com [52.101.57.37])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F268110E730;
 Thu,  3 Dec 2026 13:48:19 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KRXGYCkfW5O7otJaCD9DztjHmTEVZV81EhK8OamgR64Yvcb67R0Q0vPUtBcdBsmQrzYCtTUZwgndAODsbJyu9UqCRL9YkynL7/kN0x3eWqhI8oDCiTkj6QWFdCbbPKStvWlFaLiSfxoi9wqd0P34IX9kgh/AS/AT/1z2R8XW9P5s2gcI7XP65RqWBuvS39zwIQ20lHBTC+8i0r7u23ff1bO+nkdyPb+jT1tgIOoRDkE4NeuHKOBY5B1YXfdqhH9hLbyCWjmu4FWSH6uDYlic3GIpCxd3sKzO5cTFnxE7gpKvNq81T1bXurF39QDyuRvJwkPBleYRvuZQqCssmE5uGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vcwSY+6vG9Of5pHKlClb6FHSJlEtbKRkt9vRKd5qHwQ=;
 b=QitXFyuaWrGGbLn8UNn5tP32b0XmHV76Iu2Uzf5H4yiCFQEWPqzrnhgUzeKoh+2KG3f30ROD9qSUoOG09+u0EDK1nbMRYjFqdQCMvpVpN6jqlB8XnbfxuedW8NPHif5fkJzl15qIgs8c+Jk8Z3Jr70c0fRtgTMdSGf1mQi1DRIu0jKgDhxvjXllaFzVGuqvBtfapXpFqbZJXseKLSyBEVaMkF2VvxMiFM9JmlqUvMVpcWOBzh2yusOYOZm4M4hTfPmaauLYQGmdOmuY95G52k5VfmAERswzrsfb7NfOar9IzHYIb+JxmkmYY886SGAO+1eC7BWGFzGYbKdIIS+Z55Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vcwSY+6vG9Of5pHKlClb6FHSJlEtbKRkt9vRKd5qHwQ=;
 b=eG5nSkMJTb5XwiLLrnk7zApqwX8+TaNCcG6ij3+f6FyftWGfU1JzsQbpgw+/G9xfgisCZQNx5nciTLxMEm5CJVBOoFJDzEGK0AmnsHWa6gRqR0zsOHYStWNuzreyeWo8lZo/kKxQn4wSnqDhrxRgVqFgkzxGaD1JaKXH420Ttt0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5039.namprd12.prod.outlook.com (2603:10b6:5:38a::18)
 by PH7PR12MB6719.namprd12.prod.outlook.com (2603:10b6:510:1b2::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 13:48:12 +0000
Received: from DM4PR12MB5039.namprd12.prod.outlook.com
 ([fe80::762:6408:ca99:701d]) by DM4PR12MB5039.namprd12.prod.outlook.com
 ([fe80::762:6408:ca99:701d%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 13:48:11 +0000
Content-Type: multipart/alternative;
 boundary="------------2pqFtjQj00ZaME8wqndvkrMh"
Message-ID: <30ee74fe-f1bf-42a2-912f-5f7d5260b64d@amd.com>
Date: Thu, 3 Dec 2026 19:18:05 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 1/2] gpu/buddy: find range-biased blocks in the free
 trees
To: William Palacek <William.Palacek@amd.com>, dri-devel@lists.freedesktop.org
Cc: intel-xe@lists.freedesktop.org, Matthew Auld <matthew.auld@intel.com>,
 Sanjay Yadav <sanjay.kumar.yadav@intel.com>,
 Joel Fernandes <joelagnelf@nvidia.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 linux-kernel@vger.kernel.org
References: <cover.1795094029.git.William.Palacek@amd.com>
 <752ba6bacdf0a76cb9dd6187382ef3f33b0aa15a.1795094029.git.William.Palacek@amd.com>
Content-Language: en-US
From: Arunpravin Paneer Selvam <arunpravin.paneerselvam@amd.com>
In-Reply-To: <752ba6bacdf0a76cb9dd6187382ef3f33b0aa15a.1795094029.git.William.Palacek@amd.com>
X-ClientProxiedBy: MA5P287CA0211.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1ab::17) To DM4PR12MB5039.namprd12.prod.outlook.com
 (2603:10b6:5:38a::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR12MB5039:EE_|PH7PR12MB6719:EE_
X-MS-Office365-Filtering-Correlation-Id: 815fafc4-0fb1-476f-207d-08df5144120a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|5023799004|4143699003|11063799006|18002099003|261009223027099003|8096899003|22082099003|56012099006|10067099003|261026121527099003|261026140227099003|261028144727099003|261021123027099003|261102123227099003|261022105027099003|261102130727099003|261021121427099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: xMNHTl5mhhYvYcic0HF7fAbZeWFHihBBSyu1LVtGfU5PHNE7CmLgbflMTAemANRzr8siO6ilvRuuDpdYRKzLEZxLLra7UWaWdSZVcHEinHgDGcMMSif49m27MTSOFIqA1ZShZ8CAkQnc11rLpFmIyQvYqCWdGCVV96B8Ym/dusKCecE1SA7Lc72sC+HO4/l7v5BeQdWVVEx3p4zl2xXHz6MEUpFE8R6V3PyRe8vSE51crHPyVc8FrsmE5+0jKJMcJLaIzKhlcuTOBlWMDR8Ji8mbnGK21yk6BdNIgDFZ2QWlhbYJMsDUaAYIs/k3yDEGLUDQvHVFZf0GBIJxx78+HJh72nm0TB9I2KJBO4fq9qOkYCq23zaXQhlufTk0To0oaFrzt4vCyBviz9sJ1MEb/vGfNLSb0BxOHegZl0yvbfwdBPEvWjo0QZJ4NvD6K39sBoM1LuW5mi5fQS37P+YKDBbq4HYjeKSArLMBQf79gd3Qxs+BVJTf0FkZ1pv6w04KzcTergeY7jU2OwS4R2t8/nq1QyXHtztDIwVFlDI09X7lyN8HnF7UBgesL1j8C8G/VGvJnWaOnsonnPGRdiFOnt+f3gowCNfDaNdMCEK9JVvHBiGzobydbvg4uTPbAGILIWRbEgn1n34dbZyGObutsrtBVfcH9xWHzLsCeJDrJaA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR12MB5039.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(5023799004)(4143699003)(11063799006)(18002099003)(261009223027099003)(8096899003)(22082099003)(56012099006)(10067099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021123027099003)(261102123227099003)(261022105027099003)(261102130727099003)(261021121427099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cFZpYXVNVEdWS2RYQk9naVF0ZXBMZStJSllJa245SWlqTXgyTXE1czJqb2Y2?=
 =?utf-8?B?WHQvcTEvVk13aklUS0t4ajAvSlVxRXdJbGFhUGV1RWhpTUZmcmN2SGhNR1Jn?=
 =?utf-8?B?VzlXNzNnb1BtV1lwUzVzUnhjQkYyRUkvTmtIWVl0Vk4yZXJ0Y0xjTlcwQXJO?=
 =?utf-8?B?NmtobTQ4SjhNL0szN0twcmxiOTVZeVVNMk9zRG9SUjdpOGZmNU1hL2hLcEhv?=
 =?utf-8?B?SkVEc0lxTHJGbTV4eW9PS3c1YWkxSURUSDQvT0xadHRtSHU4c2YwWG0vdHV2?=
 =?utf-8?B?NGV3cmhENE41RXorbTF1cHFWdmpFVHQrdnFyUlh6NkpnTHl2RnA3elRib21m?=
 =?utf-8?B?ZDJHd1FTR2d4eVpzcmdKNm8xcGtIUmFvV01BdDdPUXJGR2pWMVBqUGwxSmxP?=
 =?utf-8?B?QnZUME51YTBDT0JnT0hGM2NrUStKcW5KNGxsMm5kMXVPS0FqR29lM0REY0s0?=
 =?utf-8?B?NmhGWktNRDdTZjBzSVZLbi9LNXNEc0VIQTZCNnhhZ0ZJZFMvNThUUlJ4NE1X?=
 =?utf-8?B?S2JDRVJ5YW90UVliOWJ5RTYyZTU2U2Q5SXlTWUQ4SXRtd3NEWnQ1aCtBRW9u?=
 =?utf-8?B?eGxrYnpraDhBV3I3NWhDQnhNYUF6MWFqU0d3WHh2NjZVZEp5QVBQWTF6eXhB?=
 =?utf-8?B?WGx6N2YzYXVWaERHL3VDL2s0SFBQYzFmdkNXRkhTUkRtblNhbDhLZHBaOVZp?=
 =?utf-8?B?ckxiSlJUWFhsRklzRWo1OTNwdllSaFMzbDhuRlZGVzNQU0lIYmxaQ0ttWHE5?=
 =?utf-8?B?VWpCZXI3N2xxK296bWs1M2ZkUUFVZUpDQ2ZXM3pBUGg0TjlSMUlSZ0hVRVZD?=
 =?utf-8?B?MWs3eVc4MkJXRjJkeUtyR1hURzFpT1h5a2U0NFIrVVJheHBIQTNyazFLNzJP?=
 =?utf-8?B?ZjczTGNVN2FhRkNjdGt1NitSQmEzTlZOWmMwZ2RCdzJPVHhEV3l4Um5uZDV2?=
 =?utf-8?B?QmQwSFl4MDFkZ1R2dHFoV3RjV25QNmZmQzlsZEZkSUJIZjZ3TlVRUTF3Y2gz?=
 =?utf-8?B?NVJuMUYzL2hJSzRpVzVUWS9UR1hCR2ZQZGZOaDg2TXBzaDQ0NUZJVVBCU3Rx?=
 =?utf-8?B?RzlLd2J5L284cE9SQXl5YXRKSWRDLzBzOUpaaTkxMnROam9YamcySjAxY0Z1?=
 =?utf-8?B?Q0hJd2o2U25LL25CdzQvRk9lVno3dlRiSXZaWlFqdjhQT1RKNEhnQzRJNTJV?=
 =?utf-8?B?b01iWGJyTFZhK21vckczeUw5alE4MVBwTk5lMU1yRDJpQXgwYjRpQ2VGYlNG?=
 =?utf-8?B?UGJuaDNpVGo1NFRuU2ZCZGkza2ExSThBc08yWTBtb05ScWhwTnZTNGJiN2Nz?=
 =?utf-8?B?SFd2VzlZdHRQSWNFNmtkekNTTmk2OENnZDc3czZFVWoyZ09QYUdYRzlpYTVG?=
 =?utf-8?B?QnlWR1N4Tk1venJYU2NyMGFxVk9hbllxYzhTek8zQlZGdGNSRmFKa05Nc3Vi?=
 =?utf-8?B?S285azJCdFE3Ti9idkQwZlZ6U3NmQXdNNFZWam05dVhnSnNhbU5XTk00NHZD?=
 =?utf-8?B?dSt4eTdQUGJIUHdhbGRnU25pVG5MU0ZKTTZ6YWxZb0dtTVNPOWx3WmRXY2ZI?=
 =?utf-8?B?QlpiQkJaaGFBRTRqRDJaR1c3dGk1d1NDUEs1dTlObWZaWUJxdVFhVk9ncEpt?=
 =?utf-8?B?dkZzSkRGUURVVlZuRkdGcWlXSWFSMkcyRVl4bkhuSXB4UC9KcXMvb2l5QjVP?=
 =?utf-8?B?bG4yRFBpZytMREpLRnBRaDJEUVpLemtCK2ZjU0RoYllybS9idU1idE5zTjJW?=
 =?utf-8?B?T2hscW02VHdyMW8rRUZIbHhKOU9DSnh6cUhmYlNiT1FaRkhwMUZibElEdVBX?=
 =?utf-8?B?aGh6bG81NDRJUVZEYjAxSy9YTlBNSE9mVFZiZWVMTUJ1aFd6ZW5mZkpxY0xv?=
 =?utf-8?B?S3pQZkdKZjN3R3lwclZTWDFsSHpHR1U4Q1JmRU10Nk5hOUdtbDNuaVhzQkRq?=
 =?utf-8?B?eUpCZHcwL0NXS0tvZ0IwSDVkM243L0lWV2hocCtNV3I4U3ZTZmI1YUd1SVds?=
 =?utf-8?B?RE1HdFVBY1BRaC80MHNXRDNqWlNQQ3lXL3lYbHI0T0FIN29IZVRBeHloNnU4?=
 =?utf-8?B?dDV5eVBQVEdvL3l2aExHMVFiZUVuNU1TQlA1M0NPanVXVno2ZUxXRFN6a24x?=
 =?utf-8?B?UC9FK2FCUHZjV0ZJbm5Uckh1SmZCRW1BNytjNVpScSs1ZjJaaTlIcW80VTNC?=
 =?utf-8?B?ZUcxMUJyMUpQU3ZNcTArYlVIa25nT0RYaXh0dTZQOVhtRGdrcFluSExKNU4v?=
 =?utf-8?B?YmhpRTUyRHJuVUYraUdFa1RPdTJDbERqNjVQQitsczRocmNFTGNQRWxEWllo?=
 =?utf-8?B?ZUxlTWpZUE01VVVHYi95b3JIS3lCRm5UVU42bDJDcE80REhXcVBWQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 815fafc4-0fb1-476f-207d-08df5144120a
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5039.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 13:48:11.5844 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LELbfhQqPh2IR5nZ43PX9bQcbZbvC2wp1T49n6DECP8h2qFeS2PibZdgxgCjXq1EOIR1yJ0GtQK/Aiu7eie4Ig==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6719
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
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--------------2pqFtjQj00ZaME8wqndvkrMh
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 11/19/2026 6:48 PM, William Palacek wrote:
> __alloc_range_bias() walks the block tree from the roots. Subtrees
> without a free block of the requested order or larger are skipped, but
> the strict pass still descends to every free block of the other class
> in the range: a dirty request in a range holding many free cleared
> blocks visits each of them, and their split ancestors, before it finds
> dirty space. amdgpu takes this path for every VRAM allocation when
> memory is partitioned (NPS2/NPS4), as each BO is restricted to its
> partition's range.
>
> The free trees are sorted by offset, so find the block there instead.
> For each order from the requested one up, look up the highest free
> block below the range end, step down the tree to the highest one that
> can hold the request, and split the highest of them down to the
> requested order. The two passes keep the clear/dirty guard: the strict
> pass only takes blocks wholly inside the range whose class suits the
> request, the fallback pass takes either class and may split a block
> straddling the range edge. A clear request without
> GPU_BUDDY_TOPDOWN_ALLOCATION first takes the highest clear block in the
> range, using subtree_block_state to skip subtrees without one; above the
> requested order only wholly-clear blocks are split for it. The walk is
> gone.
>
> Nothing reads subtree_max_free_order after this, so stop maintaining it
> on every allocation and free, and restore the original order in
> gpu_buddy_block_trim(), where the block was detached early only to keep
> that field consistent.
>
> With 8192 free cleared 64 KiB blocks interleaved with allocated ones in
> the range, 4096 dirty range allocations take 402 to 407 ms before and
> 97 to 145 ms after (KUnit, UML, two runs).
If you have performance data compared to the current approach, pls add 
that as well here.
>
> Cc: Matthew Auld<matthew.auld@intel.com>
> Cc: Arunpravin Paneer Selvam<Arunpravin.PaneerSelvam@amd.com>
> Cc: Sanjay Yadav<sanjay.kumar.yadav@intel.com>
> Signed-off-by: William Palacek<William.Palacek@amd.com>
> ---
>
> Notes:
>      v5:
>      - squash the subtree_max_free_order removal (v4 patch 2) into this
>        patch, so the lookup replaces the walk in one step (Arun)
>      
>      v4:
>      - rebased onto Sanjay's "gpu/buddy: Prune exhausted subtrees in
>        range-biased allocation" (5880b69a0b76); patch 2 drops
>        subtree_max_free_order, which nothing reads after this patch
>      - based on Arun's range guard code: a clear request without
>        GPU_BUDDY_TOPDOWN_ALLOCATION first takes the highest clear block in
>        the range (Arun)
>      - that search stops at the first match instead of scoring every clear
>        block, so rbtree_pick_best_class() goes away (Arun)
>      - drop the subtree_has_dirty augment; dirty requests step down past
>        free clear blocks instead (Arun)
>      - return -ENOSPC for start >= end instead of looking up outside the
>        range (sashiko)
>      - the strict pass always runs, as in Arun's guard code; the one-class
>        shortcut from cb0a63f0c96e is dropped (Arun)
>      
>      v3:
>      - rebased onto the merged clear/dirty guard (cb0a63f0c96e) (Arun)
>      - take Arun's free-tree lookup and drop the walk instead of narrowing it
>        (Arun)
>      - strict pass O(log n) for both classes: subtree_block_state for clear
>        requests, new subtree_has_dirty augment for dirty ones
>      - placement now matches the walk exactly, including the guard
>      
>      v2:
>      - rebased onto drm-misc-next (single free tree) (Arun)
>      - take the highest contained block, keeping top-down placement (Arun)
>
>   drivers/gpu/buddy.c       | 334 +++++++++++++++++++++++++-------------
>   include/linux/gpu_buddy.h |   7 -
>   2 files changed, 224 insertions(+), 117 deletions(-)
>
> diff --git a/drivers/gpu/buddy.c b/drivers/gpu/buddy.c
> index a1e9f5ebe05a..95f98830b787 100644
> --- a/drivers/gpu/buddy.c
> +++ b/drivers/gpu/buddy.c
> @@ -602,7 +602,6 @@ static struct gpu_buddy_block *gpu_block_alloc(struct gpu_buddy *mm,
>   	block->header = offset;
>   	block->header |= order;
>   	block->parent = parent;
> -	block->subtree_max_free_order = GPU_BUDDY_NO_FREE_ORDER;
>   
>   	RB_CLEAR_NODE(&block->rb);
>   
> @@ -628,6 +627,26 @@ rbtree_last_free_block(struct rb_root *root)
>   	return rbtree_get_free_block(rb_last(root));
>   }
>   
> +/* Return the highest free block with lo <= offset <= hi. */
> +static struct gpu_buddy_block *
> +rbtree_last_free_block_in(struct rb_root *root, u64 lo, u64 hi)
Since we are finding the last clear free block, can we rename it to 
rbtree_last_clear_free_block_in()
> +{
> +	struct gpu_buddy_block *block, *last = NULL;
> +	struct rb_node *node = root->rb_node;
> +
> +	while (node) {
> +		block = rbtree_get_free_block(node);
> +		if (gpu_buddy_block_offset(block) > hi) {
> +			node = node->rb_left;
> +		} else {
> +			last = block;
> +			node = node->rb_right;
> +		}
> +	}
> +
> +	return last && gpu_buddy_block_offset(last) >= lo ? last : NULL;
> +}
> +
>   static struct gpu_buddy_block *
>   rbtree_last_clear_free_block(struct rb_root *root,
>   			     enum gpu_block_state min_block_state)
> @@ -666,6 +685,51 @@ rbtree_last_clear_free_block(struct rb_root *root,
>   	return block;
>   }
>   
> +static struct gpu_buddy_block *
> +rbtree_range_best_block(struct rb_root *root, u64 lo, u64 hi,
> +			enum gpu_block_state min_state)
> +{
> +	struct rb_node *node = root->rb_node;
> +	struct gpu_buddy_block *best = NULL;
> +	struct rb_node *prev = NULL;
> +
> +	while (node) {
> +		struct gpu_buddy_block *block = rbtree_get_free_block(node);
> +		bool pruned = block->subtree_block_state < min_state;
> +		u64 off = gpu_buddy_block_offset(block);
> +		bool desc_right = !pruned && off <= hi;
> +		bool desc_left = !pruned && off >= lo;
> +		struct rb_node *next;
> +
> +		if (prev == rb_parent(node) && desc_right && node->rb_right) {
> +			/* First visit: higher offsets first. */
> +			next = node->rb_right;
> +		} else if (prev && prev == node->rb_left) {
> +			next = rb_parent(node);
> +		} else {
> +			/* Right subtree done: score this node, then go left. */
> +			if (!pruned && off >= lo && off <= hi &&
> +			    gpu_block_cached_state(block) >= min_state) {
> +				if (gpu_block_cached_state(block) == GPU_BLOCK_CLEAR)
> +					return block;
> +				/* Highest mixed block; only a clear one beats it. */
> +				best = block;
> +				min_state = GPU_BLOCK_CLEAR;
> +			}
> +
> +			if (desc_left && node->rb_left)
> +				next = node->rb_left;
> +			else
> +				next = rb_parent(node);
> +		}
> +
> +		prev = node;
> +		node = next;
> +	}
> +
> +	return best;
> +}
> +
>   static void rbtree_insert(struct gpu_buddy *mm,
>   			  struct gpu_buddy_block *block)
>   {
> @@ -718,27 +782,6 @@ static void rbtree_remove(struct gpu_buddy *mm,
>   	RB_CLEAR_NODE(&block->rb);
>   }
>   
> -static void update_subtree_max_free_order(struct gpu_buddy_block *block)
> -{
> -	while (block) {
> -		s8 max_free;
> -
> -		if (gpu_buddy_block_is_free(block))
> -			max_free = gpu_buddy_block_order(block);
> -		else if (gpu_buddy_block_is_split(block))
> -			max_free = max(block->left->subtree_max_free_order,
> -				       block->right->subtree_max_free_order);
> -		else
> -			max_free = GPU_BUDDY_NO_FREE_ORDER;
> -
> -		if (block->subtree_max_free_order == max_free)
> -			break;
> -
> -		block->subtree_max_free_order = max_free;
> -		block = block->parent;
> -	}
> -}
> -
>   static void mark_allocated(struct gpu_buddy *mm,
>   			   struct gpu_buddy_block *block)
>   {
> @@ -751,7 +794,6 @@ static void mark_allocated(struct gpu_buddy *mm,
>   	mm->used_scoreboard[gpu_buddy_block_order(block)]++;
>   
>   	rbtree_remove(mm, block);
> -	update_subtree_max_free_order(block);
>   }
>   
>   static void __mark_free(struct gpu_buddy *mm,
> @@ -773,7 +815,6 @@ static void __mark_free(struct gpu_buddy *mm,
>   	mm->free_scoreboard[gpu_buddy_block_order(block)]++;
>   
>   	rbtree_insert(mm, block);
> -	update_subtree_max_free_order(block);
>   }
>   
>   static void mark_free(struct gpu_buddy *mm,
> @@ -893,8 +934,6 @@ int gpu_buddy_init(struct gpu_buddy *mm, u64 size, u64 chunk_size)
>   
>   	size = round_down(size, chunk_size);
>   
> -	BUILD_BUG_ON(GPU_BUDDY_MAX_ORDER > S8_MAX);
> -
>   	mm->size = size;
>   	mm->avail = size;
>   	mm->chunk_size = chunk_size;
> @@ -1274,94 +1313,185 @@ static bool block_incompatible(struct gpu_buddy_block *block, unsigned int flags
>   }
>   
>   static struct gpu_buddy_block *
> -__alloc_range_bias(struct gpu_buddy *mm,
> -		   u64 start, u64 end,
> -		   unsigned int order,
> -		   unsigned long flags,
> -		   bool fallback)
> +__alloc_range_clear_block(struct gpu_buddy *mm,
> +			  u64 start, u64 end,
> +			  unsigned int order,
> +			  unsigned long flags)
>   {
> -	u64 req_size = mm->chunk_size << order;
>   	struct gpu_buddy_block *block;
> -	LIST_HEAD(dfs);
> +	unsigned int tmp;
>   	int err;
> -	int i;
>   
> -	end = end - 1;
> -
> -	/*
> -	 * This range-constrained search hands back the highest/right-most
> -	 * address that satisfies the request: the roots are seeded high-to-low
> -	 * and the right (higher-address) child is descended first, making
> -	 * top-down the default placement here.
> -	 */
> -	for (i = mm->n_roots - 1; i >= 0; --i)
> -		list_add_tail(&mm->roots[i]->tmp_link, &dfs);
> +	/* Only clear, non-top-down requests benefit from class navigation. */
> +	if (!(flags & GPU_BUDDY_CLEAR_ALLOCATION) ||
> +	    (flags & GPU_BUDDY_TOPDOWN_ALLOCATION))
> +		return NULL;
>   
> -	do {
> -		u64 block_start;
> -		u64 block_end;
> +	for (tmp = order; tmp <= mm->max_order; ++tmp) {
> +		enum gpu_block_state min_state;
> +		u64 size;
>   
> -		block = list_first_entry_or_null(&dfs,
> -						 struct gpu_buddy_block,
> -						 tmp_link);
> -		if (!block)
> +		size = mm->chunk_size << tmp;
> +		if (size > end - start)
>   			break;
>   
> -		list_del(&block->tmp_link);
> +		/*
> +		 * At the requested order a clear or mixed block is handed back
> +		 * whole (no split). At a higher order only a wholly-clear block
> +		 * is accepted, so splitting it down produces clear children and
> +		 * never strands a dirty sibling.
> +		 */
> +		min_state = (tmp == order) ? GPU_BLOCK_MIXED : GPU_BLOCK_CLEAR;
> +
> +		block = rbtree_range_best_block(&mm->free_tree[tmp],
> +						start, end - size, min_state);
> +		if (block)
> +			goto split_down;
> +	}
> +
> +	return NULL;
> +
> +split_down:
> +	while (gpu_buddy_block_order(block) != order) {
> +		err = split_block(mm, block);
> +		if (unlikely(err))
> +			goto err_undo;
> +
> +		/*
> +		 * The parent is wholly clear above the requested order, so both
> +		 * children are clear and fully inside the window; descend the
> +		 * higher-address child to match the top-down default placement.
> +		 */
> +		block = block->right;
> +	}
> +
> +	return block;
>   
> -		if (block->subtree_max_free_order < (int)order)
> +err_undo:
> +	__gpu_buddy_undo_splits(mm, block);
> +	return ERR_PTR(err);
> +}
> +
> +static struct gpu_buddy_block *
> +__alloc_range_block(struct gpu_buddy *mm, struct rb_root *root,
> +		    u64 start, u64 end, u64 req_size,
> +		    bool strict, unsigned long flags,
> +		    u64 *out_offset)
> +{
> +	struct gpu_buddy_block *last = rbtree_last_free_block_in(root, 0, end - 1);
> +	struct rb_node *node;
> +
> +	/* Seek to the highest-offset block below @end, then walk down. */
> +	for (node = last ? &last->rb : NULL; node; node = rb_prev(node)) {
> +		u64 block_offset, block_end, low, high, offset;
> +		struct gpu_buddy_block *block;
> +
> +		block = rbtree_get_free_block(node);
> +		block_offset = gpu_buddy_block_offset(block);
> +		block_end = block_offset + gpu_buddy_block_size(mm, block);
> +
> +		/* Offsets descend; once below the window nothing else fits. */
> +		if (block_end <= start)
> +			break;
> +
> +		if (strict && (block_offset < start || block_end > end))
> +			continue;
> +		if (strict && block_incompatible(block, flags))
>   			continue;
strict pass takes MIXED blocks via block_incompatible() (cached flags 
only), then splits toward max_offset without checking the dirty tracker, 
so clear requests can get dirty memory and the other way round.
Please check the block's range with gpu_dirty_range_state() before 
splitting, reject it if it is wholly the other class, otherwise halve it 
down to req_size, going to the upper half whenever that half matches the 
class or is MIXED.
>   
> -		block_start = gpu_buddy_block_offset(block);
> -		block_end = block_start + gpu_buddy_block_size(mm, block) - 1;
> +		low = max(block_offset, start);
> +		high = min(block_end, end);
> +		if (high < req_size)
> +			continue;
>   
> -		if (!overlaps(start, end, block_start, block_end))
> +		offset = round_down(high - req_size, req_size);
> +		if (offset < low)
>   			continue;
>   
> -		if (block_start < start || block_end > end) {
> -			u64 adjusted_start = max(block_start, start);
> -			u64 adjusted_end = min(block_end, end);
> +		*out_offset = offset;
> +		return block;
> +	}
>   
> -			if (round_down(adjusted_end + 1, req_size) <=
> -			    round_up(adjusted_start, req_size))
> -				continue;
> +	return NULL;
> +}
>   
> -			/*
> -			 * Strict pass: don't split a partially-overlapping free
> -			 * block; rejecting its child would strand the split. Let
> -			 * the fallback pass consume it (either class accepted).
> -			 */
> -			if (!fallback && gpu_buddy_block_is_free(block))
> -				continue;
> -		}
> +static struct gpu_buddy_block *
> +__alloc_range_freetree(struct gpu_buddy *mm,
> +		       u64 start, u64 end,
> +		       unsigned int order,
> +		       unsigned long flags)
> +{
> +	u64 req_size = mm->chunk_size << order;
> +	struct gpu_buddy_block *preferred_block;
> +	u64 max_offset = 0;
> +	unsigned int pass;
> +	int err;
>   
> -		if (!fallback && block_incompatible(block, flags))
> -			continue;
> +	if (start >= end)
> +		return ERR_PTR(-ENOSPC);
>   
> -		/* Not pruned at @order, so this block itself is FREE */
> -		if (contains(start, end, block_start, block_end) &&
> -		    order == gpu_buddy_block_order(block))
> -			return block;
We need to add the fallback condition to both the clear-space-first 
search and the class-based downward search.
fallback = !(gpu_buddy_clear_avail(mm) && mm->dirty.total_dirty);

> +	/* Clear, non-top-down: try clear space first, then placement. */
> +	if ((flags & GPU_BUDDY_CLEAR_ALLOCATION) &&
> +	    !(flags & GPU_BUDDY_TOPDOWN_ALLOCATION)) {
> +		preferred_block = __alloc_range_clear_block(mm, start, end,
> +							    order, flags);
> +		if (IS_ERR(preferred_block))
> +			return preferred_block;
> +		if (preferred_block)
> +			return preferred_block;
> +	}
>   
> -		if (!gpu_buddy_block_is_split(block)) {
> -			err = split_block(mm, block);
> -			if (unlikely(err))
> -				goto err_undo;
Here as well - fallback = !(gpu_buddy_clear_avail(mm) && 
mm->dirty.total_dirty);

> +	/* Pass 0: strict (contained, class-match); pass 1: fallback (any). */
> +	for (pass = 0; pass < 2; pass++) {
> +		bool strict = (pass == 0);
> +		unsigned int tmp;
> +
> +		preferred_block = NULL;
> +		for (tmp = order; tmp <= mm->max_order; ++tmp) {
> +			struct gpu_buddy_block *block;
> +			u64 offset;
> +
> +			block = __alloc_range_block(mm, &mm->free_tree[tmp],
> +						    start, end,
> +						    req_size, strict,
> +						    flags, &offset);
> +			if (block &&
> +			    (!preferred_block || offset > max_offset)) {
> +				preferred_block = block;
We dont need to calculate max_offset here if TOPDOWN is not enabled.
> +				max_offset = offset;
> +			}
>   		}
>   
> -		list_add(&block->left->tmp_link, &dfs);
> -		list_add(&block->right->tmp_link, &dfs);
> -	} while (1);
> +		if (preferred_block)
> +			break;
> +	}
>   
> -	return ERR_PTR(-ENOSPC);
> +	if (!preferred_block)
> +		return ERR_PTR(-ENOSPC);
>   
> -err_undo:
>   	/*
> -	 * We really don't want to leave around a bunch of split blocks, since
> -	 * bigger is better, so make sure we merge everything back before we
> -	 * free the allocated blocks.
> +	 * Split @preferred_block down to the order-@order block covering
> +	 * @max_offset.
>   	 */
> -	__gpu_buddy_undo_splits(mm, block);
> +	while (gpu_buddy_block_order(preferred_block) != order) {
> +		u64 mid_offset;
> +
> +		err = split_block(mm, preferred_block);
> +		if (unlikely(err))
> +			goto err_undo;
> +
> +		mid_offset = gpu_buddy_block_offset(preferred_block) +
> +			     (gpu_buddy_block_size(mm, preferred_block) >> 1);
> +		if (max_offset >= mid_offset)
> +			preferred_block = preferred_block->right;
> +		else
> +			preferred_block = preferred_block->left;
> +	}
> +
> +	return preferred_block;
> +
> +err_undo:
> +	__gpu_buddy_undo_splits(mm, preferred_block);
>   	return ERR_PTR(err);
>   }
>   
> @@ -1371,18 +1501,7 @@ __gpu_buddy_alloc_range_bias(struct gpu_buddy *mm,
>   			     unsigned int order,
>   			     unsigned long flags)
>   {
> -	struct gpu_buddy_block *block;
> -	bool fallback;
> -
> -	fallback = !(gpu_buddy_clear_avail(mm) && mm->dirty.total_dirty);
> -
> -	block = __alloc_range_bias(mm, start, end, order,
> -				   flags, fallback);
> -	if (IS_ERR(block) && !fallback)
> -		return __alloc_range_bias(mm, start, end, order,
> -					  flags, true);
> -
> -	return block;
> +	return __alloc_range_freetree(mm, start, end, order, flags);
>   }
>   
>   /* Return the highest-address free block of at least @order. */
> @@ -1880,17 +1999,13 @@ int gpu_buddy_block_trim(struct gpu_buddy *mm,
>   					     gpu_buddy_block_offset(block),
>   					     gpu_buddy_block_size(mm, block));
>   
> -	/*
> -	 * Detach the block to prevent recursively freeing this node, and to
> -	 * keep free-order updates from propagating above it until the trim
> -	 * is done.
> -	 */
> -	parent = block->parent;
> -	block->parent = NULL;
> -
>   	__mark_free(mm, block, was_clear ? GPU_BLOCK_CLEAR : GPU_BLOCK_DIRTY);
>   	mm->avail += gpu_buddy_block_size(mm, block);
>   
> +	/* Prevent recursively freeing this node */
> +	parent = block->parent;
> +	block->parent = NULL;
> +
>   	list_add(&block->tmp_link, &dfs);
>   	err =  __alloc_range(mm, &dfs, new_start, new_size,
>   			     was_clear ? GPU_BUDDY_CLEAR_ALLOCATION : 0,
> @@ -1909,7 +2024,6 @@ int gpu_buddy_block_trim(struct gpu_buddy *mm,
>   	}
>   
>   	block->parent = parent;
> -	update_subtree_max_free_order(parent);
>   	return err;
>   }
>   EXPORT_SYMBOL(gpu_buddy_block_trim);
> diff --git a/include/linux/gpu_buddy.h b/include/linux/gpu_buddy.h
> index 8037f5a0feb1..ddc4eca84175 100644
> --- a/include/linux/gpu_buddy.h
> +++ b/include/linux/gpu_buddy.h
> @@ -141,15 +141,8 @@ struct gpu_buddy_block {
>   	unsigned int subtree_max_alignment;
>   	struct list_head tmp_link;
>   	bool has_clear;
> -	/*
> -	 * Largest order of any FREE block in this block's buddy subtree, or
> -	 * GPU_BUDDY_NO_FREE_ORDER if none. Protected by the driver lock.
> -	 */
> -	s8 subtree_max_free_order;
>   };
>   
> -#define GPU_BUDDY_NO_FREE_ORDER (-1)
> -
>   /* Order-zero must be at least SZ_4K */
>   #define GPU_BUDDY_MAX_ORDER (63 - 12)
>   

--------------2pqFtjQj00ZaME8wqndvkrMh
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 8bit

<!DOCTYPE html><html><head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  </head>
  <body>
    <br>
    <br>
    <div class="moz-cite-prefix">On 11/19/2026 6:48 PM, William Palacek
      wrote:<br>
    </div>
    <blockquote type="cite" cite="mid:752ba6bacdf0a76cb9dd6187382ef3f33b0aa15a.1795094029.git.William.Palacek@amd.com">
      <pre wrap="" class="moz-quote-pre">__alloc_range_bias() walks the block tree from the roots. Subtrees
without a free block of the requested order or larger are skipped, but
the strict pass still descends to every free block of the other class
in the range: a dirty request in a range holding many free cleared
blocks visits each of them, and their split ancestors, before it finds
dirty space. amdgpu takes this path for every VRAM allocation when
memory is partitioned (NPS2/NPS4), as each BO is restricted to its
partition's range.

The free trees are sorted by offset, so find the block there instead.
For each order from the requested one up, look up the highest free
block below the range end, step down the tree to the highest one that
can hold the request, and split the highest of them down to the
requested order. The two passes keep the clear/dirty guard: the strict
pass only takes blocks wholly inside the range whose class suits the
request, the fallback pass takes either class and may split a block
straddling the range edge. A clear request without
GPU_BUDDY_TOPDOWN_ALLOCATION first takes the highest clear block in the
range, using subtree_block_state to skip subtrees without one; above the
requested order only wholly-clear blocks are split for it. The walk is
gone.

Nothing reads subtree_max_free_order after this, so stop maintaining it
on every allocation and free, and restore the original order in
gpu_buddy_block_trim(), where the block was detached early only to keep
that field consistent.

With 8192 free cleared 64 KiB blocks interleaved with allocated ones in
the range, 4096 dirty range allocations take 402 to 407 ms before and
97 to 145 ms after (KUnit, UML, two runs).</pre>
    </blockquote>
    If you have performance data compared to the current approach, pls
    add that as well here.
    <blockquote type="cite" cite="mid:752ba6bacdf0a76cb9dd6187382ef3f33b0aa15a.1795094029.git.William.Palacek@amd.com">
      <pre wrap="" class="moz-quote-pre">

Cc: Matthew Auld <a class="moz-txt-link-rfc2396E" href="mailto:matthew.auld@intel.com">&lt;matthew.auld@intel.com&gt;</a>
Cc: Arunpravin Paneer Selvam <a class="moz-txt-link-rfc2396E" href="mailto:Arunpravin.PaneerSelvam@amd.com">&lt;Arunpravin.PaneerSelvam@amd.com&gt;</a>
Cc: Sanjay Yadav <a class="moz-txt-link-rfc2396E" href="mailto:sanjay.kumar.yadav@intel.com">&lt;sanjay.kumar.yadav@intel.com&gt;</a>
Signed-off-by: William Palacek <a class="moz-txt-link-rfc2396E" href="mailto:William.Palacek@amd.com">&lt;William.Palacek@amd.com&gt;</a>
---

Notes:
    v5:
    - squash the subtree_max_free_order removal (v4 patch 2) into this
      patch, so the lookup replaces the walk in one step (Arun)
    
    v4:
    - rebased onto Sanjay's &quot;gpu/buddy: Prune exhausted subtrees in
      range-biased allocation&quot; (5880b69a0b76); patch 2 drops
      subtree_max_free_order, which nothing reads after this patch
    - based on Arun's range guard code: a clear request without
      GPU_BUDDY_TOPDOWN_ALLOCATION first takes the highest clear block in
      the range (Arun)
    - that search stops at the first match instead of scoring every clear
      block, so rbtree_pick_best_class() goes away (Arun)
    - drop the subtree_has_dirty augment; dirty requests step down past
      free clear blocks instead (Arun)
    - return -ENOSPC for start &gt;= end instead of looking up outside the
      range (sashiko)
    - the strict pass always runs, as in Arun's guard code; the one-class
      shortcut from cb0a63f0c96e is dropped (Arun)
    
    v3:
    - rebased onto the merged clear/dirty guard (cb0a63f0c96e) (Arun)
    - take Arun's free-tree lookup and drop the walk instead of narrowing it
      (Arun)
    - strict pass O(log n) for both classes: subtree_block_state for clear
      requests, new subtree_has_dirty augment for dirty ones
    - placement now matches the walk exactly, including the guard
    
    v2:
    - rebased onto drm-misc-next (single free tree) (Arun)
    - take the highest contained block, keeping top-down placement (Arun)

 drivers/gpu/buddy.c       | 334 +++++++++++++++++++++++++-------------
 include/linux/gpu_buddy.h |   7 -
 2 files changed, 224 insertions(+), 117 deletions(-)

diff --git a/drivers/gpu/buddy.c b/drivers/gpu/buddy.c
index a1e9f5ebe05a..95f98830b787 100644
--- a/drivers/gpu/buddy.c
+++ b/drivers/gpu/buddy.c
@@ -602,7 +602,6 @@ static struct gpu_buddy_block *gpu_block_alloc(struct gpu_buddy *mm,
 	block-&gt;header = offset;
 	block-&gt;header |= order;
 	block-&gt;parent = parent;
-	block-&gt;subtree_max_free_order = GPU_BUDDY_NO_FREE_ORDER;
 
 	RB_CLEAR_NODE(&amp;block-&gt;rb);
 
@@ -628,6 +627,26 @@ rbtree_last_free_block(struct rb_root *root)
 	return rbtree_get_free_block(rb_last(root));
 }
 
+/* Return the highest free block with lo &lt;= offset &lt;= hi. */
+static struct gpu_buddy_block *
+rbtree_last_free_block_in(struct rb_root *root, u64 lo, u64 hi)</pre>
    </blockquote>
    Since we are finding the last clear free block, can we rename it to
    rbtree_last_clear_free_block_in()
    <blockquote type="cite" cite="mid:752ba6bacdf0a76cb9dd6187382ef3f33b0aa15a.1795094029.git.William.Palacek@amd.com">
      <pre wrap="" class="moz-quote-pre">
+{
+	struct gpu_buddy_block *block, *last = NULL;
+	struct rb_node *node = root-&gt;rb_node;
+
+	while (node) {
+		block = rbtree_get_free_block(node);
+		if (gpu_buddy_block_offset(block) &gt; hi) {
+			node = node-&gt;rb_left;
+		} else {
+			last = block;
+			node = node-&gt;rb_right;
+		}
+	}
+
+	return last &amp;&amp; gpu_buddy_block_offset(last) &gt;= lo ? last : NULL;
+}
+
 static struct gpu_buddy_block *
 rbtree_last_clear_free_block(struct rb_root *root,
 			     enum gpu_block_state min_block_state)
@@ -666,6 +685,51 @@ rbtree_last_clear_free_block(struct rb_root *root,
 	return block;
 }
 
+static struct gpu_buddy_block *
+rbtree_range_best_block(struct rb_root *root, u64 lo, u64 hi,
+			enum gpu_block_state min_state)
+{
+	struct rb_node *node = root-&gt;rb_node;
+	struct gpu_buddy_block *best = NULL;
+	struct rb_node *prev = NULL;
+
+	while (node) {
+		struct gpu_buddy_block *block = rbtree_get_free_block(node);
+		bool pruned = block-&gt;subtree_block_state &lt; min_state;
+		u64 off = gpu_buddy_block_offset(block);
+		bool desc_right = !pruned &amp;&amp; off &lt;= hi;
+		bool desc_left = !pruned &amp;&amp; off &gt;= lo;
+		struct rb_node *next;
+
+		if (prev == rb_parent(node) &amp;&amp; desc_right &amp;&amp; node-&gt;rb_right) {
+			/* First visit: higher offsets first. */
+			next = node-&gt;rb_right;
+		} else if (prev &amp;&amp; prev == node-&gt;rb_left) {
+			next = rb_parent(node);
+		} else {
+			/* Right subtree done: score this node, then go left. */
+			if (!pruned &amp;&amp; off &gt;= lo &amp;&amp; off &lt;= hi &amp;&amp;
+			    gpu_block_cached_state(block) &gt;= min_state) {
+				if (gpu_block_cached_state(block) == GPU_BLOCK_CLEAR)
+					return block;
+				/* Highest mixed block; only a clear one beats it. */
+				best = block;
+				min_state = GPU_BLOCK_CLEAR;
+			}
+
+			if (desc_left &amp;&amp; node-&gt;rb_left)
+				next = node-&gt;rb_left;
+			else
+				next = rb_parent(node);
+		}
+
+		prev = node;
+		node = next;
+	}
+
+	return best;
+}
+
 static void rbtree_insert(struct gpu_buddy *mm,
 			  struct gpu_buddy_block *block)
 {
@@ -718,27 +782,6 @@ static void rbtree_remove(struct gpu_buddy *mm,
 	RB_CLEAR_NODE(&amp;block-&gt;rb);
 }
 
-static void update_subtree_max_free_order(struct gpu_buddy_block *block)
-{
-	while (block) {
-		s8 max_free;
-
-		if (gpu_buddy_block_is_free(block))
-			max_free = gpu_buddy_block_order(block);
-		else if (gpu_buddy_block_is_split(block))
-			max_free = max(block-&gt;left-&gt;subtree_max_free_order,
-				       block-&gt;right-&gt;subtree_max_free_order);
-		else
-			max_free = GPU_BUDDY_NO_FREE_ORDER;
-
-		if (block-&gt;subtree_max_free_order == max_free)
-			break;
-
-		block-&gt;subtree_max_free_order = max_free;
-		block = block-&gt;parent;
-	}
-}
-
 static void mark_allocated(struct gpu_buddy *mm,
 			   struct gpu_buddy_block *block)
 {
@@ -751,7 +794,6 @@ static void mark_allocated(struct gpu_buddy *mm,
 	mm-&gt;used_scoreboard[gpu_buddy_block_order(block)]++;
 
 	rbtree_remove(mm, block);
-	update_subtree_max_free_order(block);
 }
 
 static void __mark_free(struct gpu_buddy *mm,
@@ -773,7 +815,6 @@ static void __mark_free(struct gpu_buddy *mm,
 	mm-&gt;free_scoreboard[gpu_buddy_block_order(block)]++;
 
 	rbtree_insert(mm, block);
-	update_subtree_max_free_order(block);
 }
 
 static void mark_free(struct gpu_buddy *mm,
@@ -893,8 +934,6 @@ int gpu_buddy_init(struct gpu_buddy *mm, u64 size, u64 chunk_size)
 
 	size = round_down(size, chunk_size);
 
-	BUILD_BUG_ON(GPU_BUDDY_MAX_ORDER &gt; S8_MAX);
-
 	mm-&gt;size = size;
 	mm-&gt;avail = size;
 	mm-&gt;chunk_size = chunk_size;
@@ -1274,94 +1313,185 @@ static bool block_incompatible(struct gpu_buddy_block *block, unsigned int flags
 }
 
 static struct gpu_buddy_block *
-__alloc_range_bias(struct gpu_buddy *mm,
-		   u64 start, u64 end,
-		   unsigned int order,
-		   unsigned long flags,
-		   bool fallback)
+__alloc_range_clear_block(struct gpu_buddy *mm,
+			  u64 start, u64 end,
+			  unsigned int order,
+			  unsigned long flags)
 {
-	u64 req_size = mm-&gt;chunk_size &lt;&lt; order;
 	struct gpu_buddy_block *block;
-	LIST_HEAD(dfs);
+	unsigned int tmp;
 	int err;
-	int i;
 
-	end = end - 1;
-
-	/*
-	 * This range-constrained search hands back the highest/right-most
-	 * address that satisfies the request: the roots are seeded high-to-low
-	 * and the right (higher-address) child is descended first, making
-	 * top-down the default placement here.
-	 */
-	for (i = mm-&gt;n_roots - 1; i &gt;= 0; --i)
-		list_add_tail(&amp;mm-&gt;roots[i]-&gt;tmp_link, &amp;dfs);
+	/* Only clear, non-top-down requests benefit from class navigation. */
+	if (!(flags &amp; GPU_BUDDY_CLEAR_ALLOCATION) ||
+	    (flags &amp; GPU_BUDDY_TOPDOWN_ALLOCATION))
+		return NULL;
 
-	do {
-		u64 block_start;
-		u64 block_end;
+	for (tmp = order; tmp &lt;= mm-&gt;max_order; ++tmp) {
+		enum gpu_block_state min_state;
+		u64 size;
 
-		block = list_first_entry_or_null(&amp;dfs,
-						 struct gpu_buddy_block,
-						 tmp_link);
-		if (!block)
+		size = mm-&gt;chunk_size &lt;&lt; tmp;
+		if (size &gt; end - start)
 			break;
 
-		list_del(&amp;block-&gt;tmp_link);
+		/*
+		 * At the requested order a clear or mixed block is handed back
+		 * whole (no split). At a higher order only a wholly-clear block
+		 * is accepted, so splitting it down produces clear children and
+		 * never strands a dirty sibling.
+		 */
+		min_state = (tmp == order) ? GPU_BLOCK_MIXED : GPU_BLOCK_CLEAR;
+
+		block = rbtree_range_best_block(&amp;mm-&gt;free_tree[tmp],
+						start, end - size, min_state);
+		if (block)
+			goto split_down;
+	}
+
+	return NULL;
+
+split_down:
+	while (gpu_buddy_block_order(block) != order) {
+		err = split_block(mm, block);
+		if (unlikely(err))
+			goto err_undo;
+
+		/*
+		 * The parent is wholly clear above the requested order, so both
+		 * children are clear and fully inside the window; descend the
+		 * higher-address child to match the top-down default placement.
+		 */
+		block = block-&gt;right;
+	}
+
+	return block;
 
-		if (block-&gt;subtree_max_free_order &lt; (int)order)
+err_undo:
+	__gpu_buddy_undo_splits(mm, block);
+	return ERR_PTR(err);
+}
+
+static struct gpu_buddy_block *
+__alloc_range_block(struct gpu_buddy *mm, struct rb_root *root,
+		    u64 start, u64 end, u64 req_size,
+		    bool strict, unsigned long flags,
+		    u64 *out_offset)
+{
+	struct gpu_buddy_block *last = rbtree_last_free_block_in(root, 0, end - 1);
+	struct rb_node *node;
+
+	/* Seek to the highest-offset block below @end, then walk down. */
+	for (node = last ? &amp;last-&gt;rb : NULL; node; node = rb_prev(node)) {
+		u64 block_offset, block_end, low, high, offset;
+		struct gpu_buddy_block *block;
+
+		block = rbtree_get_free_block(node);
+		block_offset = gpu_buddy_block_offset(block);
+		block_end = block_offset + gpu_buddy_block_size(mm, block);
+
+		/* Offsets descend; once below the window nothing else fits. */
+		if (block_end &lt;= start)
+			break;
+
+		if (strict &amp;&amp; (block_offset &lt; start || block_end &gt; end))
+			continue;
+		if (strict &amp;&amp; block_incompatible(block, flags))
 			continue;</pre>
    </blockquote>
    strict pass takes MIXED blocks via block_incompatible() (cached
    flags only), then splits toward max_offset without checking the
    dirty tracker, so clear requests can get dirty memory and the other
    way round.<br>
    Please check the block's range with gpu_dirty_range_state() before
    splitting, reject it if it is wholly the other class, otherwise
    halve it down to req_size, going to the upper half whenever that
    half matches the class or is MIXED.
    <blockquote type="cite" cite="mid:752ba6bacdf0a76cb9dd6187382ef3f33b0aa15a.1795094029.git.William.Palacek@amd.com">
      <pre wrap="" class="moz-quote-pre">
 
-		block_start = gpu_buddy_block_offset(block);
-		block_end = block_start + gpu_buddy_block_size(mm, block) - 1;
+		low = max(block_offset, start);
+		high = min(block_end, end);
+		if (high &lt; req_size)
+			continue;
 
-		if (!overlaps(start, end, block_start, block_end))
+		offset = round_down(high - req_size, req_size);
+		if (offset &lt; low)
 			continue;
 
-		if (block_start &lt; start || block_end &gt; end) {
-			u64 adjusted_start = max(block_start, start);
-			u64 adjusted_end = min(block_end, end);
+		*out_offset = offset;
+		return block;
+	}
 
-			if (round_down(adjusted_end + 1, req_size) &lt;=
-			    round_up(adjusted_start, req_size))
-				continue;
+	return NULL;
+}
 
-			/*
-			 * Strict pass: don't split a partially-overlapping free
-			 * block; rejecting its child would strand the split. Let
-			 * the fallback pass consume it (either class accepted).
-			 */
-			if (!fallback &amp;&amp; gpu_buddy_block_is_free(block))
-				continue;
-		}
+static struct gpu_buddy_block *
+__alloc_range_freetree(struct gpu_buddy *mm,
+		       u64 start, u64 end,
+		       unsigned int order,
+		       unsigned long flags)
+{
+	u64 req_size = mm-&gt;chunk_size &lt;&lt; order;
+	struct gpu_buddy_block *preferred_block;
+	u64 max_offset = 0;
+	unsigned int pass;
+	int err;
 
-		if (!fallback &amp;&amp; block_incompatible(block, flags))
-			continue;
+	if (start &gt;= end)
+		return ERR_PTR(-ENOSPC);
 
-		/* Not pruned at @order, so this block itself is FREE */
-		if (contains(start, end, block_start, block_end) &amp;&amp;
-		    order == gpu_buddy_block_order(block))
-			return block;</pre>
    </blockquote>
    <div style="font-family:'Segoe UI';font-size:14px;font-style:normal;font-weight:400;line-height:20px">We
      need to add the fallback condition to both the clear-space-first
      search and the class-based downward search.<br>
      fallback = !(gpu_buddy_clear_avail(mm) &amp;&amp;
      mm-&gt;dirty.total_dirty);<br>
      <br>
    </div>
    <style>a {
    text-decoration: none;
    color: #464feb;
}tr th, tr td {
    border: 1px solid #e6e6e6;
}tr th {
    background-color: #f5f5f5; </style>
    <blockquote type="cite" cite="mid:752ba6bacdf0a76cb9dd6187382ef3f33b0aa15a.1795094029.git.William.Palacek@amd.com">
      <pre wrap="" class="moz-quote-pre">
+	/* Clear, non-top-down: try clear space first, then placement. */
+	if ((flags &amp; GPU_BUDDY_CLEAR_ALLOCATION) &amp;&amp;
+	    !(flags &amp; GPU_BUDDY_TOPDOWN_ALLOCATION)) {
+		preferred_block = __alloc_range_clear_block(mm, start, end,
+							    order, flags);
+		if (IS_ERR(preferred_block))
+			return preferred_block;
+		if (preferred_block)
+			return preferred_block;
+	}
 
-		if (!gpu_buddy_block_is_split(block)) {
-			err = split_block(mm, block);
-			if (unlikely(err))
-				goto err_undo;</pre>
    </blockquote>
    <div style="font-family:'Segoe UI';font-size:14px;font-style:normal;font-weight:400;line-height:20px">Here
      as well - fallback = !(gpu_buddy_clear_avail(mm) &amp;&amp;
      mm-&gt;dirty.total_dirty);</div>
    <style>a {
    text-decoration: none;
    color: #464feb;
}tr th, tr td {
    border: 1px solid #e6e6e6;
}tr th {
    background-color: #f5f5f5;
}</style><br>
    <blockquote type="cite" cite="mid:752ba6bacdf0a76cb9dd6187382ef3f33b0aa15a.1795094029.git.William.Palacek@amd.com">
      <pre wrap="" class="moz-quote-pre">
+	/* Pass 0: strict (contained, class-match); pass 1: fallback (any). */
+	for (pass = 0; pass &lt; 2; pass++) {
+		bool strict = (pass == 0);
+		unsigned int tmp;
+
+		preferred_block = NULL;
+		for (tmp = order; tmp &lt;= mm-&gt;max_order; ++tmp) {
+			struct gpu_buddy_block *block;
+			u64 offset;
+
+			block = __alloc_range_block(mm, &amp;mm-&gt;free_tree[tmp],
+						    start, end,
+						    req_size, strict,
+						    flags, &amp;offset);
+			if (block &amp;&amp;
+			    (!preferred_block || offset &gt; max_offset)) {
+				preferred_block = block;</pre>
    </blockquote>
    We dont need to calculate max_offset here if TOPDOWN is not enabled.
    <blockquote type="cite" cite="mid:752ba6bacdf0a76cb9dd6187382ef3f33b0aa15a.1795094029.git.William.Palacek@amd.com">
      <pre wrap="" class="moz-quote-pre">
+				max_offset = offset;
+			}
 		}
 
-		list_add(&amp;block-&gt;left-&gt;tmp_link, &amp;dfs);
-		list_add(&amp;block-&gt;right-&gt;tmp_link, &amp;dfs);
-	} while (1);
+		if (preferred_block)
+			break;
+	}
 
-	return ERR_PTR(-ENOSPC);
+	if (!preferred_block)
+		return ERR_PTR(-ENOSPC);
 
-err_undo:
 	/*
-	 * We really don't want to leave around a bunch of split blocks, since
-	 * bigger is better, so make sure we merge everything back before we
-	 * free the allocated blocks.
+	 * Split @preferred_block down to the order-@order block covering
+	 * @max_offset.
 	 */
-	__gpu_buddy_undo_splits(mm, block);
+	while (gpu_buddy_block_order(preferred_block) != order) {
+		u64 mid_offset;
+
+		err = split_block(mm, preferred_block);
+		if (unlikely(err))
+			goto err_undo;
+
+		mid_offset = gpu_buddy_block_offset(preferred_block) +
+			     (gpu_buddy_block_size(mm, preferred_block) &gt;&gt; 1);
+		if (max_offset &gt;= mid_offset)
+			preferred_block = preferred_block-&gt;right;
+		else
+			preferred_block = preferred_block-&gt;left;
+	}
+
+	return preferred_block;
+
+err_undo:
+	__gpu_buddy_undo_splits(mm, preferred_block);
 	return ERR_PTR(err);
 }
 
@@ -1371,18 +1501,7 @@ __gpu_buddy_alloc_range_bias(struct gpu_buddy *mm,
 			     unsigned int order,
 			     unsigned long flags)
 {
-	struct gpu_buddy_block *block;
-	bool fallback;
-
-	fallback = !(gpu_buddy_clear_avail(mm) &amp;&amp; mm-&gt;dirty.total_dirty);
-
-	block = __alloc_range_bias(mm, start, end, order,
-				   flags, fallback);
-	if (IS_ERR(block) &amp;&amp; !fallback)
-		return __alloc_range_bias(mm, start, end, order,
-					  flags, true);
-
-	return block;
+	return __alloc_range_freetree(mm, start, end, order, flags);
 }
 
 /* Return the highest-address free block of at least @order. */
@@ -1880,17 +1999,13 @@ int gpu_buddy_block_trim(struct gpu_buddy *mm,
 					     gpu_buddy_block_offset(block),
 					     gpu_buddy_block_size(mm, block));
 
-	/*
-	 * Detach the block to prevent recursively freeing this node, and to
-	 * keep free-order updates from propagating above it until the trim
-	 * is done.
-	 */
-	parent = block-&gt;parent;
-	block-&gt;parent = NULL;
-
 	__mark_free(mm, block, was_clear ? GPU_BLOCK_CLEAR : GPU_BLOCK_DIRTY);
 	mm-&gt;avail += gpu_buddy_block_size(mm, block);
 
+	/* Prevent recursively freeing this node */
+	parent = block-&gt;parent;
+	block-&gt;parent = NULL;
+
 	list_add(&amp;block-&gt;tmp_link, &amp;dfs);
 	err =  __alloc_range(mm, &amp;dfs, new_start, new_size,
 			     was_clear ? GPU_BUDDY_CLEAR_ALLOCATION : 0,
@@ -1909,7 +2024,6 @@ int gpu_buddy_block_trim(struct gpu_buddy *mm,
 	}
 
 	block-&gt;parent = parent;
-	update_subtree_max_free_order(parent);
 	return err;
 }
 EXPORT_SYMBOL(gpu_buddy_block_trim);
diff --git a/include/linux/gpu_buddy.h b/include/linux/gpu_buddy.h
index 8037f5a0feb1..ddc4eca84175 100644
--- a/include/linux/gpu_buddy.h
+++ b/include/linux/gpu_buddy.h
@@ -141,15 +141,8 @@ struct gpu_buddy_block {
 	unsigned int subtree_max_alignment;
 	struct list_head tmp_link;
 	bool has_clear;
-	/*
-	 * Largest order of any FREE block in this block's buddy subtree, or
-	 * GPU_BUDDY_NO_FREE_ORDER if none. Protected by the driver lock.
-	 */
-	s8 subtree_max_free_order;
 };
 
-#define GPU_BUDDY_NO_FREE_ORDER (-1)
-
 /* Order-zero must be at least SZ_4K */
 #define GPU_BUDDY_MAX_ORDER (63 - 12)
 
</pre>
    </blockquote>
    <br>
  </body>
</html>

--------------2pqFtjQj00ZaME8wqndvkrMh--
