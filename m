Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4F9E606A684
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 09:30:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Q7+5CHlm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 20F3510EE20;
	Mon, 30 Nov 2026 09:30:36 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012043.outbound.protection.outlook.com [40.107.209.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 767DF10EDFF
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 09:29:29 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HVL3o1ZNwzJm87Ul0nQ/lhM2W4gSxg3So31wt5yOTKLOMXbWIvlH8WlacxWwpiFRnGxxlUet6drcXBFwwY9kv7fxwBDgpz9qwXxak4Hu1glX8cOVEdl8qYbaoVzUmcSk2JyJY8ZVNuoxokDlBj4yi4aSeNg9isypx9VCC60ept7xSmwbvPsor/4H9fpjw4tSzxeOYeyS+lsoz+fBeqdc2/hJ06qOQXQJwRzD3oB77+usRAgD8UaAgd6C2C/N9XDDMS5FeZv+TOge2ZChC5SJMyiwaZzVFs9jEQUJbmZH3tzgXjq8gf9lF9PpUZFWPtD/hEN4gLQvLm2mu2MIjE39wA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/Zc4ab5o2oUqnaYg/Mvm/FCrRMs7J2PQ0WOQ7okC6H0=;
 b=Q0hBGYvwahJvKDcVh26jeGLn7lef8CEeKO3qjy1BfWp8zQSyagm8EIHhU/B8lLTuhbyB+LfYT5eYhoRDkKdX3i4ZFk36aBJbL/eFCLGxSIPVbMxVImrfFPOwhMtk09GL+UaldnesDK/pKWgGid2PQiWCFJCtgh8h3BOIxJXDuBQKlMhEVB2aJu9Vu3u9nxl5yf4s47JJ8WzV2/47Bg6rX9xChYN/bRHwYmwm/Kp2ZGVsdpQZUossDQ/VDcMiWwo4qb0eZxVAHx6plc847xNZq2jmuzqe8YMbk0hkdo7fqNdbHm01Wh1BD7F6axw901Oqc7NQ39vFQtzjBJ3NKKyDHg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/Zc4ab5o2oUqnaYg/Mvm/FCrRMs7J2PQ0WOQ7okC6H0=;
 b=Q7+5CHlmBkeEfB+DUylaaG7EQB6bB7+tXUVzF84DEY7dNFqA3iA8AOmKOt8I1Zl3yCiO/4rko7Koy+1CIeLghGe5Cn7iWdceIbTdr8J8AfTt0e5HRJApy16rNT5cYHW6B1cgllPUsmU05JYeJ/STKJksVjuM1Znd4Cb3PYRWcaz208owi0caD/5+tZpMvRk1U7/pFjRZvKXXx2TR/YS9MsFOKw/TI4WGoD6HLw1jze6CuGcPEjOsVa4/d3ERFtrfP/I8EHJKazZKVj71MzLRIz0MP1ZJI1rHv1bImmFUE4wc/C/CJuuPwTwWfu71XIUiSX9kCZMCwYQc6sIMBClcnA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 PH0PR12MB999113.namprd12.prod.outlook.com (2603:10b6:510:38f::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 09:29:14 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 09:29:14 +0000
From: Eliot Courtney <ecourtney@nvidia.com>
Date: Mon, 30 Nov 2026 18:28:33 +0900
Subject: [PATCH 09/14] gpu: nova-core: gsp: factor out the core resume
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-falcon-v1-9-cb94f87b5674@nvidia.com>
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
X-ClientProxiedBy: TYCPR01CA0160.jpnprd01.prod.outlook.com
 (2603:1096:400:2b1::13) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|PH0PR12MB999113:EE_
X-MS-Office365-Filtering-Correlation-Id: af346da0-c6b1-4ca0-d79e-08df4ec4663e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|10070799003|376014|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261021123027099003|261021121427099003|261102123227099003|261022113327099003|261022105027099003|261022075727099003|261009223027099003|18002099003|22082099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: kUvmuaQ3qKmVh0uVMTxVzy2NuCvM+vdse6+kJoEMhrjSHJEaxF4Dar7cns0O8gWzt2dGQRxMJjogUWJqBkgW/0/tOrn/mlzJtobti2CFibTB3v1WwtlMruYoU1B8NcSWid5O0ZHOiFN47ycJntDz5xSpcA6vRKcDeWcalQqg/ZPxhnf4CZ7O01XB3MI7Nkr6f0p2AGbFbPFodh9w4RNl9kH08BmLNaVcDEJUbUU/eirfEfOtj2/jbKuv3Pl0WOamW0XQTk4/TmjjbNYH4/FL4gk7yYucT9ht8CHagC3WBZ9NNf5b85ejfNF5qEcYJIstBeCLzOxnnDjTRRe0TUb+FibcRbERO67kge1jBF9v+vKgc2DAjcVrqmzOc8w+aANv/yLRF5R42DypcGDsWA+pwbCUGQZE43XvBtbERpb2AnXrE38P2xSX6loVLIxnqXw2y8rq9vrQG5ZLlirZvXR8S+Y5gllPgAR1p+44cLsp5TYOqBgjnz16U2wm4Gy/TY4/Uas/lhcOhZtqDQLb4rn2e6EOVIcPYYmA8KqSg6RVrvGWzL9RsnIh1bo5LleaOh0QS2Q0FaZTJh7X5XiGuE/pLKXFwtdoCyNduboqkKlU//lw2uM91PwpTHDpOBvPIFB6+zqyGU0kM2Gvr++hc5fHr6HrfvdIhadjTDdaHn98DgQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(10070799003)(376014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022113327099003)(261022105027099003)(261022075727099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eFFTWXFqb2RlNjhSSWJaMVNMQjhyTUNiSURCYWQ0eWluTVhsNi9IQU91OTJ2?=
 =?utf-8?B?RWVvVlp5RkNWbUdSM1lrNXJoSDhYdzZRcHI0ZFhpNVZ6eHg2akNGbnN6VHNm?=
 =?utf-8?B?Wm1JTUY3QndheVFVVks2azVlT0h2U1FoNUdQMXpwczJJRkMrcEpheDhrNERB?=
 =?utf-8?B?Vi9HVmUyRndoT1VCT013L0pPczhuZGFmWGJXY0Y0MG1NYXh4dDdHLzgvbTA3?=
 =?utf-8?B?d1YvWGQ0T3BadWNTTnJGSUR5N1N1SHA1MFJzZGpySUhGazVNc1UyT1VUcFc5?=
 =?utf-8?B?bm8rRTJNMkh4M205K3Z6MUhWU1RPWFNDLzVBODRLUlVrcEhuWWRMMWxYRjkr?=
 =?utf-8?B?NU5JdjBrUy9TRklCcjd1L3NCWWwxV0k4a2wyWFJRUHlNWTlLK2JobnM2ODBj?=
 =?utf-8?B?OVJvWUJUUk8rWlFUMXRIdGJYOC82LzNjdTY0TlpqVHV3bHN0ZDRQQVVxcGox?=
 =?utf-8?B?N3duM0s2Vlc1WXM5a1A2NG1YR1BBdkRzdVBOeTlPZ3pvQjlGVkZwU0xqMnhB?=
 =?utf-8?B?SUpnL2pVNWppVGNrbytIV3pMeWdWcHhBNnRwcHlzcUtiT1lOaGF4MHhsbFJY?=
 =?utf-8?B?TnZGMVNma2paYkNxYXpyWEdEVzgyMnN1QkFINEV1Rnp6WXB3NXlCZWtac013?=
 =?utf-8?B?Y3MrQUpFdi9hZmZkbGlLWk4xWi9oTTkwbERhc05mUG5sK0dENVBVWm4vR3oz?=
 =?utf-8?B?OHFoQXhiRkgzRkR6MGV3QVFTMWdtQXlHY21MOUdaUnVuUUhYcjF0V0MxUmY5?=
 =?utf-8?B?RWoxMXlvd1dVbEhPcEp4Y3dUS1ZqT05uWTNjMEwzdXdEbU1VSVdjYlRJZ2Fy?=
 =?utf-8?B?YTFJTStVUGRzWUx6YmEreFhiNnBMM2piM2ZkWTVvZDhqa0FPSlc1cGZWblJt?=
 =?utf-8?B?RUtYbG1BeFp5dExvRnNBNmNqQVhmbEdseDVBajZiUGUrRStDMGt0MmtwVHF2?=
 =?utf-8?B?YnpVWVdNK1ZYeUVsaVRoOXVrbmM4MzdNVVk0aHhXQW9PTUE0Q0c4d0xWZDZ2?=
 =?utf-8?B?Q3JUQk5uQ3VsVXk2U2drQmhQbS90WnREcHovNXZGd3hZRG8xSFdUdklyYkpN?=
 =?utf-8?B?d0JGemdGYVY2V0JSd0NiUWRKdVQrSFp6dUdlbXpmOHN6c3Zxd1lUR3RsZ0dJ?=
 =?utf-8?B?ZE8yc2kyZmFuY1VXYTlucVZka1JmL0tsNlZuMjVqQjdHbTVza0M0U2ovUnZM?=
 =?utf-8?B?aHlSRE5ZOUtOR3Y1NGl4UFgzb0Y3cCtteUVVdDNoK0I5Ukx6ejJVZk43RE1m?=
 =?utf-8?B?c0xTQlFsd1M2d3BMUTc5WjlmdERaRE1WUEJkOE5XU3d4VHo0RkxmcEpib2ZT?=
 =?utf-8?B?aVJRUFBHRDZYRnB5MmE2NERUVDZoRXd6Tzh4M0FaRElJS2lxTUl6SHZYTVd6?=
 =?utf-8?B?aU0rNFVvQ2F2NC82K2lsYmlHdDA5UEdjWFZGNDlET2phL1h2U2ZtVS82QVJJ?=
 =?utf-8?B?RmdPS0VQc2hsbGpDYnIwN3lIOGFGTDZpTTZyVXRPZ2lLKy9MeWpzTXphcDlR?=
 =?utf-8?B?dUU3S0NlQUt4aGRVTTJ5bk1WekJqTGdwVWxaWHkyeVNKcGNuVEh4Z0tDMnlW?=
 =?utf-8?B?ZzluZUg2Z0ExM2xISXdJd2Z2MWtYbFpDcGpTOTA2SnlzbVFyRjBFNUE5QjRK?=
 =?utf-8?B?WlIxOGZmQWRvSXJvdzVhQm12TGJGQW5WMlRuUTRhaEZkMjl4Rk8rcE1mYXBQ?=
 =?utf-8?B?OHpnRGpPY2Z4VDUrZ1RSQ2VObVFoRmljaHg1cnFNRTd6aCtQTVZTZGJ4K3BT?=
 =?utf-8?B?bFdtdnFaSExGODJpV0hCVFYvdExubVpROHhkYkpZSG45UE15SURqTllwenEr?=
 =?utf-8?B?RkNIcmdNemUzMEZVKzlKSHNYTWlRYnhIaUFTL2VXcFhxNUhocHMzdk9jMU50?=
 =?utf-8?B?VDJaUkpCQ3F1UldESnNxZnh5ajdVK1hMOEtPajMwU1J1dEpnRmFia2ljd3JP?=
 =?utf-8?B?UWtIM2hHNE1aV2hoREIrSUNFSVE0ekJJejAzczNYVUxYd1N3d1hFenpHOENt?=
 =?utf-8?B?bnpGdXNLNm5rNWVjelpDUWI0M0x4emozSUxkYXJPc25JcWpNV3k3c3g1Q1h5?=
 =?utf-8?B?cEN5NTgwV2NFMC8zMXFXM1VFUTBwRXZYNmpORVN4alB2cnhCK0Z6WTBhWWtj?=
 =?utf-8?B?cXJiSGFiSDk2VGlNcGRoQldPeWlIZmFZeWovamJuUnBhaXB1YnZTcE4rT2JR?=
 =?utf-8?B?VitucCtxT1pYVk9mdTUxeEc0YitLSjZoRTJTS2M1RjRwS2o3cytTTEhBc3ZK?=
 =?utf-8?B?Z0F6bUVTeGYxdndENkR1QlhLVENoL2RtZ3NHV0Z3cFNtOUw5Y291UzZ5a1Yv?=
 =?utf-8?B?RytXUU9YQmN6L01yb1RMY1JZcGJzaUNBZ0NmaER4M256d2JHOE5uZDJmR3Nv?=
 =?utf-8?Q?BuPQ+TiDGugjtKiETVVc/A6qvPh00PvENeymNxPEr+ssM?=
X-MS-Exchange-AntiSpam-MessageData-1: uO/XFtnFMViYxA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: af346da0-c6b1-4ca0-d79e-08df4ec4663e
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 09:29:14.7661 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2z0hZvY92CDtCXDIl/vfn/g/SvrmBi/iICLiJ+eVgz1CGQhmMm79ZIAD9lOsL8mnkPGmNEHaN/R1j1An2kiXTQ==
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

From: John Hubbard <jhubbard@nvidia.com>

The r000 boot protocol requires the driver to reset the GSP falcon
before running the binary of a load-and-execute event, and to resume
GSP-RM afterwards. The core reset and the core resume commands of the
CPU sequencer already do both.

In order to make the core resume available outside the sequencer,
factor it out into a module of its own.

No functional changes.

Signed-off-by: John Hubbard <jhubbard@nvidia.com>
[ecourtney: factor out only the resume, `Falcon::boot()` calls `dma_reset()`]
Signed-off-by: Eliot Courtney <ecourtney@nvidia.com>
---
 drivers/gpu/nova-core/gsp.rs           |  1 +
 drivers/gpu/nova-core/gsp/load_exec.rs | 71 ++++++++++++++++++++++++++++++++++
 drivers/gpu/nova-core/gsp/sequencer.rs | 42 ++++----------------
 3 files changed, 80 insertions(+), 34 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp.rs b/drivers/gpu/nova-core/gsp.rs
index 2f1cdf8b7bec..854062112cf1 100644
--- a/drivers/gpu/nova-core/gsp.rs
+++ b/drivers/gpu/nova-core/gsp.rs
@@ -20,6 +20,7 @@
 pub(crate) mod cmdq;
 pub(crate) mod commands;
 mod fw;
+mod load_exec;
 mod logbuffer;
 mod nvkv;
 mod regs;
diff --git a/drivers/gpu/nova-core/gsp/load_exec.rs b/drivers/gpu/nova-core/gsp/load_exec.rs
new file mode 100644
index 000000000000..68bca8c87a36
--- /dev/null
+++ b/drivers/gpu/nova-core/gsp/load_exec.rs
@@ -0,0 +1,71 @@
+// SPDX-License-Identifier: GPL-2.0
+// SPDX-FileCopyrightText: Copyright (c) 2026 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
+
+//! The core resume of the GSP falcon.
+
+use kernel::{
+    device,
+    dma::DmaAddress,
+    prelude::*,
+    time::Delta, //
+};
+
+use crate::falcon::{
+    gsp::Gsp,
+    sec2::Sec2,
+    Falcon, //
+};
+
+/// Resumes GSP-RM on the GSP falcon by starting the SEC2 falcon.
+///
+/// Resets the GSP falcon and writes `libos_dma_address` to its mailboxes before the start, and
+/// writes `bootloader_app_version` to its OS register once the resume has completed.
+///
+/// The SEC2 falcon must hold a loaded firmware that has not started.
+///
+/// # Errors
+///
+/// - `ETIMEDOUT` if the resume has not completed within two seconds.
+/// - `EIO` if `MAILBOX0` of the SEC2 falcon is not zero after the resume, or if the RISC-V core of
+///   the GSP falcon is not active.
+///
+/// Errors from the reset of the GSP falcon are propagated as-is.
+pub(super) fn resume_gsp_rm(
+    dev: &device::Device,
+    gsp_falcon: &Falcon<'_, Gsp>,
+    sec2_falcon: &Falcon<'_, Sec2>,
+    libos_dma_address: DmaAddress,
+    bootloader_app_version: u32,
+) -> Result {
+    // Reset the GSP to prepare it for resuming.
+    gsp_falcon.reset()?;
+
+    // Write the libOS DMA address to GSP mailboxes.
+    gsp_falcon.write_mailboxes(
+        Some(libos_dma_address as u32),
+        Some((libos_dma_address >> 32) as u32),
+    );
+
+    // Start the SEC2 falcon which will trigger GSP-RM to resume on the GSP.
+    sec2_falcon.start()?;
+
+    // Poll until GSP-RM reload/resume has completed (up to 2 seconds).
+    gsp_falcon.check_reload_completed(Delta::from_secs(2))?;
+
+    // Verify SEC2 completed successfully by checking its mailbox for errors.
+    let mbox0 = sec2_falcon.read_mailbox0();
+    if mbox0 != 0 {
+        dev_err!(dev, "Sequencer: sec2 errors: {:?}\n", mbox0);
+        return Err(EIO);
+    }
+
+    // Configure GSP with the bootloader version.
+    gsp_falcon.write_os_version(bootloader_app_version);
+
+    // Verify the GSP's RISC-V core is active indicating successful GSP boot.
+    if !gsp_falcon.is_riscv_active() {
+        dev_err!(dev, "Sequencer: RISC-V core is not active\n");
+        return Err(EIO);
+    }
+    Ok(())
+}
diff --git a/drivers/gpu/nova-core/gsp/sequencer.rs b/drivers/gpu/nova-core/gsp/sequencer.rs
index 23b09fb875e9..bd83dd924244 100644
--- a/drivers/gpu/nova-core/gsp/sequencer.rs
+++ b/drivers/gpu/nova-core/gsp/sequencer.rs
@@ -32,6 +32,7 @@
             Cmdq, //
         },
         fw,
+        load_exec,
         GspBootContext,
         LibosMemoryRegionInitArgument, //
     },
