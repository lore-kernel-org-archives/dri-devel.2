Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63C21606BCEF
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 12:10:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=m0T2dCc9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B545E11284C;
	Thu,  3 Dec 2026 12:10:38 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011004.outbound.protection.outlook.com [52.101.52.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9C4A4112844
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 12:10:30 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=i2dPmYH/6tmUUAGyklGMhmt6VrwhNXCPaPJ3Xj3PW2geymxe4wx7yATkFdby4juRd5PLifWrahFCinpcBejDptoK2sg4POEXYI/xAeRpkZ+gZAm0if1ANN+568NauYZE71uHSzPrllUGf0xY0tSluWZPXGhhJy1lKBQ/IsFvJHiNcoxJD+zoRz+KSspdpcbeOwDzVacYmcft8lH5Xd/GL31bGwGMcxSIvEZhOlaVpt8Scm8kvN6JFysTiDG43kkTWzFkBBzItXpkAfKjydgoYD5Ba0TC5G0XgQpBSBev5KF7HbbvGkKaZne8avQLHf7YLqzbVw3VnM3LgyoQv4h00w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gB/z5rDAbAWCyjHABE9kBR2r4JSsJpJLmDH8yUHRF6c=;
 b=Aka+8qjwdO/sP+4aQyhKBdyFcTFPM9onu7T6FLPM+YQktdkRJdLRNulaZQHAVJ2eLvImpvpSYvWKcm7VWuQaB2DKjSe7w82kUoc7UKLoKpFx5/kMYjAwm7FREBnJSc9eAfMHQmOBMWORspP8yIJfljbnpXGPzUqunoiFUmuSSYOjjT+gRC5YBzIrsCyExGuL/CwhRsgqK8FUAyNNh85tqIrNvbheGaxDnn1zWH6ejyyOL8s9wnELLYWcnGZWSO9v35Lx48XmRYYyW4KHJ0cDIXXuVi85hsKgBBtWayNFkcC5Z05IiEz+cwYO2h4tjvj9bvjcsV6PAyddBumu+kNLdQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gB/z5rDAbAWCyjHABE9kBR2r4JSsJpJLmDH8yUHRF6c=;
 b=m0T2dCc9LXDkV9bgTN23LHHQBlpMS9MDe0uvlXFP2iAEMwt/iTtMZJ+LiVjjY4ckCvWW3o4VcgWUd8ZMJ74yie5MayIlNo1OdmBHG5Az1S1P8f7U3PG+hdHsj0VrONPY9AVH+D/sK+vzQUnFAJpfqjihXgM+a9YTsgXMrcEUL0Lb7Kp2QBAWnjF2FcwNd2X09t4TqDxs09kP1ulIpUZ20dpwMGOjxysrgYIbS4N16wFFus+Y5aY3lAXCsg4iG9++rYDLy6wBVAV+2dL/ME1BhctrrxOAOc/3HSEi0AwBLAmCwl0NjPEd/I3VKs5Ohe+KerLOwTUfya4O6JzJAixv6A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB6858.namprd12.prod.outlook.com (2603:10b6:510:1b4::20)
 by IA0PR12MB8984.namprd12.prod.outlook.com (2603:10b6:208:492::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Thu, 3 Dec
 2026 12:10:07 +0000
Received: from PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d]) by PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 12:10:07 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Thu, 03 Dec 2026 21:09:27 +0900
Subject: [PATCH 10/15] gpu: nova-core: gsp: zero-initialize FMC boot
 parameter structs
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-b4-r000-switch-v1-10-b1463ec6dae2@nvidia.com>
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
X-ClientProxiedBy: TY4P286CA0057.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:371::18) To PH7PR12MB6858.namprd12.prod.outlook.com
 (2603:10b6:510:1b4::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB6858:EE_|IA0PR12MB8984:EE_
X-MS-Office365-Filtering-Correlation-Id: 711a47a7-0a4d-4f08-c6b3-08df51365ef4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|23010399003|366016|376014|1800799024|7416014|11063799006|261009223027099003|18002099003|22082099003|921020|10067099003|56012099006|261102123227099003|261021123027099003|261028144727099003|261021121427099003|261022105027099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: /pock778OSTL+sQ+n0kKNKAYXMvcKShEP6VjU0hZ89LeiGxLvmZwNr4tihB9dHuyxq4oGzYp2xznkyT7mxuLDlAVFwyn+MOGJw0ImRxKJSAAw4xFTr2p6K9pULI7W3lhcFti2XIuyl7GVhJZGITaY8Yc/RHqAUd8QB6vr2pR5UiCi3iEbHtWpyMVv2C1brH6qI28nV0pz1TkM9tvvxsSk1TBXQeTGOepf+5En7Vv8LBKSdArV42tPLjDp6Q9Kvqxe5CwvFxKA5ussj7gBENs2tr0RnA2iBZvcl2PXZ9e+hPA9pDvGOetvOoPDswcwzCj5EtILW+qAW3+G3iV/YUgmRIf5qIZWkWHdmTr5M5UeYriNzVMOkavyBUjqJ4DlU1sMDhkr0zCjLQnEYw5HCMtv/iSGSWsuLkFz/jpSc8LE3wH8EOIDfN0i69RyAFj2oQ6PnvJXYb8gh3ie8Dj6OvpPCy2rwsnMW7gRgDizjgLJ33r2cSZx5ndNe2oX5HpXcb4FiOkzqKghYKK+0jrFMTLjuOSNDKOmI6Z6wdMns0GfJ7NFy44c3YVxPC5llxbmQq8pV2PAqGAd8/AkzIIMDXcUKc1kzPVLzQwhJl95Wg9TnK8yO8+FWucDAuMzWdCFS/EZOIE+iHmSPIboUOH4YaWDVcHS2svLJefkaV3lAonhceCIPRNSs9q+WceRLgJbuSAtYhj/YgYSroNIFo6p5ZFIw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB6858.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(23010399003)(366016)(376014)(1800799024)(7416014)(11063799006)(261009223027099003)(18002099003)(22082099003)(921020)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261028144727099003)(261021121427099003)(261022105027099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Zis2aEQyV2N5Rkw1SDJvV3RvM0M1QzZsczQ2VzNJOUFteFNjVW1sL2svZmoz?=
 =?utf-8?B?N1M1STNvKzNZS1hGc0tqNmtmU1FIaVVVVGFNaEVWOHlQNFBSRHVmcUwyRTdI?=
 =?utf-8?B?VEtMazF4UW5JMWw0Y01wZU5tajZleHhCZ0RLMDlxYXI1QVpSRTRwMzBIVmhM?=
 =?utf-8?B?TGR5S1E3ZUJCSFBpaXl1Y3F0NnJvdm9qU01sUXVxQzVvZ1BxNmJwUE5tYXI2?=
 =?utf-8?B?UHhZT3k0OWZkdHF2M3hCTU55d1hNR2RxWlBYblZ5anh6Wmk2ZTBtMzd5aEsw?=
 =?utf-8?B?dWhvdlRkeVgrY29oR0lwV2lkcWZpa2lIOHRXZ0NpWUIzMFN2MlVUbDUwbG9l?=
 =?utf-8?B?cFpqenlPaVJrNHdoTVdvMm5CdE9HVWFGaDd3OWlnT1RXT0o3T0MzSWNKaHNq?=
 =?utf-8?B?dTg0MHFWdjdxVk8wOTB5a0NVaXJZSkx5bjQ1d256OUE0WC9SaDFhTzJxdGMz?=
 =?utf-8?B?Z1RNR0k3NFZpdU1hSklyVkNRSzVIbzFIS0hEbnZJRGlrTzhJV1NNWlA0L2dW?=
 =?utf-8?B?T0p5c1VyYUdSL3pjWXNnV2ViL3dPajF6UTFvUUI5Umg0aGM2UzRrb3JLWlRI?=
 =?utf-8?B?eEZsUDd1OEVjNGh4cGtYN1NyNUo3OEhTS09rY3lDSmc1ZExRdEd2WHcwa1hD?=
 =?utf-8?B?VllZcHlhMm5saE5BYlhWZ1FQanlmbUVnc0R0NTJ5Tzh6VCt4cG5jL0dzNCtF?=
 =?utf-8?B?NjN0NkxERjU4SnoxUDdvM1JveDhCVDdDRDNNaXdnbnpRNWFxR0Fwa1JEcWJ1?=
 =?utf-8?B?My9McW52cFpmSXVlYWNYOG9rNURMdkRQSFIvRnA4c3RsWk8rYlN5UFJ5dk45?=
 =?utf-8?B?bFlMWlB2S2V5MURzbXN1aWg1cXpVb2tUcUxzZEM0T3E5cEtCM1RwZ1BDdXdo?=
 =?utf-8?B?dC96dFZCc2RxaUJ4MnEzNHVXelR1bDFhWkd3UGhicksycDZaYnQ2OWZDOC9F?=
 =?utf-8?B?ek8wYXl2eDgxa1RMSDVzdTJGRzE1czI4bXVVOUgwY21PM2I2TFVFejU5cE5k?=
 =?utf-8?B?WklkUDZvY01WRnNVNjNpQmJyOHh3U1l6cXEwUkR0TWtIclV0dmpaOXBJOHRC?=
 =?utf-8?B?NU43OXZPU0tocnhqak5HYkd4RDRmejhPOGhGeWE0SW5GZWFPTTAyTHQwRWhP?=
 =?utf-8?B?b09ObDZWaTVraVAzUUtxSGkrTFYrY0ZoVlNFdFF2RTNxTmR5RzkvaDNCb1VF?=
 =?utf-8?B?c1c4UmI1TDUzZjRWM21lNzJ4QUM3US9STjAwa3pObXVuZENBNWhvdUpRQytn?=
 =?utf-8?B?TzdmTjRUTkI5QmhwTXE3MVlIWWhpNjFZQ29hOWpwakhPdi8vNlM3N2l4S01j?=
 =?utf-8?B?SXJWb1B3MEhoSUp0eWxvUXhLdGRpcEc1Qm5NQU1waElTQ29zSDlWc1VZUnVR?=
 =?utf-8?B?RUU4QTBBeSs5MXBrT1dac0pHSlRKT05GeTkzYmtvRGpFU1BOeEtjalo5bGtH?=
 =?utf-8?B?eWh6RVRGMG1FZk1rajhjWGptNjBZbUJzUFpoY3BqYWtsV3dXS2h6RmV1c3ha?=
 =?utf-8?B?SW5nWDRzYVo4bVhBdU1nT0UvakFDcVJ3ZUJPQW1iRmw5ZXJ4RTlXVUwrVnFi?=
 =?utf-8?B?eFlLdU4vTndLMGUvbG1RYmJhTVZoNTZJZzd6SThXZ3A3M0VmbjZNaDE5OWV5?=
 =?utf-8?B?SldiVHArT1Z5eXp4N2tKZUcvanZqa05WemUzTVBSWFZ5eTFoMHdXTkRVZmMr?=
 =?utf-8?B?SjV2UjhNN0psZENoWGxnOEovN2pJOTVRVUkwbnRJWGJHNi9KOVcyd0FZMytj?=
 =?utf-8?B?Y3RrdUo4WXBZcHhYS3o2Ynh3cVJ0czZGd2wvdFRsY0MrNS9sZ3pRM2EvQmU5?=
 =?utf-8?B?UmpmV3JSaHhpVVkveUFuTHowd2FQb2phTWZyU3hvSnp4d3lCL1VQdk96UzNy?=
 =?utf-8?B?NHJ5clVUMndEWXlYZnQ4SlNPb3NueVB4QSs2RGtyTUo0eVZEMWJrMjdUdHVC?=
 =?utf-8?B?ZVJEaFhZQnl0NXJyRzYxTk5wL0k1QTBoTVBnRE10SFdGSnJwaEUvM3NheTIz?=
 =?utf-8?B?UTBqY3NmMEZsMndjSE16YnlseGxubGR0VG1JUWxreWhEd3Nwd3E5dzE4MS8r?=
 =?utf-8?B?a3dBUm04K1I2MmtNeGhUMTN1bXJMTFNhVHZsa21ic0dJMkMzTDFxME5kQW52?=
 =?utf-8?B?clp6cjZ4SEs0azVpOTh2R3NJKzVIb25LRkZ3eXBTT0VaRUdndHpWVS9HY2ll?=
 =?utf-8?B?R1FyMGxpbWhaenZQUG9BUlVTZURZVE1xQ3ZBd29VOCtwTi9Ec3pROEFkZm5N?=
 =?utf-8?B?cE5BNm15b3FnNGRhd0hTTFh0Q293ekJERklkNFZhVXpqNUNyNjQvcHZQU2xa?=
 =?utf-8?B?aHNZUDZaNWg3WGZKTG1CREd2MVhaOHlLbmpZd1dsQ0xpY0FTQW02dkxyWWha?=
 =?utf-8?Q?rKwY3jo8Tw+TC62JIlDnnTOUesR+MfKhnn7YchzI+SZeY?=
X-MS-Exchange-AntiSpam-MessageData-1: TtxavULva+qNmw==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 711a47a7-0a4d-4f08-c6b3-08df51365ef4
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB6858.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 12:10:07.6168 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LMIm/CrQT8p1cjYDQMuhunR7xYImQEbUjEQaT4XJ9ye1W4xiOaS1odh0oOtxiM8vbhGV0kuyrF2yki0PBl64lg==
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

Use Zeroable::init_zeroed() for the remaining fields of
GspAcrBootGspRmParams and GspRmParams instead of naming bindgen padding
fields, as the r000 bindings replace those padding fields with reserved
and zero-defaulted fields.

No functional change.

Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 drivers/gpu/nova-core/gsp/fw.rs | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/fw.rs b/drivers/gpu/nova-core/gsp/fw.rs
index b08f0834ca91..74e642e11afc 100644
--- a/drivers/gpu/nova-core/gsp/fw.rs
+++ b/drivers/gpu/nova-core/gsp/fw.rs
@@ -1263,7 +1263,7 @@ fn new(target: GspDmaTarget, wpr_meta_addr: u64) -> impl Init<Self> {
             bIsGspRmBoot: 1,
             wprCarveoutOffset: 0,
             wprCarveoutSize: 0,
-            __bindgen_padding_0: Default::default(),
+            ..Zeroable::init_zeroed()
         });
 
         params
@@ -1277,7 +1277,7 @@ fn new(target: GspDmaTarget, libos_addr: u64) -> impl Init<Self> {
         let params = init!(Self {
             target: target as u32,
             bootArgsOffset: libos_addr,
-            __bindgen_padding_0: Default::default(),
+            ..Zeroable::init_zeroed()
         });
 
         params

-- 
2.56.1

