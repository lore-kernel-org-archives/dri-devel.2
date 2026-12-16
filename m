Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0189C60A2603
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 02:29:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=B89292Yf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 458FD10F7E4;
	Wed, 16 Dec 2026 02:29:42 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010063.outbound.protection.outlook.com [52.101.56.63])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BFF3F10EC83
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 02:29:32 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=D/IhzTskr/tFeANhRwjEVPe7Oss29HUFzcAt2H61wf+Mk4H79GLlAJmQ6B5twNhpGm6JtnWseq6t6DmWXSlSXDaB7tCMUgRLOgrqzk+vW+DfdoQ83Z8ym3QqCEwvWG5qnupYPxfsriDu2pgvMwaK4T5d3NFb9pgYmURBQ9dAVttN9A1BA25nE/0SFHe+tQLzSIqiMcR0ONbrqbXHCM3LVymoiAxXi6ELN5oDwggiG5SsRs9CY+nXloW61eayQn5R8i0XGEPwHX5IAXwqa3DS3gVhatUJBvz0VdRG2/aTI27re8BKnPyDo/hPN2abKmdEIxv7SO25osAVvIGOW5KNKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qXS6Zjeuj+s3hrscM7kTqVMoU/Nn8/rkLAqGNknC0BY=;
 b=Lritcum20O55pIhLkxgnvXsCODPYms1OW/ZtAO5MZlRDjFZiSewrp1IG01R8yfi0VjeShbT61qPUdEP6eAY3+/VbxkUVt1fVhsE5r4OoOcf4ufmiDclx2XPxzX/jFwjWrG6kjz4r5+xQ0DKTjNqyrHPIPH2xdWdsB1Tx2xVgYjG4f72McIF8iRQwTsdGRe3mvOk2qjthbOBmQRAlejSMEADiL2vSGF80CDXRua4qu1VpqAd9RY2AfIIGik01bZl4LX9WsobXusIUyZNBCFCisUQCXWC7xadrW8GQ+6RcIIFXU9UsPz2hDcfLNOxVl0uCTuRjR80YgOSWFB3LZSvi6Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qXS6Zjeuj+s3hrscM7kTqVMoU/Nn8/rkLAqGNknC0BY=;
 b=B89292YfFbmVX/uZqnT5wr/U2PzFZhdmEjz1amvfpXvJtokNb+/qDqtCFFLT8Y2i9gY/VbJ40yGLDQnuBznSHHdvCCzzXarCEqfWPmVGIRF1S/8wKMMiEGar2TeagvcDTXQKmGESZZC/K0m3XDlrGWAXzUhkPQgSXaEgWS5VOlE20GywReKqGOesUMwQetUxbGMJXyD+jvxGPcRRqBk7zbllQ/qo0GiKf4HGQj4gcrginc/O0UiRsF3FpZ5L3HWJE4j8IV6vPsenG2HYXXWYFaj8syriq7phqJFrAxMrAwKT0QdRAJZ42x9h0WvJk98zvxhwiGaKWudQB9+APG0NRg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by CH3PR12MB8073.namprd12.prod.outlook.com (2603:10b6:610:126::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 02:29:16 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 02:29:15 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Wed, 16 Dec 2026 11:28:46 +0900
Subject: [PATCH v3 11/18] gpu: nova-core: fb: increase Blackwell reserved
 memory sizes for r000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-b4-r000-switch-v3-11-613f7bf5ec08@nvidia.com>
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
X-ClientProxiedBy: TYCP301CA0049.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:400:384::13) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|CH3PR12MB8073:EE_
X-MS-Office365-Filtering-Correlation-Id: eab922f0-3963-4925-aa9d-08df5b1c60c6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|1800799024|366016|23010399003|376014|7416014|56012099006|11063799006|921020|18002099003|22082099003|261009223027099003|261021123027099003|261021121427099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: V9rq+in6TuLNXu++gFujgQYk/tiphMQnLYH36Inbr5fUdPA047YtjzrahpS5drrFU0e7QwSlxlCtV/rhqoEORKNty6s/suRC6zu3FHfHG8AEFQoGXqGE8kNDwTyyVJzpAFsJnLfKOhTwDcCYsARCa9NhShH5xMm8ea3GC2fRcFBMTbWFREXFXCYPNYO4YKuR7gaDtRiTFhOz0IfshJ0XRlDXOqm0deDMk2e+B1cwhufig6l9Gi2BPVaj9HUWPeRNGM+JYeywa1R4NbC0hCARw3jskgRjOLmsXEijFbgsj7mDfZpTGpqzMBfrGQBTJaIGhZHXGvI3/9Q8RzLsnMIq2ovQ5Gah1gtuSvRc32gWYL+mBB651yj7Kn3P62bnqGfopvK9OY8t/KRquEKYCr3JgdXe6vhakA0vPLj7knpIhKDKQncAgqioijeQh+yo/ppBT8nL/4d/+oplE5F8epGHhVYsgvpVhCUWEsnbV37Ary6VHsoYkY3W0wY4ZvxkCgd2DHx5ksZqj4T8qXel94ePhKAovrqw/qVFb+rkQUsh7wd00bfwokQB7r0X62/RRB4Gl4QxerRUFWH/Gowl4/pmTCEdYJpWCl2y6CJXEHAnzZZsQv49LmVgHeGd69i6wJtx/S7zVI0a/s9vxATnOBsv/0fS6p86FcTIOeWpzHzGmX9jiuaTAeU4UZ2HqoSTZ5OAedeLKQt0yCUQYYetRLnB8Q==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(1800799024)(366016)(23010399003)(376014)(7416014)(56012099006)(11063799006)(921020)(18002099003)(22082099003)(261009223027099003)(261021123027099003)(261021121427099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dE5rRXRnUHpBZVh0RnpHSEpuWnpRS3VvRzdrTVcwMThiRzBaKzJnVWp6T3Zz?=
 =?utf-8?B?empBRnA4eTdTdU1sQUIrS2hKSmN1Y2dmakUwT2dIZWlFQXc3dXVMNjhFOUc3?=
 =?utf-8?B?aURjWVdRd1ZQSVFNakg0RWttWlQ4aW9hUmlYV2haeGJ3cWFxSjV3bGhzd1c0?=
 =?utf-8?B?MFo4YUxXVTlVaFpHZ3h3cXZlNUE4a2U1ZFY0WStDYXJWQi9kZ3pMeDQ0clln?=
 =?utf-8?B?Znk4a0NuYkQweC94dnpGdHI2MHJJSHBRRGJzaEMvNGdMcFM3TDQyaUJkQmdK?=
 =?utf-8?B?RlR1Q3VXUFJETmxuU0VWUHhibENRKzUxRVp6SWwxalIwL1JUYU4xcXRTZXNT?=
 =?utf-8?B?MHcwZjViUThka0F0SFNYcXlRKzdzNFNDOXRkQkVDcW1TSHFieGg1R3dhUU9M?=
 =?utf-8?B?SXFMelNqelp6QzVWcGlTMndlQnp3MSt6dC9UeFdkYlVsY2duamR0K3JBb0hL?=
 =?utf-8?B?TFJqZXlnQ3Z1WTJSK213UDNGakIrVVh5amdQVHdUOHlOWGppYTVoaWcya29u?=
 =?utf-8?B?N1AxMDk5RGVSSTRUYUtqcFYvU2NIOGJBRk45NFJmOGhHVjRNU0plMUg2bnY4?=
 =?utf-8?B?MjhBTnRPKzd5WTBiK0srNnd3MVMwRW1vc1VTNVFsQVhVUGMxem5GdHdQTlVL?=
 =?utf-8?B?WWREUTB4SXhOV0ZZNlFoZWNoYnpTZUo0cnJ4YjJQRSttVnZ0b0dSTWxqd1dx?=
 =?utf-8?B?eU9nU29FOXFpdW83WXp3bjhURXJ6UXkzZG00bzk2Q2pqUkEwWVd3a0gwRUdD?=
 =?utf-8?B?TVZZVFdYSEU3ZXo4K2svSGJFcHRmRytBQlBhVGIyOW5ubXpDWVd4WGFaMEpw?=
 =?utf-8?B?K0R0cDg1QmFkZjRRLzBtRVBJM0twTHF4RmpPUjV6VFhkSzVqY1k4aUtoUU1G?=
 =?utf-8?B?b25MVTNvWGw5cFBTb2ZsaGlaa2cxdDFqb2ZsNW9VazY5UWhOR3lYRWJaSmQx?=
 =?utf-8?B?V2ZUQ2g4UC9CN21IYW91eU1xQ1hTOWE5TUR2Zzd6cUhocG43RUw4dkdkcUpC?=
 =?utf-8?B?WUtFanhaVnJpcmF2cmxQMkVzRVFMcENVcjBWU3RERlFHaGk0ekE3S2UxdndE?=
 =?utf-8?B?bmNYYUlqT3hiRDdVVHpVSkgwaDJjMHdGdlBXNDhrd2hmZ3hiZlRYSCtucEd1?=
 =?utf-8?B?ZEp1eEg5OFdvc2NoV3JLVW8yV2UvS1V2R0RaUGM0ZU4rN0oyK2N2Z3pxQjdm?=
 =?utf-8?B?Vkc1aDJaamdUMGtzOVZpTWtPS0ZJNGp2QVBxWjVUbElPTXFDMncvMVJZWWlk?=
 =?utf-8?B?dTI1cmxvKzV5M005K1ZpN0phaU5ZNVk0cTRMMWRjMXhGaWRLZXFTMXlyMkN5?=
 =?utf-8?B?UnhJQld2S3hUUVNGd3FIdGYxMDFpWGpjdStlQlRHNzlKdmJ2bWR6RnYybG1L?=
 =?utf-8?B?MU91UEdzc1ZSVWNyaVZSVG9sSGh5Si9aend4cWs4M2IraGY2eE0vU3VwaFA4?=
 =?utf-8?B?dVFYZ1BDamthS2FHOC9POTFaSGw2aHNmdTQyTEJENUpzdWNwdUpKTXZ6NGtL?=
 =?utf-8?B?WmFNZWx2dXc0U3h5Z3JZVmZlRmVqYVAyTlJkcGwwa1EvUWQ0Q0xKcXdFcVAr?=
 =?utf-8?B?b0hOYXoyZWRTQTVCNFk0MFFtdCtQck15T3J3SHp2QWtQOHV3R0J3bG9RWlRo?=
 =?utf-8?B?RURCc3ErYVNSTGRabWJMR2dUbnFEMXI0bVdCanFwVC9odGM4dDlTWUZ6NlNL?=
 =?utf-8?B?Qyt4VzJ6czRQeXl3ellhNVFsRUhnVGpnMTJxUW8yRjVMMHJ4WVVubXpYeW9S?=
 =?utf-8?B?YWZ1akFlZWkvSWFvU3V5M3VVdHNNUytqQkR3WENHanRLMVlBWEkzNnFMbTFU?=
 =?utf-8?B?OUNpSm0wT1RCOU8rZzQ3MCsycU05eVJaWmdZdXFMRjZyU3FwbDREWTUwd3J3?=
 =?utf-8?B?NW9Td1MrMjhJR1pZZkExZElVWjJvV1BVQ1N5bzdGSHM4cU56VG15d1FoU0di?=
 =?utf-8?B?WlEwN2tNaDVBT2xRUklCQWhFWE52aXozMmswdnFHK3BydUIwbm5FSUM0RXRM?=
 =?utf-8?B?MGdETnpVQTBFOVFWQ1VDK2p4Z2lvdUJmMUgyQ0J3YUxmY0lCVm16cEpMaHlu?=
 =?utf-8?B?anBadnZZMTV6b0Jqd0pDcU9hdVk1am5xcHhsUG5zalhQQ1BXc1U5UXcyK3Vr?=
 =?utf-8?B?V0o1OVF0SkdjSVVGalB3bk1vcG9PUmRXU2JzeGsvYXZhSHFGOFZyOHA1a0xT?=
 =?utf-8?B?dy9pOGF4MHEyR0xWYWoxdkp1dWtnejAyY3l1NmtjK3pHTHpNT2F1Q1NzUTNP?=
 =?utf-8?B?UlJzSnp3VC83dm1kc29zWWMvZm1EZFZDWGZCWXVtTS82cmxkRVFtVTVuU3VS?=
 =?utf-8?B?S1hUQ1FLNXp6WjR6MEVqNzFWRlNsYkkrWGh5eHdSNnkzR0IwWnRBQ3BMLzZ0?=
 =?utf-8?Q?8rOEgomBom6kRUBI930Xq/OSmN3DTIYeokY4fAHtge01v?=
X-MS-Exchange-AntiSpam-MessageData-1: tPvq8Rm8cxIFrw==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: eab922f0-3963-4925-aa9d-08df5b1c60c6
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 02:29:15.3609 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8kNVZPG34ArZqn6V66ra1v56nhOifUtdu3Y+30uPYCf0TJmngFLJPvYXH0f8dfVk9TWcPCJhCKw25TrZ2yV3eg==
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

From: John Hubbard <jhubbard@nvidia.com>

The r000 GSP firmware requires larger framebuffer reservations on
Blackwell than r570:

* On GB10x and GB20x, the PMU backing store grows from 8 MiB to
  0x950000 bytes and the PMU surfaces grow by 256 KiB.
* On GB20x, the non-WPR heap grows from 2 MiB + 128 KiB to 3 MiB.

Reserve the larger regions ahead of the r000 switch, as the r570
firmware also accepts larger carveouts.

Signed-off-by: John Hubbard <jhubbard@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
---
 drivers/gpu/nova-core/fb/hal/gb100.rs | 23 +++++++++++++++++++++--
 drivers/gpu/nova-core/fb/hal/gb202.rs |  4 ++--
 2 files changed, 23 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/nova-core/fb/hal/gb100.rs b/drivers/gpu/nova-core/fb/hal/gb100.rs
index 37b2ae762df4..34e9f08581fc 100644
--- a/drivers/gpu/nova-core/fb/hal/gb100.rs
+++ b/drivers/gpu/nova-core/fb/hal/gb100.rs
@@ -78,9 +78,28 @@ fn write_sysmem_flush_page_gb100(hshub0: Mmio<'_, regs::Hshub0Registers>, addr:
     hshub0.write_reg(regs::NV_PFB_HSHUB_EG_PCIE_FLUSH_SYSMEM_ADDR_LO::zeroed().with_adr(addr_lo));
 }
 
-// This PMU reservation size is r570-specific.
+/// Size of the PMU backing store (9 MiB + 320 KiB).
+const PMU_BACKING_STORE_SIZE: usize = (SZ_1M * 9) + SZ_64K * 5;
+
+/// Size of the PMU surfaces.
+const PMU_SURFACES_SIZE: usize = SZ_16M + SZ_256K;
+
+/// Miscellaneous PMU memory.
+const PMU_MISC_SIZE: usize = SZ_4K;
+
+/// Alignment of the PMU reserved region.
+const PMU_RESERVED_MEMORY_ALIGNMENT: Alignment = Alignment::SZ_128K;
+
+/// PMU region above FRTS: the backing store, the surfaces and the miscellaneous memory, aligned to
+/// [`PMU_RESERVED_MEMORY_ALIGNMENT`].
+const PMU_RESERVED_SIZE: usize = const_align_up(
+    PMU_BACKING_STORE_SIZE + PMU_SURFACES_SIZE + PMU_MISC_SIZE,
+    PMU_RESERVED_MEMORY_ALIGNMENT,
+)
+.unwrap();
+
 pub(super) const fn pmu_reserved_size_gb100() -> u32 {
-    cv!(const_align_up(SZ_8M + SZ_16M + SZ_4K, Alignment::SZ_128K).unwrap())
+    cv!(PMU_RESERVED_SIZE)
 }
 
 impl FbHal for Gb100 {
diff --git a/drivers/gpu/nova-core/fb/hal/gb202.rs b/drivers/gpu/nova-core/fb/hal/gb202.rs
index 4341ecf36188..40ea8e6b8a7d 100644
--- a/drivers/gpu/nova-core/fb/hal/gb202.rs
+++ b/drivers/gpu/nova-core/fb/hal/gb202.rs
@@ -73,8 +73,8 @@ fn pmu_reserved_size(&self) -> u32 {
 
     fn non_wpr_heap_size(&self) -> u64 {
         // Non-WPR heap for GB20x (see Open RM: kgspGetNonWprHeapSize, GB202+).
-        // This size is r570-specific.
-        u64::SZ_2M + u64::SZ_128K
+        // This size is r000-specific.
+        3 * u64::SZ_1M
     }
 
     fn frts_size(&self) -> u64 {

-- 
2.56.1

