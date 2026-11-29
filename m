Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDA13606A31C
	for <dri-devel@archiver.kernel.org>; Sun, 29 Nov 2026 02:56:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=TonhysEF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 374A010E72A;
	Sun, 29 Nov 2026 02:56:42 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012027.outbound.protection.outlook.com [52.101.48.27])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B49BA10E40D
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 02:56:13 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OCI1skXo46rKvrGTp9rJuEgxkxa0vh2DSq67nJ4Qqe+NXLtifLtzqzNwMRTwgRRowFAVEj32LOHhIdcHQ/7XS0JtBXgcEDbzJRv909cwTwxaOeuQ5KhODORbp5VPhJYG+5teME7gsdaR3qAw+Hekb27zN8gba5esQrBd5mALkmWWiJCMPW5sIRZdzdHgbUPF+zCr0WTI4i28lKhRV1PmGHVAJN5EuNe6u0SyRs3qgAzoVduM31lSByJIdLL/LiwI5TEtQXtoxmlRloeyjAUgo+M1ePHUofY0W8SUHSHgyMOCDMrFDFl3ZCvntTsYU6XZKPvMKGkWWkN3sE38ccs+jg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=n4U9WxjLk2WB9fDU0nD3RRBo3TrPN52TmLF1QmGAKVU=;
 b=H/PvJpSOeZzUH7MUxglD9TKJYBDOh+J25gh3RRLISjHzA1LxjBaAV8MyMOhMOtLiHvE2E7OWGbnllgJANTr5opV7vbsKLhWJXmAY8vc4zib37f4tdVYD/SVxmsqNVl0prI7REhLbJsjgugu/wRwKuqNGZYUSTO4NjXH4BCCF3W/HqGicUsSxpXRp6zVY80J+FYrTkAhWoynhMD8HD4E38d7DPKbv0/Rm72FucCyiwcq63NlbS+s0PtCbGrC6eu5sRI7W+A2HllXVsVuUNCldjNfPthBSslPRwBBJK4CVk1YzpRZV65/OkN3ZMZGcoPdoPUiqGqPv8x8sRAsTATC30Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=n4U9WxjLk2WB9fDU0nD3RRBo3TrPN52TmLF1QmGAKVU=;
 b=TonhysEFlMlo1MWf5STw9SN+/UkKzZIMd/g5vN1wMzVuUbhYgIOnuvFqDmjBTtcJXKquS34P/AcNV+PSkgI+rRj/HYNiM5xQ2E8kMgrac1eWAZhdLtLOjCA9oZ2GcLSxd5K46xuTUYUdY4lWbCFUz0KUAosrQhfGx/LqSLhz9b8EAv8/9qTvvUX3ci4LQBcUx1mManLuHtNO6lQCuWtc7YdEVEUf6alNzi1ZqbLEJJ5b3IKnjAmI3cwroV7l0VdbAF2t4jPOV1EWgHAXIa2duCJlkG9/gMtJOcC9kqGs6HKAPXPXdHwlOvgwqbASPnb+Y2zFXUQdSh8Z1f1iOttVSA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 SA1PR12MB7221.namprd12.prod.outlook.com (2603:10b6:806:2bd::7) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.11; Sun, 29 Nov 2026 02:56:08 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0662.007; Sun, 29 Nov 2026
 02:56:08 +0000
