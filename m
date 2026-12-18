Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6305A606A33E
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 10:09:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=suvQ3nNj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C7DDD113537;
	Fri, 18 Dec 2026 10:09:29 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010027.outbound.protection.outlook.com [52.101.46.27])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4BB11113546
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 10:09:23 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mtMdzmbm2pyqR/v06MLzHBvT6NlsLgN3NSXxxT8ZRN5k3MqmEtjCp71KeLYw1TgU3i1h9/oKMsjFDRLAtpJPrCQmvK9o49HmwSw+ZhYt7W6CbPiUftbZzoopxKTCrHw7HezGeJF9Mu5tiFrIRtTiMUj0+Ld434OTSR3wGpkhTHrtClPj1I0x3Q4QRruKKyw+aYKbU5srn1CLnEfkisuP2jooPMcdM4z2wun6jFAhuFjoZ6yT7YZ0gKGVhhRDgoYftC6grL6rG8wOtdf50U5VrfzGnGMXnycfamGzB5UJjb6bf1+yMeX/9Bv5HnF09cU4EW1WM+DYLUFyNVQn/EVdfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HkyQFBdl0eBC1Gmq1xTFV6VzzJeJ9z7bis6cU1OYoHY=;
 b=YxV7nEC+YjA9PjcjnbSvUfwrpmxa8CGYfpA3N+SjBvnDSGMPljdK2kP59vTNblW76zjCoHSB1upi9prq1hgkbi6P1vLWxf9y8f1FtS9fHuWt2Eh1QZbVK2SEKmKWSyZCbYbzyzduybYuY9FS76nFqmcv0TrF0eGTcG0K4cjdx+igjp4I+EqGv7g0/R8r+hff1ZfxaMA28ZogIKd7CDks/s3KMkApvwTrmlCaErysvwZZ+AFIvh20D7XdpMlbQKCWak/qpccN2K+Tiu0JLNomk0yWSeSxice5X2KCJhEq+e0eauMF9ZVGxc31JQy/R0g27iSlSrZ/Yv3nDGHFPuCp6Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HkyQFBdl0eBC1Gmq1xTFV6VzzJeJ9z7bis6cU1OYoHY=;
 b=suvQ3nNj66KHsiKa2EZdKP8QN2969LfKMMn035KYERbHSqnf3NzjZOApbX8jUKgv4cwk3poLqJ5txFdWrPY+PTR4VWHQoIKhsauzhnl8rD0du0kSwosI1g2rYK9hENLyAkevtZgmc6G/T/AL7LJwqyMjbIVOp7il3KDs/VtTlgU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by CH3PR12MB7500.namprd12.prod.outlook.com (2603:10b6:610:148::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Fri, 18 Dec
 2026 10:09:16 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0731.010; Fri, 18 Dec 2026
 10:09:16 +0000
Message-ID: <53d20c67-0d2d-4b28-895b-20e307c150d5@amd.com>
Date: Fri, 18 Dec 2026 11:09:11 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] dma-buf/udmabuf: serialize sg_table init and map
 bidirectionally
