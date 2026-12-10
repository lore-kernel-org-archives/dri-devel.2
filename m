Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCF5D606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 18:03:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=xpLy1Jub
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 41D8C10ED7F;
	Thu, 10 Dec 2026 18:03:30 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011008.outbound.protection.outlook.com [52.101.57.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 34B2110ED43
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 18:03:23 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fMtHDstPa5lqmR6qdguiXk5ji0KeUZEdWZP+T56Gq5qQGVKgzVrgtJ8nyKpd0XQRsyOww4QWisD6D4OgZUQAmiCR0aDZ1OheOaWEQr9Jo7moao1MTR2k/LAdKCLBMFXSj3WciQHGvVdoyiNjRMUmrwOMamwvYjDg/tf4wvLEaRR+ro3JEKiomNP0g3RW+6I3GVvUJsoyz9lKrSptNNGE0jbOCVPA7rgQ7QjkCSfIl9puld6EUAPg4nCVTApq4NSIoX+hKM3UvbUycRzfCAAqJPoWUp/d/wiPWUlOR9b7+NLzcKWjJ4M3RWPJvNl7UcVsYB8vw+2mm30rUrSvZKwZ2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+BVaXqDier7OqRpXvCTs9KIh7rVO0iReHI0y0ldrgCc=;
 b=vtC4sgYY6W//FPukjhGWoCh6mXRFP6DbNSM2hHH9oyIb8OcuUR4sEN5Xn5oXA/zvl7O0qtodHE64CLUeIZjNQtnEUSBuAHfOCQ29TtOG0FJ98E9AB/CMwuYNsCSSRlq1XViYDDa9n9lh9zFg5ItLTQcQEMKyujplZi73U9arz43megeVFa+FEOGGGOdN0opW6ang/CE4f72fGFMygKMqH4KbA64bBIqpVNBw8mN8/1zmfoPctqQPIJ99Fuz3TcXPLCQsOQftgdSgqr9J7QyRyg4h3UuiLcgyoUn0Uf6SJ0NCFkcnJrJH6prN+r6FatXLSSCiTTJO6xHrLxgPUHFLxA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+BVaXqDier7OqRpXvCTs9KIh7rVO0iReHI0y0ldrgCc=;
 b=xpLy1JubLcSm+yAMR4+3ziXcQQskLC9WqFnlFc4YZBXJthEbRDVwaLadSHiDTif1kTBaOHDil/JjonExIFQzEyiZeZ8R3E/c66EjKU7IzhdJ8RbrmcZMdW5ixl4/23Evual7jE89BEF+ueBgeaaMYapW/XkRwAOKJf7lSP4/pY0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SJ0PR12MB5673.namprd12.prod.outlook.com (2603:10b6:a03:42b::13)
 by CC6PR12MB386350.namprd12.prod.outlook.com (2603:10b6:170:207::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 18:03:19 +0000
Received: from SJ0PR12MB5673.namprd12.prod.outlook.com
 ([fe80::c3e5:48f8:beb6:ea68]) by SJ0PR12MB5673.namprd12.prod.outlook.com
 ([fe80::c3e5:48f8:beb6:ea68%4]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 18:03:19 +0000
Message-ID: <44254916-fd89-45bd-b6ee-a98cdd025de7@amd.com>
Date: Thu, 10 Dec 2026 19:03:13 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] MAINTAINERS: Update Sumit Semwal's email address and
 cleanup
To: Sumit Semwal <sumit.semwal@linaro.org>
Cc: phasta@kernel.org, akpm@linux-foundation.org, kuba@kernel.org,
 sumits@kernel.org, linux-media@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261210165228.111290-1-sumit.semwal@linaro.org>
 <20261210165228.111290-3-sumit.semwal@linaro.org>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261210165228.111290-3-sumit.semwal@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR4P281CA0006.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:c8::17) To SJ0PR12MB5673.namprd12.prod.outlook.com
 (2603:10b6:a03:42b::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ0PR12MB5673:EE_|CC6PR12MB386350:EE_
X-MS-Office365-Filtering-Correlation-Id: 17301f55-f1c0-4e8d-04fb-08df56e7deea
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|56012099006|11063799006|18002099003|4143699003|13003099007|22082099003|261026140227099003|261028144727099003|261021123027099003|261026121527099003|10067099003|261021121427099003|261102123227099003|261022105027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: OColuEhxlI/iiSMNvTQ3988QcItlulptoMBHwnIFfdFDFQju4m5dPCd/5W9jvLCsD7z9fiiy7CFHB1/GGsfJAJBCxSHcl3mOcJs0Sy/N9axT69YMOWgeRk67l+xWWByRuisO5Q3z7gXBMYR0i/GICtEtRz0gt/JfYuzLSUqoJp9xYLLSjO4eAcJMzAoHS/yeWZve3uO3Q0IrSZ9+tMZ0oHNmBUH4qOoDvtVeqggnUHcRJalh0CmSHRmxjWSaGQMNhdqgKZFiixwcCmB3UYfgWrnMknD1xP+mMCJ5cOPwqgK07OrNiC6IcT+BUV0NmPf8I3GzhMUpvjyfVtVz0/8k6LyFiSls36cootq5AR0T/0yGDHozTWxlZrMd85DsAl6NWHH1yj2SOidfgy+P9RCuwa7h3R2eijQMYHGzusrAGrsLw7qpHPbfpoWZn3InJAnnRrPehp/AMUwPWMG2Uw8/XHHaTE+Y5eB8bvjatnnGu0k8gWId7WMCmoaSOdjpBSHbCYMksg6Vug1JAFN+7LfY3CC3ZVvGetFuOHXyGF4xhT2X2AoYCWnezu5a6YuOVO0aDrENk5gJylR8Ye1w5bqWeYhaMQM1cykA0S8bH4FjzJOg/A3f738J1q1lTgSEiJs3
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR12MB5673.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(56012099006)(11063799006)(18002099003)(4143699003)(13003099007)(22082099003)(261026140227099003)(261028144727099003)(261021123027099003)(261026121527099003)(10067099003)(261021121427099003)(261102123227099003)(261022105027099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?STRUanE2bFVOYWJiZzFWR3RWOFg3NW1yejBaMlFSWXZsSEtnVzA0ZU9rOWth?=
 =?utf-8?B?ajNHUnpQeTBvNUlPRUpWTnRqVW9xakNoOGxMSjQ5Tzh4R2hmMkZPUkJackp6?=
 =?utf-8?B?QkhtRmVzSVdBcTliU2xRaUpSZnM3VkR2SEYxc1FjaDdIdWFicTVCRHJtMEpR?=
 =?utf-8?B?dG9TeXJBMnhha2NEeFlKbHVLa0p4V1cxREt6NkQva1l5Qmt5UXJ1SjZTeHRn?=
 =?utf-8?B?alBiSHZpNkFNQ21CaytQVnJnbWEySTVWMm5MMTFzWUhsVzZVb2p1YmdjZ29v?=
 =?utf-8?B?YVJXc3AvOG93Y1oya1JsZ2I1b2VzamxsWmh1L0c5VUUzbDNHU1lKU3hlLzNB?=
 =?utf-8?B?L1NnbmNkRmo1akI4WUZDTENxMkFhemlkWlZDRkFhYldUMEY1a0diVGpOZWNV?=
 =?utf-8?B?MTd4a0FOQkJxVGJVSEQ5LzloUWh5blZFOGhSZ1FCYmV6STJnYjRrRm9wbTFQ?=
 =?utf-8?B?L093ZGpQL2Y4UDRTMkxQa3d0RGpXSFNjYzYyTC9SMlFpMFB2M1lnQUZXd004?=
 =?utf-8?B?bWd3bU5sWHdtY3lPcHUzcTRoMjJMUncybXQxdVVwaDdPU2ZEQ0VGbUNDRUE3?=
 =?utf-8?B?WWJ0Q2RPckdudUtvZ1NNNk1DVlhNU3VCT2dDMDNUNjlHb2h2eWtHcXZlMmMr?=
 =?utf-8?B?bS9OZ0o0YTZCNWY1VGlEeTVFeGJnMDNXVGRYYUlqZ1U0d3pxY2t5a3NBSENm?=
 =?utf-8?B?bFI0QVdUalBEbDlJbjNpMzJQU3M4STJBaGVaeHlUcjFWdWMrWFJJRk4vdmpT?=
 =?utf-8?B?K2NPWkwwdlNPL2IzVVFRdWpiR3pMbGN2NXpMaGQyM0w5SVFCbURHZk9rZERB?=
 =?utf-8?B?QVFEY2xKU3dYUERUTlU3cnljam0yazdBVTBGbTZSVGNXWlhjdk5JdGZlYVU4?=
 =?utf-8?B?MmVtK3BnV1RPL1pQMjZrTy94UVRybnFXaXc3NGRtMXd0T2lVSFRGaWlmRnNk?=
 =?utf-8?B?dlFKYy96cHE1azlvL01HOXY0akZYdHZHMzl1WTVSVlk4eWhUSEpmSGdVK3Bl?=
 =?utf-8?B?blAwS29iTWdFbUJoejJ4K2JaMWZ3WFdVNERoUkVMd2pxRTRwbElBMTlBaTRG?=
 =?utf-8?B?eE41RUdSdTg0WVN4cmh5T2FmeWVwbEQ3UkczbVNaS0ZnMGp2MFpVR2d5aFor?=
 =?utf-8?B?NkJ1L0JFNUcyL0JLVWpUREhoN3dtWTFDekFORjRtZTRyazZkOGp4QktpaC9C?=
 =?utf-8?B?Zi94VzQ5M1JIKy9BdjV5NkRlR1MxTVhkbndZOHNpNFlGQ1N0aDh6c0ZlTFVh?=
 =?utf-8?B?SmwyR3VESG50NU5UYzN6cU1GK2J4S1BtTkxvQzJoWEF1ZlhLcVZCTmo3a0JF?=
 =?utf-8?B?RjZBb0ovZVZpcE1jSzl1V0MzRXVPMk42MW5TMW5GVDdpMGk2Q01YNkZEdjBi?=
 =?utf-8?B?cFRpMFNsbDNZQldYNWlCME1HY3pNZDNRNHAyYXZYTXViSjNBZklqTG83Q3l5?=
 =?utf-8?B?MmcxblNxSGNOQkpjOFEzUVl0c08vWEhZYXZLNnduZERscUdweTZidGdjWC9U?=
 =?utf-8?B?ek1jQ2xNRG9rM2pYK1FyS2IzQWtmR0wreTNPMHNidEd1SmJ6aFV6TmFUWmlM?=
 =?utf-8?B?SURJcDhBZEhOSVdLWUlwR3pVaTRqdnpTK0JIT29DaU9jOTYzTUNlTjhOYnVB?=
 =?utf-8?B?TkY2THphWGV0eGhaQVZjb1U2YU1KYzZVU2tMcFk5YTc2YzlMenJKOGRNNytk?=
 =?utf-8?B?U3dwS0l0S0p2UUNlTGZxM0JkT3h3aG14elFsZW9la1pFOGp0b0xveFk2d05y?=
 =?utf-8?B?enNFWUdCQXdBUW5wQjE1NG9mRnh4QjhkOGpvRkVYSVlVVGpOV2JJWjU2aHRV?=
 =?utf-8?B?R21YZ014OW1CN3VNTUpkd0RKcDBUMi9DTnlOQm56V0gyUG44bHRFMk1nZmtw?=
 =?utf-8?B?bU5iWU1jaDJuT05nU1l4OE5lYlZpTmsrOVpsaVM4bWVYbXYvQXVOT0JMcHFX?=
 =?utf-8?B?L0Q4SGpxdWFnM21rSWdXRU12YWhRMWpzTVg1Y1RvU3B2QWhoMUkyVXRtU3JZ?=
 =?utf-8?B?YXRXTFd0WHhFc2dWdEthKzNCVkxsYmN6QUZsak9xODdzVHoxOTRnd2ROSWV6?=
 =?utf-8?B?QWIvc3BDZkRIUHdJVU03Wm4yMkZOUHhZWVk2ZEgwS1RtekVYbVNCWmtTTFFR?=
 =?utf-8?B?YkdpeFoybzQ1dkZOTWpzd0xtWDhOT1ZrR3Y1K1ZMVzZPQzlxV3ZVOVB5dmU5?=
 =?utf-8?B?d3M0eTJ1UGJxdmpQUTgrY1F2MXVtRmxERTNTUnZucE41Y2k4aFlvb00zbGhZ?=
 =?utf-8?B?MVQ5SGJXcDh3RXI3K2J4RTdySE9WR244VXJGSEc2LzlzQVpMbHZlZjBaam55?=
 =?utf-8?Q?YVBwonh6+QkZOxLEgY?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 17301f55-f1c0-4e8d-04fb-08df56e7deea
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR12MB5673.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 18:03:18.9683 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NZrvzj8AZWusi6AoG6ctYNEFOaR08TD1yjOM8AoB0lXSo/W+0kpeRaA+tIq2VUS+
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CC6PR12MB386350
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
X-Spam-Status: No, score=-23.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 17:52, Sumit Semwal wrote:
> I'm moving into a new role outside Linaro, so update the email
> address to sumits@kernel.org
> 
> While at it, remove myself from panel drivers where I don't
> contribute anymore.
> 
> Signed-off-by: Sumit Semwal <sumit.semwal@linaro.org>

Acked-by: Christian König <christian.koenig@amd.com>

> ---
>  MAINTAINERS | 8 +++-----
>  1 file changed, 3 insertions(+), 5 deletions(-)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 2f49dfb82fa2..d8bc03dcbb67 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -7865,7 +7865,7 @@ T:	git git://git.kernel.org/pub/scm/linux/kernel/git/teigland/linux-dlm.git
>  F:	fs/dlm/
>  
>  DMA BUFFER SHARING FRAMEWORK
> -M:	Sumit Semwal <sumit.semwal@linaro.org>
> +M:	Sumit Semwal <sumits@kernel.org>
>  M:	Christian König <christian.koenig@amd.com>
>  M:	Philipp Stanner <phasta@kernel.org>
>  L:	linux-media@vger.kernel.org
> @@ -7938,7 +7938,7 @@ F:	rust/kernel/scatterlist.rs
>  F:	samples/rust/rust_dma.rs
>  
>  DMA-BUF HEAPS FRAMEWORK
> -M:	Sumit Semwal <sumit.semwal@linaro.org>
> +M:	Sumit Semwal <sumits@kernel.org>
>  R:	Benjamin Gaignard <benjamin.gaignard@collabora.com>
>  R:	Brian Starkey <Brian.Starkey@arm.com>
>  R:	John Stultz <jstultz@google.com>
> @@ -8409,7 +8409,6 @@ F:	Documentation/devicetree/bindings/display/panel/jadard,jd9365da-h3.yaml
>  F:	drivers/gpu/drm/panel/panel-jadard-jd9365da-h3.c
>  
>  DRM DRIVER FOR LG SW43408 PANELS
> -M:	Sumit Semwal <sumit.semwal@linaro.org>
>  M:	Casey Connolly <casey.connolly@linaro.org>
>  S:	Maintained
>  T:	git https://gitlab.freedesktop.org/drm/misc/kernel.git
> @@ -8542,8 +8541,7 @@ F:	Documentation/devicetree/bindings/display/panel/novatek,nt36532.yaml
>  F:	drivers/gpu/drm/panel/panel-novatek-nt36532.c
>  
>  DRM DRIVER FOR NOVATEK NT36672A PANELS
> -M:	Sumit Semwal <sumit.semwal@linaro.org>
> -S:	Maintained
> +S:	Orphan
>  T:	git https://gitlab.freedesktop.org/drm/misc/kernel.git
>  F:	Documentation/devicetree/bindings/display/panel/novatek,nt36672a.yaml
>  F:	drivers/gpu/drm/panel/panel-novatek-nt36672a.c

