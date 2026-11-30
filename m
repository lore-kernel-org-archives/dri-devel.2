Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 144B3606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 02:32:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Gx1xyC79
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 696F310ED62;
	Mon, 30 Nov 2026 02:32:25 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011002.outbound.protection.outlook.com [40.107.208.2])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A449710ED62;
 Mon, 30 Nov 2026 02:32:18 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dZx5ZAjQ7YHIAEuK8yUpQu/HdtHjwSu4+vZLF9mvgZC5A1msvt3iLgvi1t5Fn422PHkPaP7KxAFmRu+3/uPicwXxukDaIk9UiTW2OJHR5NYMvbDifwJUjc0EONAdRJvgjRlsXh5B3Ftk+vaUsGG6h/TBrHfYD7CCfVmu1o5OdzvSPdhYdqC0tiIMIGX3XDP4OM2S4CnSQGUUhvo5A/dK4Y8O5e04LjnRGqO4jG3USnEiwXEnnSy0Iz7SC0E9RK/wHxjk0asOxNMKd2TiBjZEZQoZwrfmsZlYbp+sVth3FCmHz/kgRfQuIBqHDgO5iTiKOOR4Cw7S9R18rqHBqqKPEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=O4aGSFezOWgFXaXjyH6zk8OPhqlttNQ+9DI77wi7MBE=;
 b=kHa1SCEGVXS3tgWMoJLPZzriWa98xkePT57xN5MjZNOnviDsXN4FVQyeDwVbyMim7UnZvAXPPd3ZefywJpHsgpb14+hzopKFvSyG7rRIIKQ+7LxOTB3Wj2cmb/r5zt5lINL6BrBQhnscJD655RwS9XQ5mVQe7ArFwKZO4FqwxNSUCwWI0fXBdLlcu06NBQ0S9x8Jfw7wxlx14uBzou7jLhk498SfbozdeHr6zxYTUjTmmtbO4OZOwicLiq7iWXujT8YoJOf5wpMkbmn1vD0oF/z/uc2oqL/PkGSXzR6QRQy4GzM54xBN3ou6SOfwTMsjig0tWA5nrmZpFaR2UIce+w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=O4aGSFezOWgFXaXjyH6zk8OPhqlttNQ+9DI77wi7MBE=;
 b=Gx1xyC792+nD2bSOmGESh4ycldU/k/iAhrbg7avHwNc7wHoHWV9EZeYsf6tmnPUxeqUg2zUop+Y4fO93V4VhhVCn+1la7Z/G5vMQDYSNaHqV8LlXT/NRslPxgxT9jcVeOB9T/D2MMqKC6tsWrim2nIPN2XOMxnJfPzazv+Gz5eoi8pWdudVcQRMAvv6oXWG7/rGPvhR04iNsvbrjVUivIkitwk3KLfj5DnCStIk2pL8tRxS9FCyBf9yO42No2ZqIp0aX2d1sJwcbwLpWe8PextK2XxvunKwrz4e1TonMOF2SrURdo+X+prtKpbmoQj1JZ/V7Sc2eWa3b/+YX8W2z9w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 EAYPR12MB999157.namprd12.prod.outlook.com (2603:10b6:303:2bf::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.14; Mon, 30 Nov
 2026 02:32:15 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 02:32:15 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 11:32:11 +0900
Message-Id: <DN86YUSG9C4A.16RR6CDWIJ7NR@nvidia.com>
Cc: "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>, "Eliot Courtney"
 <ecourtney@nvidia.com>, "Zhi Wang" <zhiw@nvidia.com>,
 <nova-gpu@lists.linux.dev>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, "dri-devel"
 <dri-devel-bounces@lists.freedesktop.org>
Subject: Re: [PATCH v2 07/11] gpu: nova-core: gsp: logbuffer: add
 RetainedLogBuffers::is_empty()
From: "Eliot Courtney" <ecourtney@nvidia.com>
To: "Alexandre Courbot" <acourbot@nvidia.com>, "Danilo Krummrich"
 <dakr@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261130-nova-r000-staging-v2-0-afd079026a61@nvidia.com>
 <20261130-nova-r000-staging-v2-7-afd079026a61@nvidia.com>
In-Reply-To: <20261130-nova-r000-staging-v2-7-afd079026a61@nvidia.com>
X-ClientProxiedBy: TYWP286CA0003.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:178::22) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|EAYPR12MB999157:EE_
X-MS-Office365-Filtering-Correlation-Id: 715c4671-dd66-4509-9ede-08df4e8a2548
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|10070799003|376014|1800799024|261028144727099003|261022105027099003|261102123227099003|261026140227099003|11063799006|10067099003|4143699003|261021121427099003|56012099006|261021123027099003|22082099003|18002099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: l8lYTy8QsLf7oQoqpnAC0niTXR5jhO/bZfR91cNOmyD52q/nqzxbCb4Vg9fbBU8Rvyoj1S24YrIiXPLiFoynyAvXgQAo08/aDvLJHIiJBKNrAH4GjhEOkCQ1BnzeeEOWNGcPRvZ5gWHB/M/dHQCBNEyEInzoxVpVrG8PREVO2O0QEdLH2PE2ZeRWBS+W4eHhIffKW/obRktHfBq4tnkPFYgiDrHh86b4jvoZWowOMmxCjAyL8KufguUeZO0Lmqh6qTxsc+Kh/ejNhIoZ7OoqKFyAQGc+TIH5QjclgKMuL5NpuOpKCUv6lYuaCBvpWvznBWhd3lEJyTOeCBvIY43sMPxBZhTVleaFcmVLJ1C0eWKK83vMWZVLrF4ofo7mdHCHQY/vZtSDyJzi4JQkSg7LFFP6QcweVTnIzX6pQCY1AKhrTOU8I4jbY65vrn2xfm05rFHnvqIJoGJ5TJgeSmxsnSf+oa1Z7aWhI87lA1tY/veBQw4oyfzUFBeR93zna+nNf4PaIkXTBP7d7j5ed19i3GNUF0GvHGrfJt1IqTWoeEqXVFpv0KLQUR4V3GNHTT1n0k9tKBXGjuD+VyEor7N+3fJUGwLshjraGOfOLakeqKgglzfarAmUcSGe69xSRs/ZBETg57KNQXjVHOaaPTZUaYREvg80E5hBX79P/gOQjyg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(10070799003)(376014)(1800799024)(261028144727099003)(261022105027099003)(261102123227099003)(261026140227099003)(11063799006)(10067099003)(4143699003)(261021121427099003)(56012099006)(261021123027099003)(22082099003)(18002099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Q2ozdGZLWHMrK2lKL3QralhoOGlnYjFDVmtvbWpzaHBFUWJNYTNYa2IrNTFy?=
 =?utf-8?B?RFh4T2lNOWk4TWZXcmZ4eHo1aXFEUGo2NGlEY1lMZGtvS1VDelQzc2lXNE1x?=
 =?utf-8?B?dWdZWkRqOTdzK3Z6R2h0Rk9TMFp1eUt3dVgwNlgyOC9LZml1QUZxL2pickMx?=
 =?utf-8?B?QTJNYU0yWGxSVXhFYU1oQ29CeStzbmxBWGU4eTluWjV3UG1ZTXBjNVNDczlK?=
 =?utf-8?B?VWFSOFRxa0p5ZEJXTFFPcGxOZlZCK09XcWg1eDVXb1VpeGtwY2lybmdaaUVG?=
 =?utf-8?B?WWpLblI4Y0lVMjV0UnFrR0lxVlNTdDNxVnhMTUYrYzJ6TjNBdGgxNlBLV1BB?=
 =?utf-8?B?U3U2SzRVdWhTdkMxTFQ2RTRiU0lEWnovdHBvVGtFbEZqV2ZocWlac0VWdmRz?=
 =?utf-8?B?TWNkRG03dStocmJTaEtSZXVpQnRmcE9HWVl3VU45Ry9UdFptc1pCRUpTZktl?=
 =?utf-8?B?SG5YQ3NISnB6MGxySWlrZHFLQmtUNWxpbTdDblZvMEpENWY5VXFLUXlnSitO?=
 =?utf-8?B?SURwMzhwWmpCM091MnRwOXN5b1UyMGZRS3o4dVQ0c0JwelhYa2ZOM3hQOWlL?=
 =?utf-8?B?QTQwYzl0NjZVWUhGcytRWkxydnhWd1p3RGE4cGN2aDFvNlNlelhVYjlkSFZr?=
 =?utf-8?B?VHE2MDRWb2Z1TmRuMk8yWnZPL2k1WTc0cEo3dXFXdy80a2dDTFdqWHozcXUx?=
 =?utf-8?B?U0dzN2RYVGdJY0RGYnY5L2R4ejFqcmRPaUxOT0JaODhLZVhWV2VKemhEcUJk?=
 =?utf-8?B?bVUxeEJxb1FYRHIxVll0YkoxTmgzMXJJMFNIbzNaS0gzc3gzZlhtSENjQUNW?=
 =?utf-8?B?ZnVMaXNPUzZ4cmNaV0RBYjJsR0VHLzNYeERDU1FBQXNBd2h5bFpGMG4zV2Rz?=
 =?utf-8?B?bXA2RlNpVUZ3RExIcXRsTnFQSjNwRjJGZndwN1hxTzJYNWZ6TTNuam9mWHNn?=
 =?utf-8?B?YkNieU9vY2hUWFNGbjFrL1B1ZzNOVEt1WlFmbVhpT0lBcEpuTS8zWlU5dWFB?=
 =?utf-8?B?Z0dTLy92SUdnWHBGckhZYXVuczNvUWNmVmNDZnFheENscTgzYnRPSFpQSW5K?=
 =?utf-8?B?MGxtODZrT2NQanNOMWkyVmRacHdFK1BFU2hzN0hxbEZxUTc0dnNqVFdNMUI2?=
 =?utf-8?B?VVVXYUFSVHp6RkI2cTc3MDhsT2ovSm9qbXpFbUtXWFdhcWJyZ2h5RzNja2pB?=
 =?utf-8?B?RlZGQ0lvd09ZV01SYVUvSlpDNm5DVHlLNTBLR21rRndDdG9STkl6YjZpWVVp?=
 =?utf-8?B?UEN1cG1tN2kwS0dXSU1XWVlrQ1VDVHA5cE91UXZ3Vlk3MmovSFg2UnQ4WTFJ?=
 =?utf-8?B?ZVA2TUJiZG5zNEJtOVBTdVFSQVZSSnBSb3RGQTU5UEN5UUVkdE1wMVZ1NmtR?=
 =?utf-8?B?eFlLUS9SeTJJN0R5OFB3d2xUcVh0dTdJV3NDMWZSTGNKSHFXSk9TRTZ4Zmky?=
 =?utf-8?B?ZkRLaW1BU3p3QnowUEEyY0I4OXkreUFNNWJ2ekM5MVRXUHI2U1lVWW5zK2Nu?=
 =?utf-8?B?enErMHFLVkNta1NpWnJBaXpHQld3Uk13K1JPcVJ4bWlHelJuOVZvSEs3dGpu?=
 =?utf-8?B?UnQ2aUZhZ1VyeWxhZ0VXMm42L0pOemFXaVFxK2JLeEIzKzNKS1hXRkhWWUty?=
 =?utf-8?B?bXhhMkIvU3NZbXRvQnVOV3JKRVRabGlZMGZiUEJPZmFJSDQwS3J6UWtUQVVn?=
 =?utf-8?B?WXhTNjRLVkVGTkUzWTdVa3U2eUs3S1ZKMnRwelNIQWtXMVRUcHBEQUR0NXBP?=
 =?utf-8?B?dTFxRFUzeWZHNzBEeHRpNTBITXVDbTlCZkVZdVJRTnNEbm44TVR5Q0pETkJj?=
 =?utf-8?B?eWMzeXVibjJ5TVBqaFRSN203alhPdFJaQm9DNkdLVXNOQXV0QkFmTU4rWFBO?=
 =?utf-8?B?TFlTbGtqTXE0dnl5Y2RCdTdHZkxCUWpMN2dNU1o5MWRBTnc3UFRSL0ErUFls?=
 =?utf-8?B?aCtGRlMyT0dwKyt1SDJUQlRlNHpteWduTC96VUJPenlPb05GeXZuZ3hOeUU4?=
 =?utf-8?B?SGl2dmZhaW50cExLQUFjMmRwSUxwUEJqcTdHSmYySjRqdlQzQ05lY09Qd2pH?=
 =?utf-8?B?T1B3TXlEWnVpdFBUTXlzYlN2dU5UcnBOSEhBaU1uSzdVeVlkdWZqVklsUzZZ?=
 =?utf-8?B?TzUwTmZoQnBxRGlRMkZGa0ZjNU51VktFMmFmazhYeS9iYzhNcTVVTHo2WHpP?=
 =?utf-8?B?K3dnVXhPZ1Q3bmVCSC8vV3pwdUJzR1VsRHBNOFhDNWlSZnNkRW9Wd1AyR056?=
 =?utf-8?B?ZTN4VnArMTNkSm1FSjhzSXFONyt2Ykc4Wk1oY09jc0RqY1Nxc2M3Y2I3NXNh?=
 =?utf-8?B?dUpFK0gxZlB4RCs3TkFzZ1ZmK0xtVDdpaTd0bkhpUFg4V25NaDEweGZnQTli?=
 =?utf-8?Q?d6RmzWDcFzzbHJm5tKaeQRuuucK6VOIoK4rFBgheSRIYD?=
X-MS-Exchange-AntiSpam-MessageData-1: 727+eE8YnbiB6A==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 715c4671-dd66-4509-9ede-08df4e8a2548
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 02:32:14.9592 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Q1uufIbI40jq0QJRLraYIVDkM3temBP/rpMuiAoG1U7XIn+9ws5OR68NsFpPmOp5WrC8X522F2C3YQ5en100Tw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: EAYPR12MB999157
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

On Mon Nov 30, 2026 at 12:11 AM JST, Alexandre Courbot wrote:
> From: John Hubbard <jhubbard@nvidia.com>
>
> Move the check for retained logs that the GSP never wrote to into a
> helper, so that it stays in one place when buffers are added.
>
> No functional change.
>
> Signed-off-by: John Hubbard <jhubbard@nvidia.com>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> ---
>  drivers/gpu/nova-core/gsp/logbuffer.rs | 9 ++++++++-
>  1 file changed, 8 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/nova-core/gsp/logbuffer.rs b/drivers/gpu/nova-co=
re/gsp/logbuffer.rs
> index 40fb6682d83d..bfc1712ea458 100644
> --- a/drivers/gpu/nova-core/gsp/logbuffer.rs
> +++ b/drivers/gpu/nova-core/gsp/logbuffer.rs
> @@ -175,7 +175,7 @@ fn retain(&self) -> Result {
>              logrm: self.logrm.snapshot()?,
>          };
> =20
> -        if logs.loginit.is_empty() && logs.logintr.is_empty() && logs.lo=
grm.is_empty() {
> +        if logs.is_empty() {
>              return Ok(());
>          }
> =20
> @@ -221,6 +221,13 @@ struct RetainedLogBuffers {
>      logrm: VVec<u8>,
>  }
> =20
> +impl RetainedLogBuffers {
> +    /// Returns `true` if the GSP never wrote to any of the buffers.
> +    fn is_empty(&self) -> bool {
> +        self.loginit.is_empty() && self.logintr.is_empty() && self.logrm=
.is_empty()

optional nit: destructure &self (specifying all fields), e.g.:
```
fn is_empty(&self) -> bool {
    let Self {
        name: _,
        loginit,
        logintr,
        logrm,
    } =3D self;

    loginit.is_empty() && logintr.is_empty() && logrm.is_empty()
}
```

Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
