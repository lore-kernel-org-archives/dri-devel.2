Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EB17606A325
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 13:23:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=sc2mYteD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 802DF10E2A2;
	Thu, 10 Dec 2026 13:23:41 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013056.outbound.protection.outlook.com
 [40.107.201.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5713C10E2A2
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 13:23:35 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AFXMlVWPh1Ux2iKgWtn2NnbPzAsBFHk3XO/5GHdlZQLvpJcdHZoWToMy13XY0SFS/0l8bGu1bSQjL/iycvUzvJbqHlPDnlJcou+ampBSG7fE5e6GOa48oevWBu5oCKdy7jc1RjEwrHu3UtqL1PGPQ5Cz+6vz82NAXepfdMyGzTbdMlcjNqX59m8ofIHfvwVmbUMeib44ZaA/GfHr0/fpNFGKINee+wyC+IgGZscDe2YegTRD+jb9M3IHCCPbj5o94oyO8coSYzKElWhSU0MLxyrZ3XnHNlOMgIVJIA9GxUB0xqGEAl2ypd0E/t4Mmzah4kk5UY4fmGY7rdSxrqs++w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gC8UdE7PChebG0eBU9qZbfMl+ZEoXREkiR3vw6AwEc4=;
 b=SX7CWmmhRdCHbwVEciDDkKdyDn24L/PnGiy2Szy4sNaAMcgRNU30aTJnxx2x9NwLBV30G1yRFIj3KOiLpgiF5qMMPbQUH7lC2q1r1U/NHeyhf6fFeSLSiWyffIcxEz3QxBhAlxsJkOBIIjbdxO7ijAZuvUVvwT/SieFrqpN3Icck3+4V75/FLA1Otq5HO1fhs0SpmYu6oJ2RE59po3nMJGogGqw0ymayUlP/srWZssIFGohekWml9NbYZk0/wsUd0Cp1JXwZK3pAeR0gYTR2BT/z9IfBrOzmKTaSwGRUXkYCBPyD2hgI90V4hTLabgKdz96cOn5mr9eOdVIlmkTaqQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gC8UdE7PChebG0eBU9qZbfMl+ZEoXREkiR3vw6AwEc4=;
 b=sc2mYteDn09SCdhEiQ9Y47Smqj8v05it92JrBjPjUt5XJrMYje6K3eKbfqAtY2/bXRHv4+88S7NgtVna1GXdjPBRFQ+BybsfvAyoNpEYO+27eDkbEGe1wEh5XjbV92IRuhlde6ItnzvvYsRkdX/zn7tsBG1WaOHwwCQwzgZV6tc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SJ0PR12MB5673.namprd12.prod.outlook.com (2603:10b6:a03:42b::13)
 by CH1PPFDB1826343.namprd12.prod.outlook.com
 (2603:10b6:61f:fc00::628) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Thu, 10 Dec
 2026 13:23:31 +0000
Received: from SJ0PR12MB5673.namprd12.prod.outlook.com
 ([fe80::c3e5:48f8:beb6:ea68]) by SJ0PR12MB5673.namprd12.prod.outlook.com
 ([fe80::c3e5:48f8:beb6:ea68%4]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 13:23:31 +0000
Message-ID: <8b717de0-3744-414e-beae-c22f6ce64f62@amd.com>
Date: Thu, 10 Dec 2026 14:23:27 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] dma-buf/sync_file: don't truncate the size of the
 fence info array
To: Sanghyun Park <z2ad0nam@gmail.com>, Sumit Semwal
 <sumit.semwal@linaro.org>, Philipp Stanner <phasta@kernel.org>
Cc: dri-devel@lists.freedesktop.org, linux-media@vger.kernel.org,
 linaro-mm-sig@lists.linaro.org
References: <20261210002201.1967-1-z2ad0nam@gmail.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261210002201.1967-1-z2ad0nam@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BLAPR03CA0155.namprd03.prod.outlook.com
 (2603:10b6:208:32f::13) To SJ0PR12MB5673.namprd12.prod.outlook.com
 (2603:10b6:a03:42b::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ0PR12MB5673:EE_|CH1PPFDB1826343:EE_
X-MS-Office365-Filtering-Correlation-Id: 3d6211f2-7c00-48e2-f1bf-08df56c0c8c0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|11063799006|5023799004|18002099003|22082099003|10067099003|261022105027099003|261022075727099003|261022113327099003|56012099006|261026140227099003|261028144727099003|261021121427099003|261026121527099003|261021123027099003|261102130727099003|261009223027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: 2Uukud+fcMcTVy4VHsP0vacNfYO/+CRBJbiSGoOjRGQz/M8x6kQpcRJC25XfK02voB1N6y4+TZUdnSal+H874OKPaDdi96IHGg4wNxERHRCXjcjVgL4t4/xfZCOiu9W8MLbzm7MJC2qgvSlhM5NTnQAStSQvf+UTar/wE4S14dlAP0Qdj8MUehuuUDovK09OP51zLLvmUlNI2NbHVFhp+fdykxmsUQp9mdQD+spKvnvrVtg97gQF4qf6Sl8qyeeIlqTZnWkCKfqxJV6fYcODxBXRrJeIqxDTKg3eUH3rS9TaPSoNm7RTSS1aKUCTsZZY9f580L55xFKyFLQv5q56nhwYZyV3RcrdbnFf5uLn0U29Bfm/tmSEtuQViuCoQsTZdgFzXnfCK/sFxPAOnbDWxTpm8gR0iueL2nd/QoTGDnYSSHTtb3ryiZ+fDbBAAoTVoQZBynCfuno3uJw5Qg/+cU70Ounj7np6rrAVgriAj7WbgujWLAg+qyXLVk1ibaFbiG6OB+ZdYi4OU01LxBAUeHLQS+QDbdeIRwj4zjAsgH4w2FJUMsQZjKTM3a7jJxNeLgtLtKMlNKcKqWDI0S3pnKSVuriog171d94enIQ73ppSwloOl46X3XqAY+one21VasNqWC2sVYBEnZUrT52H/+gM16EmVAbyM1NlQ+hW8Oo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR12MB5673.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(11063799006)(5023799004)(18002099003)(22082099003)(10067099003)(261022105027099003)(261022075727099003)(261022113327099003)(56012099006)(261026140227099003)(261028144727099003)(261021121427099003)(261026121527099003)(261021123027099003)(261102130727099003)(261009223027099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NndyMTIrQnVMb1JnU0E0dFM4UVpuWmtPUWpuTXhWUzlzSUpNVTBaa0twdXB0?=
 =?utf-8?B?aVRFY2duOE1OMnR1SVArdFozb2VWRG4vY1Y1Q3lCWG92MjZXbWsxU1hGbVJ4?=
 =?utf-8?B?NXMzNUtzRy90UXUrYlFiZUx6RE11dDU5QUcydERURndyRkpmVU5QcG8zZWZY?=
 =?utf-8?B?U0FCeEVGV0VaMjRDSzVEY05nVk9FMGRnVkQxVWJwekRydFh3VzUvZ0tEL0tL?=
 =?utf-8?B?czNoWW5BRVVRVittMHdRS2RKcnBob0JteWRzMEQxM1c0QXlkUlJEYnpPcWVm?=
 =?utf-8?B?THRWTGwyeUJwa2RGbjR1Wmx4M0dlaVNQQmdtS3lCOHF3UWhzZUYzL2FFSWp6?=
 =?utf-8?B?ZFRWTStka3ZSNHN5a044Z2lmM245c3Z4bVdIdzd0bWNiUWkvVFVIQU05RmZ4?=
 =?utf-8?B?U1g4NGtnOTVtYWVHOWF2cU8vdk1oZUFuNlM2RzdkV0x4b3gyaVVhVWlMUkRo?=
 =?utf-8?B?RXhVTXBWWTNicWMrRXFnbEE3Zis1WE00OERoWDQ5enA5NzZxdTc1UEQzNlhn?=
 =?utf-8?B?VjZ0VkM3a3oxU2J0WFllbUI2dTRlQlVJOXhlY3IrVU5WelFrcVNFVjhFNjZn?=
 =?utf-8?B?bGR5R0c3eDNwU2V5ZWNLZlhSTXVRZCtTT1RtcUJMVkJQQUFjUXdGbGRYaFBa?=
 =?utf-8?B?WFQrRXhtZVozZW9XeGcrU29tU1NrbjVXdkhqNWM4QzU0amI3elUwWTBHZnQx?=
 =?utf-8?B?aHBGRGdWdEN3QTlzOWU4VGFQWWJPbmZmYjQvUHVaRWpQN1BJYjBpb3kwREtQ?=
 =?utf-8?B?RjloNUJZS3d3VEFRZ3YrdXd0cWFUOGl5dWJUYWR6QkZPY3cxK1kxaHVuZTZZ?=
 =?utf-8?B?bHBESWpBck1sYkFUTjVlMVlPbWtNY050ZlFoV1VuaUVrMEg2MEVYRHdQd3lu?=
 =?utf-8?B?QWZmaU1CVHBEY0lsQzJmaDBMdm5XSFJha1BTYWp2TytaaFg0T3RBMzRXd0lp?=
 =?utf-8?B?VytZbi9pYUFtVEphYVRmS1lraC90ZzArNkZ3QVVkODBZOXNTSGRRdjd1VGVT?=
 =?utf-8?B?Z3pNM0tnSzNKYVFlU0NURXo0RGc4VnJUTTVYU3ZCTlphWW1WekdzRldERDJY?=
 =?utf-8?B?VFliT01WWEFtL1dacXowZ3htZWF4bDNXZlhKQUgvLzJzN0dJVWtsZnprYXFO?=
 =?utf-8?B?N1NUTzdCQ2ZtcDE2cjRDbXpEaWIyaVZyOEx2K0tMSkZDUVk3T1ZDN2EzYm5K?=
 =?utf-8?B?YUErNjVGTnZtUjk2OTM5MFU2b3JxdGpqaFlMdGtxME1aSEI4L2pqUzNrbU11?=
 =?utf-8?B?OXZKTFMvbnlSc3AyN0JSb1FOMHVUN01YRXZxR0UvWUZQbzBsc1FJT0hqRDdn?=
 =?utf-8?B?V0tFcFhzQUNVS05MNGUxc2hGVlhZOWFZbi9tY3Y0djRnRkJISUdiVVVCckND?=
 =?utf-8?B?RUp3WEZuY0NiUVgrc2l6T0V5NnloSllIT0pDbnY4WVFBcDlGdFYwRGRBTCtK?=
 =?utf-8?B?QnNLdGJtbUtMTUZvYWRKSGlndzNuNms0OFhBNnRNYmJ6eGREZ0lOT1Z3WVpB?=
 =?utf-8?B?dkM2TUluZWMzOTIzNjN2eU9FUzl6ZFBKVk5FM2ZWeGNaOEk2dElFdEhnVUdt?=
 =?utf-8?B?U01GSVlJK1NySldLM3orYkpNZXJmTmZrUnRUUUpJcUsrdlRLQWZheHgzUUMz?=
 =?utf-8?B?RmswQkRINmMyU3AyeXYvT0pQUkVGaHF6dGNDU1ZOT0o1MVpXL21FdTBZUjBq?=
 =?utf-8?B?c0RuUk80Vy92cEo4NEcvUzhxSDA1WHVNTmRiOFVIMGxOMVJ4VFdJanNDQ09r?=
 =?utf-8?B?Q0hhVnREOVJlYVVhOFhMQ0FYMWxITHZqUlhlS3djZllpUUFXcWVYN0xybnRv?=
 =?utf-8?B?MDhCOTYwb3hJMkFLMG15enl3bkJ4YVd0S1pLcFpwYW9WRlNkNE9hMlpCcXlz?=
 =?utf-8?B?NlFhWG9QREtEZU1pazFvWXhHUEh5ZjFTL1oxMnlPN3VXNkpVQW52a3dENi9o?=
 =?utf-8?B?ak84OE9tYUlxK01MVWFRY2ZFdHRaQ0hGdE5xS1JkM1hsQ1poQi9vSDRGOUp2?=
 =?utf-8?B?ODlidDdzSWtKZ1NSZWFXTDVqVVEzZ1ZSYmJLa0ord0ZNVlkrQWRkVGVHZ1FM?=
 =?utf-8?B?SGxmSHppMDlsaisyUk1BRk5Xb29BT3BRSmZuVHpWeWRJNzdLU3d1THdZcUlU?=
 =?utf-8?B?d2QycWYwbVd6ZzRyL0tzUktxeVVoSXJVV09ldGxXYlJjSzJpRGorMHZUK0Ny?=
 =?utf-8?B?Nk1wc2UrQTRNbU50ZDFmdkZibUxmN3puaTZhOHllT1l3aVo5UWZYcVlVYmdp?=
 =?utf-8?B?YnNZbHdNY1pMSTV1eGd4RmRoV0wvYTRWKzNVdDl0K2tQZkhnUjhLckc4Wlky?=
 =?utf-8?Q?+w9i336K1lOk148Eh/?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3d6211f2-7c00-48e2-f1bf-08df56c0c8c0
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR12MB5673.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 13:23:31.3560 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2JLY5MZCFgYlCaytDQImmCrj0HBZTBC86Ut2uHV9AYFm5Zjvz79f78uxjf29+Ozw
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH1PPFDB1826343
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 01:22, Sanghyun Park wrote:
> sync_file_ioctl_fence_info() counts the fences with
> dma_fence_unwrap_for_each() and stores num_fences * sizeof(*fence_info)
> in a __u32. The iterator returns the entries of a dma_fence_array again
> for every dma_fence_chain link that contains it, so the count is not
> limited by the number of fences that exist, and a user with access to a
> render node can make it large enough for the multiplication to wrap.
> kzalloc() then returns a buffer much smaller than num_fences entries,
> and the second loop writes fence info past its end, an out-of-bounds
> write on the kernel heap:
> 
>   BUG: KASAN: slab-out-of-bounds in sync_file_ioctl+0x9eb/0xaf0
>   Write of size 4 at addr ffff888013a84c40 by task python3/115
>   [...]
>   The buggy address is located 0 bytes to the right of
>    allocated 64-byte region [ffff888013a84c00, ffff888013a84c40)
> 
> Allocate the array with kcalloc() and keep the count in a size_t, so
> the multiplication is checked. Increment the count with size_add(),
> which saturates instead of wrapping around on 32-bit, where size_t is
> no wider than the old counter. A count too large for kmalloc() already
> failed with -ENOMEM, but only after a warning in the allocator, so
> check it against KMALLOC_MAX_SIZE first and fail without the warning.
> 
> The copy to userspace also used the size from the first loop. Signaled
> chain links can be garbage collected before the second loop, which
> then fills fewer entries, so copy only the entries that were filled.
> 
> The problem was found, and this change and its tests were prepared,
> with the help of an AI coding assistant (Claude).
> 
> Fixes: 519f490db07e ("dma-buf/sync-file: fix warning about fence containers")
> Cc: stable@vger.kernel.org
> Signed-off-by: Sanghyun Park <z2ad0nam@gmail.com>
> ---
> Changes in v3 (v1 and v2 were not posted to a list):
> - Don't use __GFP_NOWARN. kcalloc() still warns on 64-bit for a size
>   above KMALLOC_MAX_SIZE, so check the count against that first.
> - Drop the u64 count and the U32_MAX check. Count in a size_t and
>   leave the multiplication to kcalloc(). size_add() keeps the count
>   from wrapping on 32-bit.
> 
> Tested in QEMU/KVM on x86_64 with mainline b83b037f934e and KASAN.
> Without this change the reproducer gives the report above. With it the
> same call fails with -ENOMEM, with no KASAN report and no warning. A
> count just above the new limit fails with -ENOMEM without the warning
> the unpatched kernel prints, and a count at the limit is still
> allocated. Ordinary sync_files (a single fence, 500 merged fences, a
> timeline export of them, the num_fences = 0 size query) report the
> same counts and entries as before. With a sleep added between the two
> loops for testing only, and chain links signaled during it, the ioctl
> copies only the entries it filled. Not tested on 32-bit or on GPU
> hardware. A reproducer is available.
> 
>  drivers/dma-buf/sync_file.c | 19 +++++++++++++------
>  1 file changed, 13 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/dma-buf/sync_file.c b/drivers/dma-buf/sync_file.c
> index 2166bbdf7e..b84cc417fb 100644
> --- a/drivers/dma-buf/sync_file.c
> +++ b/drivers/dma-buf/sync_file.c
> @@ -298,10 +298,9 @@ static long sync_file_ioctl_fence_info(struct sync_file *sync_file,
>  	struct sync_fence_info *fence_info = NULL;
>  	struct dma_fence_unwrap iter;
>  	struct sync_file_info info;
> -	unsigned int num_fences;
>  	struct dma_fence *fence;
> +	size_t num_fences;
>  	int ret;
> -	__u32 size;
>  
>  	if (copy_from_user(&info, (void __user *)arg, sizeof(info)))
>  		return -EFAULT;
> @@ -309,9 +308,14 @@ static long sync_file_ioctl_fence_info(struct sync_file *sync_file,
>  	if (info.flags || info.pad)
>  		return -EINVAL;
>  
> +	/*
> +	 * The entries of a fence array are returned again for every chain
> +	 * link which uses it, so this count is not limited by the number of
> +	 * fences which exist. Saturate instead of wrapping around.
> +	 */
>  	num_fences = 0;
>  	dma_fence_unwrap_for_each(fence, &iter, sync_file->fence)
> -		++num_fences;
> +		num_fences = size_add(num_fences, 1);

That looks uglier than I thought it would be and traversing a data structure with more than 2^64 entries will take hundreds of years and is completely unrealistic.

Maybe make num_fences u64 instead of size_t to make sure that this will never overflow if size_t is only 32bit.

Apart from that looks good to me,
Christian.

>  
>  	/*
>  	 * Passing num_fences = 0 means that userspace doesn't want to
> @@ -329,8 +333,10 @@ static long sync_file_ioctl_fence_info(struct sync_file *sync_file,
>  	if (info.num_fences < num_fences)
>  		return -EINVAL;
>  
> -	size = num_fences * sizeof(*fence_info);
> -	fence_info = kzalloc(size, GFP_KERNEL);
> +	if (num_fences > KMALLOC_MAX_SIZE / sizeof(*fence_info))
> +		return -ENOMEM;
> +
> +	fence_info = kcalloc(num_fences, sizeof(*fence_info), GFP_KERNEL);
>  	if (!fence_info)
>  		return -ENOMEM;
>  
> @@ -342,8 +348,9 @@ static long sync_file_ioctl_fence_info(struct sync_file *sync_file,
>  		info.status = info.status <= 0 ? info.status : status;
>  	}
>  
> +	/* Signaled chain links can be garbage collected between the loops. */
>  	if (copy_to_user(u64_to_user_ptr(info.sync_fence_info), fence_info,
> -			 size)) {
> +			 num_fences * sizeof(*fence_info))) {
>  		ret = -EFAULT;
>  		goto out;
>  	}

