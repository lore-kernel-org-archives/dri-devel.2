Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19245606A33A
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 01:16:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=GPaBpJxU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6AA071126F2;
	Thu,  3 Dec 2026 01:16:33 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011034.outbound.protection.outlook.com [52.101.52.34])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 33F7A1126F2
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 01:16:27 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ia/c6Pnacu38rroreqN/9wDFmF4KBJTxar5m6lzbYLb/sJA7l2ZCXSRl+GWZN5f9E28jkvt7TDopvJvJqG+6qfy1+qbROBnNQQPQj9lJ8RNXGx35iuxC3GFHgdWtZu2RbbKc3M89T3aGEmVDqMXV81H5MIILExZ9a3+1fTB5WtAwKHl9XMT/WxROeOjYlPchVOBsKvSV+CoU7sOMfMhIPfkAQixStaOWOfzIQo0ZVs40eEGQC5RPiAeoeo37e8cVNKPFvtSWk4cjS+JcWqCVxdZHEgCkJabmNEM2I0yUlPj9NbMlGP+fT/ASpZfITmykYYvr3bzj4CEDogyJanz+zg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cWfUnc/uFviQnyI5CdijdXmpf1oufLyDXXgh4QIkxfc=;
 b=ZVYVQ5k6h+nzs/LrVJkKpCCfuRZf4AAWdVW2hPOkXZ/QILi7W0QEzxenvMKhwyMlsVgAZP4UwskJI8ISe9FHENUCMUdytFYu8IuUiHqvjm7J4Zg9ED9hiiEvbWMZIHqe0CG2D0Z4TTjDEKtpTYUWRS0pDNik91Aassynz4nzbDTT6HhFpkTuVEATqw3Ww8/j2qgny+Dxtra2dNHHDT3qNtjB4Z6KW9DfjIgHIocwg8J6d4BnCGlehwG45+XYcdY5kAYcF74KC0/8Es9YJtYFXgqCmSC1+WuQzc9ldQHDyo7/+YUQ2DS/3jqjakTYUR9NzR3qMaLnHQaWdYhQrgM9Iw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cWfUnc/uFviQnyI5CdijdXmpf1oufLyDXXgh4QIkxfc=;
 b=GPaBpJxUfE1YGx338cTAZWgST1Zyn6I0MnZAPSZKResq6NRGFoQyJ8H+PuxLMPDk9Tw3R6yPgJ//v8iPLn5uH7+95PX2mZgNSb4oiuTNraSIw/lX/z+UvXLerVzWZGPgytem1uMUoAMD3STtOd5HbJRX3RA0yImLVEunFv8GTuWwgWEQNmN92Cwc5EgJ0TEhDNQjmuiFIriAd4aprgRKMrYXuSQjFlbEjn8ehYGEyXpQYwIxs/TwNOrneZ3eGbzlfC0QVSPtksByhiK39Cc1t/q7bRX7SRUKBFCT2Y43pNU8bU3cpDHcfBvfEwvHtevTAEA/lsesGNs/QdDPKkf76A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SN6PR12MB2814.namprd12.prod.outlook.com (2603:10b6:805:72::33)
 by SA1PR12MB8697.namprd12.prod.outlook.com (2603:10b6:806:385::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 01:16:21 +0000
Received: from SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59]) by SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59%6]) with mapi id 15.21.0662.012; Thu, 3 Dec 2026
 01:16:21 +0000
Date: Wed, 2 Dec 2026 20:16:19 -0500
From: Yury Norov <ynorov@nvidia.com>
To: Alexandre Courbot <acourbot@nvidia.com>
Cc: Yury Norov <yury.norov@gmail.com>, Miguel Ojeda <ojeda@kernel.org>,
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
 =?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>,
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
 Danilo Krummrich <dakr@kernel.org>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>,
 Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Bjorn Helgaas <bhelgaas@google.com>,
 Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
 Alistair Popple <apopple@nvidia.com>,
 John Hubbard <jhubbard@nvidia.com>, Timur Tabi <ttabi@nvidia.com>,
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>,
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org,
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org,
 linux-pci@vger.kernel.org
Subject: Re: [PATCH v3 1/3] rust: bitfield: add missing doccomments for
 associated constants
Message-ID: <axDC4zo-17hGEbj7@yury>
References: <20261201-nova-gsp-dbd-v3-0-3ec5deeaed2e@nvidia.com>
 <20261201-nova-gsp-dbd-v3-1-3ec5deeaed2e@nvidia.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201-nova-gsp-dbd-v3-1-3ec5deeaed2e@nvidia.com>
X-ClientProxiedBy: LV3P220CA0059.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:408:2c1::10) To SN6PR12MB2814.namprd12.prod.outlook.com
 (2603:10b6:805:72::33)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN6PR12MB2814:EE_|SA1PR12MB8697:EE_
