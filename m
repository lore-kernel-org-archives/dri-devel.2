Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EAA2606A6A4
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 02:29:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=jWR6mgRa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F253510EDEF;
	Wed, 16 Dec 2026 02:29:12 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010063.outbound.protection.outlook.com [52.101.56.63])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2A88310E7EE
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 02:29:06 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ODpege0IreTW1mdhiPrUVr+ZItz4o4vFFvvx5sAyO4Yy02FlXlGf1eL7QH4K1c24a+qn/2XKlf1Xj4TSnUXZqIEZfMh+becMaaOobWp+Di3WFJSoY0cXfFWVrNTYRvd4vAYgfq2rH/J+AN9xfIqVUbY28sJNIjwEOmld4uMrqSnTiLFvZvzGQ2nfYTzzlAeJDozfnnbEmBbvz2PaAmoGt3PpNPhYEq/NYJnCgnVl3Fnnw3AGcuj7a9Qntmv1Xdjnl0lEUkxAAOd9mOGzumHDEHl85efab9Koq4fiinXz45V4ef0RbtVGaHLV0FZXKdL9dIaowkrH6sal7svLBVFmVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=78B8fAPthjp+1j9W9roH/RffEmYWn01rywRU0tj83lY=;
 b=eL+PN2B7+ZqUU44gwYny9uuv3aiP1ajtRxhC3CwHHsRyDbpZvqFxRUOc4JoRg2Jw4xAlbmWh2ddSztaQQnMZPIOF2mXAkzuawXjEDYuNC1RP+csOal/T53Sm0zaEy6CHs6tl/0Bl948CKUwWN6YzF08sv1qLrgrBV+43eGSAAVVYPVo7MPbUqJPmD+0GZX1wKn+S4rthWeovsd33BxVs8J+SOx+KIOmisXylDnZ62EafkXbV4ERid3gw/9EY3QgiUt/GPiWCMR6J6cZTmqlJK3O4zhklXong7jJPX4p4xzXoQsZNjU8e5bEuUMUG0673l8bo2MEEMKafSaDTfEsmkA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=78B8fAPthjp+1j9W9roH/RffEmYWn01rywRU0tj83lY=;
 b=jWR6mgRaoQdbIskGRtOJoqQV52kTOF8+xyEOgxiB6oTUDX3wvsYPYet0Zpazz5iB/0bHfnfo9/rwOPtaTyKaUx3mHYL5etKI49CoWUiRF+j6ycPYFXI6sfQrBNzsK1N06pcSoAZGxRJYZAA0pZGZvPaAnvdA1oH9+VumNCWXpg7x9mFE0BbJomOEdbNAm32DTsUjj5GTeiVrPOxemtD9BfW4Ta7TOFvpOxnQ/VbkTLWRC7VjikaepWyIQQJwYxu3tu2DOYTLMmRFWiZHztiI0FJbPZDyFj3b/F1xhyXbnNthPe8mU8O8PRVAm3YfcPHz/2NQgk1vMblBNjpbKtTeNA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by CH3PR12MB8073.namprd12.prod.outlook.com (2603:10b6:610:126::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 02:28:56 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 02:28:56 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Wed, 16 Dec 2026 11:28:40 +0900
Subject: [PATCH v3 05/18] gpu: nova-core: gsp: populate VF information in
 GSP_INIT
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-b4-r000-switch-v3-5-613f7bf5ec08@nvidia.com>
References: <20261216-b4-r000-switch-v3-0-613f7bf5ec08@nvidia.com>
In-Reply-To: <20261216-b4-r000-switch-v3-0-613f7bf5ec08@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 Alok Kumar <alkumar@nvidia.com>, nova-gpu@lists.linux.dev, 
 dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TYCP286CA0202.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:385::10) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|CH3PR12MB8073:EE_