From: Eliot Courtney <ecourtney@nvidia.com>
Date: Sun, 29 Nov 2026 11:55:47 +0900
Subject: [PATCH v2 3/6] gpu: nova-core: remove some dependencies on
 FalconDmaLoadTarget
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-boot-rework2-v2-3-622f3560e18a@nvidia.com>
References: <20261129-boot-rework2-v2-0-622f3560e18a@nvidia.com>
In-Reply-To: <20261129-boot-rework2-v2-0-622f3560e18a@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 Alexandre Courbot <acourbot@nvidia.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Eliot Courtney <ecourtney@nvidia.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: TY4P286CA0057.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:371::18) To IA1PR12MB6411.namprd12.prod.outlook.com
 (2603:10b6:208:388::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|SA1PR12MB7221:EE_
X-MS-Office365-Filtering-Correlation-Id: 10c6b2ac-d847-444e-ac02-08df4dc450d7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|10070799003|1800799024|22082099003|18002099003|10067099003|11063799006|56012099006|261102123227099003|261028144727099003|261022075727099003|261022105027099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|261022115727099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: CbPxlNtFVmrdsybvA3V7R3C5SeKFdL5Ex5RkoYyGJCeIerf0NgKgtIYDONUJvFpwA4wGX/R6jWaLS7+zS7ABlGvloUl+FNeCiqRnTHsg83pYVAIhSDjo3yVo007YU97ADdhDW5gVz8K+vS9SDKt3mR1K114zrBRIRLprBrgRESszDjJESxxZMxcKwDBBczKiUb1sbG7U8vKbu/xQIz10q3Gn3qg3+Tx5DdASvY/5vfiKa7y+VWdGUhtp83+uzMkz8R9jfDQMKpRgsxSz83HYWqgDkRMV7ssTUyYAB9e0G+CHCGeqCe7f+ibduKlf1rnH60fEEDAtoiPqpqjEogbnH318SZYKSF4H/jqx6aviHzcX7D5CstjqKZmImhULRQV3QVWRCOR2G1sd16fS6Fu8bpyIhjHCWIIauWE3y8DZFLbXJ5kKP6IfkPpI7HZYfvv9sC5TT8njaGT2vstEjSmnNdV4v6ucKJPxsXRJlL/jRzEibHqnT0Kj3ueOmBuEIgI9Gk3dpdpbfeHWz//zdzy9HuPm4gcnURjp6N0Z1yW1/T74aV9gIrq9yiRK9C6nK8lkpyGzDCvFjoNeDkBtrZKTmCfXl5Btpi3RXM+sqXHuaptFOYtF2SQZMcsN3rJmnBgdMqPGaPcPWT+pDQEnAJNTrb9aivV4PtpmKkju0Dna4lI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(10070799003)(1800799024)(22082099003)(18002099003)(10067099003)(11063799006)(56012099006)(261102123227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(261022115727099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RzJkYm9YdzFTUVFXYjJiZGxpT044cUlVcnhsWCtZdUVwTHZMZHpvaTFROXgv?=
 =?utf-8?B?Z09nL0JNY29iV3BuMkFrRWRzZXBTRERld1dLMjB0QVlZNS91djFHNktET3BO?=
 =?utf-8?B?cmRqb3lnU1dnV2IxY0JndWpyTVRLeXR4N3lkNTMrUVErSFhvVFdDZVk5eEk4?=
 =?utf-8?B?cnhCdDFEamg4Ni9QL0Rab2lTUW8ycVJEMFNsdzNaRXNxS3VzVnVYcUVWYzhH?=
 =?utf-8?B?eGt4SW82SGVBT29NNjBWNUY0RlducVBMaVJzTTY4MzcyTTVlYkZLa0xwQUEz?=
 =?utf-8?B?aDgvM3J6NTdrVGcvdVN4Qi84ZCs0RXBndjJuOHlXaXN3ckxlZHA5RThkZzZR?=
 =?utf-8?B?Q0lHQTlOY1crcStzTlF5ZkxDUEE1RmZjZTIzTDhOK0R6MFYvV2twcGtjb0E2?=
 =?utf-8?B?YlM0Vld6a1RWTXl0UU1vMWhWaFREbjNYREZ0U0NrWGdEejR3OHkyazkreDRO?=
 =?utf-8?B?K3Y1K1F3MzQ0aGlXOVZtd0ludGQ4ek5MSno0Y3Q3K1ppR2VSbjRRSWtHQlVK?=
 =?utf-8?B?bHdVZ1c0Ti9HMVZDcFUwYVRHMXFsRGtCTmdCS2h0NWdCTWZqM3pzUXdpQ2du?=
 =?utf-8?B?NndsQTFoV1o5L1NaeDN0emxBbGcxWVhlS0ZPSG8zOUJIaElTVXVkcE03SExr?=
 =?utf-8?B?WWM2U29qMzJQWExmM3pwWDN0U0NkMjdmZGNZWmNiR0MxZFc0NW1Tak9RQi80?=
 =?utf-8?B?Z294NXVaV1FhUVNYYXNDZWEvVUVFY1QzUzZ2bGQzNUNNN2Juek0xQ1BneS9H?=
 =?utf-8?B?UmNkUkFkUXkwNWJzV3ZVN0RhRU10VGNFM3A5TkJNbU5uK2F3WmNHR0t0cWd3?=
 =?utf-8?B?djB0OWIvOENiVnl2RTJQeHRPQm82MWtFVVAxSkVMVDkxUUErV3lNenJERGts?=
 =?utf-8?B?N2pIVDJOYURqRURjelFidVZpdkFFL1pIR1NUenNjSVQzYjA4N3R1M0x1U3Vo?=
 =?utf-8?B?bm5NRmZONGgvMEx6VUt2Um01OW1uSmxNRysvd0p6Q211TEpEYjRIWUZaYUM2?=
 =?utf-8?B?b1JtblZQSzl1emtRTUtpZnhQWWx4clVVUDRUVzlKOTVsaGhpczVMcWR5Yk1a?=
 =?utf-8?B?RkFySVYzRmRod3kyRHVWM3JTVFluaUxpNld0VUUvaG5nMndaWkNhMFJiUDNz?=
 =?utf-8?B?OFpKUWI5Q29VVGl4dkJtdllIY09QUzRFVFhmMmN4KzZNNkF4WW9hamdHSTNF?=
 =?utf-8?B?RjArSElIOU43ejdHYTlBc0o0K2pHMG1YU29VRTBpdk1MNlVhdGV0Sm5Edm1a?=
 =?utf-8?B?T2NWeDBkUW1xMzFBQVZjSGdFUFZXNGNBNENhMVZIa3UwOEdBRThUMGNad2Zk?=
 =?utf-8?B?YTFiMW1XZ2Erd1p5Z1B2dndoTEt6cmtwZ1phOUpYZmR1cVNNek0zYUlsdXdR?=
 =?utf-8?B?eXNNcjQ4b3BaVHhTYms0SVViajhtRmU0SXh2L0RVYjNacHpDS1JqQmM4VjVQ?=
 =?utf-8?B?ckE0SC8zNXhPWHdsZGlZa2pZUDBtcFlpNGEvVWlYMGNaKzlPZ0xVQ0M4QXJZ?=
 =?utf-8?B?b2FEb1ZsMGVGSnFzS2ZEMUxGbno4bHhOQ1J2NmJ2QjNDbUNXOUdZZnFvTU1y?=
 =?utf-8?B?dkcxU2owZzZBY2g0RDFMYUNHc1hyUmsycEhrcFcvZFgva0ZPa1FYeHNEYTVI?=
 =?utf-8?B?bjVzZHFtSkFwTExoYkNFWDh2cnZ3VEJFcHJoQjc0YTc5dzlHSzFTTXlNeUU5?=
 =?utf-8?B?MmRwTzRyZ0lUNUIzOE5KTGR5UzBaREljSmZDeDVXenFpUjJWMnhkSVMvT1VI?=
 =?utf-8?B?cDZqczRmbjI5dVU0ekNrTHRmSjFsYlQzbmYzaTd6WDk0RE5hNEpXSDJHdWR2?=
 =?utf-8?B?dW1NTUFuWENVbTlic3JubW5CRStFamY0TW1rWFkzb2RLS3JPN3BHZnJudUUy?=
 =?utf-8?B?eVRiT2U1OVpuSnZMQm92ajRmNEVpTHZ2NzJGVFhGMXFOYTNicnhGM1ZvMU9W?=
 =?utf-8?B?aGkzMW9SNGh3L2orTUV1dWFIOXN4MEliQmJEeGZqUnNoUVpzbERiVXY5ejJJ?=
 =?utf-8?B?U2N0eld5NHQ1Q3FlVVpMS0t6WERXNjVSZ1dUanBlOGpJZUJ5OXBZY1REN3VD?=
 =?utf-8?B?SGpCU0VpVGh0ZGRsTUJsQmF6SUF3T0RGWkJJK1NVbkNpWDNlZkp1aVFjc2M3?=
 =?utf-8?B?Y204ZjJYY2VwRHNFRnBCcjdzQllqYTQ4SVRkTTZSZnUzN1hpZmc3UUIvZ1Q3?=
 =?utf-8?B?WlRSQzhJUkt1TGJCZW1yVEJrUGE5aFlaNUtjZnBWTURhRDVreU1CRUdHdk9p?=
 =?utf-8?B?VWJtU3d0bWh2WnRnUG1FMFdDUVlKSkZFSTFVczJOeDdJc3JkWUF6RVpxQ3hM?=
 =?utf-8?B?TmtDc0pLcmR5Z1VVLzV2UFFrZWd5ajBVa0VXSGp0cFJkc25qT2ViS0Q3SStx?=
 =?utf-8?Q?RYhoIZZ5b/CPaOUIXs5WYx+YqLZgn7VR/U1QNZMI4JX4r?=
X-MS-Exchange-AntiSpam-MessageData-1: Hzrmoy+2DcQciA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 10c6b2ac-d847-444e-ac02-08df4dc450d7
X-MS-Exchange-CrossTenant-AuthSource: IA1PR12MB6411.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 02:56:07.9972 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Q16lqXCpoG2076lT7eLyJMPGhGyzNIAWRmCs3sgskibdrA782p9TjiQFp/7IfORmZ8PYWwg6SyrDZj15orZPAg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB7221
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

In order to remove `FalconDmaLoadTarget`, remove usages of it in
`FwsecFirmwareWithBl` and `BootloaderDmemDescV2`. `FalconDmaLoadTarget`
ends up non-orthogonal with `FalconImage`, `FalconImemSegment`,
`FalconDmemSegment` which are added in a following change. These three
new types take over the job of denoting where code/data uploaded to a
falcon is stored and where it is sent to. This is part of making the
locations of where the falcon data/code is represented separate from how
it is sent to the falcon. `FalconDmaLoadTarget` conflates those two
things.

Signed-off-by: Eliot Courtney <ecourtney@nvidia.com>
---
 drivers/gpu/nova-core/firmware/fwsec/bootloader.rs | 49 +++++++---------------
 drivers/gpu/nova-core/firmware/gen_bootloader.rs   | 42 ++++++++++---------
 2 files changed, 38 insertions(+), 53 deletions(-)

diff --git a/drivers/gpu/nova-core/firmware/fwsec/bootloader.rs b/drivers/gpu/nova-core/firmware/fwsec/bootloader.rs
index 461e5e6f7899..1efcf7a8624d 100644
--- a/drivers/gpu/nova-core/firmware/fwsec/bootloader.rs
+++ b/drivers/gpu/nova-core/firmware/fwsec/bootloader.rs
@@ -19,7 +19,6 @@
     falcon::{
         gsp::Gsp,
         Falcon,
-        FalconDmaLoadable,
         FalconFbifTarget, //
     },
     firmware::{
@@ -28,6 +27,7 @@
             BootloaderDmemDescV2,
             GenericBootloader, //
         },
+        FalconUCodeDesc, //
     },
     gpu::Chipset,
     num::FromSafeCast, //