X-MS-Office365-Filtering-Correlation-Id: 313d4c90-0035-414e-15c3-08df50db0a1e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|10070799003|376014|7416014|6133799003|18002099003|22082099003|261021135927099003|56012099006|11063799006|4143699003|261026121527099003|261102123227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: 31Q/aPHQZC1Urt4sFuJg6j7XLiieanQsFOrgUoWro/DXot0tOoXI/2WINj3yVNR7VLwl7qsg/O8S0vkaVm6b0KIsIBy6pm7Rs7IrfeFEAfw5VC4/lOyrKXiYmKKb1WcH6ue+bKrCD2kpRaamj4uhc6QSmYIgOSfi3pXPIV0nEVg5SlMhbjcsJoYO8lDSu5EN/f/z+l/TqX8bSsz/oOBr1Xtr7yWHIsAtstP34bdXTkXqF97ntxSDqMG6RiIIBLEfNQHdZCYy1NvRKggc9nRzKHPvksfmI4kgLjA9WUnSzvKdU8vcOnZpzkNW/4y35YfAYz2xKIJ3HbfcrqiMQBfQAyysBRG2xaIalJQ3P61mV88OcLMtfMlS6fvgwb6LT/NnILEAA9BmcJT+e37b2Lpl8qtjHgZl+YD6hUdp56fsdKp0Mlxpz3vRm7DvJyGP/sJK4h5hs+Qo8CoDamDf6PfCcsUV5V/hQWFVk2tTiFiw/5kA36B1iTbqswZm6nREGp6eEwrQwNmXP8hJ5m6ceGThnU5Niqb1SWsSTwWUvGZHy/diYaJ5507wsob2Ia8+o1AdxXbQkVushMz/37mUv3fAg7QCikMaYjwxKP4ERJ4V35VdIe+hKWXC2D0IrDsgj6WksV9ZBbF2AsLKxWZq/TDnfT6L4D+nJo87UxolrktRDjo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN6PR12MB2814.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(10070799003)(376014)(7416014)(6133799003)(18002099003)(22082099003)(261021135927099003)(56012099006)(11063799006)(4143699003)(261026121527099003)(261102123227099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?stbR5iGTPkTxbp6inC0KvOPnoP0XWmA3HABKb63sCWqKYpNqqC7RhgYBSkCy?=
 =?us-ascii?Q?bkBlB9RZbdUAscsq9fi1l0ABwxviiFBB7sy1vOOxDc7NT77iUl9JidV6lki/?=
 =?us-ascii?Q?G07JothqRQgdlNGom3K6bfHKqnMwnXPML/1nY1cqDYKjZbWeBYxZ3J32NOOI?=
 =?us-ascii?Q?5klXCWBUg/MufyVDYE7o4Uqx+DDgyZoG9pzEpeuc0MSqOWYEGUuqLGefibVr?=
 =?us-ascii?Q?kOiZVYr3awSusVMVDbeeRcsXxWiRkk2rwHt/M7eOn+QekcUwaaqc2WBJd/Ze?=
 =?us-ascii?Q?DqpxY6KfdpodR8QY+g7ueJiXgY9DX5n+c4yguFkeUJyt6UIgF1Ou4Tijl85N?=
 =?us-ascii?Q?NSMjSt3deFOuJoqJgEMWC54mbwpWrdB24i6QIc7a4pmgsyKkuIotaHrh5GAs?=
 =?us-ascii?Q?MNCcNezhttkrRzvBPidPXa7YZ5bcJtsUAGSfMLBGQ+CbttBZzResJErpmVcj?=
 =?us-ascii?Q?U8JQEfVfbAsU5/DEEuF8mlBvWoPHzA0kugki1PCIZ4dcP28jFwy28EOVso0p?=
 =?us-ascii?Q?glj6oWGckH/qYoKJPa1Reah/4cLGCdWN4FdfEhoIcZg1+Org1vAtIJzutOI4?=
 =?us-ascii?Q?KpP47w3vuTK7nJ8MesC3B5DRVc8S7XYvmRIklrEfGoxqPpM3Nwz9pIIvTIyK?=
 =?us-ascii?Q?j++VoXIIIJpIWxTn72XaFTfBvZaXzjDgm4nm1DatbIxYndP6zxoSqjM4M77D?=
 =?us-ascii?Q?TpVht4pbjqeyDyHRuf2mSJm9Dcz+yKYiyaOo/OC5wLzKMEKR3lYS+Zevq8gm?=
 =?us-ascii?Q?wFA4xHg1JMbh5DM44ZGCRClDtrPBVp8cL7QrMkvDvQbqcz6D6z9LAej/tY37?=
 =?us-ascii?Q?5MOmBZHxhxAZtfiX6Fe3iIppcoOZU/al2+Gtd6pGjum8pKXovnclY7PcNP4n?=
 =?us-ascii?Q?/T8JMp3qIQOVecp8uHd4U7i88Xqjh62kKkx3P5maJh9aaTPD727YKcY0v37j?=
 =?us-ascii?Q?VGzbbMsY9LDGTQ2dUzcBnftq6hGoWarlYvJJIq3p2fF/jApBD7nychK/VYyC?=
 =?us-ascii?Q?5p1WDzXpT4Sahn9ukN6W6p7/Ntzgr9/hvjdm+MgP9AOOMjUFqP1oW5CNDqmd?=
 =?us-ascii?Q?mU14Qs9xS+Yu0E2ITRJ8GJl5SY4wbNvuxqzgCWAOVvW+yOewg51R46tfl3Gq?=
 =?us-ascii?Q?rp45L5a+K31Pu1cTOTT4WzChXDH7AHnCA4lQsc2ZedEF9Z3XSbknNThB9N3F?=
 =?us-ascii?Q?OqvGpzWjtDjdpP5K5GQdHxQSovqalZewNVUZPZhndJwTTUSKFmOGvqcwScHX?=
 =?us-ascii?Q?NlTKqR5aGBX+h5b1lMMsR4KhO9mlcRCapezzlJk3PMXbibbGsWW/hZaM1XzT?=
 =?us-ascii?Q?iIXSapCuTUfaZPrVTthou5t5nGEEbfzRapRsTu9YShfTgbIpASAPHoWYCoiB?=
 =?us-ascii?Q?vnBO2P3k47SqvDXlLaHNl3N8lEonhrcic452cD0IMJiWvvR4sNQDRwzOrjAC?=
 =?us-ascii?Q?aIBYWrcJiNn2irHNQRbI9Gynsoq8h0fvGE51miI7PqxCmGbL5qGg3Fwppy0M?=
 =?us-ascii?Q?HDK0zujnD4KfLRZM/r+W+JBuCdwkRmhJPIzekqcsw9y2+rkEGFh2GzsCYEWQ?=
 =?us-ascii?Q?GiNojXUBNfOTABjgRcShwmPsxrun3hcKbYgIY0wiZ7zC4b4rItI+hwo55AM0?=
 =?us-ascii?Q?Ha3jgVhpHxwS5MJkGGWoDKkVp8bpDqCVpX/HvOljLSTADFj5Sn0C8PQ5XQof?=
 =?us-ascii?Q?Rcs/JUagYht0/er/Ra0ynpF88C0F5sOCPFoN4tmO4G8W+nHKJD2pE9U6qdgz?=
 =?us-ascii?Q?0A+wMPMMqfiYWuXEXF5/kqGV0H4k0L1IiVawbCd8YPs8lVCFi3Hy?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 313d4c90-0035-414e-15c3-08df50db0a1e
X-MS-Exchange-CrossTenant-AuthSource: SN6PR12MB2814.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 01:16:21.3070 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: koKgjyuuqqxazS3EIlawndoKwQJDo++6X37hKfYbO94NwCoZWKMbjqV6NHDsXDviT2T0hlx9FRT5V8uCBALg/w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB8697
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

On Tue, Dec 01, 2026 at 04:16:19PM +0900, Alexandre Courbot wrote:
> The associated constants describing the range, mask and shift of each
> field do not carry any doccomment. This triggers the `missing_docs` lint
> on bitfields declared with `pub` visibility.
> 
> Add a simple doccomment to get rid of that warning.
> 
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
> Reviewed-by: Gary Guo <gary@garyguo.net>
> Reviewed-by: Danilo Krummrich <dakr@kernel.org>

Would be nice to have before and after examples in this sort of
patches. Other than that,

Acked-by: Yury Norov <ynorov@nvidia.com>

> ---
>  rust/kernel/bitfield.rs | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/rust/kernel/bitfield.rs b/rust/kernel/bitfield.rs
> index 8d7d78175336..22b1575c177c 100644
> --- a/rust/kernel/bitfield.rs
> +++ b/rust/kernel/bitfield.rs
> @@ -386,9 +386,12 @@ impl $name {
>          @private_field_accessors $vis:vis $name:ident $storage:ty : $hi:tt:$lo:tt $field:ident
>      ) => {
>          ::kernel::macros::paste!(
> +        #[doc = concat!("Bit range of the `", stringify!($field), "` field.")]
>          $vis const [<$field:upper _RANGE>]: ::core::ops::RangeInclusive<u8> = $lo..=$hi;
> +        #[doc = concat!("Bit mask of the `", stringify!($field), "` field.")]
>          $vis const [<$field:upper _MASK>]: $storage =
>              ((((1 << $hi) - 1) << 1) + 1) - ((1 << $lo) - 1);
> +        #[doc = concat!("Bit shift of the `", stringify!($field), "` field.")]
>          $vis const [<$field:upper _SHIFT>]: u32 = $lo;
>          );
>  
> 
> -- 
> 2.56.1
