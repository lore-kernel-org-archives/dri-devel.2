Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 593F8606A337
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 09:29:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=e0IGKafn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C518410EDF8;
	Mon, 30 Nov 2026 09:29:06 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012043.outbound.protection.outlook.com [40.107.209.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C71D810E24B
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 09:28:58 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fyi5yB4S5lEmtbKUunzJ3KTj74KlIpT8SoGyBxCb9fcdoJ9iz+vCaHDOJyuQopLu60/G9eLsPnFH1D8IltIeF5tGubyrsv5Viv0JSd++f9FyNF+bpFOLt2lZKeGiQVjBhiahmBi3FP466WsyV0AAhQsIJZqvtzfwIs2LV0nb/G2LZ9gtQFoFuAboB1EAXiRgpD7wkrISyFVQLhW7qA9ckuaVIaMaon/ED5zffhG8zRPuMOz/eQgV901/hZ57p3uEpGe4uHOhQnAGoTiht0vo7dv9jBVn0fzEYLRlkLRT/QVU9kfdGKMrOIKrGelxMkCS9Vnd+w0hP4S+afeZn68Hlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=siJjPn+9J+frPK2VkomI4nAaLYNXxhHU8NsyMjJzz8c=;
 b=YlfsUQ/28BYkF1JgUcuEoDstmF5mitb2g/FU/wHxA6PQwwTHAjoOonY95KC2EyQGUkaPtiCLRpU9jc7AfVeWJdlylodQVBwoC7M/gwBJOCe93pyMF2dLjrnePzOvrRMGfCQNbs6URprquR9dPmgbvC5kHFar0A0sqlXeeGmd4N0xQAXw5oCWDTp+vBgltLV/ZhKMA3K8WKSW5rSMrn/AghVnj+iSTqYDMw+3n5g252+uxA024/BmwbDn+VfPCFXbEQYgCMmcdG83c4BelcYnCQRIUqz0++bBXMAN39rPkpEWwyZ5RymsfvPLLh450Jks6IwkNUsJPmCgKiwiS0uT1Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=siJjPn+9J+frPK2VkomI4nAaLYNXxhHU8NsyMjJzz8c=;
 b=e0IGKafnACeiwCJsMfFLD0J5qgq0hNDQiNTlWvHZP5YYUXNRHFw23hNP96i3bqIbs6UKXnUXpRAXmqp26ZlmG5bIfc+OuJ8Nf0m/MRO03Efm7UF/t3PCDY4qcvHUdcR6Cm9taUpDBhn1XNoqpYu6hM/5QgoWRumdEl0H34yhffMZhM6VBjprZorzdP3fwXofqtug1wZ5mf/g7oxsdKANdPsc7r76QyXU5QZATMzTd562jAWgSEb2J/VsRZ6F0kXOtSljEtRND0FTykQWacFYaETa8+7C0RDDe8n928NgObAVjVuuNDj4ffxRlNnHqvRQe2iM9jmZFQ/uHDvcdPOSeA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 PH0PR12MB999113.namprd12.prod.outlook.com (2603:10b6:510:38f::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 09:28:51 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 09:28:51 +0000
From: Eliot Courtney <ecourtney@nvidia.com>
Date: Mon, 30 Nov 2026 18:28:27 +0900
Subject: [PATCH 03/14] gpu: nova-core: remove some dependencies on
 FalconDmaLoadTarget
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-falcon-v1-3-cb94f87b5674@nvidia.com>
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
X-ClientProxiedBy: TYWPR01CA0044.jpnprd01.prod.outlook.com
 (2603:1096:400:17f::11) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|PH0PR12MB999113:EE_
X-MS-Office365-Filtering-Correlation-Id: 538b8064-5356-4b03-7110-08df4ec4585d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|10070799003|376014|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261022115727099003|261021123027099003|261021121427099003|261102123227099003|261022105027099003|261022075727099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: wzyGKemIO1Ykqp7psGbGFXnrkd8JzSksVSRDD6CVlQ8++A7MShDnywZEFTv1ku7d0DqDwkYxnIzDFLxt8rVlZpQxJJ+Q4wW6oLX0gDdSqLzs2VaQBAZ23CouSGbcoiPRgE/0SPuMJvrF89Wt6LZH1CD6BhjzaBJ3FOwGsvp6FjGGepzMrFawokG8uh5rghjUDBmrz2qrCbknzwCIMdPdVix9a/3rwIsDFYreArcfPrSoYN+E3FYnYMZlZFmtkpAA7Pnf19RblS3zgB43Ew8lqhF7lp55mgESYy+THzHjQvf2LKzJw/b4jTxEmuqnQkahEb8GyVuSACq+gvDLiVdjDGg26tWCUCNe93q5gaIxvFkIjd0r6HRGmDgus8gWVnzmGit0+3UqVhglU2xwPP/R7OAcELU3muo6B6zarIpE72Iw30WbFE0Bj2PNNdF5gMsGcSh2XmFJ68KzZZPVLHbsHpYf6VNNZxahWbzb/5wwchg8CiAvBzmCEXwgf9IgjdjBeSI9q+P99Vgb1zixn9e9KkM0I7zM9Om7kX6PHrf0ImJZyq9gY373uzUulfXHinpvX0LUpPSZcZkz10AdBhS2Ih6BhiauWzvjcJoJ9jxJlUmZrEnWvSggvk0h8wP9AVkb9hvbkPqXzMlDP4gbKZjTm/gfjjP1WmIJsOxelSLdF/c=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(10070799003)(376014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261022115727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022105027099003)(261022075727099003)(261009223027099003)(18002099003)(22082099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WWhUekZKR09VWkliMXFUVU1namZkZllmc0lYTlpWa2NMUkpXV0dFNDcxSC9H?=
 =?utf-8?B?WnJTb0dlYnlhdGJXN3hzNU1vLzBaaWU2RHltRXNWeXo3RHE2dU12NkE0SzBP?=
 =?utf-8?B?UWthNlJiSDYzV2h0RFFHZU5EMHhlTXlCczF4bmJUZjNvM0VLL0hyR0RoVkZ5?=
 =?utf-8?B?UXh0UnFvOWFOWlBUdnVjY1NwclFyTXhIRjZhRG1mdzhrK1FCZmNNbmRFWStK?=
 =?utf-8?B?Nk9NV3c3czBDMFRpTGlxOERGSnNveUltcHc0eHpGVzE5c1YrWFFVcytRTDdX?=
 =?utf-8?B?emc2Y01ERG5FVDBIMmNMNnBRcWNYUnFvNHB0YU1aczZIUHA4NEpWZm15ZVRt?=
 =?utf-8?B?ZWUrZ2FFSU1EbnZ1ZmJoTXRhN2dsemNtSmxNWW93Y3FSOFBoY2twL2gzT29o?=
 =?utf-8?B?REsrdERJSnV3aEF0NW0vam5lTVRhcm1ydFh5Ym14WUV3M3F3VVlKb2JIR3pp?=
 =?utf-8?B?ZUVtOWd5dUZsSUhIUmJFOHVKdmlPSzlueEtVeTFvWlRBMHJ5eXpLRVlOQzNX?=
 =?utf-8?B?Q1RnMHZrRXh5QVVWbnR6ay9pZ1NSejlXMDYrS3RlRWk1dVhhaFhzc2xObk1y?=
 =?utf-8?B?dmUvV3hlaHBGK1VVSUpyMjE3c20xRmt4cTJaQ2t3SFFKSVhwbEx3b1NhQ3Uw?=
 =?utf-8?B?czJBYlpwRzRFVmR5UU5uenlNd3htc2lYREEvWCthWG11c2VXaVdiTytkWGdQ?=
 =?utf-8?B?QmZ2bW5DNWdKRzM4YTJFTkRyU3cvaStBV20xWERUdlVVRlcxV2RTYUp3OUNG?=
 =?utf-8?B?d2MydmlkZm9md2N2YTE3aVlYYkdEbzZCeUNENnJ6d3FjSkF4QW5US0p4ZU5G?=
 =?utf-8?B?RDRlREpVZ1JmZHFPK3dDSVdGeDFKa1lvWUY5b2VSVmdWaHRFRWZ3dzZNZUgr?=
 =?utf-8?B?NHNaY2lTeHl6WXpnY2hHNmZJVjhQQ1RXOG11dVo1bnFBSStSYkcwR1dMQmEy?=
 =?utf-8?B?emtwUkgvL1FINGluSFppc1UwRVozY21XWDNOakFLdmdVNU5rM0VsdjRVKzc1?=
 =?utf-8?B?bWh6Rlh1Wm5tVW8yT01LUGJKNzEzcTNSYWJlOUJqeGsxbVN3WXArZUdwbDF2?=
 =?utf-8?B?cVNxKzFObmFKWm9VZzY1WWVGWTBkRXRTVHR0T3ZOazFMK0t3NjVycmh3eFFW?=
 =?utf-8?B?bHFlaEw3RjYvMkFBRjdJMC95OE8zbytIbEg4eWtyckJSdFZqRGRUUDRGK3I5?=
 =?utf-8?B?UURsT2RnZTZsWGFtSWJMMFZUWnFRL3RGVUVPc2tWTWkzYmwxKzY0cnNEZW14?=
 =?utf-8?B?VlFiZDJnOGRoRjVmc3ZiS1dnanFBN2FKeFpWdHJEeUhuZGIveGFHZElYcnh5?=
 =?utf-8?B?YzBGUkZqdEt3aG81N2JKL3dabk94eXUvLzMrRktqOFhTYW5iTGcybFVpUlhv?=
 =?utf-8?B?Z2pMMlVBQkVldFhxNVpMZEQrUDRwMHEvdElYQUlCREJ3VnE4SE1ScjVHQ1pZ?=
 =?utf-8?B?cy9YY0l6SVNZRFJOcEl3NVhYaWhEYlVkeHpTS3A4Nk9MdmU2cy8zNlBVSXpy?=
 =?utf-8?B?VEVYZjhUVkozOXBaYStldisyaFN1T2RyckMrT3pHZFBFbzJxcVJQR0xXcmVk?=
 =?utf-8?B?S0wwWHlvekFIVWhCaE5VOVhIdnpkSXBBOG44ODl3aXMwcUtjUGdjYTBkNS9E?=
 =?utf-8?B?eVkwZlVGTSt5bFN5cnZyOS9uN1E0LzIyN21rNXlpVHNiRTB6Y1ZOYmdNc3NW?=
 =?utf-8?B?akcwS054YTNRV3NFTEt3WDUxMnYzRHZYbXJTYk5SYUg3Z3B5NjdhSWR4K0ht?=
 =?utf-8?B?Q3NWVzZEQVkxdlIvMXJwOE5XU0VEY2hNQ0xxRGZFRXF2aGpseE5kZXBjR3Bi?=
 =?utf-8?B?UUNuKzZiTzRmVi9Kd2kvM2NwUlcrcFhLZ1VPV3FRbitycm1UNmx3OXNvZDYr?=
 =?utf-8?B?WDlHSjFHTE9CQkRBR1RlM252d3R5UDhMUDRPUXRYNVBIN0VYeVMwYThtUXRr?=
 =?utf-8?B?bGk3cXpDblQ5ZHBDZFpBMlJTSkFBWVRLY1hXLzIybFlYeE1MbHFrVXpmZjFP?=
 =?utf-8?B?blZNR1RCZEhsY1A5c21jeVd4M0RXcUJyV2hDNmgycFdDMHY4MG1YZklrYTVE?=
 =?utf-8?B?MW55NUdPUzFWMU9GbENWcktpenBUYWNxY2xhRElxRjg4b29wYVhVWFErZHR3?=
 =?utf-8?B?SDdUUVBTWWJlTU1jWGhENHNiTHlldnRPbS9zWm84bVY4VnpwR1pLVGdiZVN1?=
 =?utf-8?B?V0RlbTU5VW05T3VyTExZK0dPTGxuZnBjU2VKUlVnVDJMR1o2MXk2U2RuRTc1?=
 =?utf-8?B?a0taYmRzZkFZOE5LYWhmdUtZNWhiN2tLOU9nN25UaVkrTGwxL3FjNHVmSkdM?=
 =?utf-8?B?Vll5U0crd2Ryc3VpT3B0Mkxtd2diM09vVnVnTjlOTHZReW5JWlJlNW5KQWN4?=
 =?utf-8?Q?UFhqKHr3moZDpRm8KN5kcNa0bWEztih2pp/0qLR24Z4bv?=
X-MS-Exchange-AntiSpam-MessageData-1: 63WZCsQklcuoYQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 538b8064-5356-4b03-7110-08df4ec4585d
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 09:28:51.4980 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sCNjXx5rixE+jO28wjG07eT0JjYPzjIhkAt1vf8MLAW83ownTD3k4lRp4W4rwsv4ZEAdDf7ih9113iHXCJr4Qw==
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

In order to remove `FalconDmaLoadTarget`, remove usages of it in
`FwsecFirmwareWithBl` and `BootloaderDmemDescV2`. `FalconDmaLoadTarget`
ends up non-orthogonal with `FalconImage`, `FalconImemSegment`,
`FalconDmemSegment` which are added in a following change. These three
new types take over the job of denoting where code/data uploaded to a
falcon is stored and where it is sent to. This is part of making the
locations of where the falcon data/code is represented separate from how
it is sent to the falcon. `FalconDmaLoadTarget` conflates those two
things.

Reviewed-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Eliot Courtney <ecourtney@nvidia.com>
---
 drivers/gpu/nova-core/firmware/fwsec/bootloader.rs | 50 ++++++++--------------
 drivers/gpu/nova-core/firmware/gen_bootloader.rs   | 42 +++++++++---------
 2 files changed, 39 insertions(+), 53 deletions(-)

diff --git a/drivers/gpu/nova-core/firmware/fwsec/bootloader.rs b/drivers/gpu/nova-core/firmware/fwsec/bootloader.rs
index 461e5e6f7899..b8695f5868be 100644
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
@@ -52,61 +52,45 @@ pub(crate) fn new(
         dev: &'a Device<device::Bound>,
         chipset: Chipset,
     ) -> Result<Self> {
+        // Bootloader-loaded FWSEC is only used with V2.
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

