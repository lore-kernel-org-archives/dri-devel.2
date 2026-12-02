Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97A08606A689
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 12:07:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=qndZ3SPc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F372011215A;
	Wed,  2 Dec 2026 12:07:49 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010049.outbound.protection.outlook.com [52.101.46.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DC4F411215A
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 12:07:43 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JIsy6XQO6zg7q7UuxQ1hwqAPoicVgPa1HNPlzxenSrGOB7SUMfaiGh8pvgUHsiGrZmH/yJVxPC50LpFC04DstxFuQ/Ladg4zXCWgA8/GdIklb9ImPHlYmDErS+Qa+/5/D47n96DYzs0al1W7GV7QkDrjQJ7IEsehQrdX0Xk+uc2DsCdfbzH9OkuBjFzsfRjv2K4R1qC5sV1TKSeRX61watCLZJrNHWuRBdGCWK+3JjnoaW5EjTsMnTlK2IY7NuQ5iy83WpB36cPjBY47I3NXLVrvW73F9bqykKPXVKRfSCSz+36+gzp+75obnkimss11ozSoFBR0uDAGOIrV9yQEjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fX8GCGNoz1LEO83OKN+zFpNMKS2gObxMMRo2S01YBq4=;
 b=NnlPJeHnFpiZB2TkOLx6nq0o4qg0Wr8PaEtID/HJIM9x5x1aaehCU2gDs6HNn1c6RgFK9w9ZVGUzfkxiS1Gd0EVhIWAJN6ATYhPizO47MTtBbIpYrwlQvItC5RNNwy0LU1SXhFq5gmowqs3I0jpIHii4SbEz7usD2ezER1Hbj88sobCzDXn1QtOfYNCt3WrocCCOwnltBGQV9rlZDKMWipEc7HhaYvniOZVg5dt7xOik1zfNuEqkGbIpXzjxGycFdM93G/gkUtl00Ln7fsTk9/fzLgDNx59GUB+cq5nfLBXbugDprkndfjKf2ygmvEDH09Ig8gTdCZgBgsjv5wrMmw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fX8GCGNoz1LEO83OKN+zFpNMKS2gObxMMRo2S01YBq4=;
 b=qndZ3SPc8E3ZPeTYG+SqeCKJQ10RqnHfQ/4I7r3xT9NGPySdfXgJlz70e1yutXdJcobWWVzR8D3+005hYm47Kewd+aAB/jwhxmLSZMSnYwruEjjcDAe2wo0WxbLGJVCNK8ODMYjlFS1zlOo1mZWA2fWqEv6DmcDOJx103dEKYnKHWMye+Tz8Clo+pdAYfKB4/0nVAbTeLKP0kFEArcbQgfeqgTfSe96WQNjYP+Mljw4Gd8kCCFdALI8+MTp0l/E+NYB/VluBE5LcHEJwlqRkUCBNq7Hqc7494hu3v0EDiq2lf2Ig1I2nHJpOusAC33V3LTKe/o92JfaNKCht37/V/A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 SAEPR12MB181460.namprd12.prod.outlook.com (2603:10b6:802:200::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 12:07:39 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 12:07:38 +0000
From: Eliot Courtney <ecourtney@nvidia.com>
Date: Wed, 02 Dec 2026 21:06:34 +0900
Subject: [PATCH v2 2/7] gpu: nova-core: gsp: factor out the core resume
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-falcon-v2-2-33ed73a20796@nvidia.com>
References: <20261202-falcon-v2-0-33ed73a20796@nvidia.com>
In-Reply-To: <20261202-falcon-v2-0-33ed73a20796@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 Alexandre Courbot <acourbot@nvidia.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Zhi Wang <zhiw@nvidia.com>, nova-gpu@lists.linux.dev, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Eliot Courtney <ecourtney@nvidia.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: TYZPR06CA0017.apcprd06.prod.outlook.com
 (2603:1096:405:19d::34) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|SAEPR12MB181460:EE_
X-MS-Office365-Filtering-Correlation-Id: 69c9e844-aa6c-4754-bc7a-08df506cdbec
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|376014|366016|23010399003|1800799024|261102123227099003|10067099003|56012099006|11063799006|261021121427099003|261009223027099003|261022105027099003|261022075727099003|261022113327099003|261026121527099003|261028144727099003|261021123027099003|261026140227099003|18002099003|22082099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: vFObEOOTyFVV5k9v/8chchvyPvnzqhxHCbArFjuLxxk738yt5av/Ht7Ip0jXjS8N4YHlSlBlOFZlPT3wH2WmE9Oi7RKoRUtVBEhiMJXB2DZnn0RUY95p/OfSsEKIjK8+Ce7fX8UmQI4uZa0SvzaUczdh8hY64zRYpZNwD7bKHD0syQqhf6Iu4eJ1D7qcgiQA/X2bxSq+vHCnWWL3rDb1vaG8Jvh5zW8BP+4vBg2c9l4Nv0LxYLVlrmS5MR2mAvvItglsZ/7BIY+tIhUZd793lwMJxEQGqG0xVP12QiXGnCGPqT5ZhA1rAZBpz5VQSJf3XVHrHp3q7tK7Fcn2PmhYqtsdEk6kePrEFMS2nkPkdU0QJgRkh2A0Dfo4m8Lb1RHDH7UwTJJhgyPFA47LVz1Uwzfx7jDRh1oIUKPumZuj3kxmn6qle2xxvNVqxOy/zoWEyJzf7EXRYVWRcVQgL8QBvknpqkllU9UC75ifrZX5TgmNtvP36hn7ETNexVyJWPdzXy5uwhKGkUG0K7VgaQjC4BhtMOd8Ys6CGeH0GCX2pGs0Uep4pxXlznxXRVMOehxLie9StOnB8zSsP00lRRCznWegEQXUwus2TtV3EmK9re4OLdi/kcZxsQgqRQWOA+dYBdzdvMz1wIbMut9mxs0Q8vazS0Fz8XZ7e65IIDEbFDA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(376014)(366016)(23010399003)(1800799024)(261102123227099003)(10067099003)(56012099006)(11063799006)(261021121427099003)(261009223027099003)(261022105027099003)(261022075727099003)(261022113327099003)(261026121527099003)(261028144727099003)(261021123027099003)(261026140227099003)(18002099003)(22082099003)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UFhTako3aTRlNXBXVHVXR0hudUwzdW85UmorQ2ZGVE9zYmxWUEMwVHFPdkN6?=
 =?utf-8?B?WkpONXIrQ2drZFIwdW1BZDE2QkRLZDBqOCt0dFRJem91MWF3R2FodStBdCtD?=
 =?utf-8?B?REFPK29QMVFZZVYyVkEweHlNZmpTMEViNGhGdVg5YlBlR3BzMFFhOWFDdzBL?=
 =?utf-8?B?dFh5MUlocWROYWZhUE5Eem5WSlprbllTVXA1K2hqT1dha0lKRFprV0pwdVFG?=
 =?utf-8?B?c2NGVk1CSGMwQktvTE5Zb00yb25jaWlyWXozQVVwNHNLTW14WVdpek1meDhK?=
 =?utf-8?B?cFI1MWttT1RIbWJPVjdqTUlRMlhHeG5QWSt4T3I2aGhCNTIxRDZGNmVUaDJu?=
 =?utf-8?B?WnBXQzdmYWUvM0VKSXFZallnL1BkaThkZXZKSTBucXpMdE51WE1JOUZPd3BW?=
 =?utf-8?B?SmYrRzh1WG15cC9IdldIeUVYS0pMdkI1SHJKU2pGR3pjSXd4dmp4cEIzblNj?=
 =?utf-8?B?bGJzTGQ2RzZkN3duMllVaGdUY0hXZ1RDcG4yRUY1OTFaUTV3WmN0eXQ2elF1?=
 =?utf-8?B?ZUdtY042ZXFsVmd6VmRUS251cXlHSzZnRHhhdGRUbzZFQzgvS0NTR0U0amI4?=
 =?utf-8?B?SlFiTkszZnh6MUFvNnU4OGNUK2ZMaXV4RDk0UEhOSlovNTJKOTF3RVRMUVUx?=
 =?utf-8?B?V2lJdnNLRFpIN3dMV1Z5RHpZUDVwTmhJY3dIZlhQTmJFTWRhclNCQ2tMbDNx?=
 =?utf-8?B?amk5bFpWdUJJd0hDbWx5TzQ5dVI5azBLcHdjcFBHdWdOajlIaERnM1NvZ0gv?=
 =?utf-8?B?Wm1GL3VQTWp4YVJYMGNjMHByWWFBR2lNc0VMQ1dvem93a21odXZNWERJZUxB?=
 =?utf-8?B?ZUNIUmpwSnFhNUhMNWJVamJaVGZFUTFSVWJxOEFjbUNoRmNDN2ZJeGRKRE52?=
 =?utf-8?B?SkpRZmMwRDRhVUtqMTc5dHBIN3RzVnJGQjdZOWZ0RXZKcUxhbmlkMnZ1N2o3?=
 =?utf-8?B?QTJSVlNrSmRTWllQZmcvWXljTkVXQkZYalMxbnVocHdoYmxKVTJWOGNEd0JB?=
 =?utf-8?B?ZG9VK240c3k4NHBlUWVMTlFUNE41eHlrT0ZDK2lJY3dJVkErblU1SExaRXdn?=
 =?utf-8?B?aXNmVkNnZENTQTFGZGVJckl1U3pDK045dDA5clY0Vm8zZEkrMFk2SjU5M1hJ?=
 =?utf-8?B?V2phS2tiM1QzeFgyRUxLeDJWR0w2Q0hwbDUrb2dtY3U2NkVtSnBWNW9UT2lE?=
 =?utf-8?B?U2JoUG5aKys0UmUza0pkL3E3YkhQSWo4TG1tTW9PZWhIR1FwczF3dER5Z3hp?=
 =?utf-8?B?MzJLRHZmV0o2OFlVbk16bHNPd01NVWt0bEg0Rkp6K05vMU1VZ0ZNL3NwZ3FK?=
 =?utf-8?B?aHlERGpNZHBLR0JuVHA0TlB2SWhWUXlQdzdlYjllRzBhVnhDajBoNTNscThJ?=
 =?utf-8?B?Q3lWek1NbkcxdEJYTFZ0eGg5WlpjNGRJc092L3ZNTmU4Wi9BT3ZTem04OXVB?=
 =?utf-8?B?S0c3TUFaeTEwTzg5WDRyMnQyRUVXazJ2blBhV1BVM0JPR05pYWtUZEIxdUJ1?=
 =?utf-8?B?UU1SMTllWUFneG1qTmpZK1IrUG8vSWhwcC91TjBReUpDQTdIWkdNNWx2SWt3?=
 =?utf-8?B?OXZ1Y2ZyNnU4eEVOYmFJWnVNMzF4NWsxN1U4TENteTFOYTV0QmQ3MGhkQ1B5?=
 =?utf-8?B?S3oyZ2FybnFra05UMzh4QjkxemRwTWZ0OUM3YVlNWi9CWEJWUVZ3QkQzeTFE?=
 =?utf-8?B?UnZwc09nTjJuY0wyS0diTEhZMXcvSHVwUTBRZ0FPbjVsMGRYZGY3M08xQjRU?=
 =?utf-8?B?VkdmYVBxd3ZSSEU0SVFrdkRTOGcxVkZ6NTBzQmpjYzlVck5pMnRxZ1J5eVRh?=
 =?utf-8?B?VFlYQVNSYkVpK0d4ZE4xREdtWEdkOHBMUVJyV0RUNGxqYUw3eW9OVGxRZnZi?=
 =?utf-8?B?VW14TGh5UDlBRm9hMmpRMEFlTlFIVlljeVc4bjRFcHhYRm52WVlXUVRBYkti?=
 =?utf-8?B?UUVVV05PQlEzVHA3dG5wcm0xU1RtRHZVaFA5UHNid2ZDMUpIZUhBQUt6QVNp?=
 =?utf-8?B?OFZwVnBaZG84bkNydTZWa2YvWDNHaythNG9lQVVWUzBOZFVSTzhJb0x3YXdq?=
 =?utf-8?B?MmgxNW1Yeno2MzF5UStRWEtMUjB4SDNXdDlGM3pkeW5VZ0RORlR4R0tvWmhp?=
 =?utf-8?B?akd2VVA5dDFPQUlWWnU3VXJiUmZTamZTY1BteEd6MnE2eHVCTXo2dWcvWnJR?=
 =?utf-8?B?QUN5U0hoelorWjlOWUVGSkhCK1hkNXAwbVJsQ1NXc0JkcnJnOXVkREM4dW1w?=
 =?utf-8?B?MTg1UEVucSsyTGxIL3htRkNDZm05L2FYRzZPd00wV0QrZTJ5STh1cWU0MkJx?=
 =?utf-8?B?UUZLSHdKMlFNOTVJK3dTWXd2SzhZSHVraWliMGk4Wi9kc1FIOGllQjBUZE55?=
 =?utf-8?Q?sRE9JdGRGy/HZrW9QPOcH7G7LpdqUtV0kNAV3Uq7aQZDt?=
X-MS-Exchange-AntiSpam-MessageData-1: 475+FVNDlm3b/w==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 69c9e844-aa6c-4754-bc7a-08df506cdbec
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 12:07:38.7767 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OhsgL47WD0AHZ3bxbDMky6Ew7i9ti0iXEyFX5H5BvkuHd+jKzngmW4sZAqAXW8jv4PBHrcGEA5ZTwgV1NvaqHQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAEPR12MB181460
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
[ecourtney: leave out the module doc, the HS handler patch adds it]
Reviewed-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Eliot Courtney <ecourtney@nvidia.com>
---
 drivers/gpu/nova-core/gsp.rs           |  1 +
 drivers/gpu/nova-core/gsp/load_exec.rs | 69 ++++++++++++++++++++++++++++++++++
 drivers/gpu/nova-core/gsp/sequencer.rs | 42 ++++-----------------
 3 files changed, 78 insertions(+), 34 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp.rs b/drivers/gpu/nova-core/gsp.rs
index bf0028e52e3c..2189ce39fee5 100644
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
index 000000000000..9b6b37556367
--- /dev/null
+++ b/drivers/gpu/nova-core/gsp/load_exec.rs
@@ -0,0 +1,69 @@
+// SPDX-License-Identifier: GPL-2.0
+// SPDX-FileCopyrightText: Copyright (c) 2026 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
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