X-MS-Office365-Filtering-Correlation-Id: d60be6a2-9b3a-4e23-4bd9-08df5b1c5597
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|1800799024|366016|23010399003|376014|7416014|56012099006|11063799006|6133799003|3023799007|921020|18002099003|22082099003|261022075727099003|261009223027099003|261022113327099003|261026121527099003|261021123027099003|261021121427099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: sROSEpFALKnkukxtc9liGxJ7brL+cAmmOUSUerjjg/xFHzyphVcmzayF4zwqGv5PQ35vL+WTP4qCDWmtoYWk18KotxH+TeibXSnhzMLtJOrpakZzpKpufa7rRKz4E+5DxLygyeBKZGiNGt9RWiTOuP0HnbxN5UqrwOuVAfd7zdlut/SRK9B/qJ3alMNs2f/G2saSTP8/E6YwYAdgR3DexfZOzBk4MkgrlfjBZagDSP4K+utVaCIi5VivkityVpOt2KO03B7cCiJFTgSBNwduiMlWrpR4KDCWA4f/N4a3gVVHURF05Xruow5v1FOdhzhWcua2f62EqTKExpXfe8HBOWf6NnYFFyQ6Xs5LrI+byjeKytnDNFRivFZ/uWaBpOvTWf11uD/4vhiZGlykDO1Ne5W9w/hEHRKiNOND+5Q4fTgsohHejIvCTbPamY8ZvRhvc2go9gzrHJ7KY0hQl/HSOgQZMsYuEHibwf5Y1uS1ZHuZU/mmWhHujByM39gIToYCQUo68hYzhSstf2QUd+ow/k0OrgO4BdgdbV3NAGHCNsO4KNMEyPYkouV0x0urb/Oc3QTl0TyMlgsIRyaIdkAfD0+YDP4tqkRKtxyPDvNSqM0+f9M1qJ5bGsKYkO8v3RyZMAhXvG+AI17+pinIiahQgXqbRabvIDUilKIXK8UH/xFOyeRyZn8cp/UjgK521JAImZaOsUn7bGyo2MRr/sQQDQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(1800799024)(366016)(23010399003)(376014)(7416014)(56012099006)(11063799006)(6133799003)(3023799007)(921020)(18002099003)(22082099003)(261022075727099003)(261009223027099003)(261022113327099003)(261026121527099003)(261021123027099003)(261021121427099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?c2xHNm9CVnFFTEVyODZMTkhxV25Ield0Ym53VzFHZlpWSnZCaS9Pc0NNZlg2?=
 =?utf-8?B?OWp2UUpSSU1RNGRIM0FJSThsMFowbjQyL3NKRlZCUXluWkRqVGsxYnVLZ25V?=
 =?utf-8?B?OFM0NGNZNW4zMEMyeFd3NWpCNFFGWEd2cktyWEJZNE43QUJkK09JMWFqRmU0?=
 =?utf-8?B?UzJpUit2VkxLdGtndXl1cUpwWW9mek5yVk9zbWhuOTZ4b2NNblJLUDdGSmpR?=
 =?utf-8?B?dUVQTnpoZ3dyS2JoVG44blA3THVnUndCUnhIbzdvNjFKb3Q4dFNoOFFMT1Jo?=
 =?utf-8?B?TkRLU2VBaEJpS3VYRlJzN3BGM1EyV0RPaU01UVU3SGtacE1SSkZQcFJUcHh6?=
 =?utf-8?B?bTBoZ2lHeU14WW9vckFEejh1dlFiWDBOVHhUYThweDNnY3U4cUVyUGVONXIz?=
 =?utf-8?B?NloreXBWbE9CczhwNi9wVHhoS2pPanZVWmtoSjlzNEZkb3hibW1jN2ZDVElj?=
 =?utf-8?B?ZEdvRTUyQlhJb2ozaGlYN3JmdjhYSldxdWliZ3lTSUY3aFFIQjQzWlF2MUhl?=
 =?utf-8?B?SGxGMW9Vb0tFNDhMaFFZSnhsNDFYWEJjK1F5aEQzKzdHby94cDltODcvM242?=
 =?utf-8?B?ZDEwcXdWZVdQaVBGam5TbmZuYklBQUhzcGhBN3Z6QjRHanltUVZOa2cyQkZW?=
 =?utf-8?B?N2VuZHJ2ZE90bjB3bDlxR2orLzlEajlyN0gyLy9nMlIwSVpvTk55K25MK3dz?=
 =?utf-8?B?c0orVHVTTUw4NmxQOG5NZHhEY1BRYkVydGNjSkV6WFViVjJxUDFyT2taZytZ?=
 =?utf-8?B?RUxrQW40MGFPME1ETWV6UEpPS2RXZjhKRUVaWGRhaTYyZS9FeEVhQWx0b3Fv?=
 =?utf-8?B?YmJld01zbDZwOElER0Z2UXpndnZFaXpPU0trOGRFMDlwSmJabzlpREUxRGE3?=
 =?utf-8?B?RVA2TVRrQkNZKytSUFRvcGZ0TXY5aFdsV2VrTkFjaHFQU0JadXJHdXZMbWYz?=
 =?utf-8?B?TXJYU0RXVEt4bmtMakhGNnNWN3l5REJUQXpiN0d6dHNQSDdMSUlvZTU2bHB1?=
 =?utf-8?B?WitoYXIxVSs5eXJhWlZjL0E1a1U0c1ZDdjFFUWdKVlRoQ0M1U2lOdkMrQWRL?=
 =?utf-8?B?bzVuV3hJUmJ1cFhLUGxtU2tqMEc0SnFaSVZDVUZuQTVqcVB0TFNYeTZVQllt?=
 =?utf-8?B?NjhSU3FjMjI5ci9rcVRKUVgvN0U3T1FnRDlzY0tiZjRybHRuSkdNTGZCbTgr?=
 =?utf-8?B?OUtpZURwbndXUnhYa2o4VGxaQzZyYVJNeG5LSjRHeE85Mi8xcVFNRVRXcE90?=
 =?utf-8?B?OCtRMkpOU3p4TDFnRlp2VmxXdVprYzV5Mi84NTZ0ZjBhRFlvbkJzNERDUUJh?=
 =?utf-8?B?S0R4aGtsWjErYkpueHNNTjNnVTN3TW94TkRGZExuTlF0TCtneDlVUEpzY1Vl?=
 =?utf-8?B?R1prSUQ5SkM4a1NWSDZyUXVXMFU2bk1nTXpUZ0xvMlZQWXdvM0NJb1ZJOTVn?=
 =?utf-8?B?aEI5azdJM2l6OUZONkc4bThEbDcwbEZYUEFiMnNEUjIrYzdzTzVxZFpoR3B1?=
 =?utf-8?B?blordTRpQUc3d203c3hVaUtSMVAwZnJrNVdkbUEwUTZjeW1aakFHSFl3aTha?=
 =?utf-8?B?TXJlcGdVSkxTR2lCeHdHM3YwTnFtMXRGS2hqRjNSTmxaQytQYWErRUdHS05j?=
 =?utf-8?B?bXkzRmwzbEY1M1dwaE8yRks0aEREejRqT0krSFRRS1lMRC90ZnFDTjIwc1Fs?=
 =?utf-8?B?azltTDMzL0w1Z25RdVNnbXZUTEI1VmhIdjNHVzJ0alN2UWFwWVN3VXJXeThU?=
 =?utf-8?B?S1VIMmxZS1E5SFhwV214MzB1dVp6RlUrU3BtVzJkckhJT2ppc2UrcWFXZzJG?=
 =?utf-8?B?ZXk4MDhJeDdkeGFFL1R1TlVaZXB2TUtONHhJa3hoQjdVbHZXdXcrcS9QYXIy?=
 =?utf-8?B?TWZWMTQzR1U1akZidGsySWVpMDcyL2pabmV0OU9OVlkxQXdyUkZYeHkxM3Zl?=
 =?utf-8?B?aVNQNE96RmR3UUwvQ2doZFZYWlkzMnBJQjVJK05XQjVRR0FlcEljclBKdGlR?=
 =?utf-8?B?VWx1RWcwaEpoWTFtTUdiT0hoUHpIcU1aTEFwb0I5cG5iR2J2S0ZKM2h2dlM5?=
 =?utf-8?B?RDYzS0ZuSXZvVHZkMGxGVGVBL3RETnhScGlnQzdDQ3crQ3pEN25FVUV6VHRC?=
 =?utf-8?B?RStBTWRpYnF6TzViWjhMUCtkVlpDQnJjc0IzMGhjbkN0Z2lndHJCVUNmUWE2?=
 =?utf-8?B?ZXJJUjVtZ3hQcXd5U1VEbmdTNmV3MDVyTGt6SmExYmNWYkRkeDhBVi9IOHlt?=
 =?utf-8?B?T2hqb3FXVitKeEtOUHVmNFBtQXVKRThMVllNS1RaSWlYN3V4VlFEaFcrYUpy?=
 =?utf-8?B?UUtQeUltUWpqaWNZcFJaSm84Mzh2MzVXbnpoRXJCTWk0bGhjS0VkR0o0RVh5?=
 =?utf-8?Q?InA0Y6ZBnnxNx5MZTc93ErPTTvXZMJjWb20DrpP03VGmy?=
X-MS-Exchange-AntiSpam-MessageData-1: 7nBgahDWHh57Pw==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d60be6a2-9b3a-4e23-4bd9-08df5b1c5597
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 02:28:56.4035 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UjgWbCA0HDwpRDdfrjpO/2s4H1DExpwkvauXrfU8gUOHLQ/yUD0X9VIabU+LYNPy5LG6dsc4xhKuXt5UpNtf3g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8073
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Zhi Wang <zhiw@nvidia.com>

GSP firmware requires the VF BAR layout to route interrupts and doorbell
events to individual virtual functions.

When vGPU mode is enabled, read the VF topology from the typed PCI
SR-IOV extended capability and populate the existing NVKV VF information
schema in GSP_INIT.

Signed-off-by: Zhi Wang <zhiw@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
[acourbot: avoid double-match of `VgpuState`.]
[acourbot: use `bitfield!` for `VfInfo::flags`.]
[acourbot: document more returned errors.]
[acourbot: also add `RMSetSriovMode` regkey here.]
Co-developed-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
---
 drivers/gpu/nova-core/gsp/commands/gmc.rs |  5 ++-
 drivers/gpu/nova-core/gsp/fw/commands.rs  | 60 ++++++++++++++++++++++++++++---
 2 files changed, 60 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/commands/gmc.rs b/drivers/gpu/nova-core/gsp/commands/gmc.rs
index b0058398b3d0..a2aeadeb9fc9 100644
--- a/drivers/gpu/nova-core/gsp/commands/gmc.rs
+++ b/drivers/gpu/nova-core/gsp/commands/gmc.rs
@@ -37,6 +37,7 @@
         },
     },
     sbuffer::SBufferIter,
