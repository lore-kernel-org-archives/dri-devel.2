Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83041606A338
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 06:10:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=sEmDGeXO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D737310E680;
	Fri, 11 Dec 2026 06:10:35 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011035.outbound.protection.outlook.com [40.107.208.35])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B067010E680
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 06:10:28 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Az5j7tID/MH77WoyKkLNDpH2iOVetX0qAalYBci9pol0jNn/O5YH4NHuTwNvpzjlMxuI/BbgyFe9D7mecM2OTRDgt87P2CGw6QYmrUzICxi7mi5QspcvBHO4SkYmlt1prZiwk3aqAFHjt+4T6i10fzSY4WMGdj5M7ZQXovrRM/Cgux3ktVkdK8YCltI2yaotKH92lPNq3jBFvsX1ZlGIFxV90048YC1e3v17PoA87FKWNdGzhCIp6JQxjWVZPB8BXtgH4uvr3rLXjjxtoQEzs7iB2vmybuoP9c8+De5y5lx1ynTgWa6iVj0/m5MLgAm7nUoF/RFmQJ4qGaw1ajIZLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qXS6Zjeuj+s3hrscM7kTqVMoU/Nn8/rkLAqGNknC0BY=;
 b=YgSDDM8myzsNG4MuDsEAn0BSvjSiOIWAMU9fFumfyOdSvosxLV/TbYMy0Udi44hJ8TMc7H2Is3UhdBfndZDOErFG8a3+HIfr6dVv5F72fZKEU+WBaGQxtrbXQYoSBS9MOO3iayKAXZkZ31wGnBBw93VprF0LN/lbNSQopHmi68FIrZeVnNPotlFeQFaHPcdAxCvyo0NTo2kW/oPP9kas22zrv+08fqVwebDEaDYF9LfTgsRs/UstHoDR2+JM+9Msm8i1QRlXVGDRuYL99LaXrYOJrplxNn3kaDqU7+jeEVmVBoKUqcRQ2w/Mhn7mNk6kAz7ZqjOatHh9CQPvV4xSSw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qXS6Zjeuj+s3hrscM7kTqVMoU/Nn8/rkLAqGNknC0BY=;
 b=sEmDGeXOyq39q+A9toco3DwrdnGx9UWaXjwLRd5aNp59d4y0qB4PM33cgjKiIMwbznarbsP2dmuUXG47bU0NZgBtP2FjREtsHS2y0US60m/lzaQtX4dIFehMkpSDNjN7UD4IGmKbWLSbT43qN0UCiqqLUDQ5RB6qG/H4/qYCqpCDvRsYHVTir3Y3riVVRSozeruGYuDWutKVdzXYLwleMpmisKU2vsY0keZV2Yh6QLqSAL5ZZUZ+Lf+4mvX6txaNDejGMM87gKLc36rU+MVjkAfedtBGAlZdd6xBgDuoLsfJvgKC5q9TvHB0Bw+KobWK8ktGKHlQG8eP6olsGpc4Kw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB6858.namprd12.prod.outlook.com (2603:10b6:510:1b4::20)
 by DS2PR12MB159464.namprd12.prod.outlook.com (2603:10b6:8:40d::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 06:10:17 +0000
Received: from PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d]) by PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 06:10:17 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Fri, 11 Dec 2026 15:09:39 +0900
Subject: [PATCH v2 10/17] gpu: nova-core: fb: increase Blackwell reserved
 memory sizes for r000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-b4-r000-switch-v2-10-0b869dcbefec@nvidia.com>
