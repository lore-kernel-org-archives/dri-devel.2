Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D4FC606A33E
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 18:18:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=jFaZ4yEv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 05AF710E93A;
	Thu, 10 Dec 2026 18:18:11 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012047.outbound.protection.outlook.com [52.101.43.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 73D9F10E93A
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 18:18:04 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qgNsOpAuEY5H6M4CZEZ4ICUu16xmmuU2EaxqDW/9ESmfLYVscktVg1RlDaVSlrievZPejROQ6vp4gwUrYuWQftwFMCK8aKNv1axAfCgx0STWPMv7/OAMRZQPHEjmJ7vpxAvEWj++jzQ9lIyIvp3p+7YrSXrK8IJzLij0RWnjjpbQY2OtSOvX6JUZ3UAkBIJecmun/1wLh52LwHYLvvJKamn5hFFYE3iqACb/+QLiclZG1IfbsmKPIh8jZ02t429trB/qjdvu/0Acg8fmKEuZn0ZJOFyjsyg+TDHt5DcQA0IBzumcCxDBc46sZbz4BQEgq42opXECcgAgqoWmEej0PQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rMNn8KsKeS7RuanI60GycFprTI/aDaCSpIC1XZEE46Y=;
 b=bb9Aud6+c+wrNVzdZ7SBT4zgFX9N1NrGReuWw5R55dHsgHJEkUz0DBOC+lhGNVTIal3rN9VYVILN19ciXViXY0YPEANDufjHCad0oolv5w7cXhcB6jUf8zzrDdBZBXSDjJoFBNDDuRtR+iGJtCDnRW9Eh4D1uD5GEAYYEfbCskHcz0kUKOM9ptuR8RgZKxREa69R125EBbU74Gh6B0iobCzaLEgwmWz8tYAt999pc8JA1mYK9fe77Ip/HiXJL89A+eYKaAIuFjVIFkBYyYvDNu4QzIGq5nRDfFAmlP8Ppq5HHyEt27xmW29k85yUC5UTqLOwx372UV9bK3iH1berRA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rMNn8KsKeS7RuanI60GycFprTI/aDaCSpIC1XZEE46Y=;
 b=jFaZ4yEvJA5IGZkgQ02oSESaT//03c8QFw7OOG/pf5k5EAW8VDk97dtGyvb3A15iQrODWJWdin822VuQ95ueRnLUc/Q86/VZktV1Q/by2sLdXuBrjG35afEqQkelV6K7nHX+FG6B34t/0GUNJ23MNxLFU4MRUx7HX8m9bGdEAzc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SJ0PR12MB5673.namprd12.prod.outlook.com (2603:10b6:a03:42b::13)
 by PH6PR12MB893224.namprd12.prod.outlook.com (2603:10b6:510:3da::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 18:18:02 +0000
Received: from SJ0PR12MB5673.namprd12.prod.outlook.com
 ([fe80::c3e5:48f8:beb6:ea68]) by SJ0PR12MB5673.namprd12.prod.outlook.com
 ([fe80::c3e5:48f8:beb6:ea68%4]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 18:18:01 +0000
Message-ID: <c347fe6f-a7b4-4e53-a430-868cbcbf1885@amd.com>
Date: Thu, 10 Dec 2026 19:17:57 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5] dma-buf/sync_file: don't truncate the size of the
 fence info array
To: Sanghyun Park <z2ad0nam@gmail.com>, Sumit Semwal
 <sumit.semwal@linaro.org>, Philipp Stanner <phasta@kernel.org>
Cc: dri-devel@lists.freedesktop.org, linux-media@vger.kernel.org,
 linaro-mm-sig@lists.linaro.org
References: <20261210041432.5286-1-z2ad0nam@gmail.com>
 <20261210140551.48711-1-z2ad0nam@gmail.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261210140551.48711-1-z2ad0nam@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR4P281CA0142.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:b8::6) To SJ0PR12MB5673.namprd12.prod.outlook.com
 (2603:10b6:a03:42b::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ0PR12MB5673:EE_|PH6PR12MB893224:EE_
X-MS-Office365-Filtering-Correlation-Id: f49e1f83-e58b-4e36-6e96-08df56e9ed1e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|22082099003|18002099003|261022113327099003|10067099003|261021121427099003|56012099006|261021123027099003|261028144727099003|261022075727099003|261026140227099003|261026121527099003|261102123227099003|261022105027099003|261009223027099003|4143699003|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info: bwClD7BFSW4/65X6gNzD5i7hL19nrrCGMFZWkXle/vpeLxiBnXPvEiqba2GpblIUnDlsQAkW6dYP6j+WAmrmo7jOiN+z4EHXI0x6j7IH7QBXde3rTvcPgResppR5g7DQ2tr0D7xOCCoiGP3ppuqXBIXkXuxjxMGgaweClqHjvjLH2rpzHErm1scSCBUoYXwCe6ieSrbSIJEdimEv8wdLz61RP+7MjQE42+45YGKDEy8pAicLvv8KphgoNDCkf4vhPWOy891uJx6j1kGIUiYv61Smd/8OWVHM3RgXZFcgLz846v9xALu62LHBzxNXSQE+zjtw8vuZn0MVyZmDYeT/PTN9x+R6v2dM69NTCenNnOtEWtpiKanTvvP+6ecQ006k0ev2AvRvyj2ysJq6Gt3abvbUMrZc++Q6441aRorLXz/EAt5Jblgu2GQf32xHvaFcifL0EHfhdcanpNx5BZU/iwvrM5A1tcAHgj3zuLp6qi3f4P97WiIXPvOHp0eXOjAXvb4iSRViIbQLSDxLJ8dXsvR/N1k0SaQ+Kl1TD5tBICRxiO+d4ej3t4mvcqHbsQa/+owMyYUIm9RoxZfVB9SI6AVYoYPyY9HttFQI55668RFqMXBr87Clr25j0UbQ8U7w
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR12MB5673.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(22082099003)(18002099003)(261022113327099003)(10067099003)(261021121427099003)(56012099006)(261021123027099003)(261028144727099003)(261022075727099003)(261026140227099003)(261026121527099003)(261102123227099003)(261022105027099003)(261009223027099003)(4143699003)(11063799006)(5023799004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?c210YmVVaW9sekd0R3dYYUprMUoySzlpMTVWcWJkY1RkM05VT2pDLzN4TGgr?=
 =?utf-8?B?cWVVbHdzbjNMSWJBczhKOTJyM2JZV3lmakJFeGp4MFpWdmw2YzVpamhZbFJu?=
 =?utf-8?B?YkkwelJ4cWg3OEVkeUYzc3Zlb0MwUjF1SXE1MGtZN3JUc1psZDQzNXdrNlJ1?=
 =?utf-8?B?SStTakN4VktHNUlwcUI1K3JXcit1VCtWNXExWWRIZ2cxMUdqOXhhQWc4RmF6?=
 =?utf-8?B?KzJ0NWI1eUo5MHhDSVFYaGIzdm5xZ1FabVNrS294b0NnWEM2N21YbDhwcHZN?=
 =?utf-8?B?QXgvY0JKTGEyb3RjekhhWnVmYi9VZ2NZQmhleGF2c0YvZ1B0bzh4bW9BMkEx?=
 =?utf-8?B?QVZzeDFYeHpuY2h0alRDL0pCK2FSaGdBNDRCZkowTnp5SHlnZ2hNRmFvWld4?=
 =?utf-8?B?MFhQVDEzUnlCTXhPc2NPSi9LbjlXdnovSkFxVmdKVTd3WFpoYjE0aXNFVU4x?=
 =?utf-8?B?Rjgyclg0TFUzM0h0cnZHMEt2MDlsTFJFSmNVZnovZUJwZjB1RnVGZXVJbHE2?=
 =?utf-8?B?SHVObEkwdFpMOFpxWEJweUg3eGFIL3RnVkp4eFZ4UlV0ZlFPSUhDQndsdi8z?=
 =?utf-8?B?c2RrT0FVWUhKR1Avcm5VeStzVDloeDhmZmhENVRtbWVnTnZHeER0Y3NPWmRw?=
 =?utf-8?B?Zm5VZFpGMUhGL3RSY1pNZzBHM21sZWZvbklWRDJOTWZqRy9XM0JVWnQ3eE1F?=
 =?utf-8?B?WEtDbmRGRjl0eHhvYmUvZkNSREVWUWVRKzhJMERtd0xxOVdpOENOV0NxREpo?=
 =?utf-8?B?VGtCb0VEYzc0RVZ1ZW9sQVpvMjZydE9OcVVYbXVjY2kwa1ZpOGEwWkpLNGRi?=
 =?utf-8?B?NXZwcGpkNHJwZ1pOQ29ReEJqVnNBWit1SlVEaENFQlBiUzNSVGYwZ1ZRZ0lK?=
 =?utf-8?B?SkNQVmVLMGU0ZEVtS1VrVVNXSFFKcnRlWlQxVFRIcHQvSUFJdWJIdEh2S3Q1?=
 =?utf-8?B?SzlUeThoam11WUw0K0RtcUV2a0h0QytFM1BiWnNRRzFXN1owRHA4RjJTbWlv?=
 =?utf-8?B?cHRXTUM5Q3VGMUlLQXZWT3pYT2ljYXk4aEVaSDBnZFVnU0J2a0JzT0tlZE04?=
 =?utf-8?B?THRYd3hhS2tEVS9ZKzFTMS9iL3JRaUN3RUtFQnVIeGFRSlF3aHZwZ2JhZjFK?=
 =?utf-8?B?NWtlYlpLYUlKTGQ3TTk2L1ZVQVZzb01OeVc0eVRrdTRUcy9YY2t2TFE5TlRz?=
 =?utf-8?B?amdFck9kOUZkaG4xM2tXM3BaNzhOVUd4VGx4cWJpRExlbWFrUjF5bVBmOVBy?=
 =?utf-8?B?cEZmWE0vakJPZzdHQ2J5MnE4QVdwZWZyVjRsVjJOdEM2a0wwdWRRV3FCbEJB?=
 =?utf-8?B?bDF6WDBxRDRQazlIbXdZV0R3WmdnQk1jc3ZJdTZHZkNPUkhaeHhnRys2Qldh?=
 =?utf-8?B?YklsK20wc0t6R2dTQkh1L0NrVWVMTkhBU0NCaU56S0RqendaMzJSKzNTcldY?=
 =?utf-8?B?SVRXM3lsOUxnLzVDNVNvWkhGWmFvRGRDeW5mcXBZM2xNc0ZTV3dLckdKL2Iz?=
 =?utf-8?B?bm5YdDV2MTdQSk1nUExBMFN2YjJoSzI2OUZTZ3V5WStpTGZXUHU5YjloZmR1?=
 =?utf-8?B?ZVNib3JnQTJ6OXBGNnBGM2N6bXpCMEczVERlaktsYVRwcWhrMWpKd0h1a0dY?=
 =?utf-8?B?eGN1OEtpbWN4ODJkQ0l0WW5xSUVwOXF4WXp6NnJuaUhTQmxya3ZtcmxZTXpy?=
 =?utf-8?B?YXQxTUtWNGVaWGZCYWxIbGdnT0xUS0lTdlFUS1ZKVXNyM0tTWkJQY291ZDU3?=
 =?utf-8?B?bWR6M3p2WlZ0SW1JcmlnUHZGN1hwRldxZ1lycnpYbWsva1piQWpnMEdRWVhU?=
 =?utf-8?B?RXlnWitRUk1OY0hvWXloUHVrQ3RkVnQrQ1dJc0ZlNkQwYkE2ZlBnZ1pLZjM4?=
 =?utf-8?B?blZ3elQxeFEza2J4S0QyZktVMDNKcXZUaXVKOW9FaXV6Q0ltTkk0M2NkTWEy?=
 =?utf-8?B?Z2NJK1JqSG5RcDdFR20rcExoS3BSRWE2SjRyNXViNWhHQXlBNEZmaThpZ1RZ?=
 =?utf-8?B?TEYyek9ad3J0bGJrMVVORC9ncSthVlUzWjhVbGlXU1I0TEpETjVTWnh0ME9M?=
 =?utf-8?B?VWtMYTVzTHgxeGFsTVMrc2N3QlFwWGRCL0c4RGRJNUJGU3BFM3d5Z040Z0tC?=
 =?utf-8?B?MmpWZnZKWWs3bDBMVENBbE90Q1BYSFlJWkFqY0tCR09LTDVzSDlibUZxT3hr?=
 =?utf-8?B?RStKNEVvdnpsbVNVZlFJYjk4cDd0a2dkTWlBRjJsTFBVYW42WVZOanN1YVpT?=
 =?utf-8?B?TFBIUWJnQkFCbTdhNWdibTNZYnRYS0k3QVF0Um1XVmlSZjJOQ2lBaVpLUjYy?=
 =?utf-8?Q?Zr3qmCNdm9dXX/EAc/?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f49e1f83-e58b-4e36-6e96-08df56e9ed1e
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR12MB5673.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 18:18:01.7212 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: f9LGsZJG2lrYPbSJiwWD/bUk0z2QA5clZVWd+Z/aRkKkDVaKNL4imGh5T4HOuGPn
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH6PR12MB893224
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

On 12/10/26 15:05, Sanghyun Park wrote:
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
> Keep the count in a u64, which does not wrap around in practice, also
> on 32-bit. A count too large for kmalloc() whose size did not wrap
> already failed with -ENOMEM, but only after a warning in the allocator,
> and the num_fences = 0 size query reported such a count although it
> could not be retrieved, wrapped to 32 bits once it passed U32_MAX.
> Check the count against KMALLOC_MAX_SIZE right after counting, so both
> fail with -ENOMEM without the warning, and allocate the array with
> kcalloc() instead of computing its size by hand.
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
> Changes in v5:
> - Count in a u64 again, incremented with ++, instead of a size_t with
>   size_add(), as suggested by Christian König in his review of v3.
> 
> Changes in v4:
> - Check the count against KMALLOC_MAX_SIZE before the num_fences = 0
>   size query, so the query no longer returns a truncated count (pointed
>   out by the Sashiko review of v3).
> 
> Changes in v3 (v1 and v2 were not posted to a list):
> - Don't use __GFP_NOWARN. kcalloc() still warns on 64-bit for a size
>   above KMALLOC_MAX_SIZE, so check the count against that first.
> - Drop the u64 count and the U32_MAX check. Count in a size_t and
>   leave the multiplication to kcalloc(). size_add() keeps the count
>   from wrapping on 32-bit.
> 
> v4: https://lore.kernel.org/dri-devel/20261210041432.5286-1-z2ad0nam@gmail.com/
> v3: https://lore.kernel.org/dri-devel/20261210002201.1967-1-z2ad0nam@gmail.com/
> 
> Runtime tested on v4 with QEMU/KVM, x86_64, KASAN and mainline
> 07aa4b02beee: the reproducer's call and the size query for its count
> fail with -ENOMEM with no KASAN report or warning, a count at the limit
> is still reported, and ordinary sync_files report the same counts and
> entries as before. v5 only changes how the counter is kept and was
> compile tested on x86_64 and i386 with W=1 and sparse, with no new
> warnings. Not tested at runtime on 32-bit or on GPU hardware. A
> reproducer is available.
> 
>  drivers/dma-buf/sync_file.c | 18 +++++++++++++-----
>  1 file changed, 13 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/dma-buf/sync_file.c b/drivers/dma-buf/sync_file.c
> index 2166bbdf7e..b098d6434a 100644
> --- a/drivers/dma-buf/sync_file.c
> +++ b/drivers/dma-buf/sync_file.c
> @@ -298,10 +298,9 @@ static long sync_file_ioctl_fence_info(struct sync_file *sync_file,
>  	struct sync_fence_info *fence_info = NULL;
>  	struct dma_fence_unwrap iter;
>  	struct sync_file_info info;
> -	unsigned int num_fences;
>  	struct dma_fence *fence;
> +	u64 num_fences;
>  	int ret;
> -	__u32 size;
>  
>  	if (copy_from_user(&info, (void __user *)arg, sizeof(info)))
>  		return -EFAULT;
> @@ -309,10 +308,19 @@ static long sync_file_ioctl_fence_info(struct sync_file *sync_file,
>  	if (info.flags || info.pad)
>  		return -EINVAL;
>  
> +	/*
> +	 * The entries of a fence array are returned again for every chain
> +	 * link which uses it, so this count is not limited by the number of
> +	 * fences which exist. Refuse more entries than can be allocated
> +	 * below, also for the size query.
> +	 */

I think I know what you want to say here but that doesn't sound very descriptive.

I don't think need that description here. So please just drop it.

Apart from that the patch looks good to me now.

Regards,
Christian.

>  	num_fences = 0;
>  	dma_fence_unwrap_for_each(fence, &iter, sync_file->fence)
>  		++num_fences;
>  
> +	if (num_fences > KMALLOC_MAX_SIZE / sizeof(*fence_info))
> +		return -ENOMEM;
> +
>  	/*
>  	 * Passing num_fences = 0 means that userspace doesn't want to
>  	 * retrieve any sync_fence_info. If num_fences = 0 we skip filling
> @@ -329,8 +337,7 @@ static long sync_file_ioctl_fence_info(struct sync_file *sync_file,
>  	if (info.num_fences < num_fences)
>  		return -EINVAL;
>  
> -	size = num_fences * sizeof(*fence_info);
> -	fence_info = kzalloc(size, GFP_KERNEL);
> +	fence_info = kcalloc(num_fences, sizeof(*fence_info), GFP_KERNEL);
>  	if (!fence_info)
>  		return -ENOMEM;
>  
> @@ -342,8 +349,9 @@ static long sync_file_ioctl_fence_info(struct sync_file *sync_file,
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

