Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E655606A69D
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 04:40:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=bwfyAEWv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A7EBD10E58F;
	Fri,  4 Dec 2026 04:39:57 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012002.outbound.protection.outlook.com
 [40.93.195.2])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 81B5E10E58F;
 Fri,  4 Dec 2026 04:39:51 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lkA1Dn2ipaz8jvGa3Pi8WDL1no7IxJ2QMPi63J+FyUJqsQFjgg+9FNCpXs6Sya3KiQj7+jc2mtSijctg2yASV3gdz05psGYFhHDSydep9BrLKyQZy0G1ISJ+SoHj1F+za07MVZxDgBT5+a/GJhwze5sEqpLo2Nruf+qg/3GqiKPY3/9Ua7au0vBlRF2HwRCHsn8vRct7fMRK9tzHe1sgwnfi4MdK0tegAXZgqzPbKPFugK811ft3mAh99E3uEGZNCrYb+9li+aRpaIZYN31RIMdUdzBkfxKzew6273rhUPhUtSsOv3vk69TYXEqD1mtNjW8+/XbUUYnp3EFFZ1yOWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JtubPk3VuQGUBaSthAd20Rgdr/YV4/vwzFlZNwNHdr0=;
 b=OJxCuLTeq48JrrO7CwOb4751h//O+/WH1rN4DtLy0ZS3y67LVMF+7G1/rAIpfIdhv3upHebKJ1wjZuAtFjpx7aC4TNR/v6E4jy2ZL4y9tWh4dsLgyT5eFtZ5zfa+TlCAlqH9Q/Wo1zQEeu0YvHk2RS/klC65jblJraCzWYAFEWiX1lXAkSmBY2aaullgVJT42WxoprQL13BA5CTp3bxvcI7l/eMHDFeM+1X+OiHmDJFbJjsn3sZM5Ak/7+lEu4U+YWSTRNCRCAR+moRh1xm6u669KNaIScGBkfa0hiLHYhvhjdzB7kU8935wz/oLMTXX/ULQkdaVpC24xU/uo6R4SA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JtubPk3VuQGUBaSthAd20Rgdr/YV4/vwzFlZNwNHdr0=;
 b=bwfyAEWv+ii/6RHl8NcSnguhzBFQqHWzT0n8vZtJFeuiqzLiLKIJUH0yW39dZwOyYpnj07jU75nUFhWTgHxDl2auJbKsUusYPwu0+qvrHnNw2atA/ZeQX8mYHKzdVz3VvmjVaXYNU8tY1llbIKD6k/3oIKqCFQf3RIP1Tkvh9x6Lo5yFAcIFhK4Gu+Eiwqe65qPle/ArWZPwSmx0q/KEge0XPW0VQVsR2Yoek7Pzm3p9MBrc37lff5JMB4YKjZ9ZsGuo7fuDCBigSqdZdkAFmTQzkqsfpKGvjota0P4k3jzGTxJWNil8J6k5S0U3oCbsqQe2SnQrxMjQuZMsDDAW/w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 FT1PR12MB917062.namprd12.prod.outlook.com (2603:10b6:170:2b::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 04:39:47 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 04:39:47 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 13:39:43 +0900
Message-Id: <DNBO6OKSAQIH.2IM96745H1DG5@nvidia.com>
From: "Eliot Courtney" <ecourtney@nvidia.com>
To: "Alexandre Courbot" <acourbot@nvidia.com>, "Danilo Krummrich"
 <dakr@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Miguel Ojeda"
 <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>, "Gary Guo"
 <gary@garyguo.net>, =?utf-8?q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, "Benno Lossin" <lossin@kernel.org>, "Andreas
 Hindborg" <a.hindborg@kernel.org>, "Trevor Gross" <tmgross@umich.edu>,
 "Daniel Almeida" <daniel.almeida@collabora.com>, "Tamir Duberstein"
 <tamird@kernel.org>, =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 "Maarten Lankhorst" <maarten.lankhorst@linux.intel.com>, "Maxime Ripard"
 <mripard@kernel.org>, "Thomas Zimmermann" <tzimmermann@suse.de>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>
Cc: "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>, "Eliot Courtney"
 <ecourtney@nvidia.com>, "Zhi Wang" <zhiw@nvidia.com>, "Alok Kumar"
 <alkumar@nvidia.com>, <nova-gpu@lists.linux.dev>,
 <dri-devel@lists.freedesktop.org>, <rust-for-linux@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "dri-devel"
 <dri-devel-bounces@lists.freedesktop.org>
Subject: Re: [PATCH 05/15] gpu: nova-core: gsp: add the GSP_SUSPEND request
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261203-b4-r000-switch-v1-0-b1463ec6dae2@nvidia.com>
 <20261203-b4-r000-switch-v1-5-b1463ec6dae2@nvidia.com>
In-Reply-To: <20261203-b4-r000-switch-v1-5-b1463ec6dae2@nvidia.com>
X-ClientProxiedBy: TY4P301CA0066.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:36a::19) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|FT1PR12MB917062:EE_
X-MS-Office365-Filtering-Correlation-Id: f8e0e5c8-980a-48dc-06a9-08df51c0a010
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|7416014|376014|10070799003|22082099003|18002099003|921020|10067099003|56012099006|261102123227099003|261022105027099003|261028144727099003|261021123027099003|261026140227099003|261021121427099003|261009223027099003|4143699003|11063799006|5023799004|3023799007;
X-Microsoft-Antispam-Message-Info: YqZWGs9joisjpcRtezYmvihzdR4kEHgI6FshAYtP8lQew+iIkm4dMjfmTL57NdN4JyT4HXmyUhuUovYgou4yEHbXmhYW4qghV8ecRBqDR+1pNf6qv6JAmyx1grkQNJsO+38vSYsJsER4RrfE0qbtJqnldZr/lF3z62TsmHZ7QtblknViqZkguBV2TQkqvtyHZ8/16xpkP3QFtQiGr8oqOtzOWox4OtxFpvAradQiY4jbPf84zaRgj8l2pVVjLI8LDgRxNiBx0Euv5q5d8xh1MK4pDRs9pDoSBeJQMl76TIkreuJ8u+uNTmfvE9Canw44UkjThix3t37HkN8twReZif/GmHaGYpNpDAxR6YuzkvQ2SyFLeyaDdYr6UItKsBoQjOhd7s5lfZK5km2q5TwLtdHXGHpgPngE8lkoPJMhICl5xIBOFOJrX+3GdMpuForpgF8mPJcj36Q1wG1p/Ff+VDNeAWZ1szk2mxI2z7DKINHxmkOaJgcpwrAiJZZx4FyV2PGCcs5L6zoOkFO7je6P/VL/fMCugRqyfCEGXcKaGPm/nZ42kufbh2rb7e86MQmPCcZTO2/FvreR0MxtNsQDK1P8aGNQM204KNLD5mwvU/3DaKDabhsIfLF0ckVHAxFx/j2XRXcs+Mb6Q65rhub7Ih8XUBiWIvsk62ZQCMzE0TPH1MX3X5pVH1T2zsQL0Vy4EtrhMCOtFFrX7H7jGxYtEQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(7416014)(376014)(10070799003)(22082099003)(18002099003)(921020)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261028144727099003)(261021123027099003)(261026140227099003)(261021121427099003)(261009223027099003)(4143699003)(11063799006)(5023799004)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?OGQxOTY4bFBxNlQ5TUlFdWNkeVlvcW9PbmU0WWNGVWRrckE2QWMvVmZCeDFZ?=
 =?utf-8?B?aS85WlFRWGFKZGNERlBUK3FqemRYeGl4NDB6amRrVURMRWIveVBKd3NNaTRj?=
 =?utf-8?B?RG1wMnRpWUN2MUJEZXFBRERJMWRMQjRHeFlxS3R1TlVIU3B1eU85ZDJpb2xF?=
 =?utf-8?B?YWxzaHRtbzg5SmNNc3RaeUgzaDlvRFE3YlZxTlRzc3M3YlpjUzRXVTlmSnJq?=
 =?utf-8?B?eUVmbFJyL2dKMHpMRDV0c2lFR0NhM1RIVzFtTUY5TVBxVFlxcWorOEFaVXNO?=
 =?utf-8?B?SHVaa2k2VTM4YU9IbHp5TzFmN1I1S2dEbHJiVEVKaFhXR3RtV0wvVVoxM3hi?=
 =?utf-8?B?MUh5YSs3NW5namxXek5rS1MzdjJXUjBsRW1TSTB3WmVuMnVJOWJhNHIvUzIw?=
 =?utf-8?B?V1IrQURkWjFDV1hTZHNPOGtNVEQxQ1REaUQwREJJNEtmNEtOUERRc2ZlSjNm?=
 =?utf-8?B?ZUF3RENLYXFBQ2ZiRnh1NTdPTDEyRFR2NlFmbkNybWVMeFcveDZPRWo1djln?=
 =?utf-8?B?eHFGRndVOVRWWWY2eVljc2wzYjF1emV2ODhtd1JzblBLWHU4TkxLYkkzYjE0?=
 =?utf-8?B?UVhjWTdhRjk5R05OQityaEYwVHFSVXR6SWFzbTFQMWVCMy84RUNyUkNucUk0?=
 =?utf-8?B?VEF1MklWdVByZlF2QXlkZ3B0RUhzYXVWcm5iVDNCMEJzVHA5eG14WVpSUmgv?=
 =?utf-8?B?UTJNV0pkNkkzY3FNdGpBVXFKZHJxYVc5MHJIdGd1aU9iOW9LRU5uVlF4Wjky?=
 =?utf-8?B?N29IZXc5V0lTQTVtQnpWQWNvS1M5Y0ExSmV0VVlkdGpIc0JiYzFYNCt2T2hz?=
 =?utf-8?B?V09aSVFFVFU5MTdZZUxtRnA3ZUU5MXJDanNTV2FJY01hL0VXc3RNMW00RzR2?=
 =?utf-8?B?bS9rcW1LcEFtSnAyRlRKRGlDQ0VNaVpwSUgwTGhIeGU3cDVvd0JMWWM3cXpE?=
 =?utf-8?B?WVEwd1hmQVBVNys4TlF0NzQ1V1dCYjlWZXBOMlpaVXl6QkkzV1ByeWpHaE5I?=
 =?utf-8?B?MU12QWEwUTVMZzQ5MitsMGhPYXdhV0NMYlJlUWJmU2NXbC9jRWYxcTJGMXRm?=
 =?utf-8?B?R0hiTU9tcTlMUCtnWEVaNzdlb3BCbXJZdExKSDBYcGYyQUtMbkVDdHVvWjBG?=
 =?utf-8?B?TnM2ODk5VEVQeUhxWXVqOWxwTEhZSUNJbndjVVlOSzg1Skx2K0JsQkZKK0Fv?=
 =?utf-8?B?ZFljRG8zMVpWVUw4dFZGMGlOaU5sZmltMWVYL1NZc0ozYUc4VzljTVNyNXpZ?=
 =?utf-8?B?bUVtU0kvbFcvVTBDMXB3NVc3ZTVubTNJNE96aFhhZDUzRS9ESG05bG4yd08z?=
 =?utf-8?B?YWhoOUZuRXpTdEt3ZGZ2Z0hJWXJueDhEbVpodE9uWXZzL2pxUkMwWTNMRitD?=
 =?utf-8?B?M1gyT0IxWXZkWFVSN0NhNWxldnVFR1RuZjNCbEo2Snc4bWVXK0RTVUF6cExv?=
 =?utf-8?B?eC9KRytiOFdoaW9iNFZzTzVRdXBhVzZPM0hieVNlUGhoZDFtcUY5TlgvMFJa?=
 =?utf-8?B?OEVINTAvM2s0SGpRd0JJRXlEQUlkTG4zQTZqQ0ZhN3BoTVBaQ0hZVDJJRGZn?=
 =?utf-8?B?dE9CUEhnbVlXeUd0VjY0b2VrdkRnbVI1VmpDSlZsZG1VRnZBUS9iZDZhblVM?=
 =?utf-8?B?K2VmcFJYaGQ4YlZuZFRmSzFlb3VBbnVQRHNGRE44N1A4eVpIVjhxSG5xK0tZ?=
 =?utf-8?B?WXNjTk9UWVM5ei8zS3RkTlVZYVJyN2s2dEh6ZmFScDJPbU1iVmp2UisydmlS?=
 =?utf-8?B?c1U4NDRJck8zbDJ2b2twUklTY1hqMHk2M0F1VUJOeHdqMUg3REV0SnoyWTR5?=
 =?utf-8?B?bnlvcjkvbUhpeU8xYnVHNXV0WjA0UFlSeVRCSHFtVDJJM2JRb3J4dWNObHM0?=
 =?utf-8?B?Y252eGRic0xJZmZwRkFUUXUxRzdUQWhSYUx6TGUrTDNMUkFscmk2Nlk0MS9s?=
 =?utf-8?B?dXNHYmZ5WDQyTU1kZTVldUc3ejFSM0VNdGZ4dzF4aklWWHVhM3NSODE0NlJm?=
 =?utf-8?B?cmhSYnBFTUxIVTRSQWhZSGF0OHEreFJHOVFMTDB5RytlNS82L0tJWk5GWVJo?=
 =?utf-8?B?UUZDMUJsaTM4cS94dmNOdWhmcHNTNzZhQy9IT2U3Vm5CelNPbU9vTWFMN0p5?=
 =?utf-8?B?S3QrTzRtdEFNaVlyRUtBWkRwUFRIWGFqaWVvb1M1cmR0a290a1Y1T0N5bjlF?=
 =?utf-8?B?T0RlUkZVYk9CZ01zOGFXY2NKa2k0UTlyTWNTc3hEd3pPSFNJbFhocDZQTEZp?=
 =?utf-8?B?bEpaQStSZGNsYndMbE1rYzB2c0NPekVkY25iTi9UK0NodUN2RThDUkpNY3Rn?=
 =?utf-8?B?YXpnN2x4R293c3BteTl6dU8yOWwzWkYwRXdwdHMwVEFxUjFPN242bDM5d1o2?=
 =?utf-8?Q?u5h51ttie03fwYwP/seDQgY21KnU0KK81pTAeyt9nBIc3?=
