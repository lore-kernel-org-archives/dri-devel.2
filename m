Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D05D606A6B4
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 08:35:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=jt33V6w8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 72774112DFB;
	Thu, 17 Dec 2026 08:35:35 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010061.outbound.protection.outlook.com [52.101.56.61])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 30CB5112DED
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 08:35:21 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fqaJZG7pInXRm4ArF0ZPDL/sBbMTt+WZz6FnuAez2LcPyIQwrJqKnf/hYE35bgQJA3EUc9GyCdMK4B87f+Dbsj765+y6vck/2H9+It2aowmCe0tm2NdcBoaRYl/rIJGBB84FJu2FGUpdwdY2NbHHHkHTGmjBNL+I70DxS2dxX7dPJVe46+azFzCSGmWAAXfvhtJ/d6qz0ySQgfTg4HUCHSfsXCiv6J0ToMO9D+dnF4w7imbjS3bBxizppeg+mKO52pWFUz44i0fUaB5KSc6iN//DKR0A/Ru+ueKLFKmMF922BsghZg2COGxJO0NEd7sMyZQGs3eY11jJukVmBGGvkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qXS6Zjeuj+s3hrscM7kTqVMoU/Nn8/rkLAqGNknC0BY=;
 b=bUxjO1sUkfkJVILzhHHlb6r07B1nfCQKcRu7R0hl7JdCSXLeIccxlJ/+WI5ksYjyv7lB9XNNXf1d5SnAYN1djpW7NX53Eor0S1ZAn0wlq6ln4IAWfJviuEhpLnFJpNB4vWkMuGGks6mKvmLf/FrOQhRfWZA6DaPi0jo5HBJNS/DYQQiYvRsRETu64Ncktvowk/P/UILPpIRvJd4Ss0Bhs+ExdXuLJjd++THdJ/JH9NtU7kCOymx3Fo/WDL3ngxtVnfVogCItax5X5IRcnkb95XQi76g3p8nHYcB5i14hiJLxvgHmywr4VsORCtJg/N/UDE1pt1sOGR6bgWoBMWXmjQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qXS6Zjeuj+s3hrscM7kTqVMoU/Nn8/rkLAqGNknC0BY=;
 b=jt33V6w8YjO2O/b5oUkA+NtQgPaH2KOcYJYMcVxaDeRl0jWasMna4OzAtG4FBp6WLTi/V8Di29/6MClcXrKc1utN14hNRlSnV2yNxPPJYtV9y2mhrq0KPbJZ05HzFMqJJBZdA7arHCEB002NlnMhYCkBfNwkXXDdZ/zPUceHZMvCIYLsL9iCb/AVHtlIcYvjrWC3Lbs54uNu6DV1oA8j1uKf/6B6YTVT7boNsWLudHa9Hv+8OqhWIZX5/VfaHTyoHjDseLfaBzv34lrDUMWLlbcXPHQhwchwxNFrmpm6g/5VV3uANYY8jrZ/234CeKk4DlLIWBGhK1fjOJF/CYSpoA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by SA1PR12MB7247.namprd12.prod.outlook.com (2603:10b6:806:2bb::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 08:35:09 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 08:35:09 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Thu, 17 Dec 2026 17:34:37 +0900
Subject: [PATCH v4 11/18] gpu: nova-core: fb: increase Blackwell reserved
 memory sizes for r000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-b4-r000-switch-v4-11-5bdb5cfe3d4a@nvidia.com>
References: <20261217-b4-r000-switch-v4-0-5bdb5cfe3d4a@nvidia.com>
In-Reply-To: <20261217-b4-r000-switch-v4-0-5bdb5cfe3d4a@nvidia.com>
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
X-ClientProxiedBy: TYCP286CA0321.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:3b7::14) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|SA1PR12MB7247:EE_
X-MS-Office365-Filtering-Correlation-Id: 38c6c0b0-ec15-4ada-734b-08df5c18a8bf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|10070799003|1800799024|376014|23010399003|366016|56012099006|11063799006|261009223027099003|921020|22082099003|18002099003|261102123227099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: N3SlnGGwLKpTMb7+EDb1/aLOHDYKYh35Is8I6bBzmuyeqj2oVzap0HCPj50loXOKi7XWuACJJ2FTMYDaG8492uO2BDIYr7nQi6YyRE90yNYN1PeM1Fd4zrajCdSUolFrcma9XHOnFNYTuRFX4dzW8lvRza8E6YuLBzLoOYKacVW1fqceSKGX3ACBiAJzOxAPoRR5j65C85xW+PFkQeStXvOGgkZju8pO4G6AIZ3jVsuqPZsiAxlsj5iLNIPvmC0PKnnvHLjJ2xWmTD1DD5Frhn+yiblW8S/l+Ltx7VmCM3hgtkFBiljOwxOm1jWDq2+dZEHyvSR/NSzCt1eRGJjaPXGUvqfIznwFmUxm3zcqGPatPRFf++AE442ndbt0gVWAGaJmxtiJl6IL4r5xFCrPFVdaeMsjBEKuG1M49dJPuwma1V4IeE/gTWgQY0XQ9ZJT5kVbDcutYy+AjJ3E2IhTtQH4/VIhYaYQqAe70pf0erWn707hqth2sVUCvxOOi8qzoQP3YzsdIqo/mPuPnoWj+2nRl5SBr61i0M+OSJb1saIYmFWj2XUeua0Z0V9BI3AsuBZY7HGMT7Mzk7qRCCp98eGEgtv8TvU3KMla7uvns/SqTqAXZCJNohEOlzv9jIW1tMKZSpCT+LgnS+2BICZmnhrlq+ZriAOKRcImxX58xpTj+j8iQ7zhRjn2QmFORqTjM0csjRKOGD37+XdA5AMa4w==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(10070799003)(1800799024)(376014)(23010399003)(366016)(56012099006)(11063799006)(261009223027099003)(921020)(22082099003)(18002099003)(261102123227099003)(261021121427099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QjFuSFIwMkM4RmpDeVFTVVd1amtDalhXMGFmYkdjTUJ4cnpjaWdPTC93UjdH?=
 =?utf-8?B?eFZubktRUXFsd2ZheUQ1NnhpS2tHalMxanEvYkdyK0lkbHBFdlIycURBcGlj?=
 =?utf-8?B?ejV6YnpIWjRMclJScG5MVVM3QUdBSEcybzNKNng2aDZzWGRNcUdXVzdxVGlt?=
 =?utf-8?B?NXpCVXR3WjlmMzI4aE5TMnBnVllHSXpBTTJPQ050cVRLbmlSOVFaSkNoQTZF?=
 =?utf-8?B?aXJzcXNaLys2UHQ3bkthMlRRUjllWEMyYWZGdHkwa05mRGtZajFhSzBMQmRl?=
 =?utf-8?B?cHNCUFJpTXkzZnkxV29ZODlVUjJRMFlkQW1hcjJDV0hWQVczMnNyTldUWjRT?=
 =?utf-8?B?UEV6TW5pUWtORzJiaEZCbEJZME01OG5DSjFuODhLeWM3SkRnVXkyN3NnRVF2?=
 =?utf-8?B?Q0s3ZnM0YVF4UGJmOVMyRkJ5cjNPaEJkMEJBVG5iNzRYVW16Qnp5elRadlNY?=
 =?utf-8?B?aHJHY1Q5UGc4bThjWnFDUEhNZUdTTFkycklnREd4UTByb2RkMWgyYnRBVjdp?=
 =?utf-8?B?VklkV0hnT2hDVXhQcWh4RWhBeFAvQUhvbVl4Q1BqcXNZakZLY2JNT005SjE3?=
 =?utf-8?B?ZXFZd0N4T3krK1RqcStiM25NNzl2VHdmL0RMbmc5S3dZS2N0dFF6SHJlaFNO?=
 =?utf-8?B?M0J1U0cydkFUa1hrS2NaQ05FS1Ivci9kMzJrOE82bmhTcFpvcUdaWklycjJ0?=
 =?utf-8?B?Qno1UEFPQVJDL1lIK3JyUVFEZHV6YjhLWmxXUWk0SGMzZ0lmQkZZU2xJUmpL?=
 =?utf-8?B?SUEzYWxTaW5MWE8xbXdTc2tUcCtCN0JMVC9DWmdKRjFSY0kzY3BTUDhvbVNz?=
 =?utf-8?B?YWdpVm1Jd3hnRG83QndhZzVBcnRWNGdyRG5LWm0xZGtPenZkRUJVQWx2V2s1?=
 =?utf-8?B?REt6cmZ3Nkk5U1pndGo3T0RTSkVmTkVQemF5Ri8wNFdPbGFkaVlsOERnWDQw?=
 =?utf-8?B?cUF0WDhxTkdXZXEvTTQ1QUVzb0tGQjNhcThYWWdRaHYvZWk4YkdMUi9iVUEy?=
 =?utf-8?B?bXVTMTV6b2hWSmlCVS82WnVNN0UwRzBOSlhoRUNHL0diSS9JL3lsdThIZS9J?=
 =?utf-8?B?dEtSMFlyTkNHbzdFaTBmNFdHeWpkTVVpUERKMVN5MnZJNmdoWFQ5TVg2NEFO?=
 =?utf-8?B?Z1RuQnEydnZFR1RzeHlKQ2o0dm9oMWJxNVh6dmVEN1JvOTV4czBBSjBJU0Vy?=
 =?utf-8?B?UFlHVUg1ak1VU1VNeHhaRW80K2pWNjR3aHBBdFF5a2dla3pReDhDMlAwcDE1?=
 =?utf-8?B?dVFVK3J6b2VUeVZqeWxKU05zRUtFRGk5bllCUmN2L3RmSS91VzVzTERpM2Fn?=
 =?utf-8?B?MDJvYVpNazFnQnJLOUpoWFhEY24vNGZrL21Xa25JSGdPU2t5NkZiV3RiZkZE?=
 =?utf-8?B?cWI2Y0FlQ0dNTFJhWE1iZUlhYW10M2lMYzJZc1NvaVp2bURDS09vVDVDMXAx?=
 =?utf-8?B?M2xaZWtrbStCcFhmZUpGVXB0c3lzZDF5Y0Fsc0haMDZTbXYwM2lwU01KM3gr?=
 =?utf-8?B?K0gvajBranR2azZ5anNJVTJNOE1nRHMvTXpubDVCa3FQbWZ1cG5jZFZOQWw1?=
 =?utf-8?B?SzV2Y0l1d0lIMzYxbW83NmVpV2ZEam5HWjk4MU9YMkEwSnQxbWNLKzQ1QmJp?=
 =?utf-8?B?Ry9NZ3c0dkdBRHJtdks2MHc0MnhQY2F5cS9FZjhpb1UxNzJmSlI1SWpBNjZW?=
 =?utf-8?B?bDJyZUlRL0trdEl1ZFp3SlFGMWVScWxNbVpYUUFXV1B0bXorKzUybFNmeTl4?=
 =?utf-8?B?U2JPKzRTYk1nazJscGlDUFlWRngzN3IzZnZVMjRZcDZIdHo5Z1pvL1hSdlRT?=
 =?utf-8?B?YjU2WGtWVUpiUE9TSloveFRFUGFwcURCa3ZUWEpKMXJUdXN0c2lId0VvY213?=
 =?utf-8?B?bW5VMWRwZWRyYklGOUp5cnB0bkNYZ2NFVmo1S3pPYi9MY25Deld0N0J0TjFZ?=
 =?utf-8?B?R0NmRU4wSXFXcFlNT3JCbXp4YktRYlFSMlRibDVmTldQcU1XWmFxOU9sZGtE?=
 =?utf-8?B?QzdCRGVobEdmNFNjc2NXSFh1MjlSenF3LzNJclVrelcrMlRzd21FWWt5Q0gy?=
 =?utf-8?B?SlNrVTVvZHFLemNSY0ZNZEhNcUZWVVJLWmE5MGJFVDlrd3FrU3hDVURUeWVK?=
 =?utf-8?B?bFJKWnVQaFVURnI3bUJlRy93bW5VSWJIMXB5ZTBaVG5kNGpiRklYQnZ0Y3FX?=
 =?utf-8?B?WXZnSEVDN3UrSW5yS3BQTENoSjV6bHhoT1hiZDA3YXduYzk5N3hDQUFMUlg4?=
 =?utf-8?B?VFNUQnVnTzB1ODRVOUEzY0RWckhva0liWVBSbWREcjhBczJELzFjdjBCV3JB?=
 =?utf-8?B?WTYrTmlrcFdqUFNUbkUwWW5VZWdId2ZyRm5uS0pWK1hHOSsxbHJ0dGx3cFpZ?=
 =?utf-8?Q?+HqRNDlM6NlKIz81YLKZsIPay7nkfAPraKWszWIPRA+Dn?=
X-MS-Exchange-AntiSpam-MessageData-1: 6jee298vRSVUoQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 38c6c0b0-ec15-4ada-734b-08df5c18a8bf
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 08:35:09.1427 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QBc0oBpZGdXhIR5Zjsk3akYUFc2I1b7nw8ek/IqCcv2zp5ytdlaKuR1BR1qYDhPjAy3358Kjlsoyqmni4UsKtA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB7247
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