@@ -230,40 +231,13 @@ fn run(&self, seq: &GspSequencer<'_>) -> Result {
                 // At this point, 'SEC2-RTOS' has been loaded into SEC2 by the sequencer
                 // but neither SEC2-RTOS nor GSP-RM is running yet. This part of the
                 // sequencer will start both.
-
-                // Reset the GSP to prepare it for resuming.
-                seq.gsp_falcon.reset()?;
-
-                let libos_dma_address = seq.libos.dma_address();
-
-                // Write the libOS DMA address to GSP mailboxes.
-                seq.gsp_falcon.write_mailboxes(
-                    Some(libos_dma_address as u32),
-                    Some((libos_dma_address >> 32) as u32),
-                );
-
-                // Start the SEC2 falcon which will trigger GSP-RM to resume on the GSP.
-                seq.sec2_falcon.start()?;
-
-                // Poll until GSP-RM reload/resume has completed (up to 2 seconds).
-                seq.gsp_falcon.check_reload_completed(Delta::from_secs(2))?;
-
-                // Verify SEC2 completed successfully by checking its mailbox for errors.
-                let mbox0 = seq.sec2_falcon.read_mailbox0();
-                if mbox0 != 0 {
-                    dev_err!(seq.dev, "Sequencer: sec2 errors: {:?}\n", mbox0);
-                    return Err(EIO);
-                }
-
-                // Configure GSP with the bootloader version.
-                seq.gsp_falcon.write_os_version(seq.bootloader_app_version);
-
-                // Verify the GSP's RISC-V core is active indicating successful GSP boot.
-                if !seq.gsp_falcon.is_riscv_active() {
-                    dev_err!(seq.dev, "Sequencer: RISC-V core is not active\n");
-                    return Err(EIO);
-                }
-                Ok(())
+                load_exec::resume_gsp_rm(
+                    seq.dev,
+                    seq.gsp_falcon,
+                    seq.sec2_falcon,
+                    seq.libos.dma_address(),
+                    seq.bootloader_app_version,
+                )
             }
         }
     }

-- 
2.56.1

