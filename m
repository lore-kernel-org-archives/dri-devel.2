Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFFB5606A684
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 16:40:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=aF9F3X0y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 21A4710E07A;
	Mon, 30 Nov 2026 16:40:39 +0000 (UTC)
Received: from CWXP265CU008.outbound.protection.outlook.com
 (mail-ukwestazon11020087.outbound.protection.outlook.com [52.101.195.87])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BE98F10E07A
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 16:40:32 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Gm/nxWXcwIOB6C5qvixCh6OrgAbyJHv34iAfUbTJ3qdTIJnBlRdPRimwMlu5rDtwF1JbjTaf67S/eM5GxBun5oDC5SUgv9szmrT6+q+3j1U0s3WPs4n/JPJNfOd+3gAOosiFJ5XjWPqr4YWhyUZjei23yWn3fySstLCd9Dny2iIGkCpIL6A9odr/O4z2R0qULybyDgO7A7WYUafkeDDnA8K+xHVbwbpolRgo+B2+E3i1WmnG9wABVbCan2v9ItewXVkiqJTxv4FD6ceE76adTbenNfKYj9VCf4knRVW5xTxHFN5VftrMzy3M1bY2ZIijIYZDdw9cKaz02j9Tr+iqnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZagO5eMrFUCY2lm1xB/8e12PSS8NDe1hWt9tud/Pwpc=;
 b=AJXBArfnrKrAnge2HpD8+o3J+/vYN8klsBhhgefhu+mAzR8mT54ZbZ70Li+Pqx/v2Q1VwzNC5dBj+oXTY0KFBNfJ9iJ19T3+PlAiW9WiXog11Q36uRVto0ZOn4JkY8qQCOA+8AASuqrKsRPbmwKR3tJoEKAYP4tRcgwYxxkdDAaYqW+9Ghjf595n5YTv7SvkZFWh+kYNvDKNye+THs2h8ezKYPaR4WmAna/IV/RorC3NJWE/6FY49/C8Xt1Cx0tGv65S/cMo5mHUozkJ4hETLRSHnS0zm/vHQ4tcOXlktClatbT9LzeOzn4VtbHSSzwY1Rr8gMoGTVyM0e00g/yA8w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZagO5eMrFUCY2lm1xB/8e12PSS8NDe1hWt9tud/Pwpc=;
 b=aF9F3X0ygeCIGWnLNln3ylaGFH0XCJctjlhlSIPk9zEQ3b/2mCZKnzT3S1oRoL2IukM6ZuwRKV0+UtTQC1HK+TGG6DzNo8Q+aY5Ve5Q1N0QcaTFERaahGUljMvglv49t032OvbuQnt8TU/0oTGl48j9Fa5IBG86FiaUh7Cttw4o=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by LO0P265MB2652.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:14c::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 16:40:28 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 16:40:26 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 16:40:16 +0000
Message-Id: <DN8P072XLL9K.1CC7EEJZSBI34@garyguo.net>
Cc: "John Hubbard" <jhubbard@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>,
 "Eliot Courtney" <ecourtney@nvidia.com>, "Zhi Wang" <zhiw@nvidia.com>,
 <rust-for-linux@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <nova-gpu@lists.linux.dev>, <dri-devel@lists.freedesktop.org>,
 <linux-pci@vger.kernel.org>
Subject: Re: [PATCH v2 2/3] rust: pci: return a bitfield type for dev_id
From: "Gary Guo" <gary@garyguo.net>
To: "Alexandre Courbot" <acourbot@nvidia.com>, "Yury Norov"
 <yury.norov@gmail.com>, "Miguel Ojeda" <ojeda@kernel.org>, "Boqun Feng"
 <boqun@kernel.org>, "Gary Guo" <gary@garyguo.net>,
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, "Benno Lossin"
 <lossin@kernel.org>, "Andreas Hindborg" <a.hindborg@kernel.org>, "Alice
 Ryhl" <aliceryhl@google.com>, "Trevor Gross" <tmgross@umich.edu>, "Danilo
 Krummrich" <dakr@kernel.org>, "Daniel Almeida"
 <daniel.almeida@collabora.com>, "Tamir Duberstein" <tamird@kernel.org>,
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Bjorn Helgaas"
 <bhelgaas@google.com>, =?utf-8?q?Krzysztof_Wilczy=C5=84ski?=
 <kwilczynski@kernel.org>, "Alistair Popple" <apopple@nvidia.com>
X-Mailer: aerc 0.22.0
References: <20261130-nova-gsp-dbd-v2-0-63473d4c2bce@nvidia.com>
 <20261130-nova-gsp-dbd-v2-2-63473d4c2bce@nvidia.com>
In-Reply-To: <20261130-nova-gsp-dbd-v2-2-63473d4c2bce@nvidia.com>
X-ClientProxiedBy: DO2P289CA0004.QATP289.PROD.OUTLOOK.COM
 (2603:1096:790:6::10) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:400:1cb::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|LO0P265MB2652:EE_
