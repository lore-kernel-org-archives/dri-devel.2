Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A307F606A31F
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 03:55:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=pWXXCM9n
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F25A810E26C;
	Mon,  7 Dec 2026 03:55:32 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011011.outbound.protection.outlook.com [52.101.52.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9339610E26C;
 Mon,  7 Dec 2026 03:55:26 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EUzVXO2ALcJQWWhfoH0vpaAch4/C9KvX4QJnmQGu5+4Z+tmF9NnGsirIZF6awHpt82xfxaD2G+Ju+eH1KNyqw+1SYNp51ApRDKF2boZ7CH2Fe4YB7RcLNB59JZgisPUpEV7phzFNADnvzPA27eGOHxkEjKVyFJWqi5Qx85ogTtB5QgCMBjGP4Dsk7umArqNjx1DeTu33TULQCrm0IxEukLRt60PlaBMvdH4UBd9uVdt9pARXFyhz+AHtCL0AXc5gTOlcDOk21T5XrVgKsf4OpJpdxsMaC9CPnNYDqmpU21Zj1FF1DkX+Vb805AwYYuvSKtKiMiw4AIF2wY0gxiEibA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OvyNphRIk2y++NXBtER+iucG4kQV04JTB+ERC7+/DRY=;
 b=N9+jOi9LLg6chVzMiSQdaJDIdHpgr2gab1T/Q3FLuNdO4YNA9gKLC35HB10VJInIdSFT0kfJhm9kRgg8CIXb18YyEYPCnA/wOzr7WsONR8ED9MIxW5+NMeM9cSDFg2bySJ7PjpEHoFr6T6MT6pcpiJ8DxkTM2iSQHp0gKsGDUdIbu+72sUOXVSPThsgFliB2voq5dUVGRWnXdIzsibePxj+NZkB23yuuuvh5/hlW2EzY4aSKNbZ12NRc2DkbD4wM1tJ466pTBWgtHTD8IyHbolivtSX4+DRrn/FNgYWwxji20mSm//HUt4zMaZ929vHy9fpBC6Arbd7qtg1K7UbCrQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OvyNphRIk2y++NXBtER+iucG4kQV04JTB+ERC7+/DRY=;
 b=pWXXCM9n4l/WPvnowKLxF1Bj9rEJFR69h68Gy9yee4FORmUu5vJJcK1XRaIL/iYrGNH/dyH+i4MpZ8gf9HGqnjB10sVqUjdHrURuq48H0O/uxdIkWASDw50/fgm963OKOE/rC8eKHPZu+L4McYa2T7ARQyRa9nv0fmMK8wf9icjnV59c14YX7QPVe7kaAfQzphJ3wjz9c0m3CwQdPYF8Kz9VTHmm0tn9hROfNk6q5A9mqxdj8JCqAkShStXJrHX8WKsEc8g9WeWtr7PQqYp64YBjY+cregqnuSV1+irwYoluPt8KnN/AyWoWuWSBnKV/zeU/cLJqivcNr+BuFix2dQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 CH2PR12MB9544.namprd12.prod.outlook.com (2603:10b6:610:280::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Mon, 7 Dec
 2026 03:55:15 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 03:55:15 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 12:55:11 +0900
Message-Id: <DNE747TCNQRZ.16ZVHEZFW18W@nvidia.com>
Cc: "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>, "Eliot Courtney"
 <ecourtney@nvidia.com>, "Zhi Wang" <zhiw@nvidia.com>,
 <nova-gpu@lists.linux.dev>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, <rust-for-linux@vger.kernel.org>,
 "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
Subject: Re: [PATCH 3/5] gpu: nova-core: gsp: cmdq: reject GMC messages with
 inconsistent lengths
From: "Eliot Courtney" <ecourtney@nvidia.com>
To: "Alexandre Courbot" <acourbot@nvidia.com>, "Danilo Krummrich"
 <dakr@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Benno Lossin"
 <lossin@kernel.org>, "Gary Guo" <gary@garyguo.net>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261204-r000-followups-v1-0-17164ae87e31@nvidia.com>
 <20261204-r000-followups-v1-3-17164ae87e31@nvidia.com>
In-Reply-To: <20261204-r000-followups-v1-3-17164ae87e31@nvidia.com>
X-ClientProxiedBy: TY4PR01CA0051.jpnprd01.prod.outlook.com
 (2603:1096:405:372::19) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|CH2PR12MB9544:EE_
X-MS-Office365-Filtering-Correlation-Id: 6db16b7a-c81d-4fcb-1b57-08df5415e6ca
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|23010399003|366016|10070799003|1800799024|11063799006|4143699003|261009223027099003|22082099003|18002099003|56012099006|261026121527099003|261102123227099003|10067099003|261022105027099003|261021121427099003|261026140227099003|261028144727099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: +SnvBJ+Kx/HnOYa8Zw4QYafWQ95rgGsSFoIcSL3kQEGJjQ4rZzlqqnLkXegDaP3EbTNvJzd/fPmjRD86UEQL+T3aXn4HmBqWlN79oAL8EsCMtix/OY9cg2rlnxpj3+fohIFELq2/H8x7W4f6nrmk5PxhzRkGm4L+xdd5JYGfQvlyi3+Ekb2nK6Mbk28Rc07iqPyzSciZ2NxpTA6UbbG8JmyszRWkzNLmFbw7gRknAjz3f2Qkn83ZiVMbVP+s91PjL5RQFi2u+HFT+M4iRnDO4wHZonymFubw0hY7CaoTfVOXXj+Z6HkXsmUsOr6VtE1MjjsuIMwOrUbghF/HeQ5+5dESXNKZd+SbV1jPIfi49e+mNm5WoVTWpyCHm/rY3dFAzjQIQfOFtmGW1JdXd8Om2I3FA0jtcRBYzrUZZbS97Xb7liD6DTCzVREzabGAx94YDEt7+b46cpmAdi5c+vrf+PEYV7pGZg/oi2a2j63UdRoKtLRczGG+PlW8azyaYI9lhdVhLIH36Wdtsh3zIyO6CYE4Quvt7guIcM8RSMqOX8UyQVt51ouK2TU8ySOiHHVKVEOp9A5+BeF65JrgOCw38S0Bfa9SnvG+ekFc5Umnc3m6Uw5KjV7slbwhb/yi07Jkwmd0xhln5QDPPTIGosk/0VdfvfjyWx1O/Wyc9TG6BE8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(23010399003)(366016)(10070799003)(1800799024)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(56012099006)(261026121527099003)(261102123227099003)(10067099003)(261022105027099003)(261021121427099003)(261026140227099003)(261028144727099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?a2lERkhTbS93R0k3NVROYXJjbEhheDVmcHJkRlBFcHVFa1VrVHFYdDRhNnds?=
 =?utf-8?B?Z2lRcnBoWnZSWkxDNXY5cDF0endnWXNuUERqaERxQmhWYmJ1R3JuT3IyRTRI?=
 =?utf-8?B?eG1qcWNYeUJQS3IwTW9HYlM2by9JYk1saXUwWjdnK3JhY1dUQlN3dDhGWGtO?=
 =?utf-8?B?eGJyRGtBazlLL2UrUm1DK1NuenoyQVNoUUJMZzYvQVMvd2owY0RkN0Q4WE8r?=
 =?utf-8?B?RWQreFlKcDVPc3QrYStZYWc2ZGs5Qkc3eW1tT29UNGxlWHpXWkFnb3huSmQ0?=
 =?utf-8?B?b2Z0Z0YvVEZ6cUo1OUZZTjAzQm9tM0xRWXFQQnJFaG42ZG4rSVUwUkh1N3Fm?=
 =?utf-8?B?Q3RzM00zaDNHS3JkQ1hIREgvaGMrZnJid2ZXeEhacGpNS1JCa2FLR3hOOWpL?=
 =?utf-8?B?dGYxQmE2dm43SXBNem1QL3hDVWVHRG94cDhLcVdpVWo3cGFaTW00MUE0RlI1?=
 =?utf-8?B?VGdUWkNEd2psWTZlTzkvN2djdzJaSzFPZFVBbzlKR1B1MU82b2ppTTBCWk44?=
 =?utf-8?B?TnYra0ErZU9iU2ZkbjlXeE5MRW9BRlhISEU4RitpWEVjbnhJZVA2TndpQnVY?=
 =?utf-8?B?WmNmNXM4MFd1ZGtuSWprUHl1YTB1bVpFcTgwWG9YTWw0dE12U24zMXFqSjZY?=
 =?utf-8?B?MHpYd1o4UTBqNlV0UVNIeWNYVVNPZ0JrcVVLYmE5TXEvSHNDZUphMkZwajk0?=
 =?utf-8?B?ZzB4emNSa0ZabDl1Y3JkNTN4OHoxWFNLd2lCS05nRjE3N2FJTEJtaEZXcllS?=
 =?utf-8?B?VWRGQmFnaGFVQjFjRlJzeitRelU5SVN1QUhVKzNVWWNyc0hqOTNPRkhBY3VN?=
 =?utf-8?B?Vm0zbHlSVGZrd25EWGl5dVVub284RVhyQllCMDBUYmZlbGI0TjFzcUIweGl6?=
 =?utf-8?B?WEllYUtHSFh1OEVSa3JUSU9zQ1FBcnh3eWVudTN0TUJEbW54S2s5a3dlbzBT?=
 =?utf-8?B?dkRJdkh1YkdmVHpMV3dLZVM2WG4yTUtuVTJsSHh6R0hYZzZaK3QrSzg2aUVN?=
 =?utf-8?B?bEF3THpZSFA4TFlPZ2loWjVKS2haczJhNzkzZWg3TFVzV2pBQmEzSUtGd044?=
 =?utf-8?B?aXpCdkxYT3dDZW51ZWpLRXZ5ZTFzQmZKempFN25xMm1EU2JFa3BUbEFFWG5M?=
 =?utf-8?B?T3RRT29xNXA2NnpxWHFGTzhLbnZzbE80d1A4L1hNTEZId2FPZW5CSS9mTXJG?=
 =?utf-8?B?cGxkQWJ6Nm1WOHZuSTU4bTU2RFVuSlhnYWEyZ3M4REdWeCtSYjhkUjg3cEVW?=
 =?utf-8?B?VXVFNHl1TTBnZUsrZG5yKy9aQ0FvejZzaXo3UjBaZm1qSXhHd0dYRDk0WHZ6?=
 =?utf-8?B?V1BpRmZPaFhFZUMrdGE2ZXk0cWMwT3N0cmFVVzhQemw2Rk1QYVpqYWpuby9O?=
 =?utf-8?B?UEZ5M1ZSeE9zUFNNVmhlL1hNeHpUZVo0RFBqSXpuK25DUlJqeldYYk85VHZQ?=
 =?utf-8?B?eEIwYk9sRzJONTRWblphdnFTYjBwZGtHUS82NkhwekJVZUNZdmxFS3VTRmFL?=
 =?utf-8?B?V2ZrZ0F5VnRWNVNQME1sdERpaVN4RklEVVlqaC8wbHMxMDFJQUZTQ05sWVB2?=
 =?utf-8?B?QnV1enVlWTRiL1gyWjBnMzFmK1F3eWJQRnIwVnBmZTR6ck9NMWhycXZFSEo2?=
 =?utf-8?B?Ymlrbm5mbHRST2lEcDZZK0hSb1lSOW5tOUJPVlFDUkdRc1Fjd0dkNlc0RzZS?=
 =?utf-8?B?NEcrSkR3UG1aeFhjdGJSTFROa1ZaS1dxZVJ5NHZzU1RVanFkbmdxMEF0dGZX?=
 =?utf-8?B?eTMrZVo2bzFrbDFLUExJVHNCV0lGVThsZS8xRkpIVHZSTjc5SjRFNXlUM2Rw?=
 =?utf-8?B?dVp3cjRGRU82OEtmQmo0T0hDQ0NDK2VIRmk2K1M0eEVjd0xCMjJDSCtaSVRF?=
 =?utf-8?B?dmRUTzJxQldDekZ6VkVlSjN0V2UvVlhsTlhkRUtkUGxGNDlGbjFudjdidm1M?=
 =?utf-8?B?QWZkbEhuMUpUOFhmekNsT3A3U2VJUWtvbUZKbnZFeEE3UjljMytTQ3hsTDIv?=
 =?utf-8?B?WFZ4czRVRFRwNDdaSGlHdk1ZMjJ4bUtYbm9oa01DTzV0T0dhVitQUW43TlN5?=
 =?utf-8?B?R2s3KzdaQUN5TDdmQ2tpMUlVN3BhTy9Fd2ZUSVoxU2Z4N1Vuemw1b0dvOEtx?=
 =?utf-8?B?akZMR0Vsd2EzVDVNbjdVVnZoWUJJY0VMS0dtKzd1VWV5Q1JWTE1JRnRkMTlM?=
 =?utf-8?B?Nzc0Q201NDRsdmlWNFBiVWNtV3V3K0lBVk1sTEFLVlc3WDg4T2tVRzVwNDhr?=
 =?utf-8?B?QlpNR1hlbXIvL3hSOGtwQnd4TkcwZWs3aS92bzBnd1Q4WWVTUWc2ajh2aXpI?=
 =?utf-8?B?T1BtaXN1NVdhVWxpckNzU0kyd09xYkVoSmFKazdhK3FuQ2V5RmloWUtMelZa?=
 =?utf-8?Q?k69epL9voSzk1zAShB7OQduVFgiOZQ65Enbnm2rejpVxp?=
X-MS-Exchange-AntiSpam-MessageData-1: t3ClVIVX6TuiNw==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6db16b7a-c81d-4fcb-1b57-08df5415e6ca
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 03:55:15.4539 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Pc8NidGqJV+OMjXdAm7mOC7EYqVC4dRL2xIPQ7pPBPFitbaJ8Ph+DOtWbMByt+22h25iQepEPQ//YAO0e8btWA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB9544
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri Dec 4, 2026 at 1:16 PM JST, Alexandre Courbot wrote:
> From: John Hubbard <jhubbard@nvidia.com>
>
> GSP-RM writes the payload length of a GMC message twice, in the queue
> element header and in the GMC API header. The driver currently only
> fails when the element is too short for the payload length in the GMC
> API header.
>
> The two lengths must be equal, so fail with EIO when they differ.
>
> Signed-off-by: John Hubbard <jhubbard@nvidia.com>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> ---
>  drivers/gpu/nova-core/gsp/cmdq/gmc.rs | 22 +++++++++++++++++-----
>  1 file changed, 17 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/gpu/nova-core/gsp/cmdq/gmc.rs b/drivers/gpu/nova-cor=
e/gsp/cmdq/gmc.rs
> index 0ddd319e15b7..6565a8fb0e96 100644
> --- a/drivers/gpu/nova-core/gsp/cmdq/gmc.rs
> +++ b/drivers/gpu/nova-core/gsp/cmdq/gmc.rs
> @@ -204,13 +204,12 @@ pub(crate) struct GmcMessage<'a> {
>  }
> =20
>  impl<'a> GmcMessage<'a> {
> -    /// Validates the GMC layer of `element` and returns its GMC API hea=
der and its contents trimmed
> -    /// down to the GMC payload.
> +    /// Validates the GMC layer of `element` and returns its GMC API hea=
der and its contents.
>      ///
>      /// # Errors
>      ///
> -    /// - `EIO` if the element is shorter than the GMC API header, or th=
an the payload length
> -    ///   advertised by the GMC API header.
> +    /// - `EIO` if the element is shorter than the GMC API header, or if=
 the GMC API header and
> +    ///   queue element header advertise different payload lengths.
>      pub(super) fn parse(dev: &device::Device, element: GspMessage<'a>) -=
> Result<GmcMessage<'a>> {
>          static_assert!(
>              size_of::<QueueElementHeader>() + size_of::<GmcApiHeader>() =
<=3D GSP_PAGE_SIZE
> @@ -235,9 +234,22 @@ pub(super) fn parse(dev: &device::Device, element: G=
spMessage<'a>) -> Result<Gmc
>              payload_size,
>          );
> =20
> +        // GSP-RM writes both lengths from the same payload, so a differ=
ence means that one of the
> +        // two headers is corrupt, and the driver cannot know which.
> +        let contents_len =3D slice_1.len() + slice_2.len();
> +        if contents_len !=3D payload_size {
> +            dev_err!(
> +                dev,
> +                "GSP GMC: payload is {} bytes in the queue element heade=
r but {} in the GMC API header\n",
> +                contents_len,
> +                payload_size,
> +            );
> +            return Err(EIO);
> +        }
> +
>          Ok(GmcMessage {
>              header: gmc_header,
> -            contents: super::trim_message_slice((slice_1, slice_2), payl=
oad_size)?,
> +            contents: (slice_1, slice_2),

extremely optional nit: this can be written as if len1 !=3D len2 { .. Err}
else {Ok} instead of using the explicit return. not actually sure if
it's better in this case though.

Either way:

Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>


>          })
>      }
> =20


