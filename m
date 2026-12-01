Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39523606A68E
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 06:42:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=DyDVlPHU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A5D7110E061;
	Tue,  1 Dec 2026 06:42:35 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011050.outbound.protection.outlook.com [40.107.208.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F34A910E061;
 Tue,  1 Dec 2026 06:42:29 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GgSdBiqfAWrlPIexkS9YR2o9J1PMeLYogCGhcaulc8Zl7cQ3wKq+NnCXeu6+LVyHUtryyb26Y6wMpASthiSGdDE+jQ+clkAN9j7khC7UZmdeFFCmtaiwx5CzsXgJHcwKipCU98R+/3flV8zqU+rbQOCGxBuLhJNu/SVevFU2sjELcuM8xyERl2nm/KzxuFfqWc1uDinGnLO9USfnFYwcgF+3D5uB/Sev0HTaGi8HrEQZHrG8kJDRB9ndkuHshDEVI/CW44VGtgasKzV0Z5PN6g1gGrO/GKDOzASe/Bwxg0quVq4iWAY14WJuz15YTcG2SolRen/nBtyzetTGRZSOJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2lV4WvRWN3gKUX2HSpCjWCiPCnp4B2THwr9Ii9/gy6E=;
 b=eobwOW0ZlyRbguKRUrJt5VnyfkA5zJBTNA5Fm9v9y1iWFdqO91Ia9syroWjmpqc1V93CdzKbP1/yQ8HNPCc04Y1ii/B3DaRRast6hZB1mc4IAZt8SbWNmObrGb+fZHc481AvHJyci4p5WsOVQWNrGiRBdweM+kXajWbJIXLtzWak1rlSW2mFtSCNoDOg4JkRsYmX24zKp+PYtNE+GDx/Edf9HwTF5PXZcQlK54iYiBaOxcW77TkdxJnqPINT6pvaMiCpavb8+NKTNqN70v/5GqlK+dZp+bFmZ6cKwz0xd56qcawQZ/o9/QYKgbx8Wf2UziV2V/Ep9UxFJJ3GG3TEYw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2lV4WvRWN3gKUX2HSpCjWCiPCnp4B2THwr9Ii9/gy6E=;
 b=DyDVlPHUznCBwAGSwz5lM1R3b0CgEUWlg03frfsS0hYQdkICliHHU+V4tJ1zRl0orujJviZ84eI5NkHR5vxlX1iGD0FfCi8g6uhjK3WnvmSLPthwxnLspoYJVGM9OOmokz/QEGxdfY7YGV5Jqv4MoePJZApkgEtaWuVqNKro3n2uBwO24ixirfJkDysE3RYZCrAUMMvBMZpV+g85bWlpvKAuu0jx0nAbh6X4C5JeORMgB0O3SoLnRX6xJoWv/GTJb/4cKwYdvO3jeKtaJWNxyoGNAtp3HE1a58gQ742Nmf5Q4K3UpUkYvsEU7CTf+ITYAwDLcq4hqPLhMvco52TvQw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 CH2PR12MB4133.namprd12.prod.outlook.com (2603:10b6:610:7a::13) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.13; Tue, 1 Dec 2026 06:42:22 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 06:42:22 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 15:42:19 +0900
Message-Id: <DN96WWTYRBZS.VCFWEMG6QSZA@nvidia.com>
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
Subject: Re: [PATCH v5 05/35] gpu: nova-core: gpu: add a channel ID pool for
 vGPU
From: "Eliot Courtney" <ecourtney@nvidia.com>
To: "Alok Kumar" <alkumar@nvidia.com>, <dakr@kernel.org>,
 <acourbot@nvidia.com>, <kvm@vger.kernel.org>,
 <rust-for-linux@vger.kernel.org>, <nova-gpu@lists.linux.dev>,
 <linux-pci@vger.kernel.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261124135937.18583-1-alkumar@nvidia.com>
 <20261124135937.18583-6-alkumar@nvidia.com>
In-Reply-To: <20261124135937.18583-6-alkumar@nvidia.com>
X-ClientProxiedBy: TYCP286CA0355.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:7c::12) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|CH2PR12MB4133:EE_
X-MS-Office365-Filtering-Correlation-Id: c81ab092-39a1-4dc6-29c6-08df4f7640f6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|23010399003|366016|10070799003|1800799024|4143699003|22082099003|18002099003|11063799006|10067099003|56012099006|261026121527099003|261102123227099003|261028144727099003|261021121427099003|261026140227099003|261022075727099003|261009223027099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: bn7fzgwhqucRvwgCxGnJkPKFuDwpO1Ecqfp1UBXUcq8EqqTy8835krVPGFKyZDGHbODHKZHpUV1PgUKlp+OxSWYrZF4qKIjvpOpgmfxVBpI8y7rTj3+aqaZw1nxdWke7jMkBuATlqj6Dypnc6Ofg8Z2lPnSj5EuZWmawAPynT9p1fa27x0ZalKRoRwA1cpzitMr0eVtQAhrZsZmzkv2xuV/qIIYMDwHNZ3KE7ceJVDC+vrUh1jnYL9/ul0O63C+xUiUgXLkwmtzb54fxE/l32yrr5IHV2ls/pVGKQoeO25M5PZmm6Pg88102q4IOBOScrquIRQ1BO/VP58WXNfwl/xu4M5hn32tD7iilDFT8OnZ/MkE3OgIopRqwGc8z7nEeBDe4AH0qFRzQIcCD4893X9PqSDxFiZoEm2g2PFQajLcqJetjBSSuu75DlO0Q+beIHoS+4i0QCTumTogfjvhii+HIBH6/XrwCYdtRWc+/hnqCb7eCdc1QaIrTdBU1FoCOhDrpPzTAogmTDlFsFyXF/akNj70vYDsVspkBOUGUHPDUXivQFTY7iArn1ETRXprKZjFd7JdNUJUZrVw4KL83lsmZGDd6IGcFGegDof3IkA7AVqc3qvlDhPbAMAA92wWqSVND/ax2DMorH+Lk6prEi1gQQiTyc05aGyOiCI9vT1M=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(23010399003)(366016)(10070799003)(1800799024)(4143699003)(22082099003)(18002099003)(11063799006)(10067099003)(56012099006)(261026121527099003)(261102123227099003)(261028144727099003)(261021121427099003)(261026140227099003)(261022075727099003)(261009223027099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bXFRUUZKbGJIc2RjSjExN2N4WGNyeWdmMnBHWHRzaGFHSmhNdGNuT3NDanJq?=
 =?utf-8?B?ak9lTURmdG9BeFdCNFRUOWt5U29XU0lzMDZIRDNiRkdVanVBNHhwNmczVjJI?=
 =?utf-8?B?cFArY1hhNVFpVzNEWUhudVVTSlNXVmFUTVMwZVh1N1pXUktuRHFVdE11WFdC?=
 =?utf-8?B?SEp5Y0xkblRKT1VpWFRJcDI5QXovNlordjJVVUo1b1pDbU9WbnkvMkxZdnpR?=
 =?utf-8?B?RHNpKzJRTVpacHZLMjVMUmt3OVhaRHRFNm5UZHhRTU9vSUErUkhVb1lHV2J1?=
 =?utf-8?B?d2tEbDNiUE1sZVJSRTQ3L3B3TEtEU09YT0tVbDgveURDY2tYZmpobGJPTmJj?=
 =?utf-8?B?b0RFSzBLT1FPRXVCdnpQdnZGZmZEditQWG4zTjJFVWNZSUlWaVEwQTd5RCtv?=
 =?utf-8?B?cXpHT3pGK2xUTHNWL0FnU0xzcGNjOWVFN1JOdFNlYms5OUU2U3B3RlJ2eHk2?=
 =?utf-8?B?VWo1ZE1EQlpIZUgyMVJ3OVhWZTc2T1V5WkxBbGtGczNLTmxieEhCcXg2UlRL?=
 =?utf-8?B?cFZRTjBUU0pMVitWc1JvRHdnd2ZtYko5WlREYjZMZFdFblhZRzFGZ3Frb0dp?=
 =?utf-8?B?RllZa0h0RGc5WHZDZDJ0MTNwZnJ4MFFYRkE4ZVBlcm5UWVh1ZnZ3UnE5emJH?=
 =?utf-8?B?Q0IxcXB0T2dUM1A1Q1lnNytsM1JaeElHRDg4S3V2bThFSlRzYndRUmYzOXli?=
 =?utf-8?B?QnpmQ1BZd3g1WTdLcWtaa2lwSTJZRVhmMlhKOFBYY0dTVk9BM0M3eW1SSW52?=
 =?utf-8?B?a1VKRXB0aHVIUFZUNHJtUFlZL1lvRFVVWlZZTkQ1OTd5anZTald5aFl2YjNY?=
 =?utf-8?B?d1ZuMmFPMjRmbmVkdzBQYlhIZHBUdDVLeEF6YkY2K2NWMXFDSUlkdTE3bHZ2?=
 =?utf-8?B?NUlUQ2hsWmhSWUZNNzFjRGUrNGlqRy9oVGpjbUtPZU14ZGpDTFIwbUdTQmFj?=
 =?utf-8?B?NmZ1bzI5UzV3d1loUHZRejhUOGJYaGJSNUY5dTdPOXk5bmNYT3UwT3hMb1JI?=
 =?utf-8?B?M1drZlU2Zk1sZW9wUUdKSEdiZHB6RWU5cnBHOHRTRWsrbHJ4SDZTZS9SUlQ4?=
 =?utf-8?B?UzJxZGZCdjJycDl0d0xsZFlwaVoxQVo4ZkJ2Mkk5alFMTjlXd2FEMVpqMW9C?=
 =?utf-8?B?YWFVaTFHWk03eTlrRkpKVU1LcEhzRUkrNkN1Y3FVckpTREh6QkE3bHJzQ1BV?=
 =?utf-8?B?N2tnVDVDeUJYalZkSCtDaWdUTFBTSkJvOG1hSjd3SGVTNVNVdVZDL3ZuMnpF?=
 =?utf-8?B?YVgxSGJaMTVKUWIvUlc5N2lIdzZyclpHdngxYzZyUU5ENHFBZUdaWDEwN2Fz?=
 =?utf-8?B?NEVqMjFBRStkSXZtMFNtYkRqSGVUaTFMbVAzZU9OY2RBUlBUS1J6ZktpTkQ3?=
 =?utf-8?B?dFp6Z1hLUE01U0pzbC9JTlJLcE9YcFJsVWxoN0xHR21EanJVUmIzVE92UFVy?=
 =?utf-8?B?RVVpeXRraCt5S0FIM3RKZUJMS1QwOVBYVkZLRWtCWnBCb1A2bHY0WVRxOGhY?=
 =?utf-8?B?NEtiRCtvUGRlclUwU1VpcmdxZzBkdG1YaEtQd1lreWtWRkt2dXNLZGxSVUFl?=
 =?utf-8?B?cnV2b2tRZ0EyQkY3MGlUd2E4dmtyTHNKdFdkcEtrRGZObDB6RzJXenJKZnQy?=
 =?utf-8?B?Y2owbm5jMW1zTTJReWVpVitFNWxJWG4rVHJxWm9HTHlOZVd6UG9McHNCdk8v?=
 =?utf-8?B?TzdwOXROSU83SnVFTzR0d3Z0MjFuNnJHeHRCazNYYmVlR0MrbzhaNHVOdGI4?=
 =?utf-8?B?d1hMN1ZKNDRDWUdMWmptU1hEYVZDMWJyZFZzMlFtc0d1THRZQnZlM1F5aEQ3?=
 =?utf-8?B?QVdrY244RE9Eam1iSkYrbFQ0azlMQVpRU0VCUWN6Y3VSelBudmRjbEJZcFFv?=
 =?utf-8?B?MmUxR3Y2ZnVld2RONSsxSlR5ZEhzV1Z3UXkwTkVnN1ZYLzBuUEc2UEZscmJV?=
 =?utf-8?B?TnRlZkw1dzZ1WHhmQVJ4ZWtIb0cxMWZoTU1ubnBXMjk4NTg2ZjlsSmZ1MWlI?=
 =?utf-8?B?VmtRVmZ4dHVlNnc1bXVJeWpWakNjMncybzJKWVpyWG1lcDJyVGdxR0FxRk43?=
 =?utf-8?B?TmhCMzBuckIyQ3pza0NWcVEyN2dQeElIQUJRc2VXcU9zakltOTFleHJKTnp2?=
 =?utf-8?B?L3Z5ak9MWlZsYkkwcnBZdlZlQ0c1RG9vVENQc2hOMjlIdStKcmhMR2hhNU90?=
 =?utf-8?B?dFJBT2pQSTZ1dUhTTEhsa3c5bmJkOE4ySFpkZ3IzZW4zbFV3N2N3OXhVd0hQ?=
 =?utf-8?B?allNeStWQWxkODk0ZEluYWU5bmtoWHg1b2tqSVRwQzFQNzMvYVFVdVNYZmRQ?=
 =?utf-8?B?SC9ZNmQ2ZVlRYUVLSFhudHFGNTlvMW9zYStCUVRGdnpnbXk5cThaL1lieURF?=
 =?utf-8?Q?FbmsiqFizpbEEby7KDckbOwss83OuDRJKXRDjLoX4ueGr?=
X-MS-Exchange-AntiSpam-MessageData-1: OTugh5oESscalw==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c81ab092-39a1-4dc6-29c6-08df4f7640f6
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 06:42:22.6787 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4f8seD2Utnoz+YS59vBou8T+PmgJSSiJkzIjyGwY+wIlLgKbbjCS8ZD8xcNflEu0JJPnsE881zqAU9n9tsW5cg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4133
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

On Tue Nov 24, 2026 at 10:59 PM JST, Alok Kumar wrote:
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
>  drivers/gpu/nova-core/gpu.rs         | 9 +++++++++
>  drivers/gpu/nova-core/gpu/channel.rs | 4 ++++
>  2 files changed, 13 insertions(+)
>
> diff --git a/drivers/gpu/nova-core/gpu.rs b/drivers/gpu/nova-core/gpu.rs
> index 5c304a129df2..b3775365a74e 100644
> --- a/drivers/gpu/nova-core/gpu.rs
> +++ b/drivers/gpu/nova-core/gpu.rs
> @@ -49,6 +49,7 @@
>          GpuMm,
>          VramAddress, //
>      },
> +    num,
>      timer::{
>          Timer,
>          TimerState, //
> @@ -61,6 +62,10 @@
>  mod hal;
>  mod regs;
> =20
> +use self::channel::TOTAL_CHANNELS;
> +
> +pub(crate) use self::channel::ChannelIdPool;

This doesn't need to be pub(crate) right now.

What about moving these two imports to the main "use crate::" block and
instead making "mod channel" -> "pub(crate) mod channel" (from when it's
firste needed, in patch 7). Conceptually, I think it makes sense for
users outside the gpu module to do things with channels.

> +
>  macro_rules! define_chipset {
>      ({ $($variant:ident),* $(,)* }) =3D>
>      {
> @@ -409,6 +414,8 @@ pub(crate) struct Gpu<'gpu> {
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
> @@ -486,6 +493,8 @@ pub(crate) fn new<'a>(
>              // Initialize this early because `gsp_resources` depends on =
it.
>              sysmem_flush: SysmemFlush::register(dev, bar, spec.chipset)?=
,
> =20
> +            chid_pool <- ChannelIdPool::new(cv!(num::u32_as_usize(TOTAL_=
CHANNELS))),

nit: can be spelt cv!(TOTAL_CHANNELS).