@@ -52,61 +52,44 @@ pub(crate) fn new(
         dev: &'a Device<device::Bound>,
         chipset: Chipset,
     ) -> Result<Self> {
+        let desc = match &firmware.desc {
+            FalconUCodeDesc::V2(desc) => desc,
+            FalconUCodeDesc::V3(_) => return Err(EINVAL),
+        };
+
         let bootloader = GenericBootloader::new(dev, chipset)?;
 
         // `BootloaderDmemDescV2` expects the source to be a mirror image of the destination and
         // uses the same offset parameter for both.
         //
-        // Thus, the start of the source object needs to be padded with the difference between the
-        // destination and source offsets.
+        // Thus, the start of the source object needs to be padded with `imem_phys_base`, the IMEM
+        // offset at which the code is loaded.
         //
         // In practice, this is expected to always be zero but is required for code correctness.
-        let (align_padding, firmware_dma) = {
-            let align_padding = {
-                let imem_sec = firmware.imem_sec_load_params();
-
-                imem_sec
-                    .dst_start
-                    .checked_sub(imem_sec.src_start)
-                    .map(usize::from_safe_cast)
-                    .ok_or(EOVERFLOW)?
-            };
+        let align_padding = usize::from_safe_cast(desc.imem_phys_base);
 
+        let firmware_dma = {
             let mut firmware_obj = KVVec::zeroed(align_padding, GFP_KERNEL)?;
             firmware_obj.extend_from_slice(firmware.ucode.0.as_slice(), GFP_KERNEL)?;
 
-            (
-                align_padding,
-                Coherent::from_slice(dev, firmware_obj.as_slice(), GFP_KERNEL)?,
-            )
+            Coherent::from_slice(dev, firmware_obj.as_slice(), GFP_KERNEL)?
         };
 
         let dmem_desc = {
-            let imem_sec = firmware.imem_sec_load_params();
-            let imem_ns = firmware.imem_ns_load_params().ok_or(EINVAL)?;
-            let dmem = firmware.dmem_load_params();
-
             // The bootloader does not have a data destination offset field and copies the data at
-            // the start of DMEM, so it can only be used if the destination offset of the firmware
-            // is 0.
-            if dmem.dst_start != 0 {
+            // the start of DMEM, so it can only be used if `dmem_phys_base` is 0.
+            if desc.dmem_phys_base != 0 {
                 return Err(EINVAL);
             }
 
-            // Start of data section is the added padding + the DMEM `src_start` field.
+            // Start of data section is the added padding + the `dmem_offset` field.
             let data_dma_base = firmware_dma
                 .dma_address()
                 .checked_add(u64::from_safe_cast(align_padding))
-                .and_then(|offset| offset.checked_add(dmem.src_start.into()))
+                .and_then(|offset| offset.checked_add(desc.dmem_offset.into()))
                 .ok_or(EOVERFLOW)?;
 
-            BootloaderDmemDescV2::new(
-                &imem_ns,
-                &imem_sec,
-                &dmem,
-                firmware_dma.dma_address(),
-                data_dma_base,
-            )
+            BootloaderDmemDescV2::new(desc, firmware_dma.dma_address(), data_dma_base)
         };
 
         Ok(Self {
diff --git a/drivers/gpu/nova-core/firmware/gen_bootloader.rs b/drivers/gpu/nova-core/firmware/gen_bootloader.rs
index cfc1b99c015c..5dea98220e9d 100644
--- a/drivers/gpu/nova-core/firmware/gen_bootloader.rs
+++ b/drivers/gpu/nova-core/firmware/gen_bootloader.rs
@@ -22,7 +22,6 @@
         gsp::Gsp,
         Falcon,
         FalconBromParams,
-        FalconDmaLoadTarget,
         FalconFbifMemType,
         FalconFbifTarget,
         FalconFirmware,
@@ -30,9 +29,12 @@
         FalconPioImemLoadTarget,
         FalconPioLoadable, //
     },
-    firmware::tlv::{
-        request_tlv, //
-        Tlv,
+    firmware::{
+        tlv::{
+            request_tlv, //
+            Tlv,
+        },
+        FalconUCodeDescV2, //
     },
     gpu::Chipset,
     num::FromSafeCast, //
@@ -91,29 +93,29 @@ impl BootloaderDmemDescV2 {
     /// Creates the descriptor of an image whose code is at `code_dma_base` and whose data is at
     /// `data_dma_base`.
     ///
-    /// `imem_ns` and `imem_sec` locate the non-secure and secure code in the image, and `dmem`
-    /// gives the size of its data. The code DMA object must be a mirror image of the target IMEM
-    /// layout, because the bootloader uses the destination offset of each code segment as its
-    /// source offset too.
-    pub(crate) fn new(
-        imem_ns: &FalconDmaLoadTarget,
-        imem_sec: &FalconDmaLoadTarget,
-        dmem: &FalconDmaLoadTarget,
-        code_dma_base: u64,
-        data_dma_base: u64,
-    ) -> Self {
+    /// The code DMA object must be a mirror image of the target IMEM layout, because the
+    /// bootloader uses the destination offset of each code segment as its source offset too.
+    pub(super) fn new(desc: &FalconUCodeDescV2, code_dma_base: u64, data_dma_base: u64) -> Self {
+        // `imem_sec_base` is the *virtual* start address of the secure IMEM segment, so subtract
+        // `imem_virt_base` to get its physical offset.
+        let imem_sec_start = desc.imem_sec_base.saturating_sub(desc.imem_virt_base);
+
         Self {
             reserved: [0; 4],
             signature: [0; 4],
             ctx_dma: Self::FALCON_DMAIDX_PHYS_SYS_NCOH,
             code_dma_base,
-            non_sec_code_off: imem_ns.dst_start,
-            non_sec_code_size: imem_ns.len,
-            sec_code_off: imem_sec.dst_start,
-            sec_code_size: imem_sec.len,
+            // Non-secure code always starts at offset 0 of the image, so it is loaded at
+            // `imem_phys_base`.
+            non_sec_code_off: desc.imem_phys_base,
+            // `imem_load_size` includes the size of the secure segment, so subtract it to
+            // get the correct amount of data to copy.
+            non_sec_code_size: desc.imem_load_size.saturating_sub(desc.imem_sec_size),
+            sec_code_off: desc.imem_phys_base.saturating_add(imem_sec_start),
+            sec_code_size: desc.imem_sec_size,
             code_entry_point: 0,
             data_dma_base,
-            data_size: dmem.len,
+            data_size: desc.dmem_load_size,
             argc: 0,
             argv: 0,
         }

-- 
2.56.1