X-MS-Office365-Filtering-Correlation-Id: 07693607-dd50-4850-aa6e-08df4f00a32d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|10070799003|7416014|376014|921020|10067099003|56012099006|261102123227099003|261021121427099003|261021123027099003|261009223027099003|18002099003|22082099003|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info: SH7K3IiXX8bKhctX1hKHxK5Bk5rtE4Y5BoL93m6F2ObK55Lst7DyZr4mXD3Sa8UsiyIGkH073w7OEACgla1QVgj0yOBuTSroGBPRE0FOiDfJVCKT5Wn/jFVKdRo1tgQxf/JRPQGxJd62YidvW6pxx2XWKSDTILKuTdvS0SP353NEDfNr34DPAEk4Orv6qnoO6Slbyy9aNdyX7BmNM7ubYgGgQATpbQcE0QjTkGBi99VP1gJH5MR+7T5AnfOZR3yXUKJ64SSs0muL2Imu/04o45xwW2UmqqpepbvMUSVy77C/GnFuLNBSzUFAla0jhJl4br2WgPYvyr6GdnYiLl2KKTLVZAW1dW9QcxXm+FCH0sfsAcF6CcXanv+pXOsfZcZKRjJoc7mZLPkgK6i1LuMu3prFnIwBGiBAURhnS7slgbcvih+mR2+tOlE/K9hyWLAdxNggkz35JKhIKJ0JuYiws0UWDCneNYxeZceIJ2KnMYl/SLiUxcNJEJXsV2YBIrtIhmQtHIaP/jyirhUcG2u1mtFyBFUygyGN/2VC9V3vzpiz+KkYbZzwTDJULDWkPhaShEbN31AE9el/Sn13l5xldD+Z9it9zb3TzilxmrXacS5nytH5PYI5rrg5cSghcBzyveTcGfYYa39fVb7j0pxXn8Wsq2eX98axff5FZ9WlXA/V/r9KpyraysRQ5QzXeeQThsxF12tO/iaPlG7SKIX3HA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(10070799003)(7416014)(376014)(921020)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261021123027099003)(261009223027099003)(18002099003)(22082099003)(4143699003)(3023799007);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UVFkV0RNNkRlYmtic1N0cmJ3bG4waElWZzFlaW55YWl2RlhYM3Vtem00N1M4?=
 =?utf-8?B?UTZuK3AxK05iMjRtWkVyOU9JemZnaEdUWWFXb1gzK0JWSUpNdlFVbWtBcFcy?=
 =?utf-8?B?QWVmQUlBYStKZnNIS1FLVWlRek5wNjdlTDFoeVR4M2lENE93VFRFUlJqaGNx?=
 =?utf-8?B?a0VjeTVjZjJ4YlNjNStFRGY2UVlwS3ZrMzZSeFdsVVVjdDlYWE5zYWRJR2Uv?=
 =?utf-8?B?UlpyQjVHSjFjVTF4emxUa29DN0t3VHpCSEo1bzhadUNrdzlrLzFndUJJQzhj?=
 =?utf-8?B?T29HWFl2OUpLdzFHVUpwOE5RRTFEd2dsSzRqOTZkMWhQRHFyUGFaL2RkOVo2?=
 =?utf-8?B?OFNjSXZ4aTN3SzB2YTBPamcrdlRvSXg1Z3JCRis3bWFJTGNWcU1XdFVUZ1VX?=
 =?utf-8?B?N0F5UFYyd3RFYzYxTktiOXIzUnNWaWdzTEtFaVJQREhaMXpiaFF6R3V6MXl5?=
 =?utf-8?B?cVAyMUZmWEtrUUtxVVNWK2hXVXNaNnhJQ3ZUMWVhemNyWXQ2KzJCZThsNlB2?=
 =?utf-8?B?RHVDQ1JYQXVuQ3B5Rm52UVJYRWNSN293b0t6bTdTSlJGWlRDMElOZXBTM2VC?=
 =?utf-8?B?cFJGckV0WFlleU9UdkhzNnIvK3dmd1RrSjJCaExoMVVTRHE2d0xuOWtHVVlI?=
 =?utf-8?B?UklUbUdGb0JKRFJTS2xhT082bElRMnE3MjRiRm5jSk14aExzSFBScTAyaDIr?=
 =?utf-8?B?enRxUjBrbE1kajZ6RHkxVDVRTTIzdmc0SHpmSFlRVGsrV0ZOWUx2OHBlbGp3?=
 =?utf-8?B?NnNVSFV0dFloWkcvbCtIdnV1Vm96blhPVjJZT011Q3ZkMElRcXZBbldnRWNn?=
 =?utf-8?B?OUtxWkQyMzdiazRmZlhSVXE0S0l6T1ZMdFZLU3Y0NU82dSs2Z1B4eUpnZ0Yx?=
 =?utf-8?B?UXlkUnNTWEVQMkhRZTVBZDNuRkllSG1iTzVnZlZkV0tPMUVkbi9KRTBRNkty?=
 =?utf-8?B?M1BGSG16clJuMVNXSFVJaDM3Mmdsb0o0c2F4MDIrMFhBdVN1ak1VZUNzczJt?=
 =?utf-8?B?VGFxTFpZS0RYQmVZUUhBR1pQTGdEVTRqbGhoamY4T2dDZ0IyUDZYUUVsOU5P?=
 =?utf-8?B?ZkRrUDd2bDdtcVBSY0VGQ0ZoK2hMa1o1RHluKzlUZmpFZlNrZkxXYVF3eDIv?=
 =?utf-8?B?cVQ3SllvYTBVcWpLcWtwREluRzZNU0M0c3RBaDNyS0o2NkxmRUN5blo4d0tT?=
 =?utf-8?B?bkt5YUVqeUJxakw5LythME5RaWQwRzd4ZXphd05ibVU4WVkrcE41RWpNNjlq?=
 =?utf-8?B?WlRzZHRoRFBVYjllT3dtVlhyKzM0UmR4S3JyQStwZVQ5N2c3akxEeGZINDVD?=
 =?utf-8?B?dGdDQ1pDV1pUN0FPeld3cEtHT281aURBTUVJcTFyMHRPK0cvV1RUWjZETDlT?=
 =?utf-8?B?V3FtVnMzWElNNHlLUW9nNWkyYXRVcW9kUXgwMVpoMDdqMjNubjRVZE5pKzEv?=
 =?utf-8?B?R2FVd3d5OGZlZFNjTE9kVnJ3R3h3M0dnbnRyRzZ5WUFObVNGTUVYL2xLZ01U?=
 =?utf-8?B?NTV5NHZIT0luWjgzZEIyQWFycGZoN2FvNHRhTnJ6RmV0cmVWSVpjWXFkU1VH?=
 =?utf-8?B?NmJOOGxlUlRRbGxKRWhreXJVQXBhNzc3SDBYZTY2ZmVnbGhEQ0w2cmxwcW9U?=
 =?utf-8?B?RFFWZFhtSXdHVFFGdTA1VDk5TmMvN0pTbTJ0N2ZEKzlRY0dNaUM1NzFZNXZY?=
 =?utf-8?B?SDJLcHRENlgvaDVtS3VyZ1JMbGFlUDF2U29ranBOdFRvYTlqdUFuR1VHNkU2?=
 =?utf-8?B?a0daOHlPZTlBN21Fei9xVWN6V0orYzFTR3lGRWk1QjUzRnowMlV5dUk2RmJw?=
 =?utf-8?B?bEVtZGx6Rnd5Z1gxNWo1cEFmakdMZkVRVFB1d3dFRm9QRWQyRm95R3pRZzkw?=
 =?utf-8?B?bDBTNGpxbUVzd2F5REJLMkpyc3ZkaWRHaWd0V3RHYWU4THQ0YXpjZmw2aldS?=
 =?utf-8?B?TGZwaHJUN1Z0c0U1dUNLc1lpbW1tYVNFKzBOKy9lM0VkQWNveGFrVS9uTEpw?=
 =?utf-8?B?RlNwVkFzVTlMbnB5UExVaDRBT2UrbXVNOWJEUnUwcTdxMnRDdTljU1dIZTBL?=
 =?utf-8?B?TU5Sb1NZRnRBMFp6ak5OdU41OUpvNlM5LysvbGNwcWF3MVNBWFNHNkQ0R2tV?=
 =?utf-8?B?T1FaSWlKbWlwNGo0QlBoU1JYczI4cVRtWFBMYzJQVEw2UHkwRklRRFFGWTB4?=
 =?utf-8?B?QTB0Z0lPVzNQR25pblRSM2wvcy9zT3I5YTJOY21PK2tqYmxydzNIM1FJbEZI?=
 =?utf-8?B?NHpTVjNlbzZRdDNQT3lGVzhwYWE5UjYvbjd1S0lrZDlycXhZNUJLUDdDbXVV?=
 =?utf-8?B?Nm5ZVnhqVE51SDlrcjh0S3hjWWUyZzRHcEVPZGRROEhWbnIrRkh6QT09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: 07693607-dd50-4850-aa6e-08df4f00a32d
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 16:40:26.8223 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jKc6/yIpFqCgOZwilDvDi7BXuKOJBU4d+10rVo/ti/OTeJahGiw3hBJoIkdZQ8167hi9duGk+2D0sn46Rwvjkg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LO0P265MB2652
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Nov 30, 2026 at 1:59 PM GMT, Alexandre Courbot wrote:
> The return type of `dev_id` has a well-defined bit layout encoding
> the bus, device and function IDs of the PCI device. Add a `Bdf` bitfield
> defining that layout and make `dev_id` return it so users can benefit
> from it and are not tempted to define their own BDF type.
>=20
> Also update the current two users of `dev_id`.
>=20
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> Acked-by: Danilo Krummrich <dakr@kernel.org>

Reviewed-by: Gary Guo <gary@garyguo.net>

> ---
>  drivers/gpu/nova-core/gsp/fw/commands.rs |  2 +-
>  rust/kernel/pci.rs                       | 34 ++++++++++++++++++++++++++=
++++--
>  samples/rust/rust_driver_sriov/pf.rs     |  2 +-
>  3 files changed, 34 insertions(+), 4 deletions(-)