References: <20261211-b4-r000-switch-v2-0-0b869dcbefec@nvidia.com>
In-Reply-To: <20261211-b4-r000-switch-v2-0-0b869dcbefec@nvidia.com>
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
X-ClientProxiedBy: TY4P301CA0014.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:26f::18) To PH7PR12MB6858.namprd12.prod.outlook.com
 (2603:10b6:510:1b4::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB6858:EE_|DS2PR12MB159464:EE_
X-MS-Office365-Filtering-Correlation-Id: 0cb1c113-afec-4cc7-b5b5-08df574d6d55
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|7416014|10070799003|22082099003|18002099003|921020|10067099003|261021121427099003|261009223027099003|261021123027099003|261102123227099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: WvRDi9fUPRhpVRgF7a2FeBBooscOvGhVsfof+S4Dlb31SnTIx9gy0KOQ/QQdNwnyrKv3Lp4TddkOGQ3PUOxYT+ivlrOMWZoIDsPqLrFG8QeqBpoehOJiOeV7E/nUf2SP3l54Ipp/rahO+nbUEYaHei5Zw/QDddvTX3rAlpmDOHNg356uFwK0+RDxWHgwYm0l0jIM7WvplID6N5z6IMddbXauucbODTgMAQ22P/pIDb9JWDWROlBYqLMtWV9mTC99+n46zHbmB6rg97Y1Jf0rhxr1Bg05zqCtOaBIR9xf93tMhsix04s9DG5uOkQSNmMj8BRkNsK202qQf4/IsuX8cTQ1HeDLxNgK+W4EyoeqRLRUJLlkqEvL7X+mONRRv0JDwVavhXHsbmkuusTmBaFqHvJb5xKNdUv8XWJJl2eyZFZfNddng2YJJvX/7GNkFsThl7efGJwvO5JVF4zjqvN3ExTVAfeifFSGie4uMbMCWEeNbztGxdjJur8SUBZgyAXZ3KD/Q/JreUQ5N3OlZ1XapTibsr6lANRw+6BkCM2OtzXaNNnIqb5aRMd/szKvdfGm/p4YkuMkQmMRvywY2vkECokhvTW/pKDd33MHkYB6cgttTRHT52la2B9fHJRK62eFTEmOC670483qPXfO16MtEAMad0KPGMgwy9coUsohm/fk6Ok2+yyo5YWbxHTqviSrokQlTFxiY+whgBca6MSOtg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB6858.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(10070799003)(22082099003)(18002099003)(921020)(10067099003)(261021121427099003)(261009223027099003)(261021123027099003)(261102123227099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MW8vSmw2NURRZjZ1cTV1R2JxTEtnUW1HbnNuT2kvbmcwTjFjZjZteHRzUDdR?=
 =?utf-8?B?SVM3T2o4Tmk2dnd0Z0Q4dGoyTUgzRGgvZ3JMcERxVEJDWjVmQ3phRjlmNHFW?=
 =?utf-8?B?VlZUUUVXSW5PeWcvZXRBa0ZGT1NPQ2FSdE9wb3VPMCtsZm4zcVl2SHA1K0J6?=
 =?utf-8?B?bFZkK0pNZWNIRGR6U2FsZi84SFUycDh1cWt4TlcycWdMV3Q3WW5IendvaGJx?=
 =?utf-8?B?QUY1Y3V6ZFk4ZC9peVBDajBRZlJMNS9lWU52NGZocFJGNHFFL3hKei82WHcx?=
 =?utf-8?B?YmVBYXFiZG1qNDQrUnpEeHgrS1prYnpuN0R4RkxnNWFLUkwvaVNJeDU4c2NP?=
 =?utf-8?B?T0VkNW95dStoaDVFckVlRGxoN0pkTjhwN25FcHU0eVZjTHJUVjc1a1NwaVhI?=
 =?utf-8?B?VHQ4U0NDTzdyL2dUcXJQbWFpNGh2QUR1c0dKMGVmeHZYbjJUYTBqVjRlc0pp?=
 =?utf-8?B?anB6V200eWZzb3NOMjNLbW9jOWtiREthTjFYZ1V4MndSKzluOW15NS9SVnc4?=
 =?utf-8?B?QlZoQUtJaVhxMGcxU2JVRGdOSWloZEFRT09rWnl6NHl3UEJlUnBidnZOenRv?=
 =?utf-8?B?TXRCaWR4RE5NVHp3WVViUTJNOTAxamwwaHM3NVl2bExMVWxISXhXdlJOZ3BY?=
 =?utf-8?B?TWZqYXdsT1pYUTdvYVh4NFZaUURxTEFsYXBmT1puNkhseDRqeUlqK3l3UXV1?=
 =?utf-8?B?WnhIbHZIcE9YM1p1c3RKbzVYeGsvQld3OXhkcjloTFdpYkp6MWI2MXIvbGlw?=
 =?utf-8?B?bWs5YU5LZ1FsbFh6UUlKZHlqdE1adzFLNGI4T2hQVWFVSWdJWlc5eEdVNjRK?=
 =?utf-8?B?QUlDRUdENGhQRVkwVDJ5M2wrN0VPVk1sUWZIUmRnN1hSMnZtenhGZ3RwRWRS?=
 =?utf-8?B?UTNod2V2cmF1TEEzWlZDQkgzRUNSZzdRanYvamxFNnRvcjNSdW1LMFZjUU5F?=
 =?utf-8?B?SmpZaXFYdmJDU2F3QmRVbExaZTBLZlFMZ0lqcGkvV1dHcWszOE8vSlRYVWhM?=
 =?utf-8?B?STU2SGlIQTg3VzRhL2VxZ2w0dGtVK1JyVEpEc0xEaUNIaGM4MjdTQWhBRm5V?=
 =?utf-8?B?ZkpwS0pCYURvMnRXWVZjYjM0V1pGK3VQeUlFMk96WXJ5eTFJSWZLWE1odWJ5?=
 =?utf-8?B?dVNoNUJubllIclIzdUk0anZsaEhSd0hwanVPcjhyV2RBTDRzMnN5anNNSUpS?=
 =?utf-8?B?bjRKNnkweFJ0aEhqS3o5cFUyeUQ3bkpYYzBBRWlSV0U2ekZTeEdTRnorMm13?=
 =?utf-8?B?QjZzUG9xVC9RYXVjRFpuaDlPSitpUWlNa0MwM2JXQkp0OFZUU0FYeU53cXZQ?=
 =?utf-8?B?Mk5IYWVWQlk2VkEvbUQ4ZUMweWMrNW1LM1FxeFlZbmZncGgxMklIR0MvSjI1?=
 =?utf-8?B?TUMxcHJyUVhRK0FSRXMwY05rQW1UM0xuc2dkdlBSQU9rcGdCbERQQU9XRmtj?=
 =?utf-8?B?S2dKb016d1RDdWN1ME96cFJ4aklicmxrRjlVUHlMZzlwWTlhRjUvVUNFdFR1?=
 =?utf-8?B?NitXUzBodS9DUEhtdnhYYVJUUFdIUmxKQUdmYlF5YXIvekRYWENBcjdjUFRl?=
 =?utf-8?B?VnpvVGp4UzdMak5EV1VDL3BMZFRXUDVvcnB5SDBtNGZVR1VzODE3UHdBdmFj?=
 =?utf-8?B?ckVXa25VL1BTdWFQcHlsZ1ZGN1VwelVwM0RScFhnWElNSFhKQXdYNmNxUnBL?=
 =?utf-8?B?L2c3d0lCN1dkZVlHc1hsakhrOVVPR1NYZk96T1NPeFRYNzE0TUp4SFRxb3Q5?=
 =?utf-8?B?VEREeFZlMUoyMkpUZXpoK3NiL1ZGaDFKMkFZRFJoSERzR04rSGF4ZFVERjJI?=
 =?utf-8?B?NndPR28rQ21URVk4YUpEOWpRWVFtOFg3aVFvcDk4QXc0MzJhMmkzdkVYMmc1?=
 =?utf-8?B?dSt6YXN6czQ0NnV3bjZVRlJ1ZS84cUFGcnIzY0REVThmallDZG5weVJiQzVR?=
 =?utf-8?B?QkorMSswRmJIQnNlQll4dDA5WnBPS3RPOHVIQ1Y2OVFHUHlNRFdaMVBIZnBD?=
 =?utf-8?B?c0tZVThUTVJZVHB6cWhDc0FLaHQ0K2lobFF2UUE5d1YyU040cjdiN2lTR0Ja?=
 =?utf-8?B?U1EyeWtEeURzNHNPYlE4bFU3clB6b1dNUUJYVTRsMXBwWktla2RCN1E0N0xP?=
 =?utf-8?B?eXpHU3NHSXZGNnR0aEJkeUZlKytXdStlVXRBVnlhRVZ4RWowdnNidXpkWnlp?=
 =?utf-8?B?MmhNcituaWxLMVhicGZGTTdueU56ejBSaGhHa0M3UlpwQUI4RGwyMHNtNEx4?=
 =?utf-8?B?dWxmQ1ppcWpnVWlHVmUyai9ZU0hjVmZUei9Uc2RTcUZtdTRYY3g3R3krdWNP?=
 =?utf-8?B?OHRzclNwQy92S1FrR2pHOXBFSnB0dC9UeUR3a2dEdjV6Mmd6TEJkTHR3VEE3?=
 =?utf-8?Q?iZFnqVmKdEoqUPZmLSQWrB7QwvBigvty6HjlAZOnRU9FQ?=
X-MS-Exchange-AntiSpam-MessageData-1: 9zoRaIg5210XMg==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0cb1c113-afec-4cc7-b5b5-08df574d6d55
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB6858.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 06:10:17.0825 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: r83gPShCFtDYGe3nDRb3t5PBNyWMmTuRrb3GUqKwDaa5H0pZAwHdICrWK57F2Df0z7A2apqmiK1bIj1NsBtj3w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR12MB159464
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

