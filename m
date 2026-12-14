Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BCE5606A690
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 12:10:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=K10FVZ+L
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7C3AD10F469;
	Mon, 14 Dec 2026 12:10:34 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012026.outbound.protection.outlook.com [52.101.48.26])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4B7BC10F469
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 12:10:28 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=L3zLGVZYbPk6Fsajt4h2Ud7gs4zkUSg28Lnmn0YcS9m0igKqP1FPAiebZ54L8PvX8WIAsGDbtBLfFfVp4IBKqohTEdrUMRp3IaIiTZn7UVjvJ2IThR5SZrndNSGsuaMhlCVSkoI+W20wkoSFCo9T0MHmorhPpCRdJmiuNHyNznrzMFUyXjo5AosCbci1umxHXjEhFKiDuOlTt1Er5iBgxzWxqw8nL55bc7x8OWiugdchxquao+cJNDnu6610F8VIVN2xwxknTOaIiVMkJt8mNFNXHo1Ou4QMrirEml02b6uOjvJwSm0U+V2HcCdPEq2iTAQdXMHUZPI62UqrMU4kVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Xxgfq6LNR7XgEbSeHcZc3N2x5dnSxh09imUuqRPSsqo=;
 b=CNk6KzX8//+Pomhp1sIjY6c5GYO/A+kBKVsor+bnvBrxktWZt9CR5DuG7i0cSchaRM3XAyNKYIxLsPq1Jkc0diFQ/gOUXUgyeyNZjGbZIMs9OCb3Vad31BZwUOpfDit9y7d9AwptFawvyqeQC+pIT9Yfgipg3gZf1sRxKJ+3MWROBE+t0y5epeS4O0SppKSPCOXi8UJW3jTeG8sCsSGE/IBn9D2abnUKrInAtbIFEeOf47neEbfRa/7jLAcAbUNrpoIXs9K98MYlSa4AKVUaGAbR+7EYVpWby/AxYK0dIYFp3NIjvLAEgBAxiluNJQEPZFPf2PRgpR1lq3mbTeSTCQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Xxgfq6LNR7XgEbSeHcZc3N2x5dnSxh09imUuqRPSsqo=;
 b=K10FVZ+LlAV/vKP+fHCr1TUYL++uqrAhy41jD3kN2vGWbyoKKEVzdKNG+I4hjcZ3nGjC4jBrkIE0IY/fDOu0gKxm1Fs53JtJtTFJICU/8BRYOd2Xjo0cqGrHNBTmLjqH7ZEyzFFpORtzoPnlcNU2/s5Qj8Tlr5t5Oc0A/H77hwbTEaEpEILDGD6mqgHqCsq+Pjim04oON6NbYjz3bvYzn7H99wZEmZ8TSBONbvr0AZ+9AKa97WVketyGmMOgAtRw3WT/KdIGy3defiMFkQKTRtQZyqfEI1H+r2ku4hPfOpJWJdlpjbBVGkP628uC2zCgn26mjkhALUvmRWc/O4DUXA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB9322.namprd12.prod.outlook.com (2603:10b6:8:1bd::14)
 by CY8PPF3712FBF37.namprd12.prod.outlook.com (2603:10b6:93f:fff6::545) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 12:10:25 +0000