To: luob87709@gmail.com, Gerd Hoffmann <kraxel@redhat.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>
Cc: Sumit Semwal <sumit.semwal@linaro.org>,
 Philipp Stanner <phasta@kernel.org>, dri-devel@lists.freedesktop.org,
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261218062521.515-1-luob87709@gmail.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261218062521.515-1-luob87709@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR4P281CA0099.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:cb::17) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|CH3PR12MB7500:EE_
X-MS-Office365-Filtering-Correlation-Id: ae5642af-7e4f-4198-fa30-08df5ceef8b1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|7416014|376014|366016|1800799024|22082099003|18002099003|261026121527099003|10067099003|261102130727099003|261021121427099003|261021123027099003|261102123227099003|261028144727099003|261026140227099003|261009223027099003|261022105027099003|6133799003|11063799006|56012099006|5023799004;
X-Microsoft-Antispam-Message-Info: Hjn5QJc3dm4dgrZZ6VAMMSRD1ziDyJ3NW14L4Jk+MMg+Jyjqaxabp5CcdITK7MOx/ywCxDggacbc2J2aERlEoqgE6tfu7XNE9aQl63pmaR7ML0qRlWhayu7tBTTtCsmyIYJiTSnEa3szSXkkvPMJWjhHPI15yi/Eeaa7XGmcaDozgrG6fkxtNKtwFQvavz6XMnp4FceF+7IThSm9WD6Jnxufq7S6M+u1lixSy183oAfUQjYgz8uZQS4nBWsWETvBr2C4bt25aLyWrK12qzoJCauD+rSQt4kCkaVMw2oFqNNNW/qtGb7Ge9wgrR/Og3VhoEGFDdg4B+TegdNFdYT3TLMkm1+Gra2r0/8lbuQamXcqy01s+qS3tmlH0dSECz9AQezAyDW5Cy05Q0c6v9sjly21piYdAw5jZoYWWXXasCSHvjquL1jgmaFw9gIuq606RHVn/SjSQmZd41uQ8Myp4FvIqNDkPPAf9oxk39uVXLaBxvjUz8QumSPT/0QkAN9jWN69/gt8ygSIEHGOvTMKGny9sW1XJe1bn0r0/KkZNRpHfkTsIN0Xsa3kqwFKjxKMijsDuxddjTujdPIeLn26CJ2v113RCtNiVx+nJYpjqo3qSTh11oZFcUyCxpR/jWf70yfxtvu5CcQilIiBym5Sx5bJ6LW+fePl16ITWbdfiKo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(7416014)(376014)(366016)(1800799024)(22082099003)(18002099003)(261026121527099003)(10067099003)(261102130727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261028144727099003)(261026140227099003)(261009223027099003)(261022105027099003)(6133799003)(11063799006)(56012099006)(5023799004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MUd2MXptM0tWUGtRYnFtTks3SXJNNmlSTkdnbjM1cFNMQlNHM2RVMWtreW1Z?=
 =?utf-8?B?N1dGRnVXRWhOcEJ1VXUyRXppSkY5WFVKREIzbE5Gc2ZHbDcxeXNqOXRycUd0?=
 =?utf-8?B?bXNWNW9XRzdBZUhLTnZLdTlyUU5TaGU5Y05BenpEQ3cyQS92T2VXVGRXOFcz?=
 =?utf-8?B?c2ZTTzdTVkJZWW15TnhFUU5xWEM4YXlCa2lmR2VnOTVpK2ZwQTlZcjlGaGN0?=
 =?utf-8?B?UVNlazdBRFplWUFpbXQwTFU3aHdtbHpvQUJ6QjZBOGZycXl3T0h3aUNnbGMv?=
 =?utf-8?B?VHpsUXhqME95aVVXYlZibDgzd3dmZERkRWpVL2swQVd3QmR3bmlaYTJkdGFS?=
 =?utf-8?B?aUN5enNKaWdoL2J3RW9LZ0o1NmZIaUsrOC9pQWZxWDhSRGpKME5HTEhDVXlz?=
 =?utf-8?B?c2phMjFUUmFKQVJXRHV1MnlkUzQvS2R2YitENXBHKzYxWHdOeVhJWTdvU0J4?=
 =?utf-8?B?bWc2MFFvOTlqN3dwckhOYzFraGJkNEpYL3d6M2wyMTBweUNJRG1hNUFzb3I4?=
 =?utf-8?B?MlhGUVFuZUdBN3RVMjI3V05kTlptbFZlcVhYdE9TQUZsMFJVT2k3dVQzeGEx?=
 =?utf-8?B?eC9qaVpNYjVMeXhhMlZvQTZrR0o2L2FUTWpNNXhKR2ZWVEx3U2FaS1lsdmNm?=
 =?utf-8?B?WXB3ellzWEo2K1ZBampiTUZQekZNdWFHb3FKZnhHejdIanUyVXYzQjNyVU9u?=
 =?utf-8?B?Q3ZKdGY2d0tia3BaNnZGdDJZZERQOGFteXNDZ0dmNVdnaThzc09rbGVYd1N3?=
 =?utf-8?B?NkFVUjhxUENsSTdYeFV6VzNEcVFpMGpucEh2Vll0OEYrdnBQWVBOMHh3dFM1?=
 =?utf-8?B?Njc3SHNRc0UvVDlCdytUQlllWklTVXd5d1JTWUM1TE91SmFDK0syQVlTS0Fr?=
 =?utf-8?B?cXpCc0U4QStkVUtJZEZIMUFJd2d6SUdnMi9jQmpnUmMwVS9weWpHTTNJOFBE?=
 =?utf-8?B?KzdDNGJBWHVsZ2poVVRzYVFXMW5rS2NsZUtxeHlEZmkzUGdGemtjalgzMWto?=
 =?utf-8?B?SkV3SHR4MWwvYW40dGZYc2dhM0JpUit0QUxUVFY2cmVpanVRRDF4MXp3ekwz?=
 =?utf-8?B?L1oxYXZwakV3SDEweVc3cWhpOTZYVlBzWnZZdFhocHVjcnF2aitHMXRwR1RL?=
 =?utf-8?B?MUJRckxvQXZKVEtycXBBS1pLVWJ0ZXZib2k5TklPKzJFZE53VGNCQmYyeDY3?=
 =?utf-8?B?bGFjK0NCRWRWL0I4bHROVXQ3bDZQc010Y01RWWtoeU92T2dCZ1pxaEZ2ODVy?=
 =?utf-8?B?SXowZ2dBY2pMWDFRbTZpTURGeG02NUNCYVl3NWN3MDVvMEQ0RFZrWFdMUTRX?=
 =?utf-8?B?dzdrZkJEVWNrS0dBbHNLb05JeWNNTzJVSjFLZGl2UzI2aG56aVNpcC90a1pC?=
 =?utf-8?B?RVFCR2FsM2kvZS9peVJUUmJlT2ErUXNXZi9EVWRQTjlFdzB5ZkRqbEF6V1hr?=
 =?utf-8?B?RVhxR1lidGpqWnh3VGRvSk9GMml1VmpvSnh0RXNZNzJWSDhWOGhDVWNZK3ho?=
 =?utf-8?B?SlJWR0xJM1ZETGNIc1lUTHhobDZYWVFEN0IvdjFMZFBRR0UvWDBJQ1VFYkhB?=
 =?utf-8?B?MjNwSlBoUmpTWDcvRlNNNTRFRTlFVUljZ3UvOUVLQWlhK0ptR2JBTmE4VU1l?=
 =?utf-8?B?TTh6UGQvOXZuZzBreE9NR2tIM2srVXZUM09tRTE0djN2YU50Z3hZRXdlU3VX?=
 =?utf-8?B?MkJwa1JCd1k5Y1JxaEpYbDYzU1RlMTdUK0s5ZlE0T3hvQjhiNDVNemZNb1RM?=
 =?utf-8?B?cGt3T1dWcEYrdWhENloyVGtyUEVkUmJxQ2hzVGFCMFJlcWgyNXVNcUx5bmlM?=
 =?utf-8?B?RUpSN2MvZjJnN0lYaXd4TFVUaUpta3RxNHM2c1c0aER4Y09WejZBbzFESVVS?=
 =?utf-8?B?SnVXKzZEOXJRUGxzVTJRVmluUWtHSVZ0WFJ5NW1NZzNFcTlCSDQ4VmZCUmYr?=
 =?utf-8?B?cUZ4cEJUd04rNWJ5UXBZcWgyYy94OFFaZHVZTEpGdkZNdnRPaytnOHVZR3BZ?=
 =?utf-8?B?OEJ3MWE2OVdsdnVUMTl5N2U3U2ZEa3pGNWVacGk0TkYwZmlzWWZhdTNwTG1t?=
 =?utf-8?B?SllKTnp0eTI2YnRmaU01RkgvMU5Kd0J2NzNiK2tiSmZDcnorSURwQWtQS2dY?=
 =?utf-8?B?NkVPaWlsZi96VEZUZ3B1VE9jU1lNNnlrdE96a3FiWi90dHMvenZxcVhoSjdU?=
 =?utf-8?B?eTV2RDYvaGJyNFJvN0lKTjVXVUMwY0JRcFU0d2d1T3dqTkxCcFNJMnlBTVox?=
 =?utf-8?B?Wlo3VUY1YmswUzU5NkFtMm5rclRpbHZSKy9qVks3MGRSZ1l4SE1jeFo3QjBP?=
 =?utf-8?Q?TjljUkJBFCYeRdaWrl?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ae5642af-7e4f-4198-fa30-08df5ceef8b1
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 10:09:16.4637 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NiZ0nEdYZ1ZMq1u8zVjWk0+zDH5jyRoeLtVWtDmaCatDlvJpKjYaCRSxv25BBQqy
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB7500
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/26 07:25, Bin Luo via B4 Relay wrote:
> From: Bin Luo <luob87709@gmail.com>
> 
> dma_buf_begin_cpu_access() and dma_buf_end_cpu_access() invoke the
> exporter's .begin_cpu_access() and .end_cpu_access() callbacks without
> holding any lock.  In udmabuf, begin_cpu_udmabuf() lazily allocates and
> DMA-maps ubuf->sg without synchronization, causing three issues:
> 
> 1. Concurrent DMA_BUF_IOCTL_SYNC (DMA_BUF_SYNC_START) calls on a fresh
>    udmabuf race on `if (!ubuf->sg)` and concurrently call get_sg_table().
>    The overlapping writes to ubuf->sg leak both the displaced sg_table
>    allocations and their active DMA mappings, and trigger overlapping
>    cacheline warnings under CONFIG_DMA_API_DEBUG=y:
> 
>    DMA-API: exceeded 7 overlapping mappings of cacheline 0x000000000028a0c0
>    WARNING: kernel/dma/debug.c:465 at add_dma_entry+0x312/0x3d0
>     debug_dma_map_sg+0x51b/0xcb0
>     dma_map_sgtable+0x6a/0xe0
>     get_sg_table.isra.0+0xcc/0x150
>     begin_cpu_udmabuf+0x161/0x230
> 
> 2. Assigning `ubuf->sg = get_sg_table(...)` before checking IS_ERR()
>    transiently exposes an ERR_PTR() in ubuf->sg to concurrent
>    begin_cpu_udmabuf() and end_cpu_udmabuf() callers.
> 
> 3. Mapping the cached buffer-wide ubuf->sg with the first caller's
>    unidirectional direction (e.g., DMA_FROM_DEVICE) triggers a DMA-API
>    direction-mismatch warning as soon as a subsequent sync uses a
>    different direction (e.g., DMA_TO_DEVICE or DMA_BIDIRECTIONAL):
> 
>    DMA-API: misc udmabuf: device driver syncs DMA memory with different
>    direction [mapped with DMA_FROM_DEVICE] [synced with DMA_BIDIRECTIONAL]
>    WARNING: kernel/dma/debug.c:1183 at check_sync+0xd7b/0x1bd0
>     end_cpu_udmabuf+0x13e/0x1a0
> 
> Serialize begin_cpu_udmabuf() and end_cpu_udmabuf() with the existing
> dma_resv lock (buf->resv), storing ubuf->sg only after get_sg_table()
> succeeds.  Map and unmap the cached ubuf->sg with DMA_BIDIRECTIONAL
> (keeping DMA_ATTR_SKIP_CPU_SYNC in get_sg_table() so each sync still
> performs only the caller-requested direction).
> 
> Fixes: 284562e1f348 ("udmabuf: implement begin_cpu_access/end_cpu_access hooks")
> Fixes: fb7b1a0ab25a ("udmabuf: fix DMA direction mismatch in release_udmabuf()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bin Luo <luob87709@gmail.com>

Somebody else should judge if the removal of sg_dir is problematic, but apart from that:

Reviewed-by: Christian König <christian.koenig@amd.com>

> ---
> Changes in v3:
> - Drop the custom ubuf->lock mutex and smp_load_acquire()/smp_store_release()
>   fast path; use the existing dma_resv lock (buf->resv) directly in
>   begin_cpu_udmabuf() and end_cpu_udmabuf() (suggested by Christian K��nig).
> - Re-tested with W=1, checkpatch --strict, and 500-iteration concurrent KVM
>   regression with CONFIG_PROVE_LOCKING=y and CONFIG_DMA_API_DEBUG=y
>   (delta=0, zero lockdep/KASAN/DMA-API warnings).
> 
> Changes in v2:
> - Use lock-free smp_load_acquire()/smp_store_release() on the steady-state
>   fast path (dropped in v3).
>  drivers/dma-buf/udmabuf.c | 36 +++++++++++++++++++++---------------
>  1 file changed, 21 insertions(+), 15 deletions(-)
> 
> diff --git a/drivers/dma-buf/udmabuf.c b/drivers/dma-buf/udmabuf.c
> index df6dd00..71b202e 100644
> --- a/drivers/dma-buf/udmabuf.c
> +++ b/drivers/dma-buf/udmabuf.c
> @@ -40,7 +40,6 @@ struct udmabuf {
>  	struct folio **pinned_folios;
>  
>  	struct sg_table *sg;
> -	enum dma_data_direction sg_dir;
>  	struct miscdevice *device;
>  };
>  
> @@ -213,7 +212,7 @@ static void release_udmabuf(struct dma_buf *buf)
>  	struct device *dev = ubuf->device->this_device;
>  
>  	if (ubuf->sg)
> -		put_sg_table(dev, ubuf->sg, ubuf->sg_dir);
> +		put_sg_table(dev, ubuf->sg, DMA_BIDIRECTIONAL);
>  
>  	deinit_udmabuf(ubuf);
>  	kfree(ubuf);
> @@ -224,22 +223,24 @@ static int begin_cpu_udmabuf(struct dma_buf *buf,
>  {
>  	struct udmabuf *ubuf = buf->priv;
>  	struct device *dev = ubuf->device->this_device;
> +	int ret = 0;
> +
> +	dma_resv_lock(buf->resv, NULL);
>  
>  	if (!ubuf->sg) {
> -		ubuf->sg = get_sg_table(dev, buf, direction);
> -		if (IS_ERR(ubuf->sg)) {
> -			int ret;
> -
> -			ret = PTR_ERR(ubuf->sg);
> -			ubuf->sg = NULL;
> -			return ret;
> -		} else {
> -			ubuf->sg_dir = direction;
> +		struct sg_table *sg = get_sg_table(dev, buf, DMA_BIDIRECTIONAL);
> +
> +		if (IS_ERR(sg)) {
> +			ret = PTR_ERR(sg);
> +			goto out;
>  		}
> +		ubuf->sg = sg;
>  	}
>  
>  	dma_sync_sgtable_for_cpu(dev, ubuf->sg, direction);
> -	return 0;
> +out:
> +	dma_resv_unlock(buf->resv);
> +	return ret;
>  }
>  
>  static int end_cpu_udmabuf(struct dma_buf *buf,
> @@ -247,12 +248,17 @@ static int end_cpu_udmabuf(struct dma_buf *buf,
>  {
>  	struct udmabuf *ubuf = buf->priv;
>  	struct device *dev = ubuf->device->this_device;
> +	int ret = 0;
> +
> +	dma_resv_lock(buf->resv, NULL);
>  
>  	if (!ubuf->sg)
> -		return -EINVAL;
> +		ret = -EINVAL;
> +	else
> +		dma_sync_sgtable_for_device(dev, ubuf->sg, direction);
>  
> -	dma_sync_sgtable_for_device(dev, ubuf->sg, direction);
> -	return 0;
> +	dma_resv_unlock(buf->resv);
> +	return ret;
>  }
>  
>  static const struct dma_buf_ops udmabuf_ops = {

