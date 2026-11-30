Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74D63606A686
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 13:59:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=lXIKixRo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CE95B10E8C5;
	Mon, 30 Nov 2026 13:59:34 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012062.outbound.protection.outlook.com [52.101.43.62])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2AC1810E8C5
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 13:59:29 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=G2xq7w2wrrJ7eEE4BxKlQqC//xffD2PcWTtbGd6rJLwqy2g5zag3DDXn3UzrsBc1ccF8FIocV21apuIaaqi7K2t7xuX9caQ+D1NgQV67tVKPmG8nszGaW48zRu3lsBR9sQagivamvJqShm3LEOWVViPC40fWYXOf3Xh05X6ywHWBN7mfgQ7YeXQjuAWzgvLqvQMD+VxEhOvV7hX0oDOSUmU24ILQd2Z2KOfuL5wCCNDvCbyyQ/fqRFvKFM1Af0VTv9TNkckwZwSsXCd0cXlsZSryId5UGx1h2xvqVRpd3Zqmo6qp1fQo9+K9KAEnxWYq97Q5YEUHQtwvmhS4EbbjaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=87eUjs2Nc7VcEoLcnt3sJJW1+raPqzWRRvuyjUCaRGw=;
 b=mu0ASANCgppKmF9HJKnwgJE/Q8jaTXgmXOTTXaxMYMdUurx3q8QyAzAGtYVb9SYdNQoOZ96cWYxUgghu8eKmE31roTFmOT+5OrA5w9qbElfRTPA6zGvRTSYfySGJ6msba+bpCdAuRKAtoCs7esbNaafik+SET8StD6BvVZiKoDoofCYcOjVeKTvAF4p47vmlu6ddLdaEEcKArkmNBvXGO0VBFUNAFdXfF8O5rWIZq+R/y1QjFHusD16UEgxYGXt5rpVsGXOVgyqfTODvYsOA+zhLJlD7SQ6ZgFOY1cW3L1zxpWcCUoKXI80D0DM9gfaRtaFPqYQCIm1xVpTU0Trlpw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=87eUjs2Nc7VcEoLcnt3sJJW1+raPqzWRRvuyjUCaRGw=;
 b=lXIKixRommfWse2m5AD4YeJjNWdUJi9cfkaClpMNcNyWCSxERRz0H0+cKu3emHgpGsrTT/gqENB5e0MhaIgNbETczuXXqs9F2h/wHEZitnCb82G/kEW0kpV8gDd/B46EOqwRdFIFzzuqoc1e+hkzIFJs5tjNiSvOFuiX8A13FO48my7ReY0zOzijDjb7UTWXLJY9ZCPox/0YTpVEqCEVU8PxllgCgpBY+gfluEVtStS624k0tBt0aaNK7nAl1f+zfWWLvz2Sw60TIbvdv+vkLWK7PeNBMH3WIre/MEQcXAN7JLi18OdQE9tj7uJ4+4RJB6jTskvkberCbs573zHsGw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by CHBPR12MB790180.namprd12.prod.outlook.com (2603:10b6:610:33d::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 13:59:24 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0662.001; Mon, 30 Nov 2026
 13:59:23 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Subject: [PATCH v2 0/3] gpu: nova-core: gsp: fix the PCI location sent to
 GSP-RM
Date: Mon, 30 Nov 2026 22:59:17 +0900
Message-Id: <20261130-nova-gsp-dbd-v2-0-63473d4c2bce@nvidia.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNQQ6CMBBFr0Jm7Zi2KCgr72FY0HYKY2JLWmw0h
 LsLuHb5kvffnyFRZErQFDNEypw4+BXUoQAzdL4nZLsyKKEqKVWNPuQO+zSi1RZPrrSq0nS9CIJ
 1MkZy/N5z9/bH6aUfZKatsRkDpynEz/6X5eb9SWeJAoXTZ1cbZagqbz6z5e5owhPaZVm+KHu+h
 rsAAAA=
X-Change-ID: 20261127-nova-gsp-dbd-4f3d26be980e
To: Yury Norov <yury.norov@gmail.com>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Alistair Popple <apopple@nvidia.com>
Cc: John Hubbard <jhubbard@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 linux-pci@vger.kernel.org, Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TY6P286CA0018.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:3b9::17) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|CHBPR12MB790180:EE_
X-MS-Office365-Filtering-Correlation-Id: 1672086c-b2e3-457c-bc90-08df4eea238b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|376014|1800799024|10070799003|366016|23010399003|11063799006|6133799003|261009223027099003|18002099003|3023799007|921020|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261102123227099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: OedBJK52CtdiI/6K5dkCWrlgosWxmp8Hd0tVcCa1Y0yubnHK+jEtdKqC7vLQnOXztI66XtajS4eb4Z/IuNqnGNTiXS3MLlO0zcgxqew1/xxemGwTCeKq1K3BJOoDm/q4keJygUM+BJ0RIF0+bC/65C784PBm+umlDghHOJ4ujscktUQJl7+3n9E/hCG28s5c8jdfkQJog0sA5dc9dTcL511nedpRGb4LnsXnmRcfx532kleGsLV0vwEM3m1Wrkib2NXuFnU0z0VxokNLOwmTIrWQocrARnsTeCM7zPcuMo6xBIEOhSCBqHr+MFL803KJ5Tat69HdTVx8EPG5CiaVrLZk3qErpAI7r7ERXN09KnOnFIrfkJAk5zyihZme68/TIBT5K2jDiHLcOWJ0JMaDmfW2dS+/XXKopZd8Mg6VsAdi/OONJhrpGPG3zz068aNxIa/yUU7bzVX4gLWVCpQd1a8lvyd5DiALYc18MNXbKVusYN501s/DFlmt7ScOZnSi9p9cc+/ZMBNzREebeZN8QH2xRqGMPix+L4cEMdG0t9UO8HjthJYwDMn4hMUgCq+idpouyR/YS2c6BFwbcAdx9wfdfeL6QKk3iZaciq0sgVxitjwCedzPskFMmrEQT+flwamWrLw03phibPmmOqsHFPxFTKKBmZ9X4TwfID/oBMr7g2M6+GIYASAMVsXnmXT39rdif7vb0D0s8/l9iL45Eg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(1800799024)(10070799003)(366016)(23010399003)(11063799006)(6133799003)(261009223027099003)(18002099003)(3023799007)(921020)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261102123227099003)(261021121427099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bGtPU1k2cXVTVjBlbFhTUVdFdnA2WEVLV054SHNxMDVBL3h2MWVpY0hUbERl?=
 =?utf-8?B?ZG5NVEJGT09tRTRmVlN3c0t0YlBnOVYwbUFmVmliSTBaTHFFeXh1T1JqL0Fx?=
 =?utf-8?B?SERNVEpDVnhkT283NGVwaXNGUm9Ub3l6UmRkYTdnYmp3Q1R3elFmcjNGakNO?=
 =?utf-8?B?S3huaHNpR0lmL3k0OTJiU0V4MmlNbkcvNm00NlBkNFpvTG1YMVdWL1VHSjFz?=
 =?utf-8?B?WWFybmd5ZWRnaGJjRTN6REpUUExqdzRjTXd6S3NnRGJhOU90cjU2QkJLNUFa?=
 =?utf-8?B?NThKTXZHR0ZiMFl0UDBwMkNyVWhpbHVPbitKenFSNWFCcHJ6T2c4TTQrL2xO?=
 =?utf-8?B?TVBmWkpMUnJMa3pib05rUG0zSUQvT3pnblNCODZzZkE3UlRCSG0vL2ZteExn?=
 =?utf-8?B?dGUwUUNOd2Y5R0psMm1oOUdXeXU4b1ZncFVnaFlXdDV2Vm5icVhuL0VYU1dH?=
 =?utf-8?B?eHZVcExaNUl1NjlmYUk0dXdyY1R3cHJyWm01SXpPODlJMHBkbHFuYUgvMm5Q?=
 =?utf-8?B?SHdXeEVzOGhmaHlUcTUrUzdHdm5KS21SN2FFbTFHSGRZblpCR0g4OHFseDNx?=
 =?utf-8?B?UTVDNjhzWklDSXVEdWF2eGloTXRZby9wZnc1TFhCV2tYN3lJajMrY1k4ZVdh?=
 =?utf-8?B?ZUdRWnFRUWVHOWhJYUdyQTRJUytnMldkcDlmT0s0bFB6TEJabStFQXRTeGtO?=
 =?utf-8?B?bVlaV2gySUc2VjRtckEwTjR4N1Rqdysyc3NOWVBjOXlITTRKVStjaGFNK28y?=
 =?utf-8?B?aDdRNUlYdHFpeXUyajQrSk0wSnpNMzVDeTh3Z3hXZTB5S3Y2MmFETUpTeThk?=
 =?utf-8?B?cnBxRzR4MlpOYU1Nd1JEVnlqbHZTYXF2bkpyWTFiZlZ4ajQ1UVpVWkw4ODBN?=
 =?utf-8?B?VEt5QThaZkNJejcySnlKSXZXYXhTNExuWXoycFZhUmtPb2ZXemEycjJ5SE1i?=
 =?utf-8?B?UFVUMEdsSnA4aklGNStGdHdleDh5SWJyeTQvLzFFdVEyajlESFhFWGlRUWtX?=
 =?utf-8?B?djJzaDdDWkd4b0w1bE9nTm0rSlduNGZIZXBaU2o1WHdzU1pjb1ZteGxrRTc3?=
 =?utf-8?B?WE90bXhmNlJhbk5pTU1XQmIvUG1xeXRtclgyK2xhaUJXMGJXTzZUVGpEeThV?=
 =?utf-8?B?czgra2gxV09lcUVIUjZFVHMzYjdyYkphV0locFdNVzBQR3NGSENLUHgxR0dw?=
 =?utf-8?B?czZvMzJObXhPRTZkRkNTMGQzQVE0Z28wUDRKSzRUNGh3QWhucnh4eCtJRkll?=
 =?utf-8?B?eVdpV0c2bmk5ekFvMWxUeWNTVXMwc01CK1IwejE3TUVTTWF6eVpVVk1Wa29a?=
 =?utf-8?B?cXE3MVdtbUIwVHdoZS9lNjd5UEVUcEhHQmEzcGxHeEV1NXM1Q2s1YU9wM2ts?=
 =?utf-8?B?N05iUW5QSEFCK2dKVXBaQ0pHeTgwTnIxb1dtOE92ZjBYcVU2ZWdtYXRha3hr?=
 =?utf-8?B?cStDU29qK3MxMXRQZGlidGpyZElGOEVFQTY3ZFVsUWxhZkZiKytCVkZ2RlU1?=
 =?utf-8?B?NXNOa3FVYThseWVrcmQzV0Y0QmxBbDNBZWxZSExvektaK0ZNOFRQOGJCOEN0?=
 =?utf-8?B?SlJjajV5Mm45c0dkdlV5NFMwRFpEeHZ5YXJTZGNTUVdNbVZJcmp6WmZSOXFZ?=
 =?utf-8?B?S3dSZ3NraWFVL3ZRRmdUSDRmODdBcGdVRjVobVAvYkJ1YWJvL1d3OVpocjRN?=
 =?utf-8?B?cVpSR3B0ZFRYVW1UZEtXaTVXaHUrSDBnbE9LcjZpSTI3V2lnTWxvSFRDT3h4?=
 =?utf-8?B?b3ZOWlBhYjdUc1ByZlJsVUdnbklTREluWmY2MjF0eHJJUFRtUVNPajF1ZzRT?=
 =?utf-8?B?c0xlaW50V1o3Yk5WczFZd0VpVkFsTXZFOXZ4UWpodmNPK0UxSjRCOEpDMDdo?=
 =?utf-8?B?ZHNpSEorWkxLNzFSQ2daa3hDeVNZd3hTSjhCVTdtQ3YrbzZJWmluWi9Uckxm?=
 =?utf-8?B?b2Z2Qm1JWlhLcEhmOVhlTFZKSUpEb1JrUkpNcHVXdHlpTXJuaExobG02dE9u?=
 =?utf-8?B?bzRUZnNneW1tNkc0WXcvdXVSakpwQmdDaWRSVCsvK2IrRnh1dVRBbkNwK1dU?=
 =?utf-8?B?Z1hMK2U4UjdUYUk5NURwR3JpQ0NNV2NMeUF3em4vOWlXNU9aem9tQms3Uktj?=
 =?utf-8?B?RFZaUFhPNU54SEtpNmNCRHA0QVAvTXByalkycklSMnE1UXlPcGxhVnVZN2t3?=
 =?utf-8?B?U0hmK1Y1ZVErU2RNcEFjakVtM2FoYWZtNUVjK0xZczNiZlQxV2hMOE1Nd24z?=
 =?utf-8?B?RGhUL2VMd01CeEFDRWkxZFk0VHF0dDB2eDlJaU9BS0pOQlVyRmJIUExZZWt4?=
 =?utf-8?B?d0N1SDJNMURTVzk0YktSSFpHQmxrOEw3RlRucnJLdXpzWWY4WGZUZ0JUNG5M?=
 =?utf-8?Q?AXSxnfidcxxYtBSD80TarqqRkgbrAx2azWzgEtdmfsL9J?=
X-MS-Exchange-AntiSpam-MessageData-1: mwoIeCmk0hNB2g==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1672086c-b2e3-457c-bc90-08df4eea238b
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:59:23.7919 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YEI9I9h+PKMmEF2UUMcY5RH5OfXVedN97uX74GjIavDAbOqbKoBfPwnR9+dljEzyMoACRynOxzQ1ilRpFNn2Kg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHBPR12MB790180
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

nova-core sends the PCI device ID of the GPU (bus, device, function)
where GSP-RM expects the layout built by OpenRM's
gpuEncodeDomainBusDevice() (domain, bus, device). Both only match for a
GPU at device 0, function 0 of domain 0. Patch 3 fixes this.

Doing so requires extracting the bus and device numbers from the value
returned by `pci::Device::dev_id`. Rather than doing this in the driver
(and in every other driver that needs that information), patch 2 adds a
`Bdf` bitfield to the PCI abstractions and makes `dev_id` return it.

Patch 1 documents the constants that `bitfield!` generates for each
field, which otherwise trigger the `missing_docs` lint on public
bitfields like `Bdf`.

This series is based on drm-rust-next.

Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
Changes in v2:
- Move PCI_DEVID mention to its own doccomment line and reword it (Danilo).
- Add `#[doc(alias = "PCI_DEVID")]` (Gary).
- Remove `devfn` aggregate field (Gary).
- Link to v1: https://patch.msgid.link/20261127-nova-gsp-dbd-v1-0-0fb5f7c2ce63@nvidia.com

---
Alexandre Courbot (2):
      rust: bitfield: add missing doccomments for associated constants
      rust: pci: return a bitfield type for dev_id

John Hubbard (1):
      gpu: nova-core: gsp: send the PCI domain, bus and device to GSP-RM

 drivers/gpu/nova-core/gsp/fw/commands.rs | 30 +++++++++++++++++++++++++++-
 rust/kernel/bitfield.rs                  |  3 +++
 rust/kernel/pci.rs                       | 34 ++++++++++++++++++++++++++++++--
 samples/rust/rust_driver_sriov/pf.rs     |  2 +-
 4 files changed, 65 insertions(+), 4 deletions(-)
---
base-commit: abfb640b2374e26de8ff81d488c39d8254db538e
change-id: 20261127-nova-gsp-dbd-4f3d26be980e

Best regards,
--  
Alexandre Courbot <acourbot@nvidia.com>

