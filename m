Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E77AC606A6A5
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 04:03:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=SsvHqIhP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2D0F210E0A1;
	Sat, 19 Dec 2026 04:03:44 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013064.outbound.protection.outlook.com
 [40.93.196.64])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3D86910E0A1
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 04:03:38 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tOuI6mDj6fwPayWNvNlcXpqHi1nri5WffPnbmYU3G+pj4mDzZVpJFk60U7j6A3npVaAGnjitcYG28zXkfD/tl4e8X0ubZ4+nh5Cfw/EhwbfuNG8qWkBSHcV0JLhdLEn9w0dCFdm1phKcuwlAEN0yZS1JfaJQYCrcLMx22svBIvzjRBelI5SMXTbJ7Muqn+kwc87qFxOURYoygzDif+5DhOr9sJYr4FnMZjuWATsfrqJdTVZEDOcJQUzB9gO5N1+N+uZGM1P5hdGR1UCYsKYSxI2hCxlPU2wkg9nUXocT9Lby8ySkxx4kgv71wsisAeBMwJ4yEDWiKpS75zanHmtAkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cnH2jGkkGy6b09Vmnis2rnsAFq3WgT6heSG0/H5eFvc=;
 b=TgUfXTQHin/Ps+dQ8RiZdCo/QGvYibvA+0n7xpOjHB51hPM0rBneaqrwyppUrBQzZtwUTAg9jm5FkxY1f4PqjwAzkvDehqK6w5dw3GpJvOdGg+7fRXx409n5LeTko9s9IuajGvYp0mXkBs8VHrCqOt82/wEuydO6T5Em7QVqzyXrPrTBmCqEFf2TXeFEeMhCydLWmQ/Yl9G9AcgCA5tYg82PxCAscujW9L//+CaMliUm6j0a74hUw9EwBIVKobbQyiGuTQ1NNNyIQ/3SP9eV5nxdCfCzToiTNHhMMApPWrW+q502gOtdkJ1BJkLriZ+WZeqTnAhTzIBPeuGduzHLBA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cnH2jGkkGy6b09Vmnis2rnsAFq3WgT6heSG0/H5eFvc=;
 b=SsvHqIhP//eSGB4nGrgBegz5gpViPzaF54FWrnUhMlHdKvIyjw9hptsfcp8ekdcCUD4ta6KQq7MVLPvNy9k3/Idi75qu9VyZZbu7x6L3HTLKcM6XDxt9pBuj4khyQhYgj0F8NjmU0Z5mcIsDmMj+llP6URWUDB4E3f/K/zPumbC5sZrtDu8fJ5RQA+fzBO3JvOGMCqvgAuKSeNVwVbjwdfC2uwZPd9WEAEvO/9d9FFx6RFmf7QL/sitjdu6gCARqoyl6xkdEh7DsDS7suDeQdokkgNsU0aqkEthxwI7/bv6lgR2pIOC1StRtMwWCkH6PVaNbnHkBgWGnMLU6Qkb4Gg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA1PR12MB5614.namprd12.prod.outlook.com (2603:10b6:806:228::7)
 by CH1PR12MB9574.namprd12.prod.outlook.com (2603:10b6:610:2ae::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Sat, 19 Dec
 2026 04:03:30 +0000
Received: from SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6]) by SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6%6]) with mapi id 15.21.0709.014; Sat, 19 Dec 2026
 04:03:30 +0000
Message-ID: <f62732ab-341c-4c7a-8f80-df38444b288c@nvidia.com>
Date: Fri, 18 Dec 2026 20:03:28 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/8] gpu: nova-core: fsp: compute the FRTS offset like
 OpenRM 615
To: Alexandre Courbot <acourbot@nvidia.com>,
 Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Benno Lossin <lossin@kernel.org>, Gary Guo <gary@garyguo.net>
Cc: Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>,
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>,
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org
References: <20261218-r000-followups-v2-0-208594460e07@nvidia.com>
 <20261218-r000-followups-v2-3-208594460e07@nvidia.com>
