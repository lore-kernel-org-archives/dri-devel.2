Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99B83606CE02
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 12:10:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=A6rokrg4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EC43F11283A;
	Thu,  3 Dec 2026 12:10:24 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010045.outbound.protection.outlook.com [52.101.46.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5898010E6DF
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 12:10:18 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XvPvWMWwrzOvPSZRBprDWUrHBVdxOFysnS+TPOcLwXqyKLzy5T01BPLUI4wjiQUEls5PEvt0+WxIVHBbkzie2ga8jBo/xqZorPTcLZmH8JbOTrslpsnS/qat3Bmiz6d+P7nTfYDNKAgNwGzLX4mJl/wBTbbEkOA+mTYKshaoO25TfRpOJaLbViDq9nahHCsC9N33MnncMHmkO5cKiMuKu03awAgyL8X0PpaVYNHwtVbzTLMEV5ydEbGhic7tMMhr3pFQe0+zPYd20IeL1EYl6BfYO9oRYGqjwK96qeyO3M/Q5MZaTu8/tBXxtw+RkrwcDW5uaYd+Pazj7cFd1geBiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6ShH8A1VXAUUQbks9ro/b4T5PrieuXRRmosqKPGlvak=;
 b=dTTmcjhzOCrfl+zqVn4MdVfbZ4vfv8gr8cGj70qptBzQW1TbufBnfVIaBa3ws71nU5sEVDDqtAFqoW75Pv+wfYI93/6Ffye21LjTyTIiBVglZCSkmHIsAYkou+AwzD5x6tbRYasBKnMz36P3S0U9fVLRfz0oyAhG+pw+8ROYUhr3Ych1ylasQObmVaLioPxJo13fsuTl/EGUMHms1+k81DnZl3QFMjh0zQWt6eIN9ik09hU7T/97QXPcMNGPaRob74I1LoZrY8gpNIOIiMRpGFH6WuSG0hFkLN7dHGbhaTjSFI7ZEZTfkQ2A3XT1Fu3Dne0ygbAuuHNa1l83RNe4cg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6ShH8A1VXAUUQbks9ro/b4T5PrieuXRRmosqKPGlvak=;
 b=A6rokrg4ALqBmEhafLWWh53CAy+/fBa13VbgEY8xDbeOoE8+lqqW61YfFu58Foqv9Bi0MpsKtLW4Z/yUzYtHSAQVaeJM1ieD/NwqoIjX3qIiJy0mx5tUhpLXC3aNgLX1HYEaJTfsFepPpUEAGZdjZYb7CxkvN+jbJV2z3vm4UrC7UYEOKdN2jJGxzVni9unNIhApc0VrUrpI3b0boMh3KRwVe55BQHbFANMw0pvE+67z9asGkr1inv+hE5NIwsYO985DN4xQ+E8V7Q6Y0HVN36GKB9dOZO3J4xuqxLcASZuEo+WEAa/ejr3nHMV71Qc0xEbEZVXc6O57QpoZmYimgA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB6858.namprd12.prod.outlook.com (2603:10b6:510:1b4::20)
 by IA0PR12MB8984.namprd12.prod.outlook.com (2603:10b6:208:492::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Thu, 3 Dec
 2026 12:10:02 +0000
Received: from PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d]) by PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 12:10:01 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Thu, 03 Dec 2026 21:09:25 +0900
Subject: [PATCH 08/15] gpu: nova-core: fb: increase Blackwell reserved
 memory sizes for r000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-b4-r000-switch-v1-8-b1463ec6dae2@nvidia.com>
