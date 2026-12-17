Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0DC7606A337
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 01:31:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=MEa7+y3Q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 061D710EF90;
	Thu, 17 Dec 2026 01:31:36 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010041.outbound.protection.outlook.com [52.101.56.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 10AEF10EF79;
 Thu, 17 Dec 2026 01:31:29 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=r2SfGBe9BDhoKY8k75ObnN8fg7p5ZbSltmkewYUCjWUn0lfjZGR2W3jMj9a/Tyav1QOd84rVHOMNNeYoh7yxk9y8EOx07mDvtnkcE5k2UUuoBRkRbf2L9YetmfQSlIs0jKVG2SiJm7TRaKip3exCIV/iDGZb9MjpPe9N7xN8bC5mDDvDsRNiII2NqTt5rOFU96PVXPvECxjA6PUduA16ngCIdk3Ulgy0L+Vbf+dcSx/8YIHpfJ+mdy6kxeSsRwwQiqcrx+cKUjpeowvPV/Krm5MZgWY0QvjTUelORABmPeoLFu/CWy9dV3VxkVtjbvriF5jkaaQxuLHYZ+l7ER07GA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=R076vXAoRFhnNM887k5RNZuNaYkjhOQOUH2NO4+sePo=;
 b=MuMB/ni68FZMWgouf49lrW0FMw/Eusu6lb1BcA75zInJXszrVMzv2FAkHpmQtTziBl4uSi/U1PlyrTZ/UJOCXODBO4CFEeRkU67GkYs7zT5FKNPrkvKjRO/k88pVCZUvNiqknjfm++PaTYrig5r2Xl8GFzcJLhhNYT5mZotebOzAVo8TF54p3EnpNPoITwn2hS/pOPW0DYmk3nZD6r+idl2z3GgtecdY6/47ZByAxIC9qWKXZOqE6kcAxQiwF0aosSg8eXTZNtIIn3uVhHO80xT0IURIvhTphHMbJItkP/GdJ4Dc4YE+BafWyRD5OGF8kiwoNFQ+isVyOlNn9sv8fw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=R076vXAoRFhnNM887k5RNZuNaYkjhOQOUH2NO4+sePo=;
 b=MEa7+y3QweDaWTfOmZ/GfbAkMQUetdqBLxpiQhtToNM/zBq7pti4I8hB6jjktGARXxiAiGtLDKx34NbHF6CSTZcfRrBL6KKl2XJt7uZGUoe/OmBhWE9Vv9STxLlwFS06AtWe7fQTeLPmx52fizD3//5n86riEOb9zLNoee4tWnb7bCVowKAaedORKaKKGXTgs5WyK5f+UK0K/O2w7Q/y5Col/hVAGcW1MoXwSPY5NS/44c/sbslVthryAi3ALH5FRfaJAgW4xhaGQjHAPJH9z58Mvx0IY4c7290gecMfXV1Tr9O6K2rJFpcfWk2q/yEmgiFMfDmtPiPfw1KuUAyDJg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB9322.namprd12.prod.outlook.com (2603:10b6:8:1bd::14)
 by CY5PR12MB6178.namprd12.prod.outlook.com (2603:10b6:930:25::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 17 Dec
 2026 01:31:15 +0000
Received: from DS0PR12MB9322.namprd12.prod.outlook.com
 ([fe80::92a8:28c9:d1f3:babd]) by DS0PR12MB9322.namprd12.prod.outlook.com
 ([fe80::92a8:28c9:d1f3:babd%2]) with mapi id 15.21.0688.013; Thu, 17 Dec 2026
 01:31:15 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 17 Dec 2026 10:31:11 +0900
Message-Id: <DNMMBEUVDOJO.K69GP484AYYX@nvidia.com>
Cc: "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>, "Eliot Courtney"
 <ecourtney@nvidia.com>, "Zhi Wang" <zhiw@nvidia.com>, "Alok Kumar"
 <alkumar@nvidia.com>, <nova-gpu@lists.linux.dev>,
 <dri-devel@lists.freedesktop.org>, <rust-for-linux@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, "dri-devel"
 <dri-devel-bounces@lists.freedesktop.org>
Subject: Re: [PATCH v3 12/18] gpu: nova-core: gsp: drain the message queue
 while waiting for GSP suspend
From: "Eliot Courtney" <ecourtney@nvidia.com>
To: "Alexandre Courbot" <acourbot@nvidia.com>, "Danilo Krummrich"
 <dakr@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Miguel Ojeda"
 <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>, "Gary Guo"
 <gary@garyguo.net>, =?utf-8?q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, "Benno Lossin" <lossin@kernel.org>, "Andreas
 Hindborg" <a.hindborg@kernel.org>, "Trevor Gross" <tmgross@umich.edu>,
 "Daniel Almeida" <daniel.almeida@collabora.com>, "Tamir Duberstein"
 <tamird@kernel.org>, =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261216-b4-r000-switch-v3-0-613f7bf5ec08@nvidia.com>
 <20261216-b4-r000-switch-v3-12-613f7bf5ec08@nvidia.com>
In-Reply-To: <20261216-b4-r000-switch-v3-12-613f7bf5ec08@nvidia.com>
X-ClientProxiedBy: TY4PR01CA0017.jpnprd01.prod.outlook.com
 (2603:1096:405:2bf::14) To DS0PR12MB9322.namprd12.prod.outlook.com
 (2603:10b6:8:1bd::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB9322:EE_|CY5PR12MB6178:EE_
X-MS-Office365-Filtering-Correlation-Id: 8f13b3b9-c297-41cf-7756-08df5bdd70da
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|10070799003|23010399003|376014|7416014|366016|11063799006|4143699003|5023799004|921020|22082099003|18002099003|56012099006|261028144727099003|261022105027099003|261102123227099003|261021121427099003|261022075727099003|261026140227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: aHkqGA19vl3D+HixNiKtla1+ONsoM9sz3JMnLyvu16gKHIC4IMUO7r+7VL7iCajwxDE7lklPq1HQRjw2CLyti2HJ7JfQB4qVLF/bZ5sYZHiP7CUsGs/vSZ+iPXV4YzNiX+bkYEJ/aAsvHoUym3Ym8feU4OCR63CE5oET1qp0wdJ/1IkVxiOEAQopbHTmD7gKVThfco6vLGs1XB5kqeZ5rw5ebtQxSOn3bLgp2T7S56lpNzEv5Y1TaN+2nxLyPnAauDekuL5/Me/1RaqN5Mua/F6Sz2+8YmAK4VoEQbXeuwfbsUWmPlbWDWYy7CE5yOj+Hdq2mIGV5fpCUaFwfA/sH3HBls7EVvKTGzZF7Y7QeMM3mY+UMzN45PRyCLSwMJGB4dqdSJ0al7qHbIl2slf4jiV0xBNJ+jHbog1Oi9wljjrYMUHVXVj8cJxypjrZ6ppwq/lj+5WebXNL1VF7PrZK/xKqkIBUoauKwHzdkHxMn6opVtLWtjSbtZrJn0fz9danUX/BME8w1WouOLnALJZ6EJ9Avi4BmL4nUsr4gjCtkqr7iUx7H3uDqTvSsXYHcHdtywsKuPzCbqbMNU9OZ8nRxXsRn0184DeJfcXzqrqnKwK2GMde9kyTOjHYBsX/qLZ8qjaZizmJS94Ney3CrTmlfN4C6tvHbc7KdH5W2UdyL9+jQLWoUXNsCUB0smbtYZ/J1vLJ8ueY/RGqWDKPLSwAyg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB9322.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(10070799003)(23010399003)(376014)(7416014)(366016)(11063799006)(4143699003)(5023799004)(921020)(22082099003)(18002099003)(56012099006)(261028144727099003)(261022105027099003)(261102123227099003)(261021121427099003)(261022075727099003)(261026140227099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ak9ycUhERERmVjdrTFZFcGxWbloydXU0OS9YTndtdnVqM1UzTUhQM0FPNExo?=
 =?utf-8?B?cC9KT2dENmtmbDVDb0cyVWdEemhaZTZVS2tBR296WHlwWDlSL2MzaG81SUYr?=
 =?utf-8?B?RUFwc3BPak0zbjI2amZYbkxrUmIvT3RhNWRWSXdwVkRrTVJGaStBWGx0R3FD?=
 =?utf-8?B?enMzand2YUpMWkhzV0ViYUlSRDNnTG9yRVZwRVZpdTRQbGFFcFBkMnh0Zm1r?=
 =?utf-8?B?MjYyMEV2VEovYWdhdldrQXFuRktabytnV296M1lRNTZyS2VvNVJZeEptek1J?=
 =?utf-8?B?SUJWdkd0NEVSb1pac0tZdHNjU0dvQTFXcVdGb2dxSytiSnB4dkI5YjllY0VC?=
 =?utf-8?B?cWdhWjRDLzIyYThxTnQxcWJUM2YvakhVTFZyVm5VbVpOVGNINGhaT3NlS091?=
 =?utf-8?B?Z2ZrSC9vcEhNK2JvY0didFltK1owa0xia2lMV3kzN05LcWkrSHZIeW5tWFA2?=
 =?utf-8?B?UXM1Y2dWK25JbDJDZE9GQldwK0lBbWpWOElBU0ptK0VFQ3dCc0VNSy9qM3FX?=
 =?utf-8?B?NGI5bzQ1eUxjdDU1Sk5SYTd0L0cvLy9UTmt6b0FnQ3F4bE9pNjI2VVFOVnFh?=
 =?utf-8?B?Vlh2aVpyVEVSSHNtT3pHQmxWdEt0ZUZobFRPWElwNElBRkVkQTN5eGJOZUFQ?=
 =?utf-8?B?TEdOeDN1bVRuTG1sUzBWUVZkalNWaVJmNEh6WUZpcm5wZzdaYktVdUVaU2F2?=
 =?utf-8?B?cmkwOTVidGRDYVl6Z1BrVUE2L3E2SVpvY211YmNOZkJudUtJRXo4TGJEQUp4?=
 =?utf-8?B?S1V6V0E5YjFNQStoL2hYMjczNnMvVVB2dzEyQ203V1U5N2RnQkl0Y0ZIY20z?=
 =?utf-8?B?Y0xLUHFBUEJkbDRzUXhlcEh4QWtkNHM0c0FBcVBiN2l0YUFSUmlFdllMNi9G?=
 =?utf-8?B?Z0pGbjBCZk9HWFBzM0xOVWw5SUhXTEVXNmoza0hiaUZqUk5TdEw4T2NrQTVU?=
 =?utf-8?B?VDdkWVFxTllPNVg0VUV5Rnh2ZmRibFd1RmI0WUlHa0xKNHJNT256K2pTZ2hq?=
 =?utf-8?B?K1drckpSdjB1WUpMYnE1UGtpSWFSK2VSRkp1R3lFWE5zR0dsRTlDWmJZTGxo?=
 =?utf-8?B?L0NNYnY2dmtnbjc2c2MrcHBBVlBQQlBmUVFEWlJWejFlQWRVbHllUkFWN0RY?=
 =?utf-8?B?a0R4ZkgzQ1RFc3J1d244UERBcmhYdWtWeWFtUUdLQ3VVRURXSUlVS3c3RDBq?=
 =?utf-8?B?a1h6VDJzNm5vdG5WcG10eFJ4Ty8xeTdSc1IzTHhTZUVpb0h0OVpnT1NrSEpE?=
 =?utf-8?B?RzN1Sy9PblNPSWlBcU5MbjlkWDNhbUNXM09zSUhXRjkxZVA3RUJra0sxdzhw?=
 =?utf-8?B?TzJIb3YyOTlsKzdRU3EzalRONGVZaEJzUklwYlRzd05jclZuL0xrakJma2hH?=
 =?utf-8?B?QnRKc29nbHBWQWcxQlp1SndleW1mdFZnSnArbXZ5Y3laVzFCWmwrblBrMlR4?=
 =?utf-8?B?aG4xSEdHc2U3bTROWkFTVG1mQ2Zrd01tV3IyYU9IVHBQaGlVbEdHYmk5OC9n?=
 =?utf-8?B?TlNHYmVndWNNZkM3U21TK0FtNWx2V0xsbjRoa0dqaWF2UGJmampoQjlKeVp1?=
 =?utf-8?B?dTdIWWFEeDl0bmU3UnZiQlpiTTVCNzhBejdxRHFXc0liQmhSTDNKMk9yeGl3?=
 =?utf-8?B?RTJqcnZaVVRrTU1OTUx3bkF6YURYMDFLamlBc3FKcmNGZnBBMS9uMithdGh0?=
 =?utf-8?B?bFBnZkVHcnl2UUNnMFVXbWtSTENEWFg0b29uM0owTmVNc1h5dmVVb1J6YXdN?=
 =?utf-8?B?TTFsUm95ai9ERFViY1ZVbldIY3FDVGVOWmRCNTFncWhBaDFyYmxsVUoyUWF0?=
 =?utf-8?B?ekVVNmJ0VE00QnVxaEo5d3h1bHl5VFRCdU9HQjU0VHQwUUFqZEh4emxLbEVk?=
 =?utf-8?B?bVN3ZnhQem4xL1hWb0hpQlI5WnU3VmpDeGgyV1VHdThJdUdCQlorRGxSYnBW?=
 =?utf-8?B?a3hhZHc0LzdOS3hiSXN5QzZnbVVNM1daenQ2WjRURzkzUFozT2JUL0hwcmJy?=
 =?utf-8?B?Vk8ycSt4MjNsTnhZRDZkb2I1eDhpRG80RE0rejZTbnd1R3BjQWJxSUFtL1Yr?=
 =?utf-8?B?SU9HUFRHZFhOMFVaU3c5VmtuMTVoR2puK2FPODgzVEdTL1hZUW45MkZsZlZL?=
 =?utf-8?B?YVI0VjZWVGk1RkVobFhaKytiQjlZZUJrNUY4U3dJRC9aUVlDMCtBTHhYeEc2?=
 =?utf-8?B?MFNFcGQ4aTVkNU13dHlKY2JOYWxIRzc2Wkhxa2FrYi9rYThYajVRMW9NRlRV?=
 =?utf-8?B?NGVYYWZOYkgwbUNjVGhCd1RkM09sdEl6YkVNMlgxdFFTZFlMZ1JVdzFrTmQz?=
 =?utf-8?B?dFdBb1A3bDJtcUg0bEc1d3NMdXJyRW9zd1pGNFRVd1FNOTd1MjZYUCtlTzBC?=
 =?utf-8?Q?7zoMIQHsROc9JB3PH6p+N8gD58G3EfW6/mP+X1N2ryD1z?=
X-MS-Exchange-AntiSpam-MessageData-1: 3JuSj0kntSAnFQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8f13b3b9-c297-41cf-7756-08df5bdd70da
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB9322.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 01:31:15.1689 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +4reM2qdYXJ0NYRVONgLDVx+t6DgEKK5oxuU0oy7n1kFgLylsCV3PMispDifEzEO8fa4EtBJntfkSFV5TCn+uw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6178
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed Dec 16, 2026 at 11:28 AM JST, Alexandre Courbot wrote:
> From: John Hubbard <jhubbard@nvidia.com>
>
> Unlike r570's UnloadingGuestDriver RPC, which GSP-RM answers only once
> it is ready to suspend, r000's GSP_SUSPEND command has no reply, and
> GSP-RM posts messages while tearing down. Because the GSP event
> interrupt is already unregistered before unload(), nothing drains the
> queue during the wait for the RISC-V core to suspend.
>
> Drain the message queue on each poll iteration of shutdown_gsp(). On
> r570, drain() returns immediately when no message is pending and
> consumes any trailing events posted after the UnloadingGuestDriver
> reply.
>
> Signed-off-by: John Hubbard <jhubbard@nvidia.com>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> ---

Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>