Content-Language: en-US
From: John Hubbard <jhubbard@nvidia.com>
In-Reply-To: <20261218-r000-followups-v2-3-208594460e07@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BY1P220CA0026.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:5c3::17) To SA1PR12MB5614.namprd12.prod.outlook.com
 (2603:10b6:806:228::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA1PR12MB5614:EE_|CH1PR12MB9574:EE_
X-MS-Office365-Filtering-Correlation-Id: 2614799c-cd84-4351-bf3b-08df5d850a98
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|7416014|1800799024|56012099006|4143699003|11063799006|6133799003|261009223027099003|3023799007|18002099003|22082099003|261026140227099003|261102123227099003|261022113327099003|261026121527099003|261022105027099003|261028144727099003|261022115727099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: 5I1H3r6WPKBMcQJJ8BzPWVkaCG7aR9XGkV8Uiu78ov01MNLag7RobkPOH2sMHKSJ0FGMkS6PW2nwRoQjmr7PyLBzI4HCKh0HTJwZ6qQu2ZlUL9MIGU5OkLw4YeJzurBY8UW4YZ6zUB7Am8nL+acTaLt9ZfSshjcIP0HHNlEj1zqSHZ7pIhU9VLp/4x0R0mVkDYhJvE3G1sJlBAnUl+89IOhxIMtrlBy3busa4ZyZv1Erl5egOmalbtF+SPhw6blGzVDjgphVqpAA1sVE8Ud7axHSRoC4765dHFSXxwTUBEDFrucoUhIXF5seiMGmP+9HmqC/GN9wrKDBQeX4+McUponlpxrdrf8kaWzoeJdUF7d2Ec5bgIKKbeVET9LaZ9YesOJrwliknAYvBiMpSqwjtpl5T6sZwik8E7oK1nEMf+NHyoNq+4WvPVa0ceoEipQbi+LJ+/SM6U+kZg1JBAsNWSHXJ0jl40gPlHfvvUNFom2zIPrIO7WWt4HGqiDpzurU4PKfR896zV1rrcSrm0ixxICjML9T1b+Ei0RKcK0wGC0r5eX8E0R5Zbs7q5aVYB+WxFaaK2IEhEtkhBfbmE2kF7X/0NZDx1VL5jBh5J7hCrR/wk8UNbQQTR2Uso/JL0+8ryLlAdd5Lr3YbHakwBIw5DmpgZrEFxGWrJd3lLvvgQ8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA1PR12MB5614.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(56012099006)(4143699003)(11063799006)(6133799003)(261009223027099003)(3023799007)(18002099003)(22082099003)(261026140227099003)(261102123227099003)(261022113327099003)(261026121527099003)(261022105027099003)(261028144727099003)(261022115727099003)(261021123027099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dHBObWRrOVZrNVVWS3VPL0RGL1kveHIzZC9kSVVZMXdtMm1Sd3VYRDdkbjF1?=
 =?utf-8?B?cVFnVTZWYW9zYTJSd01hL1B4R2dlRnR4Ykl1UFhYRVFFOG5hcVV3bmFudlZO?=
 =?utf-8?B?bDBLUUFQZWZnUHZDRndkL1ZwNmNRMktvWEw1eG1oc01yMm9OdmRkY0YwVTlK?=
 =?utf-8?B?ZFhPdXBhYmlSVUhNS0ZQcjhSc2U0UDlSK1NBUW91UG44bVA0S3IzSUhxZ093?=
 =?utf-8?B?VzBOV1pET2QyYmZTY2JhOC9TVmlxdUlLWHVsSnNUS1Z5SFlUVllFNjhOOUha?=
 =?utf-8?B?MHZVREltTGxDS3hKcGV4RnVsU3pHK1ZwWkU1L1JsNEpxK2hsbXZIeFg0UzZu?=
 =?utf-8?B?V00wSFZxeFZOVzRLSDhJM1pPMWdvSDFmakRUWks2RC9TdHNEdjBLUit6WmNK?=
 =?utf-8?B?c3I1UmxNWXBBcE5STTFhL29vRzZBYlNkQWphZ0NQTXlGQTBxRCs1SkVQaURW?=
 =?utf-8?B?Tkh0Z0VBWitkRk9Cclg3QUYwNDFEQ3k3d3c1Y0w4d2wrWnc2Sk4vdW9mNWxR?=
 =?utf-8?B?Z1VaUFh2KzdNM1Jqc1ZEdUxaREowMXJYeW56dzE5dExNN3JkQytEQmdqUWtF?=
 =?utf-8?B?S2pIS1A2bHRSYWQ2NS92Z296YVYzeEM3cjNENDdBZndkUTloM3RiMkF3U2Zz?=
 =?utf-8?B?Z3dYZnRyVDgzbUY3UEIvWVZaZ3Uvd3hHdVlmaFhBNzV6V1F2VytXT29xSyts?=
 =?utf-8?B?MzZaS1lDaUgremF6VWc0SUxCUnVKQnNYallWTHV6Z0NmWlpSRWtJM0c5TDl3?=
 =?utf-8?B?dkRpeGFTMVp0RzYzMVYxTnpjTlRSbkJzZGZFSWxYbnpubVhBY0RnVVZtdkF3?=
 =?utf-8?B?ZEQrZFd2WFRxZTFCbDB4ZjYzcHc3WmJOUzRubVpwMWZOeExINVdTSUNiUWk1?=
 =?utf-8?B?SWlOS1QyWFN3QnFVN2tlRVdaODc1WEoyNHJMa1lLWlJDcXVORHFVZmR6NTVW?=
 =?utf-8?B?M3U4eUc2clRJYXloeGxObWxod3VwczUyNk1rNE1TVklLVEduME9ZNXg0RWxE?=
 =?utf-8?B?dXBURkdYRHRSTTdqSXl3d3N4b0dHNUJtYmVxUGJ6ZWEvWmwzZ2RyOVBMY0k4?=
 =?utf-8?B?QlZINGVEazAyRzJqWWxNRG1NMk95b0ZrUkZXZ3RtbkdnSDJWYjlaMCs5Q3Rv?=
 =?utf-8?B?Yk5ydS82S0VpN0NBRk1OTWZpdm8ycnhoMng0NlZRS0RRaFJGdHlFbGNaSXNy?=
 =?utf-8?B?RkpueGZCSHBEQWg2Z3Z1SmlMQ3Q1Q3NRUkVyZnNmRDRhNjBSS2xqZHM1SjIz?=
 =?utf-8?B?TEwrdG9uODR2Vk5iditFNzdNVXRsa1g1ZjdFYUN5REc4ZUpkSHhGRzNORDVK?=
 =?utf-8?B?bjlGc2hQTTU5OThxRXdpVm5LeVpqdnlucFp0eGhqMFAzSjhHY2l4bjdQSjBJ?=
 =?utf-8?B?T1F1WWFodXp1aXJHNDI2Vno0VkNVV3Zid1Q5SkdQTnYvMUVBNTNIT2FuTTVL?=
 =?utf-8?B?SWQzZXNCUDZmem5OWjVMd2czL3dmdzM5U1BDUjk0Y0RXYjlhRkJ4dmFVUzhq?=
 =?utf-8?B?eEpwcEc0TG5kaHhEZk4xTjZ4QW14cTVEK1hHdjljbjUwUkpwQ25JQllyYTlo?=
 =?utf-8?B?d0hJUTU2T0VIWUxQY2RIOWlyUFdjbmQ5dStTMmZlcHQydW4vWEhncmtsMWli?=
 =?utf-8?B?L04vZXp2YnM4N3lnbkljcSs5L3B6MWJOaERkZG5zT1l0cnlZL0dWenZMbmlF?=
 =?utf-8?B?cW9OWGRCaUI0SmNYVHhjVjFFaHVIcWtKc1JiR0pycFZWaXBPNFZ2RkIwTGQ4?=
 =?utf-8?B?d1lyb1BpZnZzdUU2Zk5xTkNzbEpFMnd5MXJMMUxBdFFBbFJJc1dSZlN2UzJ5?=
 =?utf-8?B?Q3hVaHc3Ull0NzVSOVNxZnlNR0tvdDJxanJQQi9SUFh2YTJaVXp2SGcrODZW?=
 =?utf-8?B?NXFJOWlXRndLMU1sUGtRUDNOTVFMTGRyUHBmdjRRUnYvTnMwZUpoODBhWTB4?=
 =?utf-8?B?YTR4ZXhOU3NZZU0zK2hYZS9pRnlLYzUwU2tPeTcyUUhLUENUTGxsOFc4djZu?=
 =?utf-8?B?dk5SOHVlQlE4eHVVRkRUQTFjMzZlU0dsTWp5TExiQ0hRQzJRdm9uQXhDSmxB?=
 =?utf-8?B?RmtCZ2wxVk50S0RPdHZzYkZSdjlqRXN6djZYYzhMb0xiUVlndGQwdUJoelk0?=
 =?utf-8?B?MFJwRHVkN2VqNnZ5VUhTdU43RXNDeTF5K24xWFN3NWt6WjdUcVpQbWZMVitD?=
 =?utf-8?B?OVhSR3N3ak03aEVzeGd0N1FRNkVMV0xaOVNqQkYzWEJoOTU0Zk5MUWg2Y1J5?=
 =?utf-8?B?bFZ4a05IVGtncDFzVVlYY3VSOFJQTGFYeDJSN1NreVZXZkRoa1Y0eDUyTzA4?=
 =?utf-8?B?T2ZSMG9ZaU8wcTAyT0Jnam05TEVJTlQ1YWRoOEpGUzR2QkhYa0VFdz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2614799c-cd84-4351-bf3b-08df5d850a98
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB5614.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Dec 2026 04:03:30.1070 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tVuQNPhOPu56DnjKiFQwjrXQjoDoAfwmM1b/5u3feo7pJwEn5R48zDJb5VBVI0AfWPF5RE6XA0YdDTkSBv2f2Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH1PR12MB9574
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/26 4:37 AM, Alexandre Courbot wrote:
> The FRTS offset sent to FSP is still computed the r570 way: an estimate
> of the memory reserved at the end of the framebuffer plus the PMU
> region, aligned to 2 MiB.
> 
> OpenRM 615 (kfspPrepareBootCommands_GH100) starts from the 128 KiB VGA
> workspace instead, and aligns the result to the 128 KiB WPR granularity.
> Do the same in Nova.
> 
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> ---
>  drivers/gpu/nova-core/fb.rs            |  4 ++++
>  drivers/gpu/nova-core/fsp.rs           | 21 ++++++++-------------
>  drivers/gpu/nova-core/fsp/hal.rs       |  4 ----
>  drivers/gpu/nova-core/fsp/hal/gb100.rs |  6 ------
>  drivers/gpu/nova-core/fsp/hal/gb202.rs |  9 +--------
>  drivers/gpu/nova-core/fsp/hal/gh100.rs |  9 +--------
>  drivers/gpu/nova-core/gsp/fw.rs        |  6 +-----
>  7 files changed, 15 insertions(+), 44 deletions(-)

Reviewed-by: John Hubbard <jhubbard@nvidia.com>

thanks,
-- 
John Hubbard

> 
> diff --git a/drivers/gpu/nova-core/fb.rs b/drivers/gpu/nova-core/fb.rs
> index e815c521c14c..e2243b87a1d6 100644
> --- a/drivers/gpu/nova-core/fb.rs
> +++ b/drivers/gpu/nova-core/fb.rs
> @@ -333,6 +333,10 @@ pub(crate) struct FbSizes {
>  }
>  
>  impl FbSizes {
> +    // TODO[TLV]: move this into the firmware TLV metadata.
> +    /// Size of the VGA workspace at the end of the framebuffer, in bytes.
> +    pub(crate) const VGA_WORKSPACE_SIZE: u64 = u64::SZ_128K;
> +
>      /// Computes the framebuffer region sizes for GSP-FMC boot.
>      pub(crate) fn new(
>          chipset: Chipset,
> diff --git a/drivers/gpu/nova-core/fsp.rs b/drivers/gpu/nova-core/fsp.rs
> index c85975b0d67e..74d66fc00f72 100644
> --- a/drivers/gpu/nova-core/fsp.rs
> +++ b/drivers/gpu/nova-core/fsp.rs
> @@ -253,18 +253,13 @@ struct FspCotMessage {
>  impl FspCotMessage {
>      /// Computes the FRTS vidmem offset for the Chain-of-Trust message. It is measured backwards
>      /// from the end of the framebuffer.
> -    fn frts_vidmem_offset(hal: &dyn hal::FspHal, fb_info: &FbSizes) -> Result<u64> {
> -        let mut offset = hal.fb_end_reserved_size();
> -
> -        if fb_info.pmu_reserved_size != 0 {
> -            offset = (offset + u64::from(fb_info.pmu_reserved_size))
> -                // Must be aligned to WPR granularity (128 KiB); 2 MiB satisfies that.
> -                // TODO[TLV]: move this alignment into the firmware TLV metadata.
> -                .align_up(Alignment::SZ_2M)
> -                .ok_or(EINVAL)?;
> -        }
> -
> -        Ok(offset)
> +    fn frts_vidmem_offset(fb_info: &FbSizes) -> Result<u64> {
> +        // As per OpenRM's `kfspPrepareBootCommands_GH100`.
> +        (FbSizes::VGA_WORKSPACE_SIZE + u64::from(fb_info.pmu_reserved_size))
> +            // FRTS must start on a WPR boundary.
> +            // TODO[TLV]: move this alignment into the firmware TLV metadata.
> +            .align_up(Alignment::SZ_128K)
> +            .ok_or(EINVAL)
>      }
>  
>      /// Returns an in-place initializer for [`FspCotMessage`].
> @@ -276,7 +271,7 @@ fn new<'a>(
>          let hal = hal::fsp_hal(args.chipset).ok_or(ENOTSUPP)?;
>  
>          let frts_vidmem_offset = if !args.resume {
> -            Self::frts_vidmem_offset(hal, fb_info)?
> +            Self::frts_vidmem_offset(fb_info)?
>          } else {
>              0
>          };
> diff --git a/drivers/gpu/nova-core/fsp/hal.rs b/drivers/gpu/nova-core/fsp/hal.rs
> index babd2996ada9..600121770b07 100644
> --- a/drivers/gpu/nova-core/fsp/hal.rs
> +++ b/drivers/gpu/nova-core/fsp/hal.rs
> @@ -20,10 +20,6 @@ pub(super) trait FspHal: Sync {
>      /// Returns the FSP Chain of Trust protocol version this chipset advertises.
>      fn cot_version(&self) -> u16;
>  
> -    // TODO[TLV]: move this into the firmware TLV metadata.
> -    /// Returns the size reserved at the end of the framebuffer, in bytes.
> -    fn fb_end_reserved_size(&self) -> u64;
> -
>      /// Return if the bug 3957833 is affected
>      fn is_bug_3957833_affected(&self, _bar: Bar0<'_>) -> bool {
>          false
> diff --git a/drivers/gpu/nova-core/fsp/hal/gb100.rs b/drivers/gpu/nova-core/fsp/hal/gb100.rs
> index 7cf53aa3d1ff..42f5ecfc6400 100644
> --- a/drivers/gpu/nova-core/fsp/hal/gb100.rs
> +++ b/drivers/gpu/nova-core/fsp/hal/gb100.rs
> @@ -1,8 +1,6 @@
>  // SPDX-License-Identifier: GPL-2.0
>  // SPDX-FileCopyrightText: Copyright (c) 2026 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
>  
> -use kernel::sizes::SizeConstants;
> -
>  use crate::{
>      driver::Bar0,
>      fsp::hal::FspHal, //
> @@ -19,10 +17,6 @@ fn fsp_boot_status(&self, bar: Bar0<'_>) -> u32 {
>      fn cot_version(&self) -> u16 {
>          2
>      }
> -
> -    fn fb_end_reserved_size(&self) -> u64 {
> -        u64::SZ_2M + u64::SZ_128K
> -    }
>  }
>  
>  const GB100: Gb100 = Gb100;
> diff --git a/drivers/gpu/nova-core/fsp/hal/gb202.rs b/drivers/gpu/nova-core/fsp/hal/gb202.rs
> index e380bbc5d58d..1091b169a645 100644
> --- a/drivers/gpu/nova-core/fsp/hal/gb202.rs
> +++ b/drivers/gpu/nova-core/fsp/hal/gb202.rs
> @@ -1,10 +1,7 @@
>  // SPDX-License-Identifier: GPL-2.0
>  // SPDX-FileCopyrightText: Copyright (c) 2026 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
>  
> -use kernel::{
> -    io::Io,
> -    sizes::SizeConstants, //
> -};
> +use kernel::io::Io;
>  
>  use crate::{
>      driver::Bar0,
> @@ -24,10 +21,6 @@ fn fsp_boot_status(&self, bar: Bar0<'_>) -> u32 {
>      fn cot_version(&self) -> u16 {
>          2
>      }
> -
> -    fn fb_end_reserved_size(&self) -> u64 {
> -        u64::SZ_2M + u64::SZ_128K
> -    }
>  }
>  
>  const GB202: Gb202 = Gb202;
> diff --git a/drivers/gpu/nova-core/fsp/hal/gh100.rs b/drivers/gpu/nova-core/fsp/hal/gh100.rs
> index 7f6c8e404f30..f00ca29ca2d1 100644
> --- a/drivers/gpu/nova-core/fsp/hal/gh100.rs
> +++ b/drivers/gpu/nova-core/fsp/hal/gh100.rs
> @@ -1,10 +1,7 @@
>  // SPDX-License-Identifier: GPL-2.0
>  // SPDX-FileCopyrightText: Copyright (c) 2026 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
>  
> -use kernel::{
> -    io::Io,
> -    sizes::SizeConstants, //
> -};
> +use kernel::io::Io;
>  
>  use crate::{
>      driver::Bar0,
> @@ -31,10 +28,6 @@ fn cot_version(&self) -> u16 {
>          1
>      }
>  
> -    fn fb_end_reserved_size(&self) -> u64 {
> -        u64::SZ_2M
> -    }
> -
>      fn is_bug_3957833_affected(&self, bar: Bar0<'_>) -> bool {
>          bar.read(NV_GFW_FSP_UCODE_VERSION).is_bug_3957833_affected()
>      }
> diff --git a/drivers/gpu/nova-core/gsp/fw.rs b/drivers/gpu/nova-core/gsp/fw.rs
> index 5872d24604d4..3a70f45090b1 100644
> --- a/drivers/gpu/nova-core/gsp/fw.rs
> +++ b/drivers/gpu/nova-core/gsp/fw.rs
> @@ -192,10 +192,6 @@ pub(crate) fn from_sizes<'a>(
>          gsp_firmware: &'a GspFirmware<'_>,
>          sizes: &'a FbSizes,
>      ) -> impl Init<Self> + 'a {
> -        // TODO[TLV]: move this into the firmware TLV metadata.
> -        /// VGA workspace size to reserve at the end of the framebuffer, in bytes.
> -        const VGA_WORKSPACE_SIZE: u64 = u64::SZ_128K;
> -
>          let init_inner = init!(bindings::GspFwWprMeta {
>              // CAST: we want to store the bits of `GSP_FW_WPR_META_MAGIC` unmodified.
>              magic: bindings::GSP_FW_WPR_META_MAGIC as u64,
> @@ -217,7 +213,7 @@ pub(crate) fn from_sizes<'a>(
>              gspFwHeapSize: sizes.wpr2_heap_size,
>              frtsSize: sizes.frts_size,
>              gspFwHeapVfPartitionCount: sizes.vf_partition_count,
> -            vgaWorkspaceSize: VGA_WORKSPACE_SIZE,
> +            vgaWorkspaceSize: FbSizes::VGA_WORKSPACE_SIZE,
>              pmuReservedSize: sizes.pmu_reserved_size,
>              ..Zeroable::init_zeroed()
>          });
> 


