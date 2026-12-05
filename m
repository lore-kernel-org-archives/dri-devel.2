Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18E41606A332
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 01:22:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=jwWm+zwi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8714910E2B8;
	Sat,  5 Dec 2026 01:22:25 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012003.outbound.protection.outlook.com
 [40.93.195.3])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AB41110E2B8
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 01:22:18 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Bz5UpwT9HSM4WVhQnihjQhzdPu1AYUiBGz+ciueEfB4+6i5SFhmrrwK5zxDD8r9kZBxERp8StJ4cpXpH3AKl0OgjflCu2VtCN+VvEDHJG3/yCCwAd9pQTQAjUcKYfGL3moh/gW+YYVtNMtNodP8PooYoPXn9ej7x43yTNGTeuX5yVckiBlDRSTqSXEb6rKcdMkhYVD8LVCPu/zxjbN2PHTAAdsYicyxl2jRW3XWIyztkpAUfgKXVdoDeEecj0gXJceXQs5QH3QwM5uaqhHSZ3T9Sd982ckxlS4tL5J8aunEDmIoFSi4NLA1ZlEVgw905otnr6tuGNtCkfD99GhnaaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=B/BOggLWR1IaxTW9rsjKrZhbD4FkdAPFey+RM9DgxDE=;
 b=fnQCMvbISDNBq3C2JOqmqXDJraiPphuel90Dn4ZsS9qFlCS7/Us5ZaTzIXfoHFtnPebuYyZaAapAPg/ZYZDVCSV8m2Z5axCMpWQIMcnoYDoylTLAwEYHigayDCOcWvjn+ldrYwVjXbWCWg6+3LzPYlv6O9pacauQbAwNxqSC9S6dsTitaY3l0R8f5SVYAh82pP+zHtViycxQTbEnoI7LwKv5kkC2RMPHFNeSPINMLXIpHCjC7GN3Pw+qyrHv18u7oupzbOz/Qa8aFxtbi00mSpbgX3TYRmy15WEm7GvIz57kfHNEqim5x/vc3EeW+P06qPrl8Tf6pfJrAL7ltO5vIw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=B/BOggLWR1IaxTW9rsjKrZhbD4FkdAPFey+RM9DgxDE=;
 b=jwWm+zwiBB2SEJx/AYNKRokDDb7brFZ53zkrPMElVEPKU2uAZZdlDzp6DH/4DVpZkFh30fwoLLiJMyTLQqYTqv1LbmIz8ELShGOWkI0evrFcOWwCyJT9R1cxhJOcjLmqcSg7DbY+j6xz/xMdBYNPerZJBoSYKaP1Bc7s33OkGNa73doN2A5BLJe/nwAXw4F7TWg37tLnK+TgbSaDbLKgtmKAgRzN2C3L2GeaSr87nhv4ibwhr/uUhAqzW4BqL4zBUVUWKHZgcYnATV1cSvB5fRWjCZGtotOu48mWcrMX0BrI0JCkq83E7bvLY0YE0dcZcbIQk6GPqhPa3OipIRJXrQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA1PR12MB5614.namprd12.prod.outlook.com (2603:10b6:806:228::7)
 by PH7PR12MB7891.namprd12.prod.outlook.com (2603:10b6:510:27a::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 01:22:11 +0000
Received: from SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6]) by SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6%6]) with mapi id 15.21.0688.010; Sat, 5 Dec 2026
 01:22:11 +0000
Message-ID: <dd2ce35a-1517-483d-aaeb-4ce83f5912d3@nvidia.com>
Date: Fri, 4 Dec 2026 17:22:09 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] gpu: nova-core: switch NVKV dead_code attributes from
 expect to allow
