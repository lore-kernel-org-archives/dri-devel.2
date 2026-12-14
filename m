Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3D1B606A329
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 01:05:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=abGxESDR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 05ECC10E551;
	Mon, 14 Dec 2026 01:05:08 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010032.outbound.protection.outlook.com [52.101.46.32])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B0A7D10E551;
 Mon, 14 Dec 2026 01:05:01 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HSCJBu1YQEXJtcN0BuP+JEAv7vxAfMv/lwcV97qnM0oG5lVNtgWf9DbY6DKqVD5AqehS1wwEpPpir7LAt+5rb+xwyOrWyeq6cvj4FKZ/EXb83ug94Zw0r0HW6p2jnBOo5fJoD3CzHMOFZK3eSMqZCNaV0XNCK/JeqkMFw8O/59kOhd+65ly3jwOhNVmiBqBSUsnTX4hjUU0sOoVWW9HMudXsGwjEC4iYEhPLKY6oL/a9DDdHW3ahvP6+zDPkcVR4uAa3ei18KTk+rIjcrYgGQP7lTrj+nCkJ0jrqL25cZGbYN/lu0zXDcv/Wtzh+S5pCsDFqYZYgOA5Z7ycMRPaItw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mX/L/9NIa5VXnsd2MTPpCozFTXu1oGvUI1kBxhPtUfk=;
 b=CwUUzyT+9bUsomXBzVyJ1F2p3opdq9Mt38qWm7ycsR4QHTzAgaOPFpfg9O2zX48Y0v8aA9JgPjR17MdyzWuVvlhHNOlSq1B9wnLXHL2bKnL0uotFp1G2mz53a1kODBc0AgT+XhZC90FKtFtMldgsk1sT9q6vDWJa485F4CaTBfjGB6r8Hg2f99UU+WOJy5xsdkDP1fwm9LcQAqcwH1qovHf+23dAxszQqv+SFtJZJy6Ymi1ztXIyPVQp7EajzcUmKtw+BSYi7nTGUC6px2Y2YCi9aqryyc1IHlMHLt5UQnO/4NZpKst3s/O8X1zqO0Rm2RN5TpmP2JCfYEOK5H/N2A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mX/L/9NIa5VXnsd2MTPpCozFTXu1oGvUI1kBxhPtUfk=;
 b=abGxESDRt4hR0uo/mhD1YtORgjDiQu/7OKFNNkMCOvvMcoENuAOS8VPGpBzEUl3Vb7yM11stKPrM3C4LfgWT4luYCTmuylisqL9ac6Ya1Hpa6XnTzfBTb7C+BVPrSgMfE/WQyCxqhOd3blLx91u6YSi/QWK+BNK2l2uXqizNCik/mNpsf2r3NOwpKAKBwE2MMGQL3Z/HgQQSWjD3nnFSrqRSU5ssvjRu/Y0SGkASijeIkZLsp51C5WPS97OPu0R5YOc4LFrvPdFxLGBye+2Fg5QUoaGgdsqRZMwVja1nNdNaNzB9piC8Abz923BSBPkt9GH0yWdr1Uwda581GusWzQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB9322.namprd12.prod.outlook.com (2603:10b6:8:1bd::14)
 by MN2PR12MB4126.namprd12.prod.outlook.com (2603:10b6:208:199::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 01:04:55 +0000
Received: from DS0PR12MB9322.namprd12.prod.outlook.com
 ([fe80::92a8:28c9:d1f3:babd]) by DS0PR12MB9322.namprd12.prod.outlook.com
 ([fe80::92a8:28c9:d1f3:babd%2]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 01:04:54 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 14 Dec 2026 10:04:51 +0900
Message-Id: <DNK1VLZBLKK5.2A8V0NS13Z0RD@nvidia.com>
Cc: "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>, "Eliot Courtney"
 <ecourtney@nvidia.com>, "Zhi Wang" <zhiw@nvidia.com>, "Alok Kumar"
 <alkumar@nvidia.com>, <nova-gpu@lists.linux.dev>,
 <dri-devel@lists.freedesktop.org>, <rust-for-linux@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, "dri-devel"
 <dri-devel-bounces@lists.freedesktop.org>
Subject: Re: [PATCH v2 02/17] gpu: nova-core: sbuffer: add len and
 flush_into_kvvec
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
References: <20261211-b4-r000-switch-v2-0-0b869dcbefec@nvidia.com>
 <20261211-b4-r000-switch-v2-2-0b869dcbefec@nvidia.com>
In-Reply-To: <20261211-b4-r000-switch-v2-2-0b869dcbefec@nvidia.com>
X-ClientProxiedBy: TY4PR01CA0002.jpnprd01.prod.outlook.com
 (2603:1096:405:26e::19) To DS0PR12MB9322.namprd12.prod.outlook.com
 (2603:10b6:8:1bd::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB9322:EE_|MN2PR12MB4126:EE_
X-MS-Office365-Filtering-Correlation-Id: 211d4c54-2f3c-4bf4-0019-08df597e4398
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|376014|1800799024|10070799003|366016|23010399003|22082099003|18002099003|921020|10067099003|56012099006|261102123227099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261009223027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: GdDXXkSjxO+plXGQ+7uvQf/6OUh95PvABDzLfp6CFmRCgfps9u9a6w0HSp/9DfxuXUxkIKjTQpNna5m6TNQiku5bub5l9v2P/RaPGcSRO9y/TNLLSjIf26URZcPj/BHecLT9vRRtZb73w+RBzID36cUYBPfA5QIHBA41fEa4h0RqlWlw6G1De524kxmTspR32XUIUtARZVimeEqBMTzp0LomYUagBEC5OcwM6zYrMxKugYZIE+7wZd8AyoStF8Tw7NdskS3M9Xk2dDlUXeS29hPuwPVuIIjnAn9HjYJ2rvmxbjpUy6ESQ8zPL9wDk7XkCGZb/LJXdl/V32mjziH1a308YRO3pM8AkSl6ysi/Cx7MHZ3JBVmrncg9o9JLK3DopNjcj+Mdgii87fNUuvAQmVLvO/cAQ5UgZcTo18ZkTT6FDByvfqdQnl2JG3fNLYVNyb2lPK7AMKnC3lSTAqeVHnOj7MgAn3EzklcWc+JtVVs4t0icjbAaR/oIUhxPKwdgcNzd6kd8CASz96qQKzwuU27UT5H1LsEf1vG5lH0jWZEfEhC/mAUMpOFkm/GpXLA5Fcl0QH4SUBqjiHRtFP9Qc2KR/I11WsA0L++GYJkJfR4jDqzPBPPtGWgVOJk9Aiv4NxIhnORhA/QR9YT/oasUpHcrLB9XHDgWyAXtHFEO7uDof/zG4J6NqjCQ227MdtBAwBzJqazjlO3NQIGf4+JK5A==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB9322.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(1800799024)(10070799003)(366016)(23010399003)(22082099003)(18002099003)(921020)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261009223027099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UVZ0Z2hIbUhCeDE0OVlucmU4aTg5NUt2V0FhUFFrZkUrbXduSEF6UklMUms3?=
 =?utf-8?B?RTFCbmpRZGt0R1l2TGRHUmxnaW1VZ2ttVStVaHlXa3lobTNMT3RZV0ZxcjIw?=
 =?utf-8?B?blVLbnJoaEZJd1BzZTM1bVh4MHlEdGpJL1dyWlhnVFI5N0wxenpETllLT053?=
 =?utf-8?B?NWtPY090Sk9NTFlUaWtwY1lYZzNUU0ZMUFhvcTJ5Wm9uUHFza29UMk5ZdDBy?=
 =?utf-8?B?eEtmNGwwaDlrUDg4elpTYkIrdU9YbTA5NUxybkh0bUw1Ny9qYUJMeVE3d1hk?=
 =?utf-8?B?ek5qMDgya2JhbDF2cHplQlFLWG1aUVBKRG4wODh5SzlsV1h3RFIveUZoOElq?=
 =?utf-8?B?NWFjMlpMeE8wWDQ0M25SeGRsOHUwMXlHbGpkNFVCWGwxUEttWmY3Wm5GY053?=
 =?utf-8?B?dStkR1BhVnJscG1URkd3VjZ4RnEyNmVLWmQrVnBxUHpVdFNIVXZ3a2VYdFkv?=
 =?utf-8?B?QS9GTE1WSDRkejdSYytkY0tKMiszMXZvZ2l4Qyt4c0NVQ2hlekF5VU1NVzJV?=
 =?utf-8?B?bHVwcTlPUzhFSWFzakVFRmV6ZDIzM1BjajJ2ZitTdVpJQnBnYlBiSW1UdEVn?=
 =?utf-8?B?TWVGRDAwR3dJaFVQZkx4SFM0anpkNkdZZ3l5cHRrcHp3VXhycDkveGJvc1Zz?=
 =?utf-8?B?NUQvVzZWOWsrZk13em40M2gyaDg0YXNyRkEyNDlpSTVxOFNaZzhxMlNpaEIy?=
 =?utf-8?B?dzQ3Z0JiTENyVXVJNVJTWmlWNDB2aWl5SHZOcVM3dVVNb3A1RzRHWXk2WDZH?=
 =?utf-8?B?MFJKMitheTF4U1RxZ1EzbldGbGxDbENQNTNySHZiZjAwOFpIaHByQnZjZXBk?=
 =?utf-8?B?OHVoeUJSYWFMWkRGdG5Rd09UNGNFUC9ZWEV6bklOZEFBSEw5ekdwN0ZUVjdF?=
 =?utf-8?B?WCtvbGVMa0xSQ1p4QVZNZlhjZldpNkluQXNzQlh0Mm1oRHN4QnBQTEN5T0tm?=
 =?utf-8?B?R2ZpTFZNQzBUa1dZNEdUbFphNUgraGM3YXRJNFlzeENyVklxWlh5MTVvM1F4?=
 =?utf-8?B?YmlGUEd0ZE5XN3VZWFQwT1VlWjZDdW9VVE4rSXdWa3JOcjVBa1F0MitJTlN6?=
 =?utf-8?B?QlVlT1FGK1pZZVZZa0VFNmU5VzN0dGMzWnNQdVhHUGlabHlwbkRZSTFRRnlm?=
 =?utf-8?B?Q2JpRTlEaGR6ZlpqSWVsZGVmVUFQYjlJSTAyMzd6bnVxMG93dk9FUTVlZloz?=
 =?utf-8?B?QkNDR3JxUEVOU3hkZ0JFdEViWnJhWHhDcnJUNnB6UXl3Y1NBblNtblRuWUxR?=
 =?utf-8?B?SzhjQWYvNjdtd1RFYldWbjRFem9OcFlMVURva2xnRis4TGk0ZDk5QlpjT0Mz?=
 =?utf-8?B?VVhveUxzWEhJcDFBVkRMRlU5M0Yxc0ZJQk0xMVE2b2VZZk0wcXRTdDd2Zjg1?=
 =?utf-8?B?UVhoaGlYcXBBNUNZczFhRGJaamJaWWw4YWFrR0hLY3hZZzlEVTcxM1QvRjVq?=
 =?utf-8?B?OXFXd1V0V0xkenBsdmpVZ2pXaFlGcG5wMVZxdFV2YXVvNEp1NFVaRVVTZ0dl?=
 =?utf-8?B?clBLYkdBekxDWXJna3ovWStBTWZWUk13NHhxK2RjRFZPeFBaNzZZb2VsaUo4?=
 =?utf-8?B?OHlWR0hRYWpjYWxjZGVYNmpBV0cxN29lei9ScTJWTHZJNlNKMWpTSFo3QWpK?=
 =?utf-8?B?R0ZWUEZGaEhFWmxrRUxxRTJ1TDVWRzFZMHY0TVE2alM0NksveGxNWnlENWF6?=
 =?utf-8?B?UDByWU1ycTZ5bXo3dHMvS1M0WklrUXJzTitUeU5KQkNZczZ3cjJjNlR1Smhw?=
 =?utf-8?B?QXpMVERqSWZNVHJPOXNmY1ZvRXRWeFdSeXVLWTVxRk40L3RGdTkvT0hjU0tI?=
 =?utf-8?B?YU1FUnRCZnRBLytNL1VVZWFaR2pUUE1vcHRVSHFUbDVxMWY0RXZEQkxUTHNa?=
 =?utf-8?B?RmtrN3d0RHNqUll1WFJZNTBodGRpbWFqS2pHd3JSZ2c3THZXd2hpdE5DU3RZ?=
 =?utf-8?B?TGl1b0hNNkxtTWR2cU42ZjJsQmp3K0QvRDh5TGlwVnFhcUtYTGxudXd3aWhB?=
 =?utf-8?B?bGovNkRXMGE1Rlh3V1AralhHTXJ2MXkxdHM0djRhblc2cGF4SlhzdHVWZ05n?=
 =?utf-8?B?cHExTThiYUovc2E3TDhmQ3BwaWpuV0k3V1dBeXJPOUlDRFVyZFF1VUhKdUM3?=
 =?utf-8?B?a2d0VmFHaVBDaXJFSUxRWnBrQnp5R0kxVnA0bVVwL3pMc1lJSjY1QnFPejJ3?=
 =?utf-8?B?aTd0QXN2ejNuZ0dlYWdoK1NDRUdxUDhYS2VpRDZ1VVdyQjJRVDNvQXpyYW1O?=
 =?utf-8?B?dHh0YW1ERkdhMm1ES2JPT1RMYWxtYzIycmxaZi9RdFhuS1VWTXhyQzNnU2lC?=
 =?utf-8?B?MzhCTWtnWVg4WENSVXVqWFU5dUIyTDJvT3ZYUzNYRXhobTRERS9KSjduRWVy?=
 =?utf-8?Q?Hu5P9x/s6a33+VDLzlwcpMpn/TDyCca4g+c/3YDAZ150F?=
X-MS-Exchange-AntiSpam-MessageData-1: ZONWuj3F0dfvqA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 211d4c54-2f3c-4bf4-0019-08df597e4398
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB9322.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 01:04:54.7131 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /jGV6+o+8a5F3cPoHOC7vwXN/vLd45P7gQCJfDPJJ1VJ/p3ys5PGuOAU8cPKX+fgvtytka0+KVw4QG7EczTfjQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4126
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri Dec 11, 2026 at 3:09 PM JST, Alexandre Courbot wrote:
> NVKV replies carried in GMC messages are decoded from contiguous `&[u64]`
> buffers, whereas the command queue hands payloads to readers as a
> discontiguous `SBufferIter`.
>
> Add `SBufferIter::len` and `SBufferIter::flush_into_kvvec` for iterators
> of cloneable readers so callers can easily flush a non-contiguous byte
> buffer into a single preallocated `KVVec<T>`.
>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> ---
>  drivers/gpu/nova-core/sbuffer.rs | 38 ++++++++++++++++++++++++++++++++++=
++++
>  1 file changed, 38 insertions(+)
>
> diff --git a/drivers/gpu/nova-core/sbuffer.rs b/drivers/gpu/nova-core/sbu=
ffer.rs
> index b8c01104c255..fdcda7b886de 100644
> --- a/drivers/gpu/nova-core/sbuffer.rs
> +++ b/drivers/gpu/nova-core/sbuffer.rs
> @@ -178,6 +178,44 @@ pub(crate) fn flush_into_kvec(&mut self, flags: kern=
el::alloc::Flags) -> Result<
>      }
>  }
> =20
> +impl<'a, I> SBufferIter<I>
> +where
> +    I: Iterator<Item =3D &'a [u8]> + Clone,
> +{
> +    /// Returns the number of remaining bytes in this buffer.
> +    #[expect(dead_code)]

This unfortunately looks busted on at least rustc 1.85.0, 1.94.1, and
1.96.1. Either change to allow or move to the impl block I think.
Otherwise,

Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
