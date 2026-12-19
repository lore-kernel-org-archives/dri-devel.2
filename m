Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75D10606A33E
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 03:49:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=IyNmjA9E
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DA66C10E0F2;
	Sat, 19 Dec 2026 03:49:02 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012070.outbound.protection.outlook.com
 [40.93.195.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B731410E0F2
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 03:48:56 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DDCjWP58utiKihRJXBKYQ7/ut7K0hBH7QcKxDo/a/BaLhxAUIhO8PjYCAm9KQQiSdr+j61uaHLuVZmm0wHdho1lQao2gZ5hWFtWjvcLYmA7QkZdVrHKGrFDoVgmhSKdhPAtNt2D6EIwVi0YF9mRpKUdGJOSuYcFnAqWg4ObySBTIHP9S73gcBzTow8vOnRqLlgMjnUPjNG2u1AB9hQZsXTOTYBQzPDkpi3NpencZh3mr+Z03Nu0/1FZTcQD91bgTnEmrRXBYPTO7p6s+GOshzLeUlKqw2dZtthcEMHg36pYSFrEZJHlnhRYHUgj/Ps3vZLKGWu4ygKBQsh2O3tuNCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Mlr/k/TmWojQJ0nZd87S1YTuJbga7oIzwLn5JiQ793o=;
 b=fTJz80Tl7F40y3nY5W0duxVXpmNLu5bzJi9CARN6AI1uof4dlvcR1Gq6FqtEcyKGB0FsbZfSTaF0Uh0cnkJIzx97Zk+VI1mGYZLIuIGJYlOW0dJ43CAqiHN7Eznbm1nrFG68M1eJHNwbgnkN1VgwOy+OExlrsfndNVGd5lQY66zurEcOoGoElo74NBuQvMtgXyMbg3KswnDdKv9SbKy16WgFusveltqUru8wwUj3Dp6KBZXIEbYJIY1TyuEdf03ybApZCygKyHCjZawdtxlRjqFzKSw12QiG1akGhQCfmcNa1Em2dW2ZURCig0INAThGefH2wYPuFMWfEwQ0ZHKTCA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Mlr/k/TmWojQJ0nZd87S1YTuJbga7oIzwLn5JiQ793o=;
 b=IyNmjA9E/iDfunEG7nkZpogyrXmLR/D/TjIun+FdZpt/F1WRAOM74dvrXP72poLCLUMWgaKRYwTtPx7JIAbBLwqJ65jKJ+tou8HPEIBQvyNaQ1xn23OKraKvChjipUzL9+nBjAU3gScAS1GQhyMcHvheIGUISVcRVtc/h9nrbS63XcQZuPU7sxmBUYtDhWomfyqZRBOrgP5iUDZa9ExLRhPT3Kv0iirtlJHMd2GhI0pg+w39zYhWR0z+7jw1ouegAaTErYig6SmEmIe7o4Zo2VYyaNyAGAPLjS38K0a0hkmn/YoRC4Vy+tgZiz3lnh44H8/MWMaxewQty6Q+yHYMUg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA1PR12MB5614.namprd12.prod.outlook.com (2603:10b6:806:228::7)
 by DSVPR12MB502102.namprd12.prod.outlook.com (2603:10b6:8:3eb::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sat, 19 Dec
 2026 03:48:53 +0000
Received: from SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6]) by SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6%6]) with mapi id 15.21.0709.014; Sat, 19 Dec 2026
 03:48:52 +0000
Message-ID: <1e4513f3-b64c-4ec5-b5e3-9a3852db2977@nvidia.com>
Date: Fri, 18 Dec 2026 19:48:51 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/8] gpu: nova-core: tag firmware-dependent constants
 with TODO[TLV]
To: Alexandre Courbot <acourbot@nvidia.com>,
 Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Benno Lossin <lossin@kernel.org>, Gary Guo <gary@garyguo.net>
Cc: Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>,
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>,
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org
References: <20261218-r000-followups-v2-0-208594460e07@nvidia.com>
 <20261218-r000-followups-v2-2-208594460e07@nvidia.com>