To: Eliot Courtney <ecourtney@nvidia.com>, Danilo Krummrich
 <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
 Alexandre Courbot <acourbot@nvidia.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>,
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
References: <20261204-nvkv-build-fix-v1-1-72b42a776511@nvidia.com>
Content-Language: en-US
From: John Hubbard <jhubbard@nvidia.com>
In-Reply-To: <20261204-nvkv-build-fix-v1-1-72b42a776511@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR03CA0190.namprd03.prod.outlook.com
 (2603:10b6:a03:2ef::15) To SA1PR12MB5614.namprd12.prod.outlook.com
 (2603:10b6:806:228::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA1PR12MB5614:EE_|PH7PR12MB7891:EE_
X-MS-Office365-Filtering-Correlation-Id: 0ebb97d3-5b53-4e6d-09be-08df526e2fe4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|11063799006|261022113327099003|56012099006|261022075727099003|261021135927099003|261021123027099003|261021121427099003|261009223027099003|261026121527099003|261102123227099003|10067099003|13003099007;
X-Microsoft-Antispam-Message-Info: CcVlSiTmBuhC8dgLvqQ5cxxCiTfhxeGuVF4NTEb0LM4pa6VcFtnoAEGz2ohWgS6lZlNs1B+2Sia5Efk+HJ/5zkGotMxK/unDGDTuuFAMRONF+NBKTM73e268nlolLwlqh1UpxmyAZet6cHus0mOaeQrbm90gZwXZtLrOtebOVA1NbhwrTSRIXqaGiLFOKMHkUBVsu4ApcVR184ZX6bn1O6yQmam+F6T15AzLZ90K58pCOnvMWF8I4gw6LvGQK/yDY9eo4BfLJI7NTQTCiVk/fSTLS8s28J1UE9neyJ2imUGECh8+o3xeR/6hJRJqGN2QlpJIN4teilwokJL3jcvIe1t5JRbcPUqpSmj70WpuhpraKPNh7ComnLg8yaQMYrhtESvQjQWHJ/dO3pbfa436z0KWpqW3Fbq0oIbLvgWgk919p9MvDm55mOewE9p40Zaqg6P6Aq/tlRRg4rN0y2jjwbzY6EIBbBPzwGdjtkmmdM6MHp0da9BYTi6z/1vtHSNm1Yb7mEJ8IcR5Ky4EIxMkap4KM3IHDfI/vf43iOK6WUcUp+eTM5W7oTrn8KsVtpO1F1rQ1WGp2DUWV0T2MveIfl+Fj/AE42UxdPo33iKGIrwMTcnaN/r+/xdwc3Rp+egjgkmAeUX2yTmaDfEk4UTxX9B+nDS8N1a5nKqtAVEVlvA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA1PR12MB5614.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(11063799006)(261022113327099003)(56012099006)(261022075727099003)(261021135927099003)(261021123027099003)(261021121427099003)(261009223027099003)(261026121527099003)(261102123227099003)(10067099003)(13003099007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Q29Rek0yR2xLSHlCSjk1c29ZSzhpSXZUKzlQMWdGQ3N6RTdlUERnekJFd2tE?=
 =?utf-8?B?Z01HZXVsbDVMRFZUVnQvMTl3ODhmT2NQMTlWWW1DZmZnaG04ajdqekIzempH?=
 =?utf-8?B?QjZ1aXlVaHlUclQyV0dWZ2txdmRNVUhPbWxGZlJzeFVKbjk0VEZJMmRTMGp4?=
 =?utf-8?B?YUNYV3RIV3R2MjBBWU9zRUhWMmN1cW9wWDRpS3NWbStvRmoxRWtheFB3L1dI?=
 =?utf-8?B?TXlGTUkrTkhXdHRPczdabEx4M0g2TmFkeEt0NktnRXAyKzRyeFFKNkd6ZXQx?=
 =?utf-8?B?MUJDcUx0a3NIMGJrY0xIcTlTOEZqZnZhSzF3N0FxaWl5Uy9nd1Q2SnZRbmM2?=
 =?utf-8?B?NjJzd3dYVCtMNytjVmVxejE1WVFhU3E2TmRkRjg3amJpWGttODQ3MXQ5WnJl?=
 =?utf-8?B?VDFxRzNhcng5YitwcW9hSGQycEhFYkVQZC9oaVc1eUZwTkdwLzRNTy95ZVVW?=
 =?utf-8?B?QmZVM054T0wrd1lnZlJ4T2Z0S056L1VqampXMllBcVZENGVobmVJcFRVN0hY?=
 =?utf-8?B?TGpNbVc0QTAxMHljZ1o0QkkzWFJndjhYeXp1OWpUa2haSXF6S01mVkJjNHli?=
 =?utf-8?B?cHprQ3RHTE9yNnQ1UWNzSVBsRDlGQnFDVHpkSDNhS2t5RU81WW5lUWRFVjlO?=
 =?utf-8?B?aTVLM2xCU1l0dzhtRUFmOFMvS1hvR2NXZzNXSHRxUTVZUWcvQTdtWnA0dDBE?=
 =?utf-8?B?WS9kdkZYdko2dHAxZk5oQkJCbnh0NWt6RU1oRGRDRGdsbDdGY0VQNnNyTnY3?=
 =?utf-8?B?UDRaQkxTTk1zMlFJRGRiNk4wd2R5Rm5lMFdIYkV2ZG9QQ00vUGxGNmJsUG1N?=
 =?utf-8?B?TWFpcW1GdVArcjdyb0RkMjZJLzhnd0xrZWhiYS9zbjF6bjYzMVhyRXIxTWdv?=
 =?utf-8?B?Um50aGREOVZKeHdFNXExcXducFZIellqeVJERzRvejk2dW9pUnlNa0NaRHFD?=
 =?utf-8?B?ZWt0RkNBZEQrME1tOElwSGNITWFkMHR0anhWVUNLOGlPRU5MaDN4TVF2d3Rp?=
 =?utf-8?B?Z1k3aXN3dSt5R3FXeWR6TVBFMUJWSmV5M0ZBMllnN1l6WWN0a3RFSkFuR3gv?=
 =?utf-8?B?NEEwNFVKdzRSN1lsWnkxOHpRTjY3a1FPM2xLRE1vR2pkUm5keWpTdlBBclZY?=
 =?utf-8?B?MzRDbVZjZFRVNnlSYmcydmhnSWRzVjhwQ3BlN0VyU1JTMlVabXFCRVhhb08r?=
 =?utf-8?B?K0RvTkF5alQ1ZTZPMkhma1luaDU5QVJmS3RONlF2SDJWbERGTTBRNTVOWmpa?=
 =?utf-8?B?eWNaVkNqbm1nNkZvUzMvdnY0NGh5Q1Q5RWpHK2hQWFA5VjU1TW1vRmUvdzNK?=
 =?utf-8?B?cklad2hDRldiOWNrMjl4WThUTFl6cVh6bTVXRVpQVXd1blpJblA5T2RnenNR?=
 =?utf-8?B?UzB5VkFNK2FDdkgraXJ0SEcveWlzNkVTRzZMUDg3cW0rM3ZWRVlMOGI2alJO?=
 =?utf-8?B?ZTE2Sk5BQzhZZTFZUGhSMnFPYUQzWC9tenhLL3IvNG81NWpEUTkyTkdpdG1L?=
 =?utf-8?B?RnBWRE0zTU05azhnK3pjeVBpOGEzZ3MzNkFSNytCU2w2K3dzTlJwRmdMb25O?=
 =?utf-8?B?ajZBRTlJRDBqcnNWOVo5R1J2c012VXZTdXZydjVBWVpHZEx3enFqMTdlZkRI?=
 =?utf-8?B?Y1ltK3hWTVBkVEQ3d1RJaTB5QVNRdEhzQVpUVWI1dnZBL3ZJRlpkazJIRVFL?=
 =?utf-8?B?VDZDVmw2TWFOMkZPaEJ0ZlBxVmFHWFVTWndMQWVVc3lvNnE5dHhCWEtDU2Nz?=
 =?utf-8?B?aHpGZU1UWGtOTmNUT1YyV2NuSVlqdHBscUZUSElyMEtSeVpQWWpmTG9sQTlO?=
 =?utf-8?B?Vk9KWmpEQkdMZW4vUEFZa3N1NXhEbDFjOTMvNk1BVVNQajlQanZHdnhia1VK?=
 =?utf-8?B?bHBxYWdvbkIrQUswc050SldxM2E5QllHK0prVk5sNmxDTzNPa3BlRmtRejRF?=
 =?utf-8?B?T2R3ekdCcE4rcTE3ZEVRWXI0Rk40TUEwUklFa2JZcjZCbnJXOUhCVlg5alQr?=
 =?utf-8?B?cnlaZURBYmpReUYzUGJZQ2U5MGRLLzdJY2I4amtQbTZhNHh0U3JnYkY5OG43?=
 =?utf-8?B?N083QzNXRDhNeVF4NDl2OEIvd0NnNURvUTRtelppS1dXRjZRQjJGK0pqRVZl?=
 =?utf-8?B?Zm9aN1FLQkZRMkIzclZUMDQ1akpnam1uVnlrZlVaUHRYS0pWRHJ1RjljeUhu?=
 =?utf-8?B?OEt4ZXFKaVpzeFR3b0tTUXVvZGhPckZKQ1MrcWVQcGtqOEZ3T2EzdGNYYTZr?=
 =?utf-8?B?alVJbkhjVkF1SGl2QjB6dFI4SDVlcHhTc0YweW9GaUdMTEYySDdyZnMrOFg0?=
 =?utf-8?B?c3FHSWduS09qZWthSWorOWVBSGNndk9KQmVJd1JkZm56WkZTY2taZz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0ebb97d3-5b53-4e6d-09be-08df526e2fe4
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB5614.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 01:22:11.7192 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: skifGZM0gnmChehudVPiOZprYQzJRqYTJR9PAKEYP6RDGr02GbRkRI+yiBu/dbNjCLTAblChEW48HZxCTNYzyw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7891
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
X-Spam-Status: No, score=-22.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 11:18 PM, Eliot Courtney wrote:
> Once the r000 GSP_INIT command uses the NVKV encoder and decoder outside
> of KUnit tests, rustc before 1.97.0 warns without `CONFIG_KUNIT=y` that
> the `expect(dead_code)` at the top of encode.rs and decode.rs is
> unfulfilled:

Might be nice to add here: 

"That's because of a bug in rust..."

Either way,

Reviewed-by: John Hubbard <jhubbard@nvidia.com>

thanks,
-- 
John Hubbard
> 
>     warning: this lint expectation is unfulfilled
>      --> drivers/gpu/nova-core/gsp/nvkv/encode.rs:4:45
> 
>     warning: this lint expectation is unfulfilled
>      --> drivers/gpu/nova-core/gsp/nvkv/decode.rs:4:45
> 
> Switch both files from `expect(dead_code)` to `allow(dead_code)`. Once
> GSP_INIT is merged, we can remove the attribute from encode.rs.
> 
> Reported-by: Timur Tabi <ttabi@nvidia.com>
> Closes: https://lore.kernel.org/all/1f88322ae5c6d879b293b2f2a96a36413dbafef3.camel@nvidia.com/
> Signed-off-by: Eliot Courtney <ecourtney@nvidia.com>
> ---
> This is a prerequisite for [1], which adds the GSP_INIT command and hits
> build errors for rustc before 1.97.0.
> 
> This is based on drm-rust-next.
> 
> [1]: https://lore.kernel.org/all/20261203-b4-r000-switch-v1-0-b1463ec6dae2@nvidia.com/
> ---
>  drivers/gpu/nova-core/gsp/nvkv/decode.rs | 4 +++-
>  drivers/gpu/nova-core/gsp/nvkv/encode.rs | 4 +++-
>  2 files changed, 6 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/nova-core/gsp/nvkv/decode.rs b/drivers/gpu/nova-core/gsp/nvkv/decode.rs
> index 84c0c998b2c9..8445ac96c66c 100644
> --- a/drivers/gpu/nova-core/gsp/nvkv/decode.rs
> +++ b/drivers/gpu/nova-core/gsp/nvkv/decode.rs
> @@ -1,7 +1,9 @@
>  // SPDX-License-Identifier: GPL-2.0
>  // SPDX-FileCopyrightText: Copyright (c) 2026 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
>  
> -#![cfg_attr(not(CONFIG_KUNIT = "y"), expect(dead_code))]
> +// TODO: expect() doesn't work here before rustc 1.97.0
> +// https://github.com/rust-lang/rust/pull/154377
> +#![cfg_attr(not(CONFIG_KUNIT = "y"), allow(dead_code))]
>  
>  use core::marker::PhantomData;
>  
> diff --git a/drivers/gpu/nova-core/gsp/nvkv/encode.rs b/drivers/gpu/nova-core/gsp/nvkv/encode.rs
> index c6891c0441ff..fa9e0421af79 100644
> --- a/drivers/gpu/nova-core/gsp/nvkv/encode.rs
> +++ b/drivers/gpu/nova-core/gsp/nvkv/encode.rs
> @@ -1,7 +1,9 @@
>  // SPDX-License-Identifier: GPL-2.0
>  // SPDX-FileCopyrightText: Copyright (c) 2026 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
>  
> -#![cfg_attr(not(CONFIG_KUNIT = "y"), expect(dead_code))]
> +// TODO: expect() doesn't work here before rustc 1.97.0
> +// https://github.com/rust-lang/rust/pull/154377
> +#![cfg_attr(not(CONFIG_KUNIT = "y"), allow(dead_code))]
>  
>  use kernel::prelude::*;
>  use zerocopy::Immutable;
> 
> ---
> base-commit: d9da44362d77bcbf1f5bfd2ba1c514e776fdb07c
> change-id: 20261124-nvkv-build-fix-5d7bb239fff3
> 
> Best regards,
> --  
> Eliot Courtney <ecourtney@nvidia.com>


