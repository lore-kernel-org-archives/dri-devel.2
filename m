Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 570C0606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 03:47:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=YYOCks7n
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C073E10E13F;
	Thu,  3 Dec 2026 03:47:21 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010048.outbound.protection.outlook.com [52.101.85.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3E43310E13F;
 Thu,  3 Dec 2026 03:47:16 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LLfXiYO7Jsn5QgOIebvxOMokpQ956klapnXZXKnt7mBFw04SvEcInIGWlGt/ZY3GlAbUukg2mLiYs2iGG+clDPAvpXokS+57LJgVE44YtCxuvoZd0Lq6rckyqMZxrEGbT6hAAcMDLwPhF/y/3NqBegdUPRCBgspUemLQ+rS4vfZ21jzzLKcMYRemBDXi1/91SP0Wy/BuvEwJM/3CQNx3z+2WQwmlSzQUcSDPaHTR/s4YqbTyUiMAhBo8yxtEjTFVMrL+2T78haVaHUiP0I1HdQC4AlWOy/ZQTckuDSksuBa9UYvm2HKdQ0diZg4/lO1Q8oaoqtr3pYLKxAyuyYR2fA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6OWufHC8U1C0TKnrRqqKZBP0quHEbIc+O29kWG/A2dY=;
 b=JRZ2uVIcb8jDP4G/gpwLs7Q97yMeiGRJug/R2Je/w9aFJvQGwdMo0pAI4mPqNz51PLZoju8BXk7nZd+DA7okG6/n1HJrPGI45pRN8AqmJbkDT4kfzQjFAa94EMdfWfU6mHcXKWzuk47SvV/QPhKPbZx0aC+2ule7fgf36abieVMctaeSzLDaTNDZJCRKkn/o73txAcj/zKzMxr6pqA8n7v/x0ZAbkTJhLVYvjqzBd0hPHNiAcelDKQbDJwYCo8V/kmf53s6kvdNxgfwCSFLOiHjPtYDUBsiS0YtffTGDNMPM74tsaTkW6hHhL4ojG3q4CCwIjRe79mt8xBROeT/vWQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6OWufHC8U1C0TKnrRqqKZBP0quHEbIc+O29kWG/A2dY=;
 b=YYOCks7nmebNQyOHVmRGgD0uYxFcVayAkpky6OYku/GtWIYi/dY4QHt3X1buvEB63XKvFm0qrYFzk2f2YUbqxjsmDeHewo1R8pRyJ1YY+qmxYBdwXIUByrtf5eXeDO3kxOb5dUyjoDkHsIs0GmFccnAu4FMyfQIVjrz9ywKlZ0dD63uhkP0KFSrzwiFWk8+9PBnuwHqWfcYL9DPMD8CSsPkw3JEJqtNCtSF6L1ye/5KmzI7gIbMy/cI+5JfpYSibhef0U9LFnRScR/9RaPGtqWJl/Yee/bbH2tYpd9+0gKA1vgqqdJMKHukj7Gtpkkxhv8/HY0c/1TlS1O8Xl79jvg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 PH7PR12MB6561.namprd12.prod.outlook.com (2603:10b6:510:213::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 03:47:05 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 03:47:05 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 12:47:01 +0900
Message-Id: <DNASFSDJTCMH.18Z8X4YTRHURE@nvidia.com>
Cc: <alex@shazbot.org>, <jgg@nvidia.com>, <yishaih@nvidia.com>,
 <skolothumtho@nvidia.com>, <kevin.tian@intel.com>, <airlied@gmail.com>,
 <simona@ffwll.ch>, <ojeda@kernel.org>, <alex.gaynor@gmail.com>,
 <boqun.feng@gmail.com>, <gary@garyguo.net>, <bjorn3_gh@protonmail.com>,
 <lossin@kernel.org>, <a.hindborg@kernel.org>, <aliceryhl@google.com>,
 <tmgross@umich.edu>, <markus.probst@posteo.de>, <jhubbard@nvidia.com>,
 <apopple@nvidia.com>, <joelagnelf@nvidia.com>, <ecourtney@nvidia.com>,
 <cjia@nvidia.com>, <smitra@nvidia.com>, <kjaju@nvidia.com>,
 <ankita@nvidia.com>, <aniketa@nvidia.com>, <kwankhede@nvidia.com>,
 <targupta@nvidia.com>, <linux-kernel@vger.kernel.org>,
 <zhiwang@kernel.org>, <zhiw@nvidia.com>, <boqun@kernel.org>,
 <daniel.almeida@collabora.com>, <tamird@kernel.org>, <work@onurozkan.dev>,
 <jgg@ziepe.ca>, <bhelgaas@google.com>, <kwilczynski@kernel.org>,
 <dri-devel@lists.freedesktop.org>, <peter@colberg.org>,
 <xinmengs@nvidia.com>, "dri-devel"
 <dri-devel-bounces@lists.freedesktop.org>
Subject: Re: [PATCH v6 04/34] gpu: nova-core: gpu: add a channel ID pool for
 vGPU
From: "Eliot Courtney" <ecourtney@nvidia.com>
To: "Alok Kumar" <alkumar@nvidia.com>, <dakr@kernel.org>,
 <acourbot@nvidia.com>, <kvm@vger.kernel.org>,
 <rust-for-linux@vger.kernel.org>, <nova-gpu@lists.linux.dev>,
 <linux-pci@vger.kernel.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <cover.1796191007.git.alkumar@nvidia.com>
 <6f642af8aae42d3b5aeb0d71d1bac64609d77a03.1796191007.git.alkumar@nvidia.com>
In-Reply-To: <6f642af8aae42d3b5aeb0d71d1bac64609d77a03.1796191007.git.alkumar@nvidia.com>
X-ClientProxiedBy: TYCP301CA0078.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:7b::14) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|PH7PR12MB6561:EE_
X-MS-Office365-Filtering-Correlation-Id: 4ff6c82f-efe8-454a-4888-08df50f018b8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|366016|10070799003|376014|1800799024|23010399003|10067099003|56012099006|261022105027099003|261026121527099003|261021121427099003|261009223027099003|261102123227099003|261028144727099003|261026140227099003|22082099003|18002099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: vku3/QWI5leuI9jnJLa7D9A2dL5v/BStgDeCWvq/URlNkbXGXrRxwpM54fixMLrbz4KDWefCaqq0i1uDbI0hJUrQxsjA0ylPj9fe7sColk0iZGY3ASKlsbaw8J1sooEYlH0oZjMUJ9+RPPZhIROpd9NUvShbpyMm3nJ/JB5V16jo3XQz/jaxbro3DknD7PJSnoWWo0hmr3277EePImlPVrflIRY0XOaBYcqQiQY9Ug/1+8WOjpTS5u1KFVQf0BnUUG4uQHthQ8xu2XWmmilX00arTo0TecMqKKL3ZMWm074D1Mjysgkmr/NLDeAuyp0i7HW8QyxVrmcs+89vBtARSAFxZLZ39x8Gh9MUr8nvyiz6yVzRqz4RLWBMlmXPPh6K0P2zQApPLa0ZEVIWfjjgVwPpEuc3MNFWP9wwxrZS5d0HSsm1scdEvGnxOj5VV5TozT9WaGKjbBdVkxFcVPl3hv01YSmwjZVl3VGMdAN05ibxvPh3bU6dSmi/lDJDN92c4J20NdE9gAs5uvi4QpdZ3PakchEnYrdEgcprS0/fBpyOu9BvH3rg+6HNAkZV0T5lB+VUvwGuylIFLKmhGgpciS5LJ3BWsU1QOdkUji7FhKiXiYOwb38GVkFyeBn0zJz2trIWqGTmxBUMka67NnbXIyE10G/s3jA1ijmVCobUCks=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(366016)(10070799003)(376014)(1800799024)(23010399003)(10067099003)(56012099006)(261022105027099003)(261026121527099003)(261021121427099003)(261009223027099003)(261102123227099003)(261028144727099003)(261026140227099003)(22082099003)(18002099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aGg5SkF6QTZZYkRhakt1c3BOVGhHMGVSUm9KdkVWQ0QzNkc3dStQZnpvTnNx?=
 =?utf-8?B?ai9aaGlHRktSMGJBb2wwZFlZUnV0MmtyMUpnTGtnMzVOSUZ6QUtFSE5JYldH?=
 =?utf-8?B?UzcrekEyTTF5enQxV2t2aXU1QWtHb0VPUnZ1a05wT0U1UlR5UThMcHg1c1kx?=
 =?utf-8?B?U1JEVlRHOExLWFllekFHUm1GZDNWVlYvaE5yRnZUMlVkbytOVkpsWjFCWDZv?=
 =?utf-8?B?cXl5ajJCOXk5d0lGN3gyaDFZMW1JYzI3alF4dnNMdlJQa1hTa2RXOEVTeWdJ?=
 =?utf-8?B?MmQ3WlF0NjQvMHZSTG8xL1BldUZQS0k5ZmJnQmI5NTNDdk1MYTdOYVRHdXRt?=
 =?utf-8?B?d0xIcTRTZ1Q0ckdZTVp6UTN3NEk1QzVCZStEOSttRkxiZHhlSUpnN1RKU3lZ?=
 =?utf-8?B?SmdCd3NGSG93blc2S1o1bFNKaU1SUVR6L2JMbjE3TVJjczlsOWFFUjg4cW1R?=
 =?utf-8?B?Y05tdGJxb2xZRFBDZ2R3RU9VVE9NZDZkQStsS1Q5UnZMQzFlL1Z1cWV6RUtp?=
 =?utf-8?B?MER2bXZDYW5GZ0JPSXAwdVF2dzBNTzR1dG1HNUsyQXZVWkVucGZ2Sjh5bnpZ?=
 =?utf-8?B?YnRMMEozVGhmS0dsWm9FelhBek1hZEFtbGtHK3VwcTdEQjMxaHJYeC80V2Zx?=
 =?utf-8?B?REVEQ3M4NkN3SFVkU1NaYVRBR3ZGOUJpYzlPWVp6dW45ZWtOSVo0WWtoank5?=
 =?utf-8?B?cjRRc2E4dzkvcjlwWHNsby9CZzVoTnk1RDlyL0RGeGVaUTZPR2VSY0p4bnZ4?=
 =?utf-8?B?K0JTNmloeUpsaGI4WTZhaW1KR1owcENyd0orb2h2ZGhVd1ZsdklnaU1aS2RI?=
 =?utf-8?B?eDVDWmQzZm5sTk0zTnRCQzIwYXZseFBjM1A0aEQ4WklIYWErdUZCeE9BY1g3?=
 =?utf-8?B?Y1VqVHcxdWs5SjV4b0hCRW8zd016Uld0anVuV1VZRlZUWEJBRkVReWJ2bEVn?=
 =?utf-8?B?amF2RUw5NVVtZFQ5MElPdHIwd2JMdGhKQThLTTJRK21uKzFIay9rVWx5bzlr?=
 =?utf-8?B?WHc3ZkJqMGdMRFdiSUlUU1c0TTZRNFJTWW04NGlUQm9oM3Nid2R2alFnWGJP?=
 =?utf-8?B?c21Yc1NZZ1lRdVNvQ3k0UlZ6NGlHK0tLdVEvdDVUZzI0cUc3MGJsVU9oemxh?=
 =?utf-8?B?aDdOQ2JqeTJUaTBRbm5DMWFFY3NlVFNPRUhUZ1hLRTI3dzZFOVpQUkpmNlg3?=
 =?utf-8?B?bmx3d0VhbWdpUVRqN0d4MU9rbUxON2k0YjdiQnN2YXQ3NVJMUGNCdklNNXYv?=
 =?utf-8?B?Um1mMGZFOW13SjByZUQ3dFRGRHZDUk5qREFrdC90WFhHYjNQazhidkF4ZWFx?=
 =?utf-8?B?NTlxRVBDcFcvM1ZKeU5XRnlXdDdDUDdYVFpsWlhtL0w1QXJkSWVlZ1FFemZR?=
 =?utf-8?B?Y0JLREtYZ3htMVRab0tncmNpMUNoM2ljbjF4dVdpMjlXbnFjdktHU3VGdmd6?=
 =?utf-8?B?VHBDUU42aFFWTDdxbmI5Qk9IcmxDaEpONmMva1ZnN1VGMmJxK3YyTmoyZlZU?=
 =?utf-8?B?dkJZMldSY1p1b2VVSXphY0c2TTNZUGNTZWN4QkRJRXkydkg2WUVlZGxJcXpj?=
 =?utf-8?B?ZG92TXNvZHpWSVVpK0ZKZzFxVUhqOTRyWFhqQlhZc1pDTGo5eHQxOVpoR2s4?=
 =?utf-8?B?VnlnTHVyN2J6ZXU1NGVBSnVEc1NCOTJjSnI0SkhZdTJoUHAvK2Y0UmpGYnFH?=
 =?utf-8?B?UHhwT053VEVOSmFROVJKVjRlUkR5RjJ5MjR6Z28xRHdkdldKaG5jTkwwM2VJ?=
 =?utf-8?B?OVRmeHBVZkhka3JvemNpb3hOVTJWeEtuRXVRUHloZjcvdHlxQlp4T2YzbzFp?=
 =?utf-8?B?Ry9vYmNWclpNeDYzRm8vV0tIZGYyeWZkTmVQbGh3VlFZMEZwK2l2RXhySGlq?=
 =?utf-8?B?T3dpNEtrRlA0T1NQYWVENHRuNUhHKzNJL3NuU1ZldC9maWZHTXYzaE9ZOXhY?=
 =?utf-8?B?aGZVQTlWbmc3TnhIWW5ETjlwbkw3T0o3Zm8xYjhrUzRLL2dSU3lwaWFON25G?=
 =?utf-8?B?Sk8wRUV6ODFrMFJFTTRCMm5QOFhGZHMvSiszSjhtUEszMjhUcTFPRXFON2tn?=
 =?utf-8?B?L3dTOHRVOFV0TG5jd1B0Q2xYbE83WFhFTE04Sm9DWTQ4Z3oxdDJ0eHoyUEdS?=
 =?utf-8?B?QUFQUm5XSlF2K1BHOTZOV0RBRnhKeEZVbFZQMVFFaTRjWWl2NUNXS25WMHVW?=
 =?utf-8?B?ZTJtKzFocWhpMlVVa2ZtckZVd3JNaVhZYzMxZW9Nd3djK0hGZGVsOHFTTnpW?=
 =?utf-8?B?UTF6emQrMVNCclU5bnpqVkJxOVRXZUFzOUZOdTFQQjhQMjVDdWcxZitNbkRI?=
 =?utf-8?B?TUtDcEZ0SzFOMzJWcyt3T0xEQUh3SXFMZHdrSWNhN1J0Qk13dTlUcUxCMzAz?=
 =?utf-8?Q?Lq3vPWygliRsybcTtMM5bkEi9qTK93DvQOhX/SBdDrUdP?=
X-MS-Exchange-AntiSpam-MessageData-1: dfMssvnz/S+NrA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4ff6c82f-efe8-454a-4888-08df50f018b8
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 03:47:05.3563 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZT98KUzGtfGU0QTJEmnYapJeDsG7UacdN0VXwjcxSs8wdfor7zMM0PJQjRwLIVjuYSo2JWpBH3wC09bhWpycbQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6561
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed Dec 2, 2026 at 5:28 PM JST, Alok Kumar wrote:
> From: Zhi Wang <zhiw@nvidia.com>
>
> Channel ID reservations need a GPU-owned pool shared by vGPU instances.
>
> The pool must remain at a stable address while its reservations exist.
> Its storage also needs to remain available throughout GPU cleanup.
>
> Create a private pinned ChannelIdPool with a single 2048-channel
> capacity constant.
>
> Cc: Alexandre Courbot <acourbot@nvidia.com>
> Suggested-by: Eliot Courtney <ecourtney@nvidia.com>
> Signed-off-by: Zhi Wang <zhiw@nvidia.com>
> Signed-off-by: Alok Kumar <alkumar@nvidia.com>
> ---
>  drivers/gpu/nova-core/gpu.rs         | 8 ++++++++
>  drivers/gpu/nova-core/gpu/channel.rs | 4 ++++
>  2 files changed, 12 insertions(+)
>
> diff --git a/drivers/gpu/nova-core/gpu.rs b/drivers/gpu/nova-core/gpu.rs
> index debfc8089b2e..829ef9cea00b 100644
> --- a/drivers/gpu/nova-core/gpu.rs
> +++ b/drivers/gpu/nova-core/gpu.rs
> @@ -29,6 +29,10 @@
>      },
>      fb::SysmemFlush,
>      fsp::Fsp,
> +    gpu::channel::{
> +        ChannelIdPool,
> +        TOTAL_CHANNELS, //
> +    },
>      gsp::{
>          self,
>          cmdq::Cmdq,
> @@ -402,6 +406,8 @@ pub(crate) struct Gpu<'gpu> {
>      /// GSP and its resources.
>      #[pin]
>      gsp_resources: GspResources<'gpu>,
> +    #[pin]
> +    chid_pool: ChannelIdPool,
>      /// System memory page required for flushing all pending GPU-side me=
mory writes done through
>      /// PCIE into system memory, via sysmembar (A GPU-initiated HW memor=
y-barrier operation).
>      ///
> @@ -479,6 +485,8 @@ pub(crate) fn new<'a>(
>              // Initialize this early because `gsp_resources` depends on =
it.
>              sysmem_flush: SysmemFlush::register(dev, bar, spec.chipset)?=
,
> =20
> +            chid_pool <- ChannelIdPool::new(cv!(TOTAL_CHANNELS)),
> +
>              gsp_resources <- try_pin_init!(GspResources {
>                  device: pdev,
> =20
> diff --git a/drivers/gpu/nova-core/gpu/channel.rs b/drivers/gpu/nova-core=
/gpu/channel.rs
> index 7263bb4227d8..790d9be7c26c 100644
> --- a/drivers/gpu/nova-core/gpu/channel.rs
> +++ b/drivers/gpu/nova-core/gpu/channel.rs
> @@ -21,6 +21,10 @@
>      }, //
>  };
> =20
> +// TODO: Query the channel capacity through GMCAPI once an equivalent of
> +// NV2080_CTRL_CMD_INTERNAL_FIFO_GET_NUM_CHANNELS is available.
> +pub(super) const TOTAL_CHANNELS: u32 =3D 2048;

Think we can just do:
```
pub(super) const TOTAL_CHANNELS: NonZero<usize> =3D cv!(2048);
```

This should also simplify some code later I think.


