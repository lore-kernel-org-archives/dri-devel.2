Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0136A606A6A6
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 09:29:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=RO2WRVbo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1989D10EE03;
	Mon, 30 Nov 2026 09:29:35 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012043.outbound.protection.outlook.com [40.107.209.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 461C410E24B
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 09:29:19 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IKXjV6A1ctKVp/p1u6NJhRZSHxZKgH7A+SyxRq+ImtXJtdnVf0gRVOnMP5k1HyyC045uknDj7+05FnkJnIdUOk6zvUQvh12kz4dJIGR/GuTvzhST9dumDmfSZkVJSRMF6jZnAjtOJ4kcJB2dr7z6AcQ742ciG2LADEfLuR4+dmfWcOxPRzIO5KmkP17euEuXd2GApBJ+73FJLrAba9ezGlFPtrbF3dexM5fiGXxo/kuRgtCYhdJP4p03b4SORxmToxVKPh+rFfhF2Ss6fo+qFbT0jUMWotPzkWEkWLfHk8e9kgFPNbJ0e6UKnEDALjg0+uZ7jn4dItFpqhcIkqkpPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JK1dlMr2Y38zIarhlYLZaT7l5GJFMwO4pbToWaE2UDI=;
 b=pVYHW6qGnG4+0xM9Alv47A44GYWOzNHQQGVu93uqnw4wFkhnIrv2jf72mJqF2i2Q+iQlpZzPyu2PU7GAzGicOz6Pu22HpyPzM3L3rV23uY5HWLnZauzoHhQk492qhgTcZcAQDtg8WVicmebrhXYrO16I5W1eM15C7G7mFWY6e3YBR5HJBlewmfozkYaBpdObwdP3/pMbyUk0JVRqW7OQqZqfWWsWphbFDjxilvSBWqK9RK7JtL/+ptf8en1YgSKGCTePYs3OMRLwfFwIAT0pNxR4Mx2lT9WH+c33sh3DeVp1bKh+CfqcE9LiPGJEVMEpysZxhOWFAm8pXmqMaJEO8A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JK1dlMr2Y38zIarhlYLZaT7l5GJFMwO4pbToWaE2UDI=;
 b=RO2WRVbom/1a9JTQndtCpLUupR3ZrU41+f3/+UvzAbg/9X+wK95z5WATCsZYe0crtSCHWN623bch0yb8lYLQ/jy6lqshG4ztp4JnYt2PTx8gXyrkAuA8agQ5VyWPqrJSYtFUyxo0U+xVzj7daFME78B7pqRvPwwS/zOhiypt0IottcqU1K5bZv9+n+Il6n4dxHZUNHaRgBcPn9OQCtOR1UDc7s9whXaEZAjXoO0K6X6HMCLP50dTS+6CKNg31oWYE/jzasE/QgZyG3NRVz64N7sPMXO76gHrLPI0HRcziEo3QVM2/QRmo8i+z9SJor2JiDthOBWgjwQKvEgw7qPGSw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 PH0PR12MB999113.namprd12.prod.outlook.com (2603:10b6:510:38f::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 09:29:07 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 09:29:07 +0000
From: Eliot Courtney <ecourtney@nvidia.com>
Date: Mon, 30 Nov 2026 18:28:31 +0900
Subject: [PATCH 07/14] gpu: nova-core: firmware: use `zerocopy` for
 `BootloaderDmemDescV2`
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-falcon-v1-7-cb94f87b5674@nvidia.com>
References: <20261130-falcon-v1-0-cb94f87b5674@nvidia.com>
In-Reply-To: <20261130-falcon-v1-0-cb94f87b5674@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 Alexandre Courbot <acourbot@nvidia.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Zhi Wang <zhiw@nvidia.com>, nova-gpu@lists.linux.dev, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Eliot Courtney <ecourtney@nvidia.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: TY4P286CA0091.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:369::10) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|PH0PR12MB999113:EE_
X-MS-Office365-Filtering-Correlation-Id: dac79fdc-c8f1-4053-357a-08df4ec461de
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|10070799003|376014|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261022115727099003|261021123027099003|261021121427099003|261102123227099003|261022105027099003|261022075727099003|261009223027099003|18002099003|22082099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: ZlPwQo75fxYuzvGZXRa3+BkM74Wk2TsV0zeRdxI9VUzXcnbkLRAQvLSoopLIy/49PSE5DkcGgN1Cfo5W0BOZVJn1qFM+N8oTURGLFFnd30v//amlTwOkp3KZgevaOn3v5DTxjkZxGnTpp1QVg321Fsqarz2j0+8odxoIz89v8K3MwDYaq2uZgbIJPpB7r17q35I2XQuf2LenKfsSuQQCZfnyi6ER4IrOgqlBv/f3K1tKS/SE0CQWdN/RvynGOpQJ4t2cFj8Pjb8/zEG/EVqEKxYKpvgFF1wvMQDeknqfQ5VFVC6NASuZSRhgLW6pQagQiEswXbxMkQc9z4YvnwfvcRTWS6NHV2RxIkiNWRkDRpCylvrN7NeQ9DKJnCb/ma8MguYqYMHdBLM/+4A0ehjDErLIi00QYDNRmiW9lccB1U5xeZ/QxMJofEPBrEvGMP6zR9v4lPJzRMNS1HnDI5VJIGarF9sG7ZwGeKwmy9Pd+kaUv8jBHRvLEJ7QIGtZIxl8Hx9+jZL4Dkix1OoP9f586xXkgGjxgjeiNdqOA/CO2Yw/FWaJ974lP0fpSGQPGXVVRZPFE8kVMbaDDGh8qXIz9TxAVFDNhTKjSCkK29I5IF/TLy90SDnfPuTg8aynwKuqoZ11jrfrZ8XK5SWFEeooTCuzNdUu48/80AuEYQ4RBTI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(10070799003)(376014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261022115727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022105027099003)(261022075727099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Y1d0cVhxcThCaGN2ODFsZXZaN0prKzJ3VTVhaW8wNldTSEI5Y0h3TDhlZjJW?=
 =?utf-8?B?UDVvVzBQL000TlhoTzEyVzI4N0o4VTBqRXV6ckNKMHZmSVRvclJ1TTZIVHBH?=
 =?utf-8?B?UzREM1NxcVB3aXVmU0gvSHl4OW1tZDJIajA3VU84dFFadFArZ3pGS0UvQ0hK?=
 =?utf-8?B?aXhaSnd1c2NpL1Z1TlRaeXRIdDBuT095bUczUVExUHhxeEZ1bW8vWjFNeTBa?=
 =?utf-8?B?WnhHakRUOTIwZEVvWDFtcisvL1RnR2RKWVIvcExhUXk4eTFVMGRVVHlrNUFU?=
 =?utf-8?B?L2ZjSGxDRUZ3cjFOaWJFN3JWOENaWE9xQmlsMWJ0cllhWGthVEx6eGpHVHRi?=
 =?utf-8?B?ZjFxSW56TG5uUm9JSG9MZ1RCS1VhYmtMM2ZjNk5Ta0ZxanNPMC9reXRPbUZz?=
 =?utf-8?B?SE9DcWN4a3hzM0poeHhkSDlkSmRyT1hYMXNySkpia1NZLytOK3ZLWXRnSnJG?=
 =?utf-8?B?L1Rkd3dlTElXSmFEYzJWN0plS1AyOXc0WFowMTNVcXZVaWJZUVErV3dxSEJa?=
 =?utf-8?B?R1Nta21SQWhnaE5hNDBCWmRvRi9oOXJ0Z3o2c0M4aDBTWWN3TGhyK1JaSVVx?=
 =?utf-8?B?bTdSQnN5ZGZmMGp1K3MrMEJuZnU1UXFvZ0lxZkJhNDZCR1F2M3FJN1RCTUEw?=
 =?utf-8?B?VStJODYxbkh5VENJVUNqQktUVzRtMktPZ2NBYk84VFJpWXY1T2RVQ2lCVlY3?=
 =?utf-8?B?ejFPSDk2L2hJWXNYSkhMYTZacDJ5b1VUWUZhZ2d0bFA4Y3BXc0hVTDJRVHU1?=
 =?utf-8?B?MlA2a1pjb3ZsQ1VHUi90c0d0UFJBMkphUkY5bHBRT1V1bXpEVDdISTc3WXZL?=
 =?utf-8?B?WTE4LzFJS3VDY1k4NkIrKzdLMmpkUjJTRkpVS0VkS1ErMHlNeDFmUFFqZnBC?=
 =?utf-8?B?cE43aHVlWlR3eEpJQ0NZVk40Sm9HQTBlRVppeExzd1Z5TnB2N05tY3lGV0p0?=
 =?utf-8?B?OThaMG16OUptYWE2ZEtOSTJic085aTBqQnRFT0NRTUIwUVhZc1FyUUNHM2JE?=
 =?utf-8?B?R2F1ZXdIMkt5OThCOWVWWU5Jc3pBNVJ1cGp0d1kyMXNsNkkwZlVDdkhyWDVi?=
 =?utf-8?B?RGlDWEpuTFhjMDN3bEhMaXM0elR0eUVXRnpncGxPdjFrZm1nbTBYYkkxNDF3?=
 =?utf-8?B?WWJqUVR4ZEg2RWsxQW1KeFZ5OVB4bm53eFdaazJmZEpQcjNtd2V6SWVydXdQ?=
 =?utf-8?B?YU9oaEdMeHB5ejFSRG4yNEU3ZkZkUjBEOWgzaStTaEtKU1NKY04wanc5cmdS?=
 =?utf-8?B?aVdzZ3hVZis4VEczSEx5K01sT3pzQTVINlFUQmRBdjh2ZktuWXVIUko3ZnRv?=
 =?utf-8?B?UU1PSm40Q2Q1Vm90OGVWdkxOS3crbVo0RnlPWm0yN3FBVDZzbGUvbEZrdGk3?=
 =?utf-8?B?QVJnQm43b0s1bHRWMkxtSWdueE1JcWpQWGVENEs0cHpmQVJ5dXpKU0NHODNq?=
 =?utf-8?B?THZLeWtDNFo5VnZWbEZzaVlaKzJSZEdWVGJFRk0wTHRGWEJycisxejZ3aG1P?=
 =?utf-8?B?eWFMa0NtWG5ZeDVvamx1TTlhNnIvTis1YmU1cWNiYnR1TUczVkw5MzdTTjVJ?=
 =?utf-8?B?U0ZaREFzLy9BaEdiLzluRzVrUDhMRWJJTFhibkp1RDltQUZZUmg4Um81U3FL?=
 =?utf-8?B?Q21OSFNaRVdJamRRcjNva3daT2FxS3o4SXAzWFpZWmxWbzdMR2REdTZ3UnVC?=
 =?utf-8?B?NGVPODNUSDFlRm94UEVHUk83Q2RodFlid0Y3cHRBMUg3YlVSWVVINjJXRFFM?=
 =?utf-8?B?SDJYdVBiVGtqUTNwV0V1STM2VzRDenVKaWZoL0EvMHFONm9pYmJEWExOQ3Rz?=
 =?utf-8?B?MlVrWnZxSmFUSTBoOTNnWmlJSTN0QVVBZjhEcDd0QUxXUXNobmZEZFVYd0Nk?=
 =?utf-8?B?Q0Q2b04rUXU3MTM1NzAvdlk5WW5iMmdPQWJNbDFRRlRPL2R5cDE0MlkwTUQ4?=
 =?utf-8?B?eE1XeklQRUpKSUJla2EzRGlWK1ZqVE5yZWlRQmpHNGFpUGFKM0FYdGpiYTU4?=
 =?utf-8?B?TzM4S1VFcmpkSkxJbjdSdmxYQ1krMUowR2tRNG05Z2grNUh1K0t6WHN1REJQ?=
 =?utf-8?B?YUR4bW1lMERSeW5EVEdMS3IvbStTN3RETHdzMWpVaS84cDNoOS92ZGN5ZXV6?=
 =?utf-8?B?VzA1d1NteitIZkFTMEFTd0hMSXJpMk55V05hd0Nxdm85cnRVYkVEZ1ZqeWM4?=
 =?utf-8?B?YkhxT2F4cEhjRTA0bW1IeHdrRllJRUp4L0Vvcm9jbUlvcjdXbzkvY3NxQWtK?=
 =?utf-8?B?eDlmbzVIN243QUdEcFhNODJ0cWJBR3BuTDY0RVZTYVJ3Rk5ZbW03QkhMVDcw?=
 =?utf-8?B?cWtlcTRvbUlPOVFXRWdXSUFib1hJeGVNT2dKNUJMUnFmQ2pUYUFpY1laWlQy?=
 =?utf-8?Q?EXwVBJ1PSnMpof8CLXELbYKuGkQE31qwfcKXdW7yVhw+d?=
X-MS-Exchange-AntiSpam-MessageData-1: xZba4lv4HIXSgQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dac79fdc-c8f1-4053-357a-08df4ec461de
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 09:29:07.4151 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nl0TaMtu/AAoIcHlXYhr9P+0t3Z7RDncw9lQX1c6zesa1pIljfPzPpd7Uw9sOIUldQtwB6FrtNLJJm9ev9Yx1A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB999113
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

This removes an unsafe impl of `AsBytes`.

Signed-off-by: Eliot Courtney <ecourtney@nvidia.com>
---
 drivers/gpu/nova-core/firmware/gen_bootloader.rs | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/nova-core/firmware/gen_bootloader.rs b/drivers/gpu/nova-core/firmware/gen_bootloader.rs
index a598eb451665..7e53f287ca2a 100644
--- a/drivers/gpu/nova-core/firmware/gen_bootloader.rs
+++ b/drivers/gpu/nova-core/firmware/gen_bootloader.rs
@@ -12,9 +12,9 @@
         TryIntoBounded, //
     },
     prelude::*,
-    ptr::Alignable,
-    transmute::AsBytes, //
+    ptr::Alignable, //
 };
+use zerocopy_derive::Immutable;
 
 use crate::{
     falcon::{
@@ -46,7 +46,7 @@
 /// This has to be filled by the GPU driver and copied into DMEM at offset
 /// [`BootloaderDesc.dmem_load_off`].
 #[repr(C, packed)]
-#[derive(Debug, Clone)]
+#[derive(Debug, Clone, IntoBytes, Immutable)]
 pub(crate) struct BootloaderDmemDescV2 {
     /// Reserved, should always be first element.
     reserved: [u32; 4],
@@ -123,9 +123,6 @@ pub(super) fn new(desc: &FalconUCodeDescV2, code_dma_base: u64, data_dma_base: u
     }
 }
 
-// SAFETY: This struct doesn't contain uninitialized bytes and doesn't have interior mutability.
-unsafe impl AsBytes for BootloaderDmemDescV2 {}
-
 /// The generic falcon bootloader image and its IMEM load parameters.
 pub(crate) struct GenericBootloader {
     /// Bootloader code, zero-padded to a whole number of falcon memory blocks.

-- 
2.56.1