Content-Language: en-US
From: John Hubbard <jhubbard@nvidia.com>
In-Reply-To: <20261218-r000-followups-v2-2-208594460e07@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR03CA0097.namprd03.prod.outlook.com
 (2603:10b6:a03:333::12) To SA1PR12MB5614.namprd12.prod.outlook.com
 (2603:10b6:806:228::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA1PR12MB5614:EE_|DSVPR12MB502102:EE_
X-MS-Office365-Filtering-Correlation-Id: d957adeb-e6c8-4896-21a7-08df5d82ffac
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|23010399003|366016|376014|1800799024|4143699003|11063799006|261021123027099003|261021121427099003|261022105027099003|261026121527099003|3023799007|261026140227099003|22082099003|18002099003|261028144727099003|56012099006|261009223027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: aI4iCdURHvJ9gArMQuQhZiiZLXvW5MKqvtYXZz9ixGEj5VP+1ksis19Fa/0pv3/T6lnQ5dqldhHI9m4o5u1PC2PRFiQyzF83prs8rt9SYAx8ys+t8SX3t+tYup/jot7WRs9pSfCGW7wtKUGgrhgjt/LaWPLzFpvRSlE/M2oepFuc/PhoQNBgX2gVdtAM04nTfxDxQt/gZ5cjqQ7vKAe9b/qK56CDFIRp5aK8ClT320/UOjKF0zgkhNGfc0mrihrd/IlAmDR0KqXBWs2dyiS+NRbL7o45Iu2rkepCxvaBFTe4OEQVcuFBpUjq+koWmKT1U9bR6RrykAH9Z+gkokNSBvd+Sx65Xkct/yKUOnrMknHNCcTSR1tCNPJpwYYVDD4tGR7RbfrWDT+TqgbvOKchOF3LKQifOxdk4/h+h2Ui4fuMCLt2+izZTf3ZoqxKVOzLzDdULLeIubs0IoxflQ1hdZUH84T+NyGAofRTYgS68yzGqqyw/gJIzKBpwJI3zCFZO7wkzR5neYHGPhD/PKP7mdFN+irEl4tJ3baAU5bas4vhw22wvJIP1sN/YLdaCyeCp45G+YbY1RQ7ZQcuBmFdFBKwCrQfcokOK4ZmM7KIw9NYCH7u4qVjQGCw0hreOQfpx9MDP7pGhPu21gjQKT0ZacuDckC6tEHcNsYYMo2b3Vc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA1PR12MB5614.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(23010399003)(366016)(376014)(1800799024)(4143699003)(11063799006)(261021123027099003)(261021121427099003)(261022105027099003)(261026121527099003)(3023799007)(261026140227099003)(22082099003)(18002099003)(261028144727099003)(56012099006)(261009223027099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?b0xqaUZjUmpDVEJMUkw3My9haG9FNFhBeEpueGpIOXZLZkhBaFVURXkyRlB1?=
 =?utf-8?B?NnNVQTR5Uy8rNDMyeW5xZjBlU3NVM0xkT0pINkM4a3VkR0U3WUJ0WkozRHZ3?=
 =?utf-8?B?UWtqSEhFcE92MDhYNkJuZ2VDN0lmUTFYMUdSa0JhZ25tZlpuRzdRRTZ1M3lG?=
 =?utf-8?B?NWlQd0pNaHRBT0VUaGFOOUltRTM3ak5lSW1FTDFjQlVsNTk2bWE3WjB0Qkc2?=
 =?utf-8?B?KzludmdxVXZKVFA4dEE3WnhhQi82c2tnL0ExWHJmSlNKNUtMRGZ4WklMRGhy?=
 =?utf-8?B?a1ZuekZ2YVdhQ3VqdVQ1SHlLM2libDJlTTl1bUwxdW5VNUN5d3JqNnNtVkd1?=
 =?utf-8?B?WEVyTXZHZzc2WjhZRmdwMkplTEFSRE5CRzd5V1lxSVR5Y0ltTHQwTHYzNlcw?=
 =?utf-8?B?dk50TFl1dk9LM0FPMW5UTlI4WG9Sc3lJSjFvWldBR2liUTNDdWFGMUdPckx4?=
 =?utf-8?B?bEtHamJPanZLVFlGeUsrNERTUHdJU3ZDbHZjZUVwLzFrZDBmM0JPNEF4Smdn?=
 =?utf-8?B?ejRrU3N3TnhKanVMclBxbjRCcGhQKzdnNEZ6YUs0Wkw4aTNXb3h2VkJRQ2Z6?=
 =?utf-8?B?VkRHcmhaKzYyYXJQNTkxTUx4bWlLMk1udjhWZ25jeGJ6c3JpbzN5Um1xVnNT?=
 =?utf-8?B?MjJoOW1iNFlHaGR0TWRsK0tYQWllWWtNdkdSdi9zbXZ6ZktLbGlMRlB2eG1X?=
 =?utf-8?B?L0hqVHFSd2tqSERlRGY3ajlxZklrNlJOUlhSMStBcXFkcURBbUdKOHhzeFNh?=
 =?utf-8?B?Tkx6WVF6aGo2OEFCNHo1ZEs4YnNOb3I0cmF3WjBYUHAxYjJJTXlPdjMzcFpk?=
 =?utf-8?B?TFBUVFJtWXQyc1A3VkNVT2FCNEtyL28xaFFsc2ZCYkRTZm9jV0dIZlpQQmR0?=
 =?utf-8?B?ZWFiYkdQa0xSVXVzY1dKeUFoSFJ0bUhQNVRYdXBNVU5CY0NwdGR5Q05pZk5s?=
 =?utf-8?B?ZDNCOGRzNGxmeVRyYzhLVmRQbCtEZUpVRUFBZHRrcEZmdkFhV0dPTnVxVjRt?=
 =?utf-8?B?NGxUcU83Zmtyd3VHb1FGZ3l0cFZZc1RicGt2VGNrNW1USHA0UnRsVituUGFD?=
 =?utf-8?B?bEMxdUUxNmVJbUliN1pFK21HeEZENytBUWE2cEp4MEdmbWxGa25nN2ttaVlM?=
 =?utf-8?B?K2VUMzBKYlZTdE1CMkNkWVNqMVAyTWMrNk5jLzZHbEVmblcxUGFXa0U1TzFD?=
 =?utf-8?B?cUhkVG1jQ3RSVEV6aDJPbldWTmdveGI1K0hZMUczMDByRXFUWWVtNkFzQkMv?=
 =?utf-8?B?QUkvUi9VMlJZV3dpU3cvL3ArYjk3Ni9ldjR3dHFlMHFXMXJqNEFqaWlIWS9x?=
 =?utf-8?B?WVdUcU91Z3oxS3luODZMamFPOGV4RTV1TzJsY3ZrMk80R25sdU5iRDAyVWtH?=
 =?utf-8?B?L1ZmS25Ta2tYU3JQRE9RdG9CclJFemthZ2N5VWxZaVFUNTF1aVJUcGNOeG1Z?=
 =?utf-8?B?eXlhQm9aUEw1YTJDemxaVTdRcjhTRnhtK0REVXRQcEJ6b2YyVktBWUdLWUtN?=
 =?utf-8?B?dVZmcWVmcVZySkU4SDVOTjVSenU0NUtPMklDNHVLOWxMU3EvREEyU28xOGtO?=
 =?utf-8?B?OXVnNzBxUWNIckxDKzJldTdIUEt5UnJiTlBYYkZZSUdZZHhEeTAyTE5NWUZM?=
 =?utf-8?B?VzltR3Mzb1piYk0xZC9pbGpnYmNacHArV2ZqKzZpNzlIaGUzYjhsSDRQNXNk?=
 =?utf-8?B?ekZuU2EvaVZjTUlWYStoejVOODZXazA1a0ZhaDFLVDVJMnVMcmdHVnNhUGtv?=
 =?utf-8?B?V0RId3ZIRkdQWU5GNE1ydnJtU3BpaVdDeHdmZ2swdDJmRkZpZkFPTUZSaGw2?=
 =?utf-8?B?S25QRjZ2QWpXSHRmM3dQUHBpMUhnbWlnbmRSQzZNMGlSbkxlTnkzSitLeU02?=
 =?utf-8?B?ekpPNDRQWHo2Yk0rZ2dWSWh4S0RTeUxjc3lKNTZjdE9TbzR5UTFNZ2dTSmdw?=
 =?utf-8?B?SFhHa0VpNEFCTE5qMmhJWjk0K3VkMTBqblI4dW5LYWl0b0dScEVMdmlwWlVp?=
 =?utf-8?B?azJHVm5TVm5HRjRaUnFqa0grQWVQQWhhM0VWSnJ5YVphdVdaVE9DbTdOblB3?=
 =?utf-8?B?OXNFTWNXZXVTNThMYldycHhMZit4Y092dG9Kb3ZsT2lOK0JMTWVjK0F4cXQx?=
 =?utf-8?B?cVFjRFppajNKZEM0b1diWGVwZEc1NVFMYVlCUVBjL01zclJVa1poQzV2QU8x?=
 =?utf-8?B?Mkt4aWZ2NnN6YkNzT0hCL1dVNkxLcnJMWTU1RGgrVDlhdVNlSVVhNnBsaSsr?=
 =?utf-8?B?bmRISGpTVVNqazdlK05sRWhKVlZkWVFuaGwxbk9lVk9ONmNtUW0xdHZsSVdX?=
 =?utf-8?B?N3NCY3RDVmxuM0ZpanJxVUJYcVpLK2lORGlOWndjY05FRW8yU0t2UT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d957adeb-e6c8-4896-21a7-08df5d82ffac
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB5614.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Dec 2026 03:48:52.7999 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cZBjuRh4C54hJ3Rtr/j17a7DZ7AGkNinh98xoFHd5ZaRWIyicItGFIpDl1/kj1aGPHi2vRDgITeTBItUbuHSCA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSVPR12MB502102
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
> Several values that nova-core uses to lay out the framebuffer
> depend on the GSP firmware version, and should eventually
> come from the TLV metadata of the firmware files.
> 
> Tag them with `TODO[TLV]` and document the tag in the task list.
> 
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> ---
>  Documentation/gpu/nova/core/todo.rst | 11 +++++++++++
>  drivers/gpu/nova-core/fsp.rs         |  1 +
>  drivers/gpu/nova-core/fsp/hal.rs     |  2 +-
>  drivers/gpu/nova-core/gsp/fw.rs      |  1 +
>  4 files changed, 14 insertions(+), 1 deletion(-)

Reviewed-by: John Hubbard <jhubbard@nvidia.com>

thanks,
-- 
John Hubbard

> 
> diff --git a/Documentation/gpu/nova/core/todo.rst b/Documentation/gpu/nova/core/todo.rst
> index 28fc7329d56b..34ddcad07307 100644
> --- a/Documentation/gpu/nova/core/todo.rst
> +++ b/Documentation/gpu/nova/core/todo.rst
> @@ -168,6 +168,17 @@ by other drivers as well.
>  
>  | Complexity: Expert
>  
> +Firmware-dependent constants [TLV]
> +----------------------------------
> +
> +Nova-core still hardcodes some GSP firmware-dependent constants.
> +
> +Read them from the TLV metadata of the firmware files instead, so the driver
> +remains usable with newer firmware versions that may use different values.
> +
> +| Complexity: Advanced
> +| Contact: Timur Tabi
> +
>  GSP message queue
>  -----------------
>  
> diff --git a/drivers/gpu/nova-core/fsp.rs b/drivers/gpu/nova-core/fsp.rs
> index f4581eaca36f..c85975b0d67e 100644
> --- a/drivers/gpu/nova-core/fsp.rs
> +++ b/drivers/gpu/nova-core/fsp.rs
> @@ -259,6 +259,7 @@ fn frts_vidmem_offset(hal: &dyn hal::FspHal, fb_info: &FbSizes) -> Result<u64> {
>          if fb_info.pmu_reserved_size != 0 {
>              offset = (offset + u64::from(fb_info.pmu_reserved_size))
>                  // Must be aligned to WPR granularity (128 KiB); 2 MiB satisfies that.
> +                // TODO[TLV]: move this alignment into the firmware TLV metadata.
>                  .align_up(Alignment::SZ_2M)
>                  .ok_or(EINVAL)?;
>          }
> diff --git a/drivers/gpu/nova-core/fsp/hal.rs b/drivers/gpu/nova-core/fsp/hal.rs
> index f2de7cc296ce..babd2996ada9 100644
> --- a/drivers/gpu/nova-core/fsp/hal.rs
> +++ b/drivers/gpu/nova-core/fsp/hal.rs
> @@ -20,7 +20,7 @@ pub(super) trait FspHal: Sync {
>      /// Returns the FSP Chain of Trust protocol version this chipset advertises.
>      fn cot_version(&self) -> u16;
>  
> -    // TODO: consider moving this into the TLV firmware metadata when ready
> +    // TODO[TLV]: move this into the firmware TLV metadata.
>      /// Returns the size reserved at the end of the framebuffer, in bytes.
>      fn fb_end_reserved_size(&self) -> u64;
>  
> diff --git a/drivers/gpu/nova-core/gsp/fw.rs b/drivers/gpu/nova-core/gsp/fw.rs
> index c95e4a16e7a5..5872d24604d4 100644
> --- a/drivers/gpu/nova-core/gsp/fw.rs
> +++ b/drivers/gpu/nova-core/gsp/fw.rs
> @@ -192,6 +192,7 @@ pub(crate) fn from_sizes<'a>(
>          gsp_firmware: &'a GspFirmware<'_>,
>          sizes: &'a FbSizes,
>      ) -> impl Init<Self> + 'a {
> +        // TODO[TLV]: move this into the firmware TLV metadata.
>          /// VGA workspace size to reserve at the end of the framebuffer, in bytes.
>          const VGA_WORKSPACE_SIZE: u64 = u64::SZ_128K;
>  
> 