+    vgpu::VgpuState, //
 };
 
 /// The `GSP_INIT` command, which carries the system information and registry keys to GSP-RM.
@@ -57,9 +58,11 @@ pub(crate) fn new(
         pdev: &pci::Device<device::Bound>,
         chipset: Chipset,
         sys_timer_offset_ns: u64,
+        vgpu_state: VgpuState,
     ) -> Result<Self> {
         let mut encoder = Encoder::new();
-        GspInitRequest::new(pdev, chipset, sys_timer_offset_ns)?.encode(&mut encoder)?;
+        GspInitRequest::new(pdev, chipset, sys_timer_offset_ns, vgpu_state)?
+            .encode(&mut encoder)?;
 
         Ok(Self {
             payload: encoder.finish(),
diff --git a/drivers/gpu/nova-core/gsp/fw/commands.rs b/drivers/gpu/nova-core/gsp/fw/commands.rs
index 2f922aad8426..d728b3737af3 100644
--- a/drivers/gpu/nova-core/gsp/fw/commands.rs
+++ b/drivers/gpu/nova-core/gsp/fw/commands.rs
@@ -1,7 +1,10 @@
 // SPDX-License-Identifier: GPL-2.0
 // SPDX-FileCopyrightText: Copyright (c) 2025-2026 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
 
-use core::ops::Range;
+use core::{
+    num::NonZero,
+    ops::Range, //
+};
 
 use kernel::{
     alloc::ArrayVec,
@@ -383,12 +386,24 @@ fn encode(&self, encoder: &mut Encoder) -> Result {
     }
 }
 
+bitfield! {
+    /// SR-IOV virtual function BAR capability flags.
+    struct VfFlags(u64) {
+        /// VF BAR0 uses 64-bit addressing.
+        0:0 bar0_is_64bit => bool;
+        /// VF BAR1 uses 64-bit addressing.
+        1:1 bar1_is_64bit => bool;
+        /// VF BAR2 uses 64-bit addressing.
+        2:2 bar2_is_64bit => bool;
+    }
+}
+
 nvkv_encode! {
     /// SR-IOV virtual function information.
     struct VfInfo {
         total_vfs: Key<u32, 0x0080>,
         first_vf_offset: Key<u32, 0x0081>,
-        flags: Key<u64, 0x1003>,
+        flags: Key<VfFlags, 0x1003, u64>,
         first_bar0_address: Key<u64, 0x1050>,
         first_bar1_address: Key<u64, 0x1051>,
         first_bar2_address: Key<u64, 0x1052>,
@@ -485,23 +500,60 @@ impl GspInitRequest {
     /// Host OS type value identifying Unix/Linux systems.
     const HOST_OS_TYPE_UNIX: u32 = 1;
 
+    fn build_vf_info(dev: &pci::Device<device::Bound>, total_vfs: NonZero<u16>) -> Result<VfInfo> {
+        let sriov = dev
+            .config_space_extended()?
+            .find_ext_capability::<pci::ExtSriovRegs>()?
+            .ok_or(ENODEV)?;
+
+        let mut vf_bars = sriov.vf_bars()?;
+        let bar0 = vf_bars.next().ok_or(EINVAL)?;
+        let bar1 = vf_bars.next().ok_or(EINVAL)?;
+        let bar2 = vf_bars.next().ok_or(EINVAL)?;
+        let flags = VfFlags::zeroed()
+            .with_bar0_is_64bit(bar0.is_64bit)
+            .with_bar1_is_64bit(bar1.is_64bit)
+            .with_bar2_is_64bit(bar2.is_64bit);
+
+        Ok(VfInfo {
+            total_vfs: u32::from(total_vfs.get()).into(),
+            first_vf_offset: u32::from(sriov.first_vf_offset()).into(),
+            flags: flags.into(),
+            first_bar0_address: bar0.address.into(),
+            first_bar1_address: bar1.address.into(),
+            first_bar2_address: bar2.address.into(),
+        })
+    }
+
     /// Creates the request for `dev`.
     ///
-    /// The registry keys are [`REGISTRY_ENTRIES`].
+    /// The registry keys are [`REGISTRY_ENTRIES`], plus `RMSetSriovMode` when `vgpu_state` reports
+    /// that vGPU is enabled.
     ///
     /// # Errors
     ///
     /// - `ENOMEM` if the registry list cannot be allocated.
+    /// - `ENODEV` if vGPU is enabled and the PCI SR-IOV capability is missing.
     /// - `EINVAL` if a PCI BAR resource cannot be queried.
+    /// - `EINVAL` if vGPU is enabled and the extended configuration space, SR-IOV capability, or
+    ///   VF BAR layout is invalid.
     pub(crate) fn new(
         dev: &pci::Device<device::Bound>,
         chipset: Chipset,
         sys_timer_offset_ns: u64,
+        vgpu_state: VgpuState,
     ) -> Result<Self> {
         let mut regkeys = KVVec::new();
         for entry in REGISTRY_ENTRIES {
             regkeys.push(entry, GFP_KERNEL)?;
         }
+        let vf_info = match vgpu_state {
+            VgpuState::Enabled { total_vfs } => {
+                regkeys.push(RegKey::new(c"RMSetSriovMode", 1), GFP_KERNEL)?;
+                Some(Self::build_vf_info(dev, total_vfs)?)
+            }
+            VgpuState::Disabled => None,
+        };
 
         let (pci_mirror_base, pci_mirror_size) = chipset
             .pci_config_mirror_range()
@@ -530,7 +582,7 @@ pub(crate) fn new(
             max_user_va: ((1u64 << 47) - 4096).into(),
             sys_timer_offset_ns: sys_timer_offset_ns.into(),
             regkeys,
-            vf_info: None,
+            vf_info,
         })
     }
 }

-- 
2.56.1

