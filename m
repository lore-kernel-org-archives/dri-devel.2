Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16652606A6A0
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 14:25:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=oze7DV34
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7B92410EF0C;
	Mon, 28 Dec 2026 14:25:32 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010041.outbound.protection.outlook.com [52.101.201.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5953510E31A
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 14:25:23 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=M5NuvaNk7cjfSh1T6KK5QUqSxCqJ26TfpjyVq269EWIbqpEn4rdln1ELXGVgkWniUN8hdGOujqgEEIjwewOZUcOy+Kt1ohO2qPEeKnsPdGVX47bjVmYVstMNOC9zd3fFI2jenDSMIS27otmJLtOmGkNbFj9D5Us+k5vqK02xvcs0evT4GkABFdAWGCeUg56K1s3bresk9aonfMnFuE/2bpKn1Y5/xfYB7EmrXdGPwnYxV6O6MSJdRxbLiSGkLGsVvrzSMx08dN/6vyiNNga+0aSoPdR7NBbwT2/ERjvrRbMcLUcpNDBJHLCeAhyuIZZJmF0Vo9w+tiGDmOVnkq8zlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=S0X1KsLuwU4SiPrH68/RAhqDDvVS46O3B4y8G+F6r+w=;
 b=EsC/xIMFInzX3HKrB7UW0yhlu4+ekixdm6PcwWYPW5VFkembdbbQXi0Wg/25bBv9k6XSwrdCLmgdx3hCNsKKsC8llJ29jxfTporvpdk7bR9aoe1qlLWTVmGp50Z8whH0dJW2AEeaW8TNyOL+3qFRVFfzyFrcAYobJWKW7/gjyMoamGBhLArirRbbqkEq5jqBFca2IoT24pYetmrpiUUQXkicNMclTq/xqKUkAaJGQTXgrTbaKD+6jj+qfx1ZAXI7LG0fgmgypKMug/enhyx+t/eAsj5qczqFpnbOpnUXQZ7VJfxKAHlbRC+V5XrDAzmT2xHW/ocs9f8t0C8KH5Dq5Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=S0X1KsLuwU4SiPrH68/RAhqDDvVS46O3B4y8G+F6r+w=;
 b=oze7DV346fWRfa7pShA95sfKckzLJTkJoO/E052e5JFL9VL3d34JT48XT3xSskNO0v2v63i3KRa65u8MDt8X+3+0QOWD0x2PTlI78fbIQjkoxG6DAlvqkf9awCKzyIrDsZXt1dPY/EH0t9dd+ZOJR3dQlUIOrP9w8CPjnQi4dXT8QgKAmJEHL8ArCS6A4cm9oE8bbKdhGz1QLqtvkKaAhQPeIhBI3fT9CYxMQBzpD/SZXSmskDI33PCTR3R7egq7eVlOQxOq0Q9afma5Dvtg3KioDJMSeQxxLs2Uj4nxTLv1ORHM0at0nYFqjgE0soq60dNGTKT7bLZ9E+XDUAw5yQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by MW6PR12MB7085.namprd12.prod.outlook.com (2603:10b6:303:238::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 14:25:10 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 14:25:10 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Mon, 28 Dec 2026 23:25:03 +0900
Subject: [PATCH 1/5] gpu: nova-core: gsp: boost clocks when booting GSP-RM
 on pre-FSP architectures
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-gb-clk-boost-v1-1-d420211c3024@nvidia.com>
References: <20261228-gb-clk-boost-v1-0-d420211c3024@nvidia.com>
In-Reply-To: <20261228-gb-clk-boost-v1-0-d420211c3024@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TYWP286CA0018.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:178::8) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|MW6PR12MB7085:EE_
X-MS-Office365-Filtering-Correlation-Id: 3f72bf51-3d13-442e-fbfe-08df64ee60c9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|1800799024|376014|366016|23010399003|261223233116899003|22082099003|18002099003|10067099003|261022105027099003|261022075727099003|261009223027099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: 7s7476PqwaFLuALxWuuQQDPVTqDN1Z/MYEheH3SF7A+7bMK4N9ait3RkXRi5Gyp6OrXUUeuITh7fFSES++Gx6DUHrGTmm9Pz4gGFtPJnKDqJEFNSWW1IZvYkkFE/AHYT8Mmq+rm0b2it4LR9jPhbD56j058c1jZTEJS6rGIhFQeIadoaLTjDitoQV+OQ0tePKt5xa85RTYk9q+nd15LKZyQ6qL/4DkeguH1hS5988w9djL9Jx5l7uTSiKK9M/naxlnXs+SxvYerD3upY8tAALfqcUbDZM1o6lpRCQ6NAUujG9Jvqj6DLybDhZIaATRSqOZIhYNlKtXfzONCuqU76xr+Wo30IuqMJZxkOFxi5Lt+Y8WhhaObKV/yADR7p4LTf3DjTdRuSDU+P58vPVORPg4M9tz2GyoWM8xKoLwScEugH/W4FtqcC0sh/jc5resAaUsCchH+WMF0NU3Nlh12/bcNJ5Y3qRng1Yf3XtlF6h1tibbGCj6XlkFK2Tw6lZ+U3qrTDOFH+PJq3X9jn6isflYyklfGnSCJJno/W31kfyUNsDkOq37XbfGjADr7gCrfSEikald24qwyBcZZvjR9u0d5ASNgfjXIG5ShHlQZP4J0zar71p8Yyo5ccjEKOIsCdMPn5BweGWtJAk6p+yb+wby7YgYEDNv93+shLUONJlZY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(1800799024)(376014)(366016)(23010399003)(261223233116899003)(22082099003)(18002099003)(10067099003)(261022105027099003)(261022075727099003)(261009223027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SXhRdkxZN3RCQ25UZ3UrWGc0TW9VZE5zSGNnY0VyaUlCNWt4WkpjR1ZsU3lP?=
 =?utf-8?B?VlZ0cSs1WS9jMko5Y1ZCWEFCZU5xb1hxQ2FCUnJ6b1B0MWwrNzZBazA0UzJH?=
 =?utf-8?B?cWdjdTkwS3JReml0SjZpUHhmSjNaUGdjSzcvRjdBQkZBM01YL3c5ZXlRUDll?=
 =?utf-8?B?TnE2TGZnRFNlZjNWdHpsV3h2dVJOamU5NHhjd1RpcVpSZVpOelRCT28rQS9t?=
 =?utf-8?B?Ny9NVXptWiszSVFORndabTRMalM4dnNZNmtSVVZOUk9LVVlPMXdIcWdkQmpl?=
 =?utf-8?B?eUMvcE1xK3Y4K2lNT1l2QmRoYVdKZCtJRlhsRkJxUHlWUDhKN3V3b3hhWUo4?=
 =?utf-8?B?REcrUkVzT2pOYlNzQ0hwOVVVY3BkakMxalVSVTdXZUMwUXlOcldYT0JJb1ln?=
 =?utf-8?B?ZlJlMGkxSEVYdzAvTWY5Q2U2dnVZVXFVR0FnQjE4TVN2YWgyOGJHZ0pKM29k?=
 =?utf-8?B?NytDR1k4cUcyQWgrNWdCMVpXL1o2Qm1qZXZEMkliZFMvRnpZTGFncU1zRTU4?=
 =?utf-8?B?eFNyWStGUG5KUnhJM2g5UUVxbVkvQm1Db3FPYm9uZFlIWmxyMy9ZQ3JLUVQy?=
 =?utf-8?B?TUtOeUM2dHNtUnpDWW5Bb2tJNHBZL2d6Sit1MFZYZjZ3YlNxZ3lFblhuL2pK?=
 =?utf-8?B?WjVWaGF6REVUSlpOZjRXNC91enppN2Q4MXFhZUQ0dFFJblF0VmM2elZJSDI4?=
 =?utf-8?B?QUppczI0WnhhbjFnaHhvR3ptK0RBMmlpZkRnR01ob3NoSytMSk9xaklWYWg0?=
 =?utf-8?B?MUtVZUFKMms3aG95RDYwRGNUYUxKVlk4TUpPT0xVYmlVaUkxeGdUcEFvSkpk?=
 =?utf-8?B?Ly81cjZNTlo0djU0QS9UT1Q2MkVWZUgrQ1c2KzhmdHF3eTRiV1lJeFNwdG01?=
 =?utf-8?B?Y0VlWW5qZllSL1ZPSDZnQ0NiZzREN2xvTHNyUmJXMmVBRUhQMWJrN0U2TUdS?=
 =?utf-8?B?U0tqV1dITHJvRVBNM2ZkcnV1dk9GY3VpbVhKV0k1WWExcE1XZ3I0ZmJTT2tq?=
 =?utf-8?B?NDBWM0N2UC9iN1VjUSs5Y2Ixd3FTb0JqdzJJVS84QnU1NFNmZitJV2llNUFP?=
 =?utf-8?B?SllrVVk0THdkQmVhQ01jRGtvbUJWNW0zdnI0TVFNSDBuQ2tLdzhXK0tVTCtB?=
 =?utf-8?B?dFVKdEwvQ2RZMHRKTTBFc2M2SlBka2FTRmFOWEdYS3J1UG5vcW0zT05rNXVQ?=
 =?utf-8?B?T0hsTjNIYmd4ZzdGTEpHa0xWeU4zZDVvM1VrMllWSktCYlFyMHNBNEtJaWhT?=
 =?utf-8?B?VW5ranNoNVB4eTh6WDk4cDZGbzFZTmwyY1U2blFOaE53ZDQxNWM5V21OZUFw?=
 =?utf-8?B?aHM2TUNyZHAxdldKZ21XNmtxVEVHZDdDczNVbENjMzBmMG4rNE02dG9pTTIx?=
 =?utf-8?B?NDE0NDNNQzhVMkkyMWpVWnpwRDVPc3h2N3dSam52OGVNMUp1MUxnZmh6Z0lC?=
 =?utf-8?B?Z2VYRUJtY3pmdjluRDJGNUhzaDZ6VEhEL0lFU015c1BZaVFzSHJKYWZSWE40?=
 =?utf-8?B?VjY3WlZBSE9kckV5U0JFc2swbnNkVitlR3F1SXZ4RU43ODJzWENOY1NnU0Vx?=
 =?utf-8?B?VHBwelcyaVlOTDltakNhYU4xOHFjenN2WitCYmJWVks3VXR2NHJjZEs3SERC?=
 =?utf-8?B?QnNiTVV0L1I5bHlkVTBadXlSK01ucDlYcElSYjdCUjhBNnprZlQxN01uRThs?=
 =?utf-8?B?YWlZUWpzT0t1UFh0S3lkSU5SS0JuMERBVnZjYzJtaWxkUjJ0Yk9SVlNTSFZP?=
 =?utf-8?B?RmRjQ3ZPRmRVL1Q5S0dUWFdXcmNsWEpjaElib3V3LzkyTWxMV3dseFQ4UnlB?=
 =?utf-8?B?bWc3aU5UWktJMU9vWVFUMnVRYXFsMGRaMGJiY0I5ZmFjUUVseTNyOXUvODd0?=
 =?utf-8?B?NEFEREJ2ZEM5OTlWaldLa200UVM5Z01jL2srVGxMNmVSNGdhYVB1NCsrL0VU?=
 =?utf-8?B?Z1VlUElFbDNRSS92V04yNDEwV2NqTVhCelpxUGFOK09ydk4vS2FrRmt3MFpk?=
 =?utf-8?B?aCtxd00yeStmcG1wT2wrWXg4YlVIaW8yRE5uNFBHR01PWm9UcitHU25PSDJx?=
 =?utf-8?B?ZkYxZUlVT04vWU5uaTFwYUFWRmtYbDFiV0lBUGJROFF4ZVBWOG02TnYwSUtn?=
 =?utf-8?B?MU1oOTE3ZFBuem9BUnFDZStuSUpFVmczSFlReHpKeGJXZlljekF2YUZCRjBH?=
 =?utf-8?B?WHJsMXVEc2t4ODRCOWliM3FGakFZM2JjZEEzaWdUYXQ5MndDZ1VrcG9hdnVE?=
 =?utf-8?B?NmdJNUsxNVNVT2VkVWxsaXY3TG9aYU5TNFUxNEVEZElEaXViRXA4OHd4Y1pS?=
 =?utf-8?B?bExvb2FhS1YreVM0bTAxeXVTVGdxQlZYY2xxMzlFMC9GNlpxamZzcmF4SVJZ?=
 =?utf-8?Q?DFpAcsrkMRHENd4weOjviz+j/3l98zhFaoNYGRoN1Izqb?=
X-MS-Exchange-AntiSpam-MessageData-1: +3kqpL2wFUqOhA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3f72bf51-3d13-442e-fbfe-08df64ee60c9
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 14:25:09.9807 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: I4uzSGrCqfKEMiXlEU4klxhiF1W3p9IFVXpa90PkNfP8xlrjNxsdlt/cKHao5bh6gwCictw0Llt5s9hWpg2q8w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR12MB7085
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
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

`GspFwWprMeta` has a flags field with a bit that requests Booter to
boost the GPU clocks while booting GSP-RM. OpenRM sets it, but nova-core
left it at zero, which results in probe times slower than necessary.

Set that bit on the Booter path (i.e. when `GspFwWprMeta` is created
using its `from_ranges` constructor), and leave it unset on the FSP one.

This reduces nova-core probe time from 1.27s to 1.05s on my TU117, and
from 1.7s to 1.33s on my GA107.

Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 drivers/gpu/nova-core/gsp/fw.rs | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/gpu/nova-core/gsp/fw.rs b/drivers/gpu/nova-core/gsp/fw.rs
index d336bc4cd0d3..8f3ad35644c7 100644
--- a/drivers/gpu/nova-core/gsp/fw.rs
+++ b/drivers/gpu/nova-core/gsp/fw.rs
@@ -115,6 +115,16 @@ pub(crate) fn wpr_heap_size(&self, fb_size: u64) -> Result<u64> {
     }
 }
 
+bitfield! {
+    /// Flags passed to the GSP bootloader in [`GspFwWprMeta`].
+    struct GspFwWprMetaFlags(u8) {
+        /// Requests Booter to boost clocks while booting GSP-RM.
+        ///
+        /// No-op on FSP architectures.
+        0:0 booter_clock_boost => bool;
+    }
+}
+
 /// Structure passed to the GSP bootloader, containing the framebuffer layout as well as the DMA
 /// addresses of the GSP bootloader and firmware.
 #[repr(transparent)]
@@ -162,6 +172,9 @@ pub(crate) fn from_ranges<'a>(
             frtsSize: ranges.frts.len(),
             gspFwWprEnd: ranges.vga_workspace.start.align_down(Alignment::SZ_128K),
             gspFwHeapVfPartitionCount: ranges.vf_partition_count,
+            flags: GspFwWprMetaFlags::zeroed()
+                .with_booter_clock_boost(true)
+                .into(),
             fbSize: ranges.fb.len(),
             vgaWorkspaceOffset: ranges.vga_workspace.start,
             vgaWorkspaceSize: ranges.vga_workspace.len(),

-- 
2.56.1