References: <20261203-b4-r000-switch-v1-0-b1463ec6dae2@nvidia.com>
In-Reply-To: <20261203-b4-r000-switch-v1-0-b1463ec6dae2@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 Alok Kumar <alkumar@nvidia.com>, nova-gpu@lists.linux.dev, 
 dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TYCP286CA0158.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:383::9) To PH7PR12MB6858.namprd12.prod.outlook.com
 (2603:10b6:510:1b4::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB6858:EE_|IA0PR12MB8984:EE_
X-MS-Office365-Filtering-Correlation-Id: f37b5415-cfcf-408e-5362-08df51365b09
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|23010399003|366016|376014|1800799024|7416014|11063799006|261009223027099003|18002099003|22082099003|921020|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: zW57scgWKZ415k6HRtxLc7+JJZek/PHaULCYwNcKuMcBfV0cHg+TtRc6vPOG1RvIIVp4LBsjTGzkbW6gWkhVcqtwj5uohv2u/sbow0WOZXiWmZeqX5+zh+qQpjRibO8NuzGAOYF3//Mogf8KxmO4J+HqbdF5Cgc4a3EQT+kRzKQPmglIfVe2vPRCjVRK66Nw66oKLlvURQm0jh8UWch4brTkq+i9aDkeLyWGstIJ1O/0v/lHLBLg3ssW/SP3dyYUih+dQuXj6LDgA46EPNsLNOW3d1SHDASVpyyKDNzQUTB1vlvVnkQFbIyfmxUEutNt5ToDBRe3PB342FKdCmoFDAeTJgshT2bjcQBUNPHxJKrzgDC0M4Tcxbw5ib+FE6RTFVOnzKF03kYMd4tUKgYdv1Ztc0E/qRSBK5/+pl7lBy/3jZeau3cuORw3ZBhMB3SXbJTOIUq4U8bnH7R/E4Gm5jwj8s5iX4hJ/LgXZvTeSZFMkOOloGpXhWYvz0AfNLzFZCdSPiFjxUc2a+PB8CLPbg4HJdxSUKCuOhOMkQDbRS3JRAsp+T2uOL0a2YWTzuS81AoTFY7vSBXFPN6n+5+ut3SXwcXeVv//70Jh1YNnQ8ozCSfbXWDG6M5I60THBprW0K39cj8UzIUCdYzu+PujedSnGE1HFhDw51HNcnCgIntNB+SMePwEZiHPkkKmz13K19YYf6nvKBUuqOhpDnbyLQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB6858.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(23010399003)(366016)(376014)(1800799024)(7416014)(11063799006)(261009223027099003)(18002099003)(22082099003)(921020)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Ky82NE42VCtaNXJmUllveGdHQUtsTnhqOHd1TUVjNGdKY3FwMVpROTRCOU9M?=
 =?utf-8?B?Z29ORFRsQmJDNDlMdFBiRmZQWHF2ckdVV0ptZWhLQWJ1Wll3MVVsV0JaUUFK?=
 =?utf-8?B?Z0d5V0VmNkU2dDF3WStiVVROUmEyaklRRmJIS3pMbWovdTVkUTFIQXg4Z2lz?=
 =?utf-8?B?RWNqRkcwK1EyYUtUVTg0RitEQjRGcUQvNlI2WXBXTU50K2l3SmxDU2RNZWFF?=
 =?utf-8?B?WEUwNlR4WlRNaTQwS1d1T1MzZTc1TUhvZDUyeGZzVmZRK2EyMDRxYlJpUUo5?=
 =?utf-8?B?dGJaNFJid0E4SW90dUdYb3hJbDZPMUFabkVmZjhnVEcyVUZaTUUyUm9LcUhu?=
 =?utf-8?B?U1o2NFA2cDRBUHJkc2tCQUlkc0J6MisrQVlJdGFlVFVvWW5vQmZTR0pKZXFU?=
 =?utf-8?B?Z2JUYUlYM0NuZ3dQY2ZFUjFGN3JEcXZ6NHFBQkIrRHJiYUl5WlNkR00vT1BG?=
 =?utf-8?B?WUp0ZFZoSkMyK2xPc3BrU1BUaklyWlE0YzhtWW9wSVdoaWx0WGxCYkVJcDNx?=
 =?utf-8?B?YzlSRHdtQy9KN0tSY3NBM1QwQmhhQmZiby94TFhCZ1VoU016aytuY01BUjVh?=
 =?utf-8?B?Z3ZiYW9IZ0Z3bTYweTJyN3VHeXVqSXBqbVc1TllHM2lZaUQ4TDhHSnJWZjBL?=
 =?utf-8?B?OXlxMjROOFl6TndSdnduMWsvUldTaS9UT2RyNjZrZVpJK1dSSFFOcUg3TjVu?=
 =?utf-8?B?enNMbEZBeDJxN2FabWtGRFg0SHIwVEFuQmVTYWdFTGNMMTF2YVhsdkFTVm9u?=
 =?utf-8?B?TlozbXJ5UTVHSjUzSmF3R042dUR4aDZsOTROdFdUZzc0T3FldUs1R25pSHBM?=
 =?utf-8?B?c2IyL1VVY2pRblZjbWZxdTM5Y2dTYTN6UnhiNWdsM1hRdTFmaEhxeDdLZGdY?=
 =?utf-8?B?UGhwUllxQjNiSFdOYlJqSVBCWW4vUmsxY2FoQjQ5b1YrdUNIWjhYVnJCRGpq?=
 =?utf-8?B?NkpXY3haZFh2aFg5ZzdTSm94dnVick5vbHQ4cHprOUNzQmtQZjM5SU8vVTMy?=
 =?utf-8?B?eW44NEdyaW05RnZueFJzSW1VZjZEcFR4Z0ZpZDA2dEpaNXgyVFVJQmc3SE9I?=
 =?utf-8?B?a2tTK1RIYTU1NXRMQldid2R5NjQ0b005QnorMVhWeng3TWVWVnhrc2ZuQmcw?=
 =?utf-8?B?alBDa2VCYS9SdXJxQTdHdS9RWCs0bnFXaldZRElXdDNUdDkwV1V2TnpRSVlQ?=
 =?utf-8?B?bUtYdE1MZ2hVdGJ2a3lQdmUvNDBQV0ZnTHdoZXhCRmxhaC9aTlo3M0wvMVJt?=
 =?utf-8?B?dU1PYjZrNkZsckNNZ3dkWUV1YXVJeGhkN1Y5aG1MY1E5WjlVc3dlZWFQcEdX?=
 =?utf-8?B?aXNNTkc0aTJxNkJaU2tKQkg5MWYzQUtNdnFrTXJQUHNoWHlSM2VoS21QUnk3?=
 =?utf-8?B?a2NCbVMvVm0vYlp0RzRWN2xuYVEzZkZCVFFYYVNGQ1ZlMS9leVp6NzlLd3Zh?=
 =?utf-8?B?Y3YvUnZQVGZIMy84cnRJVWpBNU5keFpWTTAwMnNGT3BjSUxNaU52aW4ybUtH?=
 =?utf-8?B?SGQrdnljbEV4RE52SzFLMVVtMSt5bGROZ3N1RjgvTm9NUGU4SDlnb1pLZ3ha?=
 =?utf-8?B?aS9ISkM5dW1meEVoQVhQSm9ZWjFWTFlISDlOZkNXN0RhY29XeTlxdjhyeDFo?=
 =?utf-8?B?TTc2NlcvYU5NOEwyYk9kOHV5V1htYTg0czkycHNFcitkRnh6SU1zOWxWTjFX?=
 =?utf-8?B?ZC8ydThFQ1dNSjdBTm9CVGlBSW9lWHdaSFI3MDkvcmRoVUd1RFFYR0FBMnNo?=
 =?utf-8?B?K0xMNW1VcHNBc0twKzJrajNZRGxQVnVKY2dFakZaaldLeWxHVlFzR3dqczYv?=
 =?utf-8?B?MHpJVnJMM1dMT21KMFdsWDBJdHB5bFVQbzhpUmQyZDh0UmNMei9oVHBPVUdv?=
 =?utf-8?B?RmVOQ0pXSVRBejJ0QUpScXViUi9CUDVFN0ErR1VIMFNFSkI4c2NvbHQzVUNz?=
 =?utf-8?B?RFh3MVZvU1pqdXBBaFdlMC9xNjhreDFaT094NlZKL2M2U0cvTmx3a0hGOTUv?=
 =?utf-8?B?TVc4R0N5VGRBbENnZEpsRFgxUHdDZmJ0VnQ2c1ZaUVdka1RzeWZBREswZEd4?=
 =?utf-8?B?L2hNbTZ6a2lxMzlEOFFoa2t4b2JQdGlKR0hWdDFmSEQ3T1RGQUNxTURtZ3hY?=
 =?utf-8?B?azAxdzVZTzN6NWRmUVNtblhsQ1FwVGt5WHRpYVJCSFJIVFhhdGxkVGI5L1dX?=
 =?utf-8?B?R1oxbExaRC9sNWRUU0lpRzJCeFlINzVOQzFqek5jZDQ0bWYyMmhtZFM0YWg0?=
 =?utf-8?B?Q1c5eXZ0anUyaFRHanV4TDJBYjZCbGM1QlN3NHNjdDFSVlh6eG04dUVHcTF4?=
 =?utf-8?B?aE9iNWNsbm1nNFZXbUJDNk1vOEpvVlovMXpSTkNCTzVqcVphQmJ2b1A0WldL?=
 =?utf-8?Q?MUK6pqWKdbKKBXI3cItRqE8E6e81tcm01ffSgLikDVtyd?=
X-MS-Exchange-AntiSpam-MessageData-1: Kn8HKaASE7dAlA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f37b5415-cfcf-408e-5362-08df51365b09
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB6858.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 12:10:00.9376 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RroUjkNmkiBuefOSb1yo3ncNv7oX4xy8tkAuKm1b6yON8OhLJCLASkDWlOQxlI2ziQfNBSdKV9iXS9j59q/mEQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8984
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