Received: from DS0PR12MB9322.namprd12.prod.outlook.com
 ([fe80::92a8:28c9:d1f3:babd]) by DS0PR12MB9322.namprd12.prod.outlook.com
 ([fe80::92a8:28c9:d1f3:babd%2]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 12:10:25 +0000
From: Eliot Courtney <ecourtney@nvidia.com>
Date: Mon, 14 Dec 2026 21:09:01 +0900
Subject: [PATCH] gpu: nova-core: resolve PCI resource index for all GPU
 BARs
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-b4-r000-preqs-v1-1-0083b9985784@nvidia.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2N2w6CMBBEf4Xss026LfdfMTxs263WBJAWjAnh3
 63i45nMmdkhcQycoC92iPwKKcxTBrwUYO803VgElxmUVDUqLIUpRZRSimfkJQnT1qirqqbGSMh
 OTn14//auw8lpMw+263fk38jmlo/WswaGEgs7j2NY+8KRp05ha7Xxjj26fIDIpVNWda01uiEkJ
 g3DcXwAIv+7Mb0AAAA=
X-Change-ID: 20261214-b4-r000-preqs-b8613556a7b0
To: Danilo Krummrich <dakr@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Eliot Courtney <ecourtney@nvidia.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: TY4P286CA0086.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:369::16) To DS0PR12MB9322.namprd12.prod.outlook.com
 (2603:10b6:8:1bd::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB9322:EE_|CY8PPF3712FBF37:EE_
X-MS-Office365-Filtering-Correlation-Id: 66b6d3c1-dbaa-4a15-755b-08df59db3c68
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|10070799003|1800799024|376014|18002099003|10067099003|261009223027099003|261102123227099003|261026121527099003|261021123027099003|261022105027099003|261028144727099003|261026140227099003|261021121427099003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: h21arNColWqJk3T+X2bDlbKM/azt6GCy8PgG5e3InTtpSbQb0gw2a2+3QB7xL9c23xdNr/LbEDhYayd/GEjuP9WfqL4PU3SyEV4yOmhrnAZQ4nGCAx1c1HZfV7i8D4xx+k4I0q+ovi48W7G76c8Fymfr5qiQX/SQ4mIXTf6Wzw5XH30FPWDmsdiRdayWforYTPMkoFfVhwZF4tblpAhn8JppQOjeyOKpUfHDgBatIGiWURlZH/LIsRAdre074TLGrK0EK07K+YD+LV5UY7lfIXaIcRoEBxJGcmjpvKDqVd711IFri8tw3HhZC2QEH+QESu7JJgnarV/QuDmH8r84w0vi9Fff8y9+LVM6CccKOCaH6OhbX1NNXrVof765TJN/W0s3+JwNGHsSedyZLgb31+jqTF949LZDGLgZIP20hFNUxovkGvykjEn2WSX9G3AELupEoSHUUyyeizWRM+Tw5tRFUexrx05ZlREhAu8zqATzbodaXB14q5L85gL+OPJN69rtCgxSow4EEsLuzRB9S9hP8PLDfICaxLli6j4iWJdFoevT8kzoeSfpJ89kZYD8QZFu3srcBlcJ6Tb0QSwjVAQgc+YW1aWerRHGBl2brWuNdxtXzhesJ0qzy8nsUWqywKUebgz50r9nVEvB2Z+EYizamqdt01xbxZprW73Pvtc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB9322.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(10070799003)(1800799024)(376014)(18002099003)(10067099003)(261009223027099003)(261102123227099003)(261026121527099003)(261021123027099003)(261022105027099003)(261028144727099003)(261026140227099003)(261021121427099003)(56012099006)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZHdQbEt2TFpoc3FMM3JwVlQzRzZlalp4RVpXQUdvMUVJTXZ0MXMvVG16MmNT?=
 =?utf-8?B?bWlPRjBBeVloaEltTFB3d280ZDZ6QndBT0phVDhpTUpxa0cwZXM2cml1MEhU?=
 =?utf-8?B?dTMrTlJqelk1WEhheFo2QlQxU2F3aGNGK0ZIbXFYeVJDL29Sa09iK0hMaFQ4?=
 =?utf-8?B?U3psUW5kSmRGdEZBSjlwcE5wUGhOaFNEUVVXWWl6NGpxV1ZCZ1lvLytxV2Ru?=
 =?utf-8?B?WVYra0dZdFVOZTRQOWRNM3Zpd3JaOXl5YWhNS1lqMmI3Q09VL2hGcnE1R3R6?=
 =?utf-8?B?QUdxSWVDaG9YbWFlYmNIaVpjTDk3Q0RpcC9leHUwZzZueEJXL2FrTVN3WVI2?=
 =?utf-8?B?eTVrZEo4T2dodHFCWEZOQzREQzIvUktjWXVxWFJTTTM1UGpudDhOSXhVemJU?=
 =?utf-8?B?UXRoMW8xOEpVRm1HR2FSNncvaFVBMk5Gdis5SFRURzJCN3VVUHIrRmJoUFJK?=
 =?utf-8?B?UUZCWU5ldzZSbU44akdCYzNMYWFTMjRHbzlGOXBpOTBncGVFZkltVWV6QzBI?=
 =?utf-8?B?Si9VYWc0RHpUSmlzaHFwSmk4NWM0T09EYXczQUNjV3h3NUdURGY4N0d5RzZD?=
 =?utf-8?B?SUcrRDJ6Mm5QaXZ2RS9selhsbkVaT3FZMnovaGVFWTZDcDRXTi9yeDZYS1kr?=
 =?utf-8?B?ZXhhL2psckhYQXlHVlRxMTV3KzVmaTZIQ212SjUvZlB4elk4d29OdGI4dU9N?=
 =?utf-8?B?WG8yUUtlVmYxWWoxUTB5eEZDWEZYUndNQkxCOThMQlpRUHMxTFVjUEx4ZElt?=
 =?utf-8?B?NDdNVlhUSDkvZmFGZjJQUGFYOTlQZVllYnJtREtsUlovSk9TTE4xbC9TU29R?=
 =?utf-8?B?MW50YndUbHRmaWd0V2VMS0xPc1crZ2gwUFkxWTU3Q3pGRk5SbVdyMXN6ei9P?=
 =?utf-8?B?djFGTDhkR0RSNlJ1UlpIMSt2NVJQYUU0a1RiQzlXU05UMi9SbDRIblFiREJP?=
 =?utf-8?B?QlYyaWFDUHVUVFV3L1pwcmhXKzRYdGhPZXNFQXRTTng2ZnhWMDFHZEhTUmx4?=
 =?utf-8?B?clNKcWQ4ejJXbVJkRkp2S1hNR0h6OGdrMlJIdXpoZjdCRlo5bGJzazdSMkha?=
 =?utf-8?B?SXFxeEdoR0FQMXdxSk9jZGZHY0liYlBpVzR4NWxMZkJOc1BsMmtmZnpyMDRP?=
 =?utf-8?B?d1dVYU54UEpKT0R1TTd6ZjRiV1hIY0tWakRLU1l6cEJYM3ZoYWk2dmJsVmlY?=
 =?utf-8?B?N0hOK053VS80WDZMUWl1T21zSGdIWHptUE9EdXc5T0NTUWx1MFZWQkRoTVRF?=
 =?utf-8?B?RWFWWFRhcU41ejgwWnhvU1JkY0d0c0lxT3pXbTRxYjA3OWxyLzZFZHR5YzB0?=
 =?utf-8?B?VGhCQmdsa09sQm56bXJMeVBKckhyWXVEQUtyV2FubERydjZWajN0MGpjTkM0?=
 =?utf-8?B?eG5BS3RBWm5zWTM3ZzZ4VzcyS3Rkb016UWdCS2lhbVlLaGN3Y1JjZ1lGY3RP?=
 =?utf-8?B?S1YydnYzS0M4SFJ1S0dRelNWeklNR0JSNTZnbXlOdG5HbkxUOFN0U3RIZnhI?=
 =?utf-8?B?NkNyZXFHTnJRbnpHVEhEZjNxZlN3NjA4QTVEaWFWd1VGTnZEQ3FtTTd2RzNy?=
 =?utf-8?B?WHZtci8zdk5NcmFiRWFrQ3REM0trVHBacHA0aUxRUC82bEZ5YWdzN2VBYjdO?=
 =?utf-8?B?N0hndlRnU3Z1TitPbkdYeUFPUG45MGEveWFUYWdPN1JnT3FmaEFPUjJKSGFa?=
 =?utf-8?B?WmRkV1hqczBJTjdCYnZ1OEpBeG12MWl3RVN5SElWL2JIbEVyU2R2TmRmQm11?=
 =?utf-8?B?LzhQMmVOKzBETUd5WlZ6Q1pqTEplVW1hbVJ6UjhUaENWMFAyVzBaUlpmUnVr?=
 =?utf-8?B?NFJ4T1Rkb2RHc1NRbFMwOWJhMlBkdDNISHF4VGdWeGNxb1lYYVhVb3pFNkRw?=
 =?utf-8?B?bGlNZVYzcDliUitUT3N3a1BGbnYvNE5zM1lGVEI3V0VtYk80R2dST3l0RUNP?=
 =?utf-8?B?NzN1Ym1tc21UT1FQeFVwb25GSGRLSHNTL0RLaEl4RWRCZlp1dlVkVG1hWmlB?=
 =?utf-8?B?dXpNNmszb2ZzTW0vOFJCTWZ5OWdWdktETmgySWhlTkNCajcrNjAvRGIwQlc4?=
 =?utf-8?B?N0J0Q1hsc0xHUFBuTjhDV05saHByaWdnY1pSTW9ackJNZEpzNjRWY0xIY3NE?=
 =?utf-8?B?MXNjOGV0VWY2eENqcUh1Z1IwR1Mwdkt3b3BxdVRzQUdTcE81c0xaMHJ6ZFNn?=
 =?utf-8?B?N3VtdXRnbGlHL1VrWWpQcWRqSE14UjBUVW9UWWhKSG9ZNUlwVjBDNFVqQVlh?=
 =?utf-8?B?WGY2RWovd1pzeTIycTNIakVoMHp6WEE2elJFdElJd2NqcDNNZ0ZRQ2NjVkIx?=
 =?utf-8?B?NUg0T3Q3WTdtM3NXL2dHMmZjM2dmNlVYMGVhdHVRQ3dJVWFlQy9qVEU1c3FI?=
 =?utf-8?Q?rGli5hzJhUeV/19d/c5YV05W9jNnn/Pc4ovfwQweAikuV?=
X-MS-Exchange-AntiSpam-MessageData-1: 0YMcZDuGvp4XXg==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 66b6d3c1-dbaa-4a15-755b-08df59db3c68
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB9322.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 12:10:25.8047 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7gBoKpSNFM3DR/d6SUN8Cb+f0ol7PGHFbD+bH7XZP2bMP6zReSS/k805V6Sg48FNT1vlg8xYSOmqquEcCmTsXg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PPF3712FBF37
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

Add a `GpuBar` enum plus a function that maps each BAR to its PCI
resource index. Currently, there's only `bar1_resource_index` which does
this for BAR 1, while `GspSetSystemInfo::init` hardcodes indices 0, 1,
and 3. On GPUs with a 64-bit BAR 0, indices 1 and 3 are the empty second
slots of BAR 0 and BAR 1, so GSP receives 0 for `gpuPhysFbAddr` and
`gpuPhysInstAddr`.

Resolve the resource index for BAR 0, 1, and 2 with `GpuBar` and use it
for all BAR lookups in nova-core.

Fixes: edcb134264f7 ("gpu: nova-core: gsp: Add SetSystemInfo command")
Signed-off-by: Eliot Courtney <ecourtney@nvidia.com>
---
Note that we still need to support BARs being optional as a follow up
(Dave had some work on this).

This is based on drm-rust-next.
---
 drivers/gpu/nova-core/api.rs             |  2 +-
 drivers/gpu/nova-core/driver.rs          | 68 +++++++++++++++++++++-----------
 drivers/gpu/nova-core/gpu.rs             |  2 +-
 drivers/gpu/nova-core/gsp/fw/commands.rs |  7 ++--
 4 files changed, 52 insertions(+), 27 deletions(-)

diff --git a/drivers/gpu/nova-core/api.rs b/drivers/gpu/nova-core/api.rs
index a665eabc44c2..7203e31d1c08 100644
--- a/drivers/gpu/nova-core/api.rs
+++ b/drivers/gpu/nova-core/api.rs
@@ -52,7 +52,7 @@ pub fn spec(&self) -> &Spec {
     /// Returns the size of the PCIe BAR used for accessing VRAM, typically
     /// BAR1.
     pub fn bar1_size(&self) -> Result<u64> {
-        let bar1 = driver::bar1_resource_index(self.pdev)?;
+        let bar1 = driver::GpuBar::Bar1.resource_index(self.pdev)?;
 
         self.pdev.resource_len(bar1)
     }
diff --git a/drivers/gpu/nova-core/driver.rs b/drivers/gpu/nova-core/driver.rs
index 89f53944597c..41d0c690a5ee 100644
--- a/drivers/gpu/nova-core/driver.rs
+++ b/drivers/gpu/nova-core/driver.rs
@@ -2,10 +2,7 @@
 
 use kernel::{
     auxiliary,
-    device::{
-        Bound,
-        Core, //
-    },
+    device::Core,
     io::resource,
     pci,
     pci::{
@@ -50,22 +47,46 @@ pub(crate) struct NovaCore<'bound> {
 pub(crate) type NovaRegisters = kernel::io::Region<BAR0_SIZE>;
 pub(crate) type Bar1<'a> = &'a pci::Bar<'a>;
 
-/// Returns the Linux PCI resource index that holds BAR1 for an NVIDIA GPU.
-///
-/// On Maxwell through Ada, BAR0 is a 32-bit memory BAR occupying a single
-/// Linux PCI resource slot, so BAR1 lives at index 1. Starting with Blackwell
-/// (and on some Ampere GA100 / Hopper SKUs) BAR0 is a 64-bit memory BAR that
-/// consumes two consecutive resource slots: index 0 holds the low 32 bits and
-/// index 1 holds the high 32 bits (with no `flags` / or size of its own),
-/// shifting BAR1 to index 2.
-pub(crate) fn bar1_resource_index(pdev: &pci::Device<Bound>) -> Result<u32> {
-    // Probe the `IORESOURCE_MEM_64` flag of BAR0 as a robust way of exposing
-    // if BAR0 and hence BAR1 is 64-bit.
-    let flags0 = pdev.resource_flags(0)?;
-    if flags0.contains(resource::Flags::IORESOURCE_MEM_64) {
-        Ok(2)
-    } else {
-        Ok(1)
+/// Logical PCI BAR of the GPU.
+#[derive(Clone, Copy)]
+pub(crate) enum GpuBar {
+    /// MMIO register aperture (BAR0).
+    Bar0,
+    /// Virtual memory aperture for CPU/user access to GPU memory (BAR1).
+    Bar1,
+    /// Virtual memory aperture for driver-internal related usage (BAR2).
+    Bar2,
+}
+
+impl GpuBar {
+    /// Returns the Linux PCI resource index that holds this BAR.
+    ///
+    /// A 32-bit memory BAR occupies a single Linux PCI resource slot, while a 64-bit
+    /// memory BAR consumes two consecutive slots (the first holds the full BAR and
+    /// the second is empty), shifting the indices of subsequent BARs.
+    ///
+    /// Preceding BARs must be implemented and assigned so the `IORESOURCE_MEM_64`
+    /// flags are valid and can be used to work out the width.
+    pub(crate) fn resource_index(self, pdev: &pci::Device) -> Result<u32> {
+        let steps = match self {
+            Self::Bar0 => 0,
+            Self::Bar1 => 1,
+            Self::Bar2 => 2,
+        };
+
+        let mut idx = 0u32;
+        for _ in 0..steps {
+            if pdev
+                .resource_flags(idx)?
+                .contains(resource::Flags::IORESOURCE_MEM_64)
+            {
+                idx += 2;
+            } else {
+                idx += 1;
+            }
+        }
+
+        Ok(idx)
     }
 }
 
@@ -115,10 +136,13 @@ fn probe<'bound>(
                 pdev.set_master();
             },
 
-            bar: pdev.iomap_region_sized::<BAR0_SIZE>(0, c"nova-core/bar0")?,
+            bar: {
+                let bar0_idx = GpuBar::Bar0.resource_index(pdev)?;
+                pdev.iomap_region_sized::<BAR0_SIZE>(bar0_idx, c"nova-core/bar0")?
+            },
 
             bar1: {
-                let bar1_idx = bar1_resource_index(pdev)?;
+                let bar1_idx = GpuBar::Bar1.resource_index(pdev)?;
                 pdev.iomap_region(bar1_idx, c"nova-core/bar1")?
             },
 
diff --git a/drivers/gpu/nova-core/gpu.rs b/drivers/gpu/nova-core/gpu.rs
index ee7ee97b0009..0184c43b67f5 100644
--- a/drivers/gpu/nova-core/gpu.rs
+++ b/drivers/gpu/nova-core/gpu.rs
@@ -580,7 +580,7 @@ pub(crate) fn new<'a>(
             bar_user <- {
                 let info = &gsp_resources.boot_result.static_info;
                 let pdb_addr = VramAddress::from_raw(info.bar1_pde_base);
-                let bar1_idx = crate::driver::bar1_resource_index(pdev)?;
+                let bar1_idx = crate::driver::GpuBar::Bar1.resource_index(pdev)?;
                 let bar1_size = pdev.resource_len(bar1_idx)?;
 
                 BarUser::new(
diff --git a/drivers/gpu/nova-core/gsp/fw/commands.rs b/drivers/gpu/nova-core/gsp/fw/commands.rs
index 7938ad45e39f..af1a03a893ab 100644
--- a/drivers/gpu/nova-core/gsp/fw/commands.rs
+++ b/drivers/gpu/nova-core/gsp/fw/commands.rs
@@ -17,6 +17,7 @@
 };
 
 use crate::{
+    driver::GpuBar,
     gpu::Chipset,
     gsp::{
         commands::GspStaticInfo,
@@ -88,9 +89,9 @@ pub(crate) fn init<'a>(
             .pci_config_mirror_range()
             .map_or((0, 0), |range| (range.start, range.end - range.start));
         let init_inner = try_init!(InnerGspSystemInfo {
-            gpuPhysAddr: dev.resource_start(0)?,
-            gpuPhysFbAddr: dev.resource_start(1)?,
-            gpuPhysInstAddr: dev.resource_start(3)?,
+            gpuPhysAddr: dev.resource_start(GpuBar::Bar0.resource_index(dev)?)?,
+            gpuPhysFbAddr: dev.resource_start(GpuBar::Bar1.resource_index(dev)?)?,
+            gpuPhysInstAddr: dev.resource_start(GpuBar::Bar2.resource_index(dev)?)?,
             nvDomainBusDeviceFunc: u64::from(DomainBusDevice::new(dev)),
 
             // Using TASK_SIZE in r535_gsp_rpc_set_system_info() seems wrong because

---
base-commit: dafa9218c3bfdef1d86111e4d2c298cb37a1aea3
change-id: 20261214-b4-r000-preqs-b8613556a7b0

Best regards,
--  
Eliot Courtney <ecourtney@nvidia.com>