X-MS-Exchange-AntiSpam-MessageData-1: aqt+0HvqLIaF7g==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f8e0e5c8-980a-48dc-06a9-08df51c0a010
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 04:39:47.2446 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wm8sA/8iPOnaiaIkW/OIwEqNXtx/O80AZ1nv1mkcNMTHoTNEAIp0G81ZQFMgn187CrFQhpjNDVwJC2fiUrXqWA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR12MB917062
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
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu Dec 3, 2026 at 9:09 PM JST, Alexandre Courbot wrote:
> From: John Hubbard <jhubbard@nvidia.com>
>
> The r000 firmware suspends GSP-RM on a GSP_SUSPEND request, a GMC
> command whose payload is one word of flags. GSP-RM sends no response on
> the message queue, and reports the completed suspend in the GSP falcon's
> MAILBOX0 register instead.
>
> Signed-off-by: John Hubbard <jhubbard@nvidia.com>
> [acourbot: set GMCAPI_GSP_SUSPEND_FLAGS_HIBERNATE for Level7.]
> [acourbot: use bitfield and drop the FromBytes/AsBytes impls.]
> Co-developed-by: Alexandre Courbot <acourbot@nvidia.com>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> ---
>  drivers/gpu/nova-core/gsp/commands/gmc.rs | 42 +++++++++++++++++++++++++=
+++---
>  drivers/gpu/nova-core/gsp/fw/commands.rs  | 19 ++++++++++++++
>  2 files changed, 57 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/gpu/nova-core/gsp/commands/gmc.rs b/drivers/gpu/nova=
-core/gsp/commands/gmc.rs
> index f0a0a6798d6b..cec66b80c489 100644
> --- a/drivers/gpu/nova-core/gsp/commands/gmc.rs
> +++ b/drivers/gpu/nova-core/gsp/commands/gmc.rs
> @@ -16,12 +16,19 @@
>  use crate::{
>      gpu::Chipset,
>      gsp::{
> -        cmdq::gmc::{
> -            CommandToGsp,
> -            MessageFromGsp, //
> +        cmdq::{
> +            gmc::{
> +                CommandToGsp,
> +                MessageFromGsp, //
> +            },
> +            NoReply, //
> +        },
> +        commands::{
> +            GspStaticInfo,
> +            PowerStateLevel, //
>          },
> -        commands::GspStaticInfo,
>          fw::{
> +            self,

nit: just import GspSuspendFlags normally like the rest?

Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
