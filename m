Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BAA4606A33E
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 09:49:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=JHo+TunJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6D4CB112ECA;
	Thu, 17 Dec 2026 09:49:49 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010021.outbound.protection.outlook.com [52.101.61.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E1C5F112EAB
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 09:49:40 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=C+T8vUuOCakjV2IK6ysRR+yiWyQ5Pi8GlJM16VeDOXFRxi14oe+ZCj9Fmp10XQxo8/et8rle6Vo3EKwkaXWie+u+SpZcTogS9sn3qAcm1gfaZx8gMATESC1kwXtuzluwHpgNHn4rQKuaNgiLEiaHX23oW3xZFVHSM7Wha7+QySP5zQSeF+FHU5bzLY0HSo5ZELXdUPLb8JnoN7Gn3AKjJonYNqGFmucuKw7MDLVbBo/lQoerxu3DD/xDBOpNVZQA27Z1WuA3ELuG5VBs/0f50jK1sBXK40oNcU0X4mOHUOkOhVThKh703vYfPMPi1hTUZI9aAaucGNOEAjFWOL7MXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RSRjF0kNIMyVhE3OZIdYZhnXWtzB6nq+UFTyv/FHeO8=;
 b=HKqRtrnwYd/KTZ9ULjBZXEPRo9erqZj5bOMPSAVqXjDF7/78gQW6+Jd7vaoS+sZ1GuaXjMK8Vde+3875BaGEnWeTSQmzRdGOKgUEMBG4lyFog988Yi3Q5F2ucD8SUMIAflQu6BD0dT8ADbS0CsaHTGZVrd2PaYQ9WCbV6LY2mwTHUz6TfAFLmCpuzt29jxLLN3jBQ5BVGZIDzH62wOnNTukfYSE6ef3x5wV1CkthcpZHrPBnDRL3kiSREpsNOf6hCbD+naJkTAWsi1g7DDN+nNAzfPfQI9JZWuPLKLLqpghDfBh3LrFiOil+KMESVIqjbTaXeo/g3NSTo/YJpF4Pwg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RSRjF0kNIMyVhE3OZIdYZhnXWtzB6nq+UFTyv/FHeO8=;
 b=JHo+TunJDlYghfDEVdJ3xOYTTHUsCK2OttAHFMFyEL/pgNvGcbVbWJhEFUMM+qpLo8yINRL9sWxJBmPRHOSmPFU6OdbZx7dFZfr/el6qe41JR09euUfPT++L2fb6wUcPLMpTVVJf2vQw5BSQeilzD6umiLHLTVpiDKJaPv/Nw0I=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by PH7PR12MB5735.namprd12.prod.outlook.com (2603:10b6:510:1e2::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 09:49:36 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0688.015; Thu, 17 Dec 2026
 09:49:36 +0000
Message-ID: <3b2d50c7-d1c9-4364-931d-bfc8fee082ca@amd.com>
Date: Thu, 17 Dec 2026 10:49:31 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] dma-buf/udmabuf: serialize sg_table init and map
 bidirectionally
To: luob87709@gmail.com, Gerd Hoffmann <kraxel@redhat.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>
Cc: Sumit Semwal <sumit.semwal@linaro.org>,
 Philipp Stanner <phasta@kernel.org>, dri-devel@lists.freedesktop.org,
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261217033751.512-1-luob87709@gmail.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261217033751.512-1-luob87709@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: LV3P220CA0040.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:408:2c7::7) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|PH7PR12MB5735:EE_
X-MS-Office365-Filtering-Correlation-Id: 5d6b19d8-6a94-4d01-c30c-08df5c230f98
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|7416014|23010399003|366016|376014|5023799004|56012099006|6133799003|11063799006|22082099003|18002099003|261022075727099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|261102130727099003|261021121427099003|261009223027099003|261102123227099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: f5k1/mAbxHi+nr+u3DmSCgrOM4t5a3wvBRqb4TsEwLXOsoqT48UwpeLeAUk6VukdvA3fbeYz019Z9Z7mwG9R1XZuapjfczAdZJwqlM571kQ6xk2FvPyRwOL3QGN1xNShiIXWRisL+a7Gg6iPWqpwdGqGRWAQ8Lgbrd5nNxACjb1XqQsjfSTzkYURTp9hbwfbBLmv3gqThbDlXk9+5h/hwY30sEK7d8ewhKFBLhyaNH8ZApzUISHDplcmSUBv1Tk1uWQuvEyHze2XlTWTbk7Nc+nwewUF/zAl1gwQx/NVQq/QURzcfvepUCz1F1+13sETcqABbihGrv//S2t6KoIfge7OeCYrVYqwr+h4JA96r1bYI82tdI0cW2+98M186r+oonALClsoJszhb1DQEr2kAy4yNmnVCbBgUuuQq2c0OxJ+zPNDVBBjZ2oJgXL8X5b+btLl+ex5ymp8vaLBVfVDsrP/2R4joDsX/6R9qlM8xVzH5f27/MWYKd91gvsE+F6I4hPk649jvO81C1dwDMNYCVdf8uXP7KUpTVqT8Ob8tI0j+yhuujwufBt30OY0bZEkcm3bytk6ZkWK+MsOWfdZdRMESvGpfAkVVadpAvqnuhEU6H6VhQkAa1d6zx6pHqB+oxERNTPAYLamz9rOBLlaV+XiEWPTjuLC62gtPTWiKss=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(7416014)(23010399003)(366016)(376014)(5023799004)(56012099006)(6133799003)(11063799006)(22082099003)(18002099003)(261022075727099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261102130727099003)(261021121427099003)(261009223027099003)(261102123227099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?d1gyL1RTYlJja2h6YzJ3WEF1SVV3dVY5RkxLeVhNZkRrd1REZCs2dGtHNEFS?=
 =?utf-8?B?VVNhTG9FYVdlK3JHNmhqWTFhaDMvak45Vy9ZTGZXdFBCUnU5eStnWVpaM3Jy?=
 =?utf-8?B?TUtVc2ZWaHlRMFBjTFZDbld6MllLeHVkQmRZaHFWa29KVHdYZVRYTlQ3eTg1?=
 =?utf-8?B?QlVhQk1wRERiMnhOZVBKOGQ2bUd3Y29JUG1EcHdWSUdoOUxrVEt6cXZlZ1dp?=
 =?utf-8?B?TDRPb29qVUVqdmt4K0d0NEU1VExaMDFBaWtnNmJtYkFwZnU2eThlekdnVUNs?=
 =?utf-8?B?MENuWWM3b2xMc0dmWldFYkJ2dzcvaFF2UlpjRmlkRlNjRk9iK1U2Q3BoaWNw?=
 =?utf-8?B?dTRVOGlBVGVtMS9BdGsyNTVBMXZTelBhOThSaStqU3ZyQis1WW1jaUNjRFlY?=
 =?utf-8?B?Q1NWK243Z0Jub0o1bExrTjQ3bXR1L3ZzWSt0OGFjZFBvblA2dFV5bHpvVXRm?=
 =?utf-8?B?WXU3dzlTR2pWZkhHdUZiS0J4SjRLZEQvN2pydmdQQlhGb3dzOHc3cEF0YWJJ?=
 =?utf-8?B?YTg2UERPL3VLaHhiNmlQL1NhNHpWYkZKVTYwallObWVFQzlmWWE5K05DbW1S?=
 =?utf-8?B?LzgrS3BYU1p3Y0F3SWdTZElqSHRqL0RoRElFQlBEbmxiSTZHNkgwTFFWMmNC?=
 =?utf-8?B?dXhFU3VkU0NrTEkzcm0zUHAzakwwdU1aM1FFWHJPVExmSXkyNFE1eERTVE95?=
 =?utf-8?B?QXgwVjMwYUZxMmdJR1RBWWdLZFlDa2FHZGV3Z0hDZXQ1Z1AzdjI5SUVoTUNB?=
 =?utf-8?B?ZzJGNncxQ3ZQYk9GRVE1bnFOS3lRblJpNlg5THh1bGNCdWkrcWJBWDd3Qld0?=
 =?utf-8?B?LzdIWU1ic2hEMnROVkduVTN0eFgyeW4yMnZBZmRCRHkrREFVQ1orTlJQTUUx?=
 =?utf-8?B?SDZxTTJnNHZ3eElEYXo5MDZDK1ZmM3hEcWV4ZU1kV0dFL2pnK1hMNld6dTU0?=
 =?utf-8?B?ZU9WdUNTZXZXUS9LRFVXUTQ0VWxWbHh4cy9ERU5TT1BLK1pqWk40NExDQUls?=
 =?utf-8?B?K0MrY2dsTEwvU1dPRXhHWFBkK0hCS3hwRWY5ZHhGdGc0UDgrMHR1M1ErNmsv?=
 =?utf-8?B?emJJU0pMNkJhWTdwV1dJVEh2RmpZb2ZObG1FcFhMRGFpS28xaHk2eDB0STd5?=
 =?utf-8?B?ejF2YTV0Wko2K0Z6dnZRK3R0MHg3cGxiK1BZd2tDVEJ4U3lmV2RIcEh4MWdo?=
 =?utf-8?B?VExWbjJ5NkNmWVcyMTBzWXppTld5bm16cWxvb0J6NVhhV0hZejRjb1djc0F2?=
 =?utf-8?B?LytvT0RFc1ppa3cwZERPVlFvdFg2bU1KVm5vZ0gva1dGOVp3TTVvdHpwZ3RT?=
 =?utf-8?B?UFI1TXdUSmRCZHo1U0F5VVlSWkJQTXNVT3NyNHlzczExWlV4NDFjMUpxT2k5?=
 =?utf-8?B?RWJtUlBLL2ZQd0hhVGtYelIyTGk1a0ZPQXFtWHdtbFR4RjcweDVFQm9UYnhl?=
 =?utf-8?B?cktHZTRrd3RtVk1wbFZsQlFLb2xydlAvblpyaFAvV0hRWGFsaHZ4Q0N4Skpn?=
 =?utf-8?B?NDBoWXAzYUV0OThkSGdUQ3pTUUlrSGorQ1dWanN5a01namc3dHlHWEdIS1B3?=
 =?utf-8?B?QXgyQ2gyMkx5MGdkK29iTFRJVlhNWWZ2U1pBQ1E4K05MWXRGSlBUNEtFSDBC?=
 =?utf-8?B?azJKL0l4YUxqV3REUmVNd25vc2VZQ1BYc1V3cWpoY0htc2RjVmhFSkZhV2k0?=
 =?utf-8?B?RVQ3b1BHN0hkU09qeFRMODNyVnd1cXo2cktaTnQ2MjQzaVRWTWhQaHB5bEY4?=
 =?utf-8?B?S251eUtIcThYdFI2azZvUVh6dzhoOUl2a3h5dGlMTy9iZzVIRGFNc1ltNW0v?=
 =?utf-8?B?OUphMTllNWtpLzdUYXBkUmFtWFBaajNJd3RDRnBsSE1GK0tid3lZUmVwQkVP?=
 =?utf-8?B?ZlE0VWdkemJ4RTd6VExCTDZIa1VhTGE3eEFISTNCalRHRHYwQVJDQ0dCUnZ3?=
 =?utf-8?B?SUdLbzV3bEgzQ3BtM3dLUGhPMWZSa05HaWtUOHpHT1JPMU1PTnUwRFRXa3Z6?=
 =?utf-8?B?QUkrZjJYb3A2TEk4bjdRN2c5Q2tOS3g0bmJ0Ym1LQUE4T2IweVovTzJBM215?=
 =?utf-8?B?VXQzKzBUaXNuU1Y4OFBmNHRBSDdOUTdEWkN6TUNzZzg1NTI1c1FjR3JhMFps?=
 =?utf-8?B?ZkcvZS93bk9OTHBPd1RVcW1NVVBBZWM4MmFsUUtGeiswTlAyaEtXOG5RUnRa?=
 =?utf-8?B?MDZMcFBuVXdBdk5KZ3NsRm5NbWpBa3lvaTUrQ1BZVDVVayt3ci82OGhwb3Fy?=
 =?utf-8?B?ay9BRGVPRDc3M0lZNENKTkZpMGcrQkJrV0lGa3BDZDczZUlYMGI4eG9VbDAz?=
 =?utf-8?Q?Td4lqHd1BsXYA/lgnM?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5d6b19d8-6a94-4d01-c30c-08df5c230f98
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 09:49:36.7421 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +YGe1apPSkp2TopvdyAQZMS2jNWq7EoIV/E0fE+vIvxrx5baUeiGPGIA1HY++v2A
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB5735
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 04:37, Bin Luo via B4 Relay wrote:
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
> Because ubuf->sg is write-once (allocated once in begin_cpu_udmabuf() and
> freed only in release_udmabuf()), use smp_load_acquire() on the fast path
> in both begin_cpu_udmabuf() and end_cpu_udmabuf(), and take a per-buffer
> mutex only on the one-time NULL initialization path in begin_cpu_udmabuf(),
> publishing the mapped table via smp_store_release() only after
> get_sg_table() succeeds.  Map and unmap the cached ubuf->sg with
> DMA_BIDIRECTIONAL (keeping DMA_ATTR_SKIP_CPU_SYNC in get_sg_table() so
> each sync still performs only the caller-requested direction).
> 
> Fixes: 284562e1f348 ("udmabuf: implement begin_cpu_access/end_cpu_access hooks")
> Fixes: fb7b1a0ab25a ("udmabuf: fix DMA direction mismatch in release_udmabuf()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bin Luo <luob87709@gmail.com>
> ---
> Changes in v2:
> - Use lock-free smp_load_acquire()/smp_store_release() on the steady-state
>   fast path of begin_cpu_udmabuf() and end_cpu_udmabuf() so ubuf->lock is
>   only acquired during one-time ubuf->sg initialization (suggested by Sashiko).
> - Re-tested with W=1, checkpatch --strict, and 500-iteration concurrent KVM
>   regression with CONFIG_DMA_API_DEBUG=y (delta=0, BAD_COUNT=0).
> 
>  drivers/dma-buf/udmabuf.c | 41 +++++++++++++++++++++++++--------------
>  1 file changed, 26 insertions(+), 15 deletions(-)
> 
> diff --git a/drivers/dma-buf/udmabuf.c b/drivers/dma-buf/udmabuf.c
> index df6dd00..544a7f9 100644
> --- a/drivers/dma-buf/udmabuf.c
> +++ b/drivers/dma-buf/udmabuf.c
> @@ -9,6 +9,7 @@
>  #include <linux/memfd.h>
>  #include <linux/miscdevice.h>
>  #include <linux/module.h>
> +#include <linux/mutex.h>
>  #include <linux/shmem_fs.h>
>  #include <linux/hugetlb.h>
>  #include <linux/slab.h>
> @@ -39,8 +40,8 @@ struct udmabuf {
>  	pgoff_t nr_pinned;
>  	struct folio **pinned_folios;
>  
> +	struct mutex lock; /* protects one-time sg initialization */

Please don't add a new lock for this, use the dma_resv lock instead.

And in general comments either above the member or for the whole structure and preferable as kerneldoc.

>  	struct sg_table *sg;
> -	enum dma_data_direction sg_dir;
>  	struct miscdevice *device;
>  };
>  
> @@ -213,7 +214,7 @@ static void release_udmabuf(struct dma_buf *buf)
>  	struct device *dev = ubuf->device->this_device;
>  
>  	if (ubuf->sg)
> -		put_sg_table(dev, ubuf->sg, ubuf->sg_dir);
> +		put_sg_table(dev, ubuf->sg, DMA_BIDIRECTIONAL);
>  
>  	deinit_udmabuf(ubuf);
>  	kfree(ubuf);
> @@ -224,21 +225,26 @@ static int begin_cpu_udmabuf(struct dma_buf *buf,
>  {
>  	struct udmabuf *ubuf = buf->priv;
>  	struct device *dev = ubuf->device->this_device;
> +	struct sg_table *sg;
>  
> -	if (!ubuf->sg) {
> -		ubuf->sg = get_sg_table(dev, buf, direction);
> -		if (IS_ERR(ubuf->sg)) {
> -			int ret;
> -
> -			ret = PTR_ERR(ubuf->sg);
> -			ubuf->sg = NULL;
> -			return ret;
> -		} else {
> -			ubuf->sg_dir = direction;
> +	/* Pairs with smp_store_release() below */
> +	sg = smp_load_acquire(&ubuf->sg);

Please stop such hacks and just properly grab the lock.

This is not something which needs to run in paralel.

Regards,
Christian.

> +	if (!sg) {
> +		mutex_lock(&ubuf->lock);
> +		sg = ubuf->sg;
> +		if (!sg) {
> +			sg = get_sg_table(dev, buf, DMA_BIDIRECTIONAL);
> +			if (IS_ERR(sg)) {
> +				mutex_unlock(&ubuf->lock);
> +				return PTR_ERR(sg);
> +			}
> +			/* Publish mapped sg_table before lockless readers see it */
> +			smp_store_release(&ubuf->sg, sg);
>  		}
> +		mutex_unlock(&ubuf->lock);
>  	}
>  
> -	dma_sync_sgtable_for_cpu(dev, ubuf->sg, direction);
> +	dma_sync_sgtable_for_cpu(dev, sg, direction);
>  	return 0;
>  }
>  
> @@ -247,11 +253,14 @@ static int end_cpu_udmabuf(struct dma_buf *buf,
>  {
>  	struct udmabuf *ubuf = buf->priv;
>  	struct device *dev = ubuf->device->this_device;
> +	struct sg_table *sg;
>  
> -	if (!ubuf->sg)
> +	/* Pairs with smp_store_release() in begin_cpu_udmabuf() */
> +	sg = smp_load_acquire(&ubuf->sg);
> +	if (!sg)
>  		return -EINVAL;
>  
> -	dma_sync_sgtable_for_device(dev, ubuf->sg, direction);
> +	dma_sync_sgtable_for_device(dev, sg, direction);
>  	return 0;
>  }
>  
> @@ -363,6 +372,8 @@ static long udmabuf_create(struct miscdevice *device,
>  	if (!ubuf)
>  		return -ENOMEM;
>  
> +	mutex_init(&ubuf->lock);
> +
>  	pglimit = ((u64)size_limit_mb * 1024 * 1024) >> PAGE_SHIFT;
>  	for (i = 0; i < head->count; i++) {
>  		pgoff_t subpgcnt;

